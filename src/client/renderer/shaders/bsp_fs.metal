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

struct _263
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

struct _326
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _331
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

struct _333
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _326 _m5;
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
    _331 _m29[2];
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

struct _1005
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

struct _1333
{
    int _m0[1];
};

struct _1350
{
    int _m0[1];
};

struct _2902
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2904
{
    int _m0;
    _2902 _m1[1];
};

struct _2934
{
    int _m0;
    _2902 _m1[1];
};

struct _2941
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _16500 = {};
constant float3 _16504 = {};
constant float4 _16514 = {};
constant float4 _18664 = {};

constant spvUnsafeArray<float2, 16> _2351 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3541 [[color(0)]];
    float m_3529 [[color(1)]];
};

struct main0_in
{
    float3 m_3607_m0 [[user(locn0)]];
    float3 m_3607_m1 [[user(locn1)]];
    float3 m_3607_m2 [[user(locn2)]];
    float3 m_3607_m3 [[user(locn3)]];
    float3 m_3607_m4 [[user(locn4)]];
    float3 m_3607_m5 [[user(locn5)]];
    float2 m_3607_m6 [[user(locn6)]];
    float3 m_3607_m7 [[user(locn7)]];
    float4 m_3607_m8 [[user(locn8)]];
    float3 m_3607_m9 [[user(locn9)]];
    float3 m_3607_m10 [[user(locn10)]];
    float m_3607_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2941& _2943 [[buffer(1)]], constant _1005& _1007 [[buffer(2)]], const device _2904& _2906 [[buffer(3)]], const device _2934& _2936 [[buffer(4)]], const device _1333& _1335 [[buffer(5)]], const device _1350& _1352 [[buffer(6)]], texture2d_array<float> _984 [[texture(0)]], depth2d<float> _2084 [[texture(1)]], depth2d<float> _2095 [[texture(2)]], depth2d<float> _2106 [[texture(3)]], depth2d<float> _2117 [[texture(4)]], depth2d<float> _2128 [[texture(5)]], depth2d<float> _2135 [[texture(6)]], texture3d<float> _1409 [[texture(7)]], texture3d<float> _1424 [[texture(8)]], texturecube<float> _907 [[texture(9)]], texture2d<float> _1140 [[texture(10)]], texture2d<float> _1144 [[texture(11)]], texture2d<float> _3862 [[texture(12)]], texture2d_array<float> _3588 [[texture(13)]], depth2d_array<float> _1718 [[texture(14)]], texture2d<float> _1602 [[texture(15)]], sampler _984Smplr [[sampler(0)]], sampler _2084Smplr [[sampler(1)]], sampler _2095Smplr [[sampler(2)]], sampler _2106Smplr [[sampler(3)]], sampler _2117Smplr [[sampler(4)]], sampler _2128Smplr [[sampler(5)]], sampler _2135Smplr [[sampler(6)]], sampler _1409Smplr [[sampler(7)]], sampler _1424Smplr [[sampler(8)]], sampler _907Smplr [[sampler(9)]], sampler _1140Smplr [[sampler(10)]], sampler _1144Smplr [[sampler(11)]], sampler _3862Smplr [[sampler(12)]], sampler _3588Smplr [[sampler(13)]], sampler _1718Smplr [[sampler(14)]], sampler _1602Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _263 _3607 = {};
    _3607._m0 = in.m_3607_m0;
    _3607._m1 = in.m_3607_m1;
    _3607._m2 = in.m_3607_m2;
    _3607._m3 = in.m_3607_m3;
    _3607._m4 = in.m_3607_m4;
    _3607._m5 = in.m_3607_m5;
    _3607._m6 = in.m_3607_m6;
    _3607._m7 = in.m_3607_m7;
    _3607._m8 = in.m_3607_m8;
    _3607._m9 = in.m_3607_m9;
    _3607._m10 = in.m_3607_m10;
    _3607._m11 = in.m_3607_m11;
    do
    {
        out.m_3529 = gl_FragCoord.z;
        if (_335._m25 != 0)
        {
            out.m_3541 = float4(1.0);
            break;
        }
        bool _3546 = _1007._m14 == 0;
        bool _3554;
        if (_3546)
        {
            _3554 = (_1007._m7 & 24576) != 0;
        }
        else
        {
            _3554 = _3546;
        }
        bool _3561;
        if (_3554)
        {
            _3561 = (_1007._m7 & 112) == 0;
        }
        else
        {
            _3561 = _3554;
        }
        bool _3567;
        if (_3561)
        {
            _3567 = _2943._m2 >= 0;
        }
        else
        {
            _3567 = _3561;
        }
        if (_3567)
        {
            float2 _3578 = gl_FragCoord.xy / float2(_335._m0.zw);
            float2 _18373;
            if (_2943._m3 != 0)
            {
                float2 _15913 = _3578;
                _15913.x = 1.0 - _3578.x;
                _18373 = _15913;
            }
            else
            {
                _18373 = _3578;
            }
            float3 _3596 = float3(_18373, float(_2943._m2));
            out.m_3541 = float4(_3588.sample(_3588Smplr, _3596.xy, uint(rint(_3596.z))).xyz, 1.0);
            break;
        }
        float _4228;
        float3 _3612 = fast::normalize(-_3607._m2);
        float _3617 = length(_3607._m2);
        float2 _3624;
        _3624.x = _984.calculate_clamped_lod(_984Smplr, _3607._m6);
        _3624.y = _984.calculate_unclamped_lod(_984Smplr, _3607._m6);
        float2 _16552;
        do
        {
            _4228 = _1007._m12;
            if (_4228 == 0.0)
            {
                _16552 = _3607._m6;
                break;
            }
            float _4427 = 1.0 - fast::clamp((_3617 - _335._m17) * 0.001953125, 0.0, 1.0);
            if (_4427 <= 0.0)
            {
                _16552 = _3607._m6;
                break;
            }
            float3 _4260 = fast::normalize(_3612 * float3x3(_3607._m4, _3607._m5, _3607._m3));
            float2 _4273 = ((_4260.xy / float2(fast::max(_4260.z, 0.100000001490116119384765625))) * _4228) * _4228;
            float _4279 = length(_4273) / exp2(_3624.y);
            float _4283 = fast::clamp((_4279 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4427;
            if (_4283 <= 0.0)
            {
                _16552 = _3607._m6;
                break;
            }
            float _4303 = fast::clamp(ceil(((_4279 * _4283) * 2.0) * _335._m20), 1.0, 64.0 * _335._m20);
            float2 _4313 = (_4273 * _4283) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy));
            float2 _4316 = _4313 / float2(_4303);
            float _4318 = 1.0 / _4303;
            float2 _4328 = _3607._m6 + (_4313 * (1.0 - _1007._m13));
            float3 _4452 = float3(_4328, 1.0);
            float _4445 = 1.0 - _984.sample(_984Smplr, _4452.xy, uint(rint(_4452.z)), level(_3624.y)).w;
            float _16538;
            float _16539;
            float _16542;
            float _16544;
            float2 _16548;
            float2 _16550;
            float2 _16550_copy;
            _16550 = _4328;
            _16548 = _4328;
            _16544 = 0.0;
            _16542 = _4445;
            _16539 = _4445;
            _16538 = 0.0;
            for (int _16537 = 0; (_16537 < int(_4303)) && (_16538 < _16539); )
            {
                float2 _4352 = _16550 - _4316;
                float3 _4470 = float3(_4352, 1.0);
                _16550_copy = _16550;
                _16550 = _4352;
                _16548 = _16550_copy;
                _16544 = _16538;
                _16542 = _16539;
                _16539 = 1.0 - _984.sample(_984Smplr, _4470.xy, uint(rint(_4470.z)), level(_3624.y)).w;
                _16538 += _4318;
                _16537++;
                continue;
            }
            float _16541;
            float _16543;
            float _16545;
            float _16546;
            float2 _16547;
            float2 _16549;
            _16549 = _16550;
            _16547 = _16548;
            _16546 = _16538;
            _16545 = _16539;
            _16543 = _16544;
            _16541 = _16542;
            for (int _16540 = 0; _16540 < _335._m22; )
            {
                float2 _4373 = _16547 + _16549;
                float2 _4374 = _4373 * 0.5;
                float _4377 = _16543 + _16546;
                float _4378 = _4377 * 0.5;
                float3 _4488 = float3(_4374, 1.0);
                float _4481 = 1.0 - _984.sample(_984Smplr, _4488.xy, uint(rint(_4488.z)), level(_3624.y)).w;
                bool _4385 = _4378 < _4481;
                bool2 _18666 = bool2(_4385);
                _16549 = select(_4374, _16549, _18666);
                _16547 = select(_16547, _4374, _18666);
                _16546 = _4385 ? _16546 : _4378;
                _16545 = _4385 ? _16545 : _4481;
                _16543 = _4385 ? _4378 : _16543;
                _16541 = _4385 ? _4481 : _16541;
                _16540++;
                continue;
            }
            float _4401 = _16541 - _16543;
            _16552 = mix(_16547, _16549, float2(fast::clamp(_4401 / fast::max(_4401 - (_16545 - _16546), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3546)
        {
            float3 _4498 = float3(_16552, 0.0);
            float4 _4499 = _984.sample(_984Smplr, _4498.xy, uint(rint(_4498.z)));
            float4 _17628;
            if (_335._m26 == 2)
            {
                float3 _17626;
                do
                {
                    int3 _4559 = clamp(int3(floor(((_3607._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4586 = (((((_4559.z * int(_335._m5._m3.y)) + _4559.y) * int(_335._m5._m3.x)) + _4559.x) * 2) + 1;
                    if (_1335._m0[_4586] < 3)
                    {
                        _17626 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1335._m0[_4586] < 6)
                        {
                            _17626 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1335._m0[_4586] < 9)
                            {
                                _17626 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17626 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4508 = _17626 * (0.5 + dot(_4499.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15919 = _4499;
                _15919.x = _4508.x;
                _15919.y = _4508.y;
                _15919.z = _4508.z;
                _17628 = _15919;
            }
            else
            {
                _17628 = _4499;
            }
            out.m_3541 = _17628;
            out.m_3541 *= _3607._m8;
            float _4604 = _3617 - _335._m17;
            float _4606 = fast::clamp(_4604 * 0.0078125, 0.0, 1.0);
            bool _4611 = _4606 < 1.0;
            float4 _17674;
            float3 _17675;
            if ((_335._m27 > 0) || _4611)
            {
                float4 _17668;
                float3 _17669;
                if ((_1007._m14 & 131072) == 131072)
                {
                    _17669 = fast::normalize(_3607._m3);
                    _17668 = float4(_17628.xyz, powr(1.0 + _1007._m11, 4.0));
                }
                else
                {
                    float3 _4743 = float3(_16552, 1.0);
                    float3 _4754 = float3(_1007._m9, _1007._m9, 1.0);
                    float3 _4778 = float3(_16552, 2.0);
                    float4 _4779 = _984.sample(_984Smplr, _4778.xy, uint(rint(_4778.z)));
                    float2 _4811;
                    _4811.x = _984.calculate_clamped_lod(_984Smplr, _16552);
                    _4811.y = _984.calculate_unclamped_lod(_984Smplr, _16552);
                    float _4833 = powr(1.0 + (_1007._m11 * _4779.w), 4.0);
                    _17669 = fast::normalize(float3x3(_3607._m4, _3607._m5, _3607._m3) * (((_984.sample(_984Smplr, _4743.xy, uint(rint(_4743.z))).xyz * 2.0) - float3(1.0)) * _4754));
                    _17668 = float4(_4779.xyz * _1007._m10, _4833 * fast::min(1.0 / (1.0 + (_4833 * ((1.0 / fast::clamp(length(((_984.sample(_984Smplr, _4743.xy, uint(rint(_4743.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4754), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4833 * ((1.0 / fast::clamp(length(((_984.sample(_984Smplr, _4743.xy, uint(rint(_4743.z)), level(fast::max(1.0, _4811.x))).xyz * 2.0) - float3(1.0)) * _4754), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4885 = powr(fast::max(_17668.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15934 = _17668;
                _15934.x = _4885.x;
                _15934.y = _4885.y;
                _15934.z = _4885.z;
                _17675 = _17669;
                _17674 = _15934;
            }
            else
            {
                _17675 = _16504;
                _17674 = _16514;
            }
            float3 _17755;
            float3 _17756;
            float3 _17757;
            if (_4611)
            {
                float _4893 = fract(sin(dot(_3607._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4626 = sin(_4893);
                float _4628 = cos(_4893);
                float3 _5008 = fast::normalize(_3607._m1);
                float _5029 = 0.5 * _5008.z;
                float4 _5067 = _1424.sample(_1424Smplr, _3607._m7);
                float4 _5074 = _1424.sample(_1424Smplr, _3607._m7);
                float _5039 = fast::max(0.25, _5067.y) * (1.0 - (_5074.x * _335._m16));
                float3 _17686;
                _17686 = float3(0.0);
                for (int _17685 = 0; _17685 < _335._m27; )
                {
                    float3 _5127 = (_335._m29[_17685]._m1.xyz * _335._m29[_17685]._m1.w) * _335._m13;
                    _17686 += (powr(fast::max(mix(float3(dot(_5127, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5127, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17685]._m0.z, 0.0));
                    _17685++;
                    continue;
                }
                float3 _5062 = (powr(fast::max((powr(float3(2.0) + _907.sample(_907Smplr, _5008, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _5039, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5029)) + (((_17686 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5039), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5029));
                float3 _17698;
                float3 _17701;
                if (_335._m23 == 0)
                {
                    int3 _5168 = clamp(int3(floor(((_3607._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _5189 = ((((_5168.z * int(_335._m5._m3.y)) + _5168.y) * int(_335._m5._m3.x)) + _5168.x) * 2;
                    int _5195 = _5189 + 1;
                    float3 _17699;
                    float3 _17702;
                    _17702 = float3(0.0);
                    _17699 = float3(0.0);
                    float3 _18341;
                    float3 _18342;
                    for (int _17687 = 0; _17687 < _1335._m0[_5195]; _17702 = _18342, _17699 = _18341, _17687++)
                    {
                        int _4938 = _1335._m0[_5189] + _17687;
                        do
                        {
                            float3 _5235 = _2906._m1[_1352._m0[_4938]]._m0.xyz - _3607._m0;
                            float _5244 = fast::clamp(1.0 - (length(_5235) / _2906._m1[_1352._m0[_4938]]._m0.w), 0.0, 1.0);
                            if (_5244 <= 0.0)
                            {
                                _18342 = _17702;
                                _18341 = _17699;
                                break;
                            }
                            float3 _5258 = fast::normalize(_335._m2 * float4(_5235, 0.0)).xyz;
                            bool _5269 = _1007._m14 != 0;
                            float _5273 = dot(_5258, _17675);
                            float _18157;
                            if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _5269)
                            {
                                _18157 = abs(_5273);
                            }
                            else
                            {
                                _18157 = fast::max(0.0, _5273);
                            }
                            if ((_5244 * _18157) <= 0.0)
                            {
                                _18342 = _17702;
                                _18341 = _17699;
                                break;
                            }
                            float3 _5365 = (_2906._m1[_1352._m0[_4938]]._m1.xyz * _2906._m1[_1352._m0[_4938]]._m1.w) * _335._m13;
                            float3 _5378 = powr(fast::max(mix(float3(dot(_5365, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5365, float3(_335._m14)) * _5244, float3(0.0)), float3(2.2000000476837158203125));
                            float _18215;
                            do
                            {
                                if (_2906._m1[_1352._m0[_4938]]._m2.x < 0.0)
                                {
                                    _18215 = 1.0;
                                    break;
                                }
                                float2 _5441 = float2(int2(_2084.get_width(), _2084.get_height()));
                                float2 _5448 = _2906._m1[_1352._m0[_4938]]._m2 / _5441;
                                float3 _5458 = _3607._m0 - _2906._m1[_1352._m0[_4938]]._m0.xyz;
                                float _5470 = ((_2906._m1[_1352._m0[_4938]]._m0.w * 3.0) * (length(_5458) / _2906._m1[_1352._m0[_4938]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5492 = (_3607._m0 + ((_3607._m1 * _5470) * (1.0 - fast::max(dot(_3607._m1, fast::normalize(-_5458)), 0.0)))) - _2906._m1[_1352._m0[_4938]]._m0.xyz;
                                float _5498 = length(_5492) / _2906._m1[_1352._m0[_4938]]._m0.w;
                                float3 _5629 = abs(_5492);
                                float _5631 = _5629.x;
                                float _5633 = _5629.y;
                                bool _5634 = _5631 >= _5633;
                                bool _5642;
                                if (_5634)
                                {
                                    _5642 = _5631 >= _5629.z;
                                }
                                else
                                {
                                    _5642 = _5634;
                                }
                                int _18160;
                                if (_5642)
                                {
                                    _18160 = (_5492.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5668 = _5633 >= _5631;
                                    bool _5676;
                                    if (_5668)
                                    {
                                        _5676 = _5633 >= _5629.z;
                                    }
                                    else
                                    {
                                        _5676 = _5668;
                                    }
                                    int _18162;
                                    if (_5676)
                                    {
                                        _18162 = (_5492.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _18162 = (_5492.z > 0.0) ? 4 : 5;
                                    }
                                    _18160 = _18162;
                                }
                                float3 _18165;
                                float3 _18170;
                                if (_18160 == 0)
                                {
                                    _18170 = float3(0.0, -1.0, 0.0);
                                    _18165 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _18166;
                                    float3 _18171;
                                    if (_18160 == 1)
                                    {
                                        _18171 = float3(0.0, -1.0, 0.0);
                                        _18166 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _18167;
                                        float3 _18172;
                                        if (_18160 == 2)
                                        {
                                            _18172 = float3(0.0, 0.0, 1.0);
                                            _18167 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5740 = _18160 == 3;
                                            float3 _18168;
                                            if (_5740)
                                            {
                                                _18168 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _18168 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18160 == 4));
                                            }
                                            _18172 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5740));
                                            _18167 = _18168;
                                        }
                                        _18171 = _18172;
                                        _18166 = _18167;
                                    }
                                    _18170 = _18171;
                                    _18165 = _18166;
                                }
                                float2 _5510 = float2(0.5) / _5441;
                                float2 _5513 = _5448 + _5510;
                                float2 _5519 = (_5448 + float2(0.03125)) - _5510;
                                float _5526 = _5244 * fast::clamp(1.0 - (_3617 * 0.00048828125), 0.0, 1.0);
                                int _18175;
                                if (_5526 > 0.300000011920928955078125)
                                {
                                    _18175 = 1;
                                }
                                else
                                {
                                    _18175 = (_5526 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5539 = max(1, (_335._m18 / _18175));
                                float _18177;
                                _18177 = 0.0;
                                float _5613;
                                for (int _18176 = 0; _18176 < _5539; _18177 = _5613, _18176++)
                                {
                                    float3 _5585 = _5492 + (((_18165 * ((_4628 * _2351[_18176].x) - (_4626 * _2351[_18176].y))) - (_18170 * ((_4626 * _2351[_18176].x) + (_4628 * _2351[_18176].y)))) * _5470);
                                    float3 _5757 = abs(_5585);
                                    float _5759 = _5757.x;
                                    float _5761 = _5757.y;
                                    bool _5762 = _5759 >= _5761;
                                    bool _5770;
                                    if (_5762)
                                    {
                                        _5770 = _5759 >= _5757.z;
                                    }
                                    else
                                    {
                                        _5770 = _5762;
                                    }
                                    float _18178;
                                    float _18183;
                                    float _18188;
                                    int _18193;
                                    if (_5770)
                                    {
                                        bool _5776 = _5585.x > 0.0;
                                        float _18179;
                                        if (_5776)
                                        {
                                            _18179 = -_5585.z;
                                        }
                                        else
                                        {
                                            _18179 = _5585.z;
                                        }
                                        _18193 = _5776 ? 0 : 1;
                                        _18188 = _5759;
                                        _18183 = -_5585.y;
                                        _18178 = _18179;
                                    }
                                    else
                                    {
                                        bool _5796 = _5761 >= _5759;
                                        bool _5804;
                                        if (_5796)
                                        {
                                            _5804 = _5761 >= _5757.z;
                                        }
                                        else
                                        {
                                            _5804 = _5796;
                                        }
                                        float _18180;
                                        float _18185;
                                        float _18190;
                                        int _18195;
                                        if (_5804)
                                        {
                                            bool _5810 = _5585.y > 0.0;
                                            float _18186;
                                            if (_5810)
                                            {
                                                _18186 = _5585.z;
                                            }
                                            else
                                            {
                                                _18186 = -_5585.z;
                                            }
                                            _18195 = _5810 ? 2 : 3;
                                            _18190 = _5761;
                                            _18185 = _18186;
                                            _18180 = _5585.x;
                                        }
                                        else
                                        {
                                            bool _5828 = _5585.z > 0.0;
                                            float _18182;
                                            if (_5828)
                                            {
                                                _18182 = _5585.x;
                                            }
                                            else
                                            {
                                                _18182 = -_5585.x;
                                            }
                                            _18195 = _5828 ? 4 : 5;
                                            _18190 = _5757.z;
                                            _18185 = -_5585.y;
                                            _18180 = _18182;
                                        }
                                        _18193 = _18195;
                                        _18188 = _18190;
                                        _18183 = _18185;
                                        _18178 = _18180;
                                    }
                                    float2 _5853 = (float2(_18178, _18183) / float2(2.0 * _18188)) + float2(0.5);
                                    _5853.y = 1.0 - _5853.y;
                                    float3 _5609 = float3(fast::clamp(_5448 + (_5853 * float2(0.03125)), _5513, _5519), _5498);
                                    float _18198;
                                    do
                                    {
                                        if (_18193 == 0)
                                        {
                                            _18198 = _2084.sample_compare(_2084Smplr, _5609.xy, _5498);
                                            break;
                                        }
                                        else
                                        {
                                            if (_18193 == 1)
                                            {
                                                _18198 = _2095.sample_compare(_2095Smplr, _5609.xy, _5498);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18193 == 2)
                                                {
                                                    _18198 = _2106.sample_compare(_2106Smplr, _5609.xy, _5498);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18193 == 3)
                                                    {
                                                        _18198 = _2117.sample_compare(_2117Smplr, _5609.xy, _5498);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18193 == 4)
                                                        {
                                                            _18198 = _2128.sample_compare(_2128Smplr, _5609.xy, _5498);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _18198 = _2135.sample_compare(_2135Smplr, _5609.xy, _5498);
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
                                    _5613 = _18177 + _18198;
                                }
                                _18215 = _18177 / float(_5539);
                                break;
                            } while(false);
                            if (_18215 <= 0.0)
                            {
                                _18342 = _17702;
                                _18341 = _17699;
                                break;
                            }
                            bool _5306 = !_5269;
                            bool _5312;
                            if (_5306)
                            {
                                _5312 = _335._m19 != 0;
                            }
                            else
                            {
                                _5312 = _5306;
                            }
                            float _18328;
                            if (_5312)
                            {
                                float _18295;
                                do
                                {
                                    float3 _5947 = fast::normalize(float3(dot(_5258, _3607._m4), dot(_5258, _3607._m5), dot(_5258, _3607._m3)));
                                    float2 _5960 = ((_5947.xy / float2(fast::max(_5947.z, 0.100000001490116119384765625))) * _4228) * _4228;
                                    float _5966 = length(_5960) / exp2(_3624.y);
                                    float _6068 = fast::clamp((_5966 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6068 <= 0.0)
                                    {
                                        _18295 = 1.0;
                                        break;
                                    }
                                    float3 _6075 = float3(_16552, 1.0);
                                    float4 _6077 = _984.sample(_984Smplr, _6075.xy, uint(rint(_6075.z)), level(_3624.y));
                                    float _6078 = _6077.w;
                                    float _5979 = 1.0 - _6078;
                                    float _5982 = _6068 * _5979;
                                    float _5999 = fast::clamp(ceil(((_5966 * _5982) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                    float3 _6016 = float3((_5960 * _5982) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _5979) / float3(_5999);
                                    float _18290;
                                    float3 _18293;
                                    _18293 = float3(_16552, _6078);
                                    _18290 = 0.0;
                                    int _18289 = 0;
                                    for (;;)
                                    {
                                        bool _6028 = _18289 < int(_5999);
                                        bool _6034;
                                        if (_6028)
                                        {
                                            _6034 = (_18290 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6034 = _6028;
                                        }
                                        if (_6034)
                                        {
                                            float3 _6038 = _18293 + _6016;
                                            float3 _6085 = float3(_6038.xy, 1.0);
                                            _18293 = _6038;
                                            _18290 = fast::max(_18290, _984.sample(_984Smplr, _6085.xy, uint(rint(_6085.z)), level(_3624.y)).w - _6038.z);
                                            _18289++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _18295 = fast::clamp(1.0 - (_18290 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5319 = _18215 * _18295;
                                if (_5319 <= 0.0)
                                {
                                    _18342 = _17702;
                                    _18341 = _17699;
                                    break;
                                }
                                _18328 = _5319;
                            }
                            else
                            {
                                _18328 = _18215;
                            }
                            _18342 = _17702 + ((_5378 * _18157) * _18328);
                            _18341 = _17699 + (((_5378 * _18328) * _17674.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5258 + _3612), _17675)), _17674.w));
                            break;
                        } while(false);
                    }
                    _17701 = _17702;
                    _17698 = _17699;
                }
                else
                {
                    _17701 = float3(0.0);
                    _17698 = float3(0.0);
                }
                float3 _17697;
                float3 _17700;
                _17700 = _17701;
                _17697 = _17698;
                spvUnsafeArray<uint4, 4> _4906;
                float3 _18471;
                float3 _18472;
                for (int _17688 = 0; _17688 < _2936._m0; _17700 = _18472, _17697 = _18471, _17688++)
                {
                    _4906[0] = _2943._m1[0u];
                    _4906[1] = _2943._m1[1u];
                    _4906[2] = _2943._m1[2u];
                    _4906[3] = _2943._m1[3u];
                    if ((_4906[_17688 >> 7][(_17688 >> 5) & 3] & (1u << uint(_17688 & 31))) != 0u)
                    {
                        float3 _18124;
                        float3 _18125;
                        do
                        {
                            float3 _6161 = _2936._m1[_17688]._m0.xyz - _3607._m0;
                            float _6170 = fast::clamp(1.0 - (length(_6161) / _2936._m1[_17688]._m0.w), 0.0, 1.0);
                            if (_6170 <= 0.0)
                            {
                                _18125 = _17700;
                                _18124 = _17697;
                                break;
                            }
                            float3 _6184 = fast::normalize(_335._m2 * float4(_6161, 0.0)).xyz;
                            bool _6195 = _1007._m14 != 0;
                            float _6199 = dot(_6184, _17675);
                            float _17940;
                            if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _6195)
                            {
                                _17940 = abs(_6199);
                            }
                            else
                            {
                                _17940 = fast::max(0.0, _6199);
                            }
                            if ((_6170 * _17940) <= 0.0)
                            {
                                _18125 = _17700;
                                _18124 = _17697;
                                break;
                            }
                            float3 _6291 = (_2936._m1[_17688]._m1.xyz * _2936._m1[_17688]._m1.w) * _335._m13;
                            float3 _6304 = powr(fast::max(mix(float3(dot(_6291, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6291, float3(_335._m14)) * _6170, float3(0.0)), float3(2.2000000476837158203125));
                            float _17998;
                            do
                            {
                                if (_2936._m1[_17688]._m2.x < 0.0)
                                {
                                    _17998 = 1.0;
                                    break;
                                }
                                float2 _6367 = float2(int2(_2084.get_width(), _2084.get_height()));
                                float2 _6374 = _2936._m1[_17688]._m2 / _6367;
                                float3 _6384 = _3607._m0 - _2936._m1[_17688]._m0.xyz;
                                float _6396 = ((_2936._m1[_17688]._m0.w * 3.0) * (length(_6384) / _2936._m1[_17688]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6418 = (_3607._m0 + ((_3607._m1 * _6396) * (1.0 - fast::max(dot(_3607._m1, fast::normalize(-_6384)), 0.0)))) - _2936._m1[_17688]._m0.xyz;
                                float _6424 = length(_6418) / _2936._m1[_17688]._m0.w;
                                float3 _6555 = abs(_6418);
                                float _6557 = _6555.x;
                                float _6559 = _6555.y;
                                bool _6560 = _6557 >= _6559;
                                bool _6568;
                                if (_6560)
                                {
                                    _6568 = _6557 >= _6555.z;
                                }
                                else
                                {
                                    _6568 = _6560;
                                }
                                int _17943;
                                if (_6568)
                                {
                                    _17943 = (_6418.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6594 = _6559 >= _6557;
                                    bool _6602;
                                    if (_6594)
                                    {
                                        _6602 = _6559 >= _6555.z;
                                    }
                                    else
                                    {
                                        _6602 = _6594;
                                    }
                                    int _17945;
                                    if (_6602)
                                    {
                                        _17945 = (_6418.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17945 = (_6418.z > 0.0) ? 4 : 5;
                                    }
                                    _17943 = _17945;
                                }
                                float3 _17948;
                                float3 _17953;
                                if (_17943 == 0)
                                {
                                    _17953 = float3(0.0, -1.0, 0.0);
                                    _17948 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17949;
                                    float3 _17954;
                                    if (_17943 == 1)
                                    {
                                        _17954 = float3(0.0, -1.0, 0.0);
                                        _17949 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17950;
                                        float3 _17955;
                                        if (_17943 == 2)
                                        {
                                            _17955 = float3(0.0, 0.0, 1.0);
                                            _17950 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6666 = _17943 == 3;
                                            float3 _17951;
                                            if (_6666)
                                            {
                                                _17951 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17951 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17943 == 4));
                                            }
                                            _17955 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6666));
                                            _17950 = _17951;
                                        }
                                        _17954 = _17955;
                                        _17949 = _17950;
                                    }
                                    _17953 = _17954;
                                    _17948 = _17949;
                                }
                                float2 _6436 = float2(0.5) / _6367;
                                float2 _6439 = _6374 + _6436;
                                float2 _6445 = (_6374 + float2(0.03125)) - _6436;
                                float _6452 = _6170 * fast::clamp(1.0 - (_3617 * 0.00048828125), 0.0, 1.0);
                                int _17958;
                                if (_6452 > 0.300000011920928955078125)
                                {
                                    _17958 = 1;
                                }
                                else
                                {
                                    _17958 = (_6452 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6465 = max(1, (_335._m18 / _17958));
                                float _17960;
                                _17960 = 0.0;
                                float _6539;
                                for (int _17959 = 0; _17959 < _6465; _17960 = _6539, _17959++)
                                {
                                    float3 _6511 = _6418 + (((_17948 * ((_4628 * _2351[_17959].x) - (_4626 * _2351[_17959].y))) - (_17953 * ((_4626 * _2351[_17959].x) + (_4628 * _2351[_17959].y)))) * _6396);
                                    float3 _6683 = abs(_6511);
                                    float _6685 = _6683.x;
                                    float _6687 = _6683.y;
                                    bool _6688 = _6685 >= _6687;
                                    bool _6696;
                                    if (_6688)
                                    {
                                        _6696 = _6685 >= _6683.z;
                                    }
                                    else
                                    {
                                        _6696 = _6688;
                                    }
                                    float _17961;
                                    float _17966;
                                    float _17971;
                                    int _17976;
                                    if (_6696)
                                    {
                                        bool _6702 = _6511.x > 0.0;
                                        float _17962;
                                        if (_6702)
                                        {
                                            _17962 = -_6511.z;
                                        }
                                        else
                                        {
                                            _17962 = _6511.z;
                                        }
                                        _17976 = _6702 ? 0 : 1;
                                        _17971 = _6685;
                                        _17966 = -_6511.y;
                                        _17961 = _17962;
                                    }
                                    else
                                    {
                                        bool _6722 = _6687 >= _6685;
                                        bool _6730;
                                        if (_6722)
                                        {
                                            _6730 = _6687 >= _6683.z;
                                        }
                                        else
                                        {
                                            _6730 = _6722;
                                        }
                                        float _17963;
                                        float _17968;
                                        float _17973;
                                        int _17978;
                                        if (_6730)
                                        {
                                            bool _6736 = _6511.y > 0.0;
                                            float _17969;
                                            if (_6736)
                                            {
                                                _17969 = _6511.z;
                                            }
                                            else
                                            {
                                                _17969 = -_6511.z;
                                            }
                                            _17978 = _6736 ? 2 : 3;
                                            _17973 = _6687;
                                            _17968 = _17969;
                                            _17963 = _6511.x;
                                        }
                                        else
                                        {
                                            bool _6754 = _6511.z > 0.0;
                                            float _17965;
                                            if (_6754)
                                            {
                                                _17965 = _6511.x;
                                            }
                                            else
                                            {
                                                _17965 = -_6511.x;
                                            }
                                            _17978 = _6754 ? 4 : 5;
                                            _17973 = _6683.z;
                                            _17968 = -_6511.y;
                                            _17963 = _17965;
                                        }
                                        _17976 = _17978;
                                        _17971 = _17973;
                                        _17966 = _17968;
                                        _17961 = _17963;
                                    }
                                    float2 _6779 = (float2(_17961, _17966) / float2(2.0 * _17971)) + float2(0.5);
                                    _6779.y = 1.0 - _6779.y;
                                    float3 _6535 = float3(fast::clamp(_6374 + (_6779 * float2(0.03125)), _6439, _6445), _6424);
                                    float _17981;
                                    do
                                    {
                                        if (_17976 == 0)
                                        {
                                            _17981 = _2084.sample_compare(_2084Smplr, _6535.xy, _6424);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17976 == 1)
                                            {
                                                _17981 = _2095.sample_compare(_2095Smplr, _6535.xy, _6424);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17976 == 2)
                                                {
                                                    _17981 = _2106.sample_compare(_2106Smplr, _6535.xy, _6424);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17976 == 3)
                                                    {
                                                        _17981 = _2117.sample_compare(_2117Smplr, _6535.xy, _6424);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17976 == 4)
                                                        {
                                                            _17981 = _2128.sample_compare(_2128Smplr, _6535.xy, _6424);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17981 = _2135.sample_compare(_2135Smplr, _6535.xy, _6424);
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
                                    _6539 = _17960 + _17981;
                                }
                                _17998 = _17960 / float(_6465);
                                break;
                            } while(false);
                            if (_17998 <= 0.0)
                            {
                                _18125 = _17700;
                                _18124 = _17697;
                                break;
                            }
                            bool _6232 = !_6195;
                            bool _6238;
                            if (_6232)
                            {
                                _6238 = _335._m19 != 0;
                            }
                            else
                            {
                                _6238 = _6232;
                            }
                            float _18111;
                            if (_6238)
                            {
                                float _18078;
                                do
                                {
                                    float3 _6873 = fast::normalize(float3(dot(_6184, _3607._m4), dot(_6184, _3607._m5), dot(_6184, _3607._m3)));
                                    float2 _6886 = ((_6873.xy / float2(fast::max(_6873.z, 0.100000001490116119384765625))) * _4228) * _4228;
                                    float _6892 = length(_6886) / exp2(_3624.y);
                                    float _6994 = fast::clamp((_6892 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6994 <= 0.0)
                                    {
                                        _18078 = 1.0;
                                        break;
                                    }
                                    float3 _7001 = float3(_16552, 1.0);
                                    float4 _7003 = _984.sample(_984Smplr, _7001.xy, uint(rint(_7001.z)), level(_3624.y));
                                    float _7004 = _7003.w;
                                    float _6905 = 1.0 - _7004;
                                    float _6908 = _6994 * _6905;
                                    float _6925 = fast::clamp(ceil(((_6892 * _6908) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                    float3 _6942 = float3((_6886 * _6908) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _6905) / float3(_6925);
                                    float _18073;
                                    float3 _18076;
                                    _18076 = float3(_16552, _7004);
                                    _18073 = 0.0;
                                    int _18072 = 0;
                                    for (;;)
                                    {
                                        bool _6954 = _18072 < int(_6925);
                                        bool _6960;
                                        if (_6954)
                                        {
                                            _6960 = (_18073 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6960 = _6954;
                                        }
                                        if (_6960)
                                        {
                                            float3 _6964 = _18076 + _6942;
                                            float3 _7011 = float3(_6964.xy, 1.0);
                                            _18076 = _6964;
                                            _18073 = fast::max(_18073, _984.sample(_984Smplr, _7011.xy, uint(rint(_7011.z)), level(_3624.y)).w - _6964.z);
                                            _18072++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _18078 = fast::clamp(1.0 - (_18073 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6245 = _17998 * _18078;
                                if (_6245 <= 0.0)
                                {
                                    _18125 = _17700;
                                    _18124 = _17697;
                                    break;
                                }
                                _18111 = _6245;
                            }
                            else
                            {
                                _18111 = _17998;
                            }
                            _18125 = _17700 + ((_6304 * _17940) * _18111);
                            _18124 = _17697 + (((_6304 * _18111) * _17674.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6184 + _3612), _17675)), _17674.w));
                            break;
                        } while(false);
                        _18472 = _18125;
                        _18471 = _18124;
                    }
                    else
                    {
                        _18472 = _17700;
                        _18471 = _17697;
                    }
                }
                float3 _17751;
                do
                {
                    float4 _7134 = _1409.sample(_1409Smplr, _3607._m7);
                    float3 _7142 = ((_7134.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _7060 = length(_7142);
                    if (_7060 == 0.0)
                    {
                        _17751 = _17700;
                        break;
                    }
                    float _7086 = _7060 * ((dot(_3607._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _7142)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7086 == 0.0)
                    {
                        _17751 = _17700;
                        break;
                    }
                    float3 _7102 = (_3607._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _7157 = floor(_7102);
                    float3 _7160 = _7102 - _7157;
                    float3 _7168 = (_7160 * _7160) * (float3(3.0) - (_7160 * 2.0));
                    float3 _7242 = fract(_7157 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7251 = _7242 + float3(dot(_7242, _7242.yxz + float3(19.1900005340576171875)));
                    float _7253 = _7251.x;
                    float _7255 = _7251.y;
                    float _7258 = _7251.z;
                    float3 _7285 = fract((_7157 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7294 = _7285 + float3(dot(_7285, _7285.yxz + float3(19.1900005340576171875)));
                    float _7296 = _7294.x;
                    float _7298 = _7294.y;
                    float _7301 = _7294.z;
                    float _7182 = _7168.x;
                    float3 _7328 = fract((_7157 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7337 = _7328 + float3(dot(_7328, _7328.yxz + float3(19.1900005340576171875)));
                    float _7339 = _7337.x;
                    float _7341 = _7337.y;
                    float _7344 = _7337.z;
                    float3 _7371 = fract((_7157 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7380 = _7371 + float3(dot(_7371, _7371.yxz + float3(19.1900005340576171875)));
                    float _7382 = _7380.x;
                    float _7384 = _7380.y;
                    float _7387 = _7380.z;
                    float _7200 = _7168.z;
                    float3 _7414 = fract((_7157 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7423 = _7414 + float3(dot(_7414, _7414.yxz + float3(19.1900005340576171875)));
                    float _7425 = _7423.x;
                    float _7427 = _7423.y;
                    float _7430 = _7423.z;
                    float3 _7457 = fract((_7157 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7466 = _7457 + float3(dot(_7457, _7457.yxz + float3(19.1900005340576171875)));
                    float _7468 = _7466.x;
                    float _7470 = _7466.y;
                    float _7473 = _7466.z;
                    float3 _7500 = fract((_7157 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7509 = _7500 + float3(dot(_7500, _7500.yxz + float3(19.1900005340576171875)));
                    float _7511 = _7509.x;
                    float _7513 = _7509.y;
                    float _7516 = _7509.z;
                    float3 _7543 = fract((_7157 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7552 = _7543 + float3(dot(_7543, _7543.yxz + float3(19.1900005340576171875)));
                    float _7554 = _7552.x;
                    float _7556 = _7552.y;
                    float _7559 = _7552.z;
                    float _7237 = mix(mix(mix(dot(_7160, float3(-1.0) + (fract(float3((_7253 + _7255) * _7258, (_7253 + _7258) * _7255, (_7255 + _7258) * _7253)) * 2.0)), dot(_7160 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7296 + _7298) * _7301, (_7296 + _7301) * _7298, (_7298 + _7301) * _7296)) * 2.0)), _7182), mix(dot(_7160 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7339 + _7341) * _7344, (_7339 + _7344) * _7341, (_7341 + _7344) * _7339)) * 2.0)), dot(_7160 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7382 + _7384) * _7387, (_7382 + _7387) * _7384, (_7384 + _7387) * _7382)) * 2.0)), _7182), _7200), mix(mix(dot(_7160 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7425 + _7427) * _7430, (_7425 + _7430) * _7427, (_7427 + _7430) * _7425)) * 2.0)), dot(_7160 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7468 + _7470) * _7473, (_7468 + _7473) * _7470, (_7470 + _7473) * _7468)) * 2.0)), _7182), mix(dot(_7160 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7511 + _7513) * _7516, (_7511 + _7516) * _7513, (_7513 + _7516) * _7511)) * 2.0)), dot(_7160 - float3(1.0), float3(-1.0) + (fract(float3((_7554 + _7556) * _7559, (_7554 + _7559) * _7556, (_7556 + _7559) * _7554)) * 2.0)), _7182), _7200), _7168.y);
                    _17751 = _17700 + fast::max(float3(0.0), ((_5062 + _17700) * _7086) * fast::clamp(powr(1.019999980926513671875 - abs(_7237), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _4640 = float3(_4606);
                _17757 = mix(_5062, _3607._m9, _4640);
                _17756 = mix(_17751, _3607._m10, _4640);
                _17755 = _17697 * (1.0 - _4606);
            }
            else
            {
                _17757 = _3607._m9;
                _17756 = _3607._m10;
                _17755 = float3(0.0);
            }
            bool _7609 = (_1007._m7 & 112) != int(0u);
            bool _7613 = (_1007._m7 & 8) != int(0u);
            bool _7616 = _1007._m14 != 0;
            float _7754 = 1.0 - fast::clamp(_4604 * 0.001953125, 0.0, 1.0);
            float3 _17770;
            float3 _17771;
            _17771 = _17756;
            _17770 = _17755;
            float3 _18485;
            float3 _18486;
            float _18550;
            float _17813;
            for (int _17769 = 0; _17769 < _335._m27; _17813 = _18550, _17771 = _18486, _17770 = _18485, _17769++)
            {
                float3 _7638 = fast::normalize(_335._m2 * float4(_335._m29[_17769]._m0.xyz, 0.0)).xyz;
                float _7642 = dot(_7638, _17675);
                float _17781;
                if ((_7609 || _7613) || _7616)
                {
                    _17781 = abs(_7642);
                }
                else
                {
                    _17781 = fast::max(0.0, _7642);
                }
                if (_17781 <= 0.0)
                {
                    _18550 = _17813;
                    _18486 = _17771;
                    _18485 = _17770;
                    continue;
                }
                float _17832;
                if (_335._m29[_17769]._m5 > 0.0)
                {
                    float _7798 = mix(1.0, _1602.sample(_1602Smplr, (((_3607._m0.xy + (_335._m41.xy * (_335._m41.z - _3607._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17769]._m5 * fast::clamp(1.0 - ((_3607._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    if (_7798 <= 0.0)
                    {
                        _18550 = _17813;
                        _18486 = _17771;
                        _18485 = _17770;
                        continue;
                    }
                    _17832 = _7798;
                }
                else
                {
                    _17832 = 1.0;
                }
                float3 _7678 = fast::normalize(_3607._m1);
                float _17808;
                do
                {
                    if (_335._m29[_17769]._m3 == 0)
                    {
                        _17808 = 1.0;
                        break;
                    }
                    float2 _7850 = float2(1.0) / float2(int3(_1718.get_width(), _1718.get_height(), _1718.get_array_size()).xy);
                    bool _17800;
                    float _17809;
                    int _17784 = 0;
                    for (;;)
                    {
                        if (_17784 < _335._m29[_17769]._m3)
                        {
                            int _7933 = _17784 / 4;
                            int _7935 = spvSMod(_17784, 4);
                            float4 _7951 = _335._m29[_17769]._m7[_17784] * float4(_3607._m0 + (_7678 * _335._m29[_17769]._m2[_7933][_7935]), 1.0);
                            float _7954 = _7951.x * 0.5;
                            float _7955 = _7954 + 0.5;
                            float _7958 = _7951.y * 0.5;
                            float _7959 = 0.5 - _7958;
                            float _7961 = _7951.z;
                            float3 _7962 = float3(_7955, _7959, _7961);
                            float _7978 = _7850.x * 2.0;
                            float _7979 = fast::min(fast::min(_7955, _7959), fast::min(0.5 - _7954, _7958 + 0.5)) - _7978;
                            if ((isunordered(_7979, 0.0) || _7979 < 0.0))
                            {
                                _17784++;
                                continue;
                            }
                            float _8027 = float(_335._m29[_17769]._m4 + _17784);
                            int _17785;
                            float _17786;
                            _17786 = 0.0;
                            _17785 = -1;
                            float _17807;
                            for (; _17785 <= 1; _17786 = _17807, _17785++)
                            {
                                _17807 = _17786;
                                for (int _17805 = -1; _17805 <= 1; )
                                {
                                    float4 _8054 = float4(_7962.xy + (float2(float(_17785), float(_17805)) * _7850), _8027, _7961);
                                    _17807 += _1718.sample_compare(_1718Smplr, _8054.xy, uint(rint(_8054.z)), _7961);
                                    _17805++;
                                    continue;
                                }
                            }
                            float _8068 = _17786 * 0.111111111938953399658203125;
                            int _7999 = _17784 + 1;
                            bool _8005 = _335._m29[_17769]._m6 > 0.0;
                            float _17787;
                            if ((_7999 == _335._m29[_17769]._m3) && _8005)
                            {
                                _17787 = mix(1.0, _8068, fast::clamp(_7979 / _335._m29[_17769]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17787 = _8068;
                            }
                            float _7875 = _7979 * 10.0;
                            bool _7877 = _7875 < 1.0;
                            bool _7884;
                            if (_7877)
                            {
                                _7884 = _7999 < _335._m29[_17769]._m3;
                            }
                            else
                            {
                                _7884 = _7877;
                            }
                            float _17797;
                            if (_7884)
                            {
                                float4 _8093 = _335._m29[_17769]._m7[_7999] * float4(_3607._m0 + (_7678 * _335._m29[_17769]._m2[_7999 / 4][spvSMod(_7999, 4)]), 1.0);
                                float _8096 = _8093.x * 0.5;
                                float _8097 = _8096 + 0.5;
                                float _8100 = _8093.y * 0.5;
                                float _8101 = 0.5 - _8100;
                                float _8103 = _8093.z;
                                float3 _8104 = float3(_8097, _8101, _8103);
                                float _8121 = fast::min(fast::min(_8097, _8101), fast::min(0.5 - _8096, _8100 + 0.5)) - _7978;
                                float _17798;
                                if (_8121 >= 0.0)
                                {
                                    float _8169 = float(_335._m29[_17769]._m4 + _7999);
                                    int _17792;
                                    float _17793;
                                    _17793 = 0.0;
                                    _17792 = -1;
                                    float _17804;
                                    for (; _17792 <= 1; _17793 = _17804, _17792++)
                                    {
                                        _17804 = _17793;
                                        for (int _17802 = -1; _17802 <= 1; )
                                        {
                                            float4 _8196 = float4(_8104.xy + (float2(float(_17792), float(_17802)) * _7850), _8169, _8103);
                                            _17804 += _1718.sample_compare(_1718Smplr, _8196.xy, uint(rint(_8196.z)), _8103);
                                            _17802++;
                                            continue;
                                        }
                                    }
                                    float _8210 = _17793 * 0.111111111938953399658203125;
                                    float _17794;
                                    if (((_17784 + 2) == _335._m29[_17769]._m3) && _8005)
                                    {
                                        _17794 = mix(1.0, _8210, fast::clamp(_8121 / _335._m29[_17769]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17794 = _8210;
                                    }
                                    _17798 = mix(_17794, _17787, _7875);
                                }
                                else
                                {
                                    float _17799;
                                    if (_8005)
                                    {
                                        _17799 = mix(1.0, _17787, _7875);
                                    }
                                    else
                                    {
                                        _17799 = _17787;
                                    }
                                    _17798 = _17799;
                                }
                                _17797 = _17798;
                            }
                            else
                            {
                                _17797 = _17787;
                            }
                            _17809 = _17797;
                            _17800 = true;
                            break;
                        }
                        else
                        {
                            _17809 = _17813;
                            _17800 = false;
                            break;
                        }
                    }
                    if (_17800)
                    {
                        _17808 = _17809;
                        break;
                    }
                    _17808 = 1.0;
                    break;
                } while(false);
                float _7684 = _17832 * _17808;
                if (_7684 <= 0.0)
                {
                    _18550 = _17808;
                    _18486 = _17771;
                    _18485 = _17770;
                    continue;
                }
                bool _7690 = !_7616;
                bool _7696;
                if (_7690)
                {
                    _7696 = _335._m19 != 0;
                }
                else
                {
                    _7696 = _7690;
                }
                bool _7702;
                if (_7696)
                {
                    _7702 = _4228 != 0.0;
                }
                else
                {
                    _7702 = _7696;
                }
                float _17930;
                if (_7702 && (_7754 > 0.0))
                {
                    float _17885;
                    do
                    {
                        float3 _8248 = fast::normalize(float3(dot(_7638, _3607._m4), dot(_7638, _3607._m5), dot(_7638, _3607._m3)));
                        float2 _8261 = ((_8248.xy / float2(fast::max(_8248.z, 0.100000001490116119384765625))) * _4228) * _4228;
                        float _8267 = length(_8261) / exp2(_3624.y);
                        float _8369 = fast::clamp((_8267 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                        if (_8369 <= 0.0)
                        {
                            _17885 = 1.0;
                            break;
                        }
                        float3 _8376 = float3(_16552, 1.0);
                        float4 _8378 = _984.sample(_984Smplr, _8376.xy, uint(rint(_8376.z)), level(_3624.y));
                        float _8379 = _8378.w;
                        float _8280 = 1.0 - _8379;
                        float _8283 = _8369 * _8280;
                        float _8300 = fast::clamp(ceil(((_8267 * _8283) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                        float3 _8317 = float3((_8261 * _8283) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _8280) / float3(_8300);
                        float _17880;
                        float3 _17883;
                        _17883 = float3(_16552, _8379);
                        _17880 = 0.0;
                        int _17879 = 0;
                        for (;;)
                        {
                            bool _8329 = _17879 < int(_8300);
                            bool _8335;
                            if (_8329)
                            {
                                _8335 = (_17880 * 32.0) < 1.0;
                            }
                            else
                            {
                                _8335 = _8329;
                            }
                            if (_8335)
                            {
                                float3 _8339 = _17883 + _8317;
                                float3 _8386 = float3(_8339.xy, 1.0);
                                _17883 = _8339;
                                _17880 = fast::max(_17880, _984.sample(_984Smplr, _8386.xy, uint(rint(_8386.z)), level(_3624.y)).w - _8339.z);
                                _17879++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        _17885 = fast::clamp(1.0 - (_17880 * 32.0), 0.0, 1.0);
                        break;
                    } while(false);
                    float _7714 = _7684 * mix(1.0, _17885, _7754);
                    if (_7714 <= 0.0)
                    {
                        _18550 = _17808;
                        _18486 = _17771;
                        _18485 = _17770;
                        continue;
                    }
                    _17930 = _7714;
                }
                else
                {
                    _17930 = _7684;
                }
                float3 _8409 = (_335._m29[_17769]._m1.xyz * _335._m29[_17769]._m1.w) * _335._m13;
                float3 _8422 = powr(fast::max(mix(float3(dot(_8409, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8409, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _18550 = _17808;
                _18486 = _17771 + ((_8422 * _17781) * _17930);
                _18485 = _17770 + (((_8422 * _17930) * _17674.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7638 + _3612), _17675)), _17674.w));
            }
            float4 _3682 = out.m_3541;
            float3 _8470 = powr(fast::max((powr(fast::max(_3682.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_17757 + _17771)) + _17770, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3541.x = _8470.x;
            out.m_3541.y = _8470.y;
            out.m_3541.z = _8470.z;
            float4 _3695 = out.m_3541;
            float _8478 = _335._m6.w * _335._m34;
            float3 _8552 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8553 = -_8552;
            float _8505 = _8553.z;
            float _8509 = fast::min(_8505, _3607._m0.z);
            float _8513 = fast::max(_8505, _3607._m0.z);
            float _8516 = _8513 - _8509;
            float _17772;
            if (_8516 > 1.0)
            {
                _17772 = ((fast::min(_8513, _335._m35) - fast::min(_8509, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8509, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8513, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8516;
            }
            else
            {
                _17772 = exp((-fast::max((0.5 * (_8509 + _8513)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3708 = mix(_3695.xyz, _335._m6.xyz, float3(_8478 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3617 * mix(_17772, 1.0, _335._m36))));
            out.m_3541.x = _3708.x;
            out.m_3541.y = _3708.y;
            out.m_3541.z = _3708.z;
            float _17777;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _17777 = 0.0;
                    break;
                }
                float _17773;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _17773 = 0.0;
                        break;
                    }
                    _17773 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8553, _3607._m0));
                    break;
                } while(false);
                float _17776;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _17776 = 0.0;
                        break;
                    }
                    float _17775;
                    _17775 = 0.0;
                    for (int _17774 = 0; _17774 < 16; )
                    {
                        float2 _8720 = mix(_8553.xy, _3607._m0.xy, float2((float(_17774) + 0.5) * 0.0625));
                        float2 _8731 = fast::min(_8720 - _335._m8.xy, _335._m8.zw - _8720);
                        _17775 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8731.x, _8731.y)));
                        _17774++;
                        continue;
                    }
                    _17776 = 1.0 - exp(-(((_17775 * 0.375) * distance(_8553.xy, _3607._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _17777 = _335._m6.w * fast::max(_17773, _17776);
                break;
            } while(false);
            if (_17777 > 0.0)
            {
                float4 _3724 = out.m_3541;
                float3 _8771 = fast::normalize(_3607._m0 + _8552);
                float4 _8805 = _907.sample(_907Smplr, float3(-_8771.x, _8771.yz));
                float _8828 = fast::max(dot(_8771, _335._m31.xyz), 0.0);
                float _8832 = 1.0 - abs(_8771.z);
                float _17779;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _17779 = 0.0;
                        break;
                    }
                    float3 _8887 = fast::normalize(_8771);
                    float _8889 = _8887.z;
                    float _17778;
                    if (_8889 > 0.0)
                    {
                        _17778 = fast::clamp((fast::max(_335._m35 - _8505, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8505, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8889 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17778 = 1.0;
                    }
                    _17779 = (_8478 * (1.0 - smoothstep(0.0, _335._m7.z, _8889))) * mix(_17778, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3732 = mix(_3724.xyz, mix((_8805.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8828 * _8828) * _8828) * _8828) * _8832) * _8832) + (0.5 * powr(_8828, 64.0)))), _335._m6.xyz, float3(fast::max(_17779, _335._m6.w * _335._m30.w))), float3(_17777));
                out.m_3541.x = _3732.x;
                out.m_3541.y = _3732.y;
                out.m_3541.z = _3732.z;
            }
        }
        else
        {
            bool _3745 = (_1007._m14 & 6291456) != 0;
            bool _3751;
            if (_3745)
            {
                _3751 = _2943._m2 >= 0;
            }
            else
            {
                _3751 = _3745;
            }
            bool _3759;
            if (_3751)
            {
                _3759 = _2943._m3 != 0;
            }
            else
            {
                _3759 = _3751;
            }
            float2 _16555;
            if (_3751)
            {
                _16555 = gl_FragCoord.xy / float2(_335._m0.zw);
            }
            else
            {
                _16555 = _16552;
            }
            float2 _16562;
            if (_3759)
            {
                float2 _16172 = _16555;
                _16172.x = 1.0 - _16555.x;
                _16562 = _16172;
            }
            else
            {
                _16562 = _16555;
            }
            bool _3791;
            if (_3751)
            {
                _3791 = (_1007._m14 & 16384) == 16384;
            }
            else
            {
                _3791 = _3751;
            }
            float2 _16563;
            if (_3791)
            {
                float3 _3797 = fast::normalize(_3607._m3);
                float3 _8974 = float3(_16552, 1.0);
                float4 _8975 = _984.sample(_984Smplr, _8974.xy, uint(rint(_8974.z)));
                float2 _3829 = (fast::normalize(float3x3(_3607._m4, _3607._m5, _3797) * (((_8975.xyz * 2.0) - float3(1.0)) * float3(_1007._m9, _1007._m9, 1.0))) - _3797).xy * _1007._m23;
                float _3832 = -_3829.y;
                float2 _16175 = _3829;
                _16175.y = _3832;
                float2 _16559;
                if (_3759)
                {
                    _16559 = float2(-_3829.x, _3832);
                }
                else
                {
                    _16559 = _16175;
                }
                _16563 = _16562 + _16559;
            }
            else
            {
                _16563 = _16562;
            }
            float2 _16568;
            if ((_1007._m14 & 32768) == 32768)
            {
                float4 _3875 = _3862.sample(_3862Smplr, (select(_16563, _3607._m6, bool2(_3751)) + float2((float(_335._m11) * _1007._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _3881 = (_3875.xy - float2(0.5)) * _1007._m6.y;
                float2 _16569;
                if (_3751)
                {
                    float2 _3888 = dfdx(_3607._m6);
                    float2 _3892 = dfdy(_3607._m6);
                    float _3895 = _3888.x;
                    float _3897 = _3892.y;
                    float _3900 = _3892.x;
                    float _3902 = _3888.y;
                    float _3904 = (_3895 * _3897) - (_3900 * _3902);
                    float2 _16570;
                    if (abs(_3904) > 9.9999999600419720025001879548654e-13)
                    {
                        float _3915 = _3881.x;
                        float _3920 = _3881.y;
                        float2 _3937 = float2((_3897 * _3915) - (_3900 * _3920), (_3895 * _3920) - (_3902 * _3915)) / float2(_3904);
                        float2 _16566;
                        if (_3759)
                        {
                            float2 _16193 = _3937;
                            _16193.x = -_3937.x;
                            _16566 = _16193;
                        }
                        else
                        {
                            _16566 = _3937;
                        }
                        _16570 = _16563 + (_16566 / float2(_335._m0.zw));
                    }
                    else
                    {
                        _16570 = _16563;
                    }
                    _16569 = _16570;
                }
                else
                {
                    _16569 = _16563 + _3881;
                }
                _16568 = _16569;
            }
            else
            {
                _16568 = _16563;
            }
            float4 _16574;
            if (_3751)
            {
                float3 _3967 = float3(_16568, float(_2943._m2));
                _16574 = float4(_3588.sample(_3588Smplr, _3967.xy, uint(rint(_3967.z))).xyz, 1.0);
            }
            else
            {
                float4 _16575;
                if ((_1007._m14 & 33554432) == 33554432)
                {
                    float3 _9045 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                    float3 _9046 = -_9045;
                    float3 _9001 = fast::normalize(_3607._m0 + _9045);
                    float3 _9006 = faceforward(fast::normalize(_3607._m1), _9001, _3607._m1);
                    float _9011 = fast::clamp(1.0 + dot(_9006, _9001), 0.0, 1.0);
                    float3 _9014 = reflect(_9001, _9006);
                    float4 _9062 = _907.sample(_907Smplr, float3(-_9014.x, _9014.yz));
                    float _9085 = fast::max(dot(_9014, _335._m31.xyz), 0.0);
                    float _9089 = 1.0 - abs(_9014.z);
                    float _16573;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16573 = 0.0;
                            break;
                        }
                        float3 _9144 = fast::normalize(_9014);
                        float _9146 = _9144.z;
                        float _16572;
                        if (_9146 > 0.0)
                        {
                            float _9150 = _9046.z;
                            _16572 = fast::clamp((fast::max(_335._m35 - _9150, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_9150, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_9146 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16572 = 1.0;
                        }
                        _16573 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _9146))) * mix(_16572, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _9073 = mix((_9062.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_9085 * _9085) * _9085) * _9085) * _9089) * _9089) + (0.5 * powr(_9085, 64.0)))), _335._m6.xyz, float3(fast::max(_16573, _335._m6.w * _335._m30.w)));
                    _16575 = float4(_9073, mix(0.07999999821186065673828125, 1.0, (((_9011 * _9011) * _9011) * _9011) * _9011));
                }
                else
                {
                    float4 _16571;
                    do
                    {
                        if ((_1007._m14 & 2048) == 2048)
                        {
                            _16571 = mix(_1140.sample(_1140Smplr, _16568), _1144.sample(_1144Smplr, _16568), float4(_1007._m21));
                            break;
                        }
                        _16571 = _1140.sample(_1140Smplr, _16568);
                        break;
                    } while(false);
                    _16575 = _16571;
                }
                _16574 = _16575;
            }
            float4 _4000 = _16574 * _3607._m8;
            float4 _16578;
            if (_335._m26 == 2)
            {
                float3 _16576;
                do
                {
                    int3 _9308 = clamp(int3(floor(((_3607._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9335 = (((((_9308.z * int(_335._m5._m3.y)) + _9308.y) * int(_335._m5._m3.x)) + _9308.x) * 2) + 1;
                    if (_1335._m0[_9335] < 3)
                    {
                        _16576 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1335._m0[_9335] < 6)
                        {
                            _16576 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1335._m0[_9335] < 9)
                            {
                                _16576 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16576 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9257 = _16576 * (0.5 + dot(_4000.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16205 = _4000;
                _16205.x = _9257.x;
                _16205.y = _9257.y;
                _16205.z = _9257.z;
                _16578 = _16205;
            }
            else
            {
                _16578 = _4000;
            }
            out.m_3541 = _16578;
            if ((_1007._m14 & 65536) == 65536)
            {
                float _9353 = _3617 - _335._m17;
                float _9355 = fast::clamp(_9353 * 0.0078125, 0.0, 1.0);
                bool _9360 = _9355 < 1.0;
                float4 _16891;
                float3 _16892;
                if ((_335._m27 > 0) || _9360)
                {
                    float4 _16885;
                    float3 _16886;
                    if ((_1007._m14 & 131072) == 131072)
                    {
                        _16886 = fast::normalize(_3607._m3);
                        _16885 = float4(_16578.xyz, powr(1.0 + _1007._m11, 4.0));
                    }
                    else
                    {
                        float3 _9492 = float3(_16552, 1.0);
                        float3 _9503 = float3(_1007._m9, _1007._m9, 1.0);
                        float3 _9527 = float3(_16552, 2.0);
                        float4 _9528 = _984.sample(_984Smplr, _9527.xy, uint(rint(_9527.z)));
                        float2 _9560;
                        _9560.x = _984.calculate_clamped_lod(_984Smplr, _16552);
                        _9560.y = _984.calculate_unclamped_lod(_984Smplr, _16552);
                        float _9582 = powr(1.0 + (_1007._m11 * _9528.w), 4.0);
                        _16886 = fast::normalize(float3x3(_3607._m4, _3607._m5, _3607._m3) * (((_984.sample(_984Smplr, _9492.xy, uint(rint(_9492.z))).xyz * 2.0) - float3(1.0)) * _9503));
                        _16885 = float4(_9528.xyz * _1007._m10, _9582 * fast::min(1.0 / (1.0 + (_9582 * ((1.0 / fast::clamp(length(((_984.sample(_984Smplr, _9492.xy, uint(rint(_9492.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9503), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9582 * ((1.0 / fast::clamp(length(((_984.sample(_984Smplr, _9492.xy, uint(rint(_9492.z)), level(fast::max(1.0, _9560.x))).xyz * 2.0) - float3(1.0)) * _9503), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9634 = powr(fast::max(_16885.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _16220 = _16885;
                    _16220.x = _9634.x;
                    _16220.y = _9634.y;
                    _16220.z = _9634.z;
                    _16892 = _16886;
                    _16891 = _16220;
                }
                else
                {
                    _16892 = _16504;
                    _16891 = _16514;
                }
                float3 _16972;
                float3 _16973;
                float3 _16974;
                if (_9360)
                {
                    float _9642 = fract(sin(dot(_3607._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9375 = sin(_9642);
                    float _9377 = cos(_9642);
                    float3 _9757 = fast::normalize(_3607._m1);
                    float _9778 = 0.5 * _9757.z;
                    float4 _9816 = _1424.sample(_1424Smplr, _3607._m7);
                    float4 _9823 = _1424.sample(_1424Smplr, _3607._m7);
                    float _9788 = fast::max(0.25, _9816.y) * (1.0 - (_9823.x * _335._m16));
                    float3 _16903;
                    _16903 = float3(0.0);
                    for (int _16902 = 0; _16902 < _335._m27; )
                    {
                        float3 _9876 = (_335._m29[_16902]._m1.xyz * _335._m29[_16902]._m1.w) * _335._m13;
                        _16903 += (powr(fast::max(mix(float3(dot(_9876, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9876, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16902]._m0.z, 0.0));
                        _16902++;
                        continue;
                    }
                    float3 _9811 = (powr(fast::max((powr(float3(2.0) + _907.sample(_907Smplr, _9757, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9788, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9778)) + (((_16903 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9788), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9778));
                    float3 _16915;
                    float3 _16918;
                    if (_335._m23 == 0)
                    {
                        int3 _9917 = clamp(int3(floor(((_3607._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9938 = ((((_9917.z * int(_335._m5._m3.y)) + _9917.y) * int(_335._m5._m3.x)) + _9917.x) * 2;
                        int _9944 = _9938 + 1;
                        float3 _16916;
                        float3 _16919;
                        _16919 = float3(0.0);
                        _16916 = float3(0.0);
                        float3 _17594;
                        float3 _17595;
                        for (int _16904 = 0; _16904 < _1335._m0[_9944]; _16919 = _17595, _16916 = _17594, _16904++)
                        {
                            int _9687 = _1335._m0[_9938] + _16904;
                            do
                            {
                                float3 _9984 = _2906._m1[_1352._m0[_9687]]._m0.xyz - _3607._m0;
                                float _9993 = fast::clamp(1.0 - (length(_9984) / _2906._m1[_1352._m0[_9687]]._m0.w), 0.0, 1.0);
                                if (_9993 <= 0.0)
                                {
                                    _17595 = _16919;
                                    _17594 = _16916;
                                    break;
                                }
                                float3 _10007 = fast::normalize(_335._m2 * float4(_9984, 0.0)).xyz;
                                bool _10018 = _1007._m14 != 0;
                                float _10022 = dot(_10007, _16892);
                                float _17410;
                                if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _10018)
                                {
                                    _17410 = abs(_10022);
                                }
                                else
                                {
                                    _17410 = fast::max(0.0, _10022);
                                }
                                if ((_9993 * _17410) <= 0.0)
                                {
                                    _17595 = _16919;
                                    _17594 = _16916;
                                    break;
                                }
                                float3 _10114 = (_2906._m1[_1352._m0[_9687]]._m1.xyz * _2906._m1[_1352._m0[_9687]]._m1.w) * _335._m13;
                                float3 _10127 = powr(fast::max(mix(float3(dot(_10114, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10114, float3(_335._m14)) * _9993, float3(0.0)), float3(2.2000000476837158203125));
                                float _17468;
                                do
                                {
                                    if (_2906._m1[_1352._m0[_9687]]._m2.x < 0.0)
                                    {
                                        _17468 = 1.0;
                                        break;
                                    }
                                    float2 _10190 = float2(int2(_2084.get_width(), _2084.get_height()));
                                    float2 _10197 = _2906._m1[_1352._m0[_9687]]._m2 / _10190;
                                    float3 _10207 = _3607._m0 - _2906._m1[_1352._m0[_9687]]._m0.xyz;
                                    float _10219 = ((_2906._m1[_1352._m0[_9687]]._m0.w * 3.0) * (length(_10207) / _2906._m1[_1352._m0[_9687]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10241 = (_3607._m0 + ((_3607._m1 * _10219) * (1.0 - fast::max(dot(_3607._m1, fast::normalize(-_10207)), 0.0)))) - _2906._m1[_1352._m0[_9687]]._m0.xyz;
                                    float _10247 = length(_10241) / _2906._m1[_1352._m0[_9687]]._m0.w;
                                    float3 _10378 = abs(_10241);
                                    float _10380 = _10378.x;
                                    float _10382 = _10378.y;
                                    bool _10383 = _10380 >= _10382;
                                    bool _10391;
                                    if (_10383)
                                    {
                                        _10391 = _10380 >= _10378.z;
                                    }
                                    else
                                    {
                                        _10391 = _10383;
                                    }
                                    int _17413;
                                    if (_10391)
                                    {
                                        _17413 = (_10241.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10417 = _10382 >= _10380;
                                        bool _10425;
                                        if (_10417)
                                        {
                                            _10425 = _10382 >= _10378.z;
                                        }
                                        else
                                        {
                                            _10425 = _10417;
                                        }
                                        int _17415;
                                        if (_10425)
                                        {
                                            _17415 = (_10241.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17415 = (_10241.z > 0.0) ? 4 : 5;
                                        }
                                        _17413 = _17415;
                                    }
                                    float3 _17418;
                                    float3 _17423;
                                    if (_17413 == 0)
                                    {
                                        _17423 = float3(0.0, -1.0, 0.0);
                                        _17418 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17419;
                                        float3 _17424;
                                        if (_17413 == 1)
                                        {
                                            _17424 = float3(0.0, -1.0, 0.0);
                                            _17419 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17420;
                                            float3 _17425;
                                            if (_17413 == 2)
                                            {
                                                _17425 = float3(0.0, 0.0, 1.0);
                                                _17420 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10489 = _17413 == 3;
                                                float3 _17421;
                                                if (_10489)
                                                {
                                                    _17421 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17421 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17413 == 4));
                                                }
                                                _17425 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10489));
                                                _17420 = _17421;
                                            }
                                            _17424 = _17425;
                                            _17419 = _17420;
                                        }
                                        _17423 = _17424;
                                        _17418 = _17419;
                                    }
                                    float2 _10259 = float2(0.5) / _10190;
                                    float2 _10262 = _10197 + _10259;
                                    float2 _10268 = (_10197 + float2(0.03125)) - _10259;
                                    float _10275 = _9993 * fast::clamp(1.0 - (_3617 * 0.00048828125), 0.0, 1.0);
                                    int _17428;
                                    if (_10275 > 0.300000011920928955078125)
                                    {
                                        _17428 = 1;
                                    }
                                    else
                                    {
                                        _17428 = (_10275 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10288 = max(1, (_335._m18 / _17428));
                                    float _17430;
                                    _17430 = 0.0;
                                    float _10362;
                                    for (int _17429 = 0; _17429 < _10288; _17430 = _10362, _17429++)
                                    {
                                        float3 _10334 = _10241 + (((_17418 * ((_9377 * _2351[_17429].x) - (_9375 * _2351[_17429].y))) - (_17423 * ((_9375 * _2351[_17429].x) + (_9377 * _2351[_17429].y)))) * _10219);
                                        float3 _10506 = abs(_10334);
                                        float _10508 = _10506.x;
                                        float _10510 = _10506.y;
                                        bool _10511 = _10508 >= _10510;
                                        bool _10519;
                                        if (_10511)
                                        {
                                            _10519 = _10508 >= _10506.z;
                                        }
                                        else
                                        {
                                            _10519 = _10511;
                                        }
                                        float _17431;
                                        float _17436;
                                        float _17441;
                                        int _17446;
                                        if (_10519)
                                        {
                                            bool _10525 = _10334.x > 0.0;
                                            float _17432;
                                            if (_10525)
                                            {
                                                _17432 = -_10334.z;
                                            }
                                            else
                                            {
                                                _17432 = _10334.z;
                                            }
                                            _17446 = _10525 ? 0 : 1;
                                            _17441 = _10508;
                                            _17436 = -_10334.y;
                                            _17431 = _17432;
                                        }
                                        else
                                        {
                                            bool _10545 = _10510 >= _10508;
                                            bool _10553;
                                            if (_10545)
                                            {
                                                _10553 = _10510 >= _10506.z;
                                            }
                                            else
                                            {
                                                _10553 = _10545;
                                            }
                                            float _17433;
                                            float _17438;
                                            float _17443;
                                            int _17448;
                                            if (_10553)
                                            {
                                                bool _10559 = _10334.y > 0.0;
                                                float _17439;
                                                if (_10559)
                                                {
                                                    _17439 = _10334.z;
                                                }
                                                else
                                                {
                                                    _17439 = -_10334.z;
                                                }
                                                _17448 = _10559 ? 2 : 3;
                                                _17443 = _10510;
                                                _17438 = _17439;
                                                _17433 = _10334.x;
                                            }
                                            else
                                            {
                                                bool _10577 = _10334.z > 0.0;
                                                float _17435;
                                                if (_10577)
                                                {
                                                    _17435 = _10334.x;
                                                }
                                                else
                                                {
                                                    _17435 = -_10334.x;
                                                }
                                                _17448 = _10577 ? 4 : 5;
                                                _17443 = _10506.z;
                                                _17438 = -_10334.y;
                                                _17433 = _17435;
                                            }
                                            _17446 = _17448;
                                            _17441 = _17443;
                                            _17436 = _17438;
                                            _17431 = _17433;
                                        }
                                        float2 _10602 = (float2(_17431, _17436) / float2(2.0 * _17441)) + float2(0.5);
                                        _10602.y = 1.0 - _10602.y;
                                        float3 _10358 = float3(fast::clamp(_10197 + (_10602 * float2(0.03125)), _10262, _10268), _10247);
                                        float _17451;
                                        do
                                        {
                                            if (_17446 == 0)
                                            {
                                                _17451 = _2084.sample_compare(_2084Smplr, _10358.xy, _10247);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17446 == 1)
                                                {
                                                    _17451 = _2095.sample_compare(_2095Smplr, _10358.xy, _10247);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17446 == 2)
                                                    {
                                                        _17451 = _2106.sample_compare(_2106Smplr, _10358.xy, _10247);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17446 == 3)
                                                        {
                                                            _17451 = _2117.sample_compare(_2117Smplr, _10358.xy, _10247);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17446 == 4)
                                                            {
                                                                _17451 = _2128.sample_compare(_2128Smplr, _10358.xy, _10247);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17451 = _2135.sample_compare(_2135Smplr, _10358.xy, _10247);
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
                                        _10362 = _17430 + _17451;
                                    }
                                    _17468 = _17430 / float(_10288);
                                    break;
                                } while(false);
                                if (_17468 <= 0.0)
                                {
                                    _17595 = _16919;
                                    _17594 = _16916;
                                    break;
                                }
                                bool _10055 = !_10018;
                                bool _10061;
                                if (_10055)
                                {
                                    _10061 = _335._m19 != 0;
                                }
                                else
                                {
                                    _10061 = _10055;
                                }
                                float _17581;
                                if (_10061)
                                {
                                    float _17548;
                                    do
                                    {
                                        float3 _10696 = fast::normalize(float3(dot(_10007, _3607._m4), dot(_10007, _3607._m5), dot(_10007, _3607._m3)));
                                        float2 _10709 = ((_10696.xy / float2(fast::max(_10696.z, 0.100000001490116119384765625))) * _4228) * _4228;
                                        float _10715 = length(_10709) / exp2(_3624.y);
                                        float _10817 = fast::clamp((_10715 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_10817 <= 0.0)
                                        {
                                            _17548 = 1.0;
                                            break;
                                        }
                                        float3 _10824 = float3(_16552, 1.0);
                                        float4 _10826 = _984.sample(_984Smplr, _10824.xy, uint(rint(_10824.z)), level(_3624.y));
                                        float _10827 = _10826.w;
                                        float _10728 = 1.0 - _10827;
                                        float _10731 = _10817 * _10728;
                                        float _10748 = fast::clamp(ceil(((_10715 * _10731) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                        float3 _10765 = float3((_10709 * _10731) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _10728) / float3(_10748);
                                        float _17543;
                                        float3 _17546;
                                        _17546 = float3(_16552, _10827);
                                        _17543 = 0.0;
                                        int _17542 = 0;
                                        for (;;)
                                        {
                                            bool _10777 = _17542 < int(_10748);
                                            bool _10783;
                                            if (_10777)
                                            {
                                                _10783 = (_17543 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _10783 = _10777;
                                            }
                                            if (_10783)
                                            {
                                                float3 _10787 = _17546 + _10765;
                                                float3 _10834 = float3(_10787.xy, 1.0);
                                                _17546 = _10787;
                                                _17543 = fast::max(_17543, _984.sample(_984Smplr, _10834.xy, uint(rint(_10834.z)), level(_3624.y)).w - _10787.z);
                                                _17542++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _17548 = fast::clamp(1.0 - (_17543 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10068 = _17468 * _17548;
                                    if (_10068 <= 0.0)
                                    {
                                        _17595 = _16919;
                                        _17594 = _16916;
                                        break;
                                    }
                                    _17581 = _10068;
                                }
                                else
                                {
                                    _17581 = _17468;
                                }
                                _17595 = _16919 + ((_10127 * _17410) * _17581);
                                _17594 = _16916 + (((_10127 * _17581) * _16891.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10007 + _3612), _16892)), _16891.w));
                                break;
                            } while(false);
                        }
                        _16918 = _16919;
                        _16915 = _16916;
                    }
                    else
                    {
                        _16918 = float3(0.0);
                        _16915 = float3(0.0);
                    }
                    float3 _16914;
                    float3 _16917;
                    _16917 = _16918;
                    _16914 = _16915;
                    spvUnsafeArray<uint4, 4> _9655;
                    float3 _18382;
                    float3 _18383;
                    for (int _16905 = 0; _16905 < _2936._m0; _16917 = _18383, _16914 = _18382, _16905++)
                    {
                        _9655[0] = _2943._m1[0u];
                        _9655[1] = _2943._m1[1u];
                        _9655[2] = _2943._m1[2u];
                        _9655[3] = _2943._m1[3u];
                        if ((_9655[_16905 >> 7][(_16905 >> 5) & 3] & (1u << uint(_16905 & 31))) != 0u)
                        {
                            float3 _17377;
                            float3 _17378;
                            do
                            {
                                float3 _10910 = _2936._m1[_16905]._m0.xyz - _3607._m0;
                                float _10919 = fast::clamp(1.0 - (length(_10910) / _2936._m1[_16905]._m0.w), 0.0, 1.0);
                                if (_10919 <= 0.0)
                                {
                                    _17378 = _16917;
                                    _17377 = _16914;
                                    break;
                                }
                                float3 _10933 = fast::normalize(_335._m2 * float4(_10910, 0.0)).xyz;
                                bool _10944 = _1007._m14 != 0;
                                float _10948 = dot(_10933, _16892);
                                float _17193;
                                if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _10944)
                                {
                                    _17193 = abs(_10948);
                                }
                                else
                                {
                                    _17193 = fast::max(0.0, _10948);
                                }
                                if ((_10919 * _17193) <= 0.0)
                                {
                                    _17378 = _16917;
                                    _17377 = _16914;
                                    break;
                                }
                                float3 _11040 = (_2936._m1[_16905]._m1.xyz * _2936._m1[_16905]._m1.w) * _335._m13;
                                float3 _11053 = powr(fast::max(mix(float3(dot(_11040, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11040, float3(_335._m14)) * _10919, float3(0.0)), float3(2.2000000476837158203125));
                                float _17251;
                                do
                                {
                                    if (_2936._m1[_16905]._m2.x < 0.0)
                                    {
                                        _17251 = 1.0;
                                        break;
                                    }
                                    float2 _11116 = float2(int2(_2084.get_width(), _2084.get_height()));
                                    float2 _11123 = _2936._m1[_16905]._m2 / _11116;
                                    float3 _11133 = _3607._m0 - _2936._m1[_16905]._m0.xyz;
                                    float _11145 = ((_2936._m1[_16905]._m0.w * 3.0) * (length(_11133) / _2936._m1[_16905]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11167 = (_3607._m0 + ((_3607._m1 * _11145) * (1.0 - fast::max(dot(_3607._m1, fast::normalize(-_11133)), 0.0)))) - _2936._m1[_16905]._m0.xyz;
                                    float _11173 = length(_11167) / _2936._m1[_16905]._m0.w;
                                    float3 _11304 = abs(_11167);
                                    float _11306 = _11304.x;
                                    float _11308 = _11304.y;
                                    bool _11309 = _11306 >= _11308;
                                    bool _11317;
                                    if (_11309)
                                    {
                                        _11317 = _11306 >= _11304.z;
                                    }
                                    else
                                    {
                                        _11317 = _11309;
                                    }
                                    int _17196;
                                    if (_11317)
                                    {
                                        _17196 = (_11167.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11343 = _11308 >= _11306;
                                        bool _11351;
                                        if (_11343)
                                        {
                                            _11351 = _11308 >= _11304.z;
                                        }
                                        else
                                        {
                                            _11351 = _11343;
                                        }
                                        int _17198;
                                        if (_11351)
                                        {
                                            _17198 = (_11167.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17198 = (_11167.z > 0.0) ? 4 : 5;
                                        }
                                        _17196 = _17198;
                                    }
                                    float3 _17201;
                                    float3 _17206;
                                    if (_17196 == 0)
                                    {
                                        _17206 = float3(0.0, -1.0, 0.0);
                                        _17201 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17202;
                                        float3 _17207;
                                        if (_17196 == 1)
                                        {
                                            _17207 = float3(0.0, -1.0, 0.0);
                                            _17202 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17203;
                                            float3 _17208;
                                            if (_17196 == 2)
                                            {
                                                _17208 = float3(0.0, 0.0, 1.0);
                                                _17203 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11415 = _17196 == 3;
                                                float3 _17204;
                                                if (_11415)
                                                {
                                                    _17204 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17204 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17196 == 4));
                                                }
                                                _17208 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11415));
                                                _17203 = _17204;
                                            }
                                            _17207 = _17208;
                                            _17202 = _17203;
                                        }
                                        _17206 = _17207;
                                        _17201 = _17202;
                                    }
                                    float2 _11185 = float2(0.5) / _11116;
                                    float2 _11188 = _11123 + _11185;
                                    float2 _11194 = (_11123 + float2(0.03125)) - _11185;
                                    float _11201 = _10919 * fast::clamp(1.0 - (_3617 * 0.00048828125), 0.0, 1.0);
                                    int _17211;
                                    if (_11201 > 0.300000011920928955078125)
                                    {
                                        _17211 = 1;
                                    }
                                    else
                                    {
                                        _17211 = (_11201 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11214 = max(1, (_335._m18 / _17211));
                                    float _17213;
                                    _17213 = 0.0;
                                    float _11288;
                                    for (int _17212 = 0; _17212 < _11214; _17213 = _11288, _17212++)
                                    {
                                        float3 _11260 = _11167 + (((_17201 * ((_9377 * _2351[_17212].x) - (_9375 * _2351[_17212].y))) - (_17206 * ((_9375 * _2351[_17212].x) + (_9377 * _2351[_17212].y)))) * _11145);
                                        float3 _11432 = abs(_11260);
                                        float _11434 = _11432.x;
                                        float _11436 = _11432.y;
                                        bool _11437 = _11434 >= _11436;
                                        bool _11445;
                                        if (_11437)
                                        {
                                            _11445 = _11434 >= _11432.z;
                                        }
                                        else
                                        {
                                            _11445 = _11437;
                                        }
                                        float _17214;
                                        float _17219;
                                        float _17224;
                                        int _17229;
                                        if (_11445)
                                        {
                                            bool _11451 = _11260.x > 0.0;
                                            float _17215;
                                            if (_11451)
                                            {
                                                _17215 = -_11260.z;
                                            }
                                            else
                                            {
                                                _17215 = _11260.z;
                                            }
                                            _17229 = _11451 ? 0 : 1;
                                            _17224 = _11434;
                                            _17219 = -_11260.y;
                                            _17214 = _17215;
                                        }
                                        else
                                        {
                                            bool _11471 = _11436 >= _11434;
                                            bool _11479;
                                            if (_11471)
                                            {
                                                _11479 = _11436 >= _11432.z;
                                            }
                                            else
                                            {
                                                _11479 = _11471;
                                            }
                                            float _17216;
                                            float _17221;
                                            float _17226;
                                            int _17231;
                                            if (_11479)
                                            {
                                                bool _11485 = _11260.y > 0.0;
                                                float _17222;
                                                if (_11485)
                                                {
                                                    _17222 = _11260.z;
                                                }
                                                else
                                                {
                                                    _17222 = -_11260.z;
                                                }
                                                _17231 = _11485 ? 2 : 3;
                                                _17226 = _11436;
                                                _17221 = _17222;
                                                _17216 = _11260.x;
                                            }
                                            else
                                            {
                                                bool _11503 = _11260.z > 0.0;
                                                float _17218;
                                                if (_11503)
                                                {
                                                    _17218 = _11260.x;
                                                }
                                                else
                                                {
                                                    _17218 = -_11260.x;
                                                }
                                                _17231 = _11503 ? 4 : 5;
                                                _17226 = _11432.z;
                                                _17221 = -_11260.y;
                                                _17216 = _17218;
                                            }
                                            _17229 = _17231;
                                            _17224 = _17226;
                                            _17219 = _17221;
                                            _17214 = _17216;
                                        }
                                        float2 _11528 = (float2(_17214, _17219) / float2(2.0 * _17224)) + float2(0.5);
                                        _11528.y = 1.0 - _11528.y;
                                        float3 _11284 = float3(fast::clamp(_11123 + (_11528 * float2(0.03125)), _11188, _11194), _11173);
                                        float _17234;
                                        do
                                        {
                                            if (_17229 == 0)
                                            {
                                                _17234 = _2084.sample_compare(_2084Smplr, _11284.xy, _11173);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17229 == 1)
                                                {
                                                    _17234 = _2095.sample_compare(_2095Smplr, _11284.xy, _11173);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17229 == 2)
                                                    {
                                                        _17234 = _2106.sample_compare(_2106Smplr, _11284.xy, _11173);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17229 == 3)
                                                        {
                                                            _17234 = _2117.sample_compare(_2117Smplr, _11284.xy, _11173);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17229 == 4)
                                                            {
                                                                _17234 = _2128.sample_compare(_2128Smplr, _11284.xy, _11173);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17234 = _2135.sample_compare(_2135Smplr, _11284.xy, _11173);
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
                                        _11288 = _17213 + _17234;
                                    }
                                    _17251 = _17213 / float(_11214);
                                    break;
                                } while(false);
                                if (_17251 <= 0.0)
                                {
                                    _17378 = _16917;
                                    _17377 = _16914;
                                    break;
                                }
                                bool _10981 = !_10944;
                                bool _10987;
                                if (_10981)
                                {
                                    _10987 = _335._m19 != 0;
                                }
                                else
                                {
                                    _10987 = _10981;
                                }
                                float _17364;
                                if (_10987)
                                {
                                    float _17331;
                                    do
                                    {
                                        float3 _11622 = fast::normalize(float3(dot(_10933, _3607._m4), dot(_10933, _3607._m5), dot(_10933, _3607._m3)));
                                        float2 _11635 = ((_11622.xy / float2(fast::max(_11622.z, 0.100000001490116119384765625))) * _4228) * _4228;
                                        float _11641 = length(_11635) / exp2(_3624.y);
                                        float _11743 = fast::clamp((_11641 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11743 <= 0.0)
                                        {
                                            _17331 = 1.0;
                                            break;
                                        }
                                        float3 _11750 = float3(_16552, 1.0);
                                        float4 _11752 = _984.sample(_984Smplr, _11750.xy, uint(rint(_11750.z)), level(_3624.y));
                                        float _11753 = _11752.w;
                                        float _11654 = 1.0 - _11753;
                                        float _11657 = _11743 * _11654;
                                        float _11674 = fast::clamp(ceil(((_11641 * _11657) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                        float3 _11691 = float3((_11635 * _11657) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _11654) / float3(_11674);
                                        float _17326;
                                        float3 _17329;
                                        _17329 = float3(_16552, _11753);
                                        _17326 = 0.0;
                                        int _17325 = 0;
                                        for (;;)
                                        {
                                            bool _11703 = _17325 < int(_11674);
                                            bool _11709;
                                            if (_11703)
                                            {
                                                _11709 = (_17326 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11709 = _11703;
                                            }
                                            if (_11709)
                                            {
                                                float3 _11713 = _17329 + _11691;
                                                float3 _11760 = float3(_11713.xy, 1.0);
                                                _17329 = _11713;
                                                _17326 = fast::max(_17326, _984.sample(_984Smplr, _11760.xy, uint(rint(_11760.z)), level(_3624.y)).w - _11713.z);
                                                _17325++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _17331 = fast::clamp(1.0 - (_17326 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10994 = _17251 * _17331;
                                    if (_10994 <= 0.0)
                                    {
                                        _17378 = _16917;
                                        _17377 = _16914;
                                        break;
                                    }
                                    _17364 = _10994;
                                }
                                else
                                {
                                    _17364 = _17251;
                                }
                                _17378 = _16917 + ((_11053 * _17193) * _17364);
                                _17377 = _16914 + (((_11053 * _17364) * _16891.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10933 + _3612), _16892)), _16891.w));
                                break;
                            } while(false);
                            _18383 = _17378;
                            _18382 = _17377;
                        }
                        else
                        {
                            _18383 = _16917;
                            _18382 = _16914;
                        }
                    }
                    float3 _16968;
                    do
                    {
                        float4 _11883 = _1409.sample(_1409Smplr, _3607._m7);
                        float3 _11891 = ((_11883.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11809 = length(_11891);
                        if (_11809 == 0.0)
                        {
                            _16968 = _16917;
                            break;
                        }
                        float _11835 = _11809 * ((dot(_3607._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11891)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11835 == 0.0)
                        {
                            _16968 = _16917;
                            break;
                        }
                        float3 _11851 = (_3607._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11906 = floor(_11851);
                        float3 _11909 = _11851 - _11906;
                        float3 _11917 = (_11909 * _11909) * (float3(3.0) - (_11909 * 2.0));
                        float3 _11991 = fract(_11906 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12000 = _11991 + float3(dot(_11991, _11991.yxz + float3(19.1900005340576171875)));
                        float _12002 = _12000.x;
                        float _12004 = _12000.y;
                        float _12007 = _12000.z;
                        float3 _12034 = fract((_11906 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12043 = _12034 + float3(dot(_12034, _12034.yxz + float3(19.1900005340576171875)));
                        float _12045 = _12043.x;
                        float _12047 = _12043.y;
                        float _12050 = _12043.z;
                        float _11931 = _11917.x;
                        float3 _12077 = fract((_11906 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12086 = _12077 + float3(dot(_12077, _12077.yxz + float3(19.1900005340576171875)));
                        float _12088 = _12086.x;
                        float _12090 = _12086.y;
                        float _12093 = _12086.z;
                        float3 _12120 = fract((_11906 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12129 = _12120 + float3(dot(_12120, _12120.yxz + float3(19.1900005340576171875)));
                        float _12131 = _12129.x;
                        float _12133 = _12129.y;
                        float _12136 = _12129.z;
                        float _11949 = _11917.z;
                        float3 _12163 = fract((_11906 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12172 = _12163 + float3(dot(_12163, _12163.yxz + float3(19.1900005340576171875)));
                        float _12174 = _12172.x;
                        float _12176 = _12172.y;
                        float _12179 = _12172.z;
                        float3 _12206 = fract((_11906 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12215 = _12206 + float3(dot(_12206, _12206.yxz + float3(19.1900005340576171875)));
                        float _12217 = _12215.x;
                        float _12219 = _12215.y;
                        float _12222 = _12215.z;
                        float3 _12249 = fract((_11906 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12258 = _12249 + float3(dot(_12249, _12249.yxz + float3(19.1900005340576171875)));
                        float _12260 = _12258.x;
                        float _12262 = _12258.y;
                        float _12265 = _12258.z;
                        float3 _12292 = fract((_11906 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12301 = _12292 + float3(dot(_12292, _12292.yxz + float3(19.1900005340576171875)));
                        float _12303 = _12301.x;
                        float _12305 = _12301.y;
                        float _12308 = _12301.z;
                        float _11986 = mix(mix(mix(dot(_11909, float3(-1.0) + (fract(float3((_12002 + _12004) * _12007, (_12002 + _12007) * _12004, (_12004 + _12007) * _12002)) * 2.0)), dot(_11909 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12045 + _12047) * _12050, (_12045 + _12050) * _12047, (_12047 + _12050) * _12045)) * 2.0)), _11931), mix(dot(_11909 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12088 + _12090) * _12093, (_12088 + _12093) * _12090, (_12090 + _12093) * _12088)) * 2.0)), dot(_11909 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12131 + _12133) * _12136, (_12131 + _12136) * _12133, (_12133 + _12136) * _12131)) * 2.0)), _11931), _11949), mix(mix(dot(_11909 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12174 + _12176) * _12179, (_12174 + _12179) * _12176, (_12176 + _12179) * _12174)) * 2.0)), dot(_11909 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12217 + _12219) * _12222, (_12217 + _12222) * _12219, (_12219 + _12222) * _12217)) * 2.0)), _11931), mix(dot(_11909 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12260 + _12262) * _12265, (_12260 + _12265) * _12262, (_12262 + _12265) * _12260)) * 2.0)), dot(_11909 - float3(1.0), float3(-1.0) + (fract(float3((_12303 + _12305) * _12308, (_12303 + _12308) * _12305, (_12305 + _12308) * _12303)) * 2.0)), _11931), _11949), _11917.y);
                        _16968 = _16917 + fast::max(float3(0.0), ((_9811 + _16917) * _11835) * fast::clamp(powr(1.019999980926513671875 - abs(_11986), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _9389 = float3(_9355);
                    _16974 = mix(_9811, _3607._m9, _9389);
                    _16973 = mix(_16968, _3607._m10, _9389);
                    _16972 = _16914 * (1.0 - _9355);
                }
                else
                {
                    _16974 = _3607._m9;
                    _16973 = _3607._m10;
                    _16972 = float3(0.0);
                }
                bool _12358 = (_1007._m7 & 112) != int(0u);
                bool _12362 = (_1007._m7 & 8) != int(0u);
                bool _12365 = _1007._m14 != 0;
                float _12503 = 1.0 - fast::clamp(_9353 * 0.001953125, 0.0, 1.0);
                float3 _16987;
                float3 _16988;
                _16988 = _16973;
                _16987 = _16972;
                float3 _18396;
                float3 _18397;
                float _18461;
                float _17049;
                for (int _16986 = 0; _16986 < _335._m27; _17049 = _18461, _16988 = _18397, _16987 = _18396, _16986++)
                {
                    float3 _12387 = fast::normalize(_335._m2 * float4(_335._m29[_16986]._m0.xyz, 0.0)).xyz;
                    float _12391 = dot(_12387, _16892);
                    float _17017;
                    if ((_12358 || _12362) || _12365)
                    {
                        _17017 = abs(_12391);
                    }
                    else
                    {
                        _17017 = fast::max(0.0, _12391);
                    }
                    if (_17017 <= 0.0)
                    {
                        _18461 = _17049;
                        _18397 = _16988;
                        _18396 = _16987;
                        continue;
                    }
                    float _17085;
                    if (_335._m29[_16986]._m5 > 0.0)
                    {
                        float _12547 = mix(1.0, _1602.sample(_1602Smplr, (((_3607._m0.xy + (_335._m41.xy * (_335._m41.z - _3607._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16986]._m5 * fast::clamp(1.0 - ((_3607._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_12547 <= 0.0)
                        {
                            _18461 = _17049;
                            _18397 = _16988;
                            _18396 = _16987;
                            continue;
                        }
                        _17085 = _12547;
                    }
                    else
                    {
                        _17085 = 1.0;
                    }
                    float3 _12427 = fast::normalize(_3607._m1);
                    float _17044;
                    do
                    {
                        if (_335._m29[_16986]._m3 == 0)
                        {
                            _17044 = 1.0;
                            break;
                        }
                        float2 _12599 = float2(1.0) / float2(int3(_1718.get_width(), _1718.get_height(), _1718.get_array_size()).xy);
                        bool _17036;
                        float _17045;
                        int _17020 = 0;
                        for (;;)
                        {
                            if (_17020 < _335._m29[_16986]._m3)
                            {
                                int _12682 = _17020 / 4;
                                int _12684 = spvSMod(_17020, 4);
                                float4 _12700 = _335._m29[_16986]._m7[_17020] * float4(_3607._m0 + (_12427 * _335._m29[_16986]._m2[_12682][_12684]), 1.0);
                                float _12703 = _12700.x * 0.5;
                                float _12704 = _12703 + 0.5;
                                float _12707 = _12700.y * 0.5;
                                float _12708 = 0.5 - _12707;
                                float _12710 = _12700.z;
                                float3 _12711 = float3(_12704, _12708, _12710);
                                float _12727 = _12599.x * 2.0;
                                float _12728 = fast::min(fast::min(_12704, _12708), fast::min(0.5 - _12703, _12707 + 0.5)) - _12727;
                                if ((isunordered(_12728, 0.0) || _12728 < 0.0))
                                {
                                    _17020++;
                                    continue;
                                }
                                float _12776 = float(_335._m29[_16986]._m4 + _17020);
                                int _17021;
                                float _17022;
                                _17022 = 0.0;
                                _17021 = -1;
                                float _17043;
                                for (; _17021 <= 1; _17022 = _17043, _17021++)
                                {
                                    _17043 = _17022;
                                    for (int _17041 = -1; _17041 <= 1; )
                                    {
                                        float4 _12803 = float4(_12711.xy + (float2(float(_17021), float(_17041)) * _12599), _12776, _12710);
                                        _17043 += _1718.sample_compare(_1718Smplr, _12803.xy, uint(rint(_12803.z)), _12710);
                                        _17041++;
                                        continue;
                                    }
                                }
                                float _12817 = _17022 * 0.111111111938953399658203125;
                                int _12748 = _17020 + 1;
                                bool _12754 = _335._m29[_16986]._m6 > 0.0;
                                float _17023;
                                if ((_12748 == _335._m29[_16986]._m3) && _12754)
                                {
                                    _17023 = mix(1.0, _12817, fast::clamp(_12728 / _335._m29[_16986]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17023 = _12817;
                                }
                                float _12624 = _12728 * 10.0;
                                bool _12626 = _12624 < 1.0;
                                bool _12633;
                                if (_12626)
                                {
                                    _12633 = _12748 < _335._m29[_16986]._m3;
                                }
                                else
                                {
                                    _12633 = _12626;
                                }
                                float _17033;
                                if (_12633)
                                {
                                    float4 _12842 = _335._m29[_16986]._m7[_12748] * float4(_3607._m0 + (_12427 * _335._m29[_16986]._m2[_12748 / 4][spvSMod(_12748, 4)]), 1.0);
                                    float _12845 = _12842.x * 0.5;
                                    float _12846 = _12845 + 0.5;
                                    float _12849 = _12842.y * 0.5;
                                    float _12850 = 0.5 - _12849;
                                    float _12852 = _12842.z;
                                    float3 _12853 = float3(_12846, _12850, _12852);
                                    float _12870 = fast::min(fast::min(_12846, _12850), fast::min(0.5 - _12845, _12849 + 0.5)) - _12727;
                                    float _17034;
                                    if (_12870 >= 0.0)
                                    {
                                        float _12918 = float(_335._m29[_16986]._m4 + _12748);
                                        int _17028;
                                        float _17029;
                                        _17029 = 0.0;
                                        _17028 = -1;
                                        float _17040;
                                        for (; _17028 <= 1; _17029 = _17040, _17028++)
                                        {
                                            _17040 = _17029;
                                            for (int _17038 = -1; _17038 <= 1; )
                                            {
                                                float4 _12945 = float4(_12853.xy + (float2(float(_17028), float(_17038)) * _12599), _12918, _12852);
                                                _17040 += _1718.sample_compare(_1718Smplr, _12945.xy, uint(rint(_12945.z)), _12852);
                                                _17038++;
                                                continue;
                                            }
                                        }
                                        float _12959 = _17029 * 0.111111111938953399658203125;
                                        float _17030;
                                        if (((_17020 + 2) == _335._m29[_16986]._m3) && _12754)
                                        {
                                            _17030 = mix(1.0, _12959, fast::clamp(_12870 / _335._m29[_16986]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17030 = _12959;
                                        }
                                        _17034 = mix(_17030, _17023, _12624);
                                    }
                                    else
                                    {
                                        float _17035;
                                        if (_12754)
                                        {
                                            _17035 = mix(1.0, _17023, _12624);
                                        }
                                        else
                                        {
                                            _17035 = _17023;
                                        }
                                        _17034 = _17035;
                                    }
                                    _17033 = _17034;
                                }
                                else
                                {
                                    _17033 = _17023;
                                }
                                _17045 = _17033;
                                _17036 = true;
                                break;
                            }
                            else
                            {
                                _17045 = _17049;
                                _17036 = false;
                                break;
                            }
                        }
                        if (_17036)
                        {
                            _17044 = _17045;
                            break;
                        }
                        _17044 = 1.0;
                        break;
                    } while(false);
                    float _12433 = _17085 * _17044;
                    if (_12433 <= 0.0)
                    {
                        _18461 = _17044;
                        _18397 = _16988;
                        _18396 = _16987;
                        continue;
                    }
                    bool _12439 = !_12365;
                    bool _12445;
                    if (_12439)
                    {
                        _12445 = _335._m19 != 0;
                    }
                    else
                    {
                        _12445 = _12439;
                    }
                    bool _12451;
                    if (_12445)
                    {
                        _12451 = _4228 != 0.0;
                    }
                    else
                    {
                        _12451 = _12445;
                    }
                    float _17183;
                    if (_12451 && (_12503 > 0.0))
                    {
                        float _17138;
                        do
                        {
                            float3 _12997 = fast::normalize(float3(dot(_12387, _3607._m4), dot(_12387, _3607._m5), dot(_12387, _3607._m3)));
                            float2 _13010 = ((_12997.xy / float2(fast::max(_12997.z, 0.100000001490116119384765625))) * _4228) * _4228;
                            float _13016 = length(_13010) / exp2(_3624.y);
                            float _13118 = fast::clamp((_13016 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_13118 <= 0.0)
                            {
                                _17138 = 1.0;
                                break;
                            }
                            float3 _13125 = float3(_16552, 1.0);
                            float4 _13127 = _984.sample(_984Smplr, _13125.xy, uint(rint(_13125.z)), level(_3624.y));
                            float _13128 = _13127.w;
                            float _13029 = 1.0 - _13128;
                            float _13032 = _13118 * _13029;
                            float _13049 = fast::clamp(ceil(((_13016 * _13032) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                            float3 _13066 = float3((_13010 * _13032) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _13029) / float3(_13049);
                            float _17133;
                            float3 _17136;
                            _17136 = float3(_16552, _13128);
                            _17133 = 0.0;
                            int _17132 = 0;
                            for (;;)
                            {
                                bool _13078 = _17132 < int(_13049);
                                bool _13084;
                                if (_13078)
                                {
                                    _13084 = (_17133 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _13084 = _13078;
                                }
                                if (_13084)
                                {
                                    float3 _13088 = _17136 + _13066;
                                    float3 _13135 = float3(_13088.xy, 1.0);
                                    _17136 = _13088;
                                    _17133 = fast::max(_17133, _984.sample(_984Smplr, _13135.xy, uint(rint(_13135.z)), level(_3624.y)).w - _13088.z);
                                    _17132++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _17138 = fast::clamp(1.0 - (_17133 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _12463 = _12433 * mix(1.0, _17138, _12503);
                        if (_12463 <= 0.0)
                        {
                            _18461 = _17044;
                            _18397 = _16988;
                            _18396 = _16987;
                            continue;
                        }
                        _17183 = _12463;
                    }
                    else
                    {
                        _17183 = _12433;
                    }
                    float3 _13158 = (_335._m29[_16986]._m1.xyz * _335._m29[_16986]._m1.w) * _335._m13;
                    float3 _13171 = powr(fast::max(mix(float3(dot(_13158, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13158, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18461 = _17044;
                    _18397 = _16988 + ((_13171 * _17017) * _17183);
                    _18396 = _16987 + (((_13171 * _17183) * _16891.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12387 + _3612), _16892)), _16891.w));
                }
                float4 _4052 = out.m_3541;
                float3 _13219 = powr(fast::max((powr(fast::max(_4052.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _16974 + _16988, float3(_1007._m19))) + (_16987 * _1007._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3541.x = _13219.x;
                out.m_3541.y = _13219.y;
                out.m_3541.z = _13219.z;
            }
            if ((_1007._m14 & 262144) == 262144)
            {
                float4 _4077 = out.m_3541;
                float3 _4079 = _4077.xyz + (_16578.xyz * _1007._m20);
                out.m_3541.x = _4079.x;
                out.m_3541.y = _4079.y;
                out.m_3541.z = _4079.z;
            }
            float4 _4087 = out.m_3541;
            float4 _17015;
            do
            {
                float _13352 = _335._m6.w * _335._m34;
                float3 _13426 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _13427 = -_13426;
                float _13379 = _13427.z;
                float _13383 = fast::min(_13379, _3607._m0.z);
                float _13387 = fast::max(_13379, _3607._m0.z);
                float _13390 = _13387 - _13383;
                float _16992;
                if (_13390 > 1.0)
                {
                    _16992 = ((fast::min(_13387, _335._m35) - fast::min(_13383, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_13383, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_13387, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _13390;
                }
                else
                {
                    _16992 = exp((-fast::max((0.5 * (_13383 + _13387)) - _335._m35, 0.0)) / _335._m37);
                }
                float _13366 = _13352 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3617 * mix(_16992, 1.0, _335._m36));
                float _16997;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _16997 = 0.0;
                        break;
                    }
                    float _16993;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _16993 = 0.0;
                            break;
                        }
                        _16993 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_13427, _3607._m0));
                        break;
                    } while(false);
                    float _16996;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _16996 = 0.0;
                            break;
                        }
                        float _16995;
                        _16995 = 0.0;
                        for (int _16994 = 0; _16994 < 16; )
                        {
                            float2 _13594 = mix(_13427.xy, _3607._m0.xy, float2((float(_16994) + 0.5) * 0.0625));
                            float2 _13605 = fast::min(_13594 - _335._m8.xy, _335._m8.zw - _13594);
                            _16995 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13605.x, _13605.y)));
                            _16994++;
                            continue;
                        }
                        _16996 = 1.0 - exp(-(((_16995 * 0.375) * distance(_13427.xy, _3607._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _16997 = _335._m6.w * fast::max(_16993, _16996);
                    break;
                } while(false);
                float _17004;
                if ((_1007._m14 & 16777216) == 16777216)
                {
                    _17004 = 1.0 - smoothstep(_1007._m24, _1007._m25, _3617);
                }
                else
                {
                    _17004 = 1.0;
                }
                if ((_1007._m14 & 67108864) == 67108864)
                {
                    float3 _13261 = mix(_4087.xyz, _335._m6.xyz, float3(_13366));
                    float4 _16450;
                    _16450.x = _13261.x;
                    _16450.y = _13261.y;
                    _16450.z = _13261.z;
                    float3 _13645 = fast::normalize(_3607._m0 + _13426);
                    float4 _13679 = _907.sample(_907Smplr, float3(-_13645.x, _13645.yz));
                    float _13702 = fast::max(dot(_13645, _335._m31.xyz), 0.0);
                    float _13706 = 1.0 - abs(_13645.z);
                    float _17010;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _17010 = 0.0;
                            break;
                        }
                        float3 _13761 = fast::normalize(_13645);
                        float _13763 = _13761.z;
                        float _17009;
                        if (_13763 > 0.0)
                        {
                            _17009 = fast::clamp((fast::max(_335._m35 - _13379, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13379, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13763 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17009 = 1.0;
                        }
                        _17010 = (_13352 * (1.0 - smoothstep(0.0, _335._m7.z, _13763))) * mix(_17009, 1.0, _335._m36);
                        break;
                    } while(false);
                    _17015 = float4(mix(_16450.xyz, mix((_13679.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13702 * _13702) * _13702) * _13702) * _13706) * _13706) + (0.5 * powr(_13702, 64.0)))), _335._m6.xyz, float3(fast::max(_17010, _335._m6.w * _335._m30.w))), float3(_16997)), _4087.w * _17004);
                    break;
                }
                float4 _17016;
                if (_1007._m26 < 0.0)
                {
                    if (_17004 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13302 = mix(_4087.xyz, _335._m6.xyz, float3(_13366));
                    float4 _16472 = _4087;
                    _16472.x = _13302.x;
                    _16472.y = _13302.y;
                    _16472.z = _13302.z;
                    float3 _13846 = fast::normalize(_3607._m0 + _13426);
                    float4 _13880 = _907.sample(_907Smplr, float3(-_13846.x, _13846.yz));
                    float _13903 = fast::max(dot(_13846, _335._m31.xyz), 0.0);
                    float _13907 = 1.0 - abs(_13846.z);
                    float _17006;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _17006 = 0.0;
                            break;
                        }
                        float3 _13962 = fast::normalize(_13846);
                        float _13964 = _13962.z;
                        float _17005;
                        if (_13964 > 0.0)
                        {
                            _17005 = fast::clamp((fast::max(_335._m35 - _13379, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13379, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13964 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17005 = 1.0;
                        }
                        _17006 = (_13352 * (1.0 - smoothstep(0.0, _335._m7.z, _13964))) * mix(_17005, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _13315 = mix(_16472.xyz, mix((_13880.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13903 * _13903) * _13903) * _13903) * _13907) * _13907) + (0.5 * powr(_13903, 64.0)))), _335._m6.xyz, float3(fast::max(_17006, _335._m6.w * _335._m30.w))), float3(_16997));
                    float4 _16485 = _16472;
                    _16485.x = _13315.x;
                    _16485.y = _13315.y;
                    _16485.z = _13315.z;
                    _17016 = _16485;
                }
                else
                {
                    _17016 = mix(float4(_1007._m26, _1007._m26, _1007._m26, _1007._m27), _4087, float4(((1.0 - _13366) * (1.0 - _16997)) * _17004));
                }
                _17015 = _17016;
                break;
            } while(false);
            out.m_3541 = _17015;
        }
        if (_335._m26 == 1)
        {
            float3 _17780;
            do
            {
                int3 _14091 = clamp(int3(floor(((_3607._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _14118 = (((((_14091.z * int(_335._m5._m3.y)) + _14091.y) * int(_335._m5._m3.x)) + _14091.x) * 2) + 1;
                if (_1335._m0[_14118] < 3)
                {
                    _17780 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1335._m0[_14118] < 6)
                    {
                        _17780 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1335._m0[_14118] < 9)
                        {
                            _17780 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17780 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3541.x = _17780.x;
            out.m_3541.y = _17780.y;
            out.m_3541.z = _17780.z;
        }
        break;
    } while(false);
    return out;
}


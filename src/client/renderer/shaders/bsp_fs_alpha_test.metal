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

constant float _16517 = {};
constant float3 _16521 = {};
constant float4 _16531 = {};
constant float4 _18699 = {};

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

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2941& _2943 [[buffer(1)]], constant _1005& _1007 [[buffer(2)]], const device _2904& _2906 [[buffer(3)]], const device _2934& _2936 [[buffer(4)]], const device _1333& _1335 [[buffer(5)]], const device _1350& _1352 [[buffer(6)]], texture2d_array<float> _984 [[texture(0)]], depth2d<float> _2084 [[texture(1)]], depth2d<float> _2095 [[texture(2)]], depth2d<float> _2106 [[texture(3)]], depth2d<float> _2117 [[texture(4)]], depth2d<float> _2128 [[texture(5)]], depth2d<float> _2135 [[texture(6)]], texture3d<float> _1409 [[texture(7)]], texture3d<float> _1424 [[texture(8)]], texturecube<float> _907 [[texture(9)]], texture2d<float> _1140 [[texture(10)]], texture2d<float> _1144 [[texture(11)]], texture2d<float> _3877 [[texture(12)]], texture2d_array<float> _3588 [[texture(13)]], depth2d_array<float> _1718 [[texture(14)]], texture2d<float> _1602 [[texture(15)]], sampler _984Smplr [[sampler(0)]], sampler _2084Smplr [[sampler(1)]], sampler _2095Smplr [[sampler(2)]], sampler _2106Smplr [[sampler(3)]], sampler _2117Smplr [[sampler(4)]], sampler _2128Smplr [[sampler(5)]], sampler _2135Smplr [[sampler(6)]], sampler _1409Smplr [[sampler(7)]], sampler _1424Smplr [[sampler(8)]], sampler _907Smplr [[sampler(9)]], sampler _1140Smplr [[sampler(10)]], sampler _1144Smplr [[sampler(11)]], sampler _3877Smplr [[sampler(12)]], sampler _3588Smplr [[sampler(13)]], sampler _1718Smplr [[sampler(14)]], sampler _1602Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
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
            float2 _18408;
            if (_2943._m3 != 0)
            {
                float2 _15929 = _3578;
                _15929.x = 1.0 - _3578.x;
                _18408 = _15929;
            }
            else
            {
                _18408 = _3578;
            }
            float3 _3596 = float3(_18408, float(_2943._m2));
            out.m_3541 = float4(_3588.sample(_3588Smplr, _3596.xy, uint(rint(_3596.z))).xyz, 1.0);
            break;
        }
        float _4243;
        float3 _3612 = fast::normalize(-_3607._m2);
        float _3617 = length(_3607._m2);
        float2 _3624;
        _3624.x = _984.calculate_clamped_lod(_984Smplr, _3607._m6);
        _3624.y = _984.calculate_unclamped_lod(_984Smplr, _3607._m6);
        float2 _16569;
        do
        {
            _4243 = _1007._m12;
            if (_4243 == 0.0)
            {
                _16569 = _3607._m6;
                break;
            }
            float _4442 = 1.0 - fast::clamp((_3617 - _335._m17) * 0.001953125, 0.0, 1.0);
            if (_4442 <= 0.0)
            {
                _16569 = _3607._m6;
                break;
            }
            float3 _4275 = fast::normalize(_3612 * float3x3(_3607._m4, _3607._m5, _3607._m3));
            float2 _4288 = ((_4275.xy / float2(fast::max(_4275.z, 0.100000001490116119384765625))) * _4243) * _4243;
            float _4294 = length(_4288) / exp2(_3624.y);
            float _4298 = fast::clamp((_4294 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4442;
            if (_4298 <= 0.0)
            {
                _16569 = _3607._m6;
                break;
            }
            float _4318 = fast::clamp(ceil(((_4294 * _4298) * 2.0) * _335._m20), 1.0, 64.0 * _335._m20);
            float2 _4328 = (_4288 * _4298) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy));
            float2 _4331 = _4328 / float2(_4318);
            float _4333 = 1.0 / _4318;
            float2 _4343 = _3607._m6 + (_4328 * (1.0 - _1007._m13));
            float3 _4467 = float3(_4343, 1.0);
            float _4460 = 1.0 - _984.sample(_984Smplr, _4467.xy, uint(rint(_4467.z)), level(_3624.y)).w;
            float _16555;
            float _16556;
            float _16559;
            float _16561;
            float2 _16565;
            float2 _16567;
            float2 _16567_copy;
            _16567 = _4343;
            _16565 = _4343;
            _16561 = 0.0;
            _16559 = _4460;
            _16556 = _4460;
            _16555 = 0.0;
            for (int _16554 = 0; (_16554 < int(_4318)) && (_16555 < _16556); )
            {
                float2 _4367 = _16567 - _4331;
                float3 _4485 = float3(_4367, 1.0);
                _16567_copy = _16567;
                _16567 = _4367;
                _16565 = _16567_copy;
                _16561 = _16555;
                _16559 = _16556;
                _16556 = 1.0 - _984.sample(_984Smplr, _4485.xy, uint(rint(_4485.z)), level(_3624.y)).w;
                _16555 += _4333;
                _16554++;
                continue;
            }
            float _16558;
            float _16560;
            float _16562;
            float _16563;
            float2 _16564;
            float2 _16566;
            _16566 = _16567;
            _16564 = _16565;
            _16563 = _16555;
            _16562 = _16556;
            _16560 = _16561;
            _16558 = _16559;
            for (int _16557 = 0; _16557 < _335._m22; )
            {
                float2 _4388 = _16564 + _16566;
                float2 _4389 = _4388 * 0.5;
                float _4392 = _16560 + _16563;
                float _4393 = _4392 * 0.5;
                float3 _4503 = float3(_4389, 1.0);
                float _4496 = 1.0 - _984.sample(_984Smplr, _4503.xy, uint(rint(_4503.z)), level(_3624.y)).w;
                bool _4400 = _4393 < _4496;
                bool2 _18701 = bool2(_4400);
                _16566 = select(_4389, _16566, _18701);
                _16564 = select(_16564, _4389, _18701);
                _16563 = _4400 ? _16563 : _4393;
                _16562 = _4400 ? _16562 : _4496;
                _16560 = _4400 ? _4393 : _16560;
                _16558 = _4400 ? _4496 : _16558;
                _16557++;
                continue;
            }
            float _4416 = _16558 - _16560;
            _16569 = mix(_16564, _16566, float2(fast::clamp(_4416 / fast::max(_4416 - (_16562 - _16563), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3546)
        {
            float3 _4513 = float3(_16569, 0.0);
            float4 _4514 = _984.sample(_984Smplr, _4513.xy, uint(rint(_4513.z)));
            if ((_1007._m7 & 1024) == 1024)
            {
                if (_4514.w < _1007._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17646;
            if (_335._m26 == 2)
            {
                float3 _17644;
                do
                {
                    int3 _4574 = clamp(int3(floor(((_3607._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4601 = (((((_4574.z * int(_335._m5._m3.y)) + _4574.y) * int(_335._m5._m3.x)) + _4574.x) * 2) + 1;
                    if (_1335._m0[_4601] < 3)
                    {
                        _17644 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1335._m0[_4601] < 6)
                        {
                            _17644 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1335._m0[_4601] < 9)
                            {
                                _17644 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17644 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4523 = _17644 * (0.5 + dot(_4514.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15936 = _4514;
                _15936.x = _4523.x;
                _15936.y = _4523.y;
                _15936.z = _4523.z;
                _17646 = _15936;
            }
            else
            {
                _17646 = _4514;
            }
            out.m_3541 = _17646;
            out.m_3541 *= _3607._m8;
            float _4619 = _3617 - _335._m17;
            float _4621 = fast::clamp(_4619 * 0.0078125, 0.0, 1.0);
            bool _4626 = _4621 < 1.0;
            float4 _17708;
            float3 _17709;
            if ((_335._m27 > 0) || _4626)
            {
                float4 _17702;
                float3 _17703;
                if ((_1007._m14 & 131072) == 131072)
                {
                    _17703 = fast::normalize(_3607._m3);
                    _17702 = float4(_17646.xyz, powr(1.0 + _1007._m11, 4.0));
                }
                else
                {
                    float3 _4758 = float3(_16569, 1.0);
                    float3 _4769 = float3(_1007._m9, _1007._m9, 1.0);
                    float3 _4793 = float3(_16569, 2.0);
                    float4 _4794 = _984.sample(_984Smplr, _4793.xy, uint(rint(_4793.z)));
                    float2 _4826;
                    _4826.x = _984.calculate_clamped_lod(_984Smplr, _16569);
                    _4826.y = _984.calculate_unclamped_lod(_984Smplr, _16569);
                    float _4848 = powr(1.0 + (_1007._m11 * _4794.w), 4.0);
                    _17703 = fast::normalize(float3x3(_3607._m4, _3607._m5, _3607._m3) * (((_984.sample(_984Smplr, _4758.xy, uint(rint(_4758.z))).xyz * 2.0) - float3(1.0)) * _4769));
                    _17702 = float4(_4794.xyz * _1007._m10, _4848 * fast::min(1.0 / (1.0 + (_4848 * ((1.0 / fast::clamp(length(((_984.sample(_984Smplr, _4758.xy, uint(rint(_4758.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4769), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4848 * ((1.0 / fast::clamp(length(((_984.sample(_984Smplr, _4758.xy, uint(rint(_4758.z)), level(fast::max(1.0, _4826.x))).xyz * 2.0) - float3(1.0)) * _4769), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4900 = powr(fast::max(_17702.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15951 = _17702;
                _15951.x = _4900.x;
                _15951.y = _4900.y;
                _15951.z = _4900.z;
                _17709 = _17703;
                _17708 = _15951;
            }
            else
            {
                _17709 = _16521;
                _17708 = _16531;
            }
            float3 _17789;
            float3 _17790;
            float3 _17791;
            if (_4626)
            {
                float _4908 = fract(sin(dot(_3607._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4641 = sin(_4908);
                float _4643 = cos(_4908);
                float3 _5023 = fast::normalize(_3607._m1);
                float _5044 = 0.5 * _5023.z;
                float4 _5082 = _1424.sample(_1424Smplr, _3607._m7);
                float4 _5089 = _1424.sample(_1424Smplr, _3607._m7);
                float _5054 = fast::max(0.25, _5082.y) * (1.0 - (_5089.x * _335._m16));
                float3 _17720;
                _17720 = float3(0.0);
                for (int _17719 = 0; _17719 < _335._m27; )
                {
                    float3 _5142 = (_335._m29[_17719]._m1.xyz * _335._m29[_17719]._m1.w) * _335._m13;
                    _17720 += (powr(fast::max(mix(float3(dot(_5142, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5142, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17719]._m0.z, 0.0));
                    _17719++;
                    continue;
                }
                float3 _5077 = (powr(fast::max((powr(float3(2.0) + _907.sample(_907Smplr, _5023, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _5054, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5044)) + (((_17720 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5054), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5044));
                float3 _17732;
                float3 _17735;
                if (_335._m23 == 0)
                {
                    int3 _5183 = clamp(int3(floor(((_3607._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _5204 = ((((_5183.z * int(_335._m5._m3.y)) + _5183.y) * int(_335._m5._m3.x)) + _5183.x) * 2;
                    int _5210 = _5204 + 1;
                    float3 _17733;
                    float3 _17736;
                    _17736 = float3(0.0);
                    _17733 = float3(0.0);
                    float3 _18376;
                    float3 _18377;
                    for (int _17721 = 0; _17721 < _1335._m0[_5210]; _17736 = _18377, _17733 = _18376, _17721++)
                    {
                        int _4953 = _1335._m0[_5204] + _17721;
                        do
                        {
                            float3 _5250 = _2906._m1[_1352._m0[_4953]]._m0.xyz - _3607._m0;
                            float _5259 = fast::clamp(1.0 - (length(_5250) / _2906._m1[_1352._m0[_4953]]._m0.w), 0.0, 1.0);
                            if (_5259 <= 0.0)
                            {
                                _18377 = _17736;
                                _18376 = _17733;
                                break;
                            }
                            float3 _5273 = fast::normalize(_335._m2 * float4(_5250, 0.0)).xyz;
                            bool _5284 = _1007._m14 != 0;
                            float _5288 = dot(_5273, _17709);
                            float _18192;
                            if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _5284)
                            {
                                _18192 = abs(_5288);
                            }
                            else
                            {
                                _18192 = fast::max(0.0, _5288);
                            }
                            if ((_5259 * _18192) <= 0.0)
                            {
                                _18377 = _17736;
                                _18376 = _17733;
                                break;
                            }
                            float3 _5380 = (_2906._m1[_1352._m0[_4953]]._m1.xyz * _2906._m1[_1352._m0[_4953]]._m1.w) * _335._m13;
                            float3 _5393 = powr(fast::max(mix(float3(dot(_5380, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5380, float3(_335._m14)) * _5259, float3(0.0)), float3(2.2000000476837158203125));
                            float _18250;
                            do
                            {
                                if (_2906._m1[_1352._m0[_4953]]._m2.x < 0.0)
                                {
                                    _18250 = 1.0;
                                    break;
                                }
                                float2 _5456 = float2(int2(_2084.get_width(), _2084.get_height()));
                                float2 _5463 = _2906._m1[_1352._m0[_4953]]._m2 / _5456;
                                float3 _5473 = _3607._m0 - _2906._m1[_1352._m0[_4953]]._m0.xyz;
                                float _5485 = ((_2906._m1[_1352._m0[_4953]]._m0.w * 3.0) * (length(_5473) / _2906._m1[_1352._m0[_4953]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5507 = (_3607._m0 + ((_3607._m1 * _5485) * (1.0 - fast::max(dot(_3607._m1, fast::normalize(-_5473)), 0.0)))) - _2906._m1[_1352._m0[_4953]]._m0.xyz;
                                float _5513 = length(_5507) / _2906._m1[_1352._m0[_4953]]._m0.w;
                                float3 _5644 = abs(_5507);
                                float _5646 = _5644.x;
                                float _5648 = _5644.y;
                                bool _5649 = _5646 >= _5648;
                                bool _5657;
                                if (_5649)
                                {
                                    _5657 = _5646 >= _5644.z;
                                }
                                else
                                {
                                    _5657 = _5649;
                                }
                                int _18195;
                                if (_5657)
                                {
                                    _18195 = (_5507.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5683 = _5648 >= _5646;
                                    bool _5691;
                                    if (_5683)
                                    {
                                        _5691 = _5648 >= _5644.z;
                                    }
                                    else
                                    {
                                        _5691 = _5683;
                                    }
                                    int _18197;
                                    if (_5691)
                                    {
                                        _18197 = (_5507.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _18197 = (_5507.z > 0.0) ? 4 : 5;
                                    }
                                    _18195 = _18197;
                                }
                                float3 _18200;
                                float3 _18205;
                                if (_18195 == 0)
                                {
                                    _18205 = float3(0.0, -1.0, 0.0);
                                    _18200 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _18201;
                                    float3 _18206;
                                    if (_18195 == 1)
                                    {
                                        _18206 = float3(0.0, -1.0, 0.0);
                                        _18201 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _18202;
                                        float3 _18207;
                                        if (_18195 == 2)
                                        {
                                            _18207 = float3(0.0, 0.0, 1.0);
                                            _18202 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5755 = _18195 == 3;
                                            float3 _18203;
                                            if (_5755)
                                            {
                                                _18203 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _18203 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18195 == 4));
                                            }
                                            _18207 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5755));
                                            _18202 = _18203;
                                        }
                                        _18206 = _18207;
                                        _18201 = _18202;
                                    }
                                    _18205 = _18206;
                                    _18200 = _18201;
                                }
                                float2 _5525 = float2(0.5) / _5456;
                                float2 _5528 = _5463 + _5525;
                                float2 _5534 = (_5463 + float2(0.03125)) - _5525;
                                float _5541 = _5259 * fast::clamp(1.0 - (_3617 * 0.00048828125), 0.0, 1.0);
                                int _18210;
                                if (_5541 > 0.300000011920928955078125)
                                {
                                    _18210 = 1;
                                }
                                else
                                {
                                    _18210 = (_5541 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5554 = max(1, (_335._m18 / _18210));
                                float _18212;
                                _18212 = 0.0;
                                float _5628;
                                for (int _18211 = 0; _18211 < _5554; _18212 = _5628, _18211++)
                                {
                                    float3 _5600 = _5507 + (((_18200 * ((_4643 * _2351[_18211].x) - (_4641 * _2351[_18211].y))) - (_18205 * ((_4641 * _2351[_18211].x) + (_4643 * _2351[_18211].y)))) * _5485);
                                    float3 _5772 = abs(_5600);
                                    float _5774 = _5772.x;
                                    float _5776 = _5772.y;
                                    bool _5777 = _5774 >= _5776;
                                    bool _5785;
                                    if (_5777)
                                    {
                                        _5785 = _5774 >= _5772.z;
                                    }
                                    else
                                    {
                                        _5785 = _5777;
                                    }
                                    float _18213;
                                    float _18218;
                                    float _18223;
                                    int _18228;
                                    if (_5785)
                                    {
                                        bool _5791 = _5600.x > 0.0;
                                        float _18214;
                                        if (_5791)
                                        {
                                            _18214 = -_5600.z;
                                        }
                                        else
                                        {
                                            _18214 = _5600.z;
                                        }
                                        _18228 = _5791 ? 0 : 1;
                                        _18223 = _5774;
                                        _18218 = -_5600.y;
                                        _18213 = _18214;
                                    }
                                    else
                                    {
                                        bool _5811 = _5776 >= _5774;
                                        bool _5819;
                                        if (_5811)
                                        {
                                            _5819 = _5776 >= _5772.z;
                                        }
                                        else
                                        {
                                            _5819 = _5811;
                                        }
                                        float _18215;
                                        float _18220;
                                        float _18225;
                                        int _18230;
                                        if (_5819)
                                        {
                                            bool _5825 = _5600.y > 0.0;
                                            float _18221;
                                            if (_5825)
                                            {
                                                _18221 = _5600.z;
                                            }
                                            else
                                            {
                                                _18221 = -_5600.z;
                                            }
                                            _18230 = _5825 ? 2 : 3;
                                            _18225 = _5776;
                                            _18220 = _18221;
                                            _18215 = _5600.x;
                                        }
                                        else
                                        {
                                            bool _5843 = _5600.z > 0.0;
                                            float _18217;
                                            if (_5843)
                                            {
                                                _18217 = _5600.x;
                                            }
                                            else
                                            {
                                                _18217 = -_5600.x;
                                            }
                                            _18230 = _5843 ? 4 : 5;
                                            _18225 = _5772.z;
                                            _18220 = -_5600.y;
                                            _18215 = _18217;
                                        }
                                        _18228 = _18230;
                                        _18223 = _18225;
                                        _18218 = _18220;
                                        _18213 = _18215;
                                    }
                                    float2 _5868 = (float2(_18213, _18218) / float2(2.0 * _18223)) + float2(0.5);
                                    _5868.y = 1.0 - _5868.y;
                                    float3 _5624 = float3(fast::clamp(_5463 + (_5868 * float2(0.03125)), _5528, _5534), _5513);
                                    float _18233;
                                    do
                                    {
                                        if (_18228 == 0)
                                        {
                                            _18233 = _2084.sample_compare(_2084Smplr, _5624.xy, _5513);
                                            break;
                                        }
                                        else
                                        {
                                            if (_18228 == 1)
                                            {
                                                _18233 = _2095.sample_compare(_2095Smplr, _5624.xy, _5513);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18228 == 2)
                                                {
                                                    _18233 = _2106.sample_compare(_2106Smplr, _5624.xy, _5513);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18228 == 3)
                                                    {
                                                        _18233 = _2117.sample_compare(_2117Smplr, _5624.xy, _5513);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18228 == 4)
                                                        {
                                                            _18233 = _2128.sample_compare(_2128Smplr, _5624.xy, _5513);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _18233 = _2135.sample_compare(_2135Smplr, _5624.xy, _5513);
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
                                    _5628 = _18212 + _18233;
                                }
                                _18250 = _18212 / float(_5554);
                                break;
                            } while(false);
                            if (_18250 <= 0.0)
                            {
                                _18377 = _17736;
                                _18376 = _17733;
                                break;
                            }
                            bool _5321 = !_5284;
                            bool _5327;
                            if (_5321)
                            {
                                _5327 = _335._m19 != 0;
                            }
                            else
                            {
                                _5327 = _5321;
                            }
                            float _18363;
                            if (_5327)
                            {
                                float _18330;
                                do
                                {
                                    float3 _5962 = fast::normalize(float3(dot(_5273, _3607._m4), dot(_5273, _3607._m5), dot(_5273, _3607._m3)));
                                    float2 _5975 = ((_5962.xy / float2(fast::max(_5962.z, 0.100000001490116119384765625))) * _4243) * _4243;
                                    float _5981 = length(_5975) / exp2(_3624.y);
                                    float _6083 = fast::clamp((_5981 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6083 <= 0.0)
                                    {
                                        _18330 = 1.0;
                                        break;
                                    }
                                    float3 _6090 = float3(_16569, 1.0);
                                    float4 _6092 = _984.sample(_984Smplr, _6090.xy, uint(rint(_6090.z)), level(_3624.y));
                                    float _6093 = _6092.w;
                                    float _5994 = 1.0 - _6093;
                                    float _5997 = _6083 * _5994;
                                    float _6014 = fast::clamp(ceil(((_5981 * _5997) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                    float3 _6031 = float3((_5975 * _5997) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _5994) / float3(_6014);
                                    float _18325;
                                    float3 _18328;
                                    _18328 = float3(_16569, _6093);
                                    _18325 = 0.0;
                                    int _18324 = 0;
                                    for (;;)
                                    {
                                        bool _6043 = _18324 < int(_6014);
                                        bool _6049;
                                        if (_6043)
                                        {
                                            _6049 = (_18325 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6049 = _6043;
                                        }
                                        if (_6049)
                                        {
                                            float3 _6053 = _18328 + _6031;
                                            float3 _6100 = float3(_6053.xy, 1.0);
                                            _18328 = _6053;
                                            _18325 = fast::max(_18325, _984.sample(_984Smplr, _6100.xy, uint(rint(_6100.z)), level(_3624.y)).w - _6053.z);
                                            _18324++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _18330 = fast::clamp(1.0 - (_18325 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5334 = _18250 * _18330;
                                if (_5334 <= 0.0)
                                {
                                    _18377 = _17736;
                                    _18376 = _17733;
                                    break;
                                }
                                _18363 = _5334;
                            }
                            else
                            {
                                _18363 = _18250;
                            }
                            _18377 = _17736 + ((_5393 * _18192) * _18363);
                            _18376 = _17733 + (((_5393 * _18363) * _17708.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5273 + _3612), _17709)), _17708.w));
                            break;
                        } while(false);
                    }
                    _17735 = _17736;
                    _17732 = _17733;
                }
                else
                {
                    _17735 = float3(0.0);
                    _17732 = float3(0.0);
                }
                float3 _17731;
                float3 _17734;
                _17734 = _17735;
                _17731 = _17732;
                spvUnsafeArray<uint4, 4> _4921;
                float3 _18506;
                float3 _18507;
                for (int _17722 = 0; _17722 < _2936._m0; _17734 = _18507, _17731 = _18506, _17722++)
                {
                    _4921[0] = _2943._m1[0u];
                    _4921[1] = _2943._m1[1u];
                    _4921[2] = _2943._m1[2u];
                    _4921[3] = _2943._m1[3u];
                    if ((_4921[_17722 >> 7][(_17722 >> 5) & 3] & (1u << uint(_17722 & 31))) != 0u)
                    {
                        float3 _18159;
                        float3 _18160;
                        do
                        {
                            float3 _6176 = _2936._m1[_17722]._m0.xyz - _3607._m0;
                            float _6185 = fast::clamp(1.0 - (length(_6176) / _2936._m1[_17722]._m0.w), 0.0, 1.0);
                            if (_6185 <= 0.0)
                            {
                                _18160 = _17734;
                                _18159 = _17731;
                                break;
                            }
                            float3 _6199 = fast::normalize(_335._m2 * float4(_6176, 0.0)).xyz;
                            bool _6210 = _1007._m14 != 0;
                            float _6214 = dot(_6199, _17709);
                            float _17975;
                            if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _6210)
                            {
                                _17975 = abs(_6214);
                            }
                            else
                            {
                                _17975 = fast::max(0.0, _6214);
                            }
                            if ((_6185 * _17975) <= 0.0)
                            {
                                _18160 = _17734;
                                _18159 = _17731;
                                break;
                            }
                            float3 _6306 = (_2936._m1[_17722]._m1.xyz * _2936._m1[_17722]._m1.w) * _335._m13;
                            float3 _6319 = powr(fast::max(mix(float3(dot(_6306, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6306, float3(_335._m14)) * _6185, float3(0.0)), float3(2.2000000476837158203125));
                            float _18033;
                            do
                            {
                                if (_2936._m1[_17722]._m2.x < 0.0)
                                {
                                    _18033 = 1.0;
                                    break;
                                }
                                float2 _6382 = float2(int2(_2084.get_width(), _2084.get_height()));
                                float2 _6389 = _2936._m1[_17722]._m2 / _6382;
                                float3 _6399 = _3607._m0 - _2936._m1[_17722]._m0.xyz;
                                float _6411 = ((_2936._m1[_17722]._m0.w * 3.0) * (length(_6399) / _2936._m1[_17722]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6433 = (_3607._m0 + ((_3607._m1 * _6411) * (1.0 - fast::max(dot(_3607._m1, fast::normalize(-_6399)), 0.0)))) - _2936._m1[_17722]._m0.xyz;
                                float _6439 = length(_6433) / _2936._m1[_17722]._m0.w;
                                float3 _6570 = abs(_6433);
                                float _6572 = _6570.x;
                                float _6574 = _6570.y;
                                bool _6575 = _6572 >= _6574;
                                bool _6583;
                                if (_6575)
                                {
                                    _6583 = _6572 >= _6570.z;
                                }
                                else
                                {
                                    _6583 = _6575;
                                }
                                int _17978;
                                if (_6583)
                                {
                                    _17978 = (_6433.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6609 = _6574 >= _6572;
                                    bool _6617;
                                    if (_6609)
                                    {
                                        _6617 = _6574 >= _6570.z;
                                    }
                                    else
                                    {
                                        _6617 = _6609;
                                    }
                                    int _17980;
                                    if (_6617)
                                    {
                                        _17980 = (_6433.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17980 = (_6433.z > 0.0) ? 4 : 5;
                                    }
                                    _17978 = _17980;
                                }
                                float3 _17983;
                                float3 _17988;
                                if (_17978 == 0)
                                {
                                    _17988 = float3(0.0, -1.0, 0.0);
                                    _17983 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17984;
                                    float3 _17989;
                                    if (_17978 == 1)
                                    {
                                        _17989 = float3(0.0, -1.0, 0.0);
                                        _17984 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17985;
                                        float3 _17990;
                                        if (_17978 == 2)
                                        {
                                            _17990 = float3(0.0, 0.0, 1.0);
                                            _17985 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6681 = _17978 == 3;
                                            float3 _17986;
                                            if (_6681)
                                            {
                                                _17986 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17986 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17978 == 4));
                                            }
                                            _17990 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6681));
                                            _17985 = _17986;
                                        }
                                        _17989 = _17990;
                                        _17984 = _17985;
                                    }
                                    _17988 = _17989;
                                    _17983 = _17984;
                                }
                                float2 _6451 = float2(0.5) / _6382;
                                float2 _6454 = _6389 + _6451;
                                float2 _6460 = (_6389 + float2(0.03125)) - _6451;
                                float _6467 = _6185 * fast::clamp(1.0 - (_3617 * 0.00048828125), 0.0, 1.0);
                                int _17993;
                                if (_6467 > 0.300000011920928955078125)
                                {
                                    _17993 = 1;
                                }
                                else
                                {
                                    _17993 = (_6467 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6480 = max(1, (_335._m18 / _17993));
                                float _17995;
                                _17995 = 0.0;
                                float _6554;
                                for (int _17994 = 0; _17994 < _6480; _17995 = _6554, _17994++)
                                {
                                    float3 _6526 = _6433 + (((_17983 * ((_4643 * _2351[_17994].x) - (_4641 * _2351[_17994].y))) - (_17988 * ((_4641 * _2351[_17994].x) + (_4643 * _2351[_17994].y)))) * _6411);
                                    float3 _6698 = abs(_6526);
                                    float _6700 = _6698.x;
                                    float _6702 = _6698.y;
                                    bool _6703 = _6700 >= _6702;
                                    bool _6711;
                                    if (_6703)
                                    {
                                        _6711 = _6700 >= _6698.z;
                                    }
                                    else
                                    {
                                        _6711 = _6703;
                                    }
                                    float _17996;
                                    float _18001;
                                    float _18006;
                                    int _18011;
                                    if (_6711)
                                    {
                                        bool _6717 = _6526.x > 0.0;
                                        float _17997;
                                        if (_6717)
                                        {
                                            _17997 = -_6526.z;
                                        }
                                        else
                                        {
                                            _17997 = _6526.z;
                                        }
                                        _18011 = _6717 ? 0 : 1;
                                        _18006 = _6700;
                                        _18001 = -_6526.y;
                                        _17996 = _17997;
                                    }
                                    else
                                    {
                                        bool _6737 = _6702 >= _6700;
                                        bool _6745;
                                        if (_6737)
                                        {
                                            _6745 = _6702 >= _6698.z;
                                        }
                                        else
                                        {
                                            _6745 = _6737;
                                        }
                                        float _17998;
                                        float _18003;
                                        float _18008;
                                        int _18013;
                                        if (_6745)
                                        {
                                            bool _6751 = _6526.y > 0.0;
                                            float _18004;
                                            if (_6751)
                                            {
                                                _18004 = _6526.z;
                                            }
                                            else
                                            {
                                                _18004 = -_6526.z;
                                            }
                                            _18013 = _6751 ? 2 : 3;
                                            _18008 = _6702;
                                            _18003 = _18004;
                                            _17998 = _6526.x;
                                        }
                                        else
                                        {
                                            bool _6769 = _6526.z > 0.0;
                                            float _18000;
                                            if (_6769)
                                            {
                                                _18000 = _6526.x;
                                            }
                                            else
                                            {
                                                _18000 = -_6526.x;
                                            }
                                            _18013 = _6769 ? 4 : 5;
                                            _18008 = _6698.z;
                                            _18003 = -_6526.y;
                                            _17998 = _18000;
                                        }
                                        _18011 = _18013;
                                        _18006 = _18008;
                                        _18001 = _18003;
                                        _17996 = _17998;
                                    }
                                    float2 _6794 = (float2(_17996, _18001) / float2(2.0 * _18006)) + float2(0.5);
                                    _6794.y = 1.0 - _6794.y;
                                    float3 _6550 = float3(fast::clamp(_6389 + (_6794 * float2(0.03125)), _6454, _6460), _6439);
                                    float _18016;
                                    do
                                    {
                                        if (_18011 == 0)
                                        {
                                            _18016 = _2084.sample_compare(_2084Smplr, _6550.xy, _6439);
                                            break;
                                        }
                                        else
                                        {
                                            if (_18011 == 1)
                                            {
                                                _18016 = _2095.sample_compare(_2095Smplr, _6550.xy, _6439);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18011 == 2)
                                                {
                                                    _18016 = _2106.sample_compare(_2106Smplr, _6550.xy, _6439);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18011 == 3)
                                                    {
                                                        _18016 = _2117.sample_compare(_2117Smplr, _6550.xy, _6439);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18011 == 4)
                                                        {
                                                            _18016 = _2128.sample_compare(_2128Smplr, _6550.xy, _6439);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _18016 = _2135.sample_compare(_2135Smplr, _6550.xy, _6439);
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
                                    _6554 = _17995 + _18016;
                                }
                                _18033 = _17995 / float(_6480);
                                break;
                            } while(false);
                            if (_18033 <= 0.0)
                            {
                                _18160 = _17734;
                                _18159 = _17731;
                                break;
                            }
                            bool _6247 = !_6210;
                            bool _6253;
                            if (_6247)
                            {
                                _6253 = _335._m19 != 0;
                            }
                            else
                            {
                                _6253 = _6247;
                            }
                            float _18146;
                            if (_6253)
                            {
                                float _18113;
                                do
                                {
                                    float3 _6888 = fast::normalize(float3(dot(_6199, _3607._m4), dot(_6199, _3607._m5), dot(_6199, _3607._m3)));
                                    float2 _6901 = ((_6888.xy / float2(fast::max(_6888.z, 0.100000001490116119384765625))) * _4243) * _4243;
                                    float _6907 = length(_6901) / exp2(_3624.y);
                                    float _7009 = fast::clamp((_6907 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7009 <= 0.0)
                                    {
                                        _18113 = 1.0;
                                        break;
                                    }
                                    float3 _7016 = float3(_16569, 1.0);
                                    float4 _7018 = _984.sample(_984Smplr, _7016.xy, uint(rint(_7016.z)), level(_3624.y));
                                    float _7019 = _7018.w;
                                    float _6920 = 1.0 - _7019;
                                    float _6923 = _7009 * _6920;
                                    float _6940 = fast::clamp(ceil(((_6907 * _6923) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                    float3 _6957 = float3((_6901 * _6923) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _6920) / float3(_6940);
                                    float _18108;
                                    float3 _18111;
                                    _18111 = float3(_16569, _7019);
                                    _18108 = 0.0;
                                    int _18107 = 0;
                                    for (;;)
                                    {
                                        bool _6969 = _18107 < int(_6940);
                                        bool _6975;
                                        if (_6969)
                                        {
                                            _6975 = (_18108 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6975 = _6969;
                                        }
                                        if (_6975)
                                        {
                                            float3 _6979 = _18111 + _6957;
                                            float3 _7026 = float3(_6979.xy, 1.0);
                                            _18111 = _6979;
                                            _18108 = fast::max(_18108, _984.sample(_984Smplr, _7026.xy, uint(rint(_7026.z)), level(_3624.y)).w - _6979.z);
                                            _18107++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _18113 = fast::clamp(1.0 - (_18108 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6260 = _18033 * _18113;
                                if (_6260 <= 0.0)
                                {
                                    _18160 = _17734;
                                    _18159 = _17731;
                                    break;
                                }
                                _18146 = _6260;
                            }
                            else
                            {
                                _18146 = _18033;
                            }
                            _18160 = _17734 + ((_6319 * _17975) * _18146);
                            _18159 = _17731 + (((_6319 * _18146) * _17708.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6199 + _3612), _17709)), _17708.w));
                            break;
                        } while(false);
                        _18507 = _18160;
                        _18506 = _18159;
                    }
                    else
                    {
                        _18507 = _17734;
                        _18506 = _17731;
                    }
                }
                float3 _17785;
                do
                {
                    float4 _7149 = _1409.sample(_1409Smplr, _3607._m7);
                    float3 _7157 = ((_7149.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _7075 = length(_7157);
                    if (_7075 == 0.0)
                    {
                        _17785 = _17734;
                        break;
                    }
                    float _7101 = _7075 * ((dot(_3607._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _7157)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7101 == 0.0)
                    {
                        _17785 = _17734;
                        break;
                    }
                    float3 _7117 = (_3607._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _7172 = floor(_7117);
                    float3 _7175 = _7117 - _7172;
                    float3 _7183 = (_7175 * _7175) * (float3(3.0) - (_7175 * 2.0));
                    float3 _7257 = fract(_7172 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7266 = _7257 + float3(dot(_7257, _7257.yxz + float3(19.1900005340576171875)));
                    float _7268 = _7266.x;
                    float _7270 = _7266.y;
                    float _7273 = _7266.z;
                    float3 _7300 = fract((_7172 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7309 = _7300 + float3(dot(_7300, _7300.yxz + float3(19.1900005340576171875)));
                    float _7311 = _7309.x;
                    float _7313 = _7309.y;
                    float _7316 = _7309.z;
                    float _7197 = _7183.x;
                    float3 _7343 = fract((_7172 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7352 = _7343 + float3(dot(_7343, _7343.yxz + float3(19.1900005340576171875)));
                    float _7354 = _7352.x;
                    float _7356 = _7352.y;
                    float _7359 = _7352.z;
                    float3 _7386 = fract((_7172 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7395 = _7386 + float3(dot(_7386, _7386.yxz + float3(19.1900005340576171875)));
                    float _7397 = _7395.x;
                    float _7399 = _7395.y;
                    float _7402 = _7395.z;
                    float _7215 = _7183.z;
                    float3 _7429 = fract((_7172 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7438 = _7429 + float3(dot(_7429, _7429.yxz + float3(19.1900005340576171875)));
                    float _7440 = _7438.x;
                    float _7442 = _7438.y;
                    float _7445 = _7438.z;
                    float3 _7472 = fract((_7172 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7481 = _7472 + float3(dot(_7472, _7472.yxz + float3(19.1900005340576171875)));
                    float _7483 = _7481.x;
                    float _7485 = _7481.y;
                    float _7488 = _7481.z;
                    float3 _7515 = fract((_7172 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7524 = _7515 + float3(dot(_7515, _7515.yxz + float3(19.1900005340576171875)));
                    float _7526 = _7524.x;
                    float _7528 = _7524.y;
                    float _7531 = _7524.z;
                    float3 _7558 = fract((_7172 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7567 = _7558 + float3(dot(_7558, _7558.yxz + float3(19.1900005340576171875)));
                    float _7569 = _7567.x;
                    float _7571 = _7567.y;
                    float _7574 = _7567.z;
                    float _7252 = mix(mix(mix(dot(_7175, float3(-1.0) + (fract(float3((_7268 + _7270) * _7273, (_7268 + _7273) * _7270, (_7270 + _7273) * _7268)) * 2.0)), dot(_7175 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7311 + _7313) * _7316, (_7311 + _7316) * _7313, (_7313 + _7316) * _7311)) * 2.0)), _7197), mix(dot(_7175 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7354 + _7356) * _7359, (_7354 + _7359) * _7356, (_7356 + _7359) * _7354)) * 2.0)), dot(_7175 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7397 + _7399) * _7402, (_7397 + _7402) * _7399, (_7399 + _7402) * _7397)) * 2.0)), _7197), _7215), mix(mix(dot(_7175 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7440 + _7442) * _7445, (_7440 + _7445) * _7442, (_7442 + _7445) * _7440)) * 2.0)), dot(_7175 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7483 + _7485) * _7488, (_7483 + _7488) * _7485, (_7485 + _7488) * _7483)) * 2.0)), _7197), mix(dot(_7175 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7526 + _7528) * _7531, (_7526 + _7531) * _7528, (_7528 + _7531) * _7526)) * 2.0)), dot(_7175 - float3(1.0), float3(-1.0) + (fract(float3((_7569 + _7571) * _7574, (_7569 + _7574) * _7571, (_7571 + _7574) * _7569)) * 2.0)), _7197), _7215), _7183.y);
                    _17785 = _17734 + fast::max(float3(0.0), ((_5077 + _17734) * _7101) * fast::clamp(powr(1.019999980926513671875 - abs(_7252), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _4655 = float3(_4621);
                _17791 = mix(_5077, _3607._m9, _4655);
                _17790 = mix(_17785, _3607._m10, _4655);
                _17789 = _17731 * (1.0 - _4621);
            }
            else
            {
                _17791 = _3607._m9;
                _17790 = _3607._m10;
                _17789 = float3(0.0);
            }
            bool _7624 = (_1007._m7 & 112) != int(0u);
            bool _7628 = (_1007._m7 & 8) != int(0u);
            bool _7631 = _1007._m14 != 0;
            float _7769 = 1.0 - fast::clamp(_4619 * 0.001953125, 0.0, 1.0);
            float3 _17804;
            float3 _17805;
            _17805 = _17790;
            _17804 = _17789;
            float3 _18520;
            float3 _18521;
            float _18585;
            float _17847;
            for (int _17803 = 0; _17803 < _335._m27; _17847 = _18585, _17805 = _18521, _17804 = _18520, _17803++)
            {
                float3 _7653 = fast::normalize(_335._m2 * float4(_335._m29[_17803]._m0.xyz, 0.0)).xyz;
                float _7657 = dot(_7653, _17709);
                float _17815;
                if ((_7624 || _7628) || _7631)
                {
                    _17815 = abs(_7657);
                }
                else
                {
                    _17815 = fast::max(0.0, _7657);
                }
                if (_17815 <= 0.0)
                {
                    _18585 = _17847;
                    _18521 = _17805;
                    _18520 = _17804;
                    continue;
                }
                float _17867;
                if (_335._m29[_17803]._m5 > 0.0)
                {
                    float _7813 = mix(1.0, _1602.sample(_1602Smplr, (((_3607._m0.xy + (_335._m41.xy * (_335._m41.z - _3607._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17803]._m5 * fast::clamp(1.0 - ((_3607._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    if (_7813 <= 0.0)
                    {
                        _18585 = _17847;
                        _18521 = _17805;
                        _18520 = _17804;
                        continue;
                    }
                    _17867 = _7813;
                }
                else
                {
                    _17867 = 1.0;
                }
                float3 _7693 = fast::normalize(_3607._m1);
                float _17842;
                do
                {
                    if (_335._m29[_17803]._m3 == 0)
                    {
                        _17842 = 1.0;
                        break;
                    }
                    float2 _7865 = float2(1.0) / float2(int3(_1718.get_width(), _1718.get_height(), _1718.get_array_size()).xy);
                    bool _17834;
                    float _17843;
                    int _17818 = 0;
                    for (;;)
                    {
                        if (_17818 < _335._m29[_17803]._m3)
                        {
                            int _7948 = _17818 / 4;
                            int _7950 = spvSMod(_17818, 4);
                            float4 _7966 = _335._m29[_17803]._m7[_17818] * float4(_3607._m0 + (_7693 * _335._m29[_17803]._m2[_7948][_7950]), 1.0);
                            float _7969 = _7966.x * 0.5;
                            float _7970 = _7969 + 0.5;
                            float _7973 = _7966.y * 0.5;
                            float _7974 = 0.5 - _7973;
                            float _7976 = _7966.z;
                            float3 _7977 = float3(_7970, _7974, _7976);
                            float _7993 = _7865.x * 2.0;
                            float _7994 = fast::min(fast::min(_7970, _7974), fast::min(0.5 - _7969, _7973 + 0.5)) - _7993;
                            if ((isunordered(_7994, 0.0) || _7994 < 0.0))
                            {
                                _17818++;
                                continue;
                            }
                            float _8042 = float(_335._m29[_17803]._m4 + _17818);
                            int _17819;
                            float _17820;
                            _17820 = 0.0;
                            _17819 = -1;
                            float _17841;
                            for (; _17819 <= 1; _17820 = _17841, _17819++)
                            {
                                _17841 = _17820;
                                for (int _17839 = -1; _17839 <= 1; )
                                {
                                    float4 _8069 = float4(_7977.xy + (float2(float(_17819), float(_17839)) * _7865), _8042, _7976);
                                    _17841 += _1718.sample_compare(_1718Smplr, _8069.xy, uint(rint(_8069.z)), _7976);
                                    _17839++;
                                    continue;
                                }
                            }
                            float _8083 = _17820 * 0.111111111938953399658203125;
                            int _8014 = _17818 + 1;
                            bool _8020 = _335._m29[_17803]._m6 > 0.0;
                            float _17821;
                            if ((_8014 == _335._m29[_17803]._m3) && _8020)
                            {
                                _17821 = mix(1.0, _8083, fast::clamp(_7994 / _335._m29[_17803]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17821 = _8083;
                            }
                            float _7890 = _7994 * 10.0;
                            bool _7892 = _7890 < 1.0;
                            bool _7899;
                            if (_7892)
                            {
                                _7899 = _8014 < _335._m29[_17803]._m3;
                            }
                            else
                            {
                                _7899 = _7892;
                            }
                            float _17831;
                            if (_7899)
                            {
                                float4 _8108 = _335._m29[_17803]._m7[_8014] * float4(_3607._m0 + (_7693 * _335._m29[_17803]._m2[_8014 / 4][spvSMod(_8014, 4)]), 1.0);
                                float _8111 = _8108.x * 0.5;
                                float _8112 = _8111 + 0.5;
                                float _8115 = _8108.y * 0.5;
                                float _8116 = 0.5 - _8115;
                                float _8118 = _8108.z;
                                float3 _8119 = float3(_8112, _8116, _8118);
                                float _8136 = fast::min(fast::min(_8112, _8116), fast::min(0.5 - _8111, _8115 + 0.5)) - _7993;
                                float _17832;
                                if (_8136 >= 0.0)
                                {
                                    float _8184 = float(_335._m29[_17803]._m4 + _8014);
                                    int _17826;
                                    float _17827;
                                    _17827 = 0.0;
                                    _17826 = -1;
                                    float _17838;
                                    for (; _17826 <= 1; _17827 = _17838, _17826++)
                                    {
                                        _17838 = _17827;
                                        for (int _17836 = -1; _17836 <= 1; )
                                        {
                                            float4 _8211 = float4(_8119.xy + (float2(float(_17826), float(_17836)) * _7865), _8184, _8118);
                                            _17838 += _1718.sample_compare(_1718Smplr, _8211.xy, uint(rint(_8211.z)), _8118);
                                            _17836++;
                                            continue;
                                        }
                                    }
                                    float _8225 = _17827 * 0.111111111938953399658203125;
                                    float _17828;
                                    if (((_17818 + 2) == _335._m29[_17803]._m3) && _8020)
                                    {
                                        _17828 = mix(1.0, _8225, fast::clamp(_8136 / _335._m29[_17803]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17828 = _8225;
                                    }
                                    _17832 = mix(_17828, _17821, _7890);
                                }
                                else
                                {
                                    float _17833;
                                    if (_8020)
                                    {
                                        _17833 = mix(1.0, _17821, _7890);
                                    }
                                    else
                                    {
                                        _17833 = _17821;
                                    }
                                    _17832 = _17833;
                                }
                                _17831 = _17832;
                            }
                            else
                            {
                                _17831 = _17821;
                            }
                            _17843 = _17831;
                            _17834 = true;
                            break;
                        }
                        else
                        {
                            _17843 = _17847;
                            _17834 = false;
                            break;
                        }
                    }
                    if (_17834)
                    {
                        _17842 = _17843;
                        break;
                    }
                    _17842 = 1.0;
                    break;
                } while(false);
                float _7699 = _17867 * _17842;
                if (_7699 <= 0.0)
                {
                    _18585 = _17842;
                    _18521 = _17805;
                    _18520 = _17804;
                    continue;
                }
                bool _7705 = !_7631;
                bool _7711;
                if (_7705)
                {
                    _7711 = _335._m19 != 0;
                }
                else
                {
                    _7711 = _7705;
                }
                bool _7717;
                if (_7711)
                {
                    _7717 = _4243 != 0.0;
                }
                else
                {
                    _7717 = _7711;
                }
                float _17965;
                if (_7717 && (_7769 > 0.0))
                {
                    float _17920;
                    do
                    {
                        float3 _8263 = fast::normalize(float3(dot(_7653, _3607._m4), dot(_7653, _3607._m5), dot(_7653, _3607._m3)));
                        float2 _8276 = ((_8263.xy / float2(fast::max(_8263.z, 0.100000001490116119384765625))) * _4243) * _4243;
                        float _8282 = length(_8276) / exp2(_3624.y);
                        float _8384 = fast::clamp((_8282 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                        if (_8384 <= 0.0)
                        {
                            _17920 = 1.0;
                            break;
                        }
                        float3 _8391 = float3(_16569, 1.0);
                        float4 _8393 = _984.sample(_984Smplr, _8391.xy, uint(rint(_8391.z)), level(_3624.y));
                        float _8394 = _8393.w;
                        float _8295 = 1.0 - _8394;
                        float _8298 = _8384 * _8295;
                        float _8315 = fast::clamp(ceil(((_8282 * _8298) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                        float3 _8332 = float3((_8276 * _8298) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _8295) / float3(_8315);
                        float _17915;
                        float3 _17918;
                        _17918 = float3(_16569, _8394);
                        _17915 = 0.0;
                        int _17914 = 0;
                        for (;;)
                        {
                            bool _8344 = _17914 < int(_8315);
                            bool _8350;
                            if (_8344)
                            {
                                _8350 = (_17915 * 32.0) < 1.0;
                            }
                            else
                            {
                                _8350 = _8344;
                            }
                            if (_8350)
                            {
                                float3 _8354 = _17918 + _8332;
                                float3 _8401 = float3(_8354.xy, 1.0);
                                _17918 = _8354;
                                _17915 = fast::max(_17915, _984.sample(_984Smplr, _8401.xy, uint(rint(_8401.z)), level(_3624.y)).w - _8354.z);
                                _17914++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        _17920 = fast::clamp(1.0 - (_17915 * 32.0), 0.0, 1.0);
                        break;
                    } while(false);
                    float _7729 = _7699 * mix(1.0, _17920, _7769);
                    if (_7729 <= 0.0)
                    {
                        _18585 = _17842;
                        _18521 = _17805;
                        _18520 = _17804;
                        continue;
                    }
                    _17965 = _7729;
                }
                else
                {
                    _17965 = _7699;
                }
                float3 _8424 = (_335._m29[_17803]._m1.xyz * _335._m29[_17803]._m1.w) * _335._m13;
                float3 _8437 = powr(fast::max(mix(float3(dot(_8424, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8424, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _18585 = _17842;
                _18521 = _17805 + ((_8437 * _17815) * _17965);
                _18520 = _17804 + (((_8437 * _17965) * _17708.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7653 + _3612), _17709)), _17708.w));
            }
            float4 _3697 = out.m_3541;
            float3 _8485 = powr(fast::max((powr(fast::max(_3697.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_17791 + _17805)) + _17804, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3541.x = _8485.x;
            out.m_3541.y = _8485.y;
            out.m_3541.z = _8485.z;
            float4 _3710 = out.m_3541;
            float _8493 = _335._m6.w * _335._m34;
            float3 _8567 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8568 = -_8567;
            float _8520 = _8568.z;
            float _8524 = fast::min(_8520, _3607._m0.z);
            float _8528 = fast::max(_8520, _3607._m0.z);
            float _8531 = _8528 - _8524;
            float _17806;
            if (_8531 > 1.0)
            {
                _17806 = ((fast::min(_8528, _335._m35) - fast::min(_8524, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8524, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8528, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8531;
            }
            else
            {
                _17806 = exp((-fast::max((0.5 * (_8524 + _8528)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3723 = mix(_3710.xyz, _335._m6.xyz, float3(_8493 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3617 * mix(_17806, 1.0, _335._m36))));
            out.m_3541.x = _3723.x;
            out.m_3541.y = _3723.y;
            out.m_3541.z = _3723.z;
            float _17811;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _17811 = 0.0;
                    break;
                }
                float _17807;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _17807 = 0.0;
                        break;
                    }
                    _17807 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8568, _3607._m0));
                    break;
                } while(false);
                float _17810;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _17810 = 0.0;
                        break;
                    }
                    float _17809;
                    _17809 = 0.0;
                    for (int _17808 = 0; _17808 < 16; )
                    {
                        float2 _8735 = mix(_8568.xy, _3607._m0.xy, float2((float(_17808) + 0.5) * 0.0625));
                        float2 _8746 = fast::min(_8735 - _335._m8.xy, _335._m8.zw - _8735);
                        _17809 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8746.x, _8746.y)));
                        _17808++;
                        continue;
                    }
                    _17810 = 1.0 - exp(-(((_17809 * 0.375) * distance(_8568.xy, _3607._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _17811 = _335._m6.w * fast::max(_17807, _17810);
                break;
            } while(false);
            if (_17811 > 0.0)
            {
                float4 _3739 = out.m_3541;
                float3 _8786 = fast::normalize(_3607._m0 + _8567);
                float4 _8820 = _907.sample(_907Smplr, float3(-_8786.x, _8786.yz));
                float _8843 = fast::max(dot(_8786, _335._m31.xyz), 0.0);
                float _8847 = 1.0 - abs(_8786.z);
                float _17813;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _17813 = 0.0;
                        break;
                    }
                    float3 _8902 = fast::normalize(_8786);
                    float _8904 = _8902.z;
                    float _17812;
                    if (_8904 > 0.0)
                    {
                        _17812 = fast::clamp((fast::max(_335._m35 - _8520, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8520, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8904 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17812 = 1.0;
                    }
                    _17813 = (_8493 * (1.0 - smoothstep(0.0, _335._m7.z, _8904))) * mix(_17812, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3747 = mix(_3739.xyz, mix((_8820.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8843 * _8843) * _8843) * _8843) * _8847) * _8847) + (0.5 * powr(_8843, 64.0)))), _335._m6.xyz, float3(fast::max(_17813, _335._m6.w * _335._m30.w))), float3(_17811));
                out.m_3541.x = _3747.x;
                out.m_3541.y = _3747.y;
                out.m_3541.z = _3747.z;
            }
        }
        else
        {
            bool _3760 = (_1007._m14 & 6291456) != 0;
            bool _3766;
            if (_3760)
            {
                _3766 = _2943._m2 >= 0;
            }
            else
            {
                _3766 = _3760;
            }
            bool _3774;
            if (_3766)
            {
                _3774 = _2943._m3 != 0;
            }
            else
            {
                _3774 = _3766;
            }
            float2 _16572;
            if (_3766)
            {
                _16572 = gl_FragCoord.xy / float2(_335._m0.zw);
            }
            else
            {
                _16572 = _16569;
            }
            float2 _16579;
            if (_3774)
            {
                float2 _16189 = _16572;
                _16189.x = 1.0 - _16572.x;
                _16579 = _16189;
            }
            else
            {
                _16579 = _16572;
            }
            bool _3806;
            if (_3766)
            {
                _3806 = (_1007._m14 & 16384) == 16384;
            }
            else
            {
                _3806 = _3766;
            }
            float2 _16580;
            if (_3806)
            {
                float3 _3812 = fast::normalize(_3607._m3);
                float3 _8989 = float3(_16569, 1.0);
                float4 _8990 = _984.sample(_984Smplr, _8989.xy, uint(rint(_8989.z)));
                float2 _3844 = (fast::normalize(float3x3(_3607._m4, _3607._m5, _3812) * (((_8990.xyz * 2.0) - float3(1.0)) * float3(_1007._m9, _1007._m9, 1.0))) - _3812).xy * _1007._m23;
                float _3847 = -_3844.y;
                float2 _16192 = _3844;
                _16192.y = _3847;
                float2 _16576;
                if (_3774)
                {
                    _16576 = float2(-_3844.x, _3847);
                }
                else
                {
                    _16576 = _16192;
                }
                _16580 = _16579 + _16576;
            }
            else
            {
                _16580 = _16579;
            }
            float2 _16585;
            if ((_1007._m14 & 32768) == 32768)
            {
                float4 _3890 = _3877.sample(_3877Smplr, (select(_16580, _3607._m6, bool2(_3766)) + float2((float(_335._m11) * _1007._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _3896 = (_3890.xy - float2(0.5)) * _1007._m6.y;
                float2 _16586;
                if (_3766)
                {
                    float2 _3903 = dfdx(_3607._m6);
                    float2 _3907 = dfdy(_3607._m6);
                    float _3910 = _3903.x;
                    float _3912 = _3907.y;
                    float _3915 = _3907.x;
                    float _3917 = _3903.y;
                    float _3919 = (_3910 * _3912) - (_3915 * _3917);
                    float2 _16587;
                    if (abs(_3919) > 9.9999999600419720025001879548654e-13)
                    {
                        float _3930 = _3896.x;
                        float _3935 = _3896.y;
                        float2 _3952 = float2((_3912 * _3930) - (_3915 * _3935), (_3910 * _3935) - (_3917 * _3930)) / float2(_3919);
                        float2 _16583;
                        if (_3774)
                        {
                            float2 _16210 = _3952;
                            _16210.x = -_3952.x;
                            _16583 = _16210;
                        }
                        else
                        {
                            _16583 = _3952;
                        }
                        _16587 = _16580 + (_16583 / float2(_335._m0.zw));
                    }
                    else
                    {
                        _16587 = _16580;
                    }
                    _16586 = _16587;
                }
                else
                {
                    _16586 = _16580 + _3896;
                }
                _16585 = _16586;
            }
            else
            {
                _16585 = _16580;
            }
            float4 _16591;
            if (_3766)
            {
                float3 _3982 = float3(_16585, float(_2943._m2));
                _16591 = float4(_3588.sample(_3588Smplr, _3982.xy, uint(rint(_3982.z))).xyz, 1.0);
            }
            else
            {
                float4 _16592;
                if ((_1007._m14 & 33554432) == 33554432)
                {
                    float3 _9060 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                    float3 _9061 = -_9060;
                    float3 _9016 = fast::normalize(_3607._m0 + _9060);
                    float3 _9021 = faceforward(fast::normalize(_3607._m1), _9016, _3607._m1);
                    float _9026 = fast::clamp(1.0 + dot(_9021, _9016), 0.0, 1.0);
                    float3 _9029 = reflect(_9016, _9021);
                    float4 _9077 = _907.sample(_907Smplr, float3(-_9029.x, _9029.yz));
                    float _9100 = fast::max(dot(_9029, _335._m31.xyz), 0.0);
                    float _9104 = 1.0 - abs(_9029.z);
                    float _16590;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16590 = 0.0;
                            break;
                        }
                        float3 _9159 = fast::normalize(_9029);
                        float _9161 = _9159.z;
                        float _16589;
                        if (_9161 > 0.0)
                        {
                            float _9165 = _9061.z;
                            _16589 = fast::clamp((fast::max(_335._m35 - _9165, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_9165, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_9161 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16589 = 1.0;
                        }
                        _16590 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _9161))) * mix(_16589, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _9088 = mix((_9077.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_9100 * _9100) * _9100) * _9100) * _9104) * _9104) + (0.5 * powr(_9100, 64.0)))), _335._m6.xyz, float3(fast::max(_16590, _335._m6.w * _335._m30.w)));
                    _16592 = float4(_9088, mix(0.07999999821186065673828125, 1.0, (((_9026 * _9026) * _9026) * _9026) * _9026));
                }
                else
                {
                    float4 _16588;
                    do
                    {
                        if ((_1007._m14 & 2048) == 2048)
                        {
                            _16588 = mix(_1140.sample(_1140Smplr, _16585), _1144.sample(_1144Smplr, _16585), float4(_1007._m21));
                            break;
                        }
                        _16588 = _1140.sample(_1140Smplr, _16585);
                        break;
                    } while(false);
                    _16592 = _16588;
                }
                _16591 = _16592;
            }
            float4 _4015 = _16591 * _3607._m8;
            float4 _16595;
            if (_335._m26 == 2)
            {
                float3 _16593;
                do
                {
                    int3 _9323 = clamp(int3(floor(((_3607._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9350 = (((((_9323.z * int(_335._m5._m3.y)) + _9323.y) * int(_335._m5._m3.x)) + _9323.x) * 2) + 1;
                    if (_1335._m0[_9350] < 3)
                    {
                        _16593 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1335._m0[_9350] < 6)
                        {
                            _16593 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1335._m0[_9350] < 9)
                            {
                                _16593 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16593 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9272 = _16593 * (0.5 + dot(_4015.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16222 = _4015;
                _16222.x = _9272.x;
                _16222.y = _9272.y;
                _16222.z = _9272.z;
                _16595 = _16222;
            }
            else
            {
                _16595 = _4015;
            }
            out.m_3541 = _16595;
            if ((_1007._m14 & 65536) == 65536)
            {
                float _9368 = _3617 - _335._m17;
                float _9370 = fast::clamp(_9368 * 0.0078125, 0.0, 1.0);
                bool _9375 = _9370 < 1.0;
                float4 _16908;
                float3 _16909;
                if ((_335._m27 > 0) || _9375)
                {
                    float4 _16902;
                    float3 _16903;
                    if ((_1007._m14 & 131072) == 131072)
                    {
                        _16903 = fast::normalize(_3607._m3);
                        _16902 = float4(_16595.xyz, powr(1.0 + _1007._m11, 4.0));
                    }
                    else
                    {
                        float3 _9507 = float3(_16569, 1.0);
                        float3 _9518 = float3(_1007._m9, _1007._m9, 1.0);
                        float3 _9542 = float3(_16569, 2.0);
                        float4 _9543 = _984.sample(_984Smplr, _9542.xy, uint(rint(_9542.z)));
                        float2 _9575;
                        _9575.x = _984.calculate_clamped_lod(_984Smplr, _16569);
                        _9575.y = _984.calculate_unclamped_lod(_984Smplr, _16569);
                        float _9597 = powr(1.0 + (_1007._m11 * _9543.w), 4.0);
                        _16903 = fast::normalize(float3x3(_3607._m4, _3607._m5, _3607._m3) * (((_984.sample(_984Smplr, _9507.xy, uint(rint(_9507.z))).xyz * 2.0) - float3(1.0)) * _9518));
                        _16902 = float4(_9543.xyz * _1007._m10, _9597 * fast::min(1.0 / (1.0 + (_9597 * ((1.0 / fast::clamp(length(((_984.sample(_984Smplr, _9507.xy, uint(rint(_9507.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9518), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9597 * ((1.0 / fast::clamp(length(((_984.sample(_984Smplr, _9507.xy, uint(rint(_9507.z)), level(fast::max(1.0, _9575.x))).xyz * 2.0) - float3(1.0)) * _9518), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9649 = powr(fast::max(_16902.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _16237 = _16902;
                    _16237.x = _9649.x;
                    _16237.y = _9649.y;
                    _16237.z = _9649.z;
                    _16909 = _16903;
                    _16908 = _16237;
                }
                else
                {
                    _16909 = _16521;
                    _16908 = _16531;
                }
                float3 _16989;
                float3 _16990;
                float3 _16991;
                if (_9375)
                {
                    float _9657 = fract(sin(dot(_3607._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9390 = sin(_9657);
                    float _9392 = cos(_9657);
                    float3 _9772 = fast::normalize(_3607._m1);
                    float _9793 = 0.5 * _9772.z;
                    float4 _9831 = _1424.sample(_1424Smplr, _3607._m7);
                    float4 _9838 = _1424.sample(_1424Smplr, _3607._m7);
                    float _9803 = fast::max(0.25, _9831.y) * (1.0 - (_9838.x * _335._m16));
                    float3 _16920;
                    _16920 = float3(0.0);
                    for (int _16919 = 0; _16919 < _335._m27; )
                    {
                        float3 _9891 = (_335._m29[_16919]._m1.xyz * _335._m29[_16919]._m1.w) * _335._m13;
                        _16920 += (powr(fast::max(mix(float3(dot(_9891, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9891, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16919]._m0.z, 0.0));
                        _16919++;
                        continue;
                    }
                    float3 _9826 = (powr(fast::max((powr(float3(2.0) + _907.sample(_907Smplr, _9772, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9803, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9793)) + (((_16920 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9803), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9793));
                    float3 _16932;
                    float3 _16935;
                    if (_335._m23 == 0)
                    {
                        int3 _9932 = clamp(int3(floor(((_3607._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9953 = ((((_9932.z * int(_335._m5._m3.y)) + _9932.y) * int(_335._m5._m3.x)) + _9932.x) * 2;
                        int _9959 = _9953 + 1;
                        float3 _16933;
                        float3 _16936;
                        _16936 = float3(0.0);
                        _16933 = float3(0.0);
                        float3 _17611;
                        float3 _17612;
                        for (int _16921 = 0; _16921 < _1335._m0[_9959]; _16936 = _17612, _16933 = _17611, _16921++)
                        {
                            int _9702 = _1335._m0[_9953] + _16921;
                            do
                            {
                                float3 _9999 = _2906._m1[_1352._m0[_9702]]._m0.xyz - _3607._m0;
                                float _10008 = fast::clamp(1.0 - (length(_9999) / _2906._m1[_1352._m0[_9702]]._m0.w), 0.0, 1.0);
                                if (_10008 <= 0.0)
                                {
                                    _17612 = _16936;
                                    _17611 = _16933;
                                    break;
                                }
                                float3 _10022 = fast::normalize(_335._m2 * float4(_9999, 0.0)).xyz;
                                bool _10033 = _1007._m14 != 0;
                                float _10037 = dot(_10022, _16909);
                                float _17427;
                                if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _10033)
                                {
                                    _17427 = abs(_10037);
                                }
                                else
                                {
                                    _17427 = fast::max(0.0, _10037);
                                }
                                if ((_10008 * _17427) <= 0.0)
                                {
                                    _17612 = _16936;
                                    _17611 = _16933;
                                    break;
                                }
                                float3 _10129 = (_2906._m1[_1352._m0[_9702]]._m1.xyz * _2906._m1[_1352._m0[_9702]]._m1.w) * _335._m13;
                                float3 _10142 = powr(fast::max(mix(float3(dot(_10129, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10129, float3(_335._m14)) * _10008, float3(0.0)), float3(2.2000000476837158203125));
                                float _17485;
                                do
                                {
                                    if (_2906._m1[_1352._m0[_9702]]._m2.x < 0.0)
                                    {
                                        _17485 = 1.0;
                                        break;
                                    }
                                    float2 _10205 = float2(int2(_2084.get_width(), _2084.get_height()));
                                    float2 _10212 = _2906._m1[_1352._m0[_9702]]._m2 / _10205;
                                    float3 _10222 = _3607._m0 - _2906._m1[_1352._m0[_9702]]._m0.xyz;
                                    float _10234 = ((_2906._m1[_1352._m0[_9702]]._m0.w * 3.0) * (length(_10222) / _2906._m1[_1352._m0[_9702]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10256 = (_3607._m0 + ((_3607._m1 * _10234) * (1.0 - fast::max(dot(_3607._m1, fast::normalize(-_10222)), 0.0)))) - _2906._m1[_1352._m0[_9702]]._m0.xyz;
                                    float _10262 = length(_10256) / _2906._m1[_1352._m0[_9702]]._m0.w;
                                    float3 _10393 = abs(_10256);
                                    float _10395 = _10393.x;
                                    float _10397 = _10393.y;
                                    bool _10398 = _10395 >= _10397;
                                    bool _10406;
                                    if (_10398)
                                    {
                                        _10406 = _10395 >= _10393.z;
                                    }
                                    else
                                    {
                                        _10406 = _10398;
                                    }
                                    int _17430;
                                    if (_10406)
                                    {
                                        _17430 = (_10256.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10432 = _10397 >= _10395;
                                        bool _10440;
                                        if (_10432)
                                        {
                                            _10440 = _10397 >= _10393.z;
                                        }
                                        else
                                        {
                                            _10440 = _10432;
                                        }
                                        int _17432;
                                        if (_10440)
                                        {
                                            _17432 = (_10256.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17432 = (_10256.z > 0.0) ? 4 : 5;
                                        }
                                        _17430 = _17432;
                                    }
                                    float3 _17435;
                                    float3 _17440;
                                    if (_17430 == 0)
                                    {
                                        _17440 = float3(0.0, -1.0, 0.0);
                                        _17435 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17436;
                                        float3 _17441;
                                        if (_17430 == 1)
                                        {
                                            _17441 = float3(0.0, -1.0, 0.0);
                                            _17436 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17437;
                                            float3 _17442;
                                            if (_17430 == 2)
                                            {
                                                _17442 = float3(0.0, 0.0, 1.0);
                                                _17437 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10504 = _17430 == 3;
                                                float3 _17438;
                                                if (_10504)
                                                {
                                                    _17438 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17438 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17430 == 4));
                                                }
                                                _17442 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10504));
                                                _17437 = _17438;
                                            }
                                            _17441 = _17442;
                                            _17436 = _17437;
                                        }
                                        _17440 = _17441;
                                        _17435 = _17436;
                                    }
                                    float2 _10274 = float2(0.5) / _10205;
                                    float2 _10277 = _10212 + _10274;
                                    float2 _10283 = (_10212 + float2(0.03125)) - _10274;
                                    float _10290 = _10008 * fast::clamp(1.0 - (_3617 * 0.00048828125), 0.0, 1.0);
                                    int _17445;
                                    if (_10290 > 0.300000011920928955078125)
                                    {
                                        _17445 = 1;
                                    }
                                    else
                                    {
                                        _17445 = (_10290 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10303 = max(1, (_335._m18 / _17445));
                                    float _17447;
                                    _17447 = 0.0;
                                    float _10377;
                                    for (int _17446 = 0; _17446 < _10303; _17447 = _10377, _17446++)
                                    {
                                        float3 _10349 = _10256 + (((_17435 * ((_9392 * _2351[_17446].x) - (_9390 * _2351[_17446].y))) - (_17440 * ((_9390 * _2351[_17446].x) + (_9392 * _2351[_17446].y)))) * _10234);
                                        float3 _10521 = abs(_10349);
                                        float _10523 = _10521.x;
                                        float _10525 = _10521.y;
                                        bool _10526 = _10523 >= _10525;
                                        bool _10534;
                                        if (_10526)
                                        {
                                            _10534 = _10523 >= _10521.z;
                                        }
                                        else
                                        {
                                            _10534 = _10526;
                                        }
                                        float _17448;
                                        float _17453;
                                        float _17458;
                                        int _17463;
                                        if (_10534)
                                        {
                                            bool _10540 = _10349.x > 0.0;
                                            float _17449;
                                            if (_10540)
                                            {
                                                _17449 = -_10349.z;
                                            }
                                            else
                                            {
                                                _17449 = _10349.z;
                                            }
                                            _17463 = _10540 ? 0 : 1;
                                            _17458 = _10523;
                                            _17453 = -_10349.y;
                                            _17448 = _17449;
                                        }
                                        else
                                        {
                                            bool _10560 = _10525 >= _10523;
                                            bool _10568;
                                            if (_10560)
                                            {
                                                _10568 = _10525 >= _10521.z;
                                            }
                                            else
                                            {
                                                _10568 = _10560;
                                            }
                                            float _17450;
                                            float _17455;
                                            float _17460;
                                            int _17465;
                                            if (_10568)
                                            {
                                                bool _10574 = _10349.y > 0.0;
                                                float _17456;
                                                if (_10574)
                                                {
                                                    _17456 = _10349.z;
                                                }
                                                else
                                                {
                                                    _17456 = -_10349.z;
                                                }
                                                _17465 = _10574 ? 2 : 3;
                                                _17460 = _10525;
                                                _17455 = _17456;
                                                _17450 = _10349.x;
                                            }
                                            else
                                            {
                                                bool _10592 = _10349.z > 0.0;
                                                float _17452;
                                                if (_10592)
                                                {
                                                    _17452 = _10349.x;
                                                }
                                                else
                                                {
                                                    _17452 = -_10349.x;
                                                }
                                                _17465 = _10592 ? 4 : 5;
                                                _17460 = _10521.z;
                                                _17455 = -_10349.y;
                                                _17450 = _17452;
                                            }
                                            _17463 = _17465;
                                            _17458 = _17460;
                                            _17453 = _17455;
                                            _17448 = _17450;
                                        }
                                        float2 _10617 = (float2(_17448, _17453) / float2(2.0 * _17458)) + float2(0.5);
                                        _10617.y = 1.0 - _10617.y;
                                        float3 _10373 = float3(fast::clamp(_10212 + (_10617 * float2(0.03125)), _10277, _10283), _10262);
                                        float _17468;
                                        do
                                        {
                                            if (_17463 == 0)
                                            {
                                                _17468 = _2084.sample_compare(_2084Smplr, _10373.xy, _10262);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17463 == 1)
                                                {
                                                    _17468 = _2095.sample_compare(_2095Smplr, _10373.xy, _10262);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17463 == 2)
                                                    {
                                                        _17468 = _2106.sample_compare(_2106Smplr, _10373.xy, _10262);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17463 == 3)
                                                        {
                                                            _17468 = _2117.sample_compare(_2117Smplr, _10373.xy, _10262);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17463 == 4)
                                                            {
                                                                _17468 = _2128.sample_compare(_2128Smplr, _10373.xy, _10262);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17468 = _2135.sample_compare(_2135Smplr, _10373.xy, _10262);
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
                                        _10377 = _17447 + _17468;
                                    }
                                    _17485 = _17447 / float(_10303);
                                    break;
                                } while(false);
                                if (_17485 <= 0.0)
                                {
                                    _17612 = _16936;
                                    _17611 = _16933;
                                    break;
                                }
                                bool _10070 = !_10033;
                                bool _10076;
                                if (_10070)
                                {
                                    _10076 = _335._m19 != 0;
                                }
                                else
                                {
                                    _10076 = _10070;
                                }
                                float _17598;
                                if (_10076)
                                {
                                    float _17565;
                                    do
                                    {
                                        float3 _10711 = fast::normalize(float3(dot(_10022, _3607._m4), dot(_10022, _3607._m5), dot(_10022, _3607._m3)));
                                        float2 _10724 = ((_10711.xy / float2(fast::max(_10711.z, 0.100000001490116119384765625))) * _4243) * _4243;
                                        float _10730 = length(_10724) / exp2(_3624.y);
                                        float _10832 = fast::clamp((_10730 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_10832 <= 0.0)
                                        {
                                            _17565 = 1.0;
                                            break;
                                        }
                                        float3 _10839 = float3(_16569, 1.0);
                                        float4 _10841 = _984.sample(_984Smplr, _10839.xy, uint(rint(_10839.z)), level(_3624.y));
                                        float _10842 = _10841.w;
                                        float _10743 = 1.0 - _10842;
                                        float _10746 = _10832 * _10743;
                                        float _10763 = fast::clamp(ceil(((_10730 * _10746) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                        float3 _10780 = float3((_10724 * _10746) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _10743) / float3(_10763);
                                        float _17560;
                                        float3 _17563;
                                        _17563 = float3(_16569, _10842);
                                        _17560 = 0.0;
                                        int _17559 = 0;
                                        for (;;)
                                        {
                                            bool _10792 = _17559 < int(_10763);
                                            bool _10798;
                                            if (_10792)
                                            {
                                                _10798 = (_17560 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _10798 = _10792;
                                            }
                                            if (_10798)
                                            {
                                                float3 _10802 = _17563 + _10780;
                                                float3 _10849 = float3(_10802.xy, 1.0);
                                                _17563 = _10802;
                                                _17560 = fast::max(_17560, _984.sample(_984Smplr, _10849.xy, uint(rint(_10849.z)), level(_3624.y)).w - _10802.z);
                                                _17559++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _17565 = fast::clamp(1.0 - (_17560 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10083 = _17485 * _17565;
                                    if (_10083 <= 0.0)
                                    {
                                        _17612 = _16936;
                                        _17611 = _16933;
                                        break;
                                    }
                                    _17598 = _10083;
                                }
                                else
                                {
                                    _17598 = _17485;
                                }
                                _17612 = _16936 + ((_10142 * _17427) * _17598);
                                _17611 = _16933 + (((_10142 * _17598) * _16908.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10022 + _3612), _16909)), _16908.w));
                                break;
                            } while(false);
                        }
                        _16935 = _16936;
                        _16932 = _16933;
                    }
                    else
                    {
                        _16935 = float3(0.0);
                        _16932 = float3(0.0);
                    }
                    float3 _16931;
                    float3 _16934;
                    _16934 = _16935;
                    _16931 = _16932;
                    spvUnsafeArray<uint4, 4> _9670;
                    float3 _18417;
                    float3 _18418;
                    for (int _16922 = 0; _16922 < _2936._m0; _16934 = _18418, _16931 = _18417, _16922++)
                    {
                        _9670[0] = _2943._m1[0u];
                        _9670[1] = _2943._m1[1u];
                        _9670[2] = _2943._m1[2u];
                        _9670[3] = _2943._m1[3u];
                        if ((_9670[_16922 >> 7][(_16922 >> 5) & 3] & (1u << uint(_16922 & 31))) != 0u)
                        {
                            float3 _17394;
                            float3 _17395;
                            do
                            {
                                float3 _10925 = _2936._m1[_16922]._m0.xyz - _3607._m0;
                                float _10934 = fast::clamp(1.0 - (length(_10925) / _2936._m1[_16922]._m0.w), 0.0, 1.0);
                                if (_10934 <= 0.0)
                                {
                                    _17395 = _16934;
                                    _17394 = _16931;
                                    break;
                                }
                                float3 _10948 = fast::normalize(_335._m2 * float4(_10925, 0.0)).xyz;
                                bool _10959 = _1007._m14 != 0;
                                float _10963 = dot(_10948, _16909);
                                float _17210;
                                if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _10959)
                                {
                                    _17210 = abs(_10963);
                                }
                                else
                                {
                                    _17210 = fast::max(0.0, _10963);
                                }
                                if ((_10934 * _17210) <= 0.0)
                                {
                                    _17395 = _16934;
                                    _17394 = _16931;
                                    break;
                                }
                                float3 _11055 = (_2936._m1[_16922]._m1.xyz * _2936._m1[_16922]._m1.w) * _335._m13;
                                float3 _11068 = powr(fast::max(mix(float3(dot(_11055, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11055, float3(_335._m14)) * _10934, float3(0.0)), float3(2.2000000476837158203125));
                                float _17268;
                                do
                                {
                                    if (_2936._m1[_16922]._m2.x < 0.0)
                                    {
                                        _17268 = 1.0;
                                        break;
                                    }
                                    float2 _11131 = float2(int2(_2084.get_width(), _2084.get_height()));
                                    float2 _11138 = _2936._m1[_16922]._m2 / _11131;
                                    float3 _11148 = _3607._m0 - _2936._m1[_16922]._m0.xyz;
                                    float _11160 = ((_2936._m1[_16922]._m0.w * 3.0) * (length(_11148) / _2936._m1[_16922]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11182 = (_3607._m0 + ((_3607._m1 * _11160) * (1.0 - fast::max(dot(_3607._m1, fast::normalize(-_11148)), 0.0)))) - _2936._m1[_16922]._m0.xyz;
                                    float _11188 = length(_11182) / _2936._m1[_16922]._m0.w;
                                    float3 _11319 = abs(_11182);
                                    float _11321 = _11319.x;
                                    float _11323 = _11319.y;
                                    bool _11324 = _11321 >= _11323;
                                    bool _11332;
                                    if (_11324)
                                    {
                                        _11332 = _11321 >= _11319.z;
                                    }
                                    else
                                    {
                                        _11332 = _11324;
                                    }
                                    int _17213;
                                    if (_11332)
                                    {
                                        _17213 = (_11182.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11358 = _11323 >= _11321;
                                        bool _11366;
                                        if (_11358)
                                        {
                                            _11366 = _11323 >= _11319.z;
                                        }
                                        else
                                        {
                                            _11366 = _11358;
                                        }
                                        int _17215;
                                        if (_11366)
                                        {
                                            _17215 = (_11182.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17215 = (_11182.z > 0.0) ? 4 : 5;
                                        }
                                        _17213 = _17215;
                                    }
                                    float3 _17218;
                                    float3 _17223;
                                    if (_17213 == 0)
                                    {
                                        _17223 = float3(0.0, -1.0, 0.0);
                                        _17218 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17219;
                                        float3 _17224;
                                        if (_17213 == 1)
                                        {
                                            _17224 = float3(0.0, -1.0, 0.0);
                                            _17219 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17220;
                                            float3 _17225;
                                            if (_17213 == 2)
                                            {
                                                _17225 = float3(0.0, 0.0, 1.0);
                                                _17220 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11430 = _17213 == 3;
                                                float3 _17221;
                                                if (_11430)
                                                {
                                                    _17221 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17221 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17213 == 4));
                                                }
                                                _17225 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11430));
                                                _17220 = _17221;
                                            }
                                            _17224 = _17225;
                                            _17219 = _17220;
                                        }
                                        _17223 = _17224;
                                        _17218 = _17219;
                                    }
                                    float2 _11200 = float2(0.5) / _11131;
                                    float2 _11203 = _11138 + _11200;
                                    float2 _11209 = (_11138 + float2(0.03125)) - _11200;
                                    float _11216 = _10934 * fast::clamp(1.0 - (_3617 * 0.00048828125), 0.0, 1.0);
                                    int _17228;
                                    if (_11216 > 0.300000011920928955078125)
                                    {
                                        _17228 = 1;
                                    }
                                    else
                                    {
                                        _17228 = (_11216 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11229 = max(1, (_335._m18 / _17228));
                                    float _17230;
                                    _17230 = 0.0;
                                    float _11303;
                                    for (int _17229 = 0; _17229 < _11229; _17230 = _11303, _17229++)
                                    {
                                        float3 _11275 = _11182 + (((_17218 * ((_9392 * _2351[_17229].x) - (_9390 * _2351[_17229].y))) - (_17223 * ((_9390 * _2351[_17229].x) + (_9392 * _2351[_17229].y)))) * _11160);
                                        float3 _11447 = abs(_11275);
                                        float _11449 = _11447.x;
                                        float _11451 = _11447.y;
                                        bool _11452 = _11449 >= _11451;
                                        bool _11460;
                                        if (_11452)
                                        {
                                            _11460 = _11449 >= _11447.z;
                                        }
                                        else
                                        {
                                            _11460 = _11452;
                                        }
                                        float _17231;
                                        float _17236;
                                        float _17241;
                                        int _17246;
                                        if (_11460)
                                        {
                                            bool _11466 = _11275.x > 0.0;
                                            float _17232;
                                            if (_11466)
                                            {
                                                _17232 = -_11275.z;
                                            }
                                            else
                                            {
                                                _17232 = _11275.z;
                                            }
                                            _17246 = _11466 ? 0 : 1;
                                            _17241 = _11449;
                                            _17236 = -_11275.y;
                                            _17231 = _17232;
                                        }
                                        else
                                        {
                                            bool _11486 = _11451 >= _11449;
                                            bool _11494;
                                            if (_11486)
                                            {
                                                _11494 = _11451 >= _11447.z;
                                            }
                                            else
                                            {
                                                _11494 = _11486;
                                            }
                                            float _17233;
                                            float _17238;
                                            float _17243;
                                            int _17248;
                                            if (_11494)
                                            {
                                                bool _11500 = _11275.y > 0.0;
                                                float _17239;
                                                if (_11500)
                                                {
                                                    _17239 = _11275.z;
                                                }
                                                else
                                                {
                                                    _17239 = -_11275.z;
                                                }
                                                _17248 = _11500 ? 2 : 3;
                                                _17243 = _11451;
                                                _17238 = _17239;
                                                _17233 = _11275.x;
                                            }
                                            else
                                            {
                                                bool _11518 = _11275.z > 0.0;
                                                float _17235;
                                                if (_11518)
                                                {
                                                    _17235 = _11275.x;
                                                }
                                                else
                                                {
                                                    _17235 = -_11275.x;
                                                }
                                                _17248 = _11518 ? 4 : 5;
                                                _17243 = _11447.z;
                                                _17238 = -_11275.y;
                                                _17233 = _17235;
                                            }
                                            _17246 = _17248;
                                            _17241 = _17243;
                                            _17236 = _17238;
                                            _17231 = _17233;
                                        }
                                        float2 _11543 = (float2(_17231, _17236) / float2(2.0 * _17241)) + float2(0.5);
                                        _11543.y = 1.0 - _11543.y;
                                        float3 _11299 = float3(fast::clamp(_11138 + (_11543 * float2(0.03125)), _11203, _11209), _11188);
                                        float _17251;
                                        do
                                        {
                                            if (_17246 == 0)
                                            {
                                                _17251 = _2084.sample_compare(_2084Smplr, _11299.xy, _11188);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17246 == 1)
                                                {
                                                    _17251 = _2095.sample_compare(_2095Smplr, _11299.xy, _11188);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17246 == 2)
                                                    {
                                                        _17251 = _2106.sample_compare(_2106Smplr, _11299.xy, _11188);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17246 == 3)
                                                        {
                                                            _17251 = _2117.sample_compare(_2117Smplr, _11299.xy, _11188);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17246 == 4)
                                                            {
                                                                _17251 = _2128.sample_compare(_2128Smplr, _11299.xy, _11188);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17251 = _2135.sample_compare(_2135Smplr, _11299.xy, _11188);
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
                                        _11303 = _17230 + _17251;
                                    }
                                    _17268 = _17230 / float(_11229);
                                    break;
                                } while(false);
                                if (_17268 <= 0.0)
                                {
                                    _17395 = _16934;
                                    _17394 = _16931;
                                    break;
                                }
                                bool _10996 = !_10959;
                                bool _11002;
                                if (_10996)
                                {
                                    _11002 = _335._m19 != 0;
                                }
                                else
                                {
                                    _11002 = _10996;
                                }
                                float _17381;
                                if (_11002)
                                {
                                    float _17348;
                                    do
                                    {
                                        float3 _11637 = fast::normalize(float3(dot(_10948, _3607._m4), dot(_10948, _3607._m5), dot(_10948, _3607._m3)));
                                        float2 _11650 = ((_11637.xy / float2(fast::max(_11637.z, 0.100000001490116119384765625))) * _4243) * _4243;
                                        float _11656 = length(_11650) / exp2(_3624.y);
                                        float _11758 = fast::clamp((_11656 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11758 <= 0.0)
                                        {
                                            _17348 = 1.0;
                                            break;
                                        }
                                        float3 _11765 = float3(_16569, 1.0);
                                        float4 _11767 = _984.sample(_984Smplr, _11765.xy, uint(rint(_11765.z)), level(_3624.y));
                                        float _11768 = _11767.w;
                                        float _11669 = 1.0 - _11768;
                                        float _11672 = _11758 * _11669;
                                        float _11689 = fast::clamp(ceil(((_11656 * _11672) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                        float3 _11706 = float3((_11650 * _11672) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _11669) / float3(_11689);
                                        float _17343;
                                        float3 _17346;
                                        _17346 = float3(_16569, _11768);
                                        _17343 = 0.0;
                                        int _17342 = 0;
                                        for (;;)
                                        {
                                            bool _11718 = _17342 < int(_11689);
                                            bool _11724;
                                            if (_11718)
                                            {
                                                _11724 = (_17343 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11724 = _11718;
                                            }
                                            if (_11724)
                                            {
                                                float3 _11728 = _17346 + _11706;
                                                float3 _11775 = float3(_11728.xy, 1.0);
                                                _17346 = _11728;
                                                _17343 = fast::max(_17343, _984.sample(_984Smplr, _11775.xy, uint(rint(_11775.z)), level(_3624.y)).w - _11728.z);
                                                _17342++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _17348 = fast::clamp(1.0 - (_17343 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11009 = _17268 * _17348;
                                    if (_11009 <= 0.0)
                                    {
                                        _17395 = _16934;
                                        _17394 = _16931;
                                        break;
                                    }
                                    _17381 = _11009;
                                }
                                else
                                {
                                    _17381 = _17268;
                                }
                                _17395 = _16934 + ((_11068 * _17210) * _17381);
                                _17394 = _16931 + (((_11068 * _17381) * _16908.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10948 + _3612), _16909)), _16908.w));
                                break;
                            } while(false);
                            _18418 = _17395;
                            _18417 = _17394;
                        }
                        else
                        {
                            _18418 = _16934;
                            _18417 = _16931;
                        }
                    }
                    float3 _16985;
                    do
                    {
                        float4 _11898 = _1409.sample(_1409Smplr, _3607._m7);
                        float3 _11906 = ((_11898.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11824 = length(_11906);
                        if (_11824 == 0.0)
                        {
                            _16985 = _16934;
                            break;
                        }
                        float _11850 = _11824 * ((dot(_3607._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11906)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11850 == 0.0)
                        {
                            _16985 = _16934;
                            break;
                        }
                        float3 _11866 = (_3607._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11921 = floor(_11866);
                        float3 _11924 = _11866 - _11921;
                        float3 _11932 = (_11924 * _11924) * (float3(3.0) - (_11924 * 2.0));
                        float3 _12006 = fract(_11921 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12015 = _12006 + float3(dot(_12006, _12006.yxz + float3(19.1900005340576171875)));
                        float _12017 = _12015.x;
                        float _12019 = _12015.y;
                        float _12022 = _12015.z;
                        float3 _12049 = fract((_11921 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12058 = _12049 + float3(dot(_12049, _12049.yxz + float3(19.1900005340576171875)));
                        float _12060 = _12058.x;
                        float _12062 = _12058.y;
                        float _12065 = _12058.z;
                        float _11946 = _11932.x;
                        float3 _12092 = fract((_11921 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12101 = _12092 + float3(dot(_12092, _12092.yxz + float3(19.1900005340576171875)));
                        float _12103 = _12101.x;
                        float _12105 = _12101.y;
                        float _12108 = _12101.z;
                        float3 _12135 = fract((_11921 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12144 = _12135 + float3(dot(_12135, _12135.yxz + float3(19.1900005340576171875)));
                        float _12146 = _12144.x;
                        float _12148 = _12144.y;
                        float _12151 = _12144.z;
                        float _11964 = _11932.z;
                        float3 _12178 = fract((_11921 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12187 = _12178 + float3(dot(_12178, _12178.yxz + float3(19.1900005340576171875)));
                        float _12189 = _12187.x;
                        float _12191 = _12187.y;
                        float _12194 = _12187.z;
                        float3 _12221 = fract((_11921 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12230 = _12221 + float3(dot(_12221, _12221.yxz + float3(19.1900005340576171875)));
                        float _12232 = _12230.x;
                        float _12234 = _12230.y;
                        float _12237 = _12230.z;
                        float3 _12264 = fract((_11921 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12273 = _12264 + float3(dot(_12264, _12264.yxz + float3(19.1900005340576171875)));
                        float _12275 = _12273.x;
                        float _12277 = _12273.y;
                        float _12280 = _12273.z;
                        float3 _12307 = fract((_11921 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12316 = _12307 + float3(dot(_12307, _12307.yxz + float3(19.1900005340576171875)));
                        float _12318 = _12316.x;
                        float _12320 = _12316.y;
                        float _12323 = _12316.z;
                        float _12001 = mix(mix(mix(dot(_11924, float3(-1.0) + (fract(float3((_12017 + _12019) * _12022, (_12017 + _12022) * _12019, (_12019 + _12022) * _12017)) * 2.0)), dot(_11924 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12060 + _12062) * _12065, (_12060 + _12065) * _12062, (_12062 + _12065) * _12060)) * 2.0)), _11946), mix(dot(_11924 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12103 + _12105) * _12108, (_12103 + _12108) * _12105, (_12105 + _12108) * _12103)) * 2.0)), dot(_11924 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12146 + _12148) * _12151, (_12146 + _12151) * _12148, (_12148 + _12151) * _12146)) * 2.0)), _11946), _11964), mix(mix(dot(_11924 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12189 + _12191) * _12194, (_12189 + _12194) * _12191, (_12191 + _12194) * _12189)) * 2.0)), dot(_11924 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12232 + _12234) * _12237, (_12232 + _12237) * _12234, (_12234 + _12237) * _12232)) * 2.0)), _11946), mix(dot(_11924 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12275 + _12277) * _12280, (_12275 + _12280) * _12277, (_12277 + _12280) * _12275)) * 2.0)), dot(_11924 - float3(1.0), float3(-1.0) + (fract(float3((_12318 + _12320) * _12323, (_12318 + _12323) * _12320, (_12320 + _12323) * _12318)) * 2.0)), _11946), _11964), _11932.y);
                        _16985 = _16934 + fast::max(float3(0.0), ((_9826 + _16934) * _11850) * fast::clamp(powr(1.019999980926513671875 - abs(_12001), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _9404 = float3(_9370);
                    _16991 = mix(_9826, _3607._m9, _9404);
                    _16990 = mix(_16985, _3607._m10, _9404);
                    _16989 = _16931 * (1.0 - _9370);
                }
                else
                {
                    _16991 = _3607._m9;
                    _16990 = _3607._m10;
                    _16989 = float3(0.0);
                }
                bool _12373 = (_1007._m7 & 112) != int(0u);
                bool _12377 = (_1007._m7 & 8) != int(0u);
                bool _12380 = _1007._m14 != 0;
                float _12518 = 1.0 - fast::clamp(_9368 * 0.001953125, 0.0, 1.0);
                float3 _17004;
                float3 _17005;
                _17005 = _16990;
                _17004 = _16989;
                float3 _18431;
                float3 _18432;
                float _18496;
                float _17066;
                for (int _17003 = 0; _17003 < _335._m27; _17066 = _18496, _17005 = _18432, _17004 = _18431, _17003++)
                {
                    float3 _12402 = fast::normalize(_335._m2 * float4(_335._m29[_17003]._m0.xyz, 0.0)).xyz;
                    float _12406 = dot(_12402, _16909);
                    float _17034;
                    if ((_12373 || _12377) || _12380)
                    {
                        _17034 = abs(_12406);
                    }
                    else
                    {
                        _17034 = fast::max(0.0, _12406);
                    }
                    if (_17034 <= 0.0)
                    {
                        _18496 = _17066;
                        _18432 = _17005;
                        _18431 = _17004;
                        continue;
                    }
                    float _17102;
                    if (_335._m29[_17003]._m5 > 0.0)
                    {
                        float _12562 = mix(1.0, _1602.sample(_1602Smplr, (((_3607._m0.xy + (_335._m41.xy * (_335._m41.z - _3607._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17003]._m5 * fast::clamp(1.0 - ((_3607._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_12562 <= 0.0)
                        {
                            _18496 = _17066;
                            _18432 = _17005;
                            _18431 = _17004;
                            continue;
                        }
                        _17102 = _12562;
                    }
                    else
                    {
                        _17102 = 1.0;
                    }
                    float3 _12442 = fast::normalize(_3607._m1);
                    float _17061;
                    do
                    {
                        if (_335._m29[_17003]._m3 == 0)
                        {
                            _17061 = 1.0;
                            break;
                        }
                        float2 _12614 = float2(1.0) / float2(int3(_1718.get_width(), _1718.get_height(), _1718.get_array_size()).xy);
                        bool _17053;
                        float _17062;
                        int _17037 = 0;
                        for (;;)
                        {
                            if (_17037 < _335._m29[_17003]._m3)
                            {
                                int _12697 = _17037 / 4;
                                int _12699 = spvSMod(_17037, 4);
                                float4 _12715 = _335._m29[_17003]._m7[_17037] * float4(_3607._m0 + (_12442 * _335._m29[_17003]._m2[_12697][_12699]), 1.0);
                                float _12718 = _12715.x * 0.5;
                                float _12719 = _12718 + 0.5;
                                float _12722 = _12715.y * 0.5;
                                float _12723 = 0.5 - _12722;
                                float _12725 = _12715.z;
                                float3 _12726 = float3(_12719, _12723, _12725);
                                float _12742 = _12614.x * 2.0;
                                float _12743 = fast::min(fast::min(_12719, _12723), fast::min(0.5 - _12718, _12722 + 0.5)) - _12742;
                                if ((isunordered(_12743, 0.0) || _12743 < 0.0))
                                {
                                    _17037++;
                                    continue;
                                }
                                float _12791 = float(_335._m29[_17003]._m4 + _17037);
                                int _17038;
                                float _17039;
                                _17039 = 0.0;
                                _17038 = -1;
                                float _17060;
                                for (; _17038 <= 1; _17039 = _17060, _17038++)
                                {
                                    _17060 = _17039;
                                    for (int _17058 = -1; _17058 <= 1; )
                                    {
                                        float4 _12818 = float4(_12726.xy + (float2(float(_17038), float(_17058)) * _12614), _12791, _12725);
                                        _17060 += _1718.sample_compare(_1718Smplr, _12818.xy, uint(rint(_12818.z)), _12725);
                                        _17058++;
                                        continue;
                                    }
                                }
                                float _12832 = _17039 * 0.111111111938953399658203125;
                                int _12763 = _17037 + 1;
                                bool _12769 = _335._m29[_17003]._m6 > 0.0;
                                float _17040;
                                if ((_12763 == _335._m29[_17003]._m3) && _12769)
                                {
                                    _17040 = mix(1.0, _12832, fast::clamp(_12743 / _335._m29[_17003]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17040 = _12832;
                                }
                                float _12639 = _12743 * 10.0;
                                bool _12641 = _12639 < 1.0;
                                bool _12648;
                                if (_12641)
                                {
                                    _12648 = _12763 < _335._m29[_17003]._m3;
                                }
                                else
                                {
                                    _12648 = _12641;
                                }
                                float _17050;
                                if (_12648)
                                {
                                    float4 _12857 = _335._m29[_17003]._m7[_12763] * float4(_3607._m0 + (_12442 * _335._m29[_17003]._m2[_12763 / 4][spvSMod(_12763, 4)]), 1.0);
                                    float _12860 = _12857.x * 0.5;
                                    float _12861 = _12860 + 0.5;
                                    float _12864 = _12857.y * 0.5;
                                    float _12865 = 0.5 - _12864;
                                    float _12867 = _12857.z;
                                    float3 _12868 = float3(_12861, _12865, _12867);
                                    float _12885 = fast::min(fast::min(_12861, _12865), fast::min(0.5 - _12860, _12864 + 0.5)) - _12742;
                                    float _17051;
                                    if (_12885 >= 0.0)
                                    {
                                        float _12933 = float(_335._m29[_17003]._m4 + _12763);
                                        int _17045;
                                        float _17046;
                                        _17046 = 0.0;
                                        _17045 = -1;
                                        float _17057;
                                        for (; _17045 <= 1; _17046 = _17057, _17045++)
                                        {
                                            _17057 = _17046;
                                            for (int _17055 = -1; _17055 <= 1; )
                                            {
                                                float4 _12960 = float4(_12868.xy + (float2(float(_17045), float(_17055)) * _12614), _12933, _12867);
                                                _17057 += _1718.sample_compare(_1718Smplr, _12960.xy, uint(rint(_12960.z)), _12867);
                                                _17055++;
                                                continue;
                                            }
                                        }
                                        float _12974 = _17046 * 0.111111111938953399658203125;
                                        float _17047;
                                        if (((_17037 + 2) == _335._m29[_17003]._m3) && _12769)
                                        {
                                            _17047 = mix(1.0, _12974, fast::clamp(_12885 / _335._m29[_17003]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17047 = _12974;
                                        }
                                        _17051 = mix(_17047, _17040, _12639);
                                    }
                                    else
                                    {
                                        float _17052;
                                        if (_12769)
                                        {
                                            _17052 = mix(1.0, _17040, _12639);
                                        }
                                        else
                                        {
                                            _17052 = _17040;
                                        }
                                        _17051 = _17052;
                                    }
                                    _17050 = _17051;
                                }
                                else
                                {
                                    _17050 = _17040;
                                }
                                _17062 = _17050;
                                _17053 = true;
                                break;
                            }
                            else
                            {
                                _17062 = _17066;
                                _17053 = false;
                                break;
                            }
                        }
                        if (_17053)
                        {
                            _17061 = _17062;
                            break;
                        }
                        _17061 = 1.0;
                        break;
                    } while(false);
                    float _12448 = _17102 * _17061;
                    if (_12448 <= 0.0)
                    {
                        _18496 = _17061;
                        _18432 = _17005;
                        _18431 = _17004;
                        continue;
                    }
                    bool _12454 = !_12380;
                    bool _12460;
                    if (_12454)
                    {
                        _12460 = _335._m19 != 0;
                    }
                    else
                    {
                        _12460 = _12454;
                    }
                    bool _12466;
                    if (_12460)
                    {
                        _12466 = _4243 != 0.0;
                    }
                    else
                    {
                        _12466 = _12460;
                    }
                    float _17200;
                    if (_12466 && (_12518 > 0.0))
                    {
                        float _17155;
                        do
                        {
                            float3 _13012 = fast::normalize(float3(dot(_12402, _3607._m4), dot(_12402, _3607._m5), dot(_12402, _3607._m3)));
                            float2 _13025 = ((_13012.xy / float2(fast::max(_13012.z, 0.100000001490116119384765625))) * _4243) * _4243;
                            float _13031 = length(_13025) / exp2(_3624.y);
                            float _13133 = fast::clamp((_13031 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_13133 <= 0.0)
                            {
                                _17155 = 1.0;
                                break;
                            }
                            float3 _13140 = float3(_16569, 1.0);
                            float4 _13142 = _984.sample(_984Smplr, _13140.xy, uint(rint(_13140.z)), level(_3624.y));
                            float _13143 = _13142.w;
                            float _13044 = 1.0 - _13143;
                            float _13047 = _13133 * _13044;
                            float _13064 = fast::clamp(ceil(((_13031 * _13047) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                            float3 _13081 = float3((_13025 * _13047) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _13044) / float3(_13064);
                            float _17150;
                            float3 _17153;
                            _17153 = float3(_16569, _13143);
                            _17150 = 0.0;
                            int _17149 = 0;
                            for (;;)
                            {
                                bool _13093 = _17149 < int(_13064);
                                bool _13099;
                                if (_13093)
                                {
                                    _13099 = (_17150 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _13099 = _13093;
                                }
                                if (_13099)
                                {
                                    float3 _13103 = _17153 + _13081;
                                    float3 _13150 = float3(_13103.xy, 1.0);
                                    _17153 = _13103;
                                    _17150 = fast::max(_17150, _984.sample(_984Smplr, _13150.xy, uint(rint(_13150.z)), level(_3624.y)).w - _13103.z);
                                    _17149++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _17155 = fast::clamp(1.0 - (_17150 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _12478 = _12448 * mix(1.0, _17155, _12518);
                        if (_12478 <= 0.0)
                        {
                            _18496 = _17061;
                            _18432 = _17005;
                            _18431 = _17004;
                            continue;
                        }
                        _17200 = _12478;
                    }
                    else
                    {
                        _17200 = _12448;
                    }
                    float3 _13173 = (_335._m29[_17003]._m1.xyz * _335._m29[_17003]._m1.w) * _335._m13;
                    float3 _13186 = powr(fast::max(mix(float3(dot(_13173, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13173, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18496 = _17061;
                    _18432 = _17005 + ((_13186 * _17034) * _17200);
                    _18431 = _17004 + (((_13186 * _17200) * _16908.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12402 + _3612), _16909)), _16908.w));
                }
                float4 _4067 = out.m_3541;
                float3 _13234 = powr(fast::max((powr(fast::max(_4067.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _16991 + _17005, float3(_1007._m19))) + (_17004 * _1007._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3541.x = _13234.x;
                out.m_3541.y = _13234.y;
                out.m_3541.z = _13234.z;
            }
            if ((_1007._m14 & 262144) == 262144)
            {
                float4 _4092 = out.m_3541;
                float3 _4094 = _4092.xyz + (_16595.xyz * _1007._m20);
                out.m_3541.x = _4094.x;
                out.m_3541.y = _4094.y;
                out.m_3541.z = _4094.z;
            }
            float4 _4102 = out.m_3541;
            float4 _17032;
            do
            {
                float _13367 = _335._m6.w * _335._m34;
                float3 _13441 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _13442 = -_13441;
                float _13394 = _13442.z;
                float _13398 = fast::min(_13394, _3607._m0.z);
                float _13402 = fast::max(_13394, _3607._m0.z);
                float _13405 = _13402 - _13398;
                float _17009;
                if (_13405 > 1.0)
                {
                    _17009 = ((fast::min(_13402, _335._m35) - fast::min(_13398, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_13398, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_13402, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _13405;
                }
                else
                {
                    _17009 = exp((-fast::max((0.5 * (_13398 + _13402)) - _335._m35, 0.0)) / _335._m37);
                }
                float _13381 = _13367 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3617 * mix(_17009, 1.0, _335._m36));
                float _17014;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _17014 = 0.0;
                        break;
                    }
                    float _17010;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _17010 = 0.0;
                            break;
                        }
                        _17010 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_13442, _3607._m0));
                        break;
                    } while(false);
                    float _17013;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _17013 = 0.0;
                            break;
                        }
                        float _17012;
                        _17012 = 0.0;
                        for (int _17011 = 0; _17011 < 16; )
                        {
                            float2 _13609 = mix(_13442.xy, _3607._m0.xy, float2((float(_17011) + 0.5) * 0.0625));
                            float2 _13620 = fast::min(_13609 - _335._m8.xy, _335._m8.zw - _13609);
                            _17012 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13620.x, _13620.y)));
                            _17011++;
                            continue;
                        }
                        _17013 = 1.0 - exp(-(((_17012 * 0.375) * distance(_13442.xy, _3607._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _17014 = _335._m6.w * fast::max(_17010, _17013);
                    break;
                } while(false);
                float _17021;
                if ((_1007._m14 & 16777216) == 16777216)
                {
                    _17021 = 1.0 - smoothstep(_1007._m24, _1007._m25, _3617);
                }
                else
                {
                    _17021 = 1.0;
                }
                if ((_1007._m14 & 67108864) == 67108864)
                {
                    float3 _13276 = mix(_4102.xyz, _335._m6.xyz, float3(_13381));
                    float4 _16467;
                    _16467.x = _13276.x;
                    _16467.y = _13276.y;
                    _16467.z = _13276.z;
                    float3 _13660 = fast::normalize(_3607._m0 + _13441);
                    float4 _13694 = _907.sample(_907Smplr, float3(-_13660.x, _13660.yz));
                    float _13717 = fast::max(dot(_13660, _335._m31.xyz), 0.0);
                    float _13721 = 1.0 - abs(_13660.z);
                    float _17027;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _17027 = 0.0;
                            break;
                        }
                        float3 _13776 = fast::normalize(_13660);
                        float _13778 = _13776.z;
                        float _17026;
                        if (_13778 > 0.0)
                        {
                            _17026 = fast::clamp((fast::max(_335._m35 - _13394, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13394, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13778 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17026 = 1.0;
                        }
                        _17027 = (_13367 * (1.0 - smoothstep(0.0, _335._m7.z, _13778))) * mix(_17026, 1.0, _335._m36);
                        break;
                    } while(false);
                    _17032 = float4(mix(_16467.xyz, mix((_13694.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13717 * _13717) * _13717) * _13717) * _13721) * _13721) + (0.5 * powr(_13717, 64.0)))), _335._m6.xyz, float3(fast::max(_17027, _335._m6.w * _335._m30.w))), float3(_17014)), _4102.w * _17021);
                    break;
                }
                float4 _17033;
                if (_1007._m26 < 0.0)
                {
                    if (_17021 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13317 = mix(_4102.xyz, _335._m6.xyz, float3(_13381));
                    float4 _16489 = _4102;
                    _16489.x = _13317.x;
                    _16489.y = _13317.y;
                    _16489.z = _13317.z;
                    float3 _13861 = fast::normalize(_3607._m0 + _13441);
                    float4 _13895 = _907.sample(_907Smplr, float3(-_13861.x, _13861.yz));
                    float _13918 = fast::max(dot(_13861, _335._m31.xyz), 0.0);
                    float _13922 = 1.0 - abs(_13861.z);
                    float _17023;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _17023 = 0.0;
                            break;
                        }
                        float3 _13977 = fast::normalize(_13861);
                        float _13979 = _13977.z;
                        float _17022;
                        if (_13979 > 0.0)
                        {
                            _17022 = fast::clamp((fast::max(_335._m35 - _13394, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13394, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13979 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17022 = 1.0;
                        }
                        _17023 = (_13367 * (1.0 - smoothstep(0.0, _335._m7.z, _13979))) * mix(_17022, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _13330 = mix(_16489.xyz, mix((_13895.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13918 * _13918) * _13918) * _13918) * _13922) * _13922) + (0.5 * powr(_13918, 64.0)))), _335._m6.xyz, float3(fast::max(_17023, _335._m6.w * _335._m30.w))), float3(_17014));
                    float4 _16502 = _16489;
                    _16502.x = _13330.x;
                    _16502.y = _13330.y;
                    _16502.z = _13330.z;
                    _17033 = _16502;
                }
                else
                {
                    _17033 = mix(float4(_1007._m26, _1007._m26, _1007._m26, _1007._m27), _4102, float4(((1.0 - _13381) * (1.0 - _17014)) * _17021));
                }
                _17032 = _17033;
                break;
            } while(false);
            out.m_3541 = _17032;
        }
        if (_335._m26 == 1)
        {
            float3 _17814;
            do
            {
                int3 _14106 = clamp(int3(floor(((_3607._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _14133 = (((((_14106.z * int(_335._m5._m3.y)) + _14106.y) * int(_335._m5._m3.x)) + _14106.x) * 2) + 1;
                if (_1335._m0[_14133] < 3)
                {
                    _17814 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1335._m0[_14133] < 6)
                    {
                        _17814 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1335._m0[_14133] < 9)
                        {
                            _17814 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17814 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3541.x = _17814.x;
            out.m_3541.y = _17814.y;
            out.m_3541.z = _17814.z;
        }
        break;
    } while(false);
    return out;
}


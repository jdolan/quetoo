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

struct _273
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

struct _344
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _349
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

struct _351
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _344 _m5;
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
    _349 _m29[2];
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

struct _1052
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

struct _1371
{
    int _m0[1];
};

struct _1388
{
    int _m0[1];
};

struct _3080
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3082
{
    int _m0;
    _3080 _m1[1];
};

struct _3112
{
    int _m0;
    _3080 _m1[1];
};

struct _3119
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18351 = {};
constant float3 _18355 = {};
constant float4 _18365 = {};
constant float4 _20793 = {};

constant spvUnsafeArray<float2, 16> _2466 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3922 [[color(0)]];
    float m_3910 [[color(1)]];
};

struct main0_in
{
    float3 m_3988_m0 [[user(locn0)]];
    float3 m_3988_m1 [[user(locn1)]];
    float3 m_3988_m2 [[user(locn2)]];
    float3 m_3988_m3 [[user(locn3)]];
    float3 m_3988_m4 [[user(locn4)]];
    float3 m_3988_m5 [[user(locn5)]];
    float2 m_3988_m6 [[user(locn6)]];
    float3 m_3988_m7 [[user(locn7)]];
    float4 m_3988_m8 [[user(locn8)]];
    float3 m_3988_m9 [[user(locn9)]];
    float3 m_3988_m10 [[user(locn10)]];
    float m_3988_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _351& _353 [[buffer(0)]], constant _3119& _3121 [[buffer(1)]], constant _1052& _1054 [[buffer(2)]], const device _3082& _3084 [[buffer(3)]], const device _3112& _3114 [[buffer(4)]], const device _1371& _1373 [[buffer(5)]], const device _1388& _1390 [[buffer(6)]], texture2d_array<float> _1030 [[texture(0)]], depth2d<float> _2199 [[texture(1)]], depth2d<float> _2210 [[texture(2)]], depth2d<float> _2221 [[texture(3)]], depth2d<float> _2232 [[texture(4)]], depth2d<float> _2243 [[texture(5)]], depth2d<float> _2250 [[texture(6)]], texture3d<float> _1447 [[texture(7)]], texture3d<float> _1462 [[texture(8)]], texturecube<float> _925 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], texture2d<float> _4284 [[texture(12)]], texture2d_array<float> _3969 [[texture(13)]], depth2d_array<float> _1757 [[texture(14)]], texture2d<float> _1641 [[texture(15)]], sampler _1030Smplr [[sampler(0)]], sampler _2199Smplr [[sampler(1)]], sampler _2210Smplr [[sampler(2)]], sampler _2221Smplr [[sampler(3)]], sampler _2232Smplr [[sampler(4)]], sampler _2243Smplr [[sampler(5)]], sampler _2250Smplr [[sampler(6)]], sampler _1447Smplr [[sampler(7)]], sampler _1462Smplr [[sampler(8)]], sampler _925Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _4284Smplr [[sampler(12)]], sampler _3969Smplr [[sampler(13)]], sampler _1757Smplr [[sampler(14)]], sampler _1641Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _3988 = {};
    _3988._m0 = in.m_3988_m0;
    _3988._m1 = in.m_3988_m1;
    _3988._m2 = in.m_3988_m2;
    _3988._m3 = in.m_3988_m3;
    _3988._m4 = in.m_3988_m4;
    _3988._m5 = in.m_3988_m5;
    _3988._m6 = in.m_3988_m6;
    _3988._m7 = in.m_3988_m7;
    _3988._m8 = in.m_3988_m8;
    _3988._m9 = in.m_3988_m9;
    _3988._m10 = in.m_3988_m10;
    _3988._m11 = in.m_3988_m11;
    do
    {
        out.m_3910 = gl_FragCoord.z;
        if (_353._m25 != 0)
        {
            out.m_3922 = float4(1.0);
            break;
        }
        bool _3927 = _1054._m13 == 0;
        bool _3935;
        if (_3927)
        {
            _3935 = (_1054._m7 & 24576) != 0;
        }
        else
        {
            _3935 = _3927;
        }
        bool _3942;
        if (_3935)
        {
            _3942 = (_1054._m7 & 112) == 0;
        }
        else
        {
            _3942 = _3935;
        }
        bool _3948;
        if (_3942)
        {
            _3948 = _3121._m2 >= 0;
        }
        else
        {
            _3948 = _3942;
        }
        if (_3948)
        {
            float2 _3959 = gl_FragCoord.xy / float2(_353._m0.zw);
            float2 _20320;
            if (_3121._m3 != 0)
            {
                float2 _17724 = _3959;
                _17724.x = 1.0 - _3959.x;
                _20320 = _17724;
            }
            else
            {
                _20320 = _3959;
            }
            float3 _3977 = float3(_20320, float(_3121._m2));
            out.m_3922 = float4(_3969.sample(_3969Smplr, _3977.xy, uint(rint(_3977.z))).xyz, 1.0);
            break;
        }
        float _4659;
        float3 _3993 = fast::normalize(-_3988._m2);
        float _3998 = length(_3988._m2);
        float2 _4005;
        _4005.x = _1030.calculate_clamped_lod(_1030Smplr, _3988._m6);
        _4005.y = _1030.calculate_unclamped_lod(_1030Smplr, _3988._m6);
        float2 _18403;
        do
        {
            _4659 = _1054._m11;
            if (_4659 == 0.0)
            {
                _18403 = _3988._m6;
                break;
            }
            float _4858 = 1.0 - fast::clamp((_3998 - _353._m17) * 0.001953125, 0.0, 1.0);
            if (_4858 <= 0.0)
            {
                _18403 = _3988._m6;
                break;
            }
            float3 _4691 = fast::normalize(_3993 * float3x3(_3988._m4, _3988._m5, _3988._m3));
            float2 _4704 = ((_4691.xy / float2(fast::max(_4691.z, 0.100000001490116119384765625))) * _4659) * _4659;
            float _4710 = length(_4704) / exp2(_4005.y);
            float _4714 = fast::clamp((_4710 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4858;
            if (_4714 <= 0.0)
            {
                _18403 = _3988._m6;
                break;
            }
            float _4734 = fast::clamp(ceil(((_4710 * _4714) * 2.0) * _353._m20), 1.0, 64.0 * _353._m20);
            float2 _4744 = (_4704 * _4714) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy));
            float2 _4747 = _4744 / float2(_4734);
            float _4749 = 1.0 / _4734;
            float2 _4759 = _3988._m6 + (_4744 * (1.0 - _1054._m12));
            float3 _4883 = float3(_4759, 1.0);
            float _4876 = 1.0 - _1030.sample(_1030Smplr, _4883.xy, uint(rint(_4883.z)), level(_4005.y)).w;
            float _18389;
            float _18390;
            float _18393;
            float _18395;
            float2 _18399;
            float2 _18401;
            float2 _18401_copy;
            _18401 = _4759;
            _18399 = _4759;
            _18395 = 0.0;
            _18393 = _4876;
            _18390 = _4876;
            _18389 = 0.0;
            for (int _18388 = 0; (_18388 < int(_4734)) && (_18389 < _18390); )
            {
                float2 _4783 = _18401 - _4747;
                float3 _4901 = float3(_4783, 1.0);
                _18401_copy = _18401;
                _18401 = _4783;
                _18399 = _18401_copy;
                _18395 = _18389;
                _18393 = _18390;
                _18390 = 1.0 - _1030.sample(_1030Smplr, _4901.xy, uint(rint(_4901.z)), level(_4005.y)).w;
                _18389 += _4749;
                _18388++;
                continue;
            }
            float _18392;
            float _18394;
            float _18396;
            float _18397;
            float2 _18398;
            float2 _18400;
            _18400 = _18401;
            _18398 = _18399;
            _18397 = _18389;
            _18396 = _18390;
            _18394 = _18395;
            _18392 = _18393;
            for (int _18391 = 0; _18391 < _353._m22; )
            {
                float2 _4804 = _18398 + _18400;
                float2 _4805 = _4804 * 0.5;
                float _4808 = _18394 + _18397;
                float _4809 = _4808 * 0.5;
                float3 _4919 = float3(_4805, 1.0);
                float _4912 = 1.0 - _1030.sample(_1030Smplr, _4919.xy, uint(rint(_4919.z)), level(_4005.y)).w;
                bool _4816 = _4809 < _4912;
                bool2 _20795 = bool2(_4816);
                _18400 = select(_4805, _18400, _20795);
                _18398 = select(_18398, _4805, _20795);
                _18397 = _4816 ? _18397 : _4809;
                _18396 = _4816 ? _18396 : _4912;
                _18394 = _4816 ? _4809 : _18394;
                _18392 = _4816 ? _4912 : _18392;
                _18391++;
                continue;
            }
            float _4832 = _18392 - _18394;
            _18403 = mix(_18398, _18400, float2(fast::clamp(_4832 / fast::max(_4832 - (_18396 - _18397), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3927)
        {
            float3 _4929 = float3(_18403, 0.0);
            float4 _4930 = _1030.sample(_1030Smplr, _4929.xy, uint(rint(_4929.z)));
            if ((_1054._m7 & 1024) == 1024)
            {
                if (_4930.w < _1054._m8)
                {
                    discard_fragment();
                }
            }
            float4 _19506;
            if (_353._m26 == 2)
            {
                float3 _19504;
                do
                {
                    int3 _4990 = clamp(int3(floor(((_3988._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _5017 = (((((_4990.z * int(_353._m5._m3.y)) + _4990.y) * int(_353._m5._m3.x)) + _4990.x) * 2) + 1;
                    if (_1373._m0[_5017] < 3)
                    {
                        _19504 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1373._m0[_5017] < 6)
                        {
                            _19504 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1373._m0[_5017] < 9)
                            {
                                _19504 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19504 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4939 = _19504 * (0.5 + dot(_4930.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17731 = _4930;
                _17731.x = _4939.x;
                _17731.y = _4939.y;
                _17731.z = _4939.z;
                _19506 = _17731;
            }
            else
            {
                _19506 = _4930;
            }
            out.m_3922 = _19506;
            out.m_3922 *= _3988._m8;
            float _5036 = _3998 - _353._m17;
            float _5038 = fast::clamp(_5036 * 0.0078125, 0.0, 1.0);
            float3 _19624;
            float3 _19625;
            float3 _19630;
            float4 _19645;
            float3 _19649;
            if (_5038 < 1.0)
            {
                float4 _19552;
                float3 _19553;
                if ((_1054._m13 & 131072) == 131072)
                {
                    float _5115 = powr(1.0 + _1054._m10, 4.0);
                    _19553 = fast::normalize(_3988._m3);
                    _19552 = float4(_19506.xyz * powr(8.0 / (_5115 + 2.0), 0.4545454680919647216796875), _5115);
                }
                else
                {
                    float3 _5177 = float3(_18403, 1.0);
                    float3 _5188 = float3(_1054._m9, _1054._m9, 1.0);
                    float3 _5211 = float3(_18403, 2.0);
                    float4 _5212 = _1030.sample(_1030Smplr, _5211.xy, uint(rint(_5211.z)));
                    float2 _5233;
                    _5233.x = _1030.calculate_clamped_lod(_1030Smplr, _18403);
                    _5233.y = _1030.calculate_unclamped_lod(_1030Smplr, _18403);
                    float _5255 = powr(1.0 + (_1054._m10 * _5212.w), 4.0);
                    _19553 = fast::normalize(float3x3(_3988._m4, _3988._m5, _3988._m3) * (((_1030.sample(_1030Smplr, _5177.xy, uint(rint(_5177.z))).xyz * 2.0) - float3(1.0)) * _5188));
                    _19552 = float4(_5212.xyz, _5255 * fast::min(1.0 / (1.0 + (_5255 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _5177.xy, uint(rint(_5177.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5188), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5255 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _5177.xy, uint(rint(_5177.z)), level(fast::max(1.0, _5233.x))).xyz * 2.0) - float3(1.0)) * _5188), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5311 = powr(fast::max(_19552.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _5164 = _5311.x;
                float4 _17738 = _19552;
                _17738.x = _5164;
                float _5166 = _5311.y;
                _17738.y = _5166;
                float _5168 = _5311.z;
                _17738.z = _5168;
                float _5319 = fract(sin(dot(_3988._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5050 = sin(_5319);
                float _5052 = cos(_5319);
                float3 _5434 = fast::normalize(_3988._m1);
                float _5455 = 0.5 * _5434.z;
                float4 _5493 = _1462.sample(_1462Smplr, _3988._m7);
                float4 _5500 = _1462.sample(_1462Smplr, _3988._m7);
                float _5465 = fast::max(0.25, _5493.y) * (1.0 - (_5500.x * _353._m16));
                float3 _19555;
                _19555 = float3(0.0);
                for (int _19554 = 0; _19554 < _353._m27; )
                {
                    float3 _5553 = (_353._m29[_19554]._m1.xyz * _353._m29[_19554]._m1.w) * _353._m13;
                    _19555 += (powr(fast::max(mix(float3(dot(_5553, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5553, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_19554]._m0.z, 0.0));
                    _19554++;
                    continue;
                }
                float3 _5488 = (powr(fast::max((powr(float3(2.0) + _925.sample(_925Smplr, _5434, level(6.0)).xyz, float3(2.0)) * float3(_353._m12)) * _5465, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5455)) + (((_19555 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5465), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5455));
                float3 _19567;
                float3 _19570;
                if (_353._m23 == 0)
                {
                    int3 _5594 = clamp(int3(floor(((_3988._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _5615 = ((((_5594.z * int(_353._m5._m3.y)) + _5594.y) * int(_353._m5._m3.x)) + _5594.x) * 2;
                    int _5621 = _5615 + 1;
                    float3 _19568;
                    float3 _19571;
                    _19571 = float3(0.0);
                    _19568 = float3(0.0);
                    float3 _20288;
                    float3 _20289;
                    for (int _19556 = 0; _19556 < _1373._m0[_5621]; _19571 = _20289, _19568 = _20288, _19556++)
                    {
                        int _5364 = _1373._m0[_5615] + _19556;
                        do
                        {
                            float3 _5661 = _3084._m1[_1390._m0[_5364]]._m0.xyz - _3988._m0;
                            float _5670 = fast::clamp(1.0 - (length(_5661) / _3084._m1[_1390._m0[_5364]]._m0.w), 0.0, 1.0);
                            if (_5670 <= 0.0)
                            {
                                _20289 = _19571;
                                _20288 = _19568;
                                break;
                            }
                            float3 _5684 = fast::normalize(_353._m2 * float4(_5661, 0.0)).xyz;
                            bool _5695 = _1054._m13 != 0;
                            float _5699 = dot(_5684, _19553);
                            float _20104;
                            if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _5695)
                            {
                                _20104 = abs(_5699);
                            }
                            else
                            {
                                _20104 = fast::max(0.0, _5699);
                            }
                            if ((_5670 * _20104) <= 0.0)
                            {
                                _20289 = _19571;
                                _20288 = _19568;
                                break;
                            }
                            float3 _5791 = (_3084._m1[_1390._m0[_5364]]._m1.xyz * _3084._m1[_1390._m0[_5364]]._m1.w) * _353._m13;
                            float3 _5804 = powr(fast::max(mix(float3(dot(_5791, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5791, float3(_353._m14)) * _5670, float3(0.0)), float3(2.2000000476837158203125));
                            float _20162;
                            do
                            {
                                if (_3084._m1[_1390._m0[_5364]]._m2.x < 0.0)
                                {
                                    _20162 = 1.0;
                                    break;
                                }
                                float2 _5867 = float2(int2(_2199.get_width(), _2199.get_height()));
                                float2 _5874 = _3084._m1[_1390._m0[_5364]]._m2 / _5867;
                                float3 _5884 = _3988._m0 - _3084._m1[_1390._m0[_5364]]._m0.xyz;
                                float _5896 = ((_3084._m1[_1390._m0[_5364]]._m0.w * 3.0) * (length(_5884) / _3084._m1[_1390._m0[_5364]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5918 = (_3988._m0 + ((_3988._m1 * _5896) * (1.0 - fast::max(dot(_3988._m1, fast::normalize(-_5884)), 0.0)))) - _3084._m1[_1390._m0[_5364]]._m0.xyz;
                                float _5924 = length(_5918) / _3084._m1[_1390._m0[_5364]]._m0.w;
                                float3 _6055 = abs(_5918);
                                float _6057 = _6055.x;
                                float _6059 = _6055.y;
                                bool _6060 = _6057 >= _6059;
                                bool _6068;
                                if (_6060)
                                {
                                    _6068 = _6057 >= _6055.z;
                                }
                                else
                                {
                                    _6068 = _6060;
                                }
                                int _20107;
                                if (_6068)
                                {
                                    _20107 = (_5918.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6094 = _6059 >= _6057;
                                    bool _6102;
                                    if (_6094)
                                    {
                                        _6102 = _6059 >= _6055.z;
                                    }
                                    else
                                    {
                                        _6102 = _6094;
                                    }
                                    int _20109;
                                    if (_6102)
                                    {
                                        _20109 = (_5918.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20109 = (_5918.z > 0.0) ? 4 : 5;
                                    }
                                    _20107 = _20109;
                                }
                                float3 _20112;
                                float3 _20117;
                                if (_20107 == 0)
                                {
                                    _20117 = float3(0.0, -1.0, 0.0);
                                    _20112 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20113;
                                    float3 _20118;
                                    if (_20107 == 1)
                                    {
                                        _20118 = float3(0.0, -1.0, 0.0);
                                        _20113 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20114;
                                        float3 _20119;
                                        if (_20107 == 2)
                                        {
                                            _20119 = float3(0.0, 0.0, 1.0);
                                            _20114 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6166 = _20107 == 3;
                                            float3 _20115;
                                            if (_6166)
                                            {
                                                _20115 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20115 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20107 == 4));
                                            }
                                            _20119 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6166));
                                            _20114 = _20115;
                                        }
                                        _20118 = _20119;
                                        _20113 = _20114;
                                    }
                                    _20117 = _20118;
                                    _20112 = _20113;
                                }
                                float2 _5936 = float2(0.5) / _5867;
                                float2 _5939 = _5874 + _5936;
                                float2 _5945 = (_5874 + float2(0.03125)) - _5936;
                                float _5952 = _5670 * fast::clamp(1.0 - (_3998 * 0.00048828125), 0.0, 1.0);
                                int _20122;
                                if (_5952 > 0.300000011920928955078125)
                                {
                                    _20122 = 1;
                                }
                                else
                                {
                                    _20122 = (_5952 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5965 = max(1, (_353._m18 / _20122));
                                float _20124;
                                _20124 = 0.0;
                                float _6039;
                                for (int _20123 = 0; _20123 < _5965; _20124 = _6039, _20123++)
                                {
                                    float3 _6011 = _5918 + (((_20112 * ((_5052 * _2466[_20123].x) - (_5050 * _2466[_20123].y))) - (_20117 * ((_5050 * _2466[_20123].x) + (_5052 * _2466[_20123].y)))) * _5896);
                                    float3 _6183 = abs(_6011);
                                    float _6185 = _6183.x;
                                    float _6187 = _6183.y;
                                    bool _6188 = _6185 >= _6187;
                                    bool _6196;
                                    if (_6188)
                                    {
                                        _6196 = _6185 >= _6183.z;
                                    }
                                    else
                                    {
                                        _6196 = _6188;
                                    }
                                    float _20125;
                                    float _20130;
                                    float _20135;
                                    int _20140;
                                    if (_6196)
                                    {
                                        bool _6202 = _6011.x > 0.0;
                                        float _20126;
                                        if (_6202)
                                        {
                                            _20126 = -_6011.z;
                                        }
                                        else
                                        {
                                            _20126 = _6011.z;
                                        }
                                        _20140 = _6202 ? 0 : 1;
                                        _20135 = _6185;
                                        _20130 = -_6011.y;
                                        _20125 = _20126;
                                    }
                                    else
                                    {
                                        bool _6222 = _6187 >= _6185;
                                        bool _6230;
                                        if (_6222)
                                        {
                                            _6230 = _6187 >= _6183.z;
                                        }
                                        else
                                        {
                                            _6230 = _6222;
                                        }
                                        float _20127;
                                        float _20132;
                                        float _20137;
                                        int _20142;
                                        if (_6230)
                                        {
                                            bool _6236 = _6011.y > 0.0;
                                            float _20133;
                                            if (_6236)
                                            {
                                                _20133 = _6011.z;
                                            }
                                            else
                                            {
                                                _20133 = -_6011.z;
                                            }
                                            _20142 = _6236 ? 2 : 3;
                                            _20137 = _6187;
                                            _20132 = _20133;
                                            _20127 = _6011.x;
                                        }
                                        else
                                        {
                                            bool _6254 = _6011.z > 0.0;
                                            float _20129;
                                            if (_6254)
                                            {
                                                _20129 = _6011.x;
                                            }
                                            else
                                            {
                                                _20129 = -_6011.x;
                                            }
                                            _20142 = _6254 ? 4 : 5;
                                            _20137 = _6183.z;
                                            _20132 = -_6011.y;
                                            _20127 = _20129;
                                        }
                                        _20140 = _20142;
                                        _20135 = _20137;
                                        _20130 = _20132;
                                        _20125 = _20127;
                                    }
                                    float2 _6279 = (float2(_20125, _20130) / float2(2.0 * _20135)) + float2(0.5);
                                    _6279.y = 1.0 - _6279.y;
                                    float3 _6035 = float3(fast::clamp(_5874 + (_6279 * float2(0.03125)), _5939, _5945), _5924);
                                    float _20145;
                                    do
                                    {
                                        if (_20140 == 0)
                                        {
                                            _20145 = _2199.sample_compare(_2199Smplr, _6035.xy, _5924);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20140 == 1)
                                            {
                                                _20145 = _2210.sample_compare(_2210Smplr, _6035.xy, _5924);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20140 == 2)
                                                {
                                                    _20145 = _2221.sample_compare(_2221Smplr, _6035.xy, _5924);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20140 == 3)
                                                    {
                                                        _20145 = _2232.sample_compare(_2232Smplr, _6035.xy, _5924);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20140 == 4)
                                                        {
                                                            _20145 = _2243.sample_compare(_2243Smplr, _6035.xy, _5924);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20145 = _2250.sample_compare(_2250Smplr, _6035.xy, _5924);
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
                                    _6039 = _20124 + _20145;
                                }
                                _20162 = _20124 / float(_5965);
                                break;
                            } while(false);
                            if (_20162 <= 0.0)
                            {
                                _20289 = _19571;
                                _20288 = _19568;
                                break;
                            }
                            bool _5732 = !_5695;
                            bool _5738;
                            if (_5732)
                            {
                                _5738 = _353._m19 != 0;
                            }
                            else
                            {
                                _5738 = _5732;
                            }
                            float _20275;
                            if (_5738)
                            {
                                float _20242;
                                do
                                {
                                    float3 _6373 = fast::normalize(float3(dot(_5684, _3988._m4), dot(_5684, _3988._m5), dot(_5684, _3988._m3)));
                                    float2 _6386 = ((_6373.xy / float2(fast::max(_6373.z, 0.100000001490116119384765625))) * _4659) * _4659;
                                    float _6392 = length(_6386) / exp2(_4005.y);
                                    float _6494 = fast::clamp((_6392 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6494 <= 0.0)
                                    {
                                        _20242 = 1.0;
                                        break;
                                    }
                                    float3 _6501 = float3(_18403, 1.0);
                                    float4 _6503 = _1030.sample(_1030Smplr, _6501.xy, uint(rint(_6501.z)), level(_4005.y));
                                    float _6504 = _6503.w;
                                    float _6405 = 1.0 - _6504;
                                    float _6408 = _6494 * _6405;
                                    float _6425 = fast::clamp(ceil(((_6392 * _6408) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                    float3 _6442 = float3((_6386 * _6408) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _6405) / float3(_6425);
                                    float _20237;
                                    float3 _20240;
                                    _20240 = float3(_18403, _6504);
                                    _20237 = 0.0;
                                    int _20236 = 0;
                                    for (;;)
                                    {
                                        bool _6454 = _20236 < int(_6425);
                                        bool _6460;
                                        if (_6454)
                                        {
                                            _6460 = (_20237 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6460 = _6454;
                                        }
                                        if (_6460)
                                        {
                                            float3 _6464 = _20240 + _6442;
                                            float3 _6511 = float3(_6464.xy, 1.0);
                                            _20240 = _6464;
                                            _20237 = fast::max(_20237, _1030.sample(_1030Smplr, _6511.xy, uint(rint(_6511.z)), level(_4005.y)).w - _6464.z);
                                            _20236++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20242 = fast::clamp(1.0 - (_20237 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5745 = _20162 * _20242;
                                if (_5745 <= 0.0)
                                {
                                    _20289 = _19571;
                                    _20288 = _19568;
                                    break;
                                }
                                _20275 = _5745;
                            }
                            else
                            {
                                _20275 = _20162;
                            }
                            float3 _6533 = fast::normalize(_5684 + _3993);
                            float _6538 = fast::max(0.0, dot(_6533, _3993));
                            float _6575 = 1.0 - fast::clamp(_6538, 0.0, 1.0);
                            float _6578 = _6575 * _6575;
                            _20289 = _19571 + ((_5804 * _20104) * _20275);
                            _20288 = _19568 + (((_5804 * _20275) * (_17738.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5164, fast::max(_5166, _5168)), 0.0, 1.0)) - _17738.xyz) * ((_6578 * _6578) * _6575)))) * (((((_19552.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_6533, _19553)), _19552.w)) / fast::max(_6538 * _6538, 0.0199999995529651641845703125)) * fast::max(0.0, _5699)));
                            break;
                        } while(false);
                    }
                    _19570 = _19571;
                    _19567 = _19568;
                }
                else
                {
                    _19570 = float3(0.0);
                    _19567 = float3(0.0);
                }
                float3 _19566;
                float3 _19569;
                _19569 = _19570;
                _19566 = _19567;
                spvUnsafeArray<uint4, 4> _5332;
                float3 _20509;
                float3 _20510;
                for (int _19557 = 0; _19557 < _3114._m0; _19569 = _20510, _19566 = _20509, _19557++)
                {
                    _5332[0] = _3121._m1[0u];
                    _5332[1] = _3121._m1[1u];
                    _5332[2] = _3121._m1[2u];
                    _5332[3] = _3121._m1[3u];
                    if ((_5332[_19557 >> 7][(_19557 >> 5) & 3] & (1u << uint(_19557 & 31))) != 0u)
                    {
                        float3 _20071;
                        float3 _20072;
                        do
                        {
                            float3 _6647 = _3114._m1[_19557]._m0.xyz - _3988._m0;
                            float _6656 = fast::clamp(1.0 - (length(_6647) / _3114._m1[_19557]._m0.w), 0.0, 1.0);
                            if (_6656 <= 0.0)
                            {
                                _20072 = _19569;
                                _20071 = _19566;
                                break;
                            }
                            float3 _6670 = fast::normalize(_353._m2 * float4(_6647, 0.0)).xyz;
                            bool _6681 = _1054._m13 != 0;
                            float _6685 = dot(_6670, _19553);
                            float _19887;
                            if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _6681)
                            {
                                _19887 = abs(_6685);
                            }
                            else
                            {
                                _19887 = fast::max(0.0, _6685);
                            }
                            if ((_6656 * _19887) <= 0.0)
                            {
                                _20072 = _19569;
                                _20071 = _19566;
                                break;
                            }
                            float3 _6777 = (_3114._m1[_19557]._m1.xyz * _3114._m1[_19557]._m1.w) * _353._m13;
                            float3 _6790 = powr(fast::max(mix(float3(dot(_6777, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6777, float3(_353._m14)) * _6656, float3(0.0)), float3(2.2000000476837158203125));
                            float _19945;
                            do
                            {
                                if (_3114._m1[_19557]._m2.x < 0.0)
                                {
                                    _19945 = 1.0;
                                    break;
                                }
                                float2 _6853 = float2(int2(_2199.get_width(), _2199.get_height()));
                                float2 _6860 = _3114._m1[_19557]._m2 / _6853;
                                float3 _6870 = _3988._m0 - _3114._m1[_19557]._m0.xyz;
                                float _6882 = ((_3114._m1[_19557]._m0.w * 3.0) * (length(_6870) / _3114._m1[_19557]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6904 = (_3988._m0 + ((_3988._m1 * _6882) * (1.0 - fast::max(dot(_3988._m1, fast::normalize(-_6870)), 0.0)))) - _3114._m1[_19557]._m0.xyz;
                                float _6910 = length(_6904) / _3114._m1[_19557]._m0.w;
                                float3 _7041 = abs(_6904);
                                float _7043 = _7041.x;
                                float _7045 = _7041.y;
                                bool _7046 = _7043 >= _7045;
                                bool _7054;
                                if (_7046)
                                {
                                    _7054 = _7043 >= _7041.z;
                                }
                                else
                                {
                                    _7054 = _7046;
                                }
                                int _19890;
                                if (_7054)
                                {
                                    _19890 = (_6904.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7080 = _7045 >= _7043;
                                    bool _7088;
                                    if (_7080)
                                    {
                                        _7088 = _7045 >= _7041.z;
                                    }
                                    else
                                    {
                                        _7088 = _7080;
                                    }
                                    int _19892;
                                    if (_7088)
                                    {
                                        _19892 = (_6904.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19892 = (_6904.z > 0.0) ? 4 : 5;
                                    }
                                    _19890 = _19892;
                                }
                                float3 _19895;
                                float3 _19900;
                                if (_19890 == 0)
                                {
                                    _19900 = float3(0.0, -1.0, 0.0);
                                    _19895 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19896;
                                    float3 _19901;
                                    if (_19890 == 1)
                                    {
                                        _19901 = float3(0.0, -1.0, 0.0);
                                        _19896 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19897;
                                        float3 _19902;
                                        if (_19890 == 2)
                                        {
                                            _19902 = float3(0.0, 0.0, 1.0);
                                            _19897 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7152 = _19890 == 3;
                                            float3 _19898;
                                            if (_7152)
                                            {
                                                _19898 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19898 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19890 == 4));
                                            }
                                            _19902 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7152));
                                            _19897 = _19898;
                                        }
                                        _19901 = _19902;
                                        _19896 = _19897;
                                    }
                                    _19900 = _19901;
                                    _19895 = _19896;
                                }
                                float2 _6922 = float2(0.5) / _6853;
                                float2 _6925 = _6860 + _6922;
                                float2 _6931 = (_6860 + float2(0.03125)) - _6922;
                                float _6938 = _6656 * fast::clamp(1.0 - (_3998 * 0.00048828125), 0.0, 1.0);
                                int _19905;
                                if (_6938 > 0.300000011920928955078125)
                                {
                                    _19905 = 1;
                                }
                                else
                                {
                                    _19905 = (_6938 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6951 = max(1, (_353._m18 / _19905));
                                float _19907;
                                _19907 = 0.0;
                                float _7025;
                                for (int _19906 = 0; _19906 < _6951; _19907 = _7025, _19906++)
                                {
                                    float3 _6997 = _6904 + (((_19895 * ((_5052 * _2466[_19906].x) - (_5050 * _2466[_19906].y))) - (_19900 * ((_5050 * _2466[_19906].x) + (_5052 * _2466[_19906].y)))) * _6882);
                                    float3 _7169 = abs(_6997);
                                    float _7171 = _7169.x;
                                    float _7173 = _7169.y;
                                    bool _7174 = _7171 >= _7173;
                                    bool _7182;
                                    if (_7174)
                                    {
                                        _7182 = _7171 >= _7169.z;
                                    }
                                    else
                                    {
                                        _7182 = _7174;
                                    }
                                    float _19908;
                                    float _19913;
                                    float _19918;
                                    int _19923;
                                    if (_7182)
                                    {
                                        bool _7188 = _6997.x > 0.0;
                                        float _19909;
                                        if (_7188)
                                        {
                                            _19909 = -_6997.z;
                                        }
                                        else
                                        {
                                            _19909 = _6997.z;
                                        }
                                        _19923 = _7188 ? 0 : 1;
                                        _19918 = _7171;
                                        _19913 = -_6997.y;
                                        _19908 = _19909;
                                    }
                                    else
                                    {
                                        bool _7208 = _7173 >= _7171;
                                        bool _7216;
                                        if (_7208)
                                        {
                                            _7216 = _7173 >= _7169.z;
                                        }
                                        else
                                        {
                                            _7216 = _7208;
                                        }
                                        float _19910;
                                        float _19915;
                                        float _19920;
                                        int _19925;
                                        if (_7216)
                                        {
                                            bool _7222 = _6997.y > 0.0;
                                            float _19916;
                                            if (_7222)
                                            {
                                                _19916 = _6997.z;
                                            }
                                            else
                                            {
                                                _19916 = -_6997.z;
                                            }
                                            _19925 = _7222 ? 2 : 3;
                                            _19920 = _7173;
                                            _19915 = _19916;
                                            _19910 = _6997.x;
                                        }
                                        else
                                        {
                                            bool _7240 = _6997.z > 0.0;
                                            float _19912;
                                            if (_7240)
                                            {
                                                _19912 = _6997.x;
                                            }
                                            else
                                            {
                                                _19912 = -_6997.x;
                                            }
                                            _19925 = _7240 ? 4 : 5;
                                            _19920 = _7169.z;
                                            _19915 = -_6997.y;
                                            _19910 = _19912;
                                        }
                                        _19923 = _19925;
                                        _19918 = _19920;
                                        _19913 = _19915;
                                        _19908 = _19910;
                                    }
                                    float2 _7265 = (float2(_19908, _19913) / float2(2.0 * _19918)) + float2(0.5);
                                    _7265.y = 1.0 - _7265.y;
                                    float3 _7021 = float3(fast::clamp(_6860 + (_7265 * float2(0.03125)), _6925, _6931), _6910);
                                    float _19928;
                                    do
                                    {
                                        if (_19923 == 0)
                                        {
                                            _19928 = _2199.sample_compare(_2199Smplr, _7021.xy, _6910);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19923 == 1)
                                            {
                                                _19928 = _2210.sample_compare(_2210Smplr, _7021.xy, _6910);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19923 == 2)
                                                {
                                                    _19928 = _2221.sample_compare(_2221Smplr, _7021.xy, _6910);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19923 == 3)
                                                    {
                                                        _19928 = _2232.sample_compare(_2232Smplr, _7021.xy, _6910);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19923 == 4)
                                                        {
                                                            _19928 = _2243.sample_compare(_2243Smplr, _7021.xy, _6910);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19928 = _2250.sample_compare(_2250Smplr, _7021.xy, _6910);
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
                                    _7025 = _19907 + _19928;
                                }
                                _19945 = _19907 / float(_6951);
                                break;
                            } while(false);
                            if (_19945 <= 0.0)
                            {
                                _20072 = _19569;
                                _20071 = _19566;
                                break;
                            }
                            bool _6718 = !_6681;
                            bool _6724;
                            if (_6718)
                            {
                                _6724 = _353._m19 != 0;
                            }
                            else
                            {
                                _6724 = _6718;
                            }
                            float _20058;
                            if (_6724)
                            {
                                float _20025;
                                do
                                {
                                    float3 _7359 = fast::normalize(float3(dot(_6670, _3988._m4), dot(_6670, _3988._m5), dot(_6670, _3988._m3)));
                                    float2 _7372 = ((_7359.xy / float2(fast::max(_7359.z, 0.100000001490116119384765625))) * _4659) * _4659;
                                    float _7378 = length(_7372) / exp2(_4005.y);
                                    float _7480 = fast::clamp((_7378 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7480 <= 0.0)
                                    {
                                        _20025 = 1.0;
                                        break;
                                    }
                                    float3 _7487 = float3(_18403, 1.0);
                                    float4 _7489 = _1030.sample(_1030Smplr, _7487.xy, uint(rint(_7487.z)), level(_4005.y));
                                    float _7490 = _7489.w;
                                    float _7391 = 1.0 - _7490;
                                    float _7394 = _7480 * _7391;
                                    float _7411 = fast::clamp(ceil(((_7378 * _7394) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                    float3 _7428 = float3((_7372 * _7394) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _7391) / float3(_7411);
                                    float _20020;
                                    float3 _20023;
                                    _20023 = float3(_18403, _7490);
                                    _20020 = 0.0;
                                    int _20019 = 0;
                                    for (;;)
                                    {
                                        bool _7440 = _20019 < int(_7411);
                                        bool _7446;
                                        if (_7440)
                                        {
                                            _7446 = (_20020 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7446 = _7440;
                                        }
                                        if (_7446)
                                        {
                                            float3 _7450 = _20023 + _7428;
                                            float3 _7497 = float3(_7450.xy, 1.0);
                                            _20023 = _7450;
                                            _20020 = fast::max(_20020, _1030.sample(_1030Smplr, _7497.xy, uint(rint(_7497.z)), level(_4005.y)).w - _7450.z);
                                            _20019++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20025 = fast::clamp(1.0 - (_20020 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6731 = _19945 * _20025;
                                if (_6731 <= 0.0)
                                {
                                    _20072 = _19569;
                                    _20071 = _19566;
                                    break;
                                }
                                _20058 = _6731;
                            }
                            else
                            {
                                _20058 = _19945;
                            }
                            float3 _7519 = fast::normalize(_6670 + _3993);
                            float _7524 = fast::max(0.0, dot(_7519, _3993));
                            float _7561 = 1.0 - fast::clamp(_7524, 0.0, 1.0);
                            float _7564 = _7561 * _7561;
                            _20072 = _19569 + ((_6790 * _19887) * _20058);
                            _20071 = _19566 + (((_6790 * _20058) * (_17738.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5164, fast::max(_5166, _5168)), 0.0, 1.0)) - _17738.xyz) * ((_7564 * _7564) * _7561)))) * (((((_19552.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_7519, _19553)), _19552.w)) / fast::max(_7524 * _7524, 0.0199999995529651641845703125)) * fast::max(0.0, _6685)));
                            break;
                        } while(false);
                        _20510 = _20072;
                        _20509 = _20071;
                    }
                    else
                    {
                        _20510 = _19569;
                        _20509 = _19566;
                    }
                }
                float3 _19620;
                do
                {
                    float4 _7680 = _1447.sample(_1447Smplr, _3988._m7);
                    float3 _7688 = ((_7680.xyz * 2.0) - float3(1.0)) * _353._m15;
                    float _7606 = length(_7688);
                    if (_7606 == 0.0)
                    {
                        _19620 = _19569;
                        break;
                    }
                    float _7632 = _7606 * ((dot(_3988._m3, fast::normalize(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz) * _7688)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7632 == 0.0)
                    {
                        _19620 = _19569;
                        break;
                    }
                    float3 _7648 = (_3988._m0 * 0.0500000007450580596923828125) + float3(float(_353._m11) * 0.0005000000237487256526947021484375);
                    float3 _7703 = floor(_7648);
                    float3 _7706 = _7648 - _7703;
                    float3 _7714 = (_7706 * _7706) * (float3(3.0) - (_7706 * 2.0));
                    float3 _7788 = fract(_7703 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7797 = _7788 + float3(dot(_7788, _7788.yxz + float3(19.1900005340576171875)));
                    float _7799 = _7797.x;
                    float _7801 = _7797.y;
                    float _7804 = _7797.z;
                    float3 _7831 = fract((_7703 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7840 = _7831 + float3(dot(_7831, _7831.yxz + float3(19.1900005340576171875)));
                    float _7842 = _7840.x;
                    float _7844 = _7840.y;
                    float _7847 = _7840.z;
                    float _7728 = _7714.x;
                    float3 _7874 = fract((_7703 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7883 = _7874 + float3(dot(_7874, _7874.yxz + float3(19.1900005340576171875)));
                    float _7885 = _7883.x;
                    float _7887 = _7883.y;
                    float _7890 = _7883.z;
                    float3 _7917 = fract((_7703 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7926 = _7917 + float3(dot(_7917, _7917.yxz + float3(19.1900005340576171875)));
                    float _7928 = _7926.x;
                    float _7930 = _7926.y;
                    float _7933 = _7926.z;
                    float _7746 = _7714.z;
                    float3 _7960 = fract((_7703 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7969 = _7960 + float3(dot(_7960, _7960.yxz + float3(19.1900005340576171875)));
                    float _7971 = _7969.x;
                    float _7973 = _7969.y;
                    float _7976 = _7969.z;
                    float3 _8003 = fract((_7703 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8012 = _8003 + float3(dot(_8003, _8003.yxz + float3(19.1900005340576171875)));
                    float _8014 = _8012.x;
                    float _8016 = _8012.y;
                    float _8019 = _8012.z;
                    float3 _8046 = fract((_7703 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8055 = _8046 + float3(dot(_8046, _8046.yxz + float3(19.1900005340576171875)));
                    float _8057 = _8055.x;
                    float _8059 = _8055.y;
                    float _8062 = _8055.z;
                    float3 _8089 = fract((_7703 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8098 = _8089 + float3(dot(_8089, _8089.yxz + float3(19.1900005340576171875)));
                    float _8100 = _8098.x;
                    float _8102 = _8098.y;
                    float _8105 = _8098.z;
                    float _7783 = mix(mix(mix(dot(_7706, float3(-1.0) + (fract(float3((_7799 + _7801) * _7804, (_7799 + _7804) * _7801, (_7801 + _7804) * _7799)) * 2.0)), dot(_7706 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7842 + _7844) * _7847, (_7842 + _7847) * _7844, (_7844 + _7847) * _7842)) * 2.0)), _7728), mix(dot(_7706 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7885 + _7887) * _7890, (_7885 + _7890) * _7887, (_7887 + _7890) * _7885)) * 2.0)), dot(_7706 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7928 + _7930) * _7933, (_7928 + _7933) * _7930, (_7930 + _7933) * _7928)) * 2.0)), _7728), _7746), mix(mix(dot(_7706 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7971 + _7973) * _7976, (_7971 + _7976) * _7973, (_7973 + _7976) * _7971)) * 2.0)), dot(_7706 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8014 + _8016) * _8019, (_8014 + _8019) * _8016, (_8016 + _8019) * _8014)) * 2.0)), _7728), mix(dot(_7706 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8057 + _8059) * _8062, (_8057 + _8062) * _8059, (_8059 + _8062) * _8057)) * 2.0)), dot(_7706 - float3(1.0), float3(-1.0) + (fract(float3((_8100 + _8102) * _8105, (_8100 + _8105) * _8102, (_8102 + _8105) * _8100)) * 2.0)), _7728), _7746), _7714.y);
                    _19620 = _19569 + fast::max(float3(0.0), ((_5488 + _19569) * _7632) * fast::clamp(powr(1.019999980926513671875 - abs(_7783), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8155 = (_1054._m7 & 112) != int(0u);
                bool _8159 = (_1054._m7 & 8) != int(0u);
                bool _8162 = _1054._m13 != 0;
                float _8300 = 1.0 - fast::clamp(_5036 * 0.001953125, 0.0, 1.0);
                float3 _19622;
                float3 _19623;
                _19623 = _19620;
                _19622 = _19566;
                float3 _20523;
                float3 _20524;
                float _20679;
                float _19761;
                for (int _19621 = 0; _19621 < _353._m27; _19761 = _20679, _19623 = _20524, _19622 = _20523, _19621++)
                {
                    float3 _8184 = fast::normalize(_353._m2 * float4(_353._m29[_19621]._m0.xyz, 0.0)).xyz;
                    float _8188 = dot(_8184, _19553);
                    float _19729;
                    if ((_8155 || _8159) || _8162)
                    {
                        _19729 = abs(_8188);
                    }
                    else
                    {
                        _19729 = fast::max(0.0, _8188);
                    }
                    if (_19729 <= 0.0)
                    {
                        _20679 = _19761;
                        _20524 = _19623;
                        _20523 = _19622;
                        continue;
                    }
                    float _19779;
                    if (_353._m29[_19621]._m5 > 0.0)
                    {
                        float _8344 = mix(1.0, _1641.sample(_1641Smplr, (((_3988._m0.xy + (_353._m41.xy * (_353._m41.z - _3988._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19621]._m5 * fast::clamp(1.0 - ((_3988._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                        if (_8344 <= 0.0)
                        {
                            _20679 = _19761;
                            _20524 = _19623;
                            _20523 = _19622;
                            continue;
                        }
                        _19779 = _8344;
                    }
                    else
                    {
                        _19779 = 1.0;
                    }
                    float _19756;
                    do
                    {
                        if (_353._m29[_19621]._m3 == 0)
                        {
                            _19756 = 1.0;
                            break;
                        }
                        float2 _8396 = float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy);
                        bool _19748;
                        float _19757;
                        int _19732 = 0;
                        for (;;)
                        {
                            if (_19732 < _353._m29[_19621]._m3)
                            {
                                int _8479 = _19732 / 4;
                                int _8481 = spvSMod(_19732, 4);
                                float4 _8497 = _353._m29[_19621]._m7[_19732] * float4(_3988._m0 + (_5434 * _353._m29[_19621]._m2[_8479][_8481]), 1.0);
                                float _8500 = _8497.x * 0.5;
                                float _8501 = _8500 + 0.5;
                                float _8504 = _8497.y * 0.5;
                                float _8505 = 0.5 - _8504;
                                float _8507 = _8497.z;
                                float3 _8508 = float3(_8501, _8505, _8507);
                                float _8524 = _8396.x * 2.0;
                                float _8525 = fast::min(fast::min(_8501, _8505), fast::min(0.5 - _8500, _8504 + 0.5)) - _8524;
                                if ((isunordered(_8525, 0.0) || _8525 < 0.0))
                                {
                                    _19732++;
                                    continue;
                                }
                                float _8573 = float(_353._m29[_19621]._m4 + _19732);
                                int _19733;
                                float _19734;
                                _19734 = 0.0;
                                _19733 = -1;
                                float _19755;
                                for (; _19733 <= 1; _19734 = _19755, _19733++)
                                {
                                    _19755 = _19734;
                                    for (int _19753 = -1; _19753 <= 1; )
                                    {
                                        float4 _8600 = float4(_8508.xy + (float2(float(_19733), float(_19753)) * _8396), _8573, _8507);
                                        _19755 += _1757.sample_compare(_1757Smplr, _8600.xy, uint(rint(_8600.z)), _8507);
                                        _19753++;
                                        continue;
                                    }
                                }
                                float _8614 = _19734 * 0.111111111938953399658203125;
                                int _8545 = _19732 + 1;
                                bool _8551 = _353._m29[_19621]._m6 > 0.0;
                                float _19735;
                                if ((_8545 == _353._m29[_19621]._m3) && _8551)
                                {
                                    _19735 = mix(1.0, _8614, fast::clamp(_8525 / _353._m29[_19621]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19735 = _8614;
                                }
                                float _8421 = _8525 * 10.0;
                                bool _8423 = _8421 < 1.0;
                                bool _8430;
                                if (_8423)
                                {
                                    _8430 = _8545 < _353._m29[_19621]._m3;
                                }
                                else
                                {
                                    _8430 = _8423;
                                }
                                float _19745;
                                if (_8430)
                                {
                                    float4 _8639 = _353._m29[_19621]._m7[_8545] * float4(_3988._m0 + (_5434 * _353._m29[_19621]._m2[_8545 / 4][spvSMod(_8545, 4)]), 1.0);
                                    float _8642 = _8639.x * 0.5;
                                    float _8643 = _8642 + 0.5;
                                    float _8646 = _8639.y * 0.5;
                                    float _8647 = 0.5 - _8646;
                                    float _8649 = _8639.z;
                                    float3 _8650 = float3(_8643, _8647, _8649);
                                    float _8667 = fast::min(fast::min(_8643, _8647), fast::min(0.5 - _8642, _8646 + 0.5)) - _8524;
                                    float _19746;
                                    if (_8667 >= 0.0)
                                    {
                                        float _8715 = float(_353._m29[_19621]._m4 + _8545);
                                        int _19740;
                                        float _19741;
                                        _19741 = 0.0;
                                        _19740 = -1;
                                        float _19752;
                                        for (; _19740 <= 1; _19741 = _19752, _19740++)
                                        {
                                            _19752 = _19741;
                                            for (int _19750 = -1; _19750 <= 1; )
                                            {
                                                float4 _8742 = float4(_8650.xy + (float2(float(_19740), float(_19750)) * _8396), _8715, _8649);
                                                _19752 += _1757.sample_compare(_1757Smplr, _8742.xy, uint(rint(_8742.z)), _8649);
                                                _19750++;
                                                continue;
                                            }
                                        }
                                        float _8756 = _19741 * 0.111111111938953399658203125;
                                        float _19742;
                                        if (((_19732 + 2) == _353._m29[_19621]._m3) && _8551)
                                        {
                                            _19742 = mix(1.0, _8756, fast::clamp(_8667 / _353._m29[_19621]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19742 = _8756;
                                        }
                                        _19746 = mix(_19742, _19735, _8421);
                                    }
                                    else
                                    {
                                        float _19747;
                                        if (_8551)
                                        {
                                            _19747 = mix(1.0, _19735, _8421);
                                        }
                                        else
                                        {
                                            _19747 = _19735;
                                        }
                                        _19746 = _19747;
                                    }
                                    _19745 = _19746;
                                }
                                else
                                {
                                    _19745 = _19735;
                                }
                                _19757 = _19745;
                                _19748 = true;
                                break;
                            }
                            else
                            {
                                _19757 = _19761;
                                _19748 = false;
                                break;
                            }
                        }
                        if (_19748)
                        {
                            _19756 = _19757;
                            break;
                        }
                        _19756 = 1.0;
                        break;
                    } while(false);
                    float _8230 = _19779 * _19756;
                    if (_8230 <= 0.0)
                    {
                        _20679 = _19756;
                        _20524 = _19623;
                        _20523 = _19622;
                        continue;
                    }
                    bool _8236 = !_8162;
                    bool _8242;
                    if (_8236)
                    {
                        _8242 = _353._m19 != 0;
                    }
                    else
                    {
                        _8242 = _8236;
                    }
                    bool _8248;
                    if (_8242)
                    {
                        _8248 = _4659 != 0.0;
                    }
                    else
                    {
                        _8248 = _8242;
                    }
                    float _19877;
                    if (_8248 && (_8300 > 0.0))
                    {
                        float _19832;
                        do
                        {
                            float3 _8794 = fast::normalize(float3(dot(_8184, _3988._m4), dot(_8184, _3988._m5), dot(_8184, _3988._m3)));
                            float2 _8807 = ((_8794.xy / float2(fast::max(_8794.z, 0.100000001490116119384765625))) * _4659) * _4659;
                            float _8813 = length(_8807) / exp2(_4005.y);
                            float _8915 = fast::clamp((_8813 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8915 <= 0.0)
                            {
                                _19832 = 1.0;
                                break;
                            }
                            float3 _8922 = float3(_18403, 1.0);
                            float4 _8924 = _1030.sample(_1030Smplr, _8922.xy, uint(rint(_8922.z)), level(_4005.y));
                            float _8925 = _8924.w;
                            float _8826 = 1.0 - _8925;
                            float _8829 = _8915 * _8826;
                            float _8846 = fast::clamp(ceil(((_8813 * _8829) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                            float3 _8863 = float3((_8807 * _8829) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _8826) / float3(_8846);
                            float _19827;
                            float3 _19830;
                            _19830 = float3(_18403, _8925);
                            _19827 = 0.0;
                            int _19826 = 0;
                            for (;;)
                            {
                                bool _8875 = _19826 < int(_8846);
                                bool _8881;
                                if (_8875)
                                {
                                    _8881 = (_19827 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8881 = _8875;
                                }
                                if (_8881)
                                {
                                    float3 _8885 = _19830 + _8863;
                                    float3 _8932 = float3(_8885.xy, 1.0);
                                    _19830 = _8885;
                                    _19827 = fast::max(_19827, _1030.sample(_1030Smplr, _8932.xy, uint(rint(_8932.z)), level(_4005.y)).w - _8885.z);
                                    _19826++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _19832 = fast::clamp(1.0 - (_19827 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8260 = _8230 * mix(1.0, _19832, _8300);
                        if (_8260 <= 0.0)
                        {
                            _20679 = _19756;
                            _20524 = _19623;
                            _20523 = _19622;
                            continue;
                        }
                        _19877 = _8260;
                    }
                    else
                    {
                        _19877 = _8230;
                    }
                    float3 _8955 = (_353._m29[_19621]._m1.xyz * _353._m29[_19621]._m1.w) * _353._m13;
                    float3 _8968 = powr(fast::max(mix(float3(dot(_8955, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8955, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _8987 = fast::normalize(_8184 + _3993);
                    float _8992 = fast::max(0.0, dot(_8987, _3993));
                    float _9029 = 1.0 - fast::clamp(_8992, 0.0, 1.0);
                    float _9032 = _9029 * _9029;
                    _20679 = _19756;
                    _20524 = _19623 + ((_8968 * _19729) * _19877);
                    _20523 = _19622 + (((_8968 * _19877) * (_17738.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5164, fast::max(_5166, _5168)), 0.0, 1.0)) - _17738.xyz) * ((_9032 * _9032) * _9029)))) * (((((_19552.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_8987, _19553)), _19552.w)) / fast::max(_8992 * _8992, 0.0199999995529651641845703125)) * fast::max(0.0, _8188)));
                }
                _19649 = _19553;
                _19645 = _17738;
                _19630 = _19622;
                _19625 = _19623;
                _19624 = _5488;
            }
            else
            {
                _19649 = _18355;
                _19645 = _18365;
                _19630 = float3(0.0);
                _19625 = float3(0.0);
                _19624 = float3(0.0);
            }
            float3 _19639;
            float3 _19640;
            float3 _19641;
            if (_5038 > 0.0)
            {
                float3 _5076 = float3(_5038);
                bool _9080;
                if (_3927)
                {
                    _9080 = (_1054._m7 & 120) == 0;
                }
                else
                {
                    _9080 = _3927;
                }
                float3 _9083 = fast::normalize(_3988._m1);
                float3 _19627;
                _19627 = float3(0.0);
                float3 _20525;
                for (int _19626 = 0; _19626 < _353._m27; _19627 = _20525, _19626++)
                {
                    float _9096 = dot(_353._m29[_19626]._m0.xyz, _9083);
                    float _19707;
                    if (_9080)
                    {
                        _19707 = fast::max(0.0, _9096);
                    }
                    else
                    {
                        _19707 = abs(_9096);
                    }
                    if (_19707 <= 0.0)
                    {
                        _20525 = _19627;
                        continue;
                    }
                    float _19709;
                    if (_353._m29[_19626]._m5 > 0.0)
                    {
                        _19709 = mix(1.0, _1641.sample(_1641Smplr, (((_3988._m0.xy + (_353._m41.xy * (_353._m41.z - _3988._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19626]._m5 * fast::clamp(1.0 - ((_3988._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19709 = 1.0;
                    }
                    float _19722;
                    if (_19709 > 0.0)
                    {
                        float _19712;
                        do
                        {
                            int _9212 = _353._m29[_19626]._m3 - 1;
                            if (_9212 < 0)
                            {
                                _19712 = 1.0;
                                break;
                            }
                            float4 _9293 = _353._m29[_19626]._m7[_9212] * float4(_3988._m0 + (_9083 * _353._m29[_19626]._m2[_9212 / 4][spvSMod(_9212, 4)]), 1.0);
                            float _9296 = _9293.x * 0.5;
                            float _9297 = _9296 + 0.5;
                            float _9300 = _9293.y * 0.5;
                            float _9301 = 0.5 - _9300;
                            float _9303 = _9293.z;
                            float _9321 = fast::min(fast::min(_9297, _9301), fast::min(0.5 - _9296, _9300 + 0.5)) - ((float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9321, 0.0) || _9321 < 0.0))
                            {
                                _19712 = 1.0;
                                break;
                            }
                            float4 _9248 = float4(_9297, _9301, float(_353._m29[_19626]._m4 + _9212), _9303);
                            float _9250 = _1757.sample_compare(_1757Smplr, _9248.xy, uint(rint(_9248.z)), _9303);
                            float _19711;
                            if (_353._m29[_19626]._m6 > 0.0)
                            {
                                _19711 = mix(1.0, _9250, fast::clamp(_9321 / _353._m29[_19626]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19711 = _9250;
                            }
                            _19712 = _19711;
                            break;
                        } while(false);
                        _19722 = _19709 * _19712;
                    }
                    else
                    {
                        _19722 = _19709;
                    }
                    float3 _9343 = (_353._m29[_19626]._m1.xyz * _353._m29[_19626]._m1.w) * _353._m13;
                    _20525 = _19627 + ((powr(fast::max(mix(float3(dot(_9343, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9343, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19707) * _19722);
                }
                _19641 = mix(_19624, _3988._m9, _5076);
                _19640 = mix(_19625, _3988._m10 + _19627, _5076);
                _19639 = _19630 * (1.0 - _5038);
            }
            else
            {
                _19641 = _19624;
                _19640 = _19625;
                _19639 = _19630;
            }
            float4 _4078 = out.m_3922;
            float3 _9377 = powr(fast::max((powr(fast::max(_4078.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19641 + _19640)) + _19639, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3922.x = _9377.x;
            out.m_3922.y = _9377.y;
            out.m_3922.z = _9377.z;
            if ((_1054._m7 & 65536) != int(0u))
            {
                float4 _9382 = _1462.sample(_1462Smplr, _3988._m7);
                float3 _19692;
                do
                {
                    float _9411 = 1.0 - _5038;
                    if (_9411 <= 0.0)
                    {
                        _19692 = out.m_3922.xyz;
                        break;
                    }
                    float3 _9422 = float3(_18403, 2.0);
                    float4 _9423 = _1030.sample(_1030Smplr, _9422.xy, uint(rint(_9422.z)));
                    float3x3 _9435 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz));
                    float3 _9442 = _9435 * reflect(-_3993, _19649);
                    float _9508 = _9442.z;
                    float _9534 = fast::max(dot(_9442, _353._m31.xyz), 0.0);
                    float _9538 = 1.0 - abs(_9508);
                    float _19689;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _19689 = 0.0;
                            break;
                        }
                        float3 _9593 = fast::normalize(_9442);
                        float _9595 = _9593.z;
                        float _19688;
                        if (_9595 > 0.0)
                        {
                            float3 _9659 = -(_9435 * _353._m2[3].xyz);
                            float _9599 = _9659.z;
                            _19688 = fast::clamp((fast::max(_353._m35 - _9599, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_9599, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_9595 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19688 = 1.0;
                        }
                        _19689 = ((_353._m6.w * _353._m34) * (1.0 - smoothstep(0.0, _353._m7.z, _9595))) * mix(_19688, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _19691;
                    _19691 = float3(0.0);
                    for (int _19690 = 0; _19690 < _353._m27; )
                    {
                        float3 _9723 = (_353._m29[_19690]._m1.xyz * _353._m29[_19690]._m1.w) * _353._m13;
                        _19691 += (powr(fast::max(mix(float3(dot(_9723, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9723, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_19690]._m0.z, 0.0));
                        _19690++;
                        continue;
                    }
                    float3 _9459 = mix(_19691 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_925.sample(_925Smplr, float3(-_9442.x, _9442.y, _9508), level(fast::clamp(7.0 - log2(_19645.w + 1.0), 0.0, 6.0))).xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_9534 * _9534) * _9534) * _9534) * _9538) * _9538) + (0.5 * powr(_9534, 64.0)))), _353._m6.xyz, float3(fast::max(_19689, _353._m6.w * _353._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9508)));
                    float _9744 = 1.0 - fast::clamp(dot(_19649, _3993), 0.0, 1.0);
                    float _9747 = _9744 * _9744;
                    _19692 = powr(fast::max(powr(fast::max(out.m_3922.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_19645.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_19645.x, fast::max(_19645.y, _19645.z)), 0.0, 1.0)) - _19645.xyz) * ((_9747 * _9747) * _9744))) * mix(float3(dot(_9459, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9459, float3(0.1500000059604644775390625))) * powr(_9423.w, 4.0)) * (1.0 - (_9382.x * _353._m16))) * _9411), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3922.x = _19692.x;
                out.m_3922.y = _19692.y;
                out.m_3922.z = _19692.z;
            }
            float _9788 = _353._m6.w * _353._m34;
            float3 _9862 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
            float3 _9863 = -_9862;
            float _9815 = _9863.z;
            float _9819 = fast::min(_9815, _3988._m0.z);
            float _9823 = fast::max(_9815, _3988._m0.z);
            float _9826 = _9823 - _9819;
            float _19698;
            if (_9826 > 1.0)
            {
                _19698 = ((fast::min(_9823, _353._m35) - fast::min(_9819, _353._m35)) + (_353._m37 * (exp((-fast::max(fast::max(_9819, _353._m35) - _353._m35, 0.0)) / _353._m37) - exp((-fast::max(fast::max(_9823, _353._m35) - _353._m35, 0.0)) / _353._m37)))) / _9826;
            }
            else
            {
                _19698 = exp((-fast::max((0.5 * (_9819 + _9823)) - _353._m35, 0.0)) / _353._m37);
            }
            float4 _4123 = out.m_3922;
            float3 _4130 = mix(_4123.xyz, _353._m6.xyz, float3(_9788 * smoothstep(_353._m7.x, fast::max(_353._m7.y, _353._m7.x + 1.0), _3998 * mix(_19698, 1.0, _353._m36))));
            out.m_3922.x = _4130.x;
            out.m_3922.y = _4130.y;
            out.m_3922.z = _4130.z;
            float _19703;
            do
            {
                if (_353._m6.w <= 0.0)
                {
                    _19703 = 0.0;
                    break;
                }
                float _19699;
                do
                {
                    if (_353._m28.y <= 0.0)
                    {
                        _19699 = 0.0;
                        break;
                    }
                    _19699 = smoothstep(_353._m28.x, fast::max(_353._m28.y, _353._m28.x + 1.0), distance(_9863, _3988._m0));
                    break;
                } while(false);
                float _19702;
                do
                {
                    if (_353._m7.w <= 0.0)
                    {
                        _19702 = 0.0;
                        break;
                    }
                    float _19701;
                    _19701 = 0.0;
                    for (int _19700 = 0; _19700 < 16; )
                    {
                        float2 _10030 = mix(_9863.xy, _3988._m0.xy, float2((float(_19700) + 0.5) * 0.0625));
                        float2 _10041 = fast::min(_10030 - _353._m8.xy, _353._m8.zw - _10030);
                        _19701 += (1.0 - smoothstep(0.0, _353._m7.w, fast::min(_10041.x, _10041.y)));
                        _19700++;
                        continue;
                    }
                    _19702 = 1.0 - exp(-(((_19701 * 0.375) * distance(_9863.xy, _3988._m0.xy)) / _353._m7.w));
                    break;
                } while(false);
                _19703 = _353._m6.w * fast::max(_19699, _19702);
                break;
            } while(false);
            if (_19703 > 0.0)
            {
                float4 _4146 = out.m_3922;
                float3 _10081 = fast::normalize(_3988._m0 + _9862);
                float4 _10115 = _925.sample(_925Smplr, float3(-_10081.x, _10081.yz));
                float _10138 = fast::max(dot(_10081, _353._m31.xyz), 0.0);
                float _10142 = 1.0 - abs(_10081.z);
                float _19705;
                do
                {
                    if (_353._m7.z <= 0.0)
                    {
                        _19705 = 0.0;
                        break;
                    }
                    float3 _10197 = fast::normalize(_10081);
                    float _10199 = _10197.z;
                    float _19704;
                    if (_10199 > 0.0)
                    {
                        _19704 = fast::clamp((fast::max(_353._m35 - _9815, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_9815, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_10199 * _353._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19704 = 1.0;
                    }
                    _19705 = (_9788 * (1.0 - smoothstep(0.0, _353._m7.z, _10199))) * mix(_19704, 1.0, _353._m36);
                    break;
                } while(false);
                float3 _4154 = mix(_4146.xyz, mix((_10115.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_10138 * _10138) * _10138) * _10138) * _10142) * _10142) + (0.5 * powr(_10138, 64.0)))), _353._m6.xyz, float3(fast::max(_19705, _353._m6.w * _353._m30.w))), float3(_19703));
                out.m_3922.x = _4154.x;
                out.m_3922.y = _4154.y;
                out.m_3922.z = _4154.z;
            }
        }
        else
        {
            bool _4167 = (_1054._m13 & 6291456) != 0;
            bool _4173;
            if (_4167)
            {
                _4173 = _3121._m2 >= 0;
            }
            else
            {
                _4173 = _4167;
            }
            bool _4181;
            if (_4173)
            {
                _4181 = _3121._m3 != 0;
            }
            else
            {
                _4181 = _4173;
            }
            float2 _18406;
            if (_4173)
            {
                _18406 = gl_FragCoord.xy / float2(_353._m0.zw);
            }
            else
            {
                _18406 = _18403;
            }
            float2 _18413;
            if (_4181)
            {
                float2 _18010 = _18406;
                _18010.x = 1.0 - _18406.x;
                _18413 = _18010;
            }
            else
            {
                _18413 = _18406;
            }
            bool _4213;
            if (_4173)
            {
                _4213 = (_1054._m13 & 16384) == 16384;
            }
            else
            {
                _4213 = _4173;
            }
            float2 _18414;
            if (_4213)
            {
                float3 _4219 = fast::normalize(_3988._m3);
                float3 _10284 = float3(_18403, 1.0);
                float4 _10285 = _1030.sample(_1030Smplr, _10284.xy, uint(rint(_10284.z)));
                float2 _4251 = (fast::normalize(float3x3(_3988._m4, _3988._m5, _4219) * (((_10285.xyz * 2.0) - float3(1.0)) * float3(_1054._m9, _1054._m9, 1.0))) - _4219).xy * _1054._m22;
                float _4254 = -_4251.y;
                float2 _18013 = _4251;
                _18013.y = _4254;
                float2 _18410;
                if (_4181)
                {
                    _18410 = float2(-_4251.x, _4254);
                }
                else
                {
                    _18410 = _18013;
                }
                _18414 = _18413 + _18410;
            }
            else
            {
                _18414 = _18413;
            }
            float2 _18419;
            if ((_1054._m13 & 32768) == 32768)
            {
                float4 _4297 = _4284.sample(_4284Smplr, (select(_18414, _3988._m6, bool2(_4173)) + float2((float(_353._m11) * _1054._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4303 = (_4297.xy - float2(0.5)) * _1054._m6.y;
                float2 _18420;
                if (_4173)
                {
                    float2 _4310 = dfdx(_3988._m6);
                    float2 _4314 = dfdy(_3988._m6);
                    float _4317 = _4310.x;
                    float _4319 = _4314.y;
                    float _4322 = _4314.x;
                    float _4324 = _4310.y;
                    float _4326 = (_4317 * _4319) - (_4322 * _4324);
                    float2 _18421;
                    if (abs(_4326) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4337 = _4303.x;
                        float _4342 = _4303.y;
                        float2 _4359 = float2((_4319 * _4337) - (_4322 * _4342), (_4317 * _4342) - (_4324 * _4337)) / float2(_4326);
                        float2 _18417;
                        if (_4181)
                        {
                            float2 _18031 = _4359;
                            _18031.x = -_4359.x;
                            _18417 = _18031;
                        }
                        else
                        {
                            _18417 = _4359;
                        }
                        _18421 = _18414 + (_18417 / float2(_353._m0.zw));
                    }
                    else
                    {
                        _18421 = _18414;
                    }
                    _18420 = _18421;
                }
                else
                {
                    _18420 = _18414 + _4303;
                }
                _18419 = _18420;
            }
            else
            {
                _18419 = _18414;
            }
            float4 _18425;
            if (_4173)
            {
                float3 _4389 = float3(_18419, float(_3121._m2));
                _18425 = float4(_3969.sample(_3969Smplr, _4389.xy, uint(rint(_4389.z))).xyz, 1.0);
            }
            else
            {
                float4 _18426;
                if ((_1054._m13 & 33554432) == 33554432)
                {
                    float3 _10355 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
                    float3 _10356 = -_10355;
                    float3 _10311 = fast::normalize(_3988._m0 + _10355);
                    float3 _10316 = faceforward(fast::normalize(_3988._m1), _10311, _3988._m1);
                    float _10321 = fast::clamp(1.0 + dot(_10316, _10311), 0.0, 1.0);
                    float3 _10324 = reflect(_10311, _10316);
                    float4 _10372 = _925.sample(_925Smplr, float3(-_10324.x, _10324.yz));
                    float _10395 = fast::max(dot(_10324, _353._m31.xyz), 0.0);
                    float _10399 = 1.0 - abs(_10324.z);
                    float _18424;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _18424 = 0.0;
                            break;
                        }
                        float3 _10454 = fast::normalize(_10324);
                        float _10456 = _10454.z;
                        float _18423;
                        if (_10456 > 0.0)
                        {
                            float _10460 = _10356.z;
                            _18423 = fast::clamp((fast::max(_353._m35 - _10460, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_10460, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_10456 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18423 = 1.0;
                        }
                        _18424 = ((_353._m6.w * _353._m34) * (1.0 - smoothstep(0.0, _353._m7.z, _10456))) * mix(_18423, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _10383 = mix((_10372.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_10395 * _10395) * _10395) * _10395) * _10399) * _10399) + (0.5 * powr(_10395, 64.0)))), _353._m6.xyz, float3(fast::max(_18424, _353._m6.w * _353._m30.w)));
                    _18426 = float4(_10383, mix(0.07999999821186065673828125, 1.0, (((_10321 * _10321) * _10321) * _10321) * _10321));
                }
                else
                {
                    float4 _18422;
                    do
                    {
                        if ((_1054._m13 & 2048) == 2048)
                        {
                            _18422 = mix(_1178.sample(_1178Smplr, _18419), _1182.sample(_1182Smplr, _18419), float4(_1054._m20));
                            break;
                        }
                        _18422 = _1178.sample(_1178Smplr, _18419);
                        break;
                    } while(false);
                    _18426 = _18422;
                }
                _18425 = _18426;
            }
            float4 _4422 = _18425 * _3988._m8;
            float4 _18429;
            if (_353._m26 == 2)
            {
                float3 _18427;
                do
                {
                    int3 _10618 = clamp(int3(floor(((_3988._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _10645 = (((((_10618.z * int(_353._m5._m3.y)) + _10618.y) * int(_353._m5._m3.x)) + _10618.x) * 2) + 1;
                    if (_1373._m0[_10645] < 3)
                    {
                        _18427 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1373._m0[_10645] < 6)
                        {
                            _18427 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1373._m0[_10645] < 9)
                            {
                                _18427 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18427 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10567 = _18427 * (0.5 + dot(_4422.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18043 = _4422;
                _18043.x = _10567.x;
                _18043.y = _10567.y;
                _18043.z = _10567.z;
                _18429 = _18043;
            }
            else
            {
                _18429 = _4422;
            }
            out.m_3922 = _18429;
            if ((_1054._m13 & 65536) == 65536)
            {
                float _10664 = _3998 - _353._m17;
                float _10666 = fast::clamp(_10664 * 0.0078125, 0.0, 1.0);
                float3 _18782;
                float3 _18783;
                float3 _18788;
                if (_10666 < 1.0)
                {
                    float4 _18710;
                    float3 _18711;
                    if ((_1054._m13 & 131072) == 131072)
                    {
                        float _10743 = powr(1.0 + _1054._m10, 4.0);
                        _18711 = fast::normalize(_3988._m3);
                        _18710 = float4(_18429.xyz * powr(8.0 / (_10743 + 2.0), 0.4545454680919647216796875), _10743);
                    }
                    else
                    {
                        float3 _10805 = float3(_18403, 1.0);
                        float3 _10816 = float3(_1054._m9, _1054._m9, 1.0);
                        float3 _10839 = float3(_18403, 2.0);
                        float4 _10840 = _1030.sample(_1030Smplr, _10839.xy, uint(rint(_10839.z)));
                        float2 _10861;
                        _10861.x = _1030.calculate_clamped_lod(_1030Smplr, _18403);
                        _10861.y = _1030.calculate_unclamped_lod(_1030Smplr, _18403);
                        float _10883 = powr(1.0 + (_1054._m10 * _10840.w), 4.0);
                        _18711 = fast::normalize(float3x3(_3988._m4, _3988._m5, _3988._m3) * (((_1030.sample(_1030Smplr, _10805.xy, uint(rint(_10805.z))).xyz * 2.0) - float3(1.0)) * _10816));
                        _18710 = float4(_10840.xyz, _10883 * fast::min(1.0 / (1.0 + (_10883 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _10805.xy, uint(rint(_10805.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10816), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10883 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _10805.xy, uint(rint(_10805.z)), level(fast::max(1.0, _10861.x))).xyz * 2.0) - float3(1.0)) * _10816), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10939 = powr(fast::max(_18710.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _10792 = _10939.x;
                    float4 _18050;
                    _18050.x = _10792;
                    float _10794 = _10939.y;
                    _18050.y = _10794;
                    float _10796 = _10939.z;
                    _18050.z = _10796;
                    float _10947 = fract(sin(dot(_3988._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10678 = sin(_10947);
                    float _10680 = cos(_10947);
                    float3 _11062 = fast::normalize(_3988._m1);
                    float _11083 = 0.5 * _11062.z;
                    float4 _11121 = _1462.sample(_1462Smplr, _3988._m7);
                    float4 _11128 = _1462.sample(_1462Smplr, _3988._m7);
                    float _11093 = fast::max(0.25, _11121.y) * (1.0 - (_11128.x * _353._m16));
                    float3 _18713;
                    _18713 = float3(0.0);
                    for (int _18712 = 0; _18712 < _353._m27; )
                    {
                        float3 _11181 = (_353._m29[_18712]._m1.xyz * _353._m29[_18712]._m1.w) * _353._m13;
                        _18713 += (powr(fast::max(mix(float3(dot(_11181, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11181, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_18712]._m0.z, 0.0));
                        _18712++;
                        continue;
                    }
                    float3 _11116 = (powr(fast::max((powr(float3(2.0) + _925.sample(_925Smplr, _11062, level(6.0)).xyz, float3(2.0)) * float3(_353._m12)) * _11093, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _11083)) + (((_18713 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_11093), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _11083));
                    float3 _18725;
                    float3 _18728;
                    if (_353._m23 == 0)
                    {
                        int3 _11222 = clamp(int3(floor(((_3988._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                        int _11243 = ((((_11222.z * int(_353._m5._m3.y)) + _11222.y) * int(_353._m5._m3.x)) + _11222.x) * 2;
                        int _11249 = _11243 + 1;
                        float3 _18726;
                        float3 _18729;
                        _18729 = float3(0.0);
                        _18726 = float3(0.0);
                        float3 _19471;
                        float3 _19472;
                        for (int _18714 = 0; _18714 < _1373._m0[_11249]; _18729 = _19472, _18726 = _19471, _18714++)
                        {
                            int _10992 = _1373._m0[_11243] + _18714;
                            do
                            {
                                float3 _11289 = _3084._m1[_1390._m0[_10992]]._m0.xyz - _3988._m0;
                                float _11298 = fast::clamp(1.0 - (length(_11289) / _3084._m1[_1390._m0[_10992]]._m0.w), 0.0, 1.0);
                                if (_11298 <= 0.0)
                                {
                                    _19472 = _18729;
                                    _19471 = _18726;
                                    break;
                                }
                                float3 _11312 = fast::normalize(_353._m2 * float4(_11289, 0.0)).xyz;
                                bool _11323 = _1054._m13 != 0;
                                float _11327 = dot(_11312, _18711);
                                float _19287;
                                if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _11323)
                                {
                                    _19287 = abs(_11327);
                                }
                                else
                                {
                                    _19287 = fast::max(0.0, _11327);
                                }
                                if ((_11298 * _19287) <= 0.0)
                                {
                                    _19472 = _18729;
                                    _19471 = _18726;
                                    break;
                                }
                                float3 _11419 = (_3084._m1[_1390._m0[_10992]]._m1.xyz * _3084._m1[_1390._m0[_10992]]._m1.w) * _353._m13;
                                float3 _11432 = powr(fast::max(mix(float3(dot(_11419, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11419, float3(_353._m14)) * _11298, float3(0.0)), float3(2.2000000476837158203125));
                                float _19345;
                                do
                                {
                                    if (_3084._m1[_1390._m0[_10992]]._m2.x < 0.0)
                                    {
                                        _19345 = 1.0;
                                        break;
                                    }
                                    float2 _11495 = float2(int2(_2199.get_width(), _2199.get_height()));
                                    float2 _11502 = _3084._m1[_1390._m0[_10992]]._m2 / _11495;
                                    float3 _11512 = _3988._m0 - _3084._m1[_1390._m0[_10992]]._m0.xyz;
                                    float _11524 = ((_3084._m1[_1390._m0[_10992]]._m0.w * 3.0) * (length(_11512) / _3084._m1[_1390._m0[_10992]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11546 = (_3988._m0 + ((_3988._m1 * _11524) * (1.0 - fast::max(dot(_3988._m1, fast::normalize(-_11512)), 0.0)))) - _3084._m1[_1390._m0[_10992]]._m0.xyz;
                                    float _11552 = length(_11546) / _3084._m1[_1390._m0[_10992]]._m0.w;
                                    float3 _11683 = abs(_11546);
                                    float _11685 = _11683.x;
                                    float _11687 = _11683.y;
                                    bool _11688 = _11685 >= _11687;
                                    bool _11696;
                                    if (_11688)
                                    {
                                        _11696 = _11685 >= _11683.z;
                                    }
                                    else
                                    {
                                        _11696 = _11688;
                                    }
                                    int _19290;
                                    if (_11696)
                                    {
                                        _19290 = (_11546.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11722 = _11687 >= _11685;
                                        bool _11730;
                                        if (_11722)
                                        {
                                            _11730 = _11687 >= _11683.z;
                                        }
                                        else
                                        {
                                            _11730 = _11722;
                                        }
                                        int _19292;
                                        if (_11730)
                                        {
                                            _19292 = (_11546.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19292 = (_11546.z > 0.0) ? 4 : 5;
                                        }
                                        _19290 = _19292;
                                    }
                                    float3 _19295;
                                    float3 _19300;
                                    if (_19290 == 0)
                                    {
                                        _19300 = float3(0.0, -1.0, 0.0);
                                        _19295 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19296;
                                        float3 _19301;
                                        if (_19290 == 1)
                                        {
                                            _19301 = float3(0.0, -1.0, 0.0);
                                            _19296 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19297;
                                            float3 _19302;
                                            if (_19290 == 2)
                                            {
                                                _19302 = float3(0.0, 0.0, 1.0);
                                                _19297 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11794 = _19290 == 3;
                                                float3 _19298;
                                                if (_11794)
                                                {
                                                    _19298 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19298 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19290 == 4));
                                                }
                                                _19302 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11794));
                                                _19297 = _19298;
                                            }
                                            _19301 = _19302;
                                            _19296 = _19297;
                                        }
                                        _19300 = _19301;
                                        _19295 = _19296;
                                    }
                                    float2 _11564 = float2(0.5) / _11495;
                                    float2 _11567 = _11502 + _11564;
                                    float2 _11573 = (_11502 + float2(0.03125)) - _11564;
                                    float _11580 = _11298 * fast::clamp(1.0 - (_3998 * 0.00048828125), 0.0, 1.0);
                                    int _19305;
                                    if (_11580 > 0.300000011920928955078125)
                                    {
                                        _19305 = 1;
                                    }
                                    else
                                    {
                                        _19305 = (_11580 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11593 = max(1, (_353._m18 / _19305));
                                    float _19307;
                                    _19307 = 0.0;
                                    float _11667;
                                    for (int _19306 = 0; _19306 < _11593; _19307 = _11667, _19306++)
                                    {
                                        float3 _11639 = _11546 + (((_19295 * ((_10680 * _2466[_19306].x) - (_10678 * _2466[_19306].y))) - (_19300 * ((_10678 * _2466[_19306].x) + (_10680 * _2466[_19306].y)))) * _11524);
                                        float3 _11811 = abs(_11639);
                                        float _11813 = _11811.x;
                                        float _11815 = _11811.y;
                                        bool _11816 = _11813 >= _11815;
                                        bool _11824;
                                        if (_11816)
                                        {
                                            _11824 = _11813 >= _11811.z;
                                        }
                                        else
                                        {
                                            _11824 = _11816;
                                        }
                                        float _19308;
                                        float _19313;
                                        float _19318;
                                        int _19323;
                                        if (_11824)
                                        {
                                            bool _11830 = _11639.x > 0.0;
                                            float _19309;
                                            if (_11830)
                                            {
                                                _19309 = -_11639.z;
                                            }
                                            else
                                            {
                                                _19309 = _11639.z;
                                            }
                                            _19323 = _11830 ? 0 : 1;
                                            _19318 = _11813;
                                            _19313 = -_11639.y;
                                            _19308 = _19309;
                                        }
                                        else
                                        {
                                            bool _11850 = _11815 >= _11813;
                                            bool _11858;
                                            if (_11850)
                                            {
                                                _11858 = _11815 >= _11811.z;
                                            }
                                            else
                                            {
                                                _11858 = _11850;
                                            }
                                            float _19310;
                                            float _19315;
                                            float _19320;
                                            int _19325;
                                            if (_11858)
                                            {
                                                bool _11864 = _11639.y > 0.0;
                                                float _19316;
                                                if (_11864)
                                                {
                                                    _19316 = _11639.z;
                                                }
                                                else
                                                {
                                                    _19316 = -_11639.z;
                                                }
                                                _19325 = _11864 ? 2 : 3;
                                                _19320 = _11815;
                                                _19315 = _19316;
                                                _19310 = _11639.x;
                                            }
                                            else
                                            {
                                                bool _11882 = _11639.z > 0.0;
                                                float _19312;
                                                if (_11882)
                                                {
                                                    _19312 = _11639.x;
                                                }
                                                else
                                                {
                                                    _19312 = -_11639.x;
                                                }
                                                _19325 = _11882 ? 4 : 5;
                                                _19320 = _11811.z;
                                                _19315 = -_11639.y;
                                                _19310 = _19312;
                                            }
                                            _19323 = _19325;
                                            _19318 = _19320;
                                            _19313 = _19315;
                                            _19308 = _19310;
                                        }
                                        float2 _11907 = (float2(_19308, _19313) / float2(2.0 * _19318)) + float2(0.5);
                                        _11907.y = 1.0 - _11907.y;
                                        float3 _11663 = float3(fast::clamp(_11502 + (_11907 * float2(0.03125)), _11567, _11573), _11552);
                                        float _19328;
                                        do
                                        {
                                            if (_19323 == 0)
                                            {
                                                _19328 = _2199.sample_compare(_2199Smplr, _11663.xy, _11552);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19323 == 1)
                                                {
                                                    _19328 = _2210.sample_compare(_2210Smplr, _11663.xy, _11552);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19323 == 2)
                                                    {
                                                        _19328 = _2221.sample_compare(_2221Smplr, _11663.xy, _11552);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19323 == 3)
                                                        {
                                                            _19328 = _2232.sample_compare(_2232Smplr, _11663.xy, _11552);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19323 == 4)
                                                            {
                                                                _19328 = _2243.sample_compare(_2243Smplr, _11663.xy, _11552);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19328 = _2250.sample_compare(_2250Smplr, _11663.xy, _11552);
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
                                        _11667 = _19307 + _19328;
                                    }
                                    _19345 = _19307 / float(_11593);
                                    break;
                                } while(false);
                                if (_19345 <= 0.0)
                                {
                                    _19472 = _18729;
                                    _19471 = _18726;
                                    break;
                                }
                                bool _11360 = !_11323;
                                bool _11366;
                                if (_11360)
                                {
                                    _11366 = _353._m19 != 0;
                                }
                                else
                                {
                                    _11366 = _11360;
                                }
                                float _19458;
                                if (_11366)
                                {
                                    float _19425;
                                    do
                                    {
                                        float3 _12001 = fast::normalize(float3(dot(_11312, _3988._m4), dot(_11312, _3988._m5), dot(_11312, _3988._m3)));
                                        float2 _12014 = ((_12001.xy / float2(fast::max(_12001.z, 0.100000001490116119384765625))) * _4659) * _4659;
                                        float _12020 = length(_12014) / exp2(_4005.y);
                                        float _12122 = fast::clamp((_12020 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12122 <= 0.0)
                                        {
                                            _19425 = 1.0;
                                            break;
                                        }
                                        float3 _12129 = float3(_18403, 1.0);
                                        float4 _12131 = _1030.sample(_1030Smplr, _12129.xy, uint(rint(_12129.z)), level(_4005.y));
                                        float _12132 = _12131.w;
                                        float _12033 = 1.0 - _12132;
                                        float _12036 = _12122 * _12033;
                                        float _12053 = fast::clamp(ceil(((_12020 * _12036) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                        float3 _12070 = float3((_12014 * _12036) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _12033) / float3(_12053);
                                        float _19420;
                                        float3 _19423;
                                        _19423 = float3(_18403, _12132);
                                        _19420 = 0.0;
                                        int _19419 = 0;
                                        for (;;)
                                        {
                                            bool _12082 = _19419 < int(_12053);
                                            bool _12088;
                                            if (_12082)
                                            {
                                                _12088 = (_19420 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12088 = _12082;
                                            }
                                            if (_12088)
                                            {
                                                float3 _12092 = _19423 + _12070;
                                                float3 _12139 = float3(_12092.xy, 1.0);
                                                _19423 = _12092;
                                                _19420 = fast::max(_19420, _1030.sample(_1030Smplr, _12139.xy, uint(rint(_12139.z)), level(_4005.y)).w - _12092.z);
                                                _19419++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19425 = fast::clamp(1.0 - (_19420 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11373 = _19345 * _19425;
                                    if (_11373 <= 0.0)
                                    {
                                        _19472 = _18729;
                                        _19471 = _18726;
                                        break;
                                    }
                                    _19458 = _11373;
                                }
                                else
                                {
                                    _19458 = _19345;
                                }
                                float3 _12161 = fast::normalize(_11312 + _3993);
                                float _12166 = fast::max(0.0, dot(_12161, _3993));
                                float _12203 = 1.0 - fast::clamp(_12166, 0.0, 1.0);
                                float _12206 = _12203 * _12203;
                                _19472 = _18729 + ((_11432 * _19287) * _19458);
                                _19471 = _18726 + (((_11432 * _19458) * (_18050.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10792, fast::max(_10794, _10796)), 0.0, 1.0)) - _18050.xyz) * ((_12206 * _12206) * _12203)))) * (((((_18710.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_12161, _18711)), _18710.w)) / fast::max(_12166 * _12166, 0.0199999995529651641845703125)) * fast::max(0.0, _11327)));
                                break;
                            } while(false);
                        }
                        _18728 = _18729;
                        _18725 = _18726;
                    }
                    else
                    {
                        _18728 = float3(0.0);
                        _18725 = float3(0.0);
                    }
                    float3 _18724;
                    float3 _18727;
                    _18727 = _18728;
                    _18724 = _18725;
                    spvUnsafeArray<uint4, 4> _10960;
                    float3 _20329;
                    float3 _20330;
                    for (int _18715 = 0; _18715 < _3114._m0; _18727 = _20330, _18724 = _20329, _18715++)
                    {
                        _10960[0] = _3121._m1[0u];
                        _10960[1] = _3121._m1[1u];
                        _10960[2] = _3121._m1[2u];
                        _10960[3] = _3121._m1[3u];
                        if ((_10960[_18715 >> 7][(_18715 >> 5) & 3] & (1u << uint(_18715 & 31))) != 0u)
                        {
                            float3 _19254;
                            float3 _19255;
                            do
                            {
                                float3 _12275 = _3114._m1[_18715]._m0.xyz - _3988._m0;
                                float _12284 = fast::clamp(1.0 - (length(_12275) / _3114._m1[_18715]._m0.w), 0.0, 1.0);
                                if (_12284 <= 0.0)
                                {
                                    _19255 = _18727;
                                    _19254 = _18724;
                                    break;
                                }
                                float3 _12298 = fast::normalize(_353._m2 * float4(_12275, 0.0)).xyz;
                                bool _12309 = _1054._m13 != 0;
                                float _12313 = dot(_12298, _18711);
                                float _19070;
                                if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _12309)
                                {
                                    _19070 = abs(_12313);
                                }
                                else
                                {
                                    _19070 = fast::max(0.0, _12313);
                                }
                                if ((_12284 * _19070) <= 0.0)
                                {
                                    _19255 = _18727;
                                    _19254 = _18724;
                                    break;
                                }
                                float3 _12405 = (_3114._m1[_18715]._m1.xyz * _3114._m1[_18715]._m1.w) * _353._m13;
                                float3 _12418 = powr(fast::max(mix(float3(dot(_12405, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12405, float3(_353._m14)) * _12284, float3(0.0)), float3(2.2000000476837158203125));
                                float _19128;
                                do
                                {
                                    if (_3114._m1[_18715]._m2.x < 0.0)
                                    {
                                        _19128 = 1.0;
                                        break;
                                    }
                                    float2 _12481 = float2(int2(_2199.get_width(), _2199.get_height()));
                                    float2 _12488 = _3114._m1[_18715]._m2 / _12481;
                                    float3 _12498 = _3988._m0 - _3114._m1[_18715]._m0.xyz;
                                    float _12510 = ((_3114._m1[_18715]._m0.w * 3.0) * (length(_12498) / _3114._m1[_18715]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12532 = (_3988._m0 + ((_3988._m1 * _12510) * (1.0 - fast::max(dot(_3988._m1, fast::normalize(-_12498)), 0.0)))) - _3114._m1[_18715]._m0.xyz;
                                    float _12538 = length(_12532) / _3114._m1[_18715]._m0.w;
                                    float3 _12669 = abs(_12532);
                                    float _12671 = _12669.x;
                                    float _12673 = _12669.y;
                                    bool _12674 = _12671 >= _12673;
                                    bool _12682;
                                    if (_12674)
                                    {
                                        _12682 = _12671 >= _12669.z;
                                    }
                                    else
                                    {
                                        _12682 = _12674;
                                    }
                                    int _19073;
                                    if (_12682)
                                    {
                                        _19073 = (_12532.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12708 = _12673 >= _12671;
                                        bool _12716;
                                        if (_12708)
                                        {
                                            _12716 = _12673 >= _12669.z;
                                        }
                                        else
                                        {
                                            _12716 = _12708;
                                        }
                                        int _19075;
                                        if (_12716)
                                        {
                                            _19075 = (_12532.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19075 = (_12532.z > 0.0) ? 4 : 5;
                                        }
                                        _19073 = _19075;
                                    }
                                    float3 _19078;
                                    float3 _19083;
                                    if (_19073 == 0)
                                    {
                                        _19083 = float3(0.0, -1.0, 0.0);
                                        _19078 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19079;
                                        float3 _19084;
                                        if (_19073 == 1)
                                        {
                                            _19084 = float3(0.0, -1.0, 0.0);
                                            _19079 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19080;
                                            float3 _19085;
                                            if (_19073 == 2)
                                            {
                                                _19085 = float3(0.0, 0.0, 1.0);
                                                _19080 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12780 = _19073 == 3;
                                                float3 _19081;
                                                if (_12780)
                                                {
                                                    _19081 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19081 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19073 == 4));
                                                }
                                                _19085 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12780));
                                                _19080 = _19081;
                                            }
                                            _19084 = _19085;
                                            _19079 = _19080;
                                        }
                                        _19083 = _19084;
                                        _19078 = _19079;
                                    }
                                    float2 _12550 = float2(0.5) / _12481;
                                    float2 _12553 = _12488 + _12550;
                                    float2 _12559 = (_12488 + float2(0.03125)) - _12550;
                                    float _12566 = _12284 * fast::clamp(1.0 - (_3998 * 0.00048828125), 0.0, 1.0);
                                    int _19088;
                                    if (_12566 > 0.300000011920928955078125)
                                    {
                                        _19088 = 1;
                                    }
                                    else
                                    {
                                        _19088 = (_12566 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12579 = max(1, (_353._m18 / _19088));
                                    float _19090;
                                    _19090 = 0.0;
                                    float _12653;
                                    for (int _19089 = 0; _19089 < _12579; _19090 = _12653, _19089++)
                                    {
                                        float3 _12625 = _12532 + (((_19078 * ((_10680 * _2466[_19089].x) - (_10678 * _2466[_19089].y))) - (_19083 * ((_10678 * _2466[_19089].x) + (_10680 * _2466[_19089].y)))) * _12510);
                                        float3 _12797 = abs(_12625);
                                        float _12799 = _12797.x;
                                        float _12801 = _12797.y;
                                        bool _12802 = _12799 >= _12801;
                                        bool _12810;
                                        if (_12802)
                                        {
                                            _12810 = _12799 >= _12797.z;
                                        }
                                        else
                                        {
                                            _12810 = _12802;
                                        }
                                        float _19091;
                                        float _19096;
                                        float _19101;
                                        int _19106;
                                        if (_12810)
                                        {
                                            bool _12816 = _12625.x > 0.0;
                                            float _19092;
                                            if (_12816)
                                            {
                                                _19092 = -_12625.z;
                                            }
                                            else
                                            {
                                                _19092 = _12625.z;
                                            }
                                            _19106 = _12816 ? 0 : 1;
                                            _19101 = _12799;
                                            _19096 = -_12625.y;
                                            _19091 = _19092;
                                        }
                                        else
                                        {
                                            bool _12836 = _12801 >= _12799;
                                            bool _12844;
                                            if (_12836)
                                            {
                                                _12844 = _12801 >= _12797.z;
                                            }
                                            else
                                            {
                                                _12844 = _12836;
                                            }
                                            float _19093;
                                            float _19098;
                                            float _19103;
                                            int _19108;
                                            if (_12844)
                                            {
                                                bool _12850 = _12625.y > 0.0;
                                                float _19099;
                                                if (_12850)
                                                {
                                                    _19099 = _12625.z;
                                                }
                                                else
                                                {
                                                    _19099 = -_12625.z;
                                                }
                                                _19108 = _12850 ? 2 : 3;
                                                _19103 = _12801;
                                                _19098 = _19099;
                                                _19093 = _12625.x;
                                            }
                                            else
                                            {
                                                bool _12868 = _12625.z > 0.0;
                                                float _19095;
                                                if (_12868)
                                                {
                                                    _19095 = _12625.x;
                                                }
                                                else
                                                {
                                                    _19095 = -_12625.x;
                                                }
                                                _19108 = _12868 ? 4 : 5;
                                                _19103 = _12797.z;
                                                _19098 = -_12625.y;
                                                _19093 = _19095;
                                            }
                                            _19106 = _19108;
                                            _19101 = _19103;
                                            _19096 = _19098;
                                            _19091 = _19093;
                                        }
                                        float2 _12893 = (float2(_19091, _19096) / float2(2.0 * _19101)) + float2(0.5);
                                        _12893.y = 1.0 - _12893.y;
                                        float3 _12649 = float3(fast::clamp(_12488 + (_12893 * float2(0.03125)), _12553, _12559), _12538);
                                        float _19111;
                                        do
                                        {
                                            if (_19106 == 0)
                                            {
                                                _19111 = _2199.sample_compare(_2199Smplr, _12649.xy, _12538);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19106 == 1)
                                                {
                                                    _19111 = _2210.sample_compare(_2210Smplr, _12649.xy, _12538);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19106 == 2)
                                                    {
                                                        _19111 = _2221.sample_compare(_2221Smplr, _12649.xy, _12538);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19106 == 3)
                                                        {
                                                            _19111 = _2232.sample_compare(_2232Smplr, _12649.xy, _12538);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19106 == 4)
                                                            {
                                                                _19111 = _2243.sample_compare(_2243Smplr, _12649.xy, _12538);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19111 = _2250.sample_compare(_2250Smplr, _12649.xy, _12538);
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
                                        _12653 = _19090 + _19111;
                                    }
                                    _19128 = _19090 / float(_12579);
                                    break;
                                } while(false);
                                if (_19128 <= 0.0)
                                {
                                    _19255 = _18727;
                                    _19254 = _18724;
                                    break;
                                }
                                bool _12346 = !_12309;
                                bool _12352;
                                if (_12346)
                                {
                                    _12352 = _353._m19 != 0;
                                }
                                else
                                {
                                    _12352 = _12346;
                                }
                                float _19241;
                                if (_12352)
                                {
                                    float _19208;
                                    do
                                    {
                                        float3 _12987 = fast::normalize(float3(dot(_12298, _3988._m4), dot(_12298, _3988._m5), dot(_12298, _3988._m3)));
                                        float2 _13000 = ((_12987.xy / float2(fast::max(_12987.z, 0.100000001490116119384765625))) * _4659) * _4659;
                                        float _13006 = length(_13000) / exp2(_4005.y);
                                        float _13108 = fast::clamp((_13006 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_13108 <= 0.0)
                                        {
                                            _19208 = 1.0;
                                            break;
                                        }
                                        float3 _13115 = float3(_18403, 1.0);
                                        float4 _13117 = _1030.sample(_1030Smplr, _13115.xy, uint(rint(_13115.z)), level(_4005.y));
                                        float _13118 = _13117.w;
                                        float _13019 = 1.0 - _13118;
                                        float _13022 = _13108 * _13019;
                                        float _13039 = fast::clamp(ceil(((_13006 * _13022) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                        float3 _13056 = float3((_13000 * _13022) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _13019) / float3(_13039);
                                        float _19203;
                                        float3 _19206;
                                        _19206 = float3(_18403, _13118);
                                        _19203 = 0.0;
                                        int _19202 = 0;
                                        for (;;)
                                        {
                                            bool _13068 = _19202 < int(_13039);
                                            bool _13074;
                                            if (_13068)
                                            {
                                                _13074 = (_19203 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _13074 = _13068;
                                            }
                                            if (_13074)
                                            {
                                                float3 _13078 = _19206 + _13056;
                                                float3 _13125 = float3(_13078.xy, 1.0);
                                                _19206 = _13078;
                                                _19203 = fast::max(_19203, _1030.sample(_1030Smplr, _13125.xy, uint(rint(_13125.z)), level(_4005.y)).w - _13078.z);
                                                _19202++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19208 = fast::clamp(1.0 - (_19203 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12359 = _19128 * _19208;
                                    if (_12359 <= 0.0)
                                    {
                                        _19255 = _18727;
                                        _19254 = _18724;
                                        break;
                                    }
                                    _19241 = _12359;
                                }
                                else
                                {
                                    _19241 = _19128;
                                }
                                float3 _13147 = fast::normalize(_12298 + _3993);
                                float _13152 = fast::max(0.0, dot(_13147, _3993));
                                float _13189 = 1.0 - fast::clamp(_13152, 0.0, 1.0);
                                float _13192 = _13189 * _13189;
                                _19255 = _18727 + ((_12418 * _19070) * _19241);
                                _19254 = _18724 + (((_12418 * _19241) * (_18050.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10792, fast::max(_10794, _10796)), 0.0, 1.0)) - _18050.xyz) * ((_13192 * _13192) * _13189)))) * (((((_18710.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_13147, _18711)), _18710.w)) / fast::max(_13152 * _13152, 0.0199999995529651641845703125)) * fast::max(0.0, _12313)));
                                break;
                            } while(false);
                            _20330 = _19255;
                            _20329 = _19254;
                        }
                        else
                        {
                            _20330 = _18727;
                            _20329 = _18724;
                        }
                    }
                    float3 _18778;
                    do
                    {
                        float4 _13308 = _1447.sample(_1447Smplr, _3988._m7);
                        float3 _13316 = ((_13308.xyz * 2.0) - float3(1.0)) * _353._m15;
                        float _13234 = length(_13316);
                        if (_13234 == 0.0)
                        {
                            _18778 = _18727;
                            break;
                        }
                        float _13260 = _13234 * ((dot(_3988._m3, fast::normalize(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz) * _13316)) < (-0.25)) ? 0.25 : 1.0);
                        if (_13260 == 0.0)
                        {
                            _18778 = _18727;
                            break;
                        }
                        float3 _13276 = (_3988._m0 * 0.0500000007450580596923828125) + float3(float(_353._m11) * 0.0005000000237487256526947021484375);
                        float3 _13331 = floor(_13276);
                        float3 _13334 = _13276 - _13331;
                        float3 _13342 = (_13334 * _13334) * (float3(3.0) - (_13334 * 2.0));
                        float3 _13416 = fract(_13331 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13425 = _13416 + float3(dot(_13416, _13416.yxz + float3(19.1900005340576171875)));
                        float _13427 = _13425.x;
                        float _13429 = _13425.y;
                        float _13432 = _13425.z;
                        float3 _13459 = fract((_13331 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13468 = _13459 + float3(dot(_13459, _13459.yxz + float3(19.1900005340576171875)));
                        float _13470 = _13468.x;
                        float _13472 = _13468.y;
                        float _13475 = _13468.z;
                        float _13356 = _13342.x;
                        float3 _13502 = fract((_13331 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13511 = _13502 + float3(dot(_13502, _13502.yxz + float3(19.1900005340576171875)));
                        float _13513 = _13511.x;
                        float _13515 = _13511.y;
                        float _13518 = _13511.z;
                        float3 _13545 = fract((_13331 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13554 = _13545 + float3(dot(_13545, _13545.yxz + float3(19.1900005340576171875)));
                        float _13556 = _13554.x;
                        float _13558 = _13554.y;
                        float _13561 = _13554.z;
                        float _13374 = _13342.z;
                        float3 _13588 = fract((_13331 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13597 = _13588 + float3(dot(_13588, _13588.yxz + float3(19.1900005340576171875)));
                        float _13599 = _13597.x;
                        float _13601 = _13597.y;
                        float _13604 = _13597.z;
                        float3 _13631 = fract((_13331 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13640 = _13631 + float3(dot(_13631, _13631.yxz + float3(19.1900005340576171875)));
                        float _13642 = _13640.x;
                        float _13644 = _13640.y;
                        float _13647 = _13640.z;
                        float3 _13674 = fract((_13331 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13683 = _13674 + float3(dot(_13674, _13674.yxz + float3(19.1900005340576171875)));
                        float _13685 = _13683.x;
                        float _13687 = _13683.y;
                        float _13690 = _13683.z;
                        float3 _13717 = fract((_13331 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13726 = _13717 + float3(dot(_13717, _13717.yxz + float3(19.1900005340576171875)));
                        float _13728 = _13726.x;
                        float _13730 = _13726.y;
                        float _13733 = _13726.z;
                        float _13411 = mix(mix(mix(dot(_13334, float3(-1.0) + (fract(float3((_13427 + _13429) * _13432, (_13427 + _13432) * _13429, (_13429 + _13432) * _13427)) * 2.0)), dot(_13334 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13470 + _13472) * _13475, (_13470 + _13475) * _13472, (_13472 + _13475) * _13470)) * 2.0)), _13356), mix(dot(_13334 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13513 + _13515) * _13518, (_13513 + _13518) * _13515, (_13515 + _13518) * _13513)) * 2.0)), dot(_13334 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13556 + _13558) * _13561, (_13556 + _13561) * _13558, (_13558 + _13561) * _13556)) * 2.0)), _13356), _13374), mix(mix(dot(_13334 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13599 + _13601) * _13604, (_13599 + _13604) * _13601, (_13601 + _13604) * _13599)) * 2.0)), dot(_13334 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13642 + _13644) * _13647, (_13642 + _13647) * _13644, (_13644 + _13647) * _13642)) * 2.0)), _13356), mix(dot(_13334 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13685 + _13687) * _13690, (_13685 + _13690) * _13687, (_13687 + _13690) * _13685)) * 2.0)), dot(_13334 - float3(1.0), float3(-1.0) + (fract(float3((_13728 + _13730) * _13733, (_13728 + _13733) * _13730, (_13730 + _13733) * _13728)) * 2.0)), _13356), _13374), _13342.y);
                        _18778 = _18727 + fast::max(float3(0.0), ((_11116 + _18727) * _13260) * fast::clamp(powr(1.019999980926513671875 - abs(_13411), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13783 = (_1054._m7 & 112) != int(0u);
                    bool _13787 = (_1054._m7 & 8) != int(0u);
                    bool _13790 = _1054._m13 != 0;
                    float _13928 = 1.0 - fast::clamp(_10664 * 0.001953125, 0.0, 1.0);
                    float3 _18780;
                    float3 _18781;
                    _18781 = _18778;
                    _18780 = _18724;
                    float3 _20343;
                    float3 _20344;
                    float _20499;
                    float _18928;
                    for (int _18779 = 0; _18779 < _353._m27; _18928 = _20499, _18781 = _20344, _18780 = _20343, _18779++)
                    {
                        float3 _13812 = fast::normalize(_353._m2 * float4(_353._m29[_18779]._m0.xyz, 0.0)).xyz;
                        float _13816 = dot(_13812, _18711);
                        float _18896;
                        if ((_13783 || _13787) || _13790)
                        {
                            _18896 = abs(_13816);
                        }
                        else
                        {
                            _18896 = fast::max(0.0, _13816);
                        }
                        if (_18896 <= 0.0)
                        {
                            _20499 = _18928;
                            _20344 = _18781;
                            _20343 = _18780;
                            continue;
                        }
                        float _18962;
                        if (_353._m29[_18779]._m5 > 0.0)
                        {
                            float _13972 = mix(1.0, _1641.sample(_1641Smplr, (((_3988._m0.xy + (_353._m41.xy * (_353._m41.z - _3988._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_18779]._m5 * fast::clamp(1.0 - ((_3988._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                            if (_13972 <= 0.0)
                            {
                                _20499 = _18928;
                                _20344 = _18781;
                                _20343 = _18780;
                                continue;
                            }
                            _18962 = _13972;
                        }
                        else
                        {
                            _18962 = 1.0;
                        }
                        float _18923;
                        do
                        {
                            if (_353._m29[_18779]._m3 == 0)
                            {
                                _18923 = 1.0;
                                break;
                            }
                            float2 _14024 = float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy);
                            bool _18915;
                            float _18924;
                            int _18899 = 0;
                            for (;;)
                            {
                                if (_18899 < _353._m29[_18779]._m3)
                                {
                                    int _14107 = _18899 / 4;
                                    int _14109 = spvSMod(_18899, 4);
                                    float4 _14125 = _353._m29[_18779]._m7[_18899] * float4(_3988._m0 + (_11062 * _353._m29[_18779]._m2[_14107][_14109]), 1.0);
                                    float _14128 = _14125.x * 0.5;
                                    float _14129 = _14128 + 0.5;
                                    float _14132 = _14125.y * 0.5;
                                    float _14133 = 0.5 - _14132;
                                    float _14135 = _14125.z;
                                    float3 _14136 = float3(_14129, _14133, _14135);
                                    float _14152 = _14024.x * 2.0;
                                    float _14153 = fast::min(fast::min(_14129, _14133), fast::min(0.5 - _14128, _14132 + 0.5)) - _14152;
                                    if ((isunordered(_14153, 0.0) || _14153 < 0.0))
                                    {
                                        _18899++;
                                        continue;
                                    }
                                    float _14201 = float(_353._m29[_18779]._m4 + _18899);
                                    int _18900;
                                    float _18901;
                                    _18901 = 0.0;
                                    _18900 = -1;
                                    float _18922;
                                    for (; _18900 <= 1; _18901 = _18922, _18900++)
                                    {
                                        _18922 = _18901;
                                        for (int _18920 = -1; _18920 <= 1; )
                                        {
                                            float4 _14228 = float4(_14136.xy + (float2(float(_18900), float(_18920)) * _14024), _14201, _14135);
                                            _18922 += _1757.sample_compare(_1757Smplr, _14228.xy, uint(rint(_14228.z)), _14135);
                                            _18920++;
                                            continue;
                                        }
                                    }
                                    float _14242 = _18901 * 0.111111111938953399658203125;
                                    int _14173 = _18899 + 1;
                                    bool _14179 = _353._m29[_18779]._m6 > 0.0;
                                    float _18902;
                                    if ((_14173 == _353._m29[_18779]._m3) && _14179)
                                    {
                                        _18902 = mix(1.0, _14242, fast::clamp(_14153 / _353._m29[_18779]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _18902 = _14242;
                                    }
                                    float _14049 = _14153 * 10.0;
                                    bool _14051 = _14049 < 1.0;
                                    bool _14058;
                                    if (_14051)
                                    {
                                        _14058 = _14173 < _353._m29[_18779]._m3;
                                    }
                                    else
                                    {
                                        _14058 = _14051;
                                    }
                                    float _18912;
                                    if (_14058)
                                    {
                                        float4 _14267 = _353._m29[_18779]._m7[_14173] * float4(_3988._m0 + (_11062 * _353._m29[_18779]._m2[_14173 / 4][spvSMod(_14173, 4)]), 1.0);
                                        float _14270 = _14267.x * 0.5;
                                        float _14271 = _14270 + 0.5;
                                        float _14274 = _14267.y * 0.5;
                                        float _14275 = 0.5 - _14274;
                                        float _14277 = _14267.z;
                                        float3 _14278 = float3(_14271, _14275, _14277);
                                        float _14295 = fast::min(fast::min(_14271, _14275), fast::min(0.5 - _14270, _14274 + 0.5)) - _14152;
                                        float _18913;
                                        if (_14295 >= 0.0)
                                        {
                                            float _14343 = float(_353._m29[_18779]._m4 + _14173);
                                            int _18907;
                                            float _18908;
                                            _18908 = 0.0;
                                            _18907 = -1;
                                            float _18919;
                                            for (; _18907 <= 1; _18908 = _18919, _18907++)
                                            {
                                                _18919 = _18908;
                                                for (int _18917 = -1; _18917 <= 1; )
                                                {
                                                    float4 _14370 = float4(_14278.xy + (float2(float(_18907), float(_18917)) * _14024), _14343, _14277);
                                                    _18919 += _1757.sample_compare(_1757Smplr, _14370.xy, uint(rint(_14370.z)), _14277);
                                                    _18917++;
                                                    continue;
                                                }
                                            }
                                            float _14384 = _18908 * 0.111111111938953399658203125;
                                            float _18909;
                                            if (((_18899 + 2) == _353._m29[_18779]._m3) && _14179)
                                            {
                                                _18909 = mix(1.0, _14384, fast::clamp(_14295 / _353._m29[_18779]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _18909 = _14384;
                                            }
                                            _18913 = mix(_18909, _18902, _14049);
                                        }
                                        else
                                        {
                                            float _18914;
                                            if (_14179)
                                            {
                                                _18914 = mix(1.0, _18902, _14049);
                                            }
                                            else
                                            {
                                                _18914 = _18902;
                                            }
                                            _18913 = _18914;
                                        }
                                        _18912 = _18913;
                                    }
                                    else
                                    {
                                        _18912 = _18902;
                                    }
                                    _18924 = _18912;
                                    _18915 = true;
                                    break;
                                }
                                else
                                {
                                    _18924 = _18928;
                                    _18915 = false;
                                    break;
                                }
                            }
                            if (_18915)
                            {
                                _18923 = _18924;
                                break;
                            }
                            _18923 = 1.0;
                            break;
                        } while(false);
                        float _13858 = _18962 * _18923;
                        if (_13858 <= 0.0)
                        {
                            _20499 = _18923;
                            _20344 = _18781;
                            _20343 = _18780;
                            continue;
                        }
                        bool _13864 = !_13790;
                        bool _13870;
                        if (_13864)
                        {
                            _13870 = _353._m19 != 0;
                        }
                        else
                        {
                            _13870 = _13864;
                        }
                        bool _13876;
                        if (_13870)
                        {
                            _13876 = _4659 != 0.0;
                        }
                        else
                        {
                            _13876 = _13870;
                        }
                        float _19060;
                        if (_13876 && (_13928 > 0.0))
                        {
                            float _19015;
                            do
                            {
                                float3 _14422 = fast::normalize(float3(dot(_13812, _3988._m4), dot(_13812, _3988._m5), dot(_13812, _3988._m3)));
                                float2 _14435 = ((_14422.xy / float2(fast::max(_14422.z, 0.100000001490116119384765625))) * _4659) * _4659;
                                float _14441 = length(_14435) / exp2(_4005.y);
                                float _14543 = fast::clamp((_14441 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14543 <= 0.0)
                                {
                                    _19015 = 1.0;
                                    break;
                                }
                                float3 _14550 = float3(_18403, 1.0);
                                float4 _14552 = _1030.sample(_1030Smplr, _14550.xy, uint(rint(_14550.z)), level(_4005.y));
                                float _14553 = _14552.w;
                                float _14454 = 1.0 - _14553;
                                float _14457 = _14543 * _14454;
                                float _14474 = fast::clamp(ceil(((_14441 * _14457) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                float3 _14491 = float3((_14435 * _14457) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _14454) / float3(_14474);
                                float _19010;
                                float3 _19013;
                                _19013 = float3(_18403, _14553);
                                _19010 = 0.0;
                                int _19009 = 0;
                                for (;;)
                                {
                                    bool _14503 = _19009 < int(_14474);
                                    bool _14509;
                                    if (_14503)
                                    {
                                        _14509 = (_19010 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14509 = _14503;
                                    }
                                    if (_14509)
                                    {
                                        float3 _14513 = _19013 + _14491;
                                        float3 _14560 = float3(_14513.xy, 1.0);
                                        _19013 = _14513;
                                        _19010 = fast::max(_19010, _1030.sample(_1030Smplr, _14560.xy, uint(rint(_14560.z)), level(_4005.y)).w - _14513.z);
                                        _19009++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _19015 = fast::clamp(1.0 - (_19010 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13888 = _13858 * mix(1.0, _19015, _13928);
                            if (_13888 <= 0.0)
                            {
                                _20499 = _18923;
                                _20344 = _18781;
                                _20343 = _18780;
                                continue;
                            }
                            _19060 = _13888;
                        }
                        else
                        {
                            _19060 = _13858;
                        }
                        float3 _14583 = (_353._m29[_18779]._m1.xyz * _353._m29[_18779]._m1.w) * _353._m13;
                        float3 _14596 = powr(fast::max(mix(float3(dot(_14583, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14583, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _14615 = fast::normalize(_13812 + _3993);
                        float _14620 = fast::max(0.0, dot(_14615, _3993));
                        float _14657 = 1.0 - fast::clamp(_14620, 0.0, 1.0);
                        float _14660 = _14657 * _14657;
                        _20499 = _18923;
                        _20344 = _18781 + ((_14596 * _18896) * _19060);
                        _20343 = _18780 + (((_14596 * _19060) * (_18050.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10792, fast::max(_10794, _10796)), 0.0, 1.0)) - _18050.xyz) * ((_14660 * _14660) * _14657)))) * (((((_18710.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_14615, _18711)), _18710.w)) / fast::max(_14620 * _14620, 0.0199999995529651641845703125)) * fast::max(0.0, _13816)));
                    }
                    _18788 = _18780;
                    _18783 = _18781;
                    _18782 = _11116;
                }
                else
                {
                    _18788 = float3(0.0);
                    _18783 = float3(0.0);
                    _18782 = float3(0.0);
                }
                float3 _18797;
                float3 _18798;
                float3 _18799;
                if (_10666 > 0.0)
                {
                    float3 _10704 = float3(_10666);
                    bool _14708;
                    if (_3927)
                    {
                        _14708 = (_1054._m7 & 120) == 0;
                    }
                    else
                    {
                        _14708 = _3927;
                    }
                    float3 _14711 = fast::normalize(_3988._m1);
                    float3 _18785;
                    _18785 = float3(0.0);
                    float3 _20345;
                    for (int _18784 = 0; _18784 < _353._m27; _18785 = _20345, _18784++)
                    {
                        float _14724 = dot(_353._m29[_18784]._m0.xyz, _14711);
                        float _18874;
                        if (_14708)
                        {
                            _18874 = fast::max(0.0, _14724);
                        }
                        else
                        {
                            _18874 = abs(_14724);
                        }
                        if (_18874 <= 0.0)
                        {
                            _20345 = _18785;
                            continue;
                        }
                        float _18876;
                        if (_353._m29[_18784]._m5 > 0.0)
                        {
                            _18876 = mix(1.0, _1641.sample(_1641Smplr, (((_3988._m0.xy + (_353._m41.xy * (_353._m41.z - _3988._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_18784]._m5 * fast::clamp(1.0 - ((_3988._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _18876 = 1.0;
                        }
                        float _18889;
                        if (_18876 > 0.0)
                        {
                            float _18879;
                            do
                            {
                                int _14840 = _353._m29[_18784]._m3 - 1;
                                if (_14840 < 0)
                                {
                                    _18879 = 1.0;
                                    break;
                                }
                                float4 _14921 = _353._m29[_18784]._m7[_14840] * float4(_3988._m0 + (_14711 * _353._m29[_18784]._m2[_14840 / 4][spvSMod(_14840, 4)]), 1.0);
                                float _14924 = _14921.x * 0.5;
                                float _14925 = _14924 + 0.5;
                                float _14928 = _14921.y * 0.5;
                                float _14929 = 0.5 - _14928;
                                float _14931 = _14921.z;
                                float _14949 = fast::min(fast::min(_14925, _14929), fast::min(0.5 - _14924, _14928 + 0.5)) - ((float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14949, 0.0) || _14949 < 0.0))
                                {
                                    _18879 = 1.0;
                                    break;
                                }
                                float4 _14876 = float4(_14925, _14929, float(_353._m29[_18784]._m4 + _14840), _14931);
                                float _14878 = _1757.sample_compare(_1757Smplr, _14876.xy, uint(rint(_14876.z)), _14931);
                                float _18878;
                                if (_353._m29[_18784]._m6 > 0.0)
                                {
                                    _18878 = mix(1.0, _14878, fast::clamp(_14949 / _353._m29[_18784]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18878 = _14878;
                                }
                                _18879 = _18878;
                                break;
                            } while(false);
                            _18889 = _18876 * _18879;
                        }
                        else
                        {
                            _18889 = _18876;
                        }
                        float3 _14971 = (_353._m29[_18784]._m1.xyz * _353._m29[_18784]._m1.w) * _353._m13;
                        _20345 = _18785 + ((powr(fast::max(mix(float3(dot(_14971, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14971, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18874) * _18889);
                    }
                    _18799 = mix(_18782, _3988._m9, _10704);
                    _18798 = mix(_18783, _3988._m10 + _18785, _10704);
                    _18797 = _18788 * (1.0 - _10666);
                }
                else
                {
                    _18799 = _18782;
                    _18798 = _18783;
                    _18797 = _18788;
                }
                float4 _4473 = out.m_3922;
                float3 _15005 = powr(fast::max((powr(fast::max(_4473.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _18799 + _18798, float3(_1054._m18))) + (_18797 * _1054._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3922.x = _15005.x;
                out.m_3922.y = _15005.y;
                out.m_3922.z = _15005.z;
            }
            if ((_1054._m13 & 262144) == 262144)
            {
                float4 _4498 = out.m_3922;
                float3 _4500 = _4498.xyz + (_18429.xyz * _1054._m19);
                out.m_3922.x = _4500.x;
                out.m_3922.y = _4500.y;
                out.m_3922.z = _4500.z;
            }
            float4 _4508 = out.m_3922;
            float4 _18872;
            do
            {
                float _15138 = _353._m6.w * _353._m34;
                float3 _15212 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
                float3 _15213 = -_15212;
                float _15165 = _15213.z;
                float _15169 = fast::min(_15165, _3988._m0.z);
                float _15173 = fast::max(_15165, _3988._m0.z);
                float _15176 = _15173 - _15169;
                float _18849;
                if (_15176 > 1.0)
                {
                    _18849 = ((fast::min(_15173, _353._m35) - fast::min(_15169, _353._m35)) + (_353._m37 * (exp((-fast::max(fast::max(_15169, _353._m35) - _353._m35, 0.0)) / _353._m37) - exp((-fast::max(fast::max(_15173, _353._m35) - _353._m35, 0.0)) / _353._m37)))) / _15176;
                }
                else
                {
                    _18849 = exp((-fast::max((0.5 * (_15169 + _15173)) - _353._m35, 0.0)) / _353._m37);
                }
                float _15152 = _15138 * smoothstep(_353._m7.x, fast::max(_353._m7.y, _353._m7.x + 1.0), _3998 * mix(_18849, 1.0, _353._m36));
                float _18854;
                do
                {
                    if (_353._m6.w <= 0.0)
                    {
                        _18854 = 0.0;
                        break;
                    }
                    float _18850;
                    do
                    {
                        if (_353._m28.y <= 0.0)
                        {
                            _18850 = 0.0;
                            break;
                        }
                        _18850 = smoothstep(_353._m28.x, fast::max(_353._m28.y, _353._m28.x + 1.0), distance(_15213, _3988._m0));
                        break;
                    } while(false);
                    float _18853;
                    do
                    {
                        if (_353._m7.w <= 0.0)
                        {
                            _18853 = 0.0;
                            break;
                        }
                        float _18852;
                        _18852 = 0.0;
                        for (int _18851 = 0; _18851 < 16; )
                        {
                            float2 _15380 = mix(_15213.xy, _3988._m0.xy, float2((float(_18851) + 0.5) * 0.0625));
                            float2 _15391 = fast::min(_15380 - _353._m8.xy, _353._m8.zw - _15380);
                            _18852 += (1.0 - smoothstep(0.0, _353._m7.w, fast::min(_15391.x, _15391.y)));
                            _18851++;
                            continue;
                        }
                        _18853 = 1.0 - exp(-(((_18852 * 0.375) * distance(_15213.xy, _3988._m0.xy)) / _353._m7.w));
                        break;
                    } while(false);
                    _18854 = _353._m6.w * fast::max(_18850, _18853);
                    break;
                } while(false);
                float _18861;
                if ((_1054._m13 & 16777216) == 16777216)
                {
                    _18861 = 1.0 - smoothstep(_1054._m23, _1054._m24, _3998);
                }
                else
                {
                    _18861 = 1.0;
                }
                if ((_1054._m13 & 67108864) == 67108864)
                {
                    float3 _15047 = mix(_4508.xyz, _353._m6.xyz, float3(_15152));
                    float4 _18301;
                    _18301.x = _15047.x;
                    _18301.y = _15047.y;
                    _18301.z = _15047.z;
                    float3 _15431 = fast::normalize(_3988._m0 + _15212);
                    float4 _15465 = _925.sample(_925Smplr, float3(-_15431.x, _15431.yz));
                    float _15488 = fast::max(dot(_15431, _353._m31.xyz), 0.0);
                    float _15492 = 1.0 - abs(_15431.z);
                    float _18867;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _18867 = 0.0;
                            break;
                        }
                        float3 _15547 = fast::normalize(_15431);
                        float _15549 = _15547.z;
                        float _18866;
                        if (_15549 > 0.0)
                        {
                            _18866 = fast::clamp((fast::max(_353._m35 - _15165, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_15165, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_15549 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18866 = 1.0;
                        }
                        _18867 = (_15138 * (1.0 - smoothstep(0.0, _353._m7.z, _15549))) * mix(_18866, 1.0, _353._m36);
                        break;
                    } while(false);
                    _18872 = float4(mix(_18301.xyz, mix((_15465.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_15488 * _15488) * _15488) * _15488) * _15492) * _15492) + (0.5 * powr(_15488, 64.0)))), _353._m6.xyz, float3(fast::max(_18867, _353._m6.w * _353._m30.w))), float3(_18854)), _4508.w * _18861);
                    break;
                }
                float4 _18873;
                if (_1054._m25 < 0.0)
                {
                    if (_18861 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _15088 = mix(_4508.xyz, _353._m6.xyz, float3(_15152));
                    float4 _18323 = _4508;
                    _18323.x = _15088.x;
                    _18323.y = _15088.y;
                    _18323.z = _15088.z;
                    float3 _15632 = fast::normalize(_3988._m0 + _15212);
                    float4 _15666 = _925.sample(_925Smplr, float3(-_15632.x, _15632.yz));
                    float _15689 = fast::max(dot(_15632, _353._m31.xyz), 0.0);
                    float _15693 = 1.0 - abs(_15632.z);
                    float _18863;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _18863 = 0.0;
                            break;
                        }
                        float3 _15748 = fast::normalize(_15632);
                        float _15750 = _15748.z;
                        float _18862;
                        if (_15750 > 0.0)
                        {
                            _18862 = fast::clamp((fast::max(_353._m35 - _15165, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_15165, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_15750 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18862 = 1.0;
                        }
                        _18863 = (_15138 * (1.0 - smoothstep(0.0, _353._m7.z, _15750))) * mix(_18862, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _15101 = mix(_18323.xyz, mix((_15666.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_15689 * _15689) * _15689) * _15689) * _15693) * _15693) + (0.5 * powr(_15689, 64.0)))), _353._m6.xyz, float3(fast::max(_18863, _353._m6.w * _353._m30.w))), float3(_18854));
                    float4 _18336 = _18323;
                    _18336.x = _15101.x;
                    _18336.y = _15101.y;
                    _18336.z = _15101.z;
                    _18873 = _18336;
                }
                else
                {
                    _18873 = mix(float4(_1054._m25, _1054._m25, _1054._m25, _1054._m26), _4508, float4(((1.0 - _15152) * (1.0 - _18854)) * _18861));
                }
                _18872 = _18873;
                break;
            } while(false);
            out.m_3922 = _18872;
        }
        if (_353._m26 == 1)
        {
            float3 _19706;
            do
            {
                int3 _15877 = clamp(int3(floor(((_3988._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                int _15904 = (((((_15877.z * int(_353._m5._m3.y)) + _15877.y) * int(_353._m5._m3.x)) + _15877.x) * 2) + 1;
                if (_1373._m0[_15904] < 3)
                {
                    _19706 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1373._m0[_15904] < 6)
                    {
                        _19706 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1373._m0[_15904] < 9)
                        {
                            _19706 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19706 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3922.x = _19706.x;
            out.m_3922.y = _19706.y;
            out.m_3922.z = _19706.z;
        }
        break;
    } while(false);
    return out;
}


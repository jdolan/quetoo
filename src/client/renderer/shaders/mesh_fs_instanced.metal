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

struct _257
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

struct _319
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _324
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

struct _326
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _319 _m5;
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
    _324 _m29[2];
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

struct _1000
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
    float4 _m31[3];
};

struct _1328
{
    int _m0[1];
};

struct _1345
{
    int _m0[1];
};

struct _2931
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2933
{
    int _m0;
    _2931 _m1[1];
};

struct _2963
{
    int _m0;
    _2931 _m1[1];
};

struct _2970
{
    uint4 _m0[4];
    float _m1;
};

constant float _15453 = {};
constant float4 _17522 = {};

constant spvUnsafeArray<float2, 16> _2551 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3440 [[color(0)]];
    float m_3401 [[color(1)]];
};

struct main0_in
{
    float3 m_3446_m0 [[user(locn0)]];
    float3 m_3446_m1 [[user(locn1)]];
    float3 m_3446_m2 [[user(locn2)]];
    float3 m_3446_m3 [[user(locn3)]];
    float3 m_3446_m4 [[user(locn4)]];
    float3 m_3446_m5 [[user(locn5)]];
    float2 m_3446_m6 [[user(locn6)]];
    float3 m_3446_m7 [[user(locn7)]];
    float4 m_3446_m8 [[user(locn8)]];
    float3 m_3446_m9 [[user(locn9)]];
    float3 m_3446_m10 [[user(locn10)]];
    float m_3446_m11 [[user(locn11)]];
    float m_3404 [[user(locn12), flat]];
    float m_3382 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2970& _2972 [[buffer(1)]], constant _1000& _1002 [[buffer(2)]], const device _2933& _2935 [[buffer(3)]], const device _2963& _2965 [[buffer(4)]], const device _1328& _1330 [[buffer(5)]], const device _1345& _1347 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2284 [[texture(1)]], depth2d<float> _2295 [[texture(2)]], depth2d<float> _2306 [[texture(3)]], depth2d<float> _2317 [[texture(4)]], depth2d<float> _2328 [[texture(5)]], depth2d<float> _2335 [[texture(6)]], texture3d<float> _1404 [[texture(7)]], texture3d<float> _1419 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1117 [[texture(10)]], texture2d<float> _1121 [[texture(11)]], depth2d_array<float> _1854 [[texture(12)]], texture2d<float> _1739 [[texture(13)]], texture2d<float> _1487 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2284Smplr [[sampler(1)]], sampler _2295Smplr [[sampler(2)]], sampler _2306Smplr [[sampler(3)]], sampler _2317Smplr [[sampler(4)]], sampler _2328Smplr [[sampler(5)]], sampler _2335Smplr [[sampler(6)]], sampler _1404Smplr [[sampler(7)]], sampler _1419Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1117Smplr [[sampler(10)]], sampler _1121Smplr [[sampler(11)]], sampler _1854Smplr [[sampler(12)]], sampler _1739Smplr [[sampler(13)]], sampler _1487Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3446 = {};
    _3446._m0 = in.m_3446_m0;
    _3446._m1 = in.m_3446_m1;
    _3446._m2 = in.m_3446_m2;
    _3446._m3 = in.m_3446_m3;
    _3446._m4 = in.m_3446_m4;
    _3446._m5 = in.m_3446_m5;
    _3446._m6 = in.m_3446_m6;
    _3446._m7 = in.m_3446_m7;
    _3446._m8 = in.m_3446_m8;
    _3446._m9 = in.m_3446_m9;
    _3446._m10 = in.m_3446_m10;
    _3446._m11 = in.m_3446_m11;
    do
    {
        out.m_3401 = gl_FragCoord.z;
        bool _3406 = in.m_3404 > 0.0;
        bool _3415;
        if (_3406)
        {
            _3415 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3404;
        }
        else
        {
            _3415 = _3406;
        }
        if (_3415)
        {
            discard_fragment();
        }
        bool _3420 = in.m_3404 < 0.0;
        bool _3430;
        if (_3420)
        {
            _3430 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3404);
        }
        else
        {
            _3430 = _3420;
        }
        if (_3430)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3440 = float4(1.0);
            break;
        }
        float3 _3451 = fast::normalize(-_3446._m2);
        float _3456 = length(_3446._m2);
        bool _3466 = _1002._m14 == 0;
        if (_3466)
        {
            float3 _3887 = float3(_3446._m6, 0.0);
            float4 _3888 = _978.sample(_978Smplr, _3887.xy, uint(rint(_3887.z)));
            float4 _16312;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16312 = float4(0.0);
                    break;
                }
                float3 _3905 = float3(_3446._m6, 3.0);
                _16312 = _978.sample(_978Smplr, _3905.xy, uint(rint(_3905.z)));
                break;
            } while(false);
            float3 _3486 = _3888.xyz * (1.0 - _16312.w);
            _3888.x = _3486.x;
            _3888.y = _3486.y;
            _3888.z = _3486.z;
            float3 _3505 = _3888.xyz + ((_1002._m31[0] * _16312.x).xyz * _16312.w);
            float4 _14823 = _3888;
            _14823.x = _3505.x;
            _14823.y = _3505.y;
            _14823.z = _3505.z;
            float3 _3524 = _14823.xyz + ((_1002._m31[1] * _16312.y).xyz * _16312.w);
            float4 _14831 = _14823;
            _14831.x = _3524.x;
            _14831.y = _3524.y;
            _14831.z = _3524.z;
            float3 _3543 = _14831.xyz + ((_1002._m31[2] * _16312.z).xyz * _16312.w);
            float4 _14839 = _14831;
            _14839.x = _3543.x;
            _14839.y = _3543.y;
            _14839.z = _3543.z;
            float4 _16316;
            if (_328._m26 == 2)
            {
                float3 _16314;
                do
                {
                    int3 _3968 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _3995 = (((((_3968.z * int(_328._m5._m3.y)) + _3968.y) * int(_328._m5._m3.x)) + _3968.x) * 2) + 1;
                    if (_1330._m0[_3995] < 3)
                    {
                        _16314 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_3995] < 6)
                        {
                            _16314 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_3995] < 9)
                            {
                                _16314 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16314 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3917 = _16314 * (0.5 + dot(_14839.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14848 = _14839;
                _14848.x = _3917.x;
                _14848.y = _3917.y;
                _14848.z = _3917.z;
                _16316 = _14848;
            }
            else
            {
                _16316 = _14839;
            }
            out.m_3440 = _16316 * _3446._m8;
            float _4040 = fast::clamp((_3456 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16439;
            float3 _16440;
            float3 _16445;
            if (_4040 < 1.0)
            {
                float4 _16367;
                float3 _16368;
                if ((_1002._m14 & 131072) == 131072)
                {
                    _16368 = fast::normalize(_3446._m3);
                    _16367 = float4(_16316.xyz, powr(1.0 + _1002._m11, 4.0));
                }
                else
                {
                    float3 _4172 = float3(_3446._m6, 1.0);
                    float3 _4183 = float3(_1002._m9, _1002._m9, 1.0);
                    float3 _4207 = float3(_3446._m6, 2.0);
                    float4 _4208 = _978.sample(_978Smplr, _4207.xy, uint(rint(_4207.z)));
                    float2 _4240;
                    _4240.x = _978.calculate_clamped_lod(_978Smplr, _3446._m6);
                    _4240.y = _978.calculate_unclamped_lod(_978Smplr, _3446._m6);
                    float _4262 = powr(1.0 + (_1002._m11 * _4208.w), 4.0);
                    _16368 = fast::normalize(float3x3(_3446._m4, _3446._m5, _3446._m3) * (((_978.sample(_978Smplr, _4172.xy, uint(rint(_4172.z))).xyz * 2.0) - float3(1.0)) * _4183));
                    _16367 = float4(_4208.xyz * _1002._m10, _4262 * fast::min(1.0 / (1.0 + (_4262 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4172.xy, uint(rint(_4172.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4183), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4262 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4172.xy, uint(rint(_4172.z)), level(fast::max(1.0, _4240.x))).xyz * 2.0) - float3(1.0)) * _4183), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4314 = powr(fast::max(_16367.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14863;
                _14863.x = _4314.x;
                _14863.y = _4314.y;
                _14863.z = _4314.z;
                float _4322 = fract(sin(dot(_3446._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4052 = sin(_4322);
                float _4054 = cos(_4322);
                float3 _4437 = fast::normalize(_3446._m1);
                float _4458 = 0.5 * _4437.z;
                float4 _4496 = _1419.sample(_1419Smplr, _3446._m7);
                float4 _4503 = _1419.sample(_1419Smplr, _3446._m7);
                float _4468 = fast::max(0.25, _4496.y) * (1.0 - (_4503.x * _328._m16));
                float3 _16370;
                _16370 = float3(0.0);
                for (int _16369 = 0; _16369 < _328._m27; )
                {
                    float3 _4556 = (_328._m29[_16369]._m1.xyz * _328._m29[_16369]._m1.w) * _328._m13;
                    _16370 += (powr(fast::max(mix(float3(dot(_4556, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4556, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16369]._m0.z, 0.0));
                    _16369++;
                    continue;
                }
                float3 _4491 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4437, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4468, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4458)) + (((_16370 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4468), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4458));
                float3 _16382;
                float3 _16385;
                if (_328._m23 == 0)
                {
                    int3 _4597 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4618 = ((((_4597.z * int(_328._m5._m3.y)) + _4597.y) * int(_328._m5._m3.x)) + _4597.x) * 2;
                    int _4624 = _4618 + 1;
                    float3 _16383;
                    float3 _16386;
                    _16386 = float3(0.0);
                    _16383 = float3(0.0);
                    float3 _17064;
                    float3 _17065;
                    for (int _16371 = 0; _16371 < _1330._m0[_4624]; _16386 = _17065, _16383 = _17064, _16371++)
                    {
                        int _4367 = _1330._m0[_4618] + _16371;
                        do
                        {
                            float3 _4661 = _2935._m1[_1347._m0[_4367]]._m0.xyz - _3446._m0;
                            float _4670 = fast::clamp(1.0 - (length(_4661) / _2935._m1[_1347._m0[_4367]]._m0.w), 0.0, 1.0);
                            if (_4670 <= 0.0)
                            {
                                _17065 = _16386;
                                _17064 = _16383;
                                break;
                            }
                            float3 _4684 = fast::normalize(_328._m2 * float4(_4661, 0.0)).xyz;
                            float _4699 = dot(_4684, _16368);
                            float _16912;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16912 = abs(_4699);
                            }
                            else
                            {
                                _16912 = fast::max(0.0, _4699);
                            }
                            if ((_4670 * _16912) <= 0.0)
                            {
                                _17065 = _16386;
                                _17064 = _16383;
                                break;
                            }
                            float3 _4771 = (_2935._m1[_1347._m0[_4367]]._m1.xyz * _2935._m1[_1347._m0[_4367]]._m1.w) * _328._m13;
                            float3 _4784 = powr(fast::max(mix(float3(dot(_4771, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4771, float3(_328._m14)) * _4670, float3(0.0)), float3(2.2000000476837158203125));
                            float _16970;
                            do
                            {
                                if (_2935._m1[_1347._m0[_4367]]._m2.x < 0.0)
                                {
                                    _16970 = 1.0;
                                    break;
                                }
                                float2 _4847 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _4854 = _2935._m1[_1347._m0[_4367]]._m2 / _4847;
                                float3 _4864 = _3446._m0 - _2935._m1[_1347._m0[_4367]]._m0.xyz;
                                float _4876 = ((_2935._m1[_1347._m0[_4367]]._m0.w * 3.0) * (length(_4864) / _2935._m1[_1347._m0[_4367]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4898 = (_3446._m0 + ((_3446._m1 * _4876) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_4864)), 0.0)))) - _2935._m1[_1347._m0[_4367]]._m0.xyz;
                                float _4904 = length(_4898) / _2935._m1[_1347._m0[_4367]]._m0.w;
                                float3 _5035 = abs(_4898);
                                float _5037 = _5035.x;
                                float _5039 = _5035.y;
                                bool _5040 = _5037 >= _5039;
                                bool _5048;
                                if (_5040)
                                {
                                    _5048 = _5037 >= _5035.z;
                                }
                                else
                                {
                                    _5048 = _5040;
                                }
                                int _16915;
                                if (_5048)
                                {
                                    _16915 = (_4898.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5074 = _5039 >= _5037;
                                    bool _5082;
                                    if (_5074)
                                    {
                                        _5082 = _5039 >= _5035.z;
                                    }
                                    else
                                    {
                                        _5082 = _5074;
                                    }
                                    int _16917;
                                    if (_5082)
                                    {
                                        _16917 = (_4898.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16917 = (_4898.z > 0.0) ? 4 : 5;
                                    }
                                    _16915 = _16917;
                                }
                                float3 _16920;
                                float3 _16925;
                                if (_16915 == 0)
                                {
                                    _16925 = float3(0.0, -1.0, 0.0);
                                    _16920 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16921;
                                    float3 _16926;
                                    if (_16915 == 1)
                                    {
                                        _16926 = float3(0.0, -1.0, 0.0);
                                        _16921 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16922;
                                        float3 _16927;
                                        if (_16915 == 2)
                                        {
                                            _16927 = float3(0.0, 0.0, 1.0);
                                            _16922 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5146 = _16915 == 3;
                                            float3 _16923;
                                            if (_5146)
                                            {
                                                _16923 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16923 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16915 == 4));
                                            }
                                            _16927 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5146));
                                            _16922 = _16923;
                                        }
                                        _16926 = _16927;
                                        _16921 = _16922;
                                    }
                                    _16925 = _16926;
                                    _16920 = _16921;
                                }
                                float2 _4916 = float2(0.5) / _4847;
                                float2 _4919 = _4854 + _4916;
                                float2 _4925 = (_4854 + float2(0.03125)) - _4916;
                                float _4932 = _4670 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                int _16930;
                                if (_4932 > 0.300000011920928955078125)
                                {
                                    _16930 = 1;
                                }
                                else
                                {
                                    _16930 = (_4932 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4945 = max(1, (_328._m18 / _16930));
                                float _16932;
                                _16932 = 0.0;
                                float _5019;
                                for (int _16931 = 0; _16931 < _4945; _16932 = _5019, _16931++)
                                {
                                    float3 _4991 = _4898 + (((_16920 * ((_4054 * _2551[_16931].x) - (_4052 * _2551[_16931].y))) - (_16925 * ((_4052 * _2551[_16931].x) + (_4054 * _2551[_16931].y)))) * _4876);
                                    float3 _5163 = abs(_4991);
                                    float _5165 = _5163.x;
                                    float _5167 = _5163.y;
                                    bool _5168 = _5165 >= _5167;
                                    bool _5176;
                                    if (_5168)
                                    {
                                        _5176 = _5165 >= _5163.z;
                                    }
                                    else
                                    {
                                        _5176 = _5168;
                                    }
                                    float _16933;
                                    float _16938;
                                    float _16943;
                                    int _16948;
                                    if (_5176)
                                    {
                                        bool _5182 = _4991.x > 0.0;
                                        float _16934;
                                        if (_5182)
                                        {
                                            _16934 = -_4991.z;
                                        }
                                        else
                                        {
                                            _16934 = _4991.z;
                                        }
                                        _16948 = _5182 ? 0 : 1;
                                        _16943 = _5165;
                                        _16938 = -_4991.y;
                                        _16933 = _16934;
                                    }
                                    else
                                    {
                                        bool _5202 = _5167 >= _5165;
                                        bool _5210;
                                        if (_5202)
                                        {
                                            _5210 = _5167 >= _5163.z;
                                        }
                                        else
                                        {
                                            _5210 = _5202;
                                        }
                                        float _16935;
                                        float _16940;
                                        float _16945;
                                        int _16950;
                                        if (_5210)
                                        {
                                            bool _5216 = _4991.y > 0.0;
                                            float _16941;
                                            if (_5216)
                                            {
                                                _16941 = _4991.z;
                                            }
                                            else
                                            {
                                                _16941 = -_4991.z;
                                            }
                                            _16950 = _5216 ? 2 : 3;
                                            _16945 = _5167;
                                            _16940 = _16941;
                                            _16935 = _4991.x;
                                        }
                                        else
                                        {
                                            bool _5234 = _4991.z > 0.0;
                                            float _16937;
                                            if (_5234)
                                            {
                                                _16937 = _4991.x;
                                            }
                                            else
                                            {
                                                _16937 = -_4991.x;
                                            }
                                            _16950 = _5234 ? 4 : 5;
                                            _16945 = _5163.z;
                                            _16940 = -_4991.y;
                                            _16935 = _16937;
                                        }
                                        _16948 = _16950;
                                        _16943 = _16945;
                                        _16938 = _16940;
                                        _16933 = _16935;
                                    }
                                    float2 _5259 = (float2(_16933, _16938) / float2(2.0 * _16943)) + float2(0.5);
                                    _5259.y = 1.0 - _5259.y;
                                    float3 _5015 = float3(fast::clamp(_4854 + (_5259 * float2(0.03125)), _4919, _4925), _4904);
                                    float _16953;
                                    do
                                    {
                                        if (_16948 == 0)
                                        {
                                            _16953 = _2284.sample_compare(_2284Smplr, _5015.xy, _4904);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16948 == 1)
                                            {
                                                _16953 = _2295.sample_compare(_2295Smplr, _5015.xy, _4904);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16948 == 2)
                                                {
                                                    _16953 = _2306.sample_compare(_2306Smplr, _5015.xy, _4904);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16948 == 3)
                                                    {
                                                        _16953 = _2317.sample_compare(_2317Smplr, _5015.xy, _4904);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16948 == 4)
                                                        {
                                                            _16953 = _2328.sample_compare(_2328Smplr, _5015.xy, _4904);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16953 = _2335.sample_compare(_2335Smplr, _5015.xy, _4904);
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
                                    _5019 = _16932 + _16953;
                                }
                                _16970 = _16932 / float(_4945);
                                break;
                            } while(false);
                            if (_16970 <= 0.0)
                            {
                                _17065 = _16386;
                                _17064 = _16383;
                                break;
                            }
                            _17065 = _16386 + ((_4784 * _16912) * _16970);
                            _17064 = _16383 + (((_4784 * _16970) * _14863.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4684 + _3451), _16368)), _16367.w));
                            break;
                        } while(false);
                    }
                    _16385 = _16386;
                    _16382 = _16383;
                }
                else
                {
                    _16385 = float3(0.0);
                    _16382 = float3(0.0);
                }
                float3 _16381;
                float3 _16384;
                _16384 = _16385;
                _16381 = _16382;
                spvUnsafeArray<uint4, 4> _4335;
                float3 _17257;
                float3 _17258;
                for (int _16372 = 0; _16372 < _2965._m0; _16384 = _17258, _16381 = _17257, _16372++)
                {
                    _4335[0] = _2972._m0[0u];
                    _4335[1] = _2972._m0[1u];
                    _4335[2] = _2972._m0[2u];
                    _4335[3] = _2972._m0[3u];
                    if ((_4335[_16372 >> 7][(_16372 >> 5) & 3] & (1u << uint(_16372 & 31))) != 0u)
                    {
                        float3 _16884;
                        float3 _16885;
                        do
                        {
                            float3 _5385 = _2965._m1[_16372]._m0.xyz - _3446._m0;
                            float _5394 = fast::clamp(1.0 - (length(_5385) / _2965._m1[_16372]._m0.w), 0.0, 1.0);
                            if (_5394 <= 0.0)
                            {
                                _16885 = _16384;
                                _16884 = _16381;
                                break;
                            }
                            float3 _5408 = fast::normalize(_328._m2 * float4(_5385, 0.0)).xyz;
                            float _5423 = dot(_5408, _16368);
                            float _16732;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16732 = abs(_5423);
                            }
                            else
                            {
                                _16732 = fast::max(0.0, _5423);
                            }
                            if ((_5394 * _16732) <= 0.0)
                            {
                                _16885 = _16384;
                                _16884 = _16381;
                                break;
                            }
                            float3 _5495 = (_2965._m1[_16372]._m1.xyz * _2965._m1[_16372]._m1.w) * _328._m13;
                            float3 _5508 = powr(fast::max(mix(float3(dot(_5495, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5495, float3(_328._m14)) * _5394, float3(0.0)), float3(2.2000000476837158203125));
                            float _16790;
                            do
                            {
                                if (_2965._m1[_16372]._m2.x < 0.0)
                                {
                                    _16790 = 1.0;
                                    break;
                                }
                                float2 _5571 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _5578 = _2965._m1[_16372]._m2 / _5571;
                                float3 _5588 = _3446._m0 - _2965._m1[_16372]._m0.xyz;
                                float _5600 = ((_2965._m1[_16372]._m0.w * 3.0) * (length(_5588) / _2965._m1[_16372]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5622 = (_3446._m0 + ((_3446._m1 * _5600) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_5588)), 0.0)))) - _2965._m1[_16372]._m0.xyz;
                                float _5628 = length(_5622) / _2965._m1[_16372]._m0.w;
                                float3 _5759 = abs(_5622);
                                float _5761 = _5759.x;
                                float _5763 = _5759.y;
                                bool _5764 = _5761 >= _5763;
                                bool _5772;
                                if (_5764)
                                {
                                    _5772 = _5761 >= _5759.z;
                                }
                                else
                                {
                                    _5772 = _5764;
                                }
                                int _16735;
                                if (_5772)
                                {
                                    _16735 = (_5622.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5798 = _5763 >= _5761;
                                    bool _5806;
                                    if (_5798)
                                    {
                                        _5806 = _5763 >= _5759.z;
                                    }
                                    else
                                    {
                                        _5806 = _5798;
                                    }
                                    int _16737;
                                    if (_5806)
                                    {
                                        _16737 = (_5622.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16737 = (_5622.z > 0.0) ? 4 : 5;
                                    }
                                    _16735 = _16737;
                                }
                                float3 _16740;
                                float3 _16745;
                                if (_16735 == 0)
                                {
                                    _16745 = float3(0.0, -1.0, 0.0);
                                    _16740 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16741;
                                    float3 _16746;
                                    if (_16735 == 1)
                                    {
                                        _16746 = float3(0.0, -1.0, 0.0);
                                        _16741 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16742;
                                        float3 _16747;
                                        if (_16735 == 2)
                                        {
                                            _16747 = float3(0.0, 0.0, 1.0);
                                            _16742 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5870 = _16735 == 3;
                                            float3 _16743;
                                            if (_5870)
                                            {
                                                _16743 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16743 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16735 == 4));
                                            }
                                            _16747 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5870));
                                            _16742 = _16743;
                                        }
                                        _16746 = _16747;
                                        _16741 = _16742;
                                    }
                                    _16745 = _16746;
                                    _16740 = _16741;
                                }
                                float2 _5640 = float2(0.5) / _5571;
                                float2 _5643 = _5578 + _5640;
                                float2 _5649 = (_5578 + float2(0.03125)) - _5640;
                                float _5656 = _5394 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                int _16750;
                                if (_5656 > 0.300000011920928955078125)
                                {
                                    _16750 = 1;
                                }
                                else
                                {
                                    _16750 = (_5656 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5669 = max(1, (_328._m18 / _16750));
                                float _16752;
                                _16752 = 0.0;
                                float _5743;
                                for (int _16751 = 0; _16751 < _5669; _16752 = _5743, _16751++)
                                {
                                    float3 _5715 = _5622 + (((_16740 * ((_4054 * _2551[_16751].x) - (_4052 * _2551[_16751].y))) - (_16745 * ((_4052 * _2551[_16751].x) + (_4054 * _2551[_16751].y)))) * _5600);
                                    float3 _5887 = abs(_5715);
                                    float _5889 = _5887.x;
                                    float _5891 = _5887.y;
                                    bool _5892 = _5889 >= _5891;
                                    bool _5900;
                                    if (_5892)
                                    {
                                        _5900 = _5889 >= _5887.z;
                                    }
                                    else
                                    {
                                        _5900 = _5892;
                                    }
                                    float _16753;
                                    float _16758;
                                    float _16763;
                                    int _16768;
                                    if (_5900)
                                    {
                                        bool _5906 = _5715.x > 0.0;
                                        float _16754;
                                        if (_5906)
                                        {
                                            _16754 = -_5715.z;
                                        }
                                        else
                                        {
                                            _16754 = _5715.z;
                                        }
                                        _16768 = _5906 ? 0 : 1;
                                        _16763 = _5889;
                                        _16758 = -_5715.y;
                                        _16753 = _16754;
                                    }
                                    else
                                    {
                                        bool _5926 = _5891 >= _5889;
                                        bool _5934;
                                        if (_5926)
                                        {
                                            _5934 = _5891 >= _5887.z;
                                        }
                                        else
                                        {
                                            _5934 = _5926;
                                        }
                                        float _16755;
                                        float _16760;
                                        float _16765;
                                        int _16770;
                                        if (_5934)
                                        {
                                            bool _5940 = _5715.y > 0.0;
                                            float _16761;
                                            if (_5940)
                                            {
                                                _16761 = _5715.z;
                                            }
                                            else
                                            {
                                                _16761 = -_5715.z;
                                            }
                                            _16770 = _5940 ? 2 : 3;
                                            _16765 = _5891;
                                            _16760 = _16761;
                                            _16755 = _5715.x;
                                        }
                                        else
                                        {
                                            bool _5958 = _5715.z > 0.0;
                                            float _16757;
                                            if (_5958)
                                            {
                                                _16757 = _5715.x;
                                            }
                                            else
                                            {
                                                _16757 = -_5715.x;
                                            }
                                            _16770 = _5958 ? 4 : 5;
                                            _16765 = _5887.z;
                                            _16760 = -_5715.y;
                                            _16755 = _16757;
                                        }
                                        _16768 = _16770;
                                        _16763 = _16765;
                                        _16758 = _16760;
                                        _16753 = _16755;
                                    }
                                    float2 _5983 = (float2(_16753, _16758) / float2(2.0 * _16763)) + float2(0.5);
                                    _5983.y = 1.0 - _5983.y;
                                    float3 _5739 = float3(fast::clamp(_5578 + (_5983 * float2(0.03125)), _5643, _5649), _5628);
                                    float _16773;
                                    do
                                    {
                                        if (_16768 == 0)
                                        {
                                            _16773 = _2284.sample_compare(_2284Smplr, _5739.xy, _5628);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16768 == 1)
                                            {
                                                _16773 = _2295.sample_compare(_2295Smplr, _5739.xy, _5628);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16768 == 2)
                                                {
                                                    _16773 = _2306.sample_compare(_2306Smplr, _5739.xy, _5628);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16768 == 3)
                                                    {
                                                        _16773 = _2317.sample_compare(_2317Smplr, _5739.xy, _5628);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16768 == 4)
                                                        {
                                                            _16773 = _2328.sample_compare(_2328Smplr, _5739.xy, _5628);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16773 = _2335.sample_compare(_2335Smplr, _5739.xy, _5628);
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
                                    _5743 = _16752 + _16773;
                                }
                                _16790 = _16752 / float(_5669);
                                break;
                            } while(false);
                            if (_16790 <= 0.0)
                            {
                                _16885 = _16384;
                                _16884 = _16381;
                                break;
                            }
                            _16885 = _16384 + ((_5508 * _16732) * _16790);
                            _16884 = _16381 + (((_5508 * _16790) * _14863.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5408 + _3451), _16368)), _16367.w));
                            break;
                        } while(false);
                        _17258 = _16885;
                        _17257 = _16884;
                    }
                    else
                    {
                        _17258 = _16384;
                        _17257 = _16381;
                    }
                }
                float3 _16435;
                do
                {
                    float4 _6159 = _1404.sample(_1404Smplr, _3446._m7);
                    float3 _6167 = ((_6159.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6085 = length(_6167);
                    if (_6085 == 0.0)
                    {
                        _16435 = _16384;
                        break;
                    }
                    float _6111 = _6085 * ((dot(_3446._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6167)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6111 == 0.0)
                    {
                        _16435 = _16384;
                        break;
                    }
                    float3 _6127 = (_3446._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6182 = floor(_6127);
                    float3 _6185 = _6127 - _6182;
                    float3 _6193 = (_6185 * _6185) * (float3(3.0) - (_6185 * 2.0));
                    float3 _6267 = fract(_6182 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6276 = _6267 + float3(dot(_6267, _6267.yxz + float3(19.1900005340576171875)));
                    float _6278 = _6276.x;
                    float _6280 = _6276.y;
                    float _6283 = _6276.z;
                    float3 _6310 = fract((_6182 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6319 = _6310 + float3(dot(_6310, _6310.yxz + float3(19.1900005340576171875)));
                    float _6321 = _6319.x;
                    float _6323 = _6319.y;
                    float _6326 = _6319.z;
                    float _6207 = _6193.x;
                    float3 _6353 = fract((_6182 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6362 = _6353 + float3(dot(_6353, _6353.yxz + float3(19.1900005340576171875)));
                    float _6364 = _6362.x;
                    float _6366 = _6362.y;
                    float _6369 = _6362.z;
                    float3 _6396 = fract((_6182 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6405 = _6396 + float3(dot(_6396, _6396.yxz + float3(19.1900005340576171875)));
                    float _6407 = _6405.x;
                    float _6409 = _6405.y;
                    float _6412 = _6405.z;
                    float _6225 = _6193.z;
                    float3 _6439 = fract((_6182 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6448 = _6439 + float3(dot(_6439, _6439.yxz + float3(19.1900005340576171875)));
                    float _6450 = _6448.x;
                    float _6452 = _6448.y;
                    float _6455 = _6448.z;
                    float3 _6482 = fract((_6182 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6491 = _6482 + float3(dot(_6482, _6482.yxz + float3(19.1900005340576171875)));
                    float _6493 = _6491.x;
                    float _6495 = _6491.y;
                    float _6498 = _6491.z;
                    float3 _6525 = fract((_6182 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6534 = _6525 + float3(dot(_6525, _6525.yxz + float3(19.1900005340576171875)));
                    float _6536 = _6534.x;
                    float _6538 = _6534.y;
                    float _6541 = _6534.z;
                    float3 _6568 = fract((_6182 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6577 = _6568 + float3(dot(_6568, _6568.yxz + float3(19.1900005340576171875)));
                    float _6579 = _6577.x;
                    float _6581 = _6577.y;
                    float _6584 = _6577.z;
                    float _6262 = mix(mix(mix(dot(_6185, float3(-1.0) + (fract(float3((_6278 + _6280) * _6283, (_6278 + _6283) * _6280, (_6280 + _6283) * _6278)) * 2.0)), dot(_6185 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6321 + _6323) * _6326, (_6321 + _6326) * _6323, (_6323 + _6326) * _6321)) * 2.0)), _6207), mix(dot(_6185 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6364 + _6366) * _6369, (_6364 + _6369) * _6366, (_6366 + _6369) * _6364)) * 2.0)), dot(_6185 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6407 + _6409) * _6412, (_6407 + _6412) * _6409, (_6409 + _6412) * _6407)) * 2.0)), _6207), _6225), mix(mix(dot(_6185 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6450 + _6452) * _6455, (_6450 + _6455) * _6452, (_6452 + _6455) * _6450)) * 2.0)), dot(_6185 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6493 + _6495) * _6498, (_6493 + _6498) * _6495, (_6495 + _6498) * _6493)) * 2.0)), _6207), mix(dot(_6185 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6536 + _6538) * _6541, (_6536 + _6541) * _6538, (_6538 + _6541) * _6536)) * 2.0)), dot(_6185 - float3(1.0), float3(-1.0) + (fract(float3((_6579 + _6581) * _6584, (_6579 + _6584) * _6581, (_6581 + _6584) * _6579)) * 2.0)), _6207), _6225), _6193.y);
                    _16435 = _16384 + fast::max(float3(0.0), ((_4491 + _16384) * _6111) * fast::clamp(powr(1.019999980926513671875 - abs(_6262), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6629 = (_1002._m7 & 112) != int(0u);
                bool _6633 = (_1002._m7 & 8) != int(0u);
                bool _6636 = _1002._m14 != 0;
                float3 _16437;
                float3 _16438;
                _16438 = _16435;
                _16437 = _16381;
                float3 _17271;
                float3 _17272;
                float _17417;
                float _16648;
                for (int _16436 = 0; _16436 < _328._m27; _16648 = _17417, _16438 = _17272, _16437 = _17271, _16436++)
                {
                    float3 _6656 = fast::normalize(_328._m2 * float4(_328._m29[_16436]._m0.xyz, 0.0)).xyz;
                    float _6660 = dot(_6656, _16368);
                    float _16616;
                    if ((_6629 || _6633) || _6636)
                    {
                        _16616 = abs(_6660);
                    }
                    else
                    {
                        _16616 = fast::max(0.0, _6660);
                    }
                    if (_16616 <= 0.0)
                    {
                        _17417 = _16648;
                        _17272 = _16438;
                        _17271 = _16437;
                        continue;
                    }
                    float _16661;
                    if (_328._m29[_16436]._m5 > 0.0)
                    {
                        float _6775 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16436]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6775 <= 0.0)
                        {
                            _17417 = _16648;
                            _17272 = _16438;
                            _17271 = _16437;
                            continue;
                        }
                        _16661 = _6775;
                    }
                    else
                    {
                        _16661 = 1.0;
                    }
                    float _16643;
                    do
                    {
                        if (_328._m29[_16436]._m3 == 0)
                        {
                            _16643 = 1.0;
                            break;
                        }
                        float2 _6827 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                        bool _16635;
                        float _16644;
                        int _16619 = 0;
                        for (;;)
                        {
                            if (_16619 < _328._m29[_16436]._m3)
                            {
                                int _6910 = _16619 / 4;
                                int _6912 = spvSMod(_16619, 4);
                                float4 _6928 = _328._m29[_16436]._m7[_16619] * float4(_3446._m0 + (_4437 * _328._m29[_16436]._m2[_6910][_6912]), 1.0);
                                float _6931 = _6928.x * 0.5;
                                float _6932 = _6931 + 0.5;
                                float _6935 = _6928.y * 0.5;
                                float _6936 = 0.5 - _6935;
                                float _6938 = _6928.z;
                                float3 _6939 = float3(_6932, _6936, _6938);
                                float _6955 = _6827.x * 2.0;
                                float _6956 = fast::min(fast::min(_6932, _6936), fast::min(0.5 - _6931, _6935 + 0.5)) - _6955;
                                if ((isunordered(_6956, 0.0) || _6956 < 0.0))
                                {
                                    _16619++;
                                    continue;
                                }
                                float _7004 = float(_328._m29[_16436]._m4 + _16619);
                                int _16620;
                                float _16621;
                                _16621 = 0.0;
                                _16620 = -1;
                                float _16642;
                                for (; _16620 <= 1; _16621 = _16642, _16620++)
                                {
                                    _16642 = _16621;
                                    for (int _16640 = -1; _16640 <= 1; )
                                    {
                                        float4 _7031 = float4(_6939.xy + (float2(float(_16620), float(_16640)) * _6827), _7004, _6938);
                                        _16642 += _1854.sample_compare(_1854Smplr, _7031.xy, uint(rint(_7031.z)), _6938);
                                        _16640++;
                                        continue;
                                    }
                                }
                                float _7045 = _16621 * 0.111111111938953399658203125;
                                int _6976 = _16619 + 1;
                                bool _6982 = _328._m29[_16436]._m6 > 0.0;
                                float _16622;
                                if ((_6976 == _328._m29[_16436]._m3) && _6982)
                                {
                                    _16622 = mix(1.0, _7045, fast::clamp(_6956 / _328._m29[_16436]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16622 = _7045;
                                }
                                float _6852 = _6956 * 10.0;
                                bool _6854 = _6852 < 1.0;
                                bool _6861;
                                if (_6854)
                                {
                                    _6861 = _6976 < _328._m29[_16436]._m3;
                                }
                                else
                                {
                                    _6861 = _6854;
                                }
                                float _16632;
                                if (_6861)
                                {
                                    float4 _7070 = _328._m29[_16436]._m7[_6976] * float4(_3446._m0 + (_4437 * _328._m29[_16436]._m2[_6976 / 4][spvSMod(_6976, 4)]), 1.0);
                                    float _7073 = _7070.x * 0.5;
                                    float _7074 = _7073 + 0.5;
                                    float _7077 = _7070.y * 0.5;
                                    float _7078 = 0.5 - _7077;
                                    float _7080 = _7070.z;
                                    float3 _7081 = float3(_7074, _7078, _7080);
                                    float _7098 = fast::min(fast::min(_7074, _7078), fast::min(0.5 - _7073, _7077 + 0.5)) - _6955;
                                    float _16633;
                                    if (_7098 >= 0.0)
                                    {
                                        float _7146 = float(_328._m29[_16436]._m4 + _6976);
                                        int _16627;
                                        float _16628;
                                        _16628 = 0.0;
                                        _16627 = -1;
                                        float _16639;
                                        for (; _16627 <= 1; _16628 = _16639, _16627++)
                                        {
                                            _16639 = _16628;
                                            for (int _16637 = -1; _16637 <= 1; )
                                            {
                                                float4 _7173 = float4(_7081.xy + (float2(float(_16627), float(_16637)) * _6827), _7146, _7080);
                                                _16639 += _1854.sample_compare(_1854Smplr, _7173.xy, uint(rint(_7173.z)), _7080);
                                                _16637++;
                                                continue;
                                            }
                                        }
                                        float _7187 = _16628 * 0.111111111938953399658203125;
                                        float _16629;
                                        if (((_16619 + 2) == _328._m29[_16436]._m3) && _6982)
                                        {
                                            _16629 = mix(1.0, _7187, fast::clamp(_7098 / _328._m29[_16436]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16629 = _7187;
                                        }
                                        _16633 = mix(_16629, _16622, _6852);
                                    }
                                    else
                                    {
                                        float _16634;
                                        if (_6982)
                                        {
                                            _16634 = mix(1.0, _16622, _6852);
                                        }
                                        else
                                        {
                                            _16634 = _16622;
                                        }
                                        _16633 = _16634;
                                    }
                                    _16632 = _16633;
                                }
                                else
                                {
                                    _16632 = _16622;
                                }
                                _16644 = _16632;
                                _16635 = true;
                                break;
                            }
                            else
                            {
                                _16644 = _16648;
                                _16635 = false;
                                break;
                            }
                        }
                        if (_16635)
                        {
                            _16643 = _16644;
                            break;
                        }
                        _16643 = 1.0;
                        break;
                    } while(false);
                    float _6702 = _16661 * _16643;
                    if (_6702 <= 0.0)
                    {
                        _17417 = _16643;
                        _17272 = _16438;
                        _17271 = _16437;
                        continue;
                    }
                    float3 _7207 = (_328._m29[_16436]._m1.xyz * _328._m29[_16436]._m1.w) * _328._m13;
                    float3 _7220 = powr(fast::max(mix(float3(dot(_7207, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7207, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17417 = _16643;
                    _17272 = _16438 + ((_7220 * _16616) * _6702);
                    _17271 = _16437 + (((_7220 * _6702) * _14863.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6656 + _3451), _16368)), _16367.w));
                }
                _16445 = _16437;
                _16440 = _16438;
                _16439 = _4491;
            }
            else
            {
                _16445 = float3(0.0);
                _16440 = float3(0.0);
                _16439 = float3(0.0);
            }
            float3 _16454;
            float3 _16455;
            float3 _16456;
            if (_4040 > 0.0)
            {
                float3 _4078 = float3(_4040);
                bool _7272;
                if (_3466)
                {
                    _7272 = (_1002._m7 & 120) == 0;
                }
                else
                {
                    _7272 = _3466;
                }
                float3 _7275 = fast::normalize(_3446._m1);
                float3 _16442;
                _16442 = float3(0.0);
                float3 _17273;
                for (int _16441 = 0; _16441 < _328._m27; _16442 = _17273, _16441++)
                {
                    float _7288 = dot(_328._m29[_16441]._m0.xyz, _7275);
                    float _16594;
                    if (_7272)
                    {
                        _16594 = fast::max(0.0, _7288);
                    }
                    else
                    {
                        _16594 = abs(_7288);
                    }
                    if (_16594 <= 0.0)
                    {
                        _17273 = _16442;
                        continue;
                    }
                    float _16596;
                    if (_328._m29[_16441]._m5 > 0.0)
                    {
                        _16596 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16441]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16596 = 1.0;
                    }
                    float _16609;
                    if (_16596 > 0.0)
                    {
                        float _16599;
                        do
                        {
                            int _7404 = _328._m29[_16441]._m3 - 1;
                            if (_7404 < 0)
                            {
                                _16599 = 1.0;
                                break;
                            }
                            float4 _7485 = _328._m29[_16441]._m7[_7404] * float4(_3446._m0 + (_7275 * _328._m29[_16441]._m2[_7404 / 4][spvSMod(_7404, 4)]), 1.0);
                            float _7488 = _7485.x * 0.5;
                            float _7489 = _7488 + 0.5;
                            float _7492 = _7485.y * 0.5;
                            float _7493 = 0.5 - _7492;
                            float _7495 = _7485.z;
                            float _7513 = fast::min(fast::min(_7489, _7493), fast::min(0.5 - _7488, _7492 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7513, 0.0) || _7513 < 0.0))
                            {
                                _16599 = 1.0;
                                break;
                            }
                            float4 _7440 = float4(_7489, _7493, float(_328._m29[_16441]._m4 + _7404), _7495);
                            float _7442 = _1854.sample_compare(_1854Smplr, _7440.xy, uint(rint(_7440.z)), _7495);
                            float _16598;
                            if (_328._m29[_16441]._m6 > 0.0)
                            {
                                _16598 = mix(1.0, _7442, fast::clamp(_7513 / _328._m29[_16441]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16598 = _7442;
                            }
                            _16599 = _16598;
                            break;
                        } while(false);
                        _16609 = _16596 * _16599;
                    }
                    else
                    {
                        _16609 = _16596;
                    }
                    float3 _7535 = (_328._m29[_16441]._m1.xyz * _328._m29[_16441]._m1.w) * _328._m13;
                    _17273 = _16442 + ((powr(fast::max(mix(float3(dot(_7535, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7535, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16594) * _16609);
                }
                _16456 = mix(_16439, _3446._m9, _4078);
                _16455 = mix(_16440, _3446._m10 + _16442, _4078);
                _16454 = _16445 * (1.0 - _4040);
            }
            else
            {
                _16456 = _16439;
                _16455 = _16440;
                _16454 = _16445;
            }
            float _16504;
            do
            {
                if (_328._m43.x <= 0.0)
                {
                    _16504 = 1.0;
                    break;
                }
                float4 _7575 = _328._m42 * float4(_3446._m0, 1.0);
                float _7577 = _7575.w;
                if (_7577 > 0.0)
                {
                    float2 _7594 = float2(((_7575.x / _7577) * 0.5) + 0.5, 0.5 - ((_7575.y / _7577) * 0.5));
                    bool _7597 = all(_7594 >= float2(0.0));
                    bool _7603;
                    if (_7597)
                    {
                        _7603 = all(_7594 <= float2(1.0));
                    }
                    else
                    {
                        _7603 = _7597;
                    }
                    if (_7603)
                    {
                        float4 _7607 = _1487.sample(_1487Smplr, _7594, level(0.0));
                        if (abs(_7607.y - _7577) < ((0.02999999932944774627685546875 * _7577) + 0.0500000007450580596923828125))
                        {
                            _16504 = _7607.x;
                            break;
                        }
                    }
                }
                float _16503;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16503 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16503 = gl_FragCoord.z;
                }
                float _7653 = (_328._m9.x * _328._m9.y) / ((_16503 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7662 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7662.y - _7653) < ((0.02999999932944774627685546875 * _7653) + 0.0500000007450580596923828125))
                {
                    _16504 = _7662.x;
                    break;
                }
                _16504 = 1.0;
                break;
            } while(false);
            float4 _3586 = out.m_3440;
            float3 _7699 = powr(fast::max((powr(fast::max(_3586.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16456 * (1.0 - (in.m_3382 * _328._m16))) * _16504) + _16455)) + _16454, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3440.x = _7699.x;
            out.m_3440.y = _7699.y;
            out.m_3440.z = _7699.z;
            float4 _3599 = out.m_3440;
            float _7707 = _328._m6.w * _328._m34;
            float3 _7781 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7782 = -_7781;
            float _7734 = _7782.z;
            float _7738 = fast::min(_7734, _3446._m0.z);
            float _7742 = fast::max(_7734, _3446._m0.z);
            float _7745 = _7742 - _7738;
            float _16585;
            if (_7745 > 1.0)
            {
                _16585 = ((fast::min(_7742, _328._m35) - fast::min(_7738, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7738, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7742, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7745;
            }
            else
            {
                _16585 = exp((-fast::max((0.5 * (_7738 + _7742)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3612 = mix(_3599.xyz, _328._m6.xyz, float3(_7707 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3456 * mix(_16585, 1.0, _328._m36))));
            out.m_3440.x = _3612.x;
            out.m_3440.y = _3612.y;
            out.m_3440.z = _3612.z;
            float _16590;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16590 = 0.0;
                    break;
                }
                float _16586;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16586 = 0.0;
                        break;
                    }
                    _16586 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7782, _3446._m0));
                    break;
                } while(false);
                float _16589;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16589 = 0.0;
                        break;
                    }
                    float _16588;
                    _16588 = 0.0;
                    for (int _16587 = 0; _16587 < 16; )
                    {
                        float2 _7949 = mix(_7782.xy, _3446._m0.xy, float2((float(_16587) + 0.5) * 0.0625));
                        float2 _7960 = fast::min(_7949 - _328._m8.xy, _328._m8.zw - _7949);
                        _16588 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_7960.x, _7960.y)));
                        _16587++;
                        continue;
                    }
                    _16589 = 1.0 - exp(-(((_16588 * 0.375) * distance(_7782.xy, _3446._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16590 = _328._m6.w * fast::max(_16586, _16589);
                break;
            } while(false);
            if (_16590 > 0.0)
            {
                float4 _3628 = out.m_3440;
                float3 _8000 = fast::normalize(_3446._m0 + _7781);
                float4 _8034 = _901.sample(_901Smplr, float3(-_8000.x, _8000.yz));
                float _8057 = fast::max(dot(_8000, _328._m31.xyz), 0.0);
                float _8061 = 1.0 - abs(_8000.z);
                float _16592;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16592 = 0.0;
                        break;
                    }
                    float3 _8116 = fast::normalize(_8000);
                    float _8118 = _8116.z;
                    float _16591;
                    if (_8118 > 0.0)
                    {
                        _16591 = fast::clamp((fast::max(_328._m35 - _7734, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7734, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8118 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16591 = 1.0;
                    }
                    _16592 = (_7707 * (1.0 - smoothstep(0.0, _328._m7.z, _8118))) * mix(_16591, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3636 = mix(_3628.xyz, mix((_8034.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8057 * _8057) * _8057) * _8057) * _8061) * _8061) + (0.5 * powr(_8057, 64.0)))), _328._m6.xyz, float3(fast::max(_16592, _328._m6.w * _328._m30.w))), float3(_16590));
                out.m_3440.x = _3636.x;
                out.m_3440.y = _3636.y;
                out.m_3440.z = _3636.z;
            }
        }
        else
        {
            float4 _15435;
            if ((_1002._m14 & 33554432) == 33554432)
            {
                float3 _8248 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8249 = -_8248;
                float3 _8204 = fast::normalize(_3446._m0 + _8248);
                float3 _8209 = faceforward(fast::normalize(_3446._m1), _8204, _3446._m1);
                float _8214 = fast::clamp(1.0 + dot(_8209, _8204), 0.0, 1.0);
                float3 _8217 = reflect(_8204, _8209);
                float4 _8265 = _901.sample(_901Smplr, float3(-_8217.x, _8217.yz));
                float _8288 = fast::max(dot(_8217, _328._m31.xyz), 0.0);
                float _8292 = 1.0 - abs(_8217.z);
                float _15434;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15434 = 0.0;
                        break;
                    }
                    float3 _8347 = fast::normalize(_8217);
                    float _8349 = _8347.z;
                    float _15433;
                    if (_8349 > 0.0)
                    {
                        float _8353 = _8249.z;
                        _15433 = fast::clamp((fast::max(_328._m35 - _8353, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8353, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8349 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15433 = 1.0;
                    }
                    _15434 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8349))) * mix(_15433, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8276 = mix((_8265.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8288 * _8288) * _8288) * _8288) * _8292) * _8292) + (0.5 * powr(_8288, 64.0)))), _328._m6.xyz, float3(fast::max(_15434, _328._m6.w * _328._m30.w)));
                _15435 = float4(_8276, mix(0.07999999821186065673828125, 1.0, (((_8214 * _8214) * _8214) * _8214) * _8214)) * _3446._m8;
            }
            else
            {
                float4 _15432;
                do
                {
                    if ((_1002._m14 & 2048) == 2048)
                    {
                        _15432 = mix(_1117.sample(_1117Smplr, _3446._m6), _1121.sample(_1121Smplr, _3446._m6), float4(_1002._m21));
                        break;
                    }
                    _15432 = _1117.sample(_1117Smplr, _3446._m6);
                    break;
                } while(false);
                _15435 = _15432 * _3446._m8;
            }
            float4 _15438;
            if (_328._m26 == 2)
            {
                float3 _15436;
                do
                {
                    int3 _8511 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8538 = (((((_8511.z * int(_328._m5._m3.y)) + _8511.y) * int(_328._m5._m3.x)) + _8511.x) * 2) + 1;
                    if (_1330._m0[_8538] < 3)
                    {
                        _15436 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_8538] < 6)
                        {
                            _15436 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_8538] < 9)
                            {
                                _15436 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15436 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8460 = _15436 * (0.5 + dot(_15435.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15127 = _15435;
                _15127.x = _8460.x;
                _15127.y = _8460.y;
                _15127.z = _8460.z;
                _15438 = _15127;
            }
            else
            {
                _15438 = _15435;
            }
            out.m_3440 = _15438;
            if ((_1002._m14 & 65536) == 65536)
            {
                float _8583 = fast::clamp((_3456 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15638;
                float3 _15639;
                float3 _15644;
                if (_8583 < 1.0)
                {
                    float4 _15566;
                    float3 _15567;
                    if ((_1002._m14 & 131072) == 131072)
                    {
                        _15567 = fast::normalize(_3446._m3);
                        _15566 = float4(_15438.xyz, powr(1.0 + _1002._m11, 4.0));
                    }
                    else
                    {
                        float3 _8715 = float3(_3446._m6, 1.0);
                        float3 _8726 = float3(_1002._m9, _1002._m9, 1.0);
                        float3 _8750 = float3(_3446._m6, 2.0);
                        float4 _8751 = _978.sample(_978Smplr, _8750.xy, uint(rint(_8750.z)));
                        float2 _8783;
                        _8783.x = _978.calculate_clamped_lod(_978Smplr, _3446._m6);
                        _8783.y = _978.calculate_unclamped_lod(_978Smplr, _3446._m6);
                        float _8805 = powr(1.0 + (_1002._m11 * _8751.w), 4.0);
                        _15567 = fast::normalize(float3x3(_3446._m4, _3446._m5, _3446._m3) * (((_978.sample(_978Smplr, _8715.xy, uint(rint(_8715.z))).xyz * 2.0) - float3(1.0)) * _8726));
                        _15566 = float4(_8751.xyz * _1002._m10, _8805 * fast::min(1.0 / (1.0 + (_8805 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8715.xy, uint(rint(_8715.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8726), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8805 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8715.xy, uint(rint(_8715.z)), level(fast::max(1.0, _8783.x))).xyz * 2.0) - float3(1.0)) * _8726), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8857 = powr(fast::max(_15566.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15142;
                    _15142.x = _8857.x;
                    _15142.y = _8857.y;
                    _15142.z = _8857.z;
                    float _8865 = fract(sin(dot(_3446._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8595 = sin(_8865);
                    float _8597 = cos(_8865);
                    float3 _8980 = fast::normalize(_3446._m1);
                    float _9001 = 0.5 * _8980.z;
                    float4 _9039 = _1419.sample(_1419Smplr, _3446._m7);
                    float4 _9046 = _1419.sample(_1419Smplr, _3446._m7);
                    float _9011 = fast::max(0.25, _9039.y) * (1.0 - (_9046.x * _328._m16));
                    float3 _15569;
                    _15569 = float3(0.0);
                    for (int _15568 = 0; _15568 < _328._m27; )
                    {
                        float3 _9099 = (_328._m29[_15568]._m1.xyz * _328._m29[_15568]._m1.w) * _328._m13;
                        _15569 += (powr(fast::max(mix(float3(dot(_9099, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9099, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15568]._m0.z, 0.0));
                        _15568++;
                        continue;
                    }
                    float3 _9034 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _8980, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9011, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9001)) + (((_15569 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9011), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9001));
                    float3 _15581;
                    float3 _15584;
                    if (_328._m23 == 0)
                    {
                        int3 _9140 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9161 = ((((_9140.z * int(_328._m5._m3.y)) + _9140.y) * int(_328._m5._m3.x)) + _9140.x) * 2;
                        int _9167 = _9161 + 1;
                        float3 _15582;
                        float3 _15585;
                        _15585 = float3(0.0);
                        _15582 = float3(0.0);
                        float3 _16285;
                        float3 _16286;
                        for (int _15570 = 0; _15570 < _1330._m0[_9167]; _15585 = _16286, _15582 = _16285, _15570++)
                        {
                            int _8910 = _1330._m0[_9161] + _15570;
                            do
                            {
                                float3 _9204 = _2935._m1[_1347._m0[_8910]]._m0.xyz - _3446._m0;
                                float _9213 = fast::clamp(1.0 - (length(_9204) / _2935._m1[_1347._m0[_8910]]._m0.w), 0.0, 1.0);
                                if (_9213 <= 0.0)
                                {
                                    _16286 = _15585;
                                    _16285 = _15582;
                                    break;
                                }
                                float3 _9227 = fast::normalize(_328._m2 * float4(_9204, 0.0)).xyz;
                                float _9242 = dot(_9227, _15567);
                                float _16133;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16133 = abs(_9242);
                                }
                                else
                                {
                                    _16133 = fast::max(0.0, _9242);
                                }
                                if ((_9213 * _16133) <= 0.0)
                                {
                                    _16286 = _15585;
                                    _16285 = _15582;
                                    break;
                                }
                                float3 _9314 = (_2935._m1[_1347._m0[_8910]]._m1.xyz * _2935._m1[_1347._m0[_8910]]._m1.w) * _328._m13;
                                float3 _9327 = powr(fast::max(mix(float3(dot(_9314, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9314, float3(_328._m14)) * _9213, float3(0.0)), float3(2.2000000476837158203125));
                                float _16191;
                                do
                                {
                                    if (_2935._m1[_1347._m0[_8910]]._m2.x < 0.0)
                                    {
                                        _16191 = 1.0;
                                        break;
                                    }
                                    float2 _9390 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _9397 = _2935._m1[_1347._m0[_8910]]._m2 / _9390;
                                    float3 _9407 = _3446._m0 - _2935._m1[_1347._m0[_8910]]._m0.xyz;
                                    float _9419 = ((_2935._m1[_1347._m0[_8910]]._m0.w * 3.0) * (length(_9407) / _2935._m1[_1347._m0[_8910]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9441 = (_3446._m0 + ((_3446._m1 * _9419) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_9407)), 0.0)))) - _2935._m1[_1347._m0[_8910]]._m0.xyz;
                                    float _9447 = length(_9441) / _2935._m1[_1347._m0[_8910]]._m0.w;
                                    float3 _9578 = abs(_9441);
                                    float _9580 = _9578.x;
                                    float _9582 = _9578.y;
                                    bool _9583 = _9580 >= _9582;
                                    bool _9591;
                                    if (_9583)
                                    {
                                        _9591 = _9580 >= _9578.z;
                                    }
                                    else
                                    {
                                        _9591 = _9583;
                                    }
                                    int _16136;
                                    if (_9591)
                                    {
                                        _16136 = (_9441.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9617 = _9582 >= _9580;
                                        bool _9625;
                                        if (_9617)
                                        {
                                            _9625 = _9582 >= _9578.z;
                                        }
                                        else
                                        {
                                            _9625 = _9617;
                                        }
                                        int _16138;
                                        if (_9625)
                                        {
                                            _16138 = (_9441.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16138 = (_9441.z > 0.0) ? 4 : 5;
                                        }
                                        _16136 = _16138;
                                    }
                                    float3 _16141;
                                    float3 _16146;
                                    if (_16136 == 0)
                                    {
                                        _16146 = float3(0.0, -1.0, 0.0);
                                        _16141 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16142;
                                        float3 _16147;
                                        if (_16136 == 1)
                                        {
                                            _16147 = float3(0.0, -1.0, 0.0);
                                            _16142 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16143;
                                            float3 _16148;
                                            if (_16136 == 2)
                                            {
                                                _16148 = float3(0.0, 0.0, 1.0);
                                                _16143 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9689 = _16136 == 3;
                                                float3 _16144;
                                                if (_9689)
                                                {
                                                    _16144 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16144 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16136 == 4));
                                                }
                                                _16148 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9689));
                                                _16143 = _16144;
                                            }
                                            _16147 = _16148;
                                            _16142 = _16143;
                                        }
                                        _16146 = _16147;
                                        _16141 = _16142;
                                    }
                                    float2 _9459 = float2(0.5) / _9390;
                                    float2 _9462 = _9397 + _9459;
                                    float2 _9468 = (_9397 + float2(0.03125)) - _9459;
                                    float _9475 = _9213 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                    int _16151;
                                    if (_9475 > 0.300000011920928955078125)
                                    {
                                        _16151 = 1;
                                    }
                                    else
                                    {
                                        _16151 = (_9475 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9488 = max(1, (_328._m18 / _16151));
                                    float _16153;
                                    _16153 = 0.0;
                                    float _9562;
                                    for (int _16152 = 0; _16152 < _9488; _16153 = _9562, _16152++)
                                    {
                                        float3 _9534 = _9441 + (((_16141 * ((_8597 * _2551[_16152].x) - (_8595 * _2551[_16152].y))) - (_16146 * ((_8595 * _2551[_16152].x) + (_8597 * _2551[_16152].y)))) * _9419);
                                        float3 _9706 = abs(_9534);
                                        float _9708 = _9706.x;
                                        float _9710 = _9706.y;
                                        bool _9711 = _9708 >= _9710;
                                        bool _9719;
                                        if (_9711)
                                        {
                                            _9719 = _9708 >= _9706.z;
                                        }
                                        else
                                        {
                                            _9719 = _9711;
                                        }
                                        float _16154;
                                        float _16159;
                                        float _16164;
                                        int _16169;
                                        if (_9719)
                                        {
                                            bool _9725 = _9534.x > 0.0;
                                            float _16155;
                                            if (_9725)
                                            {
                                                _16155 = -_9534.z;
                                            }
                                            else
                                            {
                                                _16155 = _9534.z;
                                            }
                                            _16169 = _9725 ? 0 : 1;
                                            _16164 = _9708;
                                            _16159 = -_9534.y;
                                            _16154 = _16155;
                                        }
                                        else
                                        {
                                            bool _9745 = _9710 >= _9708;
                                            bool _9753;
                                            if (_9745)
                                            {
                                                _9753 = _9710 >= _9706.z;
                                            }
                                            else
                                            {
                                                _9753 = _9745;
                                            }
                                            float _16156;
                                            float _16161;
                                            float _16166;
                                            int _16171;
                                            if (_9753)
                                            {
                                                bool _9759 = _9534.y > 0.0;
                                                float _16162;
                                                if (_9759)
                                                {
                                                    _16162 = _9534.z;
                                                }
                                                else
                                                {
                                                    _16162 = -_9534.z;
                                                }
                                                _16171 = _9759 ? 2 : 3;
                                                _16166 = _9710;
                                                _16161 = _16162;
                                                _16156 = _9534.x;
                                            }
                                            else
                                            {
                                                bool _9777 = _9534.z > 0.0;
                                                float _16158;
                                                if (_9777)
                                                {
                                                    _16158 = _9534.x;
                                                }
                                                else
                                                {
                                                    _16158 = -_9534.x;
                                                }
                                                _16171 = _9777 ? 4 : 5;
                                                _16166 = _9706.z;
                                                _16161 = -_9534.y;
                                                _16156 = _16158;
                                            }
                                            _16169 = _16171;
                                            _16164 = _16166;
                                            _16159 = _16161;
                                            _16154 = _16156;
                                        }
                                        float2 _9802 = (float2(_16154, _16159) / float2(2.0 * _16164)) + float2(0.5);
                                        _9802.y = 1.0 - _9802.y;
                                        float3 _9558 = float3(fast::clamp(_9397 + (_9802 * float2(0.03125)), _9462, _9468), _9447);
                                        float _16174;
                                        do
                                        {
                                            if (_16169 == 0)
                                            {
                                                _16174 = _2284.sample_compare(_2284Smplr, _9558.xy, _9447);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16169 == 1)
                                                {
                                                    _16174 = _2295.sample_compare(_2295Smplr, _9558.xy, _9447);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16169 == 2)
                                                    {
                                                        _16174 = _2306.sample_compare(_2306Smplr, _9558.xy, _9447);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16169 == 3)
                                                        {
                                                            _16174 = _2317.sample_compare(_2317Smplr, _9558.xy, _9447);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16169 == 4)
                                                            {
                                                                _16174 = _2328.sample_compare(_2328Smplr, _9558.xy, _9447);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16174 = _2335.sample_compare(_2335Smplr, _9558.xy, _9447);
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
                                        _9562 = _16153 + _16174;
                                    }
                                    _16191 = _16153 / float(_9488);
                                    break;
                                } while(false);
                                if (_16191 <= 0.0)
                                {
                                    _16286 = _15585;
                                    _16285 = _15582;
                                    break;
                                }
                                _16286 = _15585 + ((_9327 * _16133) * _16191);
                                _16285 = _15582 + (((_9327 * _16191) * _15142.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9227 + _3451), _15567)), _15566.w));
                                break;
                            } while(false);
                        }
                        _15584 = _15585;
                        _15581 = _15582;
                    }
                    else
                    {
                        _15584 = float3(0.0);
                        _15581 = float3(0.0);
                    }
                    float3 _15580;
                    float3 _15583;
                    _15583 = _15584;
                    _15580 = _15581;
                    spvUnsafeArray<uint4, 4> _8878;
                    float3 _17093;
                    float3 _17094;
                    for (int _15571 = 0; _15571 < _2965._m0; _15583 = _17094, _15580 = _17093, _15571++)
                    {
                        _8878[0] = _2972._m0[0u];
                        _8878[1] = _2972._m0[1u];
                        _8878[2] = _2972._m0[2u];
                        _8878[3] = _2972._m0[3u];
                        if ((_8878[_15571 >> 7][(_15571 >> 5) & 3] & (1u << uint(_15571 & 31))) != 0u)
                        {
                            float3 _16105;
                            float3 _16106;
                            do
                            {
                                float3 _9928 = _2965._m1[_15571]._m0.xyz - _3446._m0;
                                float _9937 = fast::clamp(1.0 - (length(_9928) / _2965._m1[_15571]._m0.w), 0.0, 1.0);
                                if (_9937 <= 0.0)
                                {
                                    _16106 = _15583;
                                    _16105 = _15580;
                                    break;
                                }
                                float3 _9951 = fast::normalize(_328._m2 * float4(_9928, 0.0)).xyz;
                                float _9966 = dot(_9951, _15567);
                                float _15953;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _15953 = abs(_9966);
                                }
                                else
                                {
                                    _15953 = fast::max(0.0, _9966);
                                }
                                if ((_9937 * _15953) <= 0.0)
                                {
                                    _16106 = _15583;
                                    _16105 = _15580;
                                    break;
                                }
                                float3 _10038 = (_2965._m1[_15571]._m1.xyz * _2965._m1[_15571]._m1.w) * _328._m13;
                                float3 _10051 = powr(fast::max(mix(float3(dot(_10038, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10038, float3(_328._m14)) * _9937, float3(0.0)), float3(2.2000000476837158203125));
                                float _16011;
                                do
                                {
                                    if (_2965._m1[_15571]._m2.x < 0.0)
                                    {
                                        _16011 = 1.0;
                                        break;
                                    }
                                    float2 _10114 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _10121 = _2965._m1[_15571]._m2 / _10114;
                                    float3 _10131 = _3446._m0 - _2965._m1[_15571]._m0.xyz;
                                    float _10143 = ((_2965._m1[_15571]._m0.w * 3.0) * (length(_10131) / _2965._m1[_15571]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10165 = (_3446._m0 + ((_3446._m1 * _10143) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_10131)), 0.0)))) - _2965._m1[_15571]._m0.xyz;
                                    float _10171 = length(_10165) / _2965._m1[_15571]._m0.w;
                                    float3 _10302 = abs(_10165);
                                    float _10304 = _10302.x;
                                    float _10306 = _10302.y;
                                    bool _10307 = _10304 >= _10306;
                                    bool _10315;
                                    if (_10307)
                                    {
                                        _10315 = _10304 >= _10302.z;
                                    }
                                    else
                                    {
                                        _10315 = _10307;
                                    }
                                    int _15956;
                                    if (_10315)
                                    {
                                        _15956 = (_10165.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10341 = _10306 >= _10304;
                                        bool _10349;
                                        if (_10341)
                                        {
                                            _10349 = _10306 >= _10302.z;
                                        }
                                        else
                                        {
                                            _10349 = _10341;
                                        }
                                        int _15958;
                                        if (_10349)
                                        {
                                            _15958 = (_10165.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15958 = (_10165.z > 0.0) ? 4 : 5;
                                        }
                                        _15956 = _15958;
                                    }
                                    float3 _15961;
                                    float3 _15966;
                                    if (_15956 == 0)
                                    {
                                        _15966 = float3(0.0, -1.0, 0.0);
                                        _15961 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15962;
                                        float3 _15967;
                                        if (_15956 == 1)
                                        {
                                            _15967 = float3(0.0, -1.0, 0.0);
                                            _15962 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15963;
                                            float3 _15968;
                                            if (_15956 == 2)
                                            {
                                                _15968 = float3(0.0, 0.0, 1.0);
                                                _15963 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10413 = _15956 == 3;
                                                float3 _15964;
                                                if (_10413)
                                                {
                                                    _15964 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15964 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15956 == 4));
                                                }
                                                _15968 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10413));
                                                _15963 = _15964;
                                            }
                                            _15967 = _15968;
                                            _15962 = _15963;
                                        }
                                        _15966 = _15967;
                                        _15961 = _15962;
                                    }
                                    float2 _10183 = float2(0.5) / _10114;
                                    float2 _10186 = _10121 + _10183;
                                    float2 _10192 = (_10121 + float2(0.03125)) - _10183;
                                    float _10199 = _9937 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                    int _15971;
                                    if (_10199 > 0.300000011920928955078125)
                                    {
                                        _15971 = 1;
                                    }
                                    else
                                    {
                                        _15971 = (_10199 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10212 = max(1, (_328._m18 / _15971));
                                    float _15973;
                                    _15973 = 0.0;
                                    float _10286;
                                    for (int _15972 = 0; _15972 < _10212; _15973 = _10286, _15972++)
                                    {
                                        float3 _10258 = _10165 + (((_15961 * ((_8597 * _2551[_15972].x) - (_8595 * _2551[_15972].y))) - (_15966 * ((_8595 * _2551[_15972].x) + (_8597 * _2551[_15972].y)))) * _10143);
                                        float3 _10430 = abs(_10258);
                                        float _10432 = _10430.x;
                                        float _10434 = _10430.y;
                                        bool _10435 = _10432 >= _10434;
                                        bool _10443;
                                        if (_10435)
                                        {
                                            _10443 = _10432 >= _10430.z;
                                        }
                                        else
                                        {
                                            _10443 = _10435;
                                        }
                                        float _15974;
                                        float _15979;
                                        float _15984;
                                        int _15989;
                                        if (_10443)
                                        {
                                            bool _10449 = _10258.x > 0.0;
                                            float _15975;
                                            if (_10449)
                                            {
                                                _15975 = -_10258.z;
                                            }
                                            else
                                            {
                                                _15975 = _10258.z;
                                            }
                                            _15989 = _10449 ? 0 : 1;
                                            _15984 = _10432;
                                            _15979 = -_10258.y;
                                            _15974 = _15975;
                                        }
                                        else
                                        {
                                            bool _10469 = _10434 >= _10432;
                                            bool _10477;
                                            if (_10469)
                                            {
                                                _10477 = _10434 >= _10430.z;
                                            }
                                            else
                                            {
                                                _10477 = _10469;
                                            }
                                            float _15976;
                                            float _15981;
                                            float _15986;
                                            int _15991;
                                            if (_10477)
                                            {
                                                bool _10483 = _10258.y > 0.0;
                                                float _15982;
                                                if (_10483)
                                                {
                                                    _15982 = _10258.z;
                                                }
                                                else
                                                {
                                                    _15982 = -_10258.z;
                                                }
                                                _15991 = _10483 ? 2 : 3;
                                                _15986 = _10434;
                                                _15981 = _15982;
                                                _15976 = _10258.x;
                                            }
                                            else
                                            {
                                                bool _10501 = _10258.z > 0.0;
                                                float _15978;
                                                if (_10501)
                                                {
                                                    _15978 = _10258.x;
                                                }
                                                else
                                                {
                                                    _15978 = -_10258.x;
                                                }
                                                _15991 = _10501 ? 4 : 5;
                                                _15986 = _10430.z;
                                                _15981 = -_10258.y;
                                                _15976 = _15978;
                                            }
                                            _15989 = _15991;
                                            _15984 = _15986;
                                            _15979 = _15981;
                                            _15974 = _15976;
                                        }
                                        float2 _10526 = (float2(_15974, _15979) / float2(2.0 * _15984)) + float2(0.5);
                                        _10526.y = 1.0 - _10526.y;
                                        float3 _10282 = float3(fast::clamp(_10121 + (_10526 * float2(0.03125)), _10186, _10192), _10171);
                                        float _15994;
                                        do
                                        {
                                            if (_15989 == 0)
                                            {
                                                _15994 = _2284.sample_compare(_2284Smplr, _10282.xy, _10171);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15989 == 1)
                                                {
                                                    _15994 = _2295.sample_compare(_2295Smplr, _10282.xy, _10171);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15989 == 2)
                                                    {
                                                        _15994 = _2306.sample_compare(_2306Smplr, _10282.xy, _10171);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15989 == 3)
                                                        {
                                                            _15994 = _2317.sample_compare(_2317Smplr, _10282.xy, _10171);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15989 == 4)
                                                            {
                                                                _15994 = _2328.sample_compare(_2328Smplr, _10282.xy, _10171);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15994 = _2335.sample_compare(_2335Smplr, _10282.xy, _10171);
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
                                        _10286 = _15973 + _15994;
                                    }
                                    _16011 = _15973 / float(_10212);
                                    break;
                                } while(false);
                                if (_16011 <= 0.0)
                                {
                                    _16106 = _15583;
                                    _16105 = _15580;
                                    break;
                                }
                                _16106 = _15583 + ((_10051 * _15953) * _16011);
                                _16105 = _15580 + (((_10051 * _16011) * _15142.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9951 + _3451), _15567)), _15566.w));
                                break;
                            } while(false);
                            _17094 = _16106;
                            _17093 = _16105;
                        }
                        else
                        {
                            _17094 = _15583;
                            _17093 = _15580;
                        }
                    }
                    float3 _15634;
                    do
                    {
                        float4 _10702 = _1404.sample(_1404Smplr, _3446._m7);
                        float3 _10710 = ((_10702.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10628 = length(_10710);
                        if (_10628 == 0.0)
                        {
                            _15634 = _15583;
                            break;
                        }
                        float _10654 = _10628 * ((dot(_3446._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10710)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10654 == 0.0)
                        {
                            _15634 = _15583;
                            break;
                        }
                        float3 _10670 = (_3446._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10725 = floor(_10670);
                        float3 _10728 = _10670 - _10725;
                        float3 _10736 = (_10728 * _10728) * (float3(3.0) - (_10728 * 2.0));
                        float3 _10810 = fract(_10725 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10819 = _10810 + float3(dot(_10810, _10810.yxz + float3(19.1900005340576171875)));
                        float _10821 = _10819.x;
                        float _10823 = _10819.y;
                        float _10826 = _10819.z;
                        float3 _10853 = fract((_10725 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10862 = _10853 + float3(dot(_10853, _10853.yxz + float3(19.1900005340576171875)));
                        float _10864 = _10862.x;
                        float _10866 = _10862.y;
                        float _10869 = _10862.z;
                        float _10750 = _10736.x;
                        float3 _10896 = fract((_10725 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10905 = _10896 + float3(dot(_10896, _10896.yxz + float3(19.1900005340576171875)));
                        float _10907 = _10905.x;
                        float _10909 = _10905.y;
                        float _10912 = _10905.z;
                        float3 _10939 = fract((_10725 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10948 = _10939 + float3(dot(_10939, _10939.yxz + float3(19.1900005340576171875)));
                        float _10950 = _10948.x;
                        float _10952 = _10948.y;
                        float _10955 = _10948.z;
                        float _10768 = _10736.z;
                        float3 _10982 = fract((_10725 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10991 = _10982 + float3(dot(_10982, _10982.yxz + float3(19.1900005340576171875)));
                        float _10993 = _10991.x;
                        float _10995 = _10991.y;
                        float _10998 = _10991.z;
                        float3 _11025 = fract((_10725 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11034 = _11025 + float3(dot(_11025, _11025.yxz + float3(19.1900005340576171875)));
                        float _11036 = _11034.x;
                        float _11038 = _11034.y;
                        float _11041 = _11034.z;
                        float3 _11068 = fract((_10725 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11077 = _11068 + float3(dot(_11068, _11068.yxz + float3(19.1900005340576171875)));
                        float _11079 = _11077.x;
                        float _11081 = _11077.y;
                        float _11084 = _11077.z;
                        float3 _11111 = fract((_10725 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11120 = _11111 + float3(dot(_11111, _11111.yxz + float3(19.1900005340576171875)));
                        float _11122 = _11120.x;
                        float _11124 = _11120.y;
                        float _11127 = _11120.z;
                        float _10805 = mix(mix(mix(dot(_10728, float3(-1.0) + (fract(float3((_10821 + _10823) * _10826, (_10821 + _10826) * _10823, (_10823 + _10826) * _10821)) * 2.0)), dot(_10728 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10864 + _10866) * _10869, (_10864 + _10869) * _10866, (_10866 + _10869) * _10864)) * 2.0)), _10750), mix(dot(_10728 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10907 + _10909) * _10912, (_10907 + _10912) * _10909, (_10909 + _10912) * _10907)) * 2.0)), dot(_10728 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10950 + _10952) * _10955, (_10950 + _10955) * _10952, (_10952 + _10955) * _10950)) * 2.0)), _10750), _10768), mix(mix(dot(_10728 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10993 + _10995) * _10998, (_10993 + _10998) * _10995, (_10995 + _10998) * _10993)) * 2.0)), dot(_10728 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11036 + _11038) * _11041, (_11036 + _11041) * _11038, (_11038 + _11041) * _11036)) * 2.0)), _10750), mix(dot(_10728 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11079 + _11081) * _11084, (_11079 + _11084) * _11081, (_11081 + _11084) * _11079)) * 2.0)), dot(_10728 - float3(1.0), float3(-1.0) + (fract(float3((_11122 + _11124) * _11127, (_11122 + _11127) * _11124, (_11124 + _11127) * _11122)) * 2.0)), _10750), _10768), _10736.y);
                        _15634 = _15583 + fast::max(float3(0.0), ((_9034 + _15583) * _10654) * fast::clamp(powr(1.019999980926513671875 - abs(_10805), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11172 = (_1002._m7 & 112) != int(0u);
                    bool _11176 = (_1002._m7 & 8) != int(0u);
                    bool _11179 = _1002._m14 != 0;
                    float3 _15636;
                    float3 _15637;
                    _15637 = _15634;
                    _15636 = _15580;
                    float3 _17107;
                    float3 _17108;
                    float _17253;
                    float _15866;
                    for (int _15635 = 0; _15635 < _328._m27; _15866 = _17253, _15637 = _17108, _15636 = _17107, _15635++)
                    {
                        float3 _11199 = fast::normalize(_328._m2 * float4(_328._m29[_15635]._m0.xyz, 0.0)).xyz;
                        float _11203 = dot(_11199, _15567);
                        float _15834;
                        if ((_11172 || _11176) || _11179)
                        {
                            _15834 = abs(_11203);
                        }
                        else
                        {
                            _15834 = fast::max(0.0, _11203);
                        }
                        if (_15834 <= 0.0)
                        {
                            _17253 = _15866;
                            _17108 = _15637;
                            _17107 = _15636;
                            continue;
                        }
                        float _15882;
                        if (_328._m29[_15635]._m5 > 0.0)
                        {
                            float _11318 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15635]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11318 <= 0.0)
                            {
                                _17253 = _15866;
                                _17108 = _15637;
                                _17107 = _15636;
                                continue;
                            }
                            _15882 = _11318;
                        }
                        else
                        {
                            _15882 = 1.0;
                        }
                        float _15861;
                        do
                        {
                            if (_328._m29[_15635]._m3 == 0)
                            {
                                _15861 = 1.0;
                                break;
                            }
                            float2 _11370 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                            bool _15853;
                            float _15862;
                            int _15837 = 0;
                            for (;;)
                            {
                                if (_15837 < _328._m29[_15635]._m3)
                                {
                                    int _11453 = _15837 / 4;
                                    int _11455 = spvSMod(_15837, 4);
                                    float4 _11471 = _328._m29[_15635]._m7[_15837] * float4(_3446._m0 + (_8980 * _328._m29[_15635]._m2[_11453][_11455]), 1.0);
                                    float _11474 = _11471.x * 0.5;
                                    float _11475 = _11474 + 0.5;
                                    float _11478 = _11471.y * 0.5;
                                    float _11479 = 0.5 - _11478;
                                    float _11481 = _11471.z;
                                    float3 _11482 = float3(_11475, _11479, _11481);
                                    float _11498 = _11370.x * 2.0;
                                    float _11499 = fast::min(fast::min(_11475, _11479), fast::min(0.5 - _11474, _11478 + 0.5)) - _11498;
                                    if ((isunordered(_11499, 0.0) || _11499 < 0.0))
                                    {
                                        _15837++;
                                        continue;
                                    }
                                    float _11547 = float(_328._m29[_15635]._m4 + _15837);
                                    int _15838;
                                    float _15839;
                                    _15839 = 0.0;
                                    _15838 = -1;
                                    float _15860;
                                    for (; _15838 <= 1; _15839 = _15860, _15838++)
                                    {
                                        _15860 = _15839;
                                        for (int _15858 = -1; _15858 <= 1; )
                                        {
                                            float4 _11574 = float4(_11482.xy + (float2(float(_15838), float(_15858)) * _11370), _11547, _11481);
                                            _15860 += _1854.sample_compare(_1854Smplr, _11574.xy, uint(rint(_11574.z)), _11481);
                                            _15858++;
                                            continue;
                                        }
                                    }
                                    float _11588 = _15839 * 0.111111111938953399658203125;
                                    int _11519 = _15837 + 1;
                                    bool _11525 = _328._m29[_15635]._m6 > 0.0;
                                    float _15840;
                                    if ((_11519 == _328._m29[_15635]._m3) && _11525)
                                    {
                                        _15840 = mix(1.0, _11588, fast::clamp(_11499 / _328._m29[_15635]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15840 = _11588;
                                    }
                                    float _11395 = _11499 * 10.0;
                                    bool _11397 = _11395 < 1.0;
                                    bool _11404;
                                    if (_11397)
                                    {
                                        _11404 = _11519 < _328._m29[_15635]._m3;
                                    }
                                    else
                                    {
                                        _11404 = _11397;
                                    }
                                    float _15850;
                                    if (_11404)
                                    {
                                        float4 _11613 = _328._m29[_15635]._m7[_11519] * float4(_3446._m0 + (_8980 * _328._m29[_15635]._m2[_11519 / 4][spvSMod(_11519, 4)]), 1.0);
                                        float _11616 = _11613.x * 0.5;
                                        float _11617 = _11616 + 0.5;
                                        float _11620 = _11613.y * 0.5;
                                        float _11621 = 0.5 - _11620;
                                        float _11623 = _11613.z;
                                        float3 _11624 = float3(_11617, _11621, _11623);
                                        float _11641 = fast::min(fast::min(_11617, _11621), fast::min(0.5 - _11616, _11620 + 0.5)) - _11498;
                                        float _15851;
                                        if (_11641 >= 0.0)
                                        {
                                            float _11689 = float(_328._m29[_15635]._m4 + _11519);
                                            int _15845;
                                            float _15846;
                                            _15846 = 0.0;
                                            _15845 = -1;
                                            float _15857;
                                            for (; _15845 <= 1; _15846 = _15857, _15845++)
                                            {
                                                _15857 = _15846;
                                                for (int _15855 = -1; _15855 <= 1; )
                                                {
                                                    float4 _11716 = float4(_11624.xy + (float2(float(_15845), float(_15855)) * _11370), _11689, _11623);
                                                    _15857 += _1854.sample_compare(_1854Smplr, _11716.xy, uint(rint(_11716.z)), _11623);
                                                    _15855++;
                                                    continue;
                                                }
                                            }
                                            float _11730 = _15846 * 0.111111111938953399658203125;
                                            float _15847;
                                            if (((_15837 + 2) == _328._m29[_15635]._m3) && _11525)
                                            {
                                                _15847 = mix(1.0, _11730, fast::clamp(_11641 / _328._m29[_15635]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15847 = _11730;
                                            }
                                            _15851 = mix(_15847, _15840, _11395);
                                        }
                                        else
                                        {
                                            float _15852;
                                            if (_11525)
                                            {
                                                _15852 = mix(1.0, _15840, _11395);
                                            }
                                            else
                                            {
                                                _15852 = _15840;
                                            }
                                            _15851 = _15852;
                                        }
                                        _15850 = _15851;
                                    }
                                    else
                                    {
                                        _15850 = _15840;
                                    }
                                    _15862 = _15850;
                                    _15853 = true;
                                    break;
                                }
                                else
                                {
                                    _15862 = _15866;
                                    _15853 = false;
                                    break;
                                }
                            }
                            if (_15853)
                            {
                                _15861 = _15862;
                                break;
                            }
                            _15861 = 1.0;
                            break;
                        } while(false);
                        float _11245 = _15882 * _15861;
                        if (_11245 <= 0.0)
                        {
                            _17253 = _15861;
                            _17108 = _15637;
                            _17107 = _15636;
                            continue;
                        }
                        float3 _11750 = (_328._m29[_15635]._m1.xyz * _328._m29[_15635]._m1.w) * _328._m13;
                        float3 _11763 = powr(fast::max(mix(float3(dot(_11750, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11750, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17253 = _15861;
                        _17108 = _15637 + ((_11763 * _15834) * _11245);
                        _17107 = _15636 + (((_11763 * _11245) * _15142.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11199 + _3451), _15567)), _15566.w));
                    }
                    _15644 = _15636;
                    _15639 = _15637;
                    _15638 = _9034;
                }
                else
                {
                    _15644 = float3(0.0);
                    _15639 = float3(0.0);
                    _15638 = float3(0.0);
                }
                float3 _15653;
                float3 _15654;
                float3 _15655;
                if (_8583 > 0.0)
                {
                    float3 _8621 = float3(_8583);
                    bool _11815;
                    if (_3466)
                    {
                        _11815 = (_1002._m7 & 120) == 0;
                    }
                    else
                    {
                        _11815 = _3466;
                    }
                    float3 _11818 = fast::normalize(_3446._m1);
                    float3 _15641;
                    _15641 = float3(0.0);
                    float3 _17109;
                    for (int _15640 = 0; _15640 < _328._m27; _15641 = _17109, _15640++)
                    {
                        float _11831 = dot(_328._m29[_15640]._m0.xyz, _11818);
                        float _15812;
                        if (_11815)
                        {
                            _15812 = fast::max(0.0, _11831);
                        }
                        else
                        {
                            _15812 = abs(_11831);
                        }
                        if (_15812 <= 0.0)
                        {
                            _17109 = _15641;
                            continue;
                        }
                        float _15814;
                        if (_328._m29[_15640]._m5 > 0.0)
                        {
                            _15814 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15640]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15814 = 1.0;
                        }
                        float _15827;
                        if (_15814 > 0.0)
                        {
                            float _15817;
                            do
                            {
                                int _11947 = _328._m29[_15640]._m3 - 1;
                                if (_11947 < 0)
                                {
                                    _15817 = 1.0;
                                    break;
                                }
                                float4 _12028 = _328._m29[_15640]._m7[_11947] * float4(_3446._m0 + (_11818 * _328._m29[_15640]._m2[_11947 / 4][spvSMod(_11947, 4)]), 1.0);
                                float _12031 = _12028.x * 0.5;
                                float _12032 = _12031 + 0.5;
                                float _12035 = _12028.y * 0.5;
                                float _12036 = 0.5 - _12035;
                                float _12038 = _12028.z;
                                float _12056 = fast::min(fast::min(_12032, _12036), fast::min(0.5 - _12031, _12035 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12056, 0.0) || _12056 < 0.0))
                                {
                                    _15817 = 1.0;
                                    break;
                                }
                                float4 _11983 = float4(_12032, _12036, float(_328._m29[_15640]._m4 + _11947), _12038);
                                float _11985 = _1854.sample_compare(_1854Smplr, _11983.xy, uint(rint(_11983.z)), _12038);
                                float _15816;
                                if (_328._m29[_15640]._m6 > 0.0)
                                {
                                    _15816 = mix(1.0, _11985, fast::clamp(_12056 / _328._m29[_15640]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15816 = _11985;
                                }
                                _15817 = _15816;
                                break;
                            } while(false);
                            _15827 = _15814 * _15817;
                        }
                        else
                        {
                            _15827 = _15814;
                        }
                        float3 _12078 = (_328._m29[_15640]._m1.xyz * _328._m29[_15640]._m1.w) * _328._m13;
                        _17109 = _15641 + ((powr(fast::max(mix(float3(dot(_12078, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12078, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15812) * _15827);
                    }
                    _15655 = mix(_15638, _3446._m9, _8621);
                    _15654 = mix(_15639, _3446._m10 + _15641, _8621);
                    _15653 = _15644 * (1.0 - _8583);
                }
                else
                {
                    _15655 = _15638;
                    _15654 = _15639;
                    _15653 = _15644;
                }
                float _15703;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15703 = 1.0;
                        break;
                    }
                    float4 _12118 = _328._m42 * float4(_3446._m0, 1.0);
                    float _12120 = _12118.w;
                    if (_12120 > 0.0)
                    {
                        float2 _12137 = float2(((_12118.x / _12120) * 0.5) + 0.5, 0.5 - ((_12118.y / _12120) * 0.5));
                        bool _12140 = all(_12137 >= float2(0.0));
                        bool _12146;
                        if (_12140)
                        {
                            _12146 = all(_12137 <= float2(1.0));
                        }
                        else
                        {
                            _12146 = _12140;
                        }
                        if (_12146)
                        {
                            float4 _12150 = _1487.sample(_1487Smplr, _12137, level(0.0));
                            if (abs(_12150.y - _12120) < ((0.02999999932944774627685546875 * _12120) + 0.0500000007450580596923828125))
                            {
                                _15703 = _12150.x;
                                break;
                            }
                        }
                    }
                    float _15702;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15702 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15702 = gl_FragCoord.z;
                    }
                    float _12196 = (_328._m9.x * _328._m9.y) / ((_15702 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12205 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12205.y - _12196) < ((0.02999999932944774627685546875 * _12196) + 0.0500000007450580596923828125))
                    {
                        _15703 = _12205.x;
                        break;
                    }
                    _15703 = 1.0;
                    break;
                } while(false);
                float4 _3722 = out.m_3440;
                float3 _12242 = powr(fast::max((powr(fast::max(_3722.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15655 * (1.0 - (in.m_3382 * _328._m16))) * _15703) + _15654, float3(_1002._m19))) + (_15653 * _1002._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3440.x = _12242.x;
                out.m_3440.y = _12242.y;
                out.m_3440.z = _12242.z;
            }
            if ((_1002._m14 & 262144) == 262144)
            {
                float4 _3748 = out.m_3440;
                float3 _3750 = _3748.xyz + (_15438.xyz * _1002._m20);
                out.m_3440.x = _3750.x;
                out.m_3440.y = _3750.y;
                out.m_3440.z = _3750.z;
            }
            float4 _3758 = out.m_3440;
            float4 _15810;
            do
            {
                float _12375 = _328._m6.w * _328._m34;
                float3 _12449 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12450 = -_12449;
                float _12402 = _12450.z;
                float _12406 = fast::min(_12402, _3446._m0.z);
                float _12410 = fast::max(_12402, _3446._m0.z);
                float _12413 = _12410 - _12406;
                float _15787;
                if (_12413 > 1.0)
                {
                    _15787 = ((fast::min(_12410, _328._m35) - fast::min(_12406, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12406, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12410, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12413;
                }
                else
                {
                    _15787 = exp((-fast::max((0.5 * (_12406 + _12410)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12389 = _12375 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3456 * mix(_15787, 1.0, _328._m36));
                float _15792;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15792 = 0.0;
                        break;
                    }
                    float _15788;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15788 = 0.0;
                            break;
                        }
                        _15788 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12450, _3446._m0));
                        break;
                    } while(false);
                    float _15791;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15791 = 0.0;
                            break;
                        }
                        float _15790;
                        _15790 = 0.0;
                        for (int _15789 = 0; _15789 < 16; )
                        {
                            float2 _12617 = mix(_12450.xy, _3446._m0.xy, float2((float(_15789) + 0.5) * 0.0625));
                            float2 _12628 = fast::min(_12617 - _328._m8.xy, _328._m8.zw - _12617);
                            _15790 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12628.x, _12628.y)));
                            _15789++;
                            continue;
                        }
                        _15791 = 1.0 - exp(-(((_15790 * 0.375) * distance(_12450.xy, _3446._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15792 = _328._m6.w * fast::max(_15788, _15791);
                    break;
                } while(false);
                float _15799;
                if ((_1002._m14 & 16777216) == 16777216)
                {
                    _15799 = 1.0 - smoothstep(_1002._m24, _1002._m25, _3456);
                }
                else
                {
                    _15799 = 1.0;
                }
                if ((_1002._m14 & 67108864) == 67108864)
                {
                    float3 _12284 = mix(_3758.xyz, _328._m6.xyz, float3(_12389));
                    float4 _15389;
                    _15389.x = _12284.x;
                    _15389.y = _12284.y;
                    _15389.z = _12284.z;
                    float3 _12668 = fast::normalize(_3446._m0 + _12449);
                    float4 _12702 = _901.sample(_901Smplr, float3(-_12668.x, _12668.yz));
                    float _12725 = fast::max(dot(_12668, _328._m31.xyz), 0.0);
                    float _12729 = 1.0 - abs(_12668.z);
                    float _15805;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15805 = 0.0;
                            break;
                        }
                        float3 _12784 = fast::normalize(_12668);
                        float _12786 = _12784.z;
                        float _15804;
                        if (_12786 > 0.0)
                        {
                            _15804 = fast::clamp((fast::max(_328._m35 - _12402, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12402, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12786 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15804 = 1.0;
                        }
                        _15805 = (_12375 * (1.0 - smoothstep(0.0, _328._m7.z, _12786))) * mix(_15804, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15810 = float4(mix(_15389.xyz, mix((_12702.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12725 * _12725) * _12725) * _12725) * _12729) * _12729) + (0.5 * powr(_12725, 64.0)))), _328._m6.xyz, float3(fast::max(_15805, _328._m6.w * _328._m30.w))), float3(_15792)), _3758.w * _15799);
                    break;
                }
                float4 _15811;
                if (_1002._m26 < 0.0)
                {
                    if (_15799 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12325 = mix(_3758.xyz, _328._m6.xyz, float3(_12389));
                    float4 _15411 = _3758;
                    _15411.x = _12325.x;
                    _15411.y = _12325.y;
                    _15411.z = _12325.z;
                    float3 _12869 = fast::normalize(_3446._m0 + _12449);
                    float4 _12903 = _901.sample(_901Smplr, float3(-_12869.x, _12869.yz));
                    float _12926 = fast::max(dot(_12869, _328._m31.xyz), 0.0);
                    float _12930 = 1.0 - abs(_12869.z);
                    float _15801;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15801 = 0.0;
                            break;
                        }
                        float3 _12985 = fast::normalize(_12869);
                        float _12987 = _12985.z;
                        float _15800;
                        if (_12987 > 0.0)
                        {
                            _15800 = fast::clamp((fast::max(_328._m35 - _12402, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12402, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12987 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15800 = 1.0;
                        }
                        _15801 = (_12375 * (1.0 - smoothstep(0.0, _328._m7.z, _12987))) * mix(_15800, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12338 = mix(_15411.xyz, mix((_12903.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12926 * _12926) * _12926) * _12926) * _12930) * _12930) + (0.5 * powr(_12926, 64.0)))), _328._m6.xyz, float3(fast::max(_15801, _328._m6.w * _328._m30.w))), float3(_15792));
                    float4 _15424 = _15411;
                    _15424.x = _12338.x;
                    _15424.y = _12338.y;
                    _15424.z = _12338.z;
                    _15811 = _15424;
                }
                else
                {
                    _15811 = mix(float4(_1002._m26, _1002._m26, _1002._m26, _1002._m27), _3758, float4(((1.0 - _12389) * (1.0 - _15792)) * _15799));
                }
                _15810 = _15811;
                break;
            } while(false);
            out.m_3440 = _15810;
        }
        if (_328._m26 == 1)
        {
            float3 _16593;
            do
            {
                int3 _13114 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13141 = (((((_13114.z * int(_328._m5._m3.y)) + _13114.y) * int(_328._m5._m3.x)) + _13114.x) * 2) + 1;
                if (_1330._m0[_13141] < 3)
                {
                    _16593 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1330._m0[_13141] < 6)
                    {
                        _16593 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_13141] < 9)
                        {
                            _16593 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16593 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3440.x = _16593.x;
            out.m_3440.y = _16593.y;
            out.m_3440.z = _16593.z;
        }
        break;
    } while(false);
    return out;
}


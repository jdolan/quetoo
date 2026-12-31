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

struct _255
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

struct _323
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _328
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

struct _330
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _323 _m5;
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
    _328 _m29[2];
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

struct _1022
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
    float4 _m34[3];
};

struct _1367
{
    int _m0[1];
};

struct _1384
{
    int _m0[1];
};

struct _2828
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2830
{
    int _m0;
    _2828 _m1[1];
};

struct _2860
{
    int _m0;
    _2828 _m1[1];
};

struct _2867
{
    uint4 _m0[4];
    float _m1;
};

constant float _15621 = {};
constant float3 _15628 = {};
constant float4 _15647 = {};
constant float4 _17511 = {};

constant spvUnsafeArray<float2, 16> _2447 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3433 [[color(0)]];
    float m_3422 [[color(1)]];
};

struct main0_in
{
    float3 m_3439_m0 [[user(locn0)]];
    float3 m_3439_m1 [[user(locn1)]];
    float3 m_3439_m2 [[user(locn2)]];
    float3 m_3439_m3 [[user(locn3)]];
    float3 m_3439_m4 [[user(locn4)]];
    float3 m_3439_m5 [[user(locn5)]];
    float2 m_3439_m6 [[user(locn6)]];
    float3 m_3439_m7 [[user(locn7)]];
    float4 m_3439_m8 [[user(locn8)]];
    float3 m_3439_m9 [[user(locn9)]];
    float3 m_3439_m10 [[user(locn10)]];
    float m_3439_m11 [[user(locn11)]];
    float m_3280 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _330& _332 [[buffer(0)]], constant _2867& _2869 [[buffer(1)]], constant _1022& _1024 [[buffer(2)]], const device _2830& _2832 [[buffer(3)]], const device _2860& _2862 [[buffer(4)]], const device _1367& _1369 [[buffer(5)]], const device _1384& _1386 [[buffer(6)]], texture2d_array<float> _999 [[texture(0)]], depth2d<float> _2180 [[texture(1)]], depth2d<float> _2191 [[texture(2)]], depth2d<float> _2202 [[texture(3)]], depth2d<float> _2213 [[texture(4)]], depth2d<float> _2224 [[texture(5)]], depth2d<float> _2231 [[texture(6)]], texture3d<float> _1443 [[texture(7)]], texture3d<float> _1458 [[texture(8)]], texturecube<float> _894 [[texture(9)]], texture2d<float> _1161 [[texture(10)]], texture2d<float> _1165 [[texture(11)]], depth2d_array<float> _1750 [[texture(12)]], texture2d<float> _1635 [[texture(13)]], sampler _999Smplr [[sampler(0)]], sampler _2180Smplr [[sampler(1)]], sampler _2191Smplr [[sampler(2)]], sampler _2202Smplr [[sampler(3)]], sampler _2213Smplr [[sampler(4)]], sampler _2224Smplr [[sampler(5)]], sampler _2231Smplr [[sampler(6)]], sampler _1443Smplr [[sampler(7)]], sampler _1458Smplr [[sampler(8)]], sampler _894Smplr [[sampler(9)]], sampler _1161Smplr [[sampler(10)]], sampler _1165Smplr [[sampler(11)]], sampler _1750Smplr [[sampler(12)]], sampler _1635Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _255 _3439 = {};
    _3439._m0 = in.m_3439_m0;
    _3439._m1 = in.m_3439_m1;
    _3439._m2 = in.m_3439_m2;
    _3439._m3 = in.m_3439_m3;
    _3439._m4 = in.m_3439_m4;
    _3439._m5 = in.m_3439_m5;
    _3439._m6 = in.m_3439_m6;
    _3439._m7 = in.m_3439_m7;
    _3439._m8 = in.m_3439_m8;
    _3439._m9 = in.m_3439_m9;
    _3439._m10 = in.m_3439_m10;
    _3439._m11 = in.m_3439_m11;
    do
    {
        out.m_3422 = gl_FragCoord.z;
        if (_332._m25 != 0)
        {
            out.m_3433 = float4(1.0);
            break;
        }
        float3 _3444 = fast::normalize(-_3439._m2);
        float _3449 = length(_3439._m2);
        bool _3459 = _1024._m14 == 0;
        if (_3459)
        {
            float3 _3885 = float3(_3439._m6, 0.0);
            float4 _3886 = _999.sample(_999Smplr, _3885.xy, uint(rint(_3885.z)));
            float4 _16374;
            do
            {
                if (int3(_999.get_width(), _999.get_height(), _999.get_array_size()).z < 4)
                {
                    _16374 = float4(0.0);
                    break;
                }
                float3 _3903 = float3(_3439._m6, 3.0);
                _16374 = _999.sample(_999Smplr, _3903.xy, uint(rint(_3903.z)));
                break;
            } while(false);
            float3 _3479 = _3886.xyz * (1.0 - _16374.w);
            _3886.x = _3479.x;
            _3886.y = _3479.y;
            _3886.z = _3479.z;
            float3 _3498 = _3886.xyz + ((_1024._m34[0] * _16374.x).xyz * _16374.w);
            float4 _14994 = _3886;
            _14994.x = _3498.x;
            _14994.y = _3498.y;
            _14994.z = _3498.z;
            float3 _3517 = _14994.xyz + ((_1024._m34[1] * _16374.y).xyz * _16374.w);
            float4 _15002 = _14994;
            _15002.x = _3517.x;
            _15002.y = _3517.y;
            _15002.z = _3517.z;
            float3 _3536 = _15002.xyz + ((_1024._m34[2] * _16374.z).xyz * _16374.w);
            float4 _15010 = _15002;
            _15010.x = _3536.x;
            _15010.y = _3536.y;
            _15010.z = _3536.z;
            float4 _16378;
            if (_332._m26 == 2)
            {
                float3 _16376;
                do
                {
                    int3 _3966 = clamp(int3(floor(((_3439._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _3993 = (((((_3966.z * int(_332._m5._m3.y)) + _3966.y) * int(_332._m5._m3.x)) + _3966.x) * 2) + 1;
                    if (_1369._m0[_3993] < 3)
                    {
                        _16376 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1369._m0[_3993] < 6)
                        {
                            _16376 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1369._m0[_3993] < 9)
                            {
                                _16376 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16376 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3915 = _16376 * (0.5 + dot(_15010.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15019 = _15010;
                _15019.x = _3915.x;
                _15019.y = _3915.y;
                _15019.z = _3915.z;
                _16378 = _15019;
            }
            else
            {
                _16378 = _15010;
            }
            out.m_3433 = _16378 * _3439._m8;
            float _4030 = fast::clamp((_3449 - _332._m17) * 0.0078125, 0.0, 1.0);
            float3 _16499;
            float3 _16500;
            float3 _16505;
            float4 _16520;
            float3 _16524;
            if (_4030 < 1.0)
            {
                float4 _16427;
                float3 _16428;
                if ((_1024._m14 & 131072) == 131072)
                {
                    _16428 = fast::normalize(_3439._m3);
                    _16427 = float4(_16378.xyz, powr(1.0 + _1024._m11, 4.0));
                }
                else
                {
                    float3 _4162 = float3(_3439._m6, 1.0);
                    float3 _4173 = float3(_1024._m9, _1024._m9, 1.0);
                    float3 _4198 = float3(_3439._m6, 2.0);
                    float4 _4199 = _999.sample(_999Smplr, _4198.xy, uint(rint(_4198.z)));
                    float3 _4204 = _4199.xyz * _1024._m10;
                    float4 _15025;
                    _15025.x = _4204.x;
                    _15025.y = _4204.y;
                    _15025.z = _4204.z;
                    float2 _4231;
                    _4231.x = _999.calculate_clamped_lod(_999Smplr, _3439._m6);
                    _4231.y = _999.calculate_unclamped_lod(_999Smplr, _3439._m6);
                    float _4253 = powr(1.0 + (_1024._m11 * _4199.w), 4.0);
                    _16428 = fast::normalize(float3x3(_3439._m4, _3439._m5, _3439._m3) * (((_999.sample(_999Smplr, _4162.xy, uint(rint(_4162.z))).xyz * 2.0) - float3(1.0)) * _4173));
                    _16427 = float4(_15025.xyz * powr((_4253 + 8.0) / (powr(1.0 + _1024._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4253 * fast::min(1.0 / (1.0 + (_4253 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _4162.xy, uint(rint(_4162.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4173), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4253 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _4162.xy, uint(rint(_4162.z)), level(fast::max(1.0, _4231.x))).xyz * 2.0) - float3(1.0)) * _4173), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4324 = powr(fast::max(_16427.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15040 = _16427;
                _15040.x = _4324.x;
                _15040.y = _4324.y;
                _15040.z = _4324.z;
                float _4332 = fract(sin(dot(_3439._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4042 = sin(_4332);
                float _4044 = cos(_4332);
                float3 _4447 = fast::normalize(_3439._m1);
                float _4468 = 0.5 * _4447.z;
                float4 _4506 = _1458.sample(_1458Smplr, _3439._m7);
                float4 _4513 = _1458.sample(_1458Smplr, _3439._m7);
                float _4478 = fast::max(0.25, _4506.y) * (1.0 - (_4513.x * _332._m16));
                float3 _16430;
                _16430 = float3(0.0);
                for (int _16429 = 0; _16429 < _332._m27; )
                {
                    float3 _4566 = (_332._m29[_16429]._m1.xyz * _332._m29[_16429]._m1.w) * _332._m13;
                    _16430 += (powr(fast::max(mix(float3(dot(_4566, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4566, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16429]._m0.z, 0.0));
                    _16429++;
                    continue;
                }
                float3 _4501 = (powr(fast::max((powr(float3(2.0) + _894.sample(_894Smplr, _4447, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _4478, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4468)) + (((_16430 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4478), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4468));
                float3 _16442;
                float3 _16445;
                if (_332._m23 == 0)
                {
                    int3 _4607 = clamp(int3(floor(((_3439._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _4628 = ((((_4607.z * int(_332._m5._m3.y)) + _4607.y) * int(_332._m5._m3.x)) + _4607.x) * 2;
                    int _4634 = _4628 + 1;
                    float3 _16443;
                    float3 _16446;
                    _16446 = float3(0.0);
                    _16443 = float3(0.0);
                    float3 _17050;
                    float3 _17051;
                    for (int _16431 = 0; _16431 < _1369._m0[_4634]; _16446 = _17051, _16443 = _17050, _16431++)
                    {
                        int _4377 = _1369._m0[_4628] + _16431;
                        do
                        {
                            float3 _4671 = _2832._m1[_1386._m0[_4377]]._m0.xyz - _3439._m0;
                            float _4680 = fast::clamp(1.0 - (length(_4671) / _2832._m1[_1386._m0[_4377]]._m0.w), 0.0, 1.0);
                            if (_4680 <= 0.0)
                            {
                                _17051 = _16446;
                                _17050 = _16443;
                                break;
                            }
                            float3 _4694 = fast::normalize(_332._m2 * float4(_4671, 0.0)).xyz;
                            float _4709 = dot(_4694, _16428);
                            float _16898;
                            if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                            {
                                _16898 = abs(_4709);
                            }
                            else
                            {
                                _16898 = fast::max(0.0, _4709);
                            }
                            if ((_4680 * _16898) <= 0.0)
                            {
                                _17051 = _16446;
                                _17050 = _16443;
                                break;
                            }
                            float3 _4781 = (_2832._m1[_1386._m0[_4377]]._m1.xyz * _2832._m1[_1386._m0[_4377]]._m1.w) * _332._m13;
                            float3 _4794 = powr(fast::max(mix(float3(dot(_4781, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4781, float3(_332._m14)) * _4680, float3(0.0)), float3(2.2000000476837158203125));
                            float _16956;
                            do
                            {
                                if (_2832._m1[_1386._m0[_4377]]._m2.x < 0.0)
                                {
                                    _16956 = 1.0;
                                    break;
                                }
                                float2 _4857 = float2(int2(_2180.get_width(), _2180.get_height()));
                                float2 _4864 = _2832._m1[_1386._m0[_4377]]._m2 / _4857;
                                float3 _4874 = _3439._m0 - _2832._m1[_1386._m0[_4377]]._m0.xyz;
                                float _4886 = ((_2832._m1[_1386._m0[_4377]]._m0.w * 3.0) * (length(_4874) / _2832._m1[_1386._m0[_4377]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4908 = (_3439._m0 + ((_3439._m1 * _4886) * (1.0 - fast::max(dot(_3439._m1, fast::normalize(-_4874)), 0.0)))) - _2832._m1[_1386._m0[_4377]]._m0.xyz;
                                float _4914 = length(_4908) / _2832._m1[_1386._m0[_4377]]._m0.w;
                                float3 _5045 = abs(_4908);
                                float _5047 = _5045.x;
                                float _5049 = _5045.y;
                                bool _5050 = _5047 >= _5049;
                                bool _5058;
                                if (_5050)
                                {
                                    _5058 = _5047 >= _5045.z;
                                }
                                else
                                {
                                    _5058 = _5050;
                                }
                                int _16901;
                                if (_5058)
                                {
                                    _16901 = (_4908.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5084 = _5049 >= _5047;
                                    bool _5092;
                                    if (_5084)
                                    {
                                        _5092 = _5049 >= _5045.z;
                                    }
                                    else
                                    {
                                        _5092 = _5084;
                                    }
                                    int _16903;
                                    if (_5092)
                                    {
                                        _16903 = (_4908.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16903 = (_4908.z > 0.0) ? 4 : 5;
                                    }
                                    _16901 = _16903;
                                }
                                float3 _16906;
                                float3 _16911;
                                if (_16901 == 0)
                                {
                                    _16911 = float3(0.0, -1.0, 0.0);
                                    _16906 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16907;
                                    float3 _16912;
                                    if (_16901 == 1)
                                    {
                                        _16912 = float3(0.0, -1.0, 0.0);
                                        _16907 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16908;
                                        float3 _16913;
                                        if (_16901 == 2)
                                        {
                                            _16913 = float3(0.0, 0.0, 1.0);
                                            _16908 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5156 = _16901 == 3;
                                            float3 _16909;
                                            if (_5156)
                                            {
                                                _16909 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16909 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16901 == 4));
                                            }
                                            _16913 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5156));
                                            _16908 = _16909;
                                        }
                                        _16912 = _16913;
                                        _16907 = _16908;
                                    }
                                    _16911 = _16912;
                                    _16906 = _16907;
                                }
                                float2 _4926 = float2(0.5) / _4857;
                                float2 _4929 = _4864 + _4926;
                                float2 _4935 = (_4864 + float2(0.03125)) - _4926;
                                float _4942 = _4680 * fast::clamp(1.0 - (_3449 * 0.00048828125), 0.0, 1.0);
                                int _16916;
                                if (_4942 > 0.300000011920928955078125)
                                {
                                    _16916 = 1;
                                }
                                else
                                {
                                    _16916 = (_4942 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4955 = max(1, (_332._m18 / _16916));
                                float _16918;
                                _16918 = 0.0;
                                float _5029;
                                for (int _16917 = 0; _16917 < _4955; _16918 = _5029, _16917++)
                                {
                                    float3 _5001 = _4908 + (((_16906 * ((_4044 * _2447[_16917].x) - (_4042 * _2447[_16917].y))) - (_16911 * ((_4042 * _2447[_16917].x) + (_4044 * _2447[_16917].y)))) * _4886);
                                    float3 _5173 = abs(_5001);
                                    float _5175 = _5173.x;
                                    float _5177 = _5173.y;
                                    bool _5178 = _5175 >= _5177;
                                    bool _5186;
                                    if (_5178)
                                    {
                                        _5186 = _5175 >= _5173.z;
                                    }
                                    else
                                    {
                                        _5186 = _5178;
                                    }
                                    float _16919;
                                    float _16924;
                                    float _16929;
                                    int _16934;
                                    if (_5186)
                                    {
                                        bool _5192 = _5001.x > 0.0;
                                        float _16920;
                                        if (_5192)
                                        {
                                            _16920 = -_5001.z;
                                        }
                                        else
                                        {
                                            _16920 = _5001.z;
                                        }
                                        _16934 = _5192 ? 0 : 1;
                                        _16929 = _5175;
                                        _16924 = -_5001.y;
                                        _16919 = _16920;
                                    }
                                    else
                                    {
                                        bool _5212 = _5177 >= _5175;
                                        bool _5220;
                                        if (_5212)
                                        {
                                            _5220 = _5177 >= _5173.z;
                                        }
                                        else
                                        {
                                            _5220 = _5212;
                                        }
                                        float _16921;
                                        float _16926;
                                        float _16931;
                                        int _16936;
                                        if (_5220)
                                        {
                                            bool _5226 = _5001.y > 0.0;
                                            float _16927;
                                            if (_5226)
                                            {
                                                _16927 = _5001.z;
                                            }
                                            else
                                            {
                                                _16927 = -_5001.z;
                                            }
                                            _16936 = _5226 ? 2 : 3;
                                            _16931 = _5177;
                                            _16926 = _16927;
                                            _16921 = _5001.x;
                                        }
                                        else
                                        {
                                            bool _5244 = _5001.z > 0.0;
                                            float _16923;
                                            if (_5244)
                                            {
                                                _16923 = _5001.x;
                                            }
                                            else
                                            {
                                                _16923 = -_5001.x;
                                            }
                                            _16936 = _5244 ? 4 : 5;
                                            _16931 = _5173.z;
                                            _16926 = -_5001.y;
                                            _16921 = _16923;
                                        }
                                        _16934 = _16936;
                                        _16929 = _16931;
                                        _16924 = _16926;
                                        _16919 = _16921;
                                    }
                                    float2 _5269 = (float2(_16919, _16924) / float2(2.0 * _16929)) + float2(0.5);
                                    _5269.y = 1.0 - _5269.y;
                                    float3 _5025 = float3(fast::clamp(_4864 + (_5269 * float2(0.03125)), _4929, _4935), _4914);
                                    float _16939;
                                    do
                                    {
                                        if (_16934 == 0)
                                        {
                                            _16939 = _2180.sample_compare(_2180Smplr, _5025.xy, _4914);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16934 == 1)
                                            {
                                                _16939 = _2191.sample_compare(_2191Smplr, _5025.xy, _4914);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16934 == 2)
                                                {
                                                    _16939 = _2202.sample_compare(_2202Smplr, _5025.xy, _4914);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16934 == 3)
                                                    {
                                                        _16939 = _2213.sample_compare(_2213Smplr, _5025.xy, _4914);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16934 == 4)
                                                        {
                                                            _16939 = _2224.sample_compare(_2224Smplr, _5025.xy, _4914);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16939 = _2231.sample_compare(_2231Smplr, _5025.xy, _4914);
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
                                    _5029 = _16918 + _16939;
                                }
                                _16956 = _16918 / float(_4955);
                                break;
                            } while(false);
                            if (_16956 <= 0.0)
                            {
                                _17051 = _16446;
                                _17050 = _16443;
                                break;
                            }
                            _17051 = _16446 + ((_4794 * _16898) * _16956);
                            _17050 = _16443 + (((_4794 * _16956) * _15040.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4694 + _3444), _16428)), _16427.w));
                            break;
                        } while(false);
                    }
                    _16445 = _16446;
                    _16442 = _16443;
                }
                else
                {
                    _16445 = float3(0.0);
                    _16442 = float3(0.0);
                }
                float3 _16441;
                float3 _16444;
                _16444 = _16445;
                _16441 = _16442;
                spvUnsafeArray<uint4, 4> _4345;
                float3 _17243;
                float3 _17244;
                for (int _16432 = 0; _16432 < _2862._m0; _16444 = _17244, _16441 = _17243, _16432++)
                {
                    _4345[0] = _2869._m0[0u];
                    _4345[1] = _2869._m0[1u];
                    _4345[2] = _2869._m0[2u];
                    _4345[3] = _2869._m0[3u];
                    if ((_4345[_16432 >> 7][(_16432 >> 5) & 3] & (1u << uint(_16432 & 31))) != 0u)
                    {
                        float3 _16870;
                        float3 _16871;
                        do
                        {
                            float3 _5395 = _2862._m1[_16432]._m0.xyz - _3439._m0;
                            float _5404 = fast::clamp(1.0 - (length(_5395) / _2862._m1[_16432]._m0.w), 0.0, 1.0);
                            if (_5404 <= 0.0)
                            {
                                _16871 = _16444;
                                _16870 = _16441;
                                break;
                            }
                            float3 _5418 = fast::normalize(_332._m2 * float4(_5395, 0.0)).xyz;
                            float _5433 = dot(_5418, _16428);
                            float _16718;
                            if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                            {
                                _16718 = abs(_5433);
                            }
                            else
                            {
                                _16718 = fast::max(0.0, _5433);
                            }
                            if ((_5404 * _16718) <= 0.0)
                            {
                                _16871 = _16444;
                                _16870 = _16441;
                                break;
                            }
                            float3 _5505 = (_2862._m1[_16432]._m1.xyz * _2862._m1[_16432]._m1.w) * _332._m13;
                            float3 _5518 = powr(fast::max(mix(float3(dot(_5505, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5505, float3(_332._m14)) * _5404, float3(0.0)), float3(2.2000000476837158203125));
                            float _16776;
                            do
                            {
                                if (_2862._m1[_16432]._m2.x < 0.0)
                                {
                                    _16776 = 1.0;
                                    break;
                                }
                                float2 _5581 = float2(int2(_2180.get_width(), _2180.get_height()));
                                float2 _5588 = _2862._m1[_16432]._m2 / _5581;
                                float3 _5598 = _3439._m0 - _2862._m1[_16432]._m0.xyz;
                                float _5610 = ((_2862._m1[_16432]._m0.w * 3.0) * (length(_5598) / _2862._m1[_16432]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5632 = (_3439._m0 + ((_3439._m1 * _5610) * (1.0 - fast::max(dot(_3439._m1, fast::normalize(-_5598)), 0.0)))) - _2862._m1[_16432]._m0.xyz;
                                float _5638 = length(_5632) / _2862._m1[_16432]._m0.w;
                                float3 _5769 = abs(_5632);
                                float _5771 = _5769.x;
                                float _5773 = _5769.y;
                                bool _5774 = _5771 >= _5773;
                                bool _5782;
                                if (_5774)
                                {
                                    _5782 = _5771 >= _5769.z;
                                }
                                else
                                {
                                    _5782 = _5774;
                                }
                                int _16721;
                                if (_5782)
                                {
                                    _16721 = (_5632.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5808 = _5773 >= _5771;
                                    bool _5816;
                                    if (_5808)
                                    {
                                        _5816 = _5773 >= _5769.z;
                                    }
                                    else
                                    {
                                        _5816 = _5808;
                                    }
                                    int _16723;
                                    if (_5816)
                                    {
                                        _16723 = (_5632.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16723 = (_5632.z > 0.0) ? 4 : 5;
                                    }
                                    _16721 = _16723;
                                }
                                float3 _16726;
                                float3 _16731;
                                if (_16721 == 0)
                                {
                                    _16731 = float3(0.0, -1.0, 0.0);
                                    _16726 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16727;
                                    float3 _16732;
                                    if (_16721 == 1)
                                    {
                                        _16732 = float3(0.0, -1.0, 0.0);
                                        _16727 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16728;
                                        float3 _16733;
                                        if (_16721 == 2)
                                        {
                                            _16733 = float3(0.0, 0.0, 1.0);
                                            _16728 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5880 = _16721 == 3;
                                            float3 _16729;
                                            if (_5880)
                                            {
                                                _16729 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16729 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16721 == 4));
                                            }
                                            _16733 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5880));
                                            _16728 = _16729;
                                        }
                                        _16732 = _16733;
                                        _16727 = _16728;
                                    }
                                    _16731 = _16732;
                                    _16726 = _16727;
                                }
                                float2 _5650 = float2(0.5) / _5581;
                                float2 _5653 = _5588 + _5650;
                                float2 _5659 = (_5588 + float2(0.03125)) - _5650;
                                float _5666 = _5404 * fast::clamp(1.0 - (_3449 * 0.00048828125), 0.0, 1.0);
                                int _16736;
                                if (_5666 > 0.300000011920928955078125)
                                {
                                    _16736 = 1;
                                }
                                else
                                {
                                    _16736 = (_5666 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5679 = max(1, (_332._m18 / _16736));
                                float _16738;
                                _16738 = 0.0;
                                float _5753;
                                for (int _16737 = 0; _16737 < _5679; _16738 = _5753, _16737++)
                                {
                                    float3 _5725 = _5632 + (((_16726 * ((_4044 * _2447[_16737].x) - (_4042 * _2447[_16737].y))) - (_16731 * ((_4042 * _2447[_16737].x) + (_4044 * _2447[_16737].y)))) * _5610);
                                    float3 _5897 = abs(_5725);
                                    float _5899 = _5897.x;
                                    float _5901 = _5897.y;
                                    bool _5902 = _5899 >= _5901;
                                    bool _5910;
                                    if (_5902)
                                    {
                                        _5910 = _5899 >= _5897.z;
                                    }
                                    else
                                    {
                                        _5910 = _5902;
                                    }
                                    float _16739;
                                    float _16744;
                                    float _16749;
                                    int _16754;
                                    if (_5910)
                                    {
                                        bool _5916 = _5725.x > 0.0;
                                        float _16740;
                                        if (_5916)
                                        {
                                            _16740 = -_5725.z;
                                        }
                                        else
                                        {
                                            _16740 = _5725.z;
                                        }
                                        _16754 = _5916 ? 0 : 1;
                                        _16749 = _5899;
                                        _16744 = -_5725.y;
                                        _16739 = _16740;
                                    }
                                    else
                                    {
                                        bool _5936 = _5901 >= _5899;
                                        bool _5944;
                                        if (_5936)
                                        {
                                            _5944 = _5901 >= _5897.z;
                                        }
                                        else
                                        {
                                            _5944 = _5936;
                                        }
                                        float _16741;
                                        float _16746;
                                        float _16751;
                                        int _16756;
                                        if (_5944)
                                        {
                                            bool _5950 = _5725.y > 0.0;
                                            float _16747;
                                            if (_5950)
                                            {
                                                _16747 = _5725.z;
                                            }
                                            else
                                            {
                                                _16747 = -_5725.z;
                                            }
                                            _16756 = _5950 ? 2 : 3;
                                            _16751 = _5901;
                                            _16746 = _16747;
                                            _16741 = _5725.x;
                                        }
                                        else
                                        {
                                            bool _5968 = _5725.z > 0.0;
                                            float _16743;
                                            if (_5968)
                                            {
                                                _16743 = _5725.x;
                                            }
                                            else
                                            {
                                                _16743 = -_5725.x;
                                            }
                                            _16756 = _5968 ? 4 : 5;
                                            _16751 = _5897.z;
                                            _16746 = -_5725.y;
                                            _16741 = _16743;
                                        }
                                        _16754 = _16756;
                                        _16749 = _16751;
                                        _16744 = _16746;
                                        _16739 = _16741;
                                    }
                                    float2 _5993 = (float2(_16739, _16744) / float2(2.0 * _16749)) + float2(0.5);
                                    _5993.y = 1.0 - _5993.y;
                                    float3 _5749 = float3(fast::clamp(_5588 + (_5993 * float2(0.03125)), _5653, _5659), _5638);
                                    float _16759;
                                    do
                                    {
                                        if (_16754 == 0)
                                        {
                                            _16759 = _2180.sample_compare(_2180Smplr, _5749.xy, _5638);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16754 == 1)
                                            {
                                                _16759 = _2191.sample_compare(_2191Smplr, _5749.xy, _5638);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16754 == 2)
                                                {
                                                    _16759 = _2202.sample_compare(_2202Smplr, _5749.xy, _5638);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16754 == 3)
                                                    {
                                                        _16759 = _2213.sample_compare(_2213Smplr, _5749.xy, _5638);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16754 == 4)
                                                        {
                                                            _16759 = _2224.sample_compare(_2224Smplr, _5749.xy, _5638);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16759 = _2231.sample_compare(_2231Smplr, _5749.xy, _5638);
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
                                    _5753 = _16738 + _16759;
                                }
                                _16776 = _16738 / float(_5679);
                                break;
                            } while(false);
                            if (_16776 <= 0.0)
                            {
                                _16871 = _16444;
                                _16870 = _16441;
                                break;
                            }
                            _16871 = _16444 + ((_5518 * _16718) * _16776);
                            _16870 = _16441 + (((_5518 * _16776) * _15040.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5418 + _3444), _16428)), _16427.w));
                            break;
                        } while(false);
                        _17244 = _16871;
                        _17243 = _16870;
                    }
                    else
                    {
                        _17244 = _16444;
                        _17243 = _16441;
                    }
                }
                float3 _16495;
                do
                {
                    float4 _6169 = _1443.sample(_1443Smplr, _3439._m7);
                    float3 _6177 = ((_6169.xyz * 2.0) - float3(1.0)) * _332._m15;
                    float _6095 = length(_6177);
                    if (_6095 == 0.0)
                    {
                        _16495 = _16444;
                        break;
                    }
                    float _6121 = _6095 * ((dot(_3439._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _6177)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6121 == 0.0)
                    {
                        _16495 = _16444;
                        break;
                    }
                    float3 _6137 = (_3439._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                    float3 _6192 = floor(_6137);
                    float3 _6195 = _6137 - _6192;
                    float3 _6203 = (_6195 * _6195) * (float3(3.0) - (_6195 * 2.0));
                    float3 _6277 = fract(_6192 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6286 = _6277 + float3(dot(_6277, _6277.yxz + float3(19.1900005340576171875)));
                    float _6288 = _6286.x;
                    float _6290 = _6286.y;
                    float _6293 = _6286.z;
                    float3 _6320 = fract((_6192 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6329 = _6320 + float3(dot(_6320, _6320.yxz + float3(19.1900005340576171875)));
                    float _6331 = _6329.x;
                    float _6333 = _6329.y;
                    float _6336 = _6329.z;
                    float _6217 = _6203.x;
                    float3 _6363 = fract((_6192 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6372 = _6363 + float3(dot(_6363, _6363.yxz + float3(19.1900005340576171875)));
                    float _6374 = _6372.x;
                    float _6376 = _6372.y;
                    float _6379 = _6372.z;
                    float3 _6406 = fract((_6192 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6415 = _6406 + float3(dot(_6406, _6406.yxz + float3(19.1900005340576171875)));
                    float _6417 = _6415.x;
                    float _6419 = _6415.y;
                    float _6422 = _6415.z;
                    float _6235 = _6203.z;
                    float3 _6449 = fract((_6192 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6458 = _6449 + float3(dot(_6449, _6449.yxz + float3(19.1900005340576171875)));
                    float _6460 = _6458.x;
                    float _6462 = _6458.y;
                    float _6465 = _6458.z;
                    float3 _6492 = fract((_6192 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6501 = _6492 + float3(dot(_6492, _6492.yxz + float3(19.1900005340576171875)));
                    float _6503 = _6501.x;
                    float _6505 = _6501.y;
                    float _6508 = _6501.z;
                    float3 _6535 = fract((_6192 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6544 = _6535 + float3(dot(_6535, _6535.yxz + float3(19.1900005340576171875)));
                    float _6546 = _6544.x;
                    float _6548 = _6544.y;
                    float _6551 = _6544.z;
                    float3 _6578 = fract((_6192 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6587 = _6578 + float3(dot(_6578, _6578.yxz + float3(19.1900005340576171875)));
                    float _6589 = _6587.x;
                    float _6591 = _6587.y;
                    float _6594 = _6587.z;
                    float _6272 = mix(mix(mix(dot(_6195, float3(-1.0) + (fract(float3((_6288 + _6290) * _6293, (_6288 + _6293) * _6290, (_6290 + _6293) * _6288)) * 2.0)), dot(_6195 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6331 + _6333) * _6336, (_6331 + _6336) * _6333, (_6333 + _6336) * _6331)) * 2.0)), _6217), mix(dot(_6195 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6374 + _6376) * _6379, (_6374 + _6379) * _6376, (_6376 + _6379) * _6374)) * 2.0)), dot(_6195 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6417 + _6419) * _6422, (_6417 + _6422) * _6419, (_6419 + _6422) * _6417)) * 2.0)), _6217), _6235), mix(mix(dot(_6195 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6460 + _6462) * _6465, (_6460 + _6465) * _6462, (_6462 + _6465) * _6460)) * 2.0)), dot(_6195 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6503 + _6505) * _6508, (_6503 + _6508) * _6505, (_6505 + _6508) * _6503)) * 2.0)), _6217), mix(dot(_6195 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6546 + _6548) * _6551, (_6546 + _6551) * _6548, (_6548 + _6551) * _6546)) * 2.0)), dot(_6195 - float3(1.0), float3(-1.0) + (fract(float3((_6589 + _6591) * _6594, (_6589 + _6594) * _6591, (_6591 + _6594) * _6589)) * 2.0)), _6217), _6235), _6203.y);
                    _16495 = _16444 + fast::max(float3(0.0), ((_4501 + _16444) * _6121) * fast::clamp(powr(1.019999980926513671875 - abs(_6272), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6639 = (_1024._m7 & 112) != int(0u);
                bool _6643 = (_1024._m7 & 8) != int(0u);
                bool _6646 = _1024._m14 != 0;
                float3 _16497;
                float3 _16498;
                _16498 = _16495;
                _16497 = _16441;
                float3 _17257;
                float3 _17258;
                float _17403;
                float _16636;
                for (int _16496 = 0; _16496 < _332._m27; _16636 = _17403, _16498 = _17258, _16497 = _17257, _16496++)
                {
                    float3 _6666 = fast::normalize(_332._m2 * float4(_332._m29[_16496]._m0.xyz, 0.0)).xyz;
                    float _6670 = dot(_6666, _16428);
                    float _16604;
                    if ((_6639 || _6643) || _6646)
                    {
                        _16604 = abs(_6670);
                    }
                    else
                    {
                        _16604 = fast::max(0.0, _6670);
                    }
                    if (_16604 <= 0.0)
                    {
                        _17403 = _16636;
                        _17258 = _16498;
                        _17257 = _16497;
                        continue;
                    }
                    float _16647;
                    if (_332._m29[_16496]._m5 > 0.0)
                    {
                        float _6785 = mix(1.0, _1635.sample(_1635Smplr, (((_3439._m0.xy + (_332._m41.xy * (_332._m41.z - _3439._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16496]._m5 * fast::clamp(1.0 - ((_3439._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        if (_6785 <= 0.0)
                        {
                            _17403 = _16636;
                            _17258 = _16498;
                            _17257 = _16497;
                            continue;
                        }
                        _16647 = _6785;
                    }
                    else
                    {
                        _16647 = 1.0;
                    }
                    float _16631;
                    do
                    {
                        if (_332._m29[_16496]._m3 == 0)
                        {
                            _16631 = 1.0;
                            break;
                        }
                        float2 _6837 = float2(1.0) / float2(int3(_1750.get_width(), _1750.get_height(), _1750.get_array_size()).xy);
                        bool _16623;
                        float _16632;
                        int _16607 = 0;
                        for (;;)
                        {
                            if (_16607 < _332._m29[_16496]._m3)
                            {
                                int _6920 = _16607 / 4;
                                int _6922 = spvSMod(_16607, 4);
                                float4 _6938 = _332._m29[_16496]._m7[_16607] * float4(_3439._m0 + (_4447 * _332._m29[_16496]._m2[_6920][_6922]), 1.0);
                                float _6941 = _6938.x * 0.5;
                                float _6942 = _6941 + 0.5;
                                float _6945 = _6938.y * 0.5;
                                float _6946 = 0.5 - _6945;
                                float _6948 = _6938.z;
                                float3 _6949 = float3(_6942, _6946, _6948);
                                float _6965 = _6837.x * 2.0;
                                float _6966 = fast::min(fast::min(_6942, _6946), fast::min(0.5 - _6941, _6945 + 0.5)) - _6965;
                                if ((isunordered(_6966, 0.0) || _6966 < 0.0))
                                {
                                    _16607++;
                                    continue;
                                }
                                float _7014 = float(_332._m29[_16496]._m4 + _16607);
                                int _16608;
                                float _16609;
                                _16609 = 0.0;
                                _16608 = -1;
                                float _16630;
                                for (; _16608 <= 1; _16609 = _16630, _16608++)
                                {
                                    _16630 = _16609;
                                    for (int _16628 = -1; _16628 <= 1; )
                                    {
                                        float4 _7041 = float4(_6949.xy + (float2(float(_16608), float(_16628)) * _6837), _7014, _6948);
                                        _16630 += _1750.sample_compare(_1750Smplr, _7041.xy, uint(rint(_7041.z)), _6948);
                                        _16628++;
                                        continue;
                                    }
                                }
                                float _7055 = _16609 * 0.111111111938953399658203125;
                                int _6986 = _16607 + 1;
                                bool _6992 = _332._m29[_16496]._m6 > 0.0;
                                float _16610;
                                if ((_6986 == _332._m29[_16496]._m3) && _6992)
                                {
                                    _16610 = mix(1.0, _7055, fast::clamp(_6966 / _332._m29[_16496]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16610 = _7055;
                                }
                                float _6862 = _6966 * 10.0;
                                bool _6864 = _6862 < 1.0;
                                bool _6871;
                                if (_6864)
                                {
                                    _6871 = _6986 < _332._m29[_16496]._m3;
                                }
                                else
                                {
                                    _6871 = _6864;
                                }
                                float _16620;
                                if (_6871)
                                {
                                    float4 _7080 = _332._m29[_16496]._m7[_6986] * float4(_3439._m0 + (_4447 * _332._m29[_16496]._m2[_6986 / 4][spvSMod(_6986, 4)]), 1.0);
                                    float _7083 = _7080.x * 0.5;
                                    float _7084 = _7083 + 0.5;
                                    float _7087 = _7080.y * 0.5;
                                    float _7088 = 0.5 - _7087;
                                    float _7090 = _7080.z;
                                    float3 _7091 = float3(_7084, _7088, _7090);
                                    float _7108 = fast::min(fast::min(_7084, _7088), fast::min(0.5 - _7083, _7087 + 0.5)) - _6965;
                                    float _16621;
                                    if (_7108 >= 0.0)
                                    {
                                        float _7156 = float(_332._m29[_16496]._m4 + _6986);
                                        int _16615;
                                        float _16616;
                                        _16616 = 0.0;
                                        _16615 = -1;
                                        float _16627;
                                        for (; _16615 <= 1; _16616 = _16627, _16615++)
                                        {
                                            _16627 = _16616;
                                            for (int _16625 = -1; _16625 <= 1; )
                                            {
                                                float4 _7183 = float4(_7091.xy + (float2(float(_16615), float(_16625)) * _6837), _7156, _7090);
                                                _16627 += _1750.sample_compare(_1750Smplr, _7183.xy, uint(rint(_7183.z)), _7090);
                                                _16625++;
                                                continue;
                                            }
                                        }
                                        float _7197 = _16616 * 0.111111111938953399658203125;
                                        float _16617;
                                        if (((_16607 + 2) == _332._m29[_16496]._m3) && _6992)
                                        {
                                            _16617 = mix(1.0, _7197, fast::clamp(_7108 / _332._m29[_16496]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16617 = _7197;
                                        }
                                        _16621 = mix(_16617, _16610, _6862);
                                    }
                                    else
                                    {
                                        float _16622;
                                        if (_6992)
                                        {
                                            _16622 = mix(1.0, _16610, _6862);
                                        }
                                        else
                                        {
                                            _16622 = _16610;
                                        }
                                        _16621 = _16622;
                                    }
                                    _16620 = _16621;
                                }
                                else
                                {
                                    _16620 = _16610;
                                }
                                _16632 = _16620;
                                _16623 = true;
                                break;
                            }
                            else
                            {
                                _16632 = _16636;
                                _16623 = false;
                                break;
                            }
                        }
                        if (_16623)
                        {
                            _16631 = _16632;
                            break;
                        }
                        _16631 = 1.0;
                        break;
                    } while(false);
                    float _6712 = _16647 * _16631;
                    if (_6712 <= 0.0)
                    {
                        _17403 = _16631;
                        _17258 = _16498;
                        _17257 = _16497;
                        continue;
                    }
                    float3 _7217 = (_332._m29[_16496]._m1.xyz * _332._m29[_16496]._m1.w) * _332._m13;
                    float3 _7230 = powr(fast::max(mix(float3(dot(_7217, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7217, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17403 = _16631;
                    _17258 = _16498 + ((_7230 * _16604) * _6712);
                    _17257 = _16497 + (((_7230 * _6712) * _15040.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6666 + _3444), _16428)), _16427.w));
                }
                _16524 = _16428;
                _16520 = _15040;
                _16505 = _16497;
                _16500 = _16498;
                _16499 = _4501;
            }
            else
            {
                _16524 = _15628;
                _16520 = _15647;
                _16505 = float3(0.0);
                _16500 = float3(0.0);
                _16499 = float3(0.0);
            }
            float3 _16514;
            float3 _16515;
            float3 _16516;
            if (_4030 > 0.0)
            {
                float3 _4068 = float3(_4030);
                bool _7282;
                if (_3459)
                {
                    _7282 = (_1024._m7 & 120) == 0;
                }
                else
                {
                    _7282 = _3459;
                }
                float3 _7285 = fast::normalize(_3439._m1);
                float3 _16502;
                _16502 = float3(0.0);
                float3 _17259;
                for (int _16501 = 0; _16501 < _332._m27; _16502 = _17259, _16501++)
                {
                    float _7298 = dot(_332._m29[_16501]._m0.xyz, _7285);
                    float _16582;
                    if (_7282)
                    {
                        _16582 = fast::max(0.0, _7298);
                    }
                    else
                    {
                        _16582 = abs(_7298);
                    }
                    if (_16582 <= 0.0)
                    {
                        _17259 = _16502;
                        continue;
                    }
                    float _16584;
                    if (_332._m29[_16501]._m5 > 0.0)
                    {
                        _16584 = mix(1.0, _1635.sample(_1635Smplr, (((_3439._m0.xy + (_332._m41.xy * (_332._m41.z - _3439._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16501]._m5 * fast::clamp(1.0 - ((_3439._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16584 = 1.0;
                    }
                    float _16597;
                    if (_16584 > 0.0)
                    {
                        float _16587;
                        do
                        {
                            int _7414 = _332._m29[_16501]._m3 - 1;
                            if (_7414 < 0)
                            {
                                _16587 = 1.0;
                                break;
                            }
                            float4 _7495 = _332._m29[_16501]._m7[_7414] * float4(_3439._m0 + (_7285 * _332._m29[_16501]._m2[_7414 / 4][spvSMod(_7414, 4)]), 1.0);
                            float _7498 = _7495.x * 0.5;
                            float _7499 = _7498 + 0.5;
                            float _7502 = _7495.y * 0.5;
                            float _7503 = 0.5 - _7502;
                            float _7505 = _7495.z;
                            float _7523 = fast::min(fast::min(_7499, _7503), fast::min(0.5 - _7498, _7502 + 0.5)) - ((float2(1.0) / float2(int3(_1750.get_width(), _1750.get_height(), _1750.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7523, 0.0) || _7523 < 0.0))
                            {
                                _16587 = 1.0;
                                break;
                            }
                            float4 _7450 = float4(_7499, _7503, float(_332._m29[_16501]._m4 + _7414), _7505);
                            float _7452 = _1750.sample_compare(_1750Smplr, _7450.xy, uint(rint(_7450.z)), _7505);
                            float _16586;
                            if (_332._m29[_16501]._m6 > 0.0)
                            {
                                _16586 = mix(1.0, _7452, fast::clamp(_7523 / _332._m29[_16501]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16586 = _7452;
                            }
                            _16587 = _16586;
                            break;
                        } while(false);
                        _16597 = _16584 * _16587;
                    }
                    else
                    {
                        _16597 = _16584;
                    }
                    float3 _7545 = (_332._m29[_16501]._m1.xyz * _332._m29[_16501]._m1.w) * _332._m13;
                    _17259 = _16502 + ((powr(fast::max(mix(float3(dot(_7545, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7545, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16582) * _16597);
                }
                _16516 = mix(_16499, _3439._m9, _4068);
                _16515 = mix(_16500, _3439._m10 + _16502, _4068);
                _16514 = _16505 * (1.0 - _4030);
            }
            else
            {
                _16516 = _16499;
                _16515 = _16500;
                _16514 = _16505;
            }
            float _4008 = 1.0 - (in.m_3280 * _332._m16);
            float4 _3579 = out.m_3433;
            float3 _7579 = powr(fast::max((powr(fast::max(_3579.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16516 * _4008) + _16515)) + _16514, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3433.x = _7579.x;
            out.m_3433.y = _7579.y;
            out.m_3433.z = _7579.z;
            if (_1024._m31 > 0.0)
            {
                float3 _16567;
                do
                {
                    float _7610 = 1.0 - _4030;
                    if (_7610 <= 0.0)
                    {
                        _16567 = out.m_3433.xyz;
                        break;
                    }
                    float3 _7621 = float3(_3439._m6, 2.0);
                    float4 _7622 = _999.sample(_999Smplr, _7621.xy, uint(rint(_7621.z)));
                    float3x3 _7635 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz));
                    float3 _7642 = _7635 * reflect(-_3444, _16524);
                    float _7726 = _7642.z;
                    float _7752 = fast::max(dot(_7642, _332._m31.xyz), 0.0);
                    float _7756 = 1.0 - abs(_7726);
                    float _16564;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16564 = 0.0;
                            break;
                        }
                        float3 _7811 = fast::normalize(_7642);
                        float _7813 = _7811.z;
                        float _16563;
                        if (_7813 > 0.0)
                        {
                            float3 _7877 = -(_7635 * _332._m2[3].xyz);
                            float _7817 = _7877.z;
                            _16563 = fast::clamp((fast::max(_332._m35 - _7817, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_7817, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_7813 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16563 = 1.0;
                        }
                        _16564 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _7813))) * mix(_16563, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _16566;
                    _16566 = float3(0.0);
                    for (int _16565 = 0; _16565 < _332._m27; )
                    {
                        float3 _7941 = (_332._m29[_16565]._m1.xyz * _332._m29[_16565]._m1.w) * _332._m13;
                        _16566 += (powr(fast::max(mix(float3(dot(_7941, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7941, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16565]._m0.z, 0.0));
                        _16565++;
                        continue;
                    }
                    float3 _7659 = mix(_16566 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_894.sample(_894Smplr, float3(-_7642.x, _7642.y, _7726), level(fast::clamp(7.0 - log2(_16520.w + 1.0), 0.0, 6.0))).xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_7752 * _7752) * _7752) * _7752) * _7756) * _7756) + (0.5 * powr(_7752, 64.0)))), _332._m6.xyz, float3(fast::max(_16564, _332._m6.w * _332._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7726)));
                    float _7672 = 1.0 - fast::clamp(dot(_16524, _3444), 0.0, 1.0);
                    float _7675 = _7672 * _7672;
                    float3 _7682 = fast::clamp(powr(fast::max(_7622.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _1024._m31, float3(0.0), float3(1.0));
                    _16567 = powr(fast::max(powr(fast::max(out.m_3433.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7682 + ((float3(1.0) - _7682) * ((_7675 * _7675) * _7672))) * mix(float3(dot(_7659, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7659, float3(0.1500000059604644775390625))) * powr(_7622.w, 4.0)) * _4008) * _7610), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3433.x = _16567.x;
                out.m_3433.y = _16567.y;
                out.m_3433.z = _16567.z;
            }
            float4 _3611 = out.m_3433;
            float _7977 = _332._m6.w * _332._m34;
            float3 _8051 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
            float3 _8052 = -_8051;
            float _8004 = _8052.z;
            float _8008 = fast::min(_8004, _3439._m0.z);
            float _8012 = fast::max(_8004, _3439._m0.z);
            float _8015 = _8012 - _8008;
            float _16573;
            if (_8015 > 1.0)
            {
                _16573 = ((fast::min(_8012, _332._m35) - fast::min(_8008, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_8008, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_8012, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _8015;
            }
            else
            {
                _16573 = exp((-fast::max((0.5 * (_8008 + _8012)) - _332._m35, 0.0)) / _332._m37);
            }
            float3 _3624 = mix(_3611.xyz, _332._m6.xyz, float3(_7977 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3449 * mix(_16573, 1.0, _332._m36))));
            out.m_3433.x = _3624.x;
            out.m_3433.y = _3624.y;
            out.m_3433.z = _3624.z;
            float _16578;
            do
            {
                if (_332._m6.w <= 0.0)
                {
                    _16578 = 0.0;
                    break;
                }
                float _16574;
                do
                {
                    if (_332._m28.y <= 0.0)
                    {
                        _16574 = 0.0;
                        break;
                    }
                    _16574 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_8052, _3439._m0));
                    break;
                } while(false);
                float _16577;
                do
                {
                    if (_332._m7.w <= 0.0)
                    {
                        _16577 = 0.0;
                        break;
                    }
                    float _16576;
                    _16576 = 0.0;
                    for (int _16575 = 0; _16575 < 16; )
                    {
                        float2 _8219 = mix(_8052.xy, _3439._m0.xy, float2((float(_16575) + 0.5) * 0.0625));
                        float2 _8230 = fast::min(_8219 - _332._m8.xy, _332._m8.zw - _8219);
                        _16576 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_8230.x, _8230.y)));
                        _16575++;
                        continue;
                    }
                    _16577 = 1.0 - exp(-(((_16576 * 0.375) * distance(_8052.xy, _3439._m0.xy)) / _332._m7.w));
                    break;
                } while(false);
                _16578 = _332._m6.w * fast::max(_16574, _16577);
                break;
            } while(false);
            if (_16578 > 0.0)
            {
                float4 _3640 = out.m_3433;
                float3 _8270 = fast::normalize(_3439._m0 + _8051);
                float4 _8304 = _894.sample(_894Smplr, float3(-_8270.x, _8270.yz));
                float _8327 = fast::max(dot(_8270, _332._m31.xyz), 0.0);
                float _8331 = 1.0 - abs(_8270.z);
                float _16580;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _16580 = 0.0;
                        break;
                    }
                    float3 _8386 = fast::normalize(_8270);
                    float _8388 = _8386.z;
                    float _16579;
                    if (_8388 > 0.0)
                    {
                        _16579 = fast::clamp((fast::max(_332._m35 - _8004, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8004, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8388 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16579 = 1.0;
                    }
                    _16580 = (_7977 * (1.0 - smoothstep(0.0, _332._m7.z, _8388))) * mix(_16579, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _3648 = mix(_3640.xyz, mix((_8304.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8327 * _8327) * _8327) * _8327) * _8331) * _8331) + (0.5 * powr(_8327, 64.0)))), _332._m6.xyz, float3(fast::max(_16580, _332._m6.w * _332._m30.w))), float3(_16578));
                out.m_3433.x = _3648.x;
                out.m_3433.y = _3648.y;
                out.m_3433.z = _3648.z;
            }
        }
        else
        {
            float4 _15607;
            if ((_1024._m14 & 33554432) == 33554432)
            {
                float3 _8518 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _8519 = -_8518;
                float3 _8474 = fast::normalize(_3439._m0 + _8518);
                float3 _8479 = faceforward(fast::normalize(_3439._m1), _8474, _3439._m1);
                float _8484 = fast::clamp(1.0 + dot(_8479, _8474), 0.0, 1.0);
                float3 _8487 = reflect(_8474, _8479);
                float4 _8535 = _894.sample(_894Smplr, float3(-_8487.x, _8487.yz));
                float _8558 = fast::max(dot(_8487, _332._m31.xyz), 0.0);
                float _8562 = 1.0 - abs(_8487.z);
                float _15606;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _15606 = 0.0;
                        break;
                    }
                    float3 _8617 = fast::normalize(_8487);
                    float _8619 = _8617.z;
                    float _15605;
                    if (_8619 > 0.0)
                    {
                        float _8623 = _8519.z;
                        _15605 = fast::clamp((fast::max(_332._m35 - _8623, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8623, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8619 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15605 = 1.0;
                    }
                    _15606 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _8619))) * mix(_15605, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _8546 = mix((_8535.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8558 * _8558) * _8558) * _8558) * _8562) * _8562) + (0.5 * powr(_8558, 64.0)))), _332._m6.xyz, float3(fast::max(_15606, _332._m6.w * _332._m30.w)));
                _15607 = float4(_8546, mix(0.07999999821186065673828125, 1.0, (((_8484 * _8484) * _8484) * _8484) * _8484)) * _3439._m8;
            }
            else
            {
                float4 _15604;
                do
                {
                    if ((_1024._m14 & 2048) == 2048)
                    {
                        _15604 = mix(_1161.sample(_1161Smplr, _3439._m6), _1165.sample(_1165Smplr, _3439._m6), float4(_1024._m21));
                        break;
                    }
                    _15604 = _1161.sample(_1161Smplr, _3439._m6);
                    break;
                } while(false);
                _15607 = _15604 * _3439._m8;
            }
            float4 _15610;
            if (_332._m26 == 2)
            {
                float3 _15608;
                do
                {
                    int3 _8781 = clamp(int3(floor(((_3439._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _8808 = (((((_8781.z * int(_332._m5._m3.y)) + _8781.y) * int(_332._m5._m3.x)) + _8781.x) * 2) + 1;
                    if (_1369._m0[_8808] < 3)
                    {
                        _15608 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1369._m0[_8808] < 6)
                        {
                            _15608 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1369._m0[_8808] < 9)
                            {
                                _15608 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15608 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8730 = _15608 * (0.5 + dot(_15607.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15304 = _15607;
                _15304.x = _8730.x;
                _15304.y = _8730.y;
                _15304.z = _8730.z;
                _15610 = _15304;
            }
            else
            {
                _15610 = _15607;
            }
            out.m_3433 = _15610;
            if ((_1024._m14 & 65536) == 65536)
            {
                float _8845 = fast::clamp((_3449 - _332._m17) * 0.0078125, 0.0, 1.0);
                float3 _15784;
                float3 _15785;
                float3 _15790;
                if (_8845 < 1.0)
                {
                    float4 _15712;
                    float3 _15713;
                    if ((_1024._m14 & 131072) == 131072)
                    {
                        _15713 = fast::normalize(_3439._m3);
                        _15712 = float4(_15610.xyz, powr(1.0 + _1024._m11, 4.0));
                    }
                    else
                    {
                        float3 _8977 = float3(_3439._m6, 1.0);
                        float3 _8988 = float3(_1024._m9, _1024._m9, 1.0);
                        float3 _9013 = float3(_3439._m6, 2.0);
                        float4 _9014 = _999.sample(_999Smplr, _9013.xy, uint(rint(_9013.z)));
                        float3 _9019 = _9014.xyz * _1024._m10;
                        float4 _15310;
                        _15310.x = _9019.x;
                        _15310.y = _9019.y;
                        _15310.z = _9019.z;
                        float2 _9046;
                        _9046.x = _999.calculate_clamped_lod(_999Smplr, _3439._m6);
                        _9046.y = _999.calculate_unclamped_lod(_999Smplr, _3439._m6);
                        float _9068 = powr(1.0 + (_1024._m11 * _9014.w), 4.0);
                        _15713 = fast::normalize(float3x3(_3439._m4, _3439._m5, _3439._m3) * (((_999.sample(_999Smplr, _8977.xy, uint(rint(_8977.z))).xyz * 2.0) - float3(1.0)) * _8988));
                        _15712 = float4(_15310.xyz * powr((_9068 + 8.0) / (powr(1.0 + _1024._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9068 * fast::min(1.0 / (1.0 + (_9068 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _8977.xy, uint(rint(_8977.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8988), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9068 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _8977.xy, uint(rint(_8977.z)), level(fast::max(1.0, _9046.x))).xyz * 2.0) - float3(1.0)) * _8988), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9139 = powr(fast::max(_15712.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15325;
                    _15325.x = _9139.x;
                    _15325.y = _9139.y;
                    _15325.z = _9139.z;
                    float _9147 = fract(sin(dot(_3439._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8857 = sin(_9147);
                    float _8859 = cos(_9147);
                    float3 _9262 = fast::normalize(_3439._m1);
                    float _9283 = 0.5 * _9262.z;
                    float4 _9321 = _1458.sample(_1458Smplr, _3439._m7);
                    float4 _9328 = _1458.sample(_1458Smplr, _3439._m7);
                    float _9293 = fast::max(0.25, _9321.y) * (1.0 - (_9328.x * _332._m16));
                    float3 _15715;
                    _15715 = float3(0.0);
                    for (int _15714 = 0; _15714 < _332._m27; )
                    {
                        float3 _9381 = (_332._m29[_15714]._m1.xyz * _332._m29[_15714]._m1.w) * _332._m13;
                        _15715 += (powr(fast::max(mix(float3(dot(_9381, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9381, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_15714]._m0.z, 0.0));
                        _15714++;
                        continue;
                    }
                    float3 _9316 = (powr(fast::max((powr(float3(2.0) + _894.sample(_894Smplr, _9262, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _9293, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9283)) + (((_15715 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9293), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9283));
                    float3 _15727;
                    float3 _15730;
                    if (_332._m23 == 0)
                    {
                        int3 _9422 = clamp(int3(floor(((_3439._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                        int _9443 = ((((_9422.z * int(_332._m5._m3.y)) + _9422.y) * int(_332._m5._m3.x)) + _9422.x) * 2;
                        int _9449 = _9443 + 1;
                        float3 _15728;
                        float3 _15731;
                        _15731 = float3(0.0);
                        _15728 = float3(0.0);
                        float3 _16347;
                        float3 _16348;
                        for (int _15716 = 0; _15716 < _1369._m0[_9449]; _15731 = _16348, _15728 = _16347, _15716++)
                        {
                            int _9192 = _1369._m0[_9443] + _15716;
                            do
                            {
                                float3 _9486 = _2832._m1[_1386._m0[_9192]]._m0.xyz - _3439._m0;
                                float _9495 = fast::clamp(1.0 - (length(_9486) / _2832._m1[_1386._m0[_9192]]._m0.w), 0.0, 1.0);
                                if (_9495 <= 0.0)
                                {
                                    _16348 = _15731;
                                    _16347 = _15728;
                                    break;
                                }
                                float3 _9509 = fast::normalize(_332._m2 * float4(_9486, 0.0)).xyz;
                                float _9524 = dot(_9509, _15713);
                                float _16195;
                                if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                                {
                                    _16195 = abs(_9524);
                                }
                                else
                                {
                                    _16195 = fast::max(0.0, _9524);
                                }
                                if ((_9495 * _16195) <= 0.0)
                                {
                                    _16348 = _15731;
                                    _16347 = _15728;
                                    break;
                                }
                                float3 _9596 = (_2832._m1[_1386._m0[_9192]]._m1.xyz * _2832._m1[_1386._m0[_9192]]._m1.w) * _332._m13;
                                float3 _9609 = powr(fast::max(mix(float3(dot(_9596, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9596, float3(_332._m14)) * _9495, float3(0.0)), float3(2.2000000476837158203125));
                                float _16253;
                                do
                                {
                                    if (_2832._m1[_1386._m0[_9192]]._m2.x < 0.0)
                                    {
                                        _16253 = 1.0;
                                        break;
                                    }
                                    float2 _9672 = float2(int2(_2180.get_width(), _2180.get_height()));
                                    float2 _9679 = _2832._m1[_1386._m0[_9192]]._m2 / _9672;
                                    float3 _9689 = _3439._m0 - _2832._m1[_1386._m0[_9192]]._m0.xyz;
                                    float _9701 = ((_2832._m1[_1386._m0[_9192]]._m0.w * 3.0) * (length(_9689) / _2832._m1[_1386._m0[_9192]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9723 = (_3439._m0 + ((_3439._m1 * _9701) * (1.0 - fast::max(dot(_3439._m1, fast::normalize(-_9689)), 0.0)))) - _2832._m1[_1386._m0[_9192]]._m0.xyz;
                                    float _9729 = length(_9723) / _2832._m1[_1386._m0[_9192]]._m0.w;
                                    float3 _9860 = abs(_9723);
                                    float _9862 = _9860.x;
                                    float _9864 = _9860.y;
                                    bool _9865 = _9862 >= _9864;
                                    bool _9873;
                                    if (_9865)
                                    {
                                        _9873 = _9862 >= _9860.z;
                                    }
                                    else
                                    {
                                        _9873 = _9865;
                                    }
                                    int _16198;
                                    if (_9873)
                                    {
                                        _16198 = (_9723.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9899 = _9864 >= _9862;
                                        bool _9907;
                                        if (_9899)
                                        {
                                            _9907 = _9864 >= _9860.z;
                                        }
                                        else
                                        {
                                            _9907 = _9899;
                                        }
                                        int _16200;
                                        if (_9907)
                                        {
                                            _16200 = (_9723.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16200 = (_9723.z > 0.0) ? 4 : 5;
                                        }
                                        _16198 = _16200;
                                    }
                                    float3 _16203;
                                    float3 _16208;
                                    if (_16198 == 0)
                                    {
                                        _16208 = float3(0.0, -1.0, 0.0);
                                        _16203 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16204;
                                        float3 _16209;
                                        if (_16198 == 1)
                                        {
                                            _16209 = float3(0.0, -1.0, 0.0);
                                            _16204 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16205;
                                            float3 _16210;
                                            if (_16198 == 2)
                                            {
                                                _16210 = float3(0.0, 0.0, 1.0);
                                                _16205 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9971 = _16198 == 3;
                                                float3 _16206;
                                                if (_9971)
                                                {
                                                    _16206 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16206 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16198 == 4));
                                                }
                                                _16210 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9971));
                                                _16205 = _16206;
                                            }
                                            _16209 = _16210;
                                            _16204 = _16205;
                                        }
                                        _16208 = _16209;
                                        _16203 = _16204;
                                    }
                                    float2 _9741 = float2(0.5) / _9672;
                                    float2 _9744 = _9679 + _9741;
                                    float2 _9750 = (_9679 + float2(0.03125)) - _9741;
                                    float _9757 = _9495 * fast::clamp(1.0 - (_3449 * 0.00048828125), 0.0, 1.0);
                                    int _16213;
                                    if (_9757 > 0.300000011920928955078125)
                                    {
                                        _16213 = 1;
                                    }
                                    else
                                    {
                                        _16213 = (_9757 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9770 = max(1, (_332._m18 / _16213));
                                    float _16215;
                                    _16215 = 0.0;
                                    float _9844;
                                    for (int _16214 = 0; _16214 < _9770; _16215 = _9844, _16214++)
                                    {
                                        float3 _9816 = _9723 + (((_16203 * ((_8859 * _2447[_16214].x) - (_8857 * _2447[_16214].y))) - (_16208 * ((_8857 * _2447[_16214].x) + (_8859 * _2447[_16214].y)))) * _9701);
                                        float3 _9988 = abs(_9816);
                                        float _9990 = _9988.x;
                                        float _9992 = _9988.y;
                                        bool _9993 = _9990 >= _9992;
                                        bool _10001;
                                        if (_9993)
                                        {
                                            _10001 = _9990 >= _9988.z;
                                        }
                                        else
                                        {
                                            _10001 = _9993;
                                        }
                                        float _16216;
                                        float _16221;
                                        float _16226;
                                        int _16231;
                                        if (_10001)
                                        {
                                            bool _10007 = _9816.x > 0.0;
                                            float _16217;
                                            if (_10007)
                                            {
                                                _16217 = -_9816.z;
                                            }
                                            else
                                            {
                                                _16217 = _9816.z;
                                            }
                                            _16231 = _10007 ? 0 : 1;
                                            _16226 = _9990;
                                            _16221 = -_9816.y;
                                            _16216 = _16217;
                                        }
                                        else
                                        {
                                            bool _10027 = _9992 >= _9990;
                                            bool _10035;
                                            if (_10027)
                                            {
                                                _10035 = _9992 >= _9988.z;
                                            }
                                            else
                                            {
                                                _10035 = _10027;
                                            }
                                            float _16218;
                                            float _16223;
                                            float _16228;
                                            int _16233;
                                            if (_10035)
                                            {
                                                bool _10041 = _9816.y > 0.0;
                                                float _16224;
                                                if (_10041)
                                                {
                                                    _16224 = _9816.z;
                                                }
                                                else
                                                {
                                                    _16224 = -_9816.z;
                                                }
                                                _16233 = _10041 ? 2 : 3;
                                                _16228 = _9992;
                                                _16223 = _16224;
                                                _16218 = _9816.x;
                                            }
                                            else
                                            {
                                                bool _10059 = _9816.z > 0.0;
                                                float _16220;
                                                if (_10059)
                                                {
                                                    _16220 = _9816.x;
                                                }
                                                else
                                                {
                                                    _16220 = -_9816.x;
                                                }
                                                _16233 = _10059 ? 4 : 5;
                                                _16228 = _9988.z;
                                                _16223 = -_9816.y;
                                                _16218 = _16220;
                                            }
                                            _16231 = _16233;
                                            _16226 = _16228;
                                            _16221 = _16223;
                                            _16216 = _16218;
                                        }
                                        float2 _10084 = (float2(_16216, _16221) / float2(2.0 * _16226)) + float2(0.5);
                                        _10084.y = 1.0 - _10084.y;
                                        float3 _9840 = float3(fast::clamp(_9679 + (_10084 * float2(0.03125)), _9744, _9750), _9729);
                                        float _16236;
                                        do
                                        {
                                            if (_16231 == 0)
                                            {
                                                _16236 = _2180.sample_compare(_2180Smplr, _9840.xy, _9729);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16231 == 1)
                                                {
                                                    _16236 = _2191.sample_compare(_2191Smplr, _9840.xy, _9729);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16231 == 2)
                                                    {
                                                        _16236 = _2202.sample_compare(_2202Smplr, _9840.xy, _9729);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16231 == 3)
                                                        {
                                                            _16236 = _2213.sample_compare(_2213Smplr, _9840.xy, _9729);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16231 == 4)
                                                            {
                                                                _16236 = _2224.sample_compare(_2224Smplr, _9840.xy, _9729);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16236 = _2231.sample_compare(_2231Smplr, _9840.xy, _9729);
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
                                        _9844 = _16215 + _16236;
                                    }
                                    _16253 = _16215 / float(_9770);
                                    break;
                                } while(false);
                                if (_16253 <= 0.0)
                                {
                                    _16348 = _15731;
                                    _16347 = _15728;
                                    break;
                                }
                                _16348 = _15731 + ((_9609 * _16195) * _16253);
                                _16347 = _15728 + (((_9609 * _16253) * _15325.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9509 + _3444), _15713)), _15712.w));
                                break;
                            } while(false);
                        }
                        _15730 = _15731;
                        _15727 = _15728;
                    }
                    else
                    {
                        _15730 = float3(0.0);
                        _15727 = float3(0.0);
                    }
                    float3 _15726;
                    float3 _15729;
                    _15729 = _15730;
                    _15726 = _15727;
                    spvUnsafeArray<uint4, 4> _9160;
                    float3 _17079;
                    float3 _17080;
                    for (int _15717 = 0; _15717 < _2862._m0; _15729 = _17080, _15726 = _17079, _15717++)
                    {
                        _9160[0] = _2869._m0[0u];
                        _9160[1] = _2869._m0[1u];
                        _9160[2] = _2869._m0[2u];
                        _9160[3] = _2869._m0[3u];
                        if ((_9160[_15717 >> 7][(_15717 >> 5) & 3] & (1u << uint(_15717 & 31))) != 0u)
                        {
                            float3 _16167;
                            float3 _16168;
                            do
                            {
                                float3 _10210 = _2862._m1[_15717]._m0.xyz - _3439._m0;
                                float _10219 = fast::clamp(1.0 - (length(_10210) / _2862._m1[_15717]._m0.w), 0.0, 1.0);
                                if (_10219 <= 0.0)
                                {
                                    _16168 = _15729;
                                    _16167 = _15726;
                                    break;
                                }
                                float3 _10233 = fast::normalize(_332._m2 * float4(_10210, 0.0)).xyz;
                                float _10248 = dot(_10233, _15713);
                                float _16015;
                                if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                                {
                                    _16015 = abs(_10248);
                                }
                                else
                                {
                                    _16015 = fast::max(0.0, _10248);
                                }
                                if ((_10219 * _16015) <= 0.0)
                                {
                                    _16168 = _15729;
                                    _16167 = _15726;
                                    break;
                                }
                                float3 _10320 = (_2862._m1[_15717]._m1.xyz * _2862._m1[_15717]._m1.w) * _332._m13;
                                float3 _10333 = powr(fast::max(mix(float3(dot(_10320, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10320, float3(_332._m14)) * _10219, float3(0.0)), float3(2.2000000476837158203125));
                                float _16073;
                                do
                                {
                                    if (_2862._m1[_15717]._m2.x < 0.0)
                                    {
                                        _16073 = 1.0;
                                        break;
                                    }
                                    float2 _10396 = float2(int2(_2180.get_width(), _2180.get_height()));
                                    float2 _10403 = _2862._m1[_15717]._m2 / _10396;
                                    float3 _10413 = _3439._m0 - _2862._m1[_15717]._m0.xyz;
                                    float _10425 = ((_2862._m1[_15717]._m0.w * 3.0) * (length(_10413) / _2862._m1[_15717]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10447 = (_3439._m0 + ((_3439._m1 * _10425) * (1.0 - fast::max(dot(_3439._m1, fast::normalize(-_10413)), 0.0)))) - _2862._m1[_15717]._m0.xyz;
                                    float _10453 = length(_10447) / _2862._m1[_15717]._m0.w;
                                    float3 _10584 = abs(_10447);
                                    float _10586 = _10584.x;
                                    float _10588 = _10584.y;
                                    bool _10589 = _10586 >= _10588;
                                    bool _10597;
                                    if (_10589)
                                    {
                                        _10597 = _10586 >= _10584.z;
                                    }
                                    else
                                    {
                                        _10597 = _10589;
                                    }
                                    int _16018;
                                    if (_10597)
                                    {
                                        _16018 = (_10447.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10623 = _10588 >= _10586;
                                        bool _10631;
                                        if (_10623)
                                        {
                                            _10631 = _10588 >= _10584.z;
                                        }
                                        else
                                        {
                                            _10631 = _10623;
                                        }
                                        int _16020;
                                        if (_10631)
                                        {
                                            _16020 = (_10447.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16020 = (_10447.z > 0.0) ? 4 : 5;
                                        }
                                        _16018 = _16020;
                                    }
                                    float3 _16023;
                                    float3 _16028;
                                    if (_16018 == 0)
                                    {
                                        _16028 = float3(0.0, -1.0, 0.0);
                                        _16023 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16024;
                                        float3 _16029;
                                        if (_16018 == 1)
                                        {
                                            _16029 = float3(0.0, -1.0, 0.0);
                                            _16024 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16025;
                                            float3 _16030;
                                            if (_16018 == 2)
                                            {
                                                _16030 = float3(0.0, 0.0, 1.0);
                                                _16025 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10695 = _16018 == 3;
                                                float3 _16026;
                                                if (_10695)
                                                {
                                                    _16026 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16026 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16018 == 4));
                                                }
                                                _16030 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10695));
                                                _16025 = _16026;
                                            }
                                            _16029 = _16030;
                                            _16024 = _16025;
                                        }
                                        _16028 = _16029;
                                        _16023 = _16024;
                                    }
                                    float2 _10465 = float2(0.5) / _10396;
                                    float2 _10468 = _10403 + _10465;
                                    float2 _10474 = (_10403 + float2(0.03125)) - _10465;
                                    float _10481 = _10219 * fast::clamp(1.0 - (_3449 * 0.00048828125), 0.0, 1.0);
                                    int _16033;
                                    if (_10481 > 0.300000011920928955078125)
                                    {
                                        _16033 = 1;
                                    }
                                    else
                                    {
                                        _16033 = (_10481 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10494 = max(1, (_332._m18 / _16033));
                                    float _16035;
                                    _16035 = 0.0;
                                    float _10568;
                                    for (int _16034 = 0; _16034 < _10494; _16035 = _10568, _16034++)
                                    {
                                        float3 _10540 = _10447 + (((_16023 * ((_8859 * _2447[_16034].x) - (_8857 * _2447[_16034].y))) - (_16028 * ((_8857 * _2447[_16034].x) + (_8859 * _2447[_16034].y)))) * _10425);
                                        float3 _10712 = abs(_10540);
                                        float _10714 = _10712.x;
                                        float _10716 = _10712.y;
                                        bool _10717 = _10714 >= _10716;
                                        bool _10725;
                                        if (_10717)
                                        {
                                            _10725 = _10714 >= _10712.z;
                                        }
                                        else
                                        {
                                            _10725 = _10717;
                                        }
                                        float _16036;
                                        float _16041;
                                        float _16046;
                                        int _16051;
                                        if (_10725)
                                        {
                                            bool _10731 = _10540.x > 0.0;
                                            float _16037;
                                            if (_10731)
                                            {
                                                _16037 = -_10540.z;
                                            }
                                            else
                                            {
                                                _16037 = _10540.z;
                                            }
                                            _16051 = _10731 ? 0 : 1;
                                            _16046 = _10714;
                                            _16041 = -_10540.y;
                                            _16036 = _16037;
                                        }
                                        else
                                        {
                                            bool _10751 = _10716 >= _10714;
                                            bool _10759;
                                            if (_10751)
                                            {
                                                _10759 = _10716 >= _10712.z;
                                            }
                                            else
                                            {
                                                _10759 = _10751;
                                            }
                                            float _16038;
                                            float _16043;
                                            float _16048;
                                            int _16053;
                                            if (_10759)
                                            {
                                                bool _10765 = _10540.y > 0.0;
                                                float _16044;
                                                if (_10765)
                                                {
                                                    _16044 = _10540.z;
                                                }
                                                else
                                                {
                                                    _16044 = -_10540.z;
                                                }
                                                _16053 = _10765 ? 2 : 3;
                                                _16048 = _10716;
                                                _16043 = _16044;
                                                _16038 = _10540.x;
                                            }
                                            else
                                            {
                                                bool _10783 = _10540.z > 0.0;
                                                float _16040;
                                                if (_10783)
                                                {
                                                    _16040 = _10540.x;
                                                }
                                                else
                                                {
                                                    _16040 = -_10540.x;
                                                }
                                                _16053 = _10783 ? 4 : 5;
                                                _16048 = _10712.z;
                                                _16043 = -_10540.y;
                                                _16038 = _16040;
                                            }
                                            _16051 = _16053;
                                            _16046 = _16048;
                                            _16041 = _16043;
                                            _16036 = _16038;
                                        }
                                        float2 _10808 = (float2(_16036, _16041) / float2(2.0 * _16046)) + float2(0.5);
                                        _10808.y = 1.0 - _10808.y;
                                        float3 _10564 = float3(fast::clamp(_10403 + (_10808 * float2(0.03125)), _10468, _10474), _10453);
                                        float _16056;
                                        do
                                        {
                                            if (_16051 == 0)
                                            {
                                                _16056 = _2180.sample_compare(_2180Smplr, _10564.xy, _10453);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16051 == 1)
                                                {
                                                    _16056 = _2191.sample_compare(_2191Smplr, _10564.xy, _10453);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16051 == 2)
                                                    {
                                                        _16056 = _2202.sample_compare(_2202Smplr, _10564.xy, _10453);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16051 == 3)
                                                        {
                                                            _16056 = _2213.sample_compare(_2213Smplr, _10564.xy, _10453);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16051 == 4)
                                                            {
                                                                _16056 = _2224.sample_compare(_2224Smplr, _10564.xy, _10453);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16056 = _2231.sample_compare(_2231Smplr, _10564.xy, _10453);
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
                                        _10568 = _16035 + _16056;
                                    }
                                    _16073 = _16035 / float(_10494);
                                    break;
                                } while(false);
                                if (_16073 <= 0.0)
                                {
                                    _16168 = _15729;
                                    _16167 = _15726;
                                    break;
                                }
                                _16168 = _15729 + ((_10333 * _16015) * _16073);
                                _16167 = _15726 + (((_10333 * _16073) * _15325.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10233 + _3444), _15713)), _15712.w));
                                break;
                            } while(false);
                            _17080 = _16168;
                            _17079 = _16167;
                        }
                        else
                        {
                            _17080 = _15729;
                            _17079 = _15726;
                        }
                    }
                    float3 _15780;
                    do
                    {
                        float4 _10984 = _1443.sample(_1443Smplr, _3439._m7);
                        float3 _10992 = ((_10984.xyz * 2.0) - float3(1.0)) * _332._m15;
                        float _10910 = length(_10992);
                        if (_10910 == 0.0)
                        {
                            _15780 = _15729;
                            break;
                        }
                        float _10936 = _10910 * ((dot(_3439._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _10992)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10936 == 0.0)
                        {
                            _15780 = _15729;
                            break;
                        }
                        float3 _10952 = (_3439._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                        float3 _11007 = floor(_10952);
                        float3 _11010 = _10952 - _11007;
                        float3 _11018 = (_11010 * _11010) * (float3(3.0) - (_11010 * 2.0));
                        float3 _11092 = fract(_11007 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11101 = _11092 + float3(dot(_11092, _11092.yxz + float3(19.1900005340576171875)));
                        float _11103 = _11101.x;
                        float _11105 = _11101.y;
                        float _11108 = _11101.z;
                        float3 _11135 = fract((_11007 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11144 = _11135 + float3(dot(_11135, _11135.yxz + float3(19.1900005340576171875)));
                        float _11146 = _11144.x;
                        float _11148 = _11144.y;
                        float _11151 = _11144.z;
                        float _11032 = _11018.x;
                        float3 _11178 = fract((_11007 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11187 = _11178 + float3(dot(_11178, _11178.yxz + float3(19.1900005340576171875)));
                        float _11189 = _11187.x;
                        float _11191 = _11187.y;
                        float _11194 = _11187.z;
                        float3 _11221 = fract((_11007 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11230 = _11221 + float3(dot(_11221, _11221.yxz + float3(19.1900005340576171875)));
                        float _11232 = _11230.x;
                        float _11234 = _11230.y;
                        float _11237 = _11230.z;
                        float _11050 = _11018.z;
                        float3 _11264 = fract((_11007 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11273 = _11264 + float3(dot(_11264, _11264.yxz + float3(19.1900005340576171875)));
                        float _11275 = _11273.x;
                        float _11277 = _11273.y;
                        float _11280 = _11273.z;
                        float3 _11307 = fract((_11007 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11316 = _11307 + float3(dot(_11307, _11307.yxz + float3(19.1900005340576171875)));
                        float _11318 = _11316.x;
                        float _11320 = _11316.y;
                        float _11323 = _11316.z;
                        float3 _11350 = fract((_11007 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11359 = _11350 + float3(dot(_11350, _11350.yxz + float3(19.1900005340576171875)));
                        float _11361 = _11359.x;
                        float _11363 = _11359.y;
                        float _11366 = _11359.z;
                        float3 _11393 = fract((_11007 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11402 = _11393 + float3(dot(_11393, _11393.yxz + float3(19.1900005340576171875)));
                        float _11404 = _11402.x;
                        float _11406 = _11402.y;
                        float _11409 = _11402.z;
                        float _11087 = mix(mix(mix(dot(_11010, float3(-1.0) + (fract(float3((_11103 + _11105) * _11108, (_11103 + _11108) * _11105, (_11105 + _11108) * _11103)) * 2.0)), dot(_11010 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11146 + _11148) * _11151, (_11146 + _11151) * _11148, (_11148 + _11151) * _11146)) * 2.0)), _11032), mix(dot(_11010 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11189 + _11191) * _11194, (_11189 + _11194) * _11191, (_11191 + _11194) * _11189)) * 2.0)), dot(_11010 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11232 + _11234) * _11237, (_11232 + _11237) * _11234, (_11234 + _11237) * _11232)) * 2.0)), _11032), _11050), mix(mix(dot(_11010 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11275 + _11277) * _11280, (_11275 + _11280) * _11277, (_11277 + _11280) * _11275)) * 2.0)), dot(_11010 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11318 + _11320) * _11323, (_11318 + _11323) * _11320, (_11320 + _11323) * _11318)) * 2.0)), _11032), mix(dot(_11010 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11361 + _11363) * _11366, (_11361 + _11366) * _11363, (_11363 + _11366) * _11361)) * 2.0)), dot(_11010 - float3(1.0), float3(-1.0) + (fract(float3((_11404 + _11406) * _11409, (_11404 + _11409) * _11406, (_11406 + _11409) * _11404)) * 2.0)), _11032), _11050), _11018.y);
                        _15780 = _15729 + fast::max(float3(0.0), ((_9316 + _15729) * _10936) * fast::clamp(powr(1.019999980926513671875 - abs(_11087), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11454 = (_1024._m7 & 112) != int(0u);
                    bool _11458 = (_1024._m7 & 8) != int(0u);
                    bool _11461 = _1024._m14 != 0;
                    float3 _15782;
                    float3 _15783;
                    _15783 = _15780;
                    _15782 = _15726;
                    float3 _17093;
                    float3 _17094;
                    float _17239;
                    float _15930;
                    for (int _15781 = 0; _15781 < _332._m27; _15930 = _17239, _15783 = _17094, _15782 = _17093, _15781++)
                    {
                        float3 _11481 = fast::normalize(_332._m2 * float4(_332._m29[_15781]._m0.xyz, 0.0)).xyz;
                        float _11485 = dot(_11481, _15713);
                        float _15898;
                        if ((_11454 || _11458) || _11461)
                        {
                            _15898 = abs(_11485);
                        }
                        else
                        {
                            _15898 = fast::max(0.0, _11485);
                        }
                        if (_15898 <= 0.0)
                        {
                            _17239 = _15930;
                            _17094 = _15783;
                            _17093 = _15782;
                            continue;
                        }
                        float _15944;
                        if (_332._m29[_15781]._m5 > 0.0)
                        {
                            float _11600 = mix(1.0, _1635.sample(_1635Smplr, (((_3439._m0.xy + (_332._m41.xy * (_332._m41.z - _3439._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_15781]._m5 * fast::clamp(1.0 - ((_3439._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                            if (_11600 <= 0.0)
                            {
                                _17239 = _15930;
                                _17094 = _15783;
                                _17093 = _15782;
                                continue;
                            }
                            _15944 = _11600;
                        }
                        else
                        {
                            _15944 = 1.0;
                        }
                        float _15925;
                        do
                        {
                            if (_332._m29[_15781]._m3 == 0)
                            {
                                _15925 = 1.0;
                                break;
                            }
                            float2 _11652 = float2(1.0) / float2(int3(_1750.get_width(), _1750.get_height(), _1750.get_array_size()).xy);
                            bool _15917;
                            float _15926;
                            int _15901 = 0;
                            for (;;)
                            {
                                if (_15901 < _332._m29[_15781]._m3)
                                {
                                    int _11735 = _15901 / 4;
                                    int _11737 = spvSMod(_15901, 4);
                                    float4 _11753 = _332._m29[_15781]._m7[_15901] * float4(_3439._m0 + (_9262 * _332._m29[_15781]._m2[_11735][_11737]), 1.0);
                                    float _11756 = _11753.x * 0.5;
                                    float _11757 = _11756 + 0.5;
                                    float _11760 = _11753.y * 0.5;
                                    float _11761 = 0.5 - _11760;
                                    float _11763 = _11753.z;
                                    float3 _11764 = float3(_11757, _11761, _11763);
                                    float _11780 = _11652.x * 2.0;
                                    float _11781 = fast::min(fast::min(_11757, _11761), fast::min(0.5 - _11756, _11760 + 0.5)) - _11780;
                                    if ((isunordered(_11781, 0.0) || _11781 < 0.0))
                                    {
                                        _15901++;
                                        continue;
                                    }
                                    float _11829 = float(_332._m29[_15781]._m4 + _15901);
                                    int _15902;
                                    float _15903;
                                    _15903 = 0.0;
                                    _15902 = -1;
                                    float _15924;
                                    for (; _15902 <= 1; _15903 = _15924, _15902++)
                                    {
                                        _15924 = _15903;
                                        for (int _15922 = -1; _15922 <= 1; )
                                        {
                                            float4 _11856 = float4(_11764.xy + (float2(float(_15902), float(_15922)) * _11652), _11829, _11763);
                                            _15924 += _1750.sample_compare(_1750Smplr, _11856.xy, uint(rint(_11856.z)), _11763);
                                            _15922++;
                                            continue;
                                        }
                                    }
                                    float _11870 = _15903 * 0.111111111938953399658203125;
                                    int _11801 = _15901 + 1;
                                    bool _11807 = _332._m29[_15781]._m6 > 0.0;
                                    float _15904;
                                    if ((_11801 == _332._m29[_15781]._m3) && _11807)
                                    {
                                        _15904 = mix(1.0, _11870, fast::clamp(_11781 / _332._m29[_15781]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15904 = _11870;
                                    }
                                    float _11677 = _11781 * 10.0;
                                    bool _11679 = _11677 < 1.0;
                                    bool _11686;
                                    if (_11679)
                                    {
                                        _11686 = _11801 < _332._m29[_15781]._m3;
                                    }
                                    else
                                    {
                                        _11686 = _11679;
                                    }
                                    float _15914;
                                    if (_11686)
                                    {
                                        float4 _11895 = _332._m29[_15781]._m7[_11801] * float4(_3439._m0 + (_9262 * _332._m29[_15781]._m2[_11801 / 4][spvSMod(_11801, 4)]), 1.0);
                                        float _11898 = _11895.x * 0.5;
                                        float _11899 = _11898 + 0.5;
                                        float _11902 = _11895.y * 0.5;
                                        float _11903 = 0.5 - _11902;
                                        float _11905 = _11895.z;
                                        float3 _11906 = float3(_11899, _11903, _11905);
                                        float _11923 = fast::min(fast::min(_11899, _11903), fast::min(0.5 - _11898, _11902 + 0.5)) - _11780;
                                        float _15915;
                                        if (_11923 >= 0.0)
                                        {
                                            float _11971 = float(_332._m29[_15781]._m4 + _11801);
                                            int _15909;
                                            float _15910;
                                            _15910 = 0.0;
                                            _15909 = -1;
                                            float _15921;
                                            for (; _15909 <= 1; _15910 = _15921, _15909++)
                                            {
                                                _15921 = _15910;
                                                for (int _15919 = -1; _15919 <= 1; )
                                                {
                                                    float4 _11998 = float4(_11906.xy + (float2(float(_15909), float(_15919)) * _11652), _11971, _11905);
                                                    _15921 += _1750.sample_compare(_1750Smplr, _11998.xy, uint(rint(_11998.z)), _11905);
                                                    _15919++;
                                                    continue;
                                                }
                                            }
                                            float _12012 = _15910 * 0.111111111938953399658203125;
                                            float _15911;
                                            if (((_15901 + 2) == _332._m29[_15781]._m3) && _11807)
                                            {
                                                _15911 = mix(1.0, _12012, fast::clamp(_11923 / _332._m29[_15781]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15911 = _12012;
                                            }
                                            _15915 = mix(_15911, _15904, _11677);
                                        }
                                        else
                                        {
                                            float _15916;
                                            if (_11807)
                                            {
                                                _15916 = mix(1.0, _15904, _11677);
                                            }
                                            else
                                            {
                                                _15916 = _15904;
                                            }
                                            _15915 = _15916;
                                        }
                                        _15914 = _15915;
                                    }
                                    else
                                    {
                                        _15914 = _15904;
                                    }
                                    _15926 = _15914;
                                    _15917 = true;
                                    break;
                                }
                                else
                                {
                                    _15926 = _15930;
                                    _15917 = false;
                                    break;
                                }
                            }
                            if (_15917)
                            {
                                _15925 = _15926;
                                break;
                            }
                            _15925 = 1.0;
                            break;
                        } while(false);
                        float _11527 = _15944 * _15925;
                        if (_11527 <= 0.0)
                        {
                            _17239 = _15925;
                            _17094 = _15783;
                            _17093 = _15782;
                            continue;
                        }
                        float3 _12032 = (_332._m29[_15781]._m1.xyz * _332._m29[_15781]._m1.w) * _332._m13;
                        float3 _12045 = powr(fast::max(mix(float3(dot(_12032, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12032, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17239 = _15925;
                        _17094 = _15783 + ((_12045 * _15898) * _11527);
                        _17093 = _15782 + (((_12045 * _11527) * _15325.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11481 + _3444), _15713)), _15712.w));
                    }
                    _15790 = _15782;
                    _15785 = _15783;
                    _15784 = _9316;
                }
                else
                {
                    _15790 = float3(0.0);
                    _15785 = float3(0.0);
                    _15784 = float3(0.0);
                }
                float3 _15799;
                float3 _15800;
                float3 _15801;
                if (_8845 > 0.0)
                {
                    float3 _8883 = float3(_8845);
                    bool _12097;
                    if (_3459)
                    {
                        _12097 = (_1024._m7 & 120) == 0;
                    }
                    else
                    {
                        _12097 = _3459;
                    }
                    float3 _12100 = fast::normalize(_3439._m1);
                    float3 _15787;
                    _15787 = float3(0.0);
                    float3 _17095;
                    for (int _15786 = 0; _15786 < _332._m27; _15787 = _17095, _15786++)
                    {
                        float _12113 = dot(_332._m29[_15786]._m0.xyz, _12100);
                        float _15876;
                        if (_12097)
                        {
                            _15876 = fast::max(0.0, _12113);
                        }
                        else
                        {
                            _15876 = abs(_12113);
                        }
                        if (_15876 <= 0.0)
                        {
                            _17095 = _15787;
                            continue;
                        }
                        float _15878;
                        if (_332._m29[_15786]._m5 > 0.0)
                        {
                            _15878 = mix(1.0, _1635.sample(_1635Smplr, (((_3439._m0.xy + (_332._m41.xy * (_332._m41.z - _3439._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_15786]._m5 * fast::clamp(1.0 - ((_3439._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15878 = 1.0;
                        }
                        float _15891;
                        if (_15878 > 0.0)
                        {
                            float _15881;
                            do
                            {
                                int _12229 = _332._m29[_15786]._m3 - 1;
                                if (_12229 < 0)
                                {
                                    _15881 = 1.0;
                                    break;
                                }
                                float4 _12310 = _332._m29[_15786]._m7[_12229] * float4(_3439._m0 + (_12100 * _332._m29[_15786]._m2[_12229 / 4][spvSMod(_12229, 4)]), 1.0);
                                float _12313 = _12310.x * 0.5;
                                float _12314 = _12313 + 0.5;
                                float _12317 = _12310.y * 0.5;
                                float _12318 = 0.5 - _12317;
                                float _12320 = _12310.z;
                                float _12338 = fast::min(fast::min(_12314, _12318), fast::min(0.5 - _12313, _12317 + 0.5)) - ((float2(1.0) / float2(int3(_1750.get_width(), _1750.get_height(), _1750.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12338, 0.0) || _12338 < 0.0))
                                {
                                    _15881 = 1.0;
                                    break;
                                }
                                float4 _12265 = float4(_12314, _12318, float(_332._m29[_15786]._m4 + _12229), _12320);
                                float _12267 = _1750.sample_compare(_1750Smplr, _12265.xy, uint(rint(_12265.z)), _12320);
                                float _15880;
                                if (_332._m29[_15786]._m6 > 0.0)
                                {
                                    _15880 = mix(1.0, _12267, fast::clamp(_12338 / _332._m29[_15786]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15880 = _12267;
                                }
                                _15881 = _15880;
                                break;
                            } while(false);
                            _15891 = _15878 * _15881;
                        }
                        else
                        {
                            _15891 = _15878;
                        }
                        float3 _12360 = (_332._m29[_15786]._m1.xyz * _332._m29[_15786]._m1.w) * _332._m13;
                        _17095 = _15787 + ((powr(fast::max(mix(float3(dot(_12360, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12360, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15876) * _15891);
                    }
                    _15801 = mix(_15784, _3439._m9, _8883);
                    _15800 = mix(_15785, _3439._m10 + _15787, _8883);
                    _15799 = _15790 * (1.0 - _8845);
                }
                else
                {
                    _15801 = _15784;
                    _15800 = _15785;
                    _15799 = _15790;
                }
                float4 _3734 = out.m_3433;
                float3 _12394 = powr(fast::max((powr(fast::max(_3734.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15801 * (1.0 - (in.m_3280 * _332._m16))) + _15800, float3(_1024._m19))) + (_15799 * _1024._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3433.x = _12394.x;
                out.m_3433.y = _12394.y;
                out.m_3433.z = _12394.z;
            }
            if ((_1024._m14 & 262144) == 262144)
            {
                float4 _3760 = out.m_3433;
                float3 _3762 = _3760.xyz + (_15610.xyz * _1024._m20);
                out.m_3433.x = _3762.x;
                out.m_3433.y = _3762.y;
                out.m_3433.z = _3762.z;
            }
            float4 _3770 = out.m_3433;
            float4 _15874;
            do
            {
                float _12522 = _332._m6.w * _332._m34;
                float3 _12596 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _12597 = -_12596;
                float _12549 = _12597.z;
                float _12553 = fast::min(_12549, _3439._m0.z);
                float _12557 = fast::max(_12549, _3439._m0.z);
                float _12560 = _12557 - _12553;
                float _15851;
                if (_12560 > 1.0)
                {
                    _15851 = ((fast::min(_12557, _332._m35) - fast::min(_12553, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_12553, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_12557, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _12560;
                }
                else
                {
                    _15851 = exp((-fast::max((0.5 * (_12553 + _12557)) - _332._m35, 0.0)) / _332._m37);
                }
                float _12536 = _12522 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3449 * mix(_15851, 1.0, _332._m36));
                float _15856;
                do
                {
                    if (_332._m6.w <= 0.0)
                    {
                        _15856 = 0.0;
                        break;
                    }
                    float _15852;
                    do
                    {
                        if (_332._m28.y <= 0.0)
                        {
                            _15852 = 0.0;
                            break;
                        }
                        _15852 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_12597, _3439._m0));
                        break;
                    } while(false);
                    float _15855;
                    do
                    {
                        if (_332._m7.w <= 0.0)
                        {
                            _15855 = 0.0;
                            break;
                        }
                        float _15854;
                        _15854 = 0.0;
                        for (int _15853 = 0; _15853 < 16; )
                        {
                            float2 _12764 = mix(_12597.xy, _3439._m0.xy, float2((float(_15853) + 0.5) * 0.0625));
                            float2 _12775 = fast::min(_12764 - _332._m8.xy, _332._m8.zw - _12764);
                            _15854 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_12775.x, _12775.y)));
                            _15853++;
                            continue;
                        }
                        _15855 = 1.0 - exp(-(((_15854 * 0.375) * distance(_12597.xy, _3439._m0.xy)) / _332._m7.w));
                        break;
                    } while(false);
                    _15856 = _332._m6.w * fast::max(_15852, _15855);
                    break;
                } while(false);
                float _15863;
                if ((_1024._m14 & 16777216) == 16777216)
                {
                    _15863 = 1.0 - smoothstep(_1024._m24, _1024._m25, _3449);
                }
                else
                {
                    _15863 = 1.0;
                }
                if ((_1024._m14 & 67108864) == 67108864)
                {
                    float3 _12436 = mix(_3770.xyz, _332._m6.xyz, float3(_12536));
                    float4 _15561;
                    _15561.x = _12436.x;
                    _15561.y = _12436.y;
                    _15561.z = _12436.z;
                    float3 _12815 = fast::normalize(_3439._m0 + _12596);
                    float4 _12849 = _894.sample(_894Smplr, float3(-_12815.x, _12815.yz));
                    float _12872 = fast::max(dot(_12815, _332._m31.xyz), 0.0);
                    float _12876 = 1.0 - abs(_12815.z);
                    float _15869;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _15869 = 0.0;
                            break;
                        }
                        float3 _12931 = fast::normalize(_12815);
                        float _12933 = _12931.z;
                        float _15868;
                        if (_12933 > 0.0)
                        {
                            _15868 = fast::clamp((fast::max(_332._m35 - _12549, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12549, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_12933 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15868 = 1.0;
                        }
                        _15869 = (_12522 * (1.0 - smoothstep(0.0, _332._m7.z, _12933))) * mix(_15868, 1.0, _332._m36);
                        break;
                    } while(false);
                    _15874 = float4(mix(_15561.xyz, mix((_12849.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_12872 * _12872) * _12872) * _12872) * _12876) * _12876) + (0.5 * powr(_12872, 64.0)))), _332._m6.xyz, float3(fast::max(_15869, _332._m6.w * _332._m30.w))), float3(_15856)), _3770.w * _15863);
                    break;
                }
                float4 _15875;
                if (_1024._m26 < 0.0)
                {
                    float3 _12473 = mix(_3770.xyz, _332._m6.xyz, float3(_12536));
                    float4 _15583 = _3770;
                    _15583.x = _12473.x;
                    _15583.y = _12473.y;
                    _15583.z = _12473.z;
                    float3 _13016 = fast::normalize(_3439._m0 + _12596);
                    float4 _13050 = _894.sample(_894Smplr, float3(-_13016.x, _13016.yz));
                    float _13073 = fast::max(dot(_13016, _332._m31.xyz), 0.0);
                    float _13077 = 1.0 - abs(_13016.z);
                    float _15865;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _15865 = 0.0;
                            break;
                        }
                        float3 _13132 = fast::normalize(_13016);
                        float _13134 = _13132.z;
                        float _15864;
                        if (_13134 > 0.0)
                        {
                            _15864 = fast::clamp((fast::max(_332._m35 - _12549, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12549, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_13134 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15864 = 1.0;
                        }
                        _15865 = (_12522 * (1.0 - smoothstep(0.0, _332._m7.z, _13134))) * mix(_15864, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _12486 = mix(_15583.xyz, mix((_13050.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_13073 * _13073) * _13073) * _13073) * _13077) * _13077) + (0.5 * powr(_13073, 64.0)))), _332._m6.xyz, float3(fast::max(_15865, _332._m6.w * _332._m30.w))), float3(_15856));
                    float4 _15596 = _15583;
                    _15596.x = _12486.x;
                    _15596.y = _12486.y;
                    _15596.z = _12486.z;
                    _15875 = _15596;
                }
                else
                {
                    _15875 = mix(float4(_1024._m26, _1024._m26, _1024._m26, _1024._m27), _3770, float4(((1.0 - _12536) * (1.0 - _15856)) * _15863));
                }
                _15874 = _15875;
                break;
            } while(false);
            out.m_3433 = _15874;
        }
        if (_332._m26 == 1)
        {
            float3 _16581;
            do
            {
                int3 _13261 = clamp(int3(floor(((_3439._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                int _13288 = (((((_13261.z * int(_332._m5._m3.y)) + _13261.y) * int(_332._m5._m3.x)) + _13261.x) * 2) + 1;
                if (_1369._m0[_13288] < 3)
                {
                    _16581 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1369._m0[_13288] < 6)
                    {
                        _16581 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1369._m0[_13288] < 9)
                        {
                            _16581 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16581 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3433.x = _16581.x;
            out.m_3433.y = _16581.y;
            out.m_3433.z = _16581.z;
        }
        break;
    } while(false);
    return out;
}


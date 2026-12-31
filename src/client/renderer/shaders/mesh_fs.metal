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

struct _253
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

struct _315
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _320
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

struct _322
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _315 _m5;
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
    _320 _m29[2];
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

struct _986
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
    float4 _m33[3];
};

struct _1309
{
    int _m0[1];
};

struct _1326
{
    int _m0[1];
};

struct _2912
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2914
{
    int _m0;
    _2912 _m1[1];
};

struct _2944
{
    int _m0;
    _2912 _m1[1];
};

struct _2951
{
    uint4 _m0[4];
    float _m1;
};

constant float _15538 = {};
constant float4 _17581 = {};

constant spvUnsafeArray<float2, 16> _2532 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3391 [[color(0)]];
    float m_3382 [[color(1)]];
};

struct main0_in
{
    float3 m_3397_m0 [[user(locn0)]];
    float3 m_3397_m1 [[user(locn1)]];
    float3 m_3397_m2 [[user(locn2)]];
    float3 m_3397_m3 [[user(locn3)]];
    float3 m_3397_m4 [[user(locn4)]];
    float3 m_3397_m5 [[user(locn5)]];
    float2 m_3397_m6 [[user(locn6)]];
    float3 m_3397_m7 [[user(locn7)]];
    float4 m_3397_m8 [[user(locn8)]];
    float3 m_3397_m9 [[user(locn9)]];
    float3 m_3397_m10 [[user(locn10)]];
    float m_3397_m11 [[user(locn11)]];
    float m_3363 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _322& _324 [[buffer(0)]], constant _2951& _2953 [[buffer(1)]], constant _986& _988 [[buffer(2)]], const device _2914& _2916 [[buffer(3)]], const device _2944& _2946 [[buffer(4)]], const device _1309& _1311 [[buffer(5)]], const device _1326& _1328 [[buffer(6)]], texture2d_array<float> _963 [[texture(0)]], depth2d<float> _2265 [[texture(1)]], depth2d<float> _2276 [[texture(2)]], depth2d<float> _2287 [[texture(3)]], depth2d<float> _2298 [[texture(4)]], depth2d<float> _2309 [[texture(5)]], depth2d<float> _2316 [[texture(6)]], texture3d<float> _1385 [[texture(7)]], texture3d<float> _1400 [[texture(8)]], texturecube<float> _886 [[texture(9)]], texture2d<float> _1103 [[texture(10)]], texture2d<float> _1107 [[texture(11)]], depth2d_array<float> _1835 [[texture(12)]], texture2d<float> _1720 [[texture(13)]], texture2d<float> _1468 [[texture(14)]], sampler _963Smplr [[sampler(0)]], sampler _2265Smplr [[sampler(1)]], sampler _2276Smplr [[sampler(2)]], sampler _2287Smplr [[sampler(3)]], sampler _2298Smplr [[sampler(4)]], sampler _2309Smplr [[sampler(5)]], sampler _2316Smplr [[sampler(6)]], sampler _1385Smplr [[sampler(7)]], sampler _1400Smplr [[sampler(8)]], sampler _886Smplr [[sampler(9)]], sampler _1103Smplr [[sampler(10)]], sampler _1107Smplr [[sampler(11)]], sampler _1835Smplr [[sampler(12)]], sampler _1720Smplr [[sampler(13)]], sampler _1468Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _253 _3397 = {};
    _3397._m0 = in.m_3397_m0;
    _3397._m1 = in.m_3397_m1;
    _3397._m2 = in.m_3397_m2;
    _3397._m3 = in.m_3397_m3;
    _3397._m4 = in.m_3397_m4;
    _3397._m5 = in.m_3397_m5;
    _3397._m6 = in.m_3397_m6;
    _3397._m7 = in.m_3397_m7;
    _3397._m8 = in.m_3397_m8;
    _3397._m9 = in.m_3397_m9;
    _3397._m10 = in.m_3397_m10;
    _3397._m11 = in.m_3397_m11;
    do
    {
        out.m_3382 = gl_FragCoord.z;
        if (_324._m25 != 0)
        {
            out.m_3391 = float4(1.0);
            break;
        }
        float3 _3402 = fast::normalize(-_3397._m2);
        float _3407 = length(_3397._m2);
        bool _3417 = _988._m14 == 0;
        if (_3417)
        {
            float3 _3840 = float3(_3397._m6, 0.0);
            float4 _3841 = _963.sample(_963Smplr, _3840.xy, uint(rint(_3840.z)));
            float4 _16373;
            do
            {
                if (int3(_963.get_width(), _963.get_height(), _963.get_array_size()).z < 4)
                {
                    _16373 = float4(0.0);
                    break;
                }
                float3 _3858 = float3(_3397._m6, 3.0);
                _16373 = _963.sample(_963Smplr, _3858.xy, uint(rint(_3858.z)));
                break;
            } while(false);
            float3 _3437 = _3841.xyz * (1.0 - _16373.w);
            _3841.x = _3437.x;
            _3841.y = _3437.y;
            _3841.z = _3437.z;
            float3 _3456 = _3841.xyz + ((_988._m33[0] * _16373.x).xyz * _16373.w);
            float4 _14901 = _3841;
            _14901.x = _3456.x;
            _14901.y = _3456.y;
            _14901.z = _3456.z;
            float3 _3475 = _14901.xyz + ((_988._m33[1] * _16373.y).xyz * _16373.w);
            float4 _14909 = _14901;
            _14909.x = _3475.x;
            _14909.y = _3475.y;
            _14909.z = _3475.z;
            float3 _3494 = _14909.xyz + ((_988._m33[2] * _16373.z).xyz * _16373.w);
            float4 _14917 = _14909;
            _14917.x = _3494.x;
            _14917.y = _3494.y;
            _14917.z = _3494.z;
            float4 _16377;
            if (_324._m26 == 2)
            {
                float3 _16375;
                do
                {
                    int3 _3921 = clamp(int3(floor(((_3397._m0 - _324._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_324._m5._m3.xyz) - int3(1));
                    int _3948 = (((((_3921.z * int(_324._m5._m3.y)) + _3921.y) * int(_324._m5._m3.x)) + _3921.x) * 2) + 1;
                    if (_1311._m0[_3948] < 3)
                    {
                        _16375 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1311._m0[_3948] < 6)
                        {
                            _16375 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1311._m0[_3948] < 9)
                            {
                                _16375 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16375 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3870 = _16375 * (0.5 + dot(_14917.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14926 = _14917;
                _14926.x = _3870.x;
                _14926.y = _3870.y;
                _14926.z = _3870.z;
                _16377 = _14926;
            }
            else
            {
                _16377 = _14917;
            }
            out.m_3391 = _16377 * _3397._m8;
            float _3993 = fast::clamp((_3407 - _324._m17) * 0.0078125, 0.0, 1.0);
            float3 _16498;
            float3 _16499;
            float3 _16504;
            if (_3993 < 1.0)
            {
                float4 _16426;
                float3 _16427;
                if ((_988._m14 & 131072) == 131072)
                {
                    _16427 = fast::normalize(_3397._m3);
                    _16426 = float4(_16377.xyz, powr(1.0 + _988._m11, 4.0));
                }
                else
                {
                    float3 _4125 = float3(_3397._m6, 1.0);
                    float3 _4136 = float3(_988._m9, _988._m9, 1.0);
                    float3 _4160 = float3(_3397._m6, 2.0);
                    float4 _4161 = _963.sample(_963Smplr, _4160.xy, uint(rint(_4160.z)));
                    float2 _4193;
                    _4193.x = _963.calculate_clamped_lod(_963Smplr, _3397._m6);
                    _4193.y = _963.calculate_unclamped_lod(_963Smplr, _3397._m6);
                    float _4215 = powr(1.0 + (_988._m11 * _4161.w), 4.0);
                    _16427 = fast::normalize(float3x3(_3397._m4, _3397._m5, _3397._m3) * (((_963.sample(_963Smplr, _4125.xy, uint(rint(_4125.z))).xyz * 2.0) - float3(1.0)) * _4136));
                    _16426 = float4(_4161.xyz * _988._m10, _4215 * fast::min(1.0 / (1.0 + (_4215 * ((1.0 / fast::clamp(length(((_963.sample(_963Smplr, _4125.xy, uint(rint(_4125.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4136), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4215 * ((1.0 / fast::clamp(length(((_963.sample(_963Smplr, _4125.xy, uint(rint(_4125.z)), level(fast::max(1.0, _4193.x))).xyz * 2.0) - float3(1.0)) * _4136), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4267 = powr(fast::max(_16426.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14941;
                _14941.x = _4267.x;
                _14941.y = _4267.y;
                _14941.z = _4267.z;
                float _4275 = fract(sin(dot(_3397._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4005 = sin(_4275);
                float _4007 = cos(_4275);
                float3 _4390 = fast::normalize(_3397._m1);
                float _4411 = 0.5 * _4390.z;
                float4 _4449 = _1400.sample(_1400Smplr, _3397._m7);
                float4 _4456 = _1400.sample(_1400Smplr, _3397._m7);
                float _4421 = fast::max(0.25, _4449.y) * (1.0 - (_4456.x * _324._m16));
                float3 _16429;
                _16429 = float3(0.0);
                for (int _16428 = 0; _16428 < _324._m27; )
                {
                    float3 _4509 = (_324._m29[_16428]._m1.xyz * _324._m29[_16428]._m1.w) * _324._m13;
                    _16429 += (powr(fast::max(mix(float3(dot(_4509, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4509, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_324._m29[_16428]._m0.z, 0.0));
                    _16428++;
                    continue;
                }
                float3 _4444 = (powr(fast::max((powr(float3(2.0) + _886.sample(_886Smplr, _4390, level(6.0)).xyz, float3(2.0)) * float3(_324._m12)) * _4421, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4411)) + (((_16429 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4421), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4411));
                float3 _16441;
                float3 _16444;
                if (_324._m23 == 0)
                {
                    int3 _4550 = clamp(int3(floor(((_3397._m0 - _324._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_324._m5._m3.xyz) - int3(1));
                    int _4571 = ((((_4550.z * int(_324._m5._m3.y)) + _4550.y) * int(_324._m5._m3.x)) + _4550.x) * 2;
                    int _4577 = _4571 + 1;
                    float3 _16442;
                    float3 _16445;
                    _16445 = float3(0.0);
                    _16442 = float3(0.0);
                    float3 _17123;
                    float3 _17124;
                    for (int _16430 = 0; _16430 < _1311._m0[_4577]; _16445 = _17124, _16442 = _17123, _16430++)
                    {
                        int _4320 = _1311._m0[_4571] + _16430;
                        do
                        {
                            float3 _4614 = _2916._m1[_1328._m0[_4320]]._m0.xyz - _3397._m0;
                            float _4623 = fast::clamp(1.0 - (length(_4614) / _2916._m1[_1328._m0[_4320]]._m0.w), 0.0, 1.0);
                            if (_4623 <= 0.0)
                            {
                                _17124 = _16445;
                                _17123 = _16442;
                                break;
                            }
                            float3 _4637 = fast::normalize(_324._m2 * float4(_4614, 0.0)).xyz;
                            float _4652 = dot(_4637, _16427);
                            float _16971;
                            if ((((_988._m7 & 112) != int(0u)) || ((_988._m7 & 8) != int(0u))) || (_988._m14 != 0))
                            {
                                _16971 = abs(_4652);
                            }
                            else
                            {
                                _16971 = fast::max(0.0, _4652);
                            }
                            if ((_4623 * _16971) <= 0.0)
                            {
                                _17124 = _16445;
                                _17123 = _16442;
                                break;
                            }
                            float3 _4724 = (_2916._m1[_1328._m0[_4320]]._m1.xyz * _2916._m1[_1328._m0[_4320]]._m1.w) * _324._m13;
                            float3 _4737 = powr(fast::max(mix(float3(dot(_4724, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4724, float3(_324._m14)) * _4623, float3(0.0)), float3(2.2000000476837158203125));
                            float _17029;
                            do
                            {
                                if (_2916._m1[_1328._m0[_4320]]._m2.x < 0.0)
                                {
                                    _17029 = 1.0;
                                    break;
                                }
                                float2 _4800 = float2(int2(_2265.get_width(), _2265.get_height()));
                                float2 _4807 = _2916._m1[_1328._m0[_4320]]._m2 / _4800;
                                float3 _4817 = _3397._m0 - _2916._m1[_1328._m0[_4320]]._m0.xyz;
                                float _4829 = ((_2916._m1[_1328._m0[_4320]]._m0.w * 3.0) * (length(_4817) / _2916._m1[_1328._m0[_4320]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4851 = (_3397._m0 + ((_3397._m1 * _4829) * (1.0 - fast::max(dot(_3397._m1, fast::normalize(-_4817)), 0.0)))) - _2916._m1[_1328._m0[_4320]]._m0.xyz;
                                float _4857 = length(_4851) / _2916._m1[_1328._m0[_4320]]._m0.w;
                                float3 _4988 = abs(_4851);
                                float _4990 = _4988.x;
                                float _4992 = _4988.y;
                                bool _4993 = _4990 >= _4992;
                                bool _5001;
                                if (_4993)
                                {
                                    _5001 = _4990 >= _4988.z;
                                }
                                else
                                {
                                    _5001 = _4993;
                                }
                                int _16974;
                                if (_5001)
                                {
                                    _16974 = (_4851.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5027 = _4992 >= _4990;
                                    bool _5035;
                                    if (_5027)
                                    {
                                        _5035 = _4992 >= _4988.z;
                                    }
                                    else
                                    {
                                        _5035 = _5027;
                                    }
                                    int _16976;
                                    if (_5035)
                                    {
                                        _16976 = (_4851.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16976 = (_4851.z > 0.0) ? 4 : 5;
                                    }
                                    _16974 = _16976;
                                }
                                float3 _16979;
                                float3 _16984;
                                if (_16974 == 0)
                                {
                                    _16984 = float3(0.0, -1.0, 0.0);
                                    _16979 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16980;
                                    float3 _16985;
                                    if (_16974 == 1)
                                    {
                                        _16985 = float3(0.0, -1.0, 0.0);
                                        _16980 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16981;
                                        float3 _16986;
                                        if (_16974 == 2)
                                        {
                                            _16986 = float3(0.0, 0.0, 1.0);
                                            _16981 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5099 = _16974 == 3;
                                            float3 _16982;
                                            if (_5099)
                                            {
                                                _16982 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16982 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16974 == 4));
                                            }
                                            _16986 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5099));
                                            _16981 = _16982;
                                        }
                                        _16985 = _16986;
                                        _16980 = _16981;
                                    }
                                    _16984 = _16985;
                                    _16979 = _16980;
                                }
                                float2 _4869 = float2(0.5) / _4800;
                                float2 _4872 = _4807 + _4869;
                                float2 _4878 = (_4807 + float2(0.03125)) - _4869;
                                float _4885 = _4623 * fast::clamp(1.0 - (_3407 * 0.00048828125), 0.0, 1.0);
                                int _16989;
                                if (_4885 > 0.300000011920928955078125)
                                {
                                    _16989 = 1;
                                }
                                else
                                {
                                    _16989 = (_4885 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4898 = max(1, (_324._m18 / _16989));
                                float _16991;
                                _16991 = 0.0;
                                float _4972;
                                for (int _16990 = 0; _16990 < _4898; _16991 = _4972, _16990++)
                                {
                                    float3 _4944 = _4851 + (((_16979 * ((_4007 * _2532[_16990].x) - (_4005 * _2532[_16990].y))) - (_16984 * ((_4005 * _2532[_16990].x) + (_4007 * _2532[_16990].y)))) * _4829);
                                    float3 _5116 = abs(_4944);
                                    float _5118 = _5116.x;
                                    float _5120 = _5116.y;
                                    bool _5121 = _5118 >= _5120;
                                    bool _5129;
                                    if (_5121)
                                    {
                                        _5129 = _5118 >= _5116.z;
                                    }
                                    else
                                    {
                                        _5129 = _5121;
                                    }
                                    float _16992;
                                    float _16997;
                                    float _17002;
                                    int _17007;
                                    if (_5129)
                                    {
                                        bool _5135 = _4944.x > 0.0;
                                        float _16993;
                                        if (_5135)
                                        {
                                            _16993 = -_4944.z;
                                        }
                                        else
                                        {
                                            _16993 = _4944.z;
                                        }
                                        _17007 = _5135 ? 0 : 1;
                                        _17002 = _5118;
                                        _16997 = -_4944.y;
                                        _16992 = _16993;
                                    }
                                    else
                                    {
                                        bool _5155 = _5120 >= _5118;
                                        bool _5163;
                                        if (_5155)
                                        {
                                            _5163 = _5120 >= _5116.z;
                                        }
                                        else
                                        {
                                            _5163 = _5155;
                                        }
                                        float _16994;
                                        float _16999;
                                        float _17004;
                                        int _17009;
                                        if (_5163)
                                        {
                                            bool _5169 = _4944.y > 0.0;
                                            float _17000;
                                            if (_5169)
                                            {
                                                _17000 = _4944.z;
                                            }
                                            else
                                            {
                                                _17000 = -_4944.z;
                                            }
                                            _17009 = _5169 ? 2 : 3;
                                            _17004 = _5120;
                                            _16999 = _17000;
                                            _16994 = _4944.x;
                                        }
                                        else
                                        {
                                            bool _5187 = _4944.z > 0.0;
                                            float _16996;
                                            if (_5187)
                                            {
                                                _16996 = _4944.x;
                                            }
                                            else
                                            {
                                                _16996 = -_4944.x;
                                            }
                                            _17009 = _5187 ? 4 : 5;
                                            _17004 = _5116.z;
                                            _16999 = -_4944.y;
                                            _16994 = _16996;
                                        }
                                        _17007 = _17009;
                                        _17002 = _17004;
                                        _16997 = _16999;
                                        _16992 = _16994;
                                    }
                                    float2 _5212 = (float2(_16992, _16997) / float2(2.0 * _17002)) + float2(0.5);
                                    _5212.y = 1.0 - _5212.y;
                                    float3 _4968 = float3(fast::clamp(_4807 + (_5212 * float2(0.03125)), _4872, _4878), _4857);
                                    float _17012;
                                    do
                                    {
                                        if (_17007 == 0)
                                        {
                                            _17012 = _2265.sample_compare(_2265Smplr, _4968.xy, _4857);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17007 == 1)
                                            {
                                                _17012 = _2276.sample_compare(_2276Smplr, _4968.xy, _4857);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17007 == 2)
                                                {
                                                    _17012 = _2287.sample_compare(_2287Smplr, _4968.xy, _4857);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17007 == 3)
                                                    {
                                                        _17012 = _2298.sample_compare(_2298Smplr, _4968.xy, _4857);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17007 == 4)
                                                        {
                                                            _17012 = _2309.sample_compare(_2309Smplr, _4968.xy, _4857);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17012 = _2316.sample_compare(_2316Smplr, _4968.xy, _4857);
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
                                    _4972 = _16991 + _17012;
                                }
                                _17029 = _16991 / float(_4898);
                                break;
                            } while(false);
                            if (_17029 <= 0.0)
                            {
                                _17124 = _16445;
                                _17123 = _16442;
                                break;
                            }
                            _17124 = _16445 + ((_4737 * _16971) * _17029);
                            _17123 = _16442 + (((_4737 * _17029) * _14941.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4637 + _3402), _16427)), _16426.w));
                            break;
                        } while(false);
                    }
                    _16444 = _16445;
                    _16441 = _16442;
                }
                else
                {
                    _16444 = float3(0.0);
                    _16441 = float3(0.0);
                }
                float3 _16440;
                float3 _16443;
                _16443 = _16444;
                _16440 = _16441;
                spvUnsafeArray<uint4, 4> _4288;
                float3 _17316;
                float3 _17317;
                for (int _16431 = 0; _16431 < _2946._m0; _16443 = _17317, _16440 = _17316, _16431++)
                {
                    _4288[0] = _2953._m0[0u];
                    _4288[1] = _2953._m0[1u];
                    _4288[2] = _2953._m0[2u];
                    _4288[3] = _2953._m0[3u];
                    if ((_4288[_16431 >> 7][(_16431 >> 5) & 3] & (1u << uint(_16431 & 31))) != 0u)
                    {
                        float3 _16943;
                        float3 _16944;
                        do
                        {
                            float3 _5338 = _2946._m1[_16431]._m0.xyz - _3397._m0;
                            float _5347 = fast::clamp(1.0 - (length(_5338) / _2946._m1[_16431]._m0.w), 0.0, 1.0);
                            if (_5347 <= 0.0)
                            {
                                _16944 = _16443;
                                _16943 = _16440;
                                break;
                            }
                            float3 _5361 = fast::normalize(_324._m2 * float4(_5338, 0.0)).xyz;
                            float _5376 = dot(_5361, _16427);
                            float _16791;
                            if ((((_988._m7 & 112) != int(0u)) || ((_988._m7 & 8) != int(0u))) || (_988._m14 != 0))
                            {
                                _16791 = abs(_5376);
                            }
                            else
                            {
                                _16791 = fast::max(0.0, _5376);
                            }
                            if ((_5347 * _16791) <= 0.0)
                            {
                                _16944 = _16443;
                                _16943 = _16440;
                                break;
                            }
                            float3 _5448 = (_2946._m1[_16431]._m1.xyz * _2946._m1[_16431]._m1.w) * _324._m13;
                            float3 _5461 = powr(fast::max(mix(float3(dot(_5448, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5448, float3(_324._m14)) * _5347, float3(0.0)), float3(2.2000000476837158203125));
                            float _16849;
                            do
                            {
                                if (_2946._m1[_16431]._m2.x < 0.0)
                                {
                                    _16849 = 1.0;
                                    break;
                                }
                                float2 _5524 = float2(int2(_2265.get_width(), _2265.get_height()));
                                float2 _5531 = _2946._m1[_16431]._m2 / _5524;
                                float3 _5541 = _3397._m0 - _2946._m1[_16431]._m0.xyz;
                                float _5553 = ((_2946._m1[_16431]._m0.w * 3.0) * (length(_5541) / _2946._m1[_16431]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5575 = (_3397._m0 + ((_3397._m1 * _5553) * (1.0 - fast::max(dot(_3397._m1, fast::normalize(-_5541)), 0.0)))) - _2946._m1[_16431]._m0.xyz;
                                float _5581 = length(_5575) / _2946._m1[_16431]._m0.w;
                                float3 _5712 = abs(_5575);
                                float _5714 = _5712.x;
                                float _5716 = _5712.y;
                                bool _5717 = _5714 >= _5716;
                                bool _5725;
                                if (_5717)
                                {
                                    _5725 = _5714 >= _5712.z;
                                }
                                else
                                {
                                    _5725 = _5717;
                                }
                                int _16794;
                                if (_5725)
                                {
                                    _16794 = (_5575.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5751 = _5716 >= _5714;
                                    bool _5759;
                                    if (_5751)
                                    {
                                        _5759 = _5716 >= _5712.z;
                                    }
                                    else
                                    {
                                        _5759 = _5751;
                                    }
                                    int _16796;
                                    if (_5759)
                                    {
                                        _16796 = (_5575.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16796 = (_5575.z > 0.0) ? 4 : 5;
                                    }
                                    _16794 = _16796;
                                }
                                float3 _16799;
                                float3 _16804;
                                if (_16794 == 0)
                                {
                                    _16804 = float3(0.0, -1.0, 0.0);
                                    _16799 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16800;
                                    float3 _16805;
                                    if (_16794 == 1)
                                    {
                                        _16805 = float3(0.0, -1.0, 0.0);
                                        _16800 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16801;
                                        float3 _16806;
                                        if (_16794 == 2)
                                        {
                                            _16806 = float3(0.0, 0.0, 1.0);
                                            _16801 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5823 = _16794 == 3;
                                            float3 _16802;
                                            if (_5823)
                                            {
                                                _16802 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16802 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16794 == 4));
                                            }
                                            _16806 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5823));
                                            _16801 = _16802;
                                        }
                                        _16805 = _16806;
                                        _16800 = _16801;
                                    }
                                    _16804 = _16805;
                                    _16799 = _16800;
                                }
                                float2 _5593 = float2(0.5) / _5524;
                                float2 _5596 = _5531 + _5593;
                                float2 _5602 = (_5531 + float2(0.03125)) - _5593;
                                float _5609 = _5347 * fast::clamp(1.0 - (_3407 * 0.00048828125), 0.0, 1.0);
                                int _16809;
                                if (_5609 > 0.300000011920928955078125)
                                {
                                    _16809 = 1;
                                }
                                else
                                {
                                    _16809 = (_5609 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5622 = max(1, (_324._m18 / _16809));
                                float _16811;
                                _16811 = 0.0;
                                float _5696;
                                for (int _16810 = 0; _16810 < _5622; _16811 = _5696, _16810++)
                                {
                                    float3 _5668 = _5575 + (((_16799 * ((_4007 * _2532[_16810].x) - (_4005 * _2532[_16810].y))) - (_16804 * ((_4005 * _2532[_16810].x) + (_4007 * _2532[_16810].y)))) * _5553);
                                    float3 _5840 = abs(_5668);
                                    float _5842 = _5840.x;
                                    float _5844 = _5840.y;
                                    bool _5845 = _5842 >= _5844;
                                    bool _5853;
                                    if (_5845)
                                    {
                                        _5853 = _5842 >= _5840.z;
                                    }
                                    else
                                    {
                                        _5853 = _5845;
                                    }
                                    float _16812;
                                    float _16817;
                                    float _16822;
                                    int _16827;
                                    if (_5853)
                                    {
                                        bool _5859 = _5668.x > 0.0;
                                        float _16813;
                                        if (_5859)
                                        {
                                            _16813 = -_5668.z;
                                        }
                                        else
                                        {
                                            _16813 = _5668.z;
                                        }
                                        _16827 = _5859 ? 0 : 1;
                                        _16822 = _5842;
                                        _16817 = -_5668.y;
                                        _16812 = _16813;
                                    }
                                    else
                                    {
                                        bool _5879 = _5844 >= _5842;
                                        bool _5887;
                                        if (_5879)
                                        {
                                            _5887 = _5844 >= _5840.z;
                                        }
                                        else
                                        {
                                            _5887 = _5879;
                                        }
                                        float _16814;
                                        float _16819;
                                        float _16824;
                                        int _16829;
                                        if (_5887)
                                        {
                                            bool _5893 = _5668.y > 0.0;
                                            float _16820;
                                            if (_5893)
                                            {
                                                _16820 = _5668.z;
                                            }
                                            else
                                            {
                                                _16820 = -_5668.z;
                                            }
                                            _16829 = _5893 ? 2 : 3;
                                            _16824 = _5844;
                                            _16819 = _16820;
                                            _16814 = _5668.x;
                                        }
                                        else
                                        {
                                            bool _5911 = _5668.z > 0.0;
                                            float _16816;
                                            if (_5911)
                                            {
                                                _16816 = _5668.x;
                                            }
                                            else
                                            {
                                                _16816 = -_5668.x;
                                            }
                                            _16829 = _5911 ? 4 : 5;
                                            _16824 = _5840.z;
                                            _16819 = -_5668.y;
                                            _16814 = _16816;
                                        }
                                        _16827 = _16829;
                                        _16822 = _16824;
                                        _16817 = _16819;
                                        _16812 = _16814;
                                    }
                                    float2 _5936 = (float2(_16812, _16817) / float2(2.0 * _16822)) + float2(0.5);
                                    _5936.y = 1.0 - _5936.y;
                                    float3 _5692 = float3(fast::clamp(_5531 + (_5936 * float2(0.03125)), _5596, _5602), _5581);
                                    float _16832;
                                    do
                                    {
                                        if (_16827 == 0)
                                        {
                                            _16832 = _2265.sample_compare(_2265Smplr, _5692.xy, _5581);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16827 == 1)
                                            {
                                                _16832 = _2276.sample_compare(_2276Smplr, _5692.xy, _5581);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16827 == 2)
                                                {
                                                    _16832 = _2287.sample_compare(_2287Smplr, _5692.xy, _5581);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16827 == 3)
                                                    {
                                                        _16832 = _2298.sample_compare(_2298Smplr, _5692.xy, _5581);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16827 == 4)
                                                        {
                                                            _16832 = _2309.sample_compare(_2309Smplr, _5692.xy, _5581);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16832 = _2316.sample_compare(_2316Smplr, _5692.xy, _5581);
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
                                    _5696 = _16811 + _16832;
                                }
                                _16849 = _16811 / float(_5622);
                                break;
                            } while(false);
                            if (_16849 <= 0.0)
                            {
                                _16944 = _16443;
                                _16943 = _16440;
                                break;
                            }
                            _16944 = _16443 + ((_5461 * _16791) * _16849);
                            _16943 = _16440 + (((_5461 * _16849) * _14941.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5361 + _3402), _16427)), _16426.w));
                            break;
                        } while(false);
                        _17317 = _16944;
                        _17316 = _16943;
                    }
                    else
                    {
                        _17317 = _16443;
                        _17316 = _16440;
                    }
                }
                float3 _16494;
                do
                {
                    float4 _6112 = _1385.sample(_1385Smplr, _3397._m7);
                    float3 _6120 = ((_6112.xyz * 2.0) - float3(1.0)) * _324._m15;
                    float _6038 = length(_6120);
                    if (_6038 == 0.0)
                    {
                        _16494 = _16443;
                        break;
                    }
                    float _6064 = _6038 * ((dot(_3397._m3, fast::normalize(float3x3(_324._m2[0].xyz, _324._m2[1].xyz, _324._m2[2].xyz) * _6120)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6064 == 0.0)
                    {
                        _16494 = _16443;
                        break;
                    }
                    float3 _6080 = (_3397._m0 * 0.0500000007450580596923828125) + float3(float(_324._m11) * 0.0005000000237487256526947021484375);
                    float3 _6135 = floor(_6080);
                    float3 _6138 = _6080 - _6135;
                    float3 _6146 = (_6138 * _6138) * (float3(3.0) - (_6138 * 2.0));
                    float3 _6220 = fract(_6135 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6229 = _6220 + float3(dot(_6220, _6220.yxz + float3(19.1900005340576171875)));
                    float _6231 = _6229.x;
                    float _6233 = _6229.y;
                    float _6236 = _6229.z;
                    float3 _6263 = fract((_6135 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6272 = _6263 + float3(dot(_6263, _6263.yxz + float3(19.1900005340576171875)));
                    float _6274 = _6272.x;
                    float _6276 = _6272.y;
                    float _6279 = _6272.z;
                    float _6160 = _6146.x;
                    float3 _6306 = fract((_6135 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6315 = _6306 + float3(dot(_6306, _6306.yxz + float3(19.1900005340576171875)));
                    float _6317 = _6315.x;
                    float _6319 = _6315.y;
                    float _6322 = _6315.z;
                    float3 _6349 = fract((_6135 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6358 = _6349 + float3(dot(_6349, _6349.yxz + float3(19.1900005340576171875)));
                    float _6360 = _6358.x;
                    float _6362 = _6358.y;
                    float _6365 = _6358.z;
                    float _6178 = _6146.z;
                    float3 _6392 = fract((_6135 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6401 = _6392 + float3(dot(_6392, _6392.yxz + float3(19.1900005340576171875)));
                    float _6403 = _6401.x;
                    float _6405 = _6401.y;
                    float _6408 = _6401.z;
                    float3 _6435 = fract((_6135 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6444 = _6435 + float3(dot(_6435, _6435.yxz + float3(19.1900005340576171875)));
                    float _6446 = _6444.x;
                    float _6448 = _6444.y;
                    float _6451 = _6444.z;
                    float3 _6478 = fract((_6135 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6487 = _6478 + float3(dot(_6478, _6478.yxz + float3(19.1900005340576171875)));
                    float _6489 = _6487.x;
                    float _6491 = _6487.y;
                    float _6494 = _6487.z;
                    float3 _6521 = fract((_6135 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6530 = _6521 + float3(dot(_6521, _6521.yxz + float3(19.1900005340576171875)));
                    float _6532 = _6530.x;
                    float _6534 = _6530.y;
                    float _6537 = _6530.z;
                    float _6215 = mix(mix(mix(dot(_6138, float3(-1.0) + (fract(float3((_6231 + _6233) * _6236, (_6231 + _6236) * _6233, (_6233 + _6236) * _6231)) * 2.0)), dot(_6138 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6274 + _6276) * _6279, (_6274 + _6279) * _6276, (_6276 + _6279) * _6274)) * 2.0)), _6160), mix(dot(_6138 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6317 + _6319) * _6322, (_6317 + _6322) * _6319, (_6319 + _6322) * _6317)) * 2.0)), dot(_6138 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6360 + _6362) * _6365, (_6360 + _6365) * _6362, (_6362 + _6365) * _6360)) * 2.0)), _6160), _6178), mix(mix(dot(_6138 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6403 + _6405) * _6408, (_6403 + _6408) * _6405, (_6405 + _6408) * _6403)) * 2.0)), dot(_6138 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6446 + _6448) * _6451, (_6446 + _6451) * _6448, (_6448 + _6451) * _6446)) * 2.0)), _6160), mix(dot(_6138 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6489 + _6491) * _6494, (_6489 + _6494) * _6491, (_6491 + _6494) * _6489)) * 2.0)), dot(_6138 - float3(1.0), float3(-1.0) + (fract(float3((_6532 + _6534) * _6537, (_6532 + _6537) * _6534, (_6534 + _6537) * _6532)) * 2.0)), _6160), _6178), _6146.y);
                    _16494 = _16443 + fast::max(float3(0.0), ((_4444 + _16443) * _6064) * fast::clamp(powr(1.019999980926513671875 - abs(_6215), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6582 = (_988._m7 & 112) != int(0u);
                bool _6586 = (_988._m7 & 8) != int(0u);
                bool _6589 = _988._m14 != 0;
                float3 _16496;
                float3 _16497;
                _16497 = _16494;
                _16496 = _16440;
                float3 _17330;
                float3 _17331;
                float _17476;
                float _16709;
                for (int _16495 = 0; _16495 < _324._m27; _16709 = _17476, _16497 = _17331, _16496 = _17330, _16495++)
                {
                    float3 _6609 = fast::normalize(_324._m2 * float4(_324._m29[_16495]._m0.xyz, 0.0)).xyz;
                    float _6613 = dot(_6609, _16427);
                    float _16677;
                    if ((_6582 || _6586) || _6589)
                    {
                        _16677 = abs(_6613);
                    }
                    else
                    {
                        _16677 = fast::max(0.0, _6613);
                    }
                    if (_16677 <= 0.0)
                    {
                        _17476 = _16709;
                        _17331 = _16497;
                        _17330 = _16496;
                        continue;
                    }
                    float _16720;
                    if (_324._m29[_16495]._m5 > 0.0)
                    {
                        float _6728 = mix(1.0, _1720.sample(_1720Smplr, (((_3397._m0.xy + (_324._m41.xy * (_324._m41.z - _3397._m0.z))) - _324._m40.xy) * _324._m40.zw), level(0.0)).x, _324._m29[_16495]._m5 * fast::clamp(1.0 - ((_3397._m0.z - _324._m41.z) * _324._m41.w), 0.0, 1.0));
                        if (_6728 <= 0.0)
                        {
                            _17476 = _16709;
                            _17331 = _16497;
                            _17330 = _16496;
                            continue;
                        }
                        _16720 = _6728;
                    }
                    else
                    {
                        _16720 = 1.0;
                    }
                    float _16704;
                    do
                    {
                        if (_324._m29[_16495]._m3 == 0)
                        {
                            _16704 = 1.0;
                            break;
                        }
                        float2 _6780 = float2(1.0) / float2(int3(_1835.get_width(), _1835.get_height(), _1835.get_array_size()).xy);
                        bool _16696;
                        float _16705;
                        int _16680 = 0;
                        for (;;)
                        {
                            if (_16680 < _324._m29[_16495]._m3)
                            {
                                int _6863 = _16680 / 4;
                                int _6865 = spvSMod(_16680, 4);
                                float4 _6881 = _324._m29[_16495]._m7[_16680] * float4(_3397._m0 + (_4390 * _324._m29[_16495]._m2[_6863][_6865]), 1.0);
                                float _6884 = _6881.x * 0.5;
                                float _6885 = _6884 + 0.5;
                                float _6888 = _6881.y * 0.5;
                                float _6889 = 0.5 - _6888;
                                float _6891 = _6881.z;
                                float3 _6892 = float3(_6885, _6889, _6891);
                                float _6908 = _6780.x * 2.0;
                                float _6909 = fast::min(fast::min(_6885, _6889), fast::min(0.5 - _6884, _6888 + 0.5)) - _6908;
                                if ((isunordered(_6909, 0.0) || _6909 < 0.0))
                                {
                                    _16680++;
                                    continue;
                                }
                                float _6957 = float(_324._m29[_16495]._m4 + _16680);
                                int _16681;
                                float _16682;
                                _16682 = 0.0;
                                _16681 = -1;
                                float _16703;
                                for (; _16681 <= 1; _16682 = _16703, _16681++)
                                {
                                    _16703 = _16682;
                                    for (int _16701 = -1; _16701 <= 1; )
                                    {
                                        float4 _6984 = float4(_6892.xy + (float2(float(_16681), float(_16701)) * _6780), _6957, _6891);
                                        _16703 += _1835.sample_compare(_1835Smplr, _6984.xy, uint(rint(_6984.z)), _6891);
                                        _16701++;
                                        continue;
                                    }
                                }
                                float _6998 = _16682 * 0.111111111938953399658203125;
                                int _6929 = _16680 + 1;
                                bool _6935 = _324._m29[_16495]._m6 > 0.0;
                                float _16683;
                                if ((_6929 == _324._m29[_16495]._m3) && _6935)
                                {
                                    _16683 = mix(1.0, _6998, fast::clamp(_6909 / _324._m29[_16495]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16683 = _6998;
                                }
                                float _6805 = _6909 * 10.0;
                                bool _6807 = _6805 < 1.0;
                                bool _6814;
                                if (_6807)
                                {
                                    _6814 = _6929 < _324._m29[_16495]._m3;
                                }
                                else
                                {
                                    _6814 = _6807;
                                }
                                float _16693;
                                if (_6814)
                                {
                                    float4 _7023 = _324._m29[_16495]._m7[_6929] * float4(_3397._m0 + (_4390 * _324._m29[_16495]._m2[_6929 / 4][spvSMod(_6929, 4)]), 1.0);
                                    float _7026 = _7023.x * 0.5;
                                    float _7027 = _7026 + 0.5;
                                    float _7030 = _7023.y * 0.5;
                                    float _7031 = 0.5 - _7030;
                                    float _7033 = _7023.z;
                                    float3 _7034 = float3(_7027, _7031, _7033);
                                    float _7051 = fast::min(fast::min(_7027, _7031), fast::min(0.5 - _7026, _7030 + 0.5)) - _6908;
                                    float _16694;
                                    if (_7051 >= 0.0)
                                    {
                                        float _7099 = float(_324._m29[_16495]._m4 + _6929);
                                        int _16688;
                                        float _16689;
                                        _16689 = 0.0;
                                        _16688 = -1;
                                        float _16700;
                                        for (; _16688 <= 1; _16689 = _16700, _16688++)
                                        {
                                            _16700 = _16689;
                                            for (int _16698 = -1; _16698 <= 1; )
                                            {
                                                float4 _7126 = float4(_7034.xy + (float2(float(_16688), float(_16698)) * _6780), _7099, _7033);
                                                _16700 += _1835.sample_compare(_1835Smplr, _7126.xy, uint(rint(_7126.z)), _7033);
                                                _16698++;
                                                continue;
                                            }
                                        }
                                        float _7140 = _16689 * 0.111111111938953399658203125;
                                        float _16690;
                                        if (((_16680 + 2) == _324._m29[_16495]._m3) && _6935)
                                        {
                                            _16690 = mix(1.0, _7140, fast::clamp(_7051 / _324._m29[_16495]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16690 = _7140;
                                        }
                                        _16694 = mix(_16690, _16683, _6805);
                                    }
                                    else
                                    {
                                        float _16695;
                                        if (_6935)
                                        {
                                            _16695 = mix(1.0, _16683, _6805);
                                        }
                                        else
                                        {
                                            _16695 = _16683;
                                        }
                                        _16694 = _16695;
                                    }
                                    _16693 = _16694;
                                }
                                else
                                {
                                    _16693 = _16683;
                                }
                                _16705 = _16693;
                                _16696 = true;
                                break;
                            }
                            else
                            {
                                _16705 = _16709;
                                _16696 = false;
                                break;
                            }
                        }
                        if (_16696)
                        {
                            _16704 = _16705;
                            break;
                        }
                        _16704 = 1.0;
                        break;
                    } while(false);
                    float _6655 = _16720 * _16704;
                    if (_6655 <= 0.0)
                    {
                        _17476 = _16704;
                        _17331 = _16497;
                        _17330 = _16496;
                        continue;
                    }
                    float3 _7160 = (_324._m29[_16495]._m1.xyz * _324._m29[_16495]._m1.w) * _324._m13;
                    float3 _7173 = powr(fast::max(mix(float3(dot(_7160, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7160, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17476 = _16704;
                    _17331 = _16497 + ((_7173 * _16677) * _6655);
                    _17330 = _16496 + (((_7173 * _6655) * _14941.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6609 + _3402), _16427)), _16426.w));
                }
                _16504 = _16496;
                _16499 = _16497;
                _16498 = _4444;
            }
            else
            {
                _16504 = float3(0.0);
                _16499 = float3(0.0);
                _16498 = float3(0.0);
            }
            float3 _16513;
            float3 _16514;
            float3 _16515;
            if (_3993 > 0.0)
            {
                float3 _4031 = float3(_3993);
                bool _7225;
                if (_3417)
                {
                    _7225 = (_988._m7 & 120) == 0;
                }
                else
                {
                    _7225 = _3417;
                }
                float3 _7228 = fast::normalize(_3397._m1);
                float3 _16501;
                _16501 = float3(0.0);
                float3 _17332;
                for (int _16500 = 0; _16500 < _324._m27; _16501 = _17332, _16500++)
                {
                    float _7241 = dot(_324._m29[_16500]._m0.xyz, _7228);
                    float _16655;
                    if (_7225)
                    {
                        _16655 = fast::max(0.0, _7241);
                    }
                    else
                    {
                        _16655 = abs(_7241);
                    }
                    if (_16655 <= 0.0)
                    {
                        _17332 = _16501;
                        continue;
                    }
                    float _16657;
                    if (_324._m29[_16500]._m5 > 0.0)
                    {
                        _16657 = mix(1.0, _1720.sample(_1720Smplr, (((_3397._m0.xy + (_324._m41.xy * (_324._m41.z - _3397._m0.z))) - _324._m40.xy) * _324._m40.zw), level(0.0)).x, _324._m29[_16500]._m5 * fast::clamp(1.0 - ((_3397._m0.z - _324._m41.z) * _324._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16657 = 1.0;
                    }
                    float _16670;
                    if (_16657 > 0.0)
                    {
                        float _16660;
                        do
                        {
                            int _7357 = _324._m29[_16500]._m3 - 1;
                            if (_7357 < 0)
                            {
                                _16660 = 1.0;
                                break;
                            }
                            float4 _7438 = _324._m29[_16500]._m7[_7357] * float4(_3397._m0 + (_7228 * _324._m29[_16500]._m2[_7357 / 4][spvSMod(_7357, 4)]), 1.0);
                            float _7441 = _7438.x * 0.5;
                            float _7442 = _7441 + 0.5;
                            float _7445 = _7438.y * 0.5;
                            float _7446 = 0.5 - _7445;
                            float _7448 = _7438.z;
                            float _7466 = fast::min(fast::min(_7442, _7446), fast::min(0.5 - _7441, _7445 + 0.5)) - ((float2(1.0) / float2(int3(_1835.get_width(), _1835.get_height(), _1835.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7466, 0.0) || _7466 < 0.0))
                            {
                                _16660 = 1.0;
                                break;
                            }
                            float4 _7393 = float4(_7442, _7446, float(_324._m29[_16500]._m4 + _7357), _7448);
                            float _7395 = _1835.sample_compare(_1835Smplr, _7393.xy, uint(rint(_7393.z)), _7448);
                            float _16659;
                            if (_324._m29[_16500]._m6 > 0.0)
                            {
                                _16659 = mix(1.0, _7395, fast::clamp(_7466 / _324._m29[_16500]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16659 = _7395;
                            }
                            _16660 = _16659;
                            break;
                        } while(false);
                        _16670 = _16657 * _16660;
                    }
                    else
                    {
                        _16670 = _16657;
                    }
                    float3 _7488 = (_324._m29[_16500]._m1.xyz * _324._m29[_16500]._m1.w) * _324._m13;
                    _17332 = _16501 + ((powr(fast::max(mix(float3(dot(_7488, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7488, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16655) * _16670);
                }
                _16515 = mix(_16498, _3397._m9, _4031);
                _16514 = mix(_16499, _3397._m10 + _16501, _4031);
                _16513 = _16504 * (1.0 - _3993);
            }
            else
            {
                _16515 = _16498;
                _16514 = _16499;
                _16513 = _16504;
            }
            bool _7518;
            float _16563;
            do
            {
                _7518 = _324._m43.x <= 0.0;
                if (_7518)
                {
                    _16563 = 1.0;
                    break;
                }
                float4 _7528 = _324._m42 * float4(_3397._m0, 1.0);
                float _7530 = _7528.w;
                if (_7530 > 0.0)
                {
                    float2 _7547 = float2(((_7528.x / _7530) * 0.5) + 0.5, 0.5 - ((_7528.y / _7530) * 0.5));
                    bool _7550 = all(_7547 >= float2(0.0));
                    bool _7556;
                    if (_7550)
                    {
                        _7556 = all(_7547 <= float2(1.0));
                    }
                    else
                    {
                        _7556 = _7550;
                    }
                    if (_7556)
                    {
                        float4 _7560 = _1468.sample(_1468Smplr, _7547, level(0.0));
                        if (abs(_7560.y - _7530) < ((0.02999999932944774627685546875 * _7530) + 0.0500000007450580596923828125))
                        {
                            _16563 = _7560.x;
                            break;
                        }
                    }
                }
                float _16562;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16562 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16562 = gl_FragCoord.z;
                }
                float _7606 = (_324._m9.x * _324._m9.y) / ((_16562 * (_324._m9.y - _324._m9.x)) + _324._m9.x);
                float4 _7615 = _1468.sample(_1468Smplr, (gl_FragCoord.xy / float2(_324._m0.zw)), level(0.0));
                if (abs(_7615.y - _7606) < ((0.02999999932944774627685546875 * _7606) + 0.0500000007450580596923828125))
                {
                    _16563 = _7615.x;
                    break;
                }
                _16563 = 1.0;
                break;
            } while(false);
            float4 _3537 = out.m_3391;
            float3 _7652 = powr(fast::max((powr(fast::max(_3537.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16515 * (1.0 - (in.m_3363 * _324._m16))) * _16563) + _16514)) + _16513, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3391.x = _7652.x;
            out.m_3391.y = _7652.y;
            out.m_3391.z = _7652.z;
            float4 _3550 = out.m_3391;
            float _7660 = _324._m6.w * _324._m34;
            float3 _7734 = transpose(float3x3(_324._m2[0].xyz, _324._m2[1].xyz, _324._m2[2].xyz)) * _324._m2[3].xyz;
            float3 _7735 = -_7734;
            float _7687 = _7735.z;
            float _7691 = fast::min(_7687, _3397._m0.z);
            float _7695 = fast::max(_7687, _3397._m0.z);
            float _7698 = _7695 - _7691;
            float _16644;
            if (_7698 > 1.0)
            {
                _16644 = ((fast::min(_7695, _324._m35) - fast::min(_7691, _324._m35)) + (_324._m37 * (exp((-fast::max(fast::max(_7691, _324._m35) - _324._m35, 0.0)) / _324._m37) - exp((-fast::max(fast::max(_7695, _324._m35) - _324._m35, 0.0)) / _324._m37)))) / _7698;
            }
            else
            {
                _16644 = exp((-fast::max((0.5 * (_7691 + _7695)) - _324._m35, 0.0)) / _324._m37);
            }
            float3 _3563 = mix(_3550.xyz, _324._m6.xyz, float3(_7660 * smoothstep(_324._m7.x, fast::max(_324._m7.y, _324._m7.x + 1.0), _3407 * mix(_16644, 1.0, _324._m36))));
            out.m_3391.x = _3563.x;
            out.m_3391.y = _3563.y;
            out.m_3391.z = _3563.z;
            if (_324._m43.z > 0.0)
            {
                float _16646;
                do
                {
                    if (_7518)
                    {
                        _16646 = 1.0;
                        break;
                    }
                    float4 _7830 = _324._m42 * float4(_3397._m0, 1.0);
                    float _7832 = _7830.w;
                    if (_7832 > 0.0)
                    {
                        float2 _7849 = float2(((_7830.x / _7832) * 0.5) + 0.5, 0.5 - ((_7830.y / _7832) * 0.5));
                        bool _7852 = all(_7849 >= float2(0.0));
                        bool _7858;
                        if (_7852)
                        {
                            _7858 = all(_7849 <= float2(1.0));
                        }
                        else
                        {
                            _7858 = _7852;
                        }
                        if (_7858)
                        {
                            float4 _7862 = _1468.sample(_1468Smplr, _7849, level(0.0));
                            if (abs(_7862.y - _7832) < ((0.02999999932944774627685546875 * _7832) + 0.0500000007450580596923828125))
                            {
                                _16646 = _7862.x;
                                break;
                            }
                        }
                    }
                    float _16645;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16645 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16645 = gl_FragCoord.z;
                    }
                    float _7908 = (_324._m9.x * _324._m9.y) / ((_16645 * (_324._m9.y - _324._m9.x)) + _324._m9.x);
                    float4 _7917 = _1468.sample(_1468Smplr, (gl_FragCoord.xy / float2(_324._m0.zw)), level(0.0));
                    if (abs(_7917.y - _7908) < ((0.02999999932944774627685546875 * _7908) + 0.0500000007450580596923828125))
                    {
                        _16646 = _7917.x;
                        break;
                    }
                    _16646 = 1.0;
                    break;
                } while(false);
                out.m_3391.x = _16646;
                out.m_3391.y = _16646;
                out.m_3391.z = _16646;
            }
            float _16651;
            do
            {
                if (_324._m6.w <= 0.0)
                {
                    _16651 = 0.0;
                    break;
                }
                float _16647;
                do
                {
                    if (_324._m28.y <= 0.0)
                    {
                        _16647 = 0.0;
                        break;
                    }
                    _16647 = smoothstep(_324._m28.x, fast::max(_324._m28.y, _324._m28.x + 1.0), distance(_7735, _3397._m0));
                    break;
                } while(false);
                float _16650;
                do
                {
                    if (_324._m7.w <= 0.0)
                    {
                        _16650 = 0.0;
                        break;
                    }
                    float _16649;
                    _16649 = 0.0;
                    for (int _16648 = 0; _16648 < 16; )
                    {
                        float2 _8032 = mix(_7735.xy, _3397._m0.xy, float2((float(_16648) + 0.5) * 0.0625));
                        float2 _8043 = fast::min(_8032 - _324._m8.xy, _324._m8.zw - _8032);
                        _16649 += (1.0 - smoothstep(0.0, _324._m7.w, fast::min(_8043.x, _8043.y)));
                        _16648++;
                        continue;
                    }
                    _16650 = 1.0 - exp(-(((_16649 * 0.375) * distance(_7735.xy, _3397._m0.xy)) / _324._m7.w));
                    break;
                } while(false);
                _16651 = _324._m6.w * fast::max(_16647, _16650);
                break;
            } while(false);
            if (_16651 > 0.0)
            {
                float4 _3595 = out.m_3391;
                float3 _8083 = fast::normalize(_3397._m0 + _7734);
                float4 _8117 = _886.sample(_886Smplr, float3(-_8083.x, _8083.yz));
                float _8140 = fast::max(dot(_8083, _324._m31.xyz), 0.0);
                float _8144 = 1.0 - abs(_8083.z);
                float _16653;
                do
                {
                    if (_324._m7.z <= 0.0)
                    {
                        _16653 = 0.0;
                        break;
                    }
                    float3 _8199 = fast::normalize(_8083);
                    float _8201 = _8199.z;
                    float _16652;
                    if (_8201 > 0.0)
                    {
                        _16652 = fast::clamp((fast::max(_324._m35 - _7687, 0.0) + (_324._m37 * exp((-fast::max(fast::max(_7687, _324._m35) - _324._m35, 0.0)) / _324._m37))) / (_8201 * _324._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16652 = 1.0;
                    }
                    _16653 = (_7660 * (1.0 - smoothstep(0.0, _324._m7.z, _8201))) * mix(_16652, 1.0, _324._m36);
                    break;
                } while(false);
                float3 _3603 = mix(_3595.xyz, mix((_8117.xyz * _324._m30.xyz) + (_324._m33.xyz * ((((((_8140 * _8140) * _8140) * _8140) * _8144) * _8144) + (0.5 * powr(_8140, 64.0)))), _324._m6.xyz, float3(fast::max(_16653, _324._m6.w * _324._m30.w))), float3(_16651));
                out.m_3391.x = _3603.x;
                out.m_3391.y = _3603.y;
                out.m_3391.z = _3603.z;
            }
        }
        else
        {
            float4 _15524;
            if ((_988._m14 & 33554432) == 33554432)
            {
                float3 _8331 = transpose(float3x3(_324._m2[0].xyz, _324._m2[1].xyz, _324._m2[2].xyz)) * _324._m2[3].xyz;
                float3 _8332 = -_8331;
                float3 _8287 = fast::normalize(_3397._m0 + _8331);
                float3 _8292 = faceforward(fast::normalize(_3397._m1), _8287, _3397._m1);
                float _8297 = fast::clamp(1.0 + dot(_8292, _8287), 0.0, 1.0);
                float3 _8300 = reflect(_8287, _8292);
                float4 _8348 = _886.sample(_886Smplr, float3(-_8300.x, _8300.yz));
                float _8371 = fast::max(dot(_8300, _324._m31.xyz), 0.0);
                float _8375 = 1.0 - abs(_8300.z);
                float _15523;
                do
                {
                    if (_324._m7.z <= 0.0)
                    {
                        _15523 = 0.0;
                        break;
                    }
                    float3 _8430 = fast::normalize(_8300);
                    float _8432 = _8430.z;
                    float _15522;
                    if (_8432 > 0.0)
                    {
                        float _8436 = _8332.z;
                        _15522 = fast::clamp((fast::max(_324._m35 - _8436, 0.0) + (_324._m37 * exp((-fast::max(fast::max(_8436, _324._m35) - _324._m35, 0.0)) / _324._m37))) / (_8432 * _324._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15522 = 1.0;
                    }
                    _15523 = ((_324._m6.w * _324._m34) * (1.0 - smoothstep(0.0, _324._m7.z, _8432))) * mix(_15522, 1.0, _324._m36);
                    break;
                } while(false);
                float3 _8359 = mix((_8348.xyz * _324._m30.xyz) + (_324._m33.xyz * ((((((_8371 * _8371) * _8371) * _8371) * _8375) * _8375) + (0.5 * powr(_8371, 64.0)))), _324._m6.xyz, float3(fast::max(_15523, _324._m6.w * _324._m30.w)));
                _15524 = float4(_8359, mix(0.07999999821186065673828125, 1.0, (((_8297 * _8297) * _8297) * _8297) * _8297)) * _3397._m8;
            }
            else
            {
                float4 _15521;
                do
                {
                    if ((_988._m14 & 2048) == 2048)
                    {
                        _15521 = mix(_1103.sample(_1103Smplr, _3397._m6), _1107.sample(_1107Smplr, _3397._m6), float4(_988._m21));
                        break;
                    }
                    _15521 = _1103.sample(_1103Smplr, _3397._m6);
                    break;
                } while(false);
                _15524 = _15521 * _3397._m8;
            }
            float4 _15527;
            if (_324._m26 == 2)
            {
                float3 _15525;
                do
                {
                    int3 _8594 = clamp(int3(floor(((_3397._m0 - _324._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_324._m5._m3.xyz) - int3(1));
                    int _8621 = (((((_8594.z * int(_324._m5._m3.y)) + _8594.y) * int(_324._m5._m3.x)) + _8594.x) * 2) + 1;
                    if (_1311._m0[_8621] < 3)
                    {
                        _15525 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1311._m0[_8621] < 6)
                        {
                            _15525 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1311._m0[_8621] < 9)
                            {
                                _15525 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15525 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8543 = _15525 * (0.5 + dot(_15524.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15216 = _15524;
                _15216.x = _8543.x;
                _15216.y = _8543.y;
                _15216.z = _8543.z;
                _15527 = _15216;
            }
            else
            {
                _15527 = _15524;
            }
            out.m_3391 = _15527;
            if ((_988._m14 & 65536) == 65536)
            {
                float _8666 = fast::clamp((_3407 - _324._m17) * 0.0078125, 0.0, 1.0);
                float3 _15701;
                float3 _15702;
                float3 _15707;
                if (_8666 < 1.0)
                {
                    float4 _15629;
                    float3 _15630;
                    if ((_988._m14 & 131072) == 131072)
                    {
                        _15630 = fast::normalize(_3397._m3);
                        _15629 = float4(_15527.xyz, powr(1.0 + _988._m11, 4.0));
                    }
                    else
                    {
                        float3 _8798 = float3(_3397._m6, 1.0);
                        float3 _8809 = float3(_988._m9, _988._m9, 1.0);
                        float3 _8833 = float3(_3397._m6, 2.0);
                        float4 _8834 = _963.sample(_963Smplr, _8833.xy, uint(rint(_8833.z)));
                        float2 _8866;
                        _8866.x = _963.calculate_clamped_lod(_963Smplr, _3397._m6);
                        _8866.y = _963.calculate_unclamped_lod(_963Smplr, _3397._m6);
                        float _8888 = powr(1.0 + (_988._m11 * _8834.w), 4.0);
                        _15630 = fast::normalize(float3x3(_3397._m4, _3397._m5, _3397._m3) * (((_963.sample(_963Smplr, _8798.xy, uint(rint(_8798.z))).xyz * 2.0) - float3(1.0)) * _8809));
                        _15629 = float4(_8834.xyz * _988._m10, _8888 * fast::min(1.0 / (1.0 + (_8888 * ((1.0 / fast::clamp(length(((_963.sample(_963Smplr, _8798.xy, uint(rint(_8798.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8809), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8888 * ((1.0 / fast::clamp(length(((_963.sample(_963Smplr, _8798.xy, uint(rint(_8798.z)), level(fast::max(1.0, _8866.x))).xyz * 2.0) - float3(1.0)) * _8809), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8940 = powr(fast::max(_15629.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15231;
                    _15231.x = _8940.x;
                    _15231.y = _8940.y;
                    _15231.z = _8940.z;
                    float _8948 = fract(sin(dot(_3397._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8678 = sin(_8948);
                    float _8680 = cos(_8948);
                    float3 _9063 = fast::normalize(_3397._m1);
                    float _9084 = 0.5 * _9063.z;
                    float4 _9122 = _1400.sample(_1400Smplr, _3397._m7);
                    float4 _9129 = _1400.sample(_1400Smplr, _3397._m7);
                    float _9094 = fast::max(0.25, _9122.y) * (1.0 - (_9129.x * _324._m16));
                    float3 _15632;
                    _15632 = float3(0.0);
                    for (int _15631 = 0; _15631 < _324._m27; )
                    {
                        float3 _9182 = (_324._m29[_15631]._m1.xyz * _324._m29[_15631]._m1.w) * _324._m13;
                        _15632 += (powr(fast::max(mix(float3(dot(_9182, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9182, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_324._m29[_15631]._m0.z, 0.0));
                        _15631++;
                        continue;
                    }
                    float3 _9117 = (powr(fast::max((powr(float3(2.0) + _886.sample(_886Smplr, _9063, level(6.0)).xyz, float3(2.0)) * float3(_324._m12)) * _9094, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9084)) + (((_15632 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9094), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9084));
                    float3 _15644;
                    float3 _15647;
                    if (_324._m23 == 0)
                    {
                        int3 _9223 = clamp(int3(floor(((_3397._m0 - _324._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_324._m5._m3.xyz) - int3(1));
                        int _9244 = ((((_9223.z * int(_324._m5._m3.y)) + _9223.y) * int(_324._m5._m3.x)) + _9223.x) * 2;
                        int _9250 = _9244 + 1;
                        float3 _15645;
                        float3 _15648;
                        _15648 = float3(0.0);
                        _15645 = float3(0.0);
                        float3 _16346;
                        float3 _16347;
                        for (int _15633 = 0; _15633 < _1311._m0[_9250]; _15648 = _16347, _15645 = _16346, _15633++)
                        {
                            int _8993 = _1311._m0[_9244] + _15633;
                            do
                            {
                                float3 _9287 = _2916._m1[_1328._m0[_8993]]._m0.xyz - _3397._m0;
                                float _9296 = fast::clamp(1.0 - (length(_9287) / _2916._m1[_1328._m0[_8993]]._m0.w), 0.0, 1.0);
                                if (_9296 <= 0.0)
                                {
                                    _16347 = _15648;
                                    _16346 = _15645;
                                    break;
                                }
                                float3 _9310 = fast::normalize(_324._m2 * float4(_9287, 0.0)).xyz;
                                float _9325 = dot(_9310, _15630);
                                float _16194;
                                if ((((_988._m7 & 112) != int(0u)) || ((_988._m7 & 8) != int(0u))) || (_988._m14 != 0))
                                {
                                    _16194 = abs(_9325);
                                }
                                else
                                {
                                    _16194 = fast::max(0.0, _9325);
                                }
                                if ((_9296 * _16194) <= 0.0)
                                {
                                    _16347 = _15648;
                                    _16346 = _15645;
                                    break;
                                }
                                float3 _9397 = (_2916._m1[_1328._m0[_8993]]._m1.xyz * _2916._m1[_1328._m0[_8993]]._m1.w) * _324._m13;
                                float3 _9410 = powr(fast::max(mix(float3(dot(_9397, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9397, float3(_324._m14)) * _9296, float3(0.0)), float3(2.2000000476837158203125));
                                float _16252;
                                do
                                {
                                    if (_2916._m1[_1328._m0[_8993]]._m2.x < 0.0)
                                    {
                                        _16252 = 1.0;
                                        break;
                                    }
                                    float2 _9473 = float2(int2(_2265.get_width(), _2265.get_height()));
                                    float2 _9480 = _2916._m1[_1328._m0[_8993]]._m2 / _9473;
                                    float3 _9490 = _3397._m0 - _2916._m1[_1328._m0[_8993]]._m0.xyz;
                                    float _9502 = ((_2916._m1[_1328._m0[_8993]]._m0.w * 3.0) * (length(_9490) / _2916._m1[_1328._m0[_8993]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9524 = (_3397._m0 + ((_3397._m1 * _9502) * (1.0 - fast::max(dot(_3397._m1, fast::normalize(-_9490)), 0.0)))) - _2916._m1[_1328._m0[_8993]]._m0.xyz;
                                    float _9530 = length(_9524) / _2916._m1[_1328._m0[_8993]]._m0.w;
                                    float3 _9661 = abs(_9524);
                                    float _9663 = _9661.x;
                                    float _9665 = _9661.y;
                                    bool _9666 = _9663 >= _9665;
                                    bool _9674;
                                    if (_9666)
                                    {
                                        _9674 = _9663 >= _9661.z;
                                    }
                                    else
                                    {
                                        _9674 = _9666;
                                    }
                                    int _16197;
                                    if (_9674)
                                    {
                                        _16197 = (_9524.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9700 = _9665 >= _9663;
                                        bool _9708;
                                        if (_9700)
                                        {
                                            _9708 = _9665 >= _9661.z;
                                        }
                                        else
                                        {
                                            _9708 = _9700;
                                        }
                                        int _16199;
                                        if (_9708)
                                        {
                                            _16199 = (_9524.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16199 = (_9524.z > 0.0) ? 4 : 5;
                                        }
                                        _16197 = _16199;
                                    }
                                    float3 _16202;
                                    float3 _16207;
                                    if (_16197 == 0)
                                    {
                                        _16207 = float3(0.0, -1.0, 0.0);
                                        _16202 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16203;
                                        float3 _16208;
                                        if (_16197 == 1)
                                        {
                                            _16208 = float3(0.0, -1.0, 0.0);
                                            _16203 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16204;
                                            float3 _16209;
                                            if (_16197 == 2)
                                            {
                                                _16209 = float3(0.0, 0.0, 1.0);
                                                _16204 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9772 = _16197 == 3;
                                                float3 _16205;
                                                if (_9772)
                                                {
                                                    _16205 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16205 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16197 == 4));
                                                }
                                                _16209 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9772));
                                                _16204 = _16205;
                                            }
                                            _16208 = _16209;
                                            _16203 = _16204;
                                        }
                                        _16207 = _16208;
                                        _16202 = _16203;
                                    }
                                    float2 _9542 = float2(0.5) / _9473;
                                    float2 _9545 = _9480 + _9542;
                                    float2 _9551 = (_9480 + float2(0.03125)) - _9542;
                                    float _9558 = _9296 * fast::clamp(1.0 - (_3407 * 0.00048828125), 0.0, 1.0);
                                    int _16212;
                                    if (_9558 > 0.300000011920928955078125)
                                    {
                                        _16212 = 1;
                                    }
                                    else
                                    {
                                        _16212 = (_9558 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9571 = max(1, (_324._m18 / _16212));
                                    float _16214;
                                    _16214 = 0.0;
                                    float _9645;
                                    for (int _16213 = 0; _16213 < _9571; _16214 = _9645, _16213++)
                                    {
                                        float3 _9617 = _9524 + (((_16202 * ((_8680 * _2532[_16213].x) - (_8678 * _2532[_16213].y))) - (_16207 * ((_8678 * _2532[_16213].x) + (_8680 * _2532[_16213].y)))) * _9502);
                                        float3 _9789 = abs(_9617);
                                        float _9791 = _9789.x;
                                        float _9793 = _9789.y;
                                        bool _9794 = _9791 >= _9793;
                                        bool _9802;
                                        if (_9794)
                                        {
                                            _9802 = _9791 >= _9789.z;
                                        }
                                        else
                                        {
                                            _9802 = _9794;
                                        }
                                        float _16215;
                                        float _16220;
                                        float _16225;
                                        int _16230;
                                        if (_9802)
                                        {
                                            bool _9808 = _9617.x > 0.0;
                                            float _16216;
                                            if (_9808)
                                            {
                                                _16216 = -_9617.z;
                                            }
                                            else
                                            {
                                                _16216 = _9617.z;
                                            }
                                            _16230 = _9808 ? 0 : 1;
                                            _16225 = _9791;
                                            _16220 = -_9617.y;
                                            _16215 = _16216;
                                        }
                                        else
                                        {
                                            bool _9828 = _9793 >= _9791;
                                            bool _9836;
                                            if (_9828)
                                            {
                                                _9836 = _9793 >= _9789.z;
                                            }
                                            else
                                            {
                                                _9836 = _9828;
                                            }
                                            float _16217;
                                            float _16222;
                                            float _16227;
                                            int _16232;
                                            if (_9836)
                                            {
                                                bool _9842 = _9617.y > 0.0;
                                                float _16223;
                                                if (_9842)
                                                {
                                                    _16223 = _9617.z;
                                                }
                                                else
                                                {
                                                    _16223 = -_9617.z;
                                                }
                                                _16232 = _9842 ? 2 : 3;
                                                _16227 = _9793;
                                                _16222 = _16223;
                                                _16217 = _9617.x;
                                            }
                                            else
                                            {
                                                bool _9860 = _9617.z > 0.0;
                                                float _16219;
                                                if (_9860)
                                                {
                                                    _16219 = _9617.x;
                                                }
                                                else
                                                {
                                                    _16219 = -_9617.x;
                                                }
                                                _16232 = _9860 ? 4 : 5;
                                                _16227 = _9789.z;
                                                _16222 = -_9617.y;
                                                _16217 = _16219;
                                            }
                                            _16230 = _16232;
                                            _16225 = _16227;
                                            _16220 = _16222;
                                            _16215 = _16217;
                                        }
                                        float2 _9885 = (float2(_16215, _16220) / float2(2.0 * _16225)) + float2(0.5);
                                        _9885.y = 1.0 - _9885.y;
                                        float3 _9641 = float3(fast::clamp(_9480 + (_9885 * float2(0.03125)), _9545, _9551), _9530);
                                        float _16235;
                                        do
                                        {
                                            if (_16230 == 0)
                                            {
                                                _16235 = _2265.sample_compare(_2265Smplr, _9641.xy, _9530);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16230 == 1)
                                                {
                                                    _16235 = _2276.sample_compare(_2276Smplr, _9641.xy, _9530);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16230 == 2)
                                                    {
                                                        _16235 = _2287.sample_compare(_2287Smplr, _9641.xy, _9530);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16230 == 3)
                                                        {
                                                            _16235 = _2298.sample_compare(_2298Smplr, _9641.xy, _9530);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16230 == 4)
                                                            {
                                                                _16235 = _2309.sample_compare(_2309Smplr, _9641.xy, _9530);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16235 = _2316.sample_compare(_2316Smplr, _9641.xy, _9530);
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
                                        _9645 = _16214 + _16235;
                                    }
                                    _16252 = _16214 / float(_9571);
                                    break;
                                } while(false);
                                if (_16252 <= 0.0)
                                {
                                    _16347 = _15648;
                                    _16346 = _15645;
                                    break;
                                }
                                _16347 = _15648 + ((_9410 * _16194) * _16252);
                                _16346 = _15645 + (((_9410 * _16252) * _15231.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9310 + _3402), _15630)), _15629.w));
                                break;
                            } while(false);
                        }
                        _15647 = _15648;
                        _15644 = _15645;
                    }
                    else
                    {
                        _15647 = float3(0.0);
                        _15644 = float3(0.0);
                    }
                    float3 _15643;
                    float3 _15646;
                    _15646 = _15647;
                    _15643 = _15644;
                    spvUnsafeArray<uint4, 4> _8961;
                    float3 _17152;
                    float3 _17153;
                    for (int _15634 = 0; _15634 < _2946._m0; _15646 = _17153, _15643 = _17152, _15634++)
                    {
                        _8961[0] = _2953._m0[0u];
                        _8961[1] = _2953._m0[1u];
                        _8961[2] = _2953._m0[2u];
                        _8961[3] = _2953._m0[3u];
                        if ((_8961[_15634 >> 7][(_15634 >> 5) & 3] & (1u << uint(_15634 & 31))) != 0u)
                        {
                            float3 _16166;
                            float3 _16167;
                            do
                            {
                                float3 _10011 = _2946._m1[_15634]._m0.xyz - _3397._m0;
                                float _10020 = fast::clamp(1.0 - (length(_10011) / _2946._m1[_15634]._m0.w), 0.0, 1.0);
                                if (_10020 <= 0.0)
                                {
                                    _16167 = _15646;
                                    _16166 = _15643;
                                    break;
                                }
                                float3 _10034 = fast::normalize(_324._m2 * float4(_10011, 0.0)).xyz;
                                float _10049 = dot(_10034, _15630);
                                float _16014;
                                if ((((_988._m7 & 112) != int(0u)) || ((_988._m7 & 8) != int(0u))) || (_988._m14 != 0))
                                {
                                    _16014 = abs(_10049);
                                }
                                else
                                {
                                    _16014 = fast::max(0.0, _10049);
                                }
                                if ((_10020 * _16014) <= 0.0)
                                {
                                    _16167 = _15646;
                                    _16166 = _15643;
                                    break;
                                }
                                float3 _10121 = (_2946._m1[_15634]._m1.xyz * _2946._m1[_15634]._m1.w) * _324._m13;
                                float3 _10134 = powr(fast::max(mix(float3(dot(_10121, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10121, float3(_324._m14)) * _10020, float3(0.0)), float3(2.2000000476837158203125));
                                float _16072;
                                do
                                {
                                    if (_2946._m1[_15634]._m2.x < 0.0)
                                    {
                                        _16072 = 1.0;
                                        break;
                                    }
                                    float2 _10197 = float2(int2(_2265.get_width(), _2265.get_height()));
                                    float2 _10204 = _2946._m1[_15634]._m2 / _10197;
                                    float3 _10214 = _3397._m0 - _2946._m1[_15634]._m0.xyz;
                                    float _10226 = ((_2946._m1[_15634]._m0.w * 3.0) * (length(_10214) / _2946._m1[_15634]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10248 = (_3397._m0 + ((_3397._m1 * _10226) * (1.0 - fast::max(dot(_3397._m1, fast::normalize(-_10214)), 0.0)))) - _2946._m1[_15634]._m0.xyz;
                                    float _10254 = length(_10248) / _2946._m1[_15634]._m0.w;
                                    float3 _10385 = abs(_10248);
                                    float _10387 = _10385.x;
                                    float _10389 = _10385.y;
                                    bool _10390 = _10387 >= _10389;
                                    bool _10398;
                                    if (_10390)
                                    {
                                        _10398 = _10387 >= _10385.z;
                                    }
                                    else
                                    {
                                        _10398 = _10390;
                                    }
                                    int _16017;
                                    if (_10398)
                                    {
                                        _16017 = (_10248.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10424 = _10389 >= _10387;
                                        bool _10432;
                                        if (_10424)
                                        {
                                            _10432 = _10389 >= _10385.z;
                                        }
                                        else
                                        {
                                            _10432 = _10424;
                                        }
                                        int _16019;
                                        if (_10432)
                                        {
                                            _16019 = (_10248.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16019 = (_10248.z > 0.0) ? 4 : 5;
                                        }
                                        _16017 = _16019;
                                    }
                                    float3 _16022;
                                    float3 _16027;
                                    if (_16017 == 0)
                                    {
                                        _16027 = float3(0.0, -1.0, 0.0);
                                        _16022 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16023;
                                        float3 _16028;
                                        if (_16017 == 1)
                                        {
                                            _16028 = float3(0.0, -1.0, 0.0);
                                            _16023 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16024;
                                            float3 _16029;
                                            if (_16017 == 2)
                                            {
                                                _16029 = float3(0.0, 0.0, 1.0);
                                                _16024 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10496 = _16017 == 3;
                                                float3 _16025;
                                                if (_10496)
                                                {
                                                    _16025 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16025 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16017 == 4));
                                                }
                                                _16029 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10496));
                                                _16024 = _16025;
                                            }
                                            _16028 = _16029;
                                            _16023 = _16024;
                                        }
                                        _16027 = _16028;
                                        _16022 = _16023;
                                    }
                                    float2 _10266 = float2(0.5) / _10197;
                                    float2 _10269 = _10204 + _10266;
                                    float2 _10275 = (_10204 + float2(0.03125)) - _10266;
                                    float _10282 = _10020 * fast::clamp(1.0 - (_3407 * 0.00048828125), 0.0, 1.0);
                                    int _16032;
                                    if (_10282 > 0.300000011920928955078125)
                                    {
                                        _16032 = 1;
                                    }
                                    else
                                    {
                                        _16032 = (_10282 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10295 = max(1, (_324._m18 / _16032));
                                    float _16034;
                                    _16034 = 0.0;
                                    float _10369;
                                    for (int _16033 = 0; _16033 < _10295; _16034 = _10369, _16033++)
                                    {
                                        float3 _10341 = _10248 + (((_16022 * ((_8680 * _2532[_16033].x) - (_8678 * _2532[_16033].y))) - (_16027 * ((_8678 * _2532[_16033].x) + (_8680 * _2532[_16033].y)))) * _10226);
                                        float3 _10513 = abs(_10341);
                                        float _10515 = _10513.x;
                                        float _10517 = _10513.y;
                                        bool _10518 = _10515 >= _10517;
                                        bool _10526;
                                        if (_10518)
                                        {
                                            _10526 = _10515 >= _10513.z;
                                        }
                                        else
                                        {
                                            _10526 = _10518;
                                        }
                                        float _16035;
                                        float _16040;
                                        float _16045;
                                        int _16050;
                                        if (_10526)
                                        {
                                            bool _10532 = _10341.x > 0.0;
                                            float _16036;
                                            if (_10532)
                                            {
                                                _16036 = -_10341.z;
                                            }
                                            else
                                            {
                                                _16036 = _10341.z;
                                            }
                                            _16050 = _10532 ? 0 : 1;
                                            _16045 = _10515;
                                            _16040 = -_10341.y;
                                            _16035 = _16036;
                                        }
                                        else
                                        {
                                            bool _10552 = _10517 >= _10515;
                                            bool _10560;
                                            if (_10552)
                                            {
                                                _10560 = _10517 >= _10513.z;
                                            }
                                            else
                                            {
                                                _10560 = _10552;
                                            }
                                            float _16037;
                                            float _16042;
                                            float _16047;
                                            int _16052;
                                            if (_10560)
                                            {
                                                bool _10566 = _10341.y > 0.0;
                                                float _16043;
                                                if (_10566)
                                                {
                                                    _16043 = _10341.z;
                                                }
                                                else
                                                {
                                                    _16043 = -_10341.z;
                                                }
                                                _16052 = _10566 ? 2 : 3;
                                                _16047 = _10517;
                                                _16042 = _16043;
                                                _16037 = _10341.x;
                                            }
                                            else
                                            {
                                                bool _10584 = _10341.z > 0.0;
                                                float _16039;
                                                if (_10584)
                                                {
                                                    _16039 = _10341.x;
                                                }
                                                else
                                                {
                                                    _16039 = -_10341.x;
                                                }
                                                _16052 = _10584 ? 4 : 5;
                                                _16047 = _10513.z;
                                                _16042 = -_10341.y;
                                                _16037 = _16039;
                                            }
                                            _16050 = _16052;
                                            _16045 = _16047;
                                            _16040 = _16042;
                                            _16035 = _16037;
                                        }
                                        float2 _10609 = (float2(_16035, _16040) / float2(2.0 * _16045)) + float2(0.5);
                                        _10609.y = 1.0 - _10609.y;
                                        float3 _10365 = float3(fast::clamp(_10204 + (_10609 * float2(0.03125)), _10269, _10275), _10254);
                                        float _16055;
                                        do
                                        {
                                            if (_16050 == 0)
                                            {
                                                _16055 = _2265.sample_compare(_2265Smplr, _10365.xy, _10254);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16050 == 1)
                                                {
                                                    _16055 = _2276.sample_compare(_2276Smplr, _10365.xy, _10254);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16050 == 2)
                                                    {
                                                        _16055 = _2287.sample_compare(_2287Smplr, _10365.xy, _10254);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16050 == 3)
                                                        {
                                                            _16055 = _2298.sample_compare(_2298Smplr, _10365.xy, _10254);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16050 == 4)
                                                            {
                                                                _16055 = _2309.sample_compare(_2309Smplr, _10365.xy, _10254);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16055 = _2316.sample_compare(_2316Smplr, _10365.xy, _10254);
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
                                        _10369 = _16034 + _16055;
                                    }
                                    _16072 = _16034 / float(_10295);
                                    break;
                                } while(false);
                                if (_16072 <= 0.0)
                                {
                                    _16167 = _15646;
                                    _16166 = _15643;
                                    break;
                                }
                                _16167 = _15646 + ((_10134 * _16014) * _16072);
                                _16166 = _15643 + (((_10134 * _16072) * _15231.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10034 + _3402), _15630)), _15629.w));
                                break;
                            } while(false);
                            _17153 = _16167;
                            _17152 = _16166;
                        }
                        else
                        {
                            _17153 = _15646;
                            _17152 = _15643;
                        }
                    }
                    float3 _15697;
                    do
                    {
                        float4 _10785 = _1385.sample(_1385Smplr, _3397._m7);
                        float3 _10793 = ((_10785.xyz * 2.0) - float3(1.0)) * _324._m15;
                        float _10711 = length(_10793);
                        if (_10711 == 0.0)
                        {
                            _15697 = _15646;
                            break;
                        }
                        float _10737 = _10711 * ((dot(_3397._m3, fast::normalize(float3x3(_324._m2[0].xyz, _324._m2[1].xyz, _324._m2[2].xyz) * _10793)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10737 == 0.0)
                        {
                            _15697 = _15646;
                            break;
                        }
                        float3 _10753 = (_3397._m0 * 0.0500000007450580596923828125) + float3(float(_324._m11) * 0.0005000000237487256526947021484375);
                        float3 _10808 = floor(_10753);
                        float3 _10811 = _10753 - _10808;
                        float3 _10819 = (_10811 * _10811) * (float3(3.0) - (_10811 * 2.0));
                        float3 _10893 = fract(_10808 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10902 = _10893 + float3(dot(_10893, _10893.yxz + float3(19.1900005340576171875)));
                        float _10904 = _10902.x;
                        float _10906 = _10902.y;
                        float _10909 = _10902.z;
                        float3 _10936 = fract((_10808 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10945 = _10936 + float3(dot(_10936, _10936.yxz + float3(19.1900005340576171875)));
                        float _10947 = _10945.x;
                        float _10949 = _10945.y;
                        float _10952 = _10945.z;
                        float _10833 = _10819.x;
                        float3 _10979 = fract((_10808 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10988 = _10979 + float3(dot(_10979, _10979.yxz + float3(19.1900005340576171875)));
                        float _10990 = _10988.x;
                        float _10992 = _10988.y;
                        float _10995 = _10988.z;
                        float3 _11022 = fract((_10808 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11031 = _11022 + float3(dot(_11022, _11022.yxz + float3(19.1900005340576171875)));
                        float _11033 = _11031.x;
                        float _11035 = _11031.y;
                        float _11038 = _11031.z;
                        float _10851 = _10819.z;
                        float3 _11065 = fract((_10808 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11074 = _11065 + float3(dot(_11065, _11065.yxz + float3(19.1900005340576171875)));
                        float _11076 = _11074.x;
                        float _11078 = _11074.y;
                        float _11081 = _11074.z;
                        float3 _11108 = fract((_10808 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11117 = _11108 + float3(dot(_11108, _11108.yxz + float3(19.1900005340576171875)));
                        float _11119 = _11117.x;
                        float _11121 = _11117.y;
                        float _11124 = _11117.z;
                        float3 _11151 = fract((_10808 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11160 = _11151 + float3(dot(_11151, _11151.yxz + float3(19.1900005340576171875)));
                        float _11162 = _11160.x;
                        float _11164 = _11160.y;
                        float _11167 = _11160.z;
                        float3 _11194 = fract((_10808 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11203 = _11194 + float3(dot(_11194, _11194.yxz + float3(19.1900005340576171875)));
                        float _11205 = _11203.x;
                        float _11207 = _11203.y;
                        float _11210 = _11203.z;
                        float _10888 = mix(mix(mix(dot(_10811, float3(-1.0) + (fract(float3((_10904 + _10906) * _10909, (_10904 + _10909) * _10906, (_10906 + _10909) * _10904)) * 2.0)), dot(_10811 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10947 + _10949) * _10952, (_10947 + _10952) * _10949, (_10949 + _10952) * _10947)) * 2.0)), _10833), mix(dot(_10811 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10990 + _10992) * _10995, (_10990 + _10995) * _10992, (_10992 + _10995) * _10990)) * 2.0)), dot(_10811 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11033 + _11035) * _11038, (_11033 + _11038) * _11035, (_11035 + _11038) * _11033)) * 2.0)), _10833), _10851), mix(mix(dot(_10811 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11076 + _11078) * _11081, (_11076 + _11081) * _11078, (_11078 + _11081) * _11076)) * 2.0)), dot(_10811 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11119 + _11121) * _11124, (_11119 + _11124) * _11121, (_11121 + _11124) * _11119)) * 2.0)), _10833), mix(dot(_10811 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11162 + _11164) * _11167, (_11162 + _11167) * _11164, (_11164 + _11167) * _11162)) * 2.0)), dot(_10811 - float3(1.0), float3(-1.0) + (fract(float3((_11205 + _11207) * _11210, (_11205 + _11210) * _11207, (_11207 + _11210) * _11205)) * 2.0)), _10833), _10851), _10819.y);
                        _15697 = _15646 + fast::max(float3(0.0), ((_9117 + _15646) * _10737) * fast::clamp(powr(1.019999980926513671875 - abs(_10888), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11255 = (_988._m7 & 112) != int(0u);
                    bool _11259 = (_988._m7 & 8) != int(0u);
                    bool _11262 = _988._m14 != 0;
                    float3 _15699;
                    float3 _15700;
                    _15700 = _15697;
                    _15699 = _15643;
                    float3 _17166;
                    float3 _17167;
                    float _17312;
                    float _15929;
                    for (int _15698 = 0; _15698 < _324._m27; _15929 = _17312, _15700 = _17167, _15699 = _17166, _15698++)
                    {
                        float3 _11282 = fast::normalize(_324._m2 * float4(_324._m29[_15698]._m0.xyz, 0.0)).xyz;
                        float _11286 = dot(_11282, _15630);
                        float _15897;
                        if ((_11255 || _11259) || _11262)
                        {
                            _15897 = abs(_11286);
                        }
                        else
                        {
                            _15897 = fast::max(0.0, _11286);
                        }
                        if (_15897 <= 0.0)
                        {
                            _17312 = _15929;
                            _17167 = _15700;
                            _17166 = _15699;
                            continue;
                        }
                        float _15943;
                        if (_324._m29[_15698]._m5 > 0.0)
                        {
                            float _11401 = mix(1.0, _1720.sample(_1720Smplr, (((_3397._m0.xy + (_324._m41.xy * (_324._m41.z - _3397._m0.z))) - _324._m40.xy) * _324._m40.zw), level(0.0)).x, _324._m29[_15698]._m5 * fast::clamp(1.0 - ((_3397._m0.z - _324._m41.z) * _324._m41.w), 0.0, 1.0));
                            if (_11401 <= 0.0)
                            {
                                _17312 = _15929;
                                _17167 = _15700;
                                _17166 = _15699;
                                continue;
                            }
                            _15943 = _11401;
                        }
                        else
                        {
                            _15943 = 1.0;
                        }
                        float _15924;
                        do
                        {
                            if (_324._m29[_15698]._m3 == 0)
                            {
                                _15924 = 1.0;
                                break;
                            }
                            float2 _11453 = float2(1.0) / float2(int3(_1835.get_width(), _1835.get_height(), _1835.get_array_size()).xy);
                            bool _15916;
                            float _15925;
                            int _15900 = 0;
                            for (;;)
                            {
                                if (_15900 < _324._m29[_15698]._m3)
                                {
                                    int _11536 = _15900 / 4;
                                    int _11538 = spvSMod(_15900, 4);
                                    float4 _11554 = _324._m29[_15698]._m7[_15900] * float4(_3397._m0 + (_9063 * _324._m29[_15698]._m2[_11536][_11538]), 1.0);
                                    float _11557 = _11554.x * 0.5;
                                    float _11558 = _11557 + 0.5;
                                    float _11561 = _11554.y * 0.5;
                                    float _11562 = 0.5 - _11561;
                                    float _11564 = _11554.z;
                                    float3 _11565 = float3(_11558, _11562, _11564);
                                    float _11581 = _11453.x * 2.0;
                                    float _11582 = fast::min(fast::min(_11558, _11562), fast::min(0.5 - _11557, _11561 + 0.5)) - _11581;
                                    if ((isunordered(_11582, 0.0) || _11582 < 0.0))
                                    {
                                        _15900++;
                                        continue;
                                    }
                                    float _11630 = float(_324._m29[_15698]._m4 + _15900);
                                    int _15901;
                                    float _15902;
                                    _15902 = 0.0;
                                    _15901 = -1;
                                    float _15923;
                                    for (; _15901 <= 1; _15902 = _15923, _15901++)
                                    {
                                        _15923 = _15902;
                                        for (int _15921 = -1; _15921 <= 1; )
                                        {
                                            float4 _11657 = float4(_11565.xy + (float2(float(_15901), float(_15921)) * _11453), _11630, _11564);
                                            _15923 += _1835.sample_compare(_1835Smplr, _11657.xy, uint(rint(_11657.z)), _11564);
                                            _15921++;
                                            continue;
                                        }
                                    }
                                    float _11671 = _15902 * 0.111111111938953399658203125;
                                    int _11602 = _15900 + 1;
                                    bool _11608 = _324._m29[_15698]._m6 > 0.0;
                                    float _15903;
                                    if ((_11602 == _324._m29[_15698]._m3) && _11608)
                                    {
                                        _15903 = mix(1.0, _11671, fast::clamp(_11582 / _324._m29[_15698]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15903 = _11671;
                                    }
                                    float _11478 = _11582 * 10.0;
                                    bool _11480 = _11478 < 1.0;
                                    bool _11487;
                                    if (_11480)
                                    {
                                        _11487 = _11602 < _324._m29[_15698]._m3;
                                    }
                                    else
                                    {
                                        _11487 = _11480;
                                    }
                                    float _15913;
                                    if (_11487)
                                    {
                                        float4 _11696 = _324._m29[_15698]._m7[_11602] * float4(_3397._m0 + (_9063 * _324._m29[_15698]._m2[_11602 / 4][spvSMod(_11602, 4)]), 1.0);
                                        float _11699 = _11696.x * 0.5;
                                        float _11700 = _11699 + 0.5;
                                        float _11703 = _11696.y * 0.5;
                                        float _11704 = 0.5 - _11703;
                                        float _11706 = _11696.z;
                                        float3 _11707 = float3(_11700, _11704, _11706);
                                        float _11724 = fast::min(fast::min(_11700, _11704), fast::min(0.5 - _11699, _11703 + 0.5)) - _11581;
                                        float _15914;
                                        if (_11724 >= 0.0)
                                        {
                                            float _11772 = float(_324._m29[_15698]._m4 + _11602);
                                            int _15908;
                                            float _15909;
                                            _15909 = 0.0;
                                            _15908 = -1;
                                            float _15920;
                                            for (; _15908 <= 1; _15909 = _15920, _15908++)
                                            {
                                                _15920 = _15909;
                                                for (int _15918 = -1; _15918 <= 1; )
                                                {
                                                    float4 _11799 = float4(_11707.xy + (float2(float(_15908), float(_15918)) * _11453), _11772, _11706);
                                                    _15920 += _1835.sample_compare(_1835Smplr, _11799.xy, uint(rint(_11799.z)), _11706);
                                                    _15918++;
                                                    continue;
                                                }
                                            }
                                            float _11813 = _15909 * 0.111111111938953399658203125;
                                            float _15910;
                                            if (((_15900 + 2) == _324._m29[_15698]._m3) && _11608)
                                            {
                                                _15910 = mix(1.0, _11813, fast::clamp(_11724 / _324._m29[_15698]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15910 = _11813;
                                            }
                                            _15914 = mix(_15910, _15903, _11478);
                                        }
                                        else
                                        {
                                            float _15915;
                                            if (_11608)
                                            {
                                                _15915 = mix(1.0, _15903, _11478);
                                            }
                                            else
                                            {
                                                _15915 = _15903;
                                            }
                                            _15914 = _15915;
                                        }
                                        _15913 = _15914;
                                    }
                                    else
                                    {
                                        _15913 = _15903;
                                    }
                                    _15925 = _15913;
                                    _15916 = true;
                                    break;
                                }
                                else
                                {
                                    _15925 = _15929;
                                    _15916 = false;
                                    break;
                                }
                            }
                            if (_15916)
                            {
                                _15924 = _15925;
                                break;
                            }
                            _15924 = 1.0;
                            break;
                        } while(false);
                        float _11328 = _15943 * _15924;
                        if (_11328 <= 0.0)
                        {
                            _17312 = _15924;
                            _17167 = _15700;
                            _17166 = _15699;
                            continue;
                        }
                        float3 _11833 = (_324._m29[_15698]._m1.xyz * _324._m29[_15698]._m1.w) * _324._m13;
                        float3 _11846 = powr(fast::max(mix(float3(dot(_11833, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11833, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17312 = _15924;
                        _17167 = _15700 + ((_11846 * _15897) * _11328);
                        _17166 = _15699 + (((_11846 * _11328) * _15231.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11282 + _3402), _15630)), _15629.w));
                    }
                    _15707 = _15699;
                    _15702 = _15700;
                    _15701 = _9117;
                }
                else
                {
                    _15707 = float3(0.0);
                    _15702 = float3(0.0);
                    _15701 = float3(0.0);
                }
                float3 _15716;
                float3 _15717;
                float3 _15718;
                if (_8666 > 0.0)
                {
                    float3 _8704 = float3(_8666);
                    bool _11898;
                    if (_3417)
                    {
                        _11898 = (_988._m7 & 120) == 0;
                    }
                    else
                    {
                        _11898 = _3417;
                    }
                    float3 _11901 = fast::normalize(_3397._m1);
                    float3 _15704;
                    _15704 = float3(0.0);
                    float3 _17168;
                    for (int _15703 = 0; _15703 < _324._m27; _15704 = _17168, _15703++)
                    {
                        float _11914 = dot(_324._m29[_15703]._m0.xyz, _11901);
                        float _15875;
                        if (_11898)
                        {
                            _15875 = fast::max(0.0, _11914);
                        }
                        else
                        {
                            _15875 = abs(_11914);
                        }
                        if (_15875 <= 0.0)
                        {
                            _17168 = _15704;
                            continue;
                        }
                        float _15877;
                        if (_324._m29[_15703]._m5 > 0.0)
                        {
                            _15877 = mix(1.0, _1720.sample(_1720Smplr, (((_3397._m0.xy + (_324._m41.xy * (_324._m41.z - _3397._m0.z))) - _324._m40.xy) * _324._m40.zw), level(0.0)).x, _324._m29[_15703]._m5 * fast::clamp(1.0 - ((_3397._m0.z - _324._m41.z) * _324._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15877 = 1.0;
                        }
                        float _15890;
                        if (_15877 > 0.0)
                        {
                            float _15880;
                            do
                            {
                                int _12030 = _324._m29[_15703]._m3 - 1;
                                if (_12030 < 0)
                                {
                                    _15880 = 1.0;
                                    break;
                                }
                                float4 _12111 = _324._m29[_15703]._m7[_12030] * float4(_3397._m0 + (_11901 * _324._m29[_15703]._m2[_12030 / 4][spvSMod(_12030, 4)]), 1.0);
                                float _12114 = _12111.x * 0.5;
                                float _12115 = _12114 + 0.5;
                                float _12118 = _12111.y * 0.5;
                                float _12119 = 0.5 - _12118;
                                float _12121 = _12111.z;
                                float _12139 = fast::min(fast::min(_12115, _12119), fast::min(0.5 - _12114, _12118 + 0.5)) - ((float2(1.0) / float2(int3(_1835.get_width(), _1835.get_height(), _1835.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12139, 0.0) || _12139 < 0.0))
                                {
                                    _15880 = 1.0;
                                    break;
                                }
                                float4 _12066 = float4(_12115, _12119, float(_324._m29[_15703]._m4 + _12030), _12121);
                                float _12068 = _1835.sample_compare(_1835Smplr, _12066.xy, uint(rint(_12066.z)), _12121);
                                float _15879;
                                if (_324._m29[_15703]._m6 > 0.0)
                                {
                                    _15879 = mix(1.0, _12068, fast::clamp(_12139 / _324._m29[_15703]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15879 = _12068;
                                }
                                _15880 = _15879;
                                break;
                            } while(false);
                            _15890 = _15877 * _15880;
                        }
                        else
                        {
                            _15890 = _15877;
                        }
                        float3 _12161 = (_324._m29[_15703]._m1.xyz * _324._m29[_15703]._m1.w) * _324._m13;
                        _17168 = _15704 + ((powr(fast::max(mix(float3(dot(_12161, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12161, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15875) * _15890);
                    }
                    _15718 = mix(_15701, _3397._m9, _8704);
                    _15717 = mix(_15702, _3397._m10 + _15704, _8704);
                    _15716 = _15707 * (1.0 - _8666);
                }
                else
                {
                    _15718 = _15701;
                    _15717 = _15702;
                    _15716 = _15707;
                }
                float _15766;
                do
                {
                    if (_324._m43.x <= 0.0)
                    {
                        _15766 = 1.0;
                        break;
                    }
                    float4 _12201 = _324._m42 * float4(_3397._m0, 1.0);
                    float _12203 = _12201.w;
                    if (_12203 > 0.0)
                    {
                        float2 _12220 = float2(((_12201.x / _12203) * 0.5) + 0.5, 0.5 - ((_12201.y / _12203) * 0.5));
                        bool _12223 = all(_12220 >= float2(0.0));
                        bool _12229;
                        if (_12223)
                        {
                            _12229 = all(_12220 <= float2(1.0));
                        }
                        else
                        {
                            _12229 = _12223;
                        }
                        if (_12229)
                        {
                            float4 _12233 = _1468.sample(_1468Smplr, _12220, level(0.0));
                            if (abs(_12233.y - _12203) < ((0.02999999932944774627685546875 * _12203) + 0.0500000007450580596923828125))
                            {
                                _15766 = _12233.x;
                                break;
                            }
                        }
                    }
                    float _15765;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15765 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15765 = gl_FragCoord.z;
                    }
                    float _12279 = (_324._m9.x * _324._m9.y) / ((_15765 * (_324._m9.y - _324._m9.x)) + _324._m9.x);
                    float4 _12288 = _1468.sample(_1468Smplr, (gl_FragCoord.xy / float2(_324._m0.zw)), level(0.0));
                    if (abs(_12288.y - _12279) < ((0.02999999932944774627685546875 * _12279) + 0.0500000007450580596923828125))
                    {
                        _15766 = _12288.x;
                        break;
                    }
                    _15766 = 1.0;
                    break;
                } while(false);
                float4 _3689 = out.m_3391;
                float3 _12325 = powr(fast::max((powr(fast::max(_3689.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15718 * (1.0 - (in.m_3363 * _324._m16))) * _15766) + _15717, float3(_988._m19))) + (_15716 * _988._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3391.x = _12325.x;
                out.m_3391.y = _12325.y;
                out.m_3391.z = _12325.z;
            }
            if ((_988._m14 & 262144) == 262144)
            {
                float4 _3715 = out.m_3391;
                float3 _3717 = _3715.xyz + (_15527.xyz * _988._m20);
                out.m_3391.x = _3717.x;
                out.m_3391.y = _3717.y;
                out.m_3391.z = _3717.z;
            }
            float4 _3725 = out.m_3391;
            float4 _15873;
            do
            {
                float _12453 = _324._m6.w * _324._m34;
                float3 _12527 = transpose(float3x3(_324._m2[0].xyz, _324._m2[1].xyz, _324._m2[2].xyz)) * _324._m2[3].xyz;
                float3 _12528 = -_12527;
                float _12480 = _12528.z;
                float _12484 = fast::min(_12480, _3397._m0.z);
                float _12488 = fast::max(_12480, _3397._m0.z);
                float _12491 = _12488 - _12484;
                float _15850;
                if (_12491 > 1.0)
                {
                    _15850 = ((fast::min(_12488, _324._m35) - fast::min(_12484, _324._m35)) + (_324._m37 * (exp((-fast::max(fast::max(_12484, _324._m35) - _324._m35, 0.0)) / _324._m37) - exp((-fast::max(fast::max(_12488, _324._m35) - _324._m35, 0.0)) / _324._m37)))) / _12491;
                }
                else
                {
                    _15850 = exp((-fast::max((0.5 * (_12484 + _12488)) - _324._m35, 0.0)) / _324._m37);
                }
                float _12467 = _12453 * smoothstep(_324._m7.x, fast::max(_324._m7.y, _324._m7.x + 1.0), _3407 * mix(_15850, 1.0, _324._m36));
                float _15855;
                do
                {
                    if (_324._m6.w <= 0.0)
                    {
                        _15855 = 0.0;
                        break;
                    }
                    float _15851;
                    do
                    {
                        if (_324._m28.y <= 0.0)
                        {
                            _15851 = 0.0;
                            break;
                        }
                        _15851 = smoothstep(_324._m28.x, fast::max(_324._m28.y, _324._m28.x + 1.0), distance(_12528, _3397._m0));
                        break;
                    } while(false);
                    float _15854;
                    do
                    {
                        if (_324._m7.w <= 0.0)
                        {
                            _15854 = 0.0;
                            break;
                        }
                        float _15853;
                        _15853 = 0.0;
                        for (int _15852 = 0; _15852 < 16; )
                        {
                            float2 _12695 = mix(_12528.xy, _3397._m0.xy, float2((float(_15852) + 0.5) * 0.0625));
                            float2 _12706 = fast::min(_12695 - _324._m8.xy, _324._m8.zw - _12695);
                            _15853 += (1.0 - smoothstep(0.0, _324._m7.w, fast::min(_12706.x, _12706.y)));
                            _15852++;
                            continue;
                        }
                        _15854 = 1.0 - exp(-(((_15853 * 0.375) * distance(_12528.xy, _3397._m0.xy)) / _324._m7.w));
                        break;
                    } while(false);
                    _15855 = _324._m6.w * fast::max(_15851, _15854);
                    break;
                } while(false);
                float _15862;
                if ((_988._m14 & 16777216) == 16777216)
                {
                    _15862 = 1.0 - smoothstep(_988._m24, _988._m25, _3407);
                }
                else
                {
                    _15862 = 1.0;
                }
                if ((_988._m14 & 67108864) == 67108864)
                {
                    float3 _12367 = mix(_3725.xyz, _324._m6.xyz, float3(_12467));
                    float4 _15478;
                    _15478.x = _12367.x;
                    _15478.y = _12367.y;
                    _15478.z = _12367.z;
                    float3 _12746 = fast::normalize(_3397._m0 + _12527);
                    float4 _12780 = _886.sample(_886Smplr, float3(-_12746.x, _12746.yz));
                    float _12803 = fast::max(dot(_12746, _324._m31.xyz), 0.0);
                    float _12807 = 1.0 - abs(_12746.z);
                    float _15868;
                    do
                    {
                        if (_324._m7.z <= 0.0)
                        {
                            _15868 = 0.0;
                            break;
                        }
                        float3 _12862 = fast::normalize(_12746);
                        float _12864 = _12862.z;
                        float _15867;
                        if (_12864 > 0.0)
                        {
                            _15867 = fast::clamp((fast::max(_324._m35 - _12480, 0.0) + (_324._m37 * exp((-fast::max(fast::max(_12480, _324._m35) - _324._m35, 0.0)) / _324._m37))) / (_12864 * _324._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15867 = 1.0;
                        }
                        _15868 = (_12453 * (1.0 - smoothstep(0.0, _324._m7.z, _12864))) * mix(_15867, 1.0, _324._m36);
                        break;
                    } while(false);
                    _15873 = float4(mix(_15478.xyz, mix((_12780.xyz * _324._m30.xyz) + (_324._m33.xyz * ((((((_12803 * _12803) * _12803) * _12803) * _12807) * _12807) + (0.5 * powr(_12803, 64.0)))), _324._m6.xyz, float3(fast::max(_15868, _324._m6.w * _324._m30.w))), float3(_15855)), _3725.w * _15862);
                    break;
                }
                float4 _15874;
                if (_988._m26 < 0.0)
                {
                    float3 _12404 = mix(_3725.xyz, _324._m6.xyz, float3(_12467));
                    float4 _15500 = _3725;
                    _15500.x = _12404.x;
                    _15500.y = _12404.y;
                    _15500.z = _12404.z;
                    float3 _12947 = fast::normalize(_3397._m0 + _12527);
                    float4 _12981 = _886.sample(_886Smplr, float3(-_12947.x, _12947.yz));
                    float _13004 = fast::max(dot(_12947, _324._m31.xyz), 0.0);
                    float _13008 = 1.0 - abs(_12947.z);
                    float _15864;
                    do
                    {
                        if (_324._m7.z <= 0.0)
                        {
                            _15864 = 0.0;
                            break;
                        }
                        float3 _13063 = fast::normalize(_12947);
                        float _13065 = _13063.z;
                        float _15863;
                        if (_13065 > 0.0)
                        {
                            _15863 = fast::clamp((fast::max(_324._m35 - _12480, 0.0) + (_324._m37 * exp((-fast::max(fast::max(_12480, _324._m35) - _324._m35, 0.0)) / _324._m37))) / (_13065 * _324._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15863 = 1.0;
                        }
                        _15864 = (_12453 * (1.0 - smoothstep(0.0, _324._m7.z, _13065))) * mix(_15863, 1.0, _324._m36);
                        break;
                    } while(false);
                    float3 _12417 = mix(_15500.xyz, mix((_12981.xyz * _324._m30.xyz) + (_324._m33.xyz * ((((((_13004 * _13004) * _13004) * _13004) * _13008) * _13008) + (0.5 * powr(_13004, 64.0)))), _324._m6.xyz, float3(fast::max(_15864, _324._m6.w * _324._m30.w))), float3(_15855));
                    float4 _15513 = _15500;
                    _15513.x = _12417.x;
                    _15513.y = _12417.y;
                    _15513.z = _12417.z;
                    _15874 = _15513;
                }
                else
                {
                    _15874 = mix(float4(_988._m26, _988._m26, _988._m26, _988._m27), _3725, float4(((1.0 - _12467) * (1.0 - _15855)) * _15862));
                }
                _15873 = _15874;
                break;
            } while(false);
            out.m_3391 = _15873;
        }
        if (_324._m26 == 1)
        {
            float3 _16654;
            do
            {
                int3 _13192 = clamp(int3(floor(((_3397._m0 - _324._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_324._m5._m3.xyz) - int3(1));
                int _13219 = (((((_13192.z * int(_324._m5._m3.y)) + _13192.y) * int(_324._m5._m3.x)) + _13192.x) * 2) + 1;
                if (_1311._m0[_13219] < 3)
                {
                    _16654 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1311._m0[_13219] < 6)
                    {
                        _16654 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1311._m0[_13219] < 9)
                        {
                            _16654 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16654 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3391.x = _16654.x;
            out.m_3391.y = _16654.y;
            out.m_3391.z = _16654.z;
        }
        break;
    } while(false);
    return out;
}


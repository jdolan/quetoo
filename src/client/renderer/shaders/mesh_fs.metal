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

struct _322
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _327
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

struct _329
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _322 _m5;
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
    _327 _m29[2];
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

struct _1021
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

struct _1366
{
    int _m0[1];
};

struct _1383
{
    int _m0[1];
};

struct _2827
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2829
{
    int _m0;
    _2827 _m1[1];
};

struct _2859
{
    int _m0;
    _2827 _m1[1];
};

struct _2866
{
    uint4 _m0[4];
    float _m1;
};

constant float _15556 = {};
constant float3 _15563 = {};
constant float4 _15582 = {};
constant float4 _17445 = {};

constant spvUnsafeArray<float2, 16> _2446 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3405 [[color(0)]];
    float m_3394 [[color(1)]];
};

struct main0_in
{
    float3 m_3411_m0 [[user(locn0)]];
    float3 m_3411_m1 [[user(locn1)]];
    float3 m_3411_m2 [[user(locn2)]];
    float3 m_3411_m3 [[user(locn3)]];
    float3 m_3411_m4 [[user(locn4)]];
    float3 m_3411_m5 [[user(locn5)]];
    float2 m_3411_m6 [[user(locn6)]];
    float3 m_3411_m7 [[user(locn7)]];
    float4 m_3411_m8 [[user(locn8)]];
    float3 m_3411_m9 [[user(locn9)]];
    float3 m_3411_m10 [[user(locn10)]];
    float m_3411_m11 [[user(locn11)]];
    float m_3279 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _329& _331 [[buffer(0)]], constant _2866& _2868 [[buffer(1)]], constant _1021& _1023 [[buffer(2)]], const device _2829& _2831 [[buffer(3)]], const device _2859& _2861 [[buffer(4)]], const device _1366& _1368 [[buffer(5)]], const device _1383& _1385 [[buffer(6)]], texture2d_array<float> _998 [[texture(0)]], depth2d<float> _2179 [[texture(1)]], depth2d<float> _2190 [[texture(2)]], depth2d<float> _2201 [[texture(3)]], depth2d<float> _2212 [[texture(4)]], depth2d<float> _2223 [[texture(5)]], depth2d<float> _2230 [[texture(6)]], texture3d<float> _1442 [[texture(7)]], texture3d<float> _1457 [[texture(8)]], texturecube<float> _893 [[texture(9)]], texture2d<float> _1160 [[texture(10)]], texture2d<float> _1164 [[texture(11)]], depth2d_array<float> _1749 [[texture(12)]], texture2d<float> _1634 [[texture(13)]], sampler _998Smplr [[sampler(0)]], sampler _2179Smplr [[sampler(1)]], sampler _2190Smplr [[sampler(2)]], sampler _2201Smplr [[sampler(3)]], sampler _2212Smplr [[sampler(4)]], sampler _2223Smplr [[sampler(5)]], sampler _2230Smplr [[sampler(6)]], sampler _1442Smplr [[sampler(7)]], sampler _1457Smplr [[sampler(8)]], sampler _893Smplr [[sampler(9)]], sampler _1160Smplr [[sampler(10)]], sampler _1164Smplr [[sampler(11)]], sampler _1749Smplr [[sampler(12)]], sampler _1634Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _255 _3411 = {};
    _3411._m0 = in.m_3411_m0;
    _3411._m1 = in.m_3411_m1;
    _3411._m2 = in.m_3411_m2;
    _3411._m3 = in.m_3411_m3;
    _3411._m4 = in.m_3411_m4;
    _3411._m5 = in.m_3411_m5;
    _3411._m6 = in.m_3411_m6;
    _3411._m7 = in.m_3411_m7;
    _3411._m8 = in.m_3411_m8;
    _3411._m9 = in.m_3411_m9;
    _3411._m10 = in.m_3411_m10;
    _3411._m11 = in.m_3411_m11;
    do
    {
        out.m_3394 = gl_FragCoord.z;
        if (_331._m25 != 0)
        {
            out.m_3405 = float4(1.0);
            break;
        }
        float3 _3416 = fast::normalize(-_3411._m2);
        float _3421 = length(_3411._m2);
        bool _3431 = _1023._m14 == 0;
        if (_3431)
        {
            float3 _3855 = float3(_3411._m6, 0.0);
            float4 _3856 = _998.sample(_998Smplr, _3855.xy, uint(rint(_3855.z)));
            float4 _16309;
            do
            {
                if (int3(_998.get_width(), _998.get_height(), _998.get_array_size()).z < 4)
                {
                    _16309 = float4(0.0);
                    break;
                }
                float3 _3873 = float3(_3411._m6, 3.0);
                _16309 = _998.sample(_998Smplr, _3873.xy, uint(rint(_3873.z)));
                break;
            } while(false);
            float3 _3451 = _3856.xyz * (1.0 - _16309.w);
            _3856.x = _3451.x;
            _3856.y = _3451.y;
            _3856.z = _3451.z;
            float3 _3470 = _3856.xyz + ((_1023._m34[0] * _16309.x).xyz * _16309.w);
            float4 _14930 = _3856;
            _14930.x = _3470.x;
            _14930.y = _3470.y;
            _14930.z = _3470.z;
            float3 _3489 = _14930.xyz + ((_1023._m34[1] * _16309.y).xyz * _16309.w);
            float4 _14938 = _14930;
            _14938.x = _3489.x;
            _14938.y = _3489.y;
            _14938.z = _3489.z;
            float3 _3508 = _14938.xyz + ((_1023._m34[2] * _16309.z).xyz * _16309.w);
            float4 _14946 = _14938;
            _14946.x = _3508.x;
            _14946.y = _3508.y;
            _14946.z = _3508.z;
            float4 _16313;
            if (_331._m26 == 2)
            {
                float3 _16311;
                do
                {
                    int3 _3936 = clamp(int3(floor(((_3411._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                    int _3963 = (((((_3936.z * int(_331._m5._m3.y)) + _3936.y) * int(_331._m5._m3.x)) + _3936.x) * 2) + 1;
                    if (_1368._m0[_3963] < 3)
                    {
                        _16311 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1368._m0[_3963] < 6)
                        {
                            _16311 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1368._m0[_3963] < 9)
                            {
                                _16311 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16311 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3885 = _16311 * (0.5 + dot(_14946.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14955 = _14946;
                _14955.x = _3885.x;
                _14955.y = _3885.y;
                _14955.z = _3885.z;
                _16313 = _14955;
            }
            else
            {
                _16313 = _14946;
            }
            out.m_3405 = _16313 * _3411._m8;
            float _4000 = fast::clamp((_3421 - _331._m17) * 0.0078125, 0.0, 1.0);
            float3 _16434;
            float3 _16435;
            float3 _16440;
            float4 _16455;
            float3 _16459;
            if (_4000 < 1.0)
            {
                float4 _16362;
                float3 _16363;
                if ((_1023._m14 & 131072) == 131072)
                {
                    _16363 = fast::normalize(_3411._m3);
                    _16362 = float4(_16313.xyz, powr(1.0 + _1023._m11, 4.0));
                }
                else
                {
                    float3 _4132 = float3(_3411._m6, 1.0);
                    float3 _4143 = float3(_1023._m9, _1023._m9, 1.0);
                    float3 _4168 = float3(_3411._m6, 2.0);
                    float4 _4169 = _998.sample(_998Smplr, _4168.xy, uint(rint(_4168.z)));
                    float3 _4174 = _4169.xyz * _1023._m10;
                    float4 _14961;
                    _14961.x = _4174.x;
                    _14961.y = _4174.y;
                    _14961.z = _4174.z;
                    float2 _4201;
                    _4201.x = _998.calculate_clamped_lod(_998Smplr, _3411._m6);
                    _4201.y = _998.calculate_unclamped_lod(_998Smplr, _3411._m6);
                    float _4223 = powr(1.0 + (_1023._m11 * _4169.w), 4.0);
                    _16363 = fast::normalize(float3x3(_3411._m4, _3411._m5, _3411._m3) * (((_998.sample(_998Smplr, _4132.xy, uint(rint(_4132.z))).xyz * 2.0) - float3(1.0)) * _4143));
                    _16362 = float4(_14961.xyz * powr((_4223 + 8.0) / (powr(1.0 + _1023._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4223 * fast::min(1.0 / (1.0 + (_4223 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _4132.xy, uint(rint(_4132.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4143), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4223 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _4132.xy, uint(rint(_4132.z)), level(fast::max(1.0, _4201.x))).xyz * 2.0) - float3(1.0)) * _4143), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4294 = powr(fast::max(_16362.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14976 = _16362;
                _14976.x = _4294.x;
                _14976.y = _4294.y;
                _14976.z = _4294.z;
                float _4302 = fract(sin(dot(_3411._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4012 = sin(_4302);
                float _4014 = cos(_4302);
                float3 _4417 = fast::normalize(_3411._m1);
                float _4438 = 0.5 * _4417.z;
                float4 _4476 = _1457.sample(_1457Smplr, _3411._m7);
                float4 _4483 = _1457.sample(_1457Smplr, _3411._m7);
                float _4448 = fast::max(0.25, _4476.y) * (1.0 - (_4483.x * _331._m16));
                float3 _16365;
                _16365 = float3(0.0);
                for (int _16364 = 0; _16364 < _331._m27; )
                {
                    float3 _4536 = (_331._m29[_16364]._m1.xyz * _331._m29[_16364]._m1.w) * _331._m13;
                    _16365 += (powr(fast::max(mix(float3(dot(_4536, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4536, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_331._m29[_16364]._m0.z, 0.0));
                    _16364++;
                    continue;
                }
                float3 _4471 = (powr(fast::max((powr(float3(2.0) + _893.sample(_893Smplr, _4417, level(6.0)).xyz, float3(2.0)) * float3(_331._m12)) * _4448, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4438)) + (((_16365 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4448), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4438));
                float3 _16377;
                float3 _16380;
                if (_331._m23 == 0)
                {
                    int3 _4577 = clamp(int3(floor(((_3411._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                    int _4598 = ((((_4577.z * int(_331._m5._m3.y)) + _4577.y) * int(_331._m5._m3.x)) + _4577.x) * 2;
                    int _4604 = _4598 + 1;
                    float3 _16378;
                    float3 _16381;
                    _16381 = float3(0.0);
                    _16378 = float3(0.0);
                    float3 _16985;
                    float3 _16986;
                    for (int _16366 = 0; _16366 < _1368._m0[_4604]; _16381 = _16986, _16378 = _16985, _16366++)
                    {
                        int _4347 = _1368._m0[_4598] + _16366;
                        do
                        {
                            float3 _4641 = _2831._m1[_1385._m0[_4347]]._m0.xyz - _3411._m0;
                            float _4650 = fast::clamp(1.0 - (length(_4641) / _2831._m1[_1385._m0[_4347]]._m0.w), 0.0, 1.0);
                            if (_4650 <= 0.0)
                            {
                                _16986 = _16381;
                                _16985 = _16378;
                                break;
                            }
                            float3 _4664 = fast::normalize(_331._m2 * float4(_4641, 0.0)).xyz;
                            float _4679 = dot(_4664, _16363);
                            float _16833;
                            if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m14 != 0))
                            {
                                _16833 = abs(_4679);
                            }
                            else
                            {
                                _16833 = fast::max(0.0, _4679);
                            }
                            if ((_4650 * _16833) <= 0.0)
                            {
                                _16986 = _16381;
                                _16985 = _16378;
                                break;
                            }
                            float3 _4751 = (_2831._m1[_1385._m0[_4347]]._m1.xyz * _2831._m1[_1385._m0[_4347]]._m1.w) * _331._m13;
                            float3 _4764 = powr(fast::max(mix(float3(dot(_4751, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4751, float3(_331._m14)) * _4650, float3(0.0)), float3(2.2000000476837158203125));
                            float _16891;
                            do
                            {
                                if (_2831._m1[_1385._m0[_4347]]._m2.x < 0.0)
                                {
                                    _16891 = 1.0;
                                    break;
                                }
                                float2 _4827 = float2(int2(_2179.get_width(), _2179.get_height()));
                                float2 _4834 = _2831._m1[_1385._m0[_4347]]._m2 / _4827;
                                float3 _4844 = _3411._m0 - _2831._m1[_1385._m0[_4347]]._m0.xyz;
                                float _4856 = ((_2831._m1[_1385._m0[_4347]]._m0.w * 3.0) * (length(_4844) / _2831._m1[_1385._m0[_4347]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4878 = (_3411._m0 + ((_3411._m1 * _4856) * (1.0 - fast::max(dot(_3411._m1, fast::normalize(-_4844)), 0.0)))) - _2831._m1[_1385._m0[_4347]]._m0.xyz;
                                float _4884 = length(_4878) / _2831._m1[_1385._m0[_4347]]._m0.w;
                                float3 _5015 = abs(_4878);
                                float _5017 = _5015.x;
                                float _5019 = _5015.y;
                                bool _5020 = _5017 >= _5019;
                                bool _5028;
                                if (_5020)
                                {
                                    _5028 = _5017 >= _5015.z;
                                }
                                else
                                {
                                    _5028 = _5020;
                                }
                                int _16836;
                                if (_5028)
                                {
                                    _16836 = (_4878.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5054 = _5019 >= _5017;
                                    bool _5062;
                                    if (_5054)
                                    {
                                        _5062 = _5019 >= _5015.z;
                                    }
                                    else
                                    {
                                        _5062 = _5054;
                                    }
                                    int _16838;
                                    if (_5062)
                                    {
                                        _16838 = (_4878.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16838 = (_4878.z > 0.0) ? 4 : 5;
                                    }
                                    _16836 = _16838;
                                }
                                float3 _16841;
                                float3 _16846;
                                if (_16836 == 0)
                                {
                                    _16846 = float3(0.0, -1.0, 0.0);
                                    _16841 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16842;
                                    float3 _16847;
                                    if (_16836 == 1)
                                    {
                                        _16847 = float3(0.0, -1.0, 0.0);
                                        _16842 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16843;
                                        float3 _16848;
                                        if (_16836 == 2)
                                        {
                                            _16848 = float3(0.0, 0.0, 1.0);
                                            _16843 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5126 = _16836 == 3;
                                            float3 _16844;
                                            if (_5126)
                                            {
                                                _16844 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16844 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16836 == 4));
                                            }
                                            _16848 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5126));
                                            _16843 = _16844;
                                        }
                                        _16847 = _16848;
                                        _16842 = _16843;
                                    }
                                    _16846 = _16847;
                                    _16841 = _16842;
                                }
                                float2 _4896 = float2(0.5) / _4827;
                                float2 _4899 = _4834 + _4896;
                                float2 _4905 = (_4834 + float2(0.03125)) - _4896;
                                float _4912 = _4650 * fast::clamp(1.0 - (_3421 * 0.00048828125), 0.0, 1.0);
                                int _16851;
                                if (_4912 > 0.300000011920928955078125)
                                {
                                    _16851 = 1;
                                }
                                else
                                {
                                    _16851 = (_4912 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4925 = max(1, (_331._m18 / _16851));
                                float _16853;
                                _16853 = 0.0;
                                float _4999;
                                for (int _16852 = 0; _16852 < _4925; _16853 = _4999, _16852++)
                                {
                                    float3 _4971 = _4878 + (((_16841 * ((_4014 * _2446[_16852].x) - (_4012 * _2446[_16852].y))) - (_16846 * ((_4012 * _2446[_16852].x) + (_4014 * _2446[_16852].y)))) * _4856);
                                    float3 _5143 = abs(_4971);
                                    float _5145 = _5143.x;
                                    float _5147 = _5143.y;
                                    bool _5148 = _5145 >= _5147;
                                    bool _5156;
                                    if (_5148)
                                    {
                                        _5156 = _5145 >= _5143.z;
                                    }
                                    else
                                    {
                                        _5156 = _5148;
                                    }
                                    float _16854;
                                    float _16859;
                                    float _16864;
                                    int _16869;
                                    if (_5156)
                                    {
                                        bool _5162 = _4971.x > 0.0;
                                        float _16855;
                                        if (_5162)
                                        {
                                            _16855 = -_4971.z;
                                        }
                                        else
                                        {
                                            _16855 = _4971.z;
                                        }
                                        _16869 = _5162 ? 0 : 1;
                                        _16864 = _5145;
                                        _16859 = -_4971.y;
                                        _16854 = _16855;
                                    }
                                    else
                                    {
                                        bool _5182 = _5147 >= _5145;
                                        bool _5190;
                                        if (_5182)
                                        {
                                            _5190 = _5147 >= _5143.z;
                                        }
                                        else
                                        {
                                            _5190 = _5182;
                                        }
                                        float _16856;
                                        float _16861;
                                        float _16866;
                                        int _16871;
                                        if (_5190)
                                        {
                                            bool _5196 = _4971.y > 0.0;
                                            float _16862;
                                            if (_5196)
                                            {
                                                _16862 = _4971.z;
                                            }
                                            else
                                            {
                                                _16862 = -_4971.z;
                                            }
                                            _16871 = _5196 ? 2 : 3;
                                            _16866 = _5147;
                                            _16861 = _16862;
                                            _16856 = _4971.x;
                                        }
                                        else
                                        {
                                            bool _5214 = _4971.z > 0.0;
                                            float _16858;
                                            if (_5214)
                                            {
                                                _16858 = _4971.x;
                                            }
                                            else
                                            {
                                                _16858 = -_4971.x;
                                            }
                                            _16871 = _5214 ? 4 : 5;
                                            _16866 = _5143.z;
                                            _16861 = -_4971.y;
                                            _16856 = _16858;
                                        }
                                        _16869 = _16871;
                                        _16864 = _16866;
                                        _16859 = _16861;
                                        _16854 = _16856;
                                    }
                                    float2 _5239 = (float2(_16854, _16859) / float2(2.0 * _16864)) + float2(0.5);
                                    _5239.y = 1.0 - _5239.y;
                                    float3 _4995 = float3(fast::clamp(_4834 + (_5239 * float2(0.03125)), _4899, _4905), _4884);
                                    float _16874;
                                    do
                                    {
                                        if (_16869 == 0)
                                        {
                                            _16874 = _2179.sample_compare(_2179Smplr, _4995.xy, _4884);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16869 == 1)
                                            {
                                                _16874 = _2190.sample_compare(_2190Smplr, _4995.xy, _4884);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16869 == 2)
                                                {
                                                    _16874 = _2201.sample_compare(_2201Smplr, _4995.xy, _4884);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16869 == 3)
                                                    {
                                                        _16874 = _2212.sample_compare(_2212Smplr, _4995.xy, _4884);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16869 == 4)
                                                        {
                                                            _16874 = _2223.sample_compare(_2223Smplr, _4995.xy, _4884);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16874 = _2230.sample_compare(_2230Smplr, _4995.xy, _4884);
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
                                    _4999 = _16853 + _16874;
                                }
                                _16891 = _16853 / float(_4925);
                                break;
                            } while(false);
                            if (_16891 <= 0.0)
                            {
                                _16986 = _16381;
                                _16985 = _16378;
                                break;
                            }
                            _16986 = _16381 + ((_4764 * _16833) * _16891);
                            _16985 = _16378 + (((_4764 * _16891) * _14976.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4664 + _3416), _16363)), _16362.w));
                            break;
                        } while(false);
                    }
                    _16380 = _16381;
                    _16377 = _16378;
                }
                else
                {
                    _16380 = float3(0.0);
                    _16377 = float3(0.0);
                }
                float3 _16376;
                float3 _16379;
                _16379 = _16380;
                _16376 = _16377;
                spvUnsafeArray<uint4, 4> _4315;
                float3 _17178;
                float3 _17179;
                for (int _16367 = 0; _16367 < _2861._m0; _16379 = _17179, _16376 = _17178, _16367++)
                {
                    _4315[0] = _2868._m0[0u];
                    _4315[1] = _2868._m0[1u];
                    _4315[2] = _2868._m0[2u];
                    _4315[3] = _2868._m0[3u];
                    if ((_4315[_16367 >> 7][(_16367 >> 5) & 3] & (1u << uint(_16367 & 31))) != 0u)
                    {
                        float3 _16805;
                        float3 _16806;
                        do
                        {
                            float3 _5365 = _2861._m1[_16367]._m0.xyz - _3411._m0;
                            float _5374 = fast::clamp(1.0 - (length(_5365) / _2861._m1[_16367]._m0.w), 0.0, 1.0);
                            if (_5374 <= 0.0)
                            {
                                _16806 = _16379;
                                _16805 = _16376;
                                break;
                            }
                            float3 _5388 = fast::normalize(_331._m2 * float4(_5365, 0.0)).xyz;
                            float _5403 = dot(_5388, _16363);
                            float _16653;
                            if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m14 != 0))
                            {
                                _16653 = abs(_5403);
                            }
                            else
                            {
                                _16653 = fast::max(0.0, _5403);
                            }
                            if ((_5374 * _16653) <= 0.0)
                            {
                                _16806 = _16379;
                                _16805 = _16376;
                                break;
                            }
                            float3 _5475 = (_2861._m1[_16367]._m1.xyz * _2861._m1[_16367]._m1.w) * _331._m13;
                            float3 _5488 = powr(fast::max(mix(float3(dot(_5475, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5475, float3(_331._m14)) * _5374, float3(0.0)), float3(2.2000000476837158203125));
                            float _16711;
                            do
                            {
                                if (_2861._m1[_16367]._m2.x < 0.0)
                                {
                                    _16711 = 1.0;
                                    break;
                                }
                                float2 _5551 = float2(int2(_2179.get_width(), _2179.get_height()));
                                float2 _5558 = _2861._m1[_16367]._m2 / _5551;
                                float3 _5568 = _3411._m0 - _2861._m1[_16367]._m0.xyz;
                                float _5580 = ((_2861._m1[_16367]._m0.w * 3.0) * (length(_5568) / _2861._m1[_16367]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5602 = (_3411._m0 + ((_3411._m1 * _5580) * (1.0 - fast::max(dot(_3411._m1, fast::normalize(-_5568)), 0.0)))) - _2861._m1[_16367]._m0.xyz;
                                float _5608 = length(_5602) / _2861._m1[_16367]._m0.w;
                                float3 _5739 = abs(_5602);
                                float _5741 = _5739.x;
                                float _5743 = _5739.y;
                                bool _5744 = _5741 >= _5743;
                                bool _5752;
                                if (_5744)
                                {
                                    _5752 = _5741 >= _5739.z;
                                }
                                else
                                {
                                    _5752 = _5744;
                                }
                                int _16656;
                                if (_5752)
                                {
                                    _16656 = (_5602.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5778 = _5743 >= _5741;
                                    bool _5786;
                                    if (_5778)
                                    {
                                        _5786 = _5743 >= _5739.z;
                                    }
                                    else
                                    {
                                        _5786 = _5778;
                                    }
                                    int _16658;
                                    if (_5786)
                                    {
                                        _16658 = (_5602.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16658 = (_5602.z > 0.0) ? 4 : 5;
                                    }
                                    _16656 = _16658;
                                }
                                float3 _16661;
                                float3 _16666;
                                if (_16656 == 0)
                                {
                                    _16666 = float3(0.0, -1.0, 0.0);
                                    _16661 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16662;
                                    float3 _16667;
                                    if (_16656 == 1)
                                    {
                                        _16667 = float3(0.0, -1.0, 0.0);
                                        _16662 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16663;
                                        float3 _16668;
                                        if (_16656 == 2)
                                        {
                                            _16668 = float3(0.0, 0.0, 1.0);
                                            _16663 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5850 = _16656 == 3;
                                            float3 _16664;
                                            if (_5850)
                                            {
                                                _16664 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16664 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16656 == 4));
                                            }
                                            _16668 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5850));
                                            _16663 = _16664;
                                        }
                                        _16667 = _16668;
                                        _16662 = _16663;
                                    }
                                    _16666 = _16667;
                                    _16661 = _16662;
                                }
                                float2 _5620 = float2(0.5) / _5551;
                                float2 _5623 = _5558 + _5620;
                                float2 _5629 = (_5558 + float2(0.03125)) - _5620;
                                float _5636 = _5374 * fast::clamp(1.0 - (_3421 * 0.00048828125), 0.0, 1.0);
                                int _16671;
                                if (_5636 > 0.300000011920928955078125)
                                {
                                    _16671 = 1;
                                }
                                else
                                {
                                    _16671 = (_5636 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5649 = max(1, (_331._m18 / _16671));
                                float _16673;
                                _16673 = 0.0;
                                float _5723;
                                for (int _16672 = 0; _16672 < _5649; _16673 = _5723, _16672++)
                                {
                                    float3 _5695 = _5602 + (((_16661 * ((_4014 * _2446[_16672].x) - (_4012 * _2446[_16672].y))) - (_16666 * ((_4012 * _2446[_16672].x) + (_4014 * _2446[_16672].y)))) * _5580);
                                    float3 _5867 = abs(_5695);
                                    float _5869 = _5867.x;
                                    float _5871 = _5867.y;
                                    bool _5872 = _5869 >= _5871;
                                    bool _5880;
                                    if (_5872)
                                    {
                                        _5880 = _5869 >= _5867.z;
                                    }
                                    else
                                    {
                                        _5880 = _5872;
                                    }
                                    float _16674;
                                    float _16679;
                                    float _16684;
                                    int _16689;
                                    if (_5880)
                                    {
                                        bool _5886 = _5695.x > 0.0;
                                        float _16675;
                                        if (_5886)
                                        {
                                            _16675 = -_5695.z;
                                        }
                                        else
                                        {
                                            _16675 = _5695.z;
                                        }
                                        _16689 = _5886 ? 0 : 1;
                                        _16684 = _5869;
                                        _16679 = -_5695.y;
                                        _16674 = _16675;
                                    }
                                    else
                                    {
                                        bool _5906 = _5871 >= _5869;
                                        bool _5914;
                                        if (_5906)
                                        {
                                            _5914 = _5871 >= _5867.z;
                                        }
                                        else
                                        {
                                            _5914 = _5906;
                                        }
                                        float _16676;
                                        float _16681;
                                        float _16686;
                                        int _16691;
                                        if (_5914)
                                        {
                                            bool _5920 = _5695.y > 0.0;
                                            float _16682;
                                            if (_5920)
                                            {
                                                _16682 = _5695.z;
                                            }
                                            else
                                            {
                                                _16682 = -_5695.z;
                                            }
                                            _16691 = _5920 ? 2 : 3;
                                            _16686 = _5871;
                                            _16681 = _16682;
                                            _16676 = _5695.x;
                                        }
                                        else
                                        {
                                            bool _5938 = _5695.z > 0.0;
                                            float _16678;
                                            if (_5938)
                                            {
                                                _16678 = _5695.x;
                                            }
                                            else
                                            {
                                                _16678 = -_5695.x;
                                            }
                                            _16691 = _5938 ? 4 : 5;
                                            _16686 = _5867.z;
                                            _16681 = -_5695.y;
                                            _16676 = _16678;
                                        }
                                        _16689 = _16691;
                                        _16684 = _16686;
                                        _16679 = _16681;
                                        _16674 = _16676;
                                    }
                                    float2 _5963 = (float2(_16674, _16679) / float2(2.0 * _16684)) + float2(0.5);
                                    _5963.y = 1.0 - _5963.y;
                                    float3 _5719 = float3(fast::clamp(_5558 + (_5963 * float2(0.03125)), _5623, _5629), _5608);
                                    float _16694;
                                    do
                                    {
                                        if (_16689 == 0)
                                        {
                                            _16694 = _2179.sample_compare(_2179Smplr, _5719.xy, _5608);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16689 == 1)
                                            {
                                                _16694 = _2190.sample_compare(_2190Smplr, _5719.xy, _5608);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16689 == 2)
                                                {
                                                    _16694 = _2201.sample_compare(_2201Smplr, _5719.xy, _5608);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16689 == 3)
                                                    {
                                                        _16694 = _2212.sample_compare(_2212Smplr, _5719.xy, _5608);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16689 == 4)
                                                        {
                                                            _16694 = _2223.sample_compare(_2223Smplr, _5719.xy, _5608);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16694 = _2230.sample_compare(_2230Smplr, _5719.xy, _5608);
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
                                    _5723 = _16673 + _16694;
                                }
                                _16711 = _16673 / float(_5649);
                                break;
                            } while(false);
                            if (_16711 <= 0.0)
                            {
                                _16806 = _16379;
                                _16805 = _16376;
                                break;
                            }
                            _16806 = _16379 + ((_5488 * _16653) * _16711);
                            _16805 = _16376 + (((_5488 * _16711) * _14976.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5388 + _3416), _16363)), _16362.w));
                            break;
                        } while(false);
                        _17179 = _16806;
                        _17178 = _16805;
                    }
                    else
                    {
                        _17179 = _16379;
                        _17178 = _16376;
                    }
                }
                float3 _16430;
                do
                {
                    float4 _6139 = _1442.sample(_1442Smplr, _3411._m7);
                    float3 _6147 = ((_6139.xyz * 2.0) - float3(1.0)) * _331._m15;
                    float _6065 = length(_6147);
                    if (_6065 == 0.0)
                    {
                        _16430 = _16379;
                        break;
                    }
                    float _6091 = _6065 * ((dot(_3411._m3, fast::normalize(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz) * _6147)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6091 == 0.0)
                    {
                        _16430 = _16379;
                        break;
                    }
                    float3 _6107 = (_3411._m0 * 0.0500000007450580596923828125) + float3(float(_331._m11) * 0.0005000000237487256526947021484375);
                    float3 _6162 = floor(_6107);
                    float3 _6165 = _6107 - _6162;
                    float3 _6173 = (_6165 * _6165) * (float3(3.0) - (_6165 * 2.0));
                    float3 _6247 = fract(_6162 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6256 = _6247 + float3(dot(_6247, _6247.yxz + float3(19.1900005340576171875)));
                    float _6258 = _6256.x;
                    float _6260 = _6256.y;
                    float _6263 = _6256.z;
                    float3 _6290 = fract((_6162 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6299 = _6290 + float3(dot(_6290, _6290.yxz + float3(19.1900005340576171875)));
                    float _6301 = _6299.x;
                    float _6303 = _6299.y;
                    float _6306 = _6299.z;
                    float _6187 = _6173.x;
                    float3 _6333 = fract((_6162 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6342 = _6333 + float3(dot(_6333, _6333.yxz + float3(19.1900005340576171875)));
                    float _6344 = _6342.x;
                    float _6346 = _6342.y;
                    float _6349 = _6342.z;
                    float3 _6376 = fract((_6162 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6385 = _6376 + float3(dot(_6376, _6376.yxz + float3(19.1900005340576171875)));
                    float _6387 = _6385.x;
                    float _6389 = _6385.y;
                    float _6392 = _6385.z;
                    float _6205 = _6173.z;
                    float3 _6419 = fract((_6162 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6428 = _6419 + float3(dot(_6419, _6419.yxz + float3(19.1900005340576171875)));
                    float _6430 = _6428.x;
                    float _6432 = _6428.y;
                    float _6435 = _6428.z;
                    float3 _6462 = fract((_6162 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6471 = _6462 + float3(dot(_6462, _6462.yxz + float3(19.1900005340576171875)));
                    float _6473 = _6471.x;
                    float _6475 = _6471.y;
                    float _6478 = _6471.z;
                    float3 _6505 = fract((_6162 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6514 = _6505 + float3(dot(_6505, _6505.yxz + float3(19.1900005340576171875)));
                    float _6516 = _6514.x;
                    float _6518 = _6514.y;
                    float _6521 = _6514.z;
                    float3 _6548 = fract((_6162 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6557 = _6548 + float3(dot(_6548, _6548.yxz + float3(19.1900005340576171875)));
                    float _6559 = _6557.x;
                    float _6561 = _6557.y;
                    float _6564 = _6557.z;
                    float _6242 = mix(mix(mix(dot(_6165, float3(-1.0) + (fract(float3((_6258 + _6260) * _6263, (_6258 + _6263) * _6260, (_6260 + _6263) * _6258)) * 2.0)), dot(_6165 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6301 + _6303) * _6306, (_6301 + _6306) * _6303, (_6303 + _6306) * _6301)) * 2.0)), _6187), mix(dot(_6165 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6344 + _6346) * _6349, (_6344 + _6349) * _6346, (_6346 + _6349) * _6344)) * 2.0)), dot(_6165 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6387 + _6389) * _6392, (_6387 + _6392) * _6389, (_6389 + _6392) * _6387)) * 2.0)), _6187), _6205), mix(mix(dot(_6165 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6430 + _6432) * _6435, (_6430 + _6435) * _6432, (_6432 + _6435) * _6430)) * 2.0)), dot(_6165 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6473 + _6475) * _6478, (_6473 + _6478) * _6475, (_6475 + _6478) * _6473)) * 2.0)), _6187), mix(dot(_6165 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6516 + _6518) * _6521, (_6516 + _6521) * _6518, (_6518 + _6521) * _6516)) * 2.0)), dot(_6165 - float3(1.0), float3(-1.0) + (fract(float3((_6559 + _6561) * _6564, (_6559 + _6564) * _6561, (_6561 + _6564) * _6559)) * 2.0)), _6187), _6205), _6173.y);
                    _16430 = _16379 + fast::max(float3(0.0), ((_4471 + _16379) * _6091) * fast::clamp(powr(1.019999980926513671875 - abs(_6242), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6609 = (_1023._m7 & 112) != int(0u);
                bool _6613 = (_1023._m7 & 8) != int(0u);
                bool _6616 = _1023._m14 != 0;
                float3 _16432;
                float3 _16433;
                _16433 = _16430;
                _16432 = _16376;
                float3 _17192;
                float3 _17193;
                float _17338;
                float _16571;
                for (int _16431 = 0; _16431 < _331._m27; _16571 = _17338, _16433 = _17193, _16432 = _17192, _16431++)
                {
                    float3 _6636 = fast::normalize(_331._m2 * float4(_331._m29[_16431]._m0.xyz, 0.0)).xyz;
                    float _6640 = dot(_6636, _16363);
                    float _16539;
                    if ((_6609 || _6613) || _6616)
                    {
                        _16539 = abs(_6640);
                    }
                    else
                    {
                        _16539 = fast::max(0.0, _6640);
                    }
                    if (_16539 <= 0.0)
                    {
                        _17338 = _16571;
                        _17193 = _16433;
                        _17192 = _16432;
                        continue;
                    }
                    float _16582;
                    if (_331._m29[_16431]._m5 > 0.0)
                    {
                        float _6755 = mix(1.0, _1634.sample(_1634Smplr, (((_3411._m0.xy + (_331._m41.xy * (_331._m41.z - _3411._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_16431]._m5 * fast::clamp(1.0 - ((_3411._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                        if (_6755 <= 0.0)
                        {
                            _17338 = _16571;
                            _17193 = _16433;
                            _17192 = _16432;
                            continue;
                        }
                        _16582 = _6755;
                    }
                    else
                    {
                        _16582 = 1.0;
                    }
                    float _16566;
                    do
                    {
                        if (_331._m29[_16431]._m3 == 0)
                        {
                            _16566 = 1.0;
                            break;
                        }
                        float2 _6807 = float2(1.0) / float2(int3(_1749.get_width(), _1749.get_height(), _1749.get_array_size()).xy);
                        bool _16558;
                        float _16567;
                        int _16542 = 0;
                        for (;;)
                        {
                            if (_16542 < _331._m29[_16431]._m3)
                            {
                                int _6890 = _16542 / 4;
                                int _6892 = spvSMod(_16542, 4);
                                float4 _6908 = _331._m29[_16431]._m7[_16542] * float4(_3411._m0 + (_4417 * _331._m29[_16431]._m2[_6890][_6892]), 1.0);
                                float _6911 = _6908.x * 0.5;
                                float _6912 = _6911 + 0.5;
                                float _6915 = _6908.y * 0.5;
                                float _6916 = 0.5 - _6915;
                                float _6918 = _6908.z;
                                float3 _6919 = float3(_6912, _6916, _6918);
                                float _6935 = _6807.x * 2.0;
                                float _6936 = fast::min(fast::min(_6912, _6916), fast::min(0.5 - _6911, _6915 + 0.5)) - _6935;
                                if ((isunordered(_6936, 0.0) || _6936 < 0.0))
                                {
                                    _16542++;
                                    continue;
                                }
                                float _6984 = float(_331._m29[_16431]._m4 + _16542);
                                int _16543;
                                float _16544;
                                _16544 = 0.0;
                                _16543 = -1;
                                float _16565;
                                for (; _16543 <= 1; _16544 = _16565, _16543++)
                                {
                                    _16565 = _16544;
                                    for (int _16563 = -1; _16563 <= 1; )
                                    {
                                        float4 _7011 = float4(_6919.xy + (float2(float(_16543), float(_16563)) * _6807), _6984, _6918);
                                        _16565 += _1749.sample_compare(_1749Smplr, _7011.xy, uint(rint(_7011.z)), _6918);
                                        _16563++;
                                        continue;
                                    }
                                }
                                float _7025 = _16544 * 0.111111111938953399658203125;
                                int _6956 = _16542 + 1;
                                bool _6962 = _331._m29[_16431]._m6 > 0.0;
                                float _16545;
                                if ((_6956 == _331._m29[_16431]._m3) && _6962)
                                {
                                    _16545 = mix(1.0, _7025, fast::clamp(_6936 / _331._m29[_16431]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16545 = _7025;
                                }
                                float _6832 = _6936 * 10.0;
                                bool _6834 = _6832 < 1.0;
                                bool _6841;
                                if (_6834)
                                {
                                    _6841 = _6956 < _331._m29[_16431]._m3;
                                }
                                else
                                {
                                    _6841 = _6834;
                                }
                                float _16555;
                                if (_6841)
                                {
                                    float4 _7050 = _331._m29[_16431]._m7[_6956] * float4(_3411._m0 + (_4417 * _331._m29[_16431]._m2[_6956 / 4][spvSMod(_6956, 4)]), 1.0);
                                    float _7053 = _7050.x * 0.5;
                                    float _7054 = _7053 + 0.5;
                                    float _7057 = _7050.y * 0.5;
                                    float _7058 = 0.5 - _7057;
                                    float _7060 = _7050.z;
                                    float3 _7061 = float3(_7054, _7058, _7060);
                                    float _7078 = fast::min(fast::min(_7054, _7058), fast::min(0.5 - _7053, _7057 + 0.5)) - _6935;
                                    float _16556;
                                    if (_7078 >= 0.0)
                                    {
                                        float _7126 = float(_331._m29[_16431]._m4 + _6956);
                                        int _16550;
                                        float _16551;
                                        _16551 = 0.0;
                                        _16550 = -1;
                                        float _16562;
                                        for (; _16550 <= 1; _16551 = _16562, _16550++)
                                        {
                                            _16562 = _16551;
                                            for (int _16560 = -1; _16560 <= 1; )
                                            {
                                                float4 _7153 = float4(_7061.xy + (float2(float(_16550), float(_16560)) * _6807), _7126, _7060);
                                                _16562 += _1749.sample_compare(_1749Smplr, _7153.xy, uint(rint(_7153.z)), _7060);
                                                _16560++;
                                                continue;
                                            }
                                        }
                                        float _7167 = _16551 * 0.111111111938953399658203125;
                                        float _16552;
                                        if (((_16542 + 2) == _331._m29[_16431]._m3) && _6962)
                                        {
                                            _16552 = mix(1.0, _7167, fast::clamp(_7078 / _331._m29[_16431]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16552 = _7167;
                                        }
                                        _16556 = mix(_16552, _16545, _6832);
                                    }
                                    else
                                    {
                                        float _16557;
                                        if (_6962)
                                        {
                                            _16557 = mix(1.0, _16545, _6832);
                                        }
                                        else
                                        {
                                            _16557 = _16545;
                                        }
                                        _16556 = _16557;
                                    }
                                    _16555 = _16556;
                                }
                                else
                                {
                                    _16555 = _16545;
                                }
                                _16567 = _16555;
                                _16558 = true;
                                break;
                            }
                            else
                            {
                                _16567 = _16571;
                                _16558 = false;
                                break;
                            }
                        }
                        if (_16558)
                        {
                            _16566 = _16567;
                            break;
                        }
                        _16566 = 1.0;
                        break;
                    } while(false);
                    float _6682 = _16582 * _16566;
                    if (_6682 <= 0.0)
                    {
                        _17338 = _16566;
                        _17193 = _16433;
                        _17192 = _16432;
                        continue;
                    }
                    float3 _7187 = (_331._m29[_16431]._m1.xyz * _331._m29[_16431]._m1.w) * _331._m13;
                    float3 _7200 = powr(fast::max(mix(float3(dot(_7187, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7187, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17338 = _16566;
                    _17193 = _16433 + ((_7200 * _16539) * _6682);
                    _17192 = _16432 + (((_7200 * _6682) * _14976.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6636 + _3416), _16363)), _16362.w));
                }
                _16459 = _16363;
                _16455 = _14976;
                _16440 = _16432;
                _16435 = _16433;
                _16434 = _4471;
            }
            else
            {
                _16459 = _15563;
                _16455 = _15582;
                _16440 = float3(0.0);
                _16435 = float3(0.0);
                _16434 = float3(0.0);
            }
            float3 _16449;
            float3 _16450;
            float3 _16451;
            if (_4000 > 0.0)
            {
                float3 _4038 = float3(_4000);
                bool _7252;
                if (_3431)
                {
                    _7252 = (_1023._m7 & 120) == 0;
                }
                else
                {
                    _7252 = _3431;
                }
                float3 _7255 = fast::normalize(_3411._m1);
                float3 _16437;
                _16437 = float3(0.0);
                float3 _17194;
                for (int _16436 = 0; _16436 < _331._m27; _16437 = _17194, _16436++)
                {
                    float _7268 = dot(_331._m29[_16436]._m0.xyz, _7255);
                    float _16517;
                    if (_7252)
                    {
                        _16517 = fast::max(0.0, _7268);
                    }
                    else
                    {
                        _16517 = abs(_7268);
                    }
                    if (_16517 <= 0.0)
                    {
                        _17194 = _16437;
                        continue;
                    }
                    float _16519;
                    if (_331._m29[_16436]._m5 > 0.0)
                    {
                        _16519 = mix(1.0, _1634.sample(_1634Smplr, (((_3411._m0.xy + (_331._m41.xy * (_331._m41.z - _3411._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_16436]._m5 * fast::clamp(1.0 - ((_3411._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16519 = 1.0;
                    }
                    float _16532;
                    if (_16519 > 0.0)
                    {
                        float _16522;
                        do
                        {
                            int _7384 = _331._m29[_16436]._m3 - 1;
                            if (_7384 < 0)
                            {
                                _16522 = 1.0;
                                break;
                            }
                            float4 _7465 = _331._m29[_16436]._m7[_7384] * float4(_3411._m0 + (_7255 * _331._m29[_16436]._m2[_7384 / 4][spvSMod(_7384, 4)]), 1.0);
                            float _7468 = _7465.x * 0.5;
                            float _7469 = _7468 + 0.5;
                            float _7472 = _7465.y * 0.5;
                            float _7473 = 0.5 - _7472;
                            float _7475 = _7465.z;
                            float _7493 = fast::min(fast::min(_7469, _7473), fast::min(0.5 - _7468, _7472 + 0.5)) - ((float2(1.0) / float2(int3(_1749.get_width(), _1749.get_height(), _1749.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7493, 0.0) || _7493 < 0.0))
                            {
                                _16522 = 1.0;
                                break;
                            }
                            float4 _7420 = float4(_7469, _7473, float(_331._m29[_16436]._m4 + _7384), _7475);
                            float _7422 = _1749.sample_compare(_1749Smplr, _7420.xy, uint(rint(_7420.z)), _7475);
                            float _16521;
                            if (_331._m29[_16436]._m6 > 0.0)
                            {
                                _16521 = mix(1.0, _7422, fast::clamp(_7493 / _331._m29[_16436]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16521 = _7422;
                            }
                            _16522 = _16521;
                            break;
                        } while(false);
                        _16532 = _16519 * _16522;
                    }
                    else
                    {
                        _16532 = _16519;
                    }
                    float3 _7515 = (_331._m29[_16436]._m1.xyz * _331._m29[_16436]._m1.w) * _331._m13;
                    _17194 = _16437 + ((powr(fast::max(mix(float3(dot(_7515, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7515, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16517) * _16532);
                }
                _16451 = mix(_16434, _3411._m9, _4038);
                _16450 = mix(_16435, _3411._m10 + _16437, _4038);
                _16449 = _16440 * (1.0 - _4000);
            }
            else
            {
                _16451 = _16434;
                _16450 = _16435;
                _16449 = _16440;
            }
            float4 _3551 = out.m_3405;
            float3 _7549 = powr(fast::max((powr(fast::max(_3551.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16451 * (1.0 - (in.m_3279 * _331._m16))) + _16450)) + _16449, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3405.x = _7549.x;
            out.m_3405.y = _7549.y;
            out.m_3405.z = _7549.z;
            if (_1023._m31 > 0.0)
            {
                float3 _16502;
                do
                {
                    float _7577 = 1.0 - _4000;
                    if (_7577 <= 0.0)
                    {
                        _16502 = out.m_3405.xyz;
                        break;
                    }
                    float3x3 _7592 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz));
                    float3 _7599 = _7592 * reflect(-_3416, _16459);
                    float _7669 = _7599.z;
                    float _7695 = fast::max(dot(_7599, _331._m31.xyz), 0.0);
                    float _7699 = 1.0 - abs(_7669);
                    float _16499;
                    do
                    {
                        if (_331._m7.z <= 0.0)
                        {
                            _16499 = 0.0;
                            break;
                        }
                        float3 _7754 = fast::normalize(_7599);
                        float _7756 = _7754.z;
                        float _16498;
                        if (_7756 > 0.0)
                        {
                            float3 _7820 = -(_7592 * _331._m2[3].xyz);
                            float _7760 = _7820.z;
                            _16498 = fast::clamp((fast::max(_331._m35 - _7760, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_7760, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_7756 * _331._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16498 = 1.0;
                        }
                        _16499 = ((_331._m6.w * _331._m34) * (1.0 - smoothstep(0.0, _331._m7.z, _7756))) * mix(_16498, 1.0, _331._m36);
                        break;
                    } while(false);
                    float3 _16501;
                    _16501 = float3(0.0);
                    for (int _16500 = 0; _16500 < _331._m27; )
                    {
                        float3 _7884 = (_331._m29[_16500]._m1.xyz * _331._m29[_16500]._m1.w) * _331._m13;
                        _16501 += (powr(fast::max(mix(float3(dot(_7884, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7884, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_331._m29[_16500]._m0.z, 0.0));
                        _16500++;
                        continue;
                    }
                    float _7623 = 1.0 - fast::clamp(dot(_16459, _3416), 0.0, 1.0);
                    float _7626 = _7623 * _7623;
                    float3 _7630 = fast::min(_16455.xyz, float3(1.0));
                    float3 _7906 = fast::max(powr(fast::max(out.m_3405.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((_7630 + ((float3(1.0) - _7630) * ((_7626 * _7626) * _7623))) * mix(_16501 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_893.sample(_893Smplr, float3(-_7599.x, _7599.y, _7669), level(fast::clamp(7.0 - log2(_16455.w + 1.0), 0.0, 6.0))).xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_7695 * _7695) * _7695) * _7695) * _7699) * _7699) + (0.5 * powr(_7695, 64.0)))), _331._m6.xyz, float3(fast::max(_16499, _331._m6.w * _331._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7669)))) * _1023._m31) * _7577), float3(0.0));
                    _16502 = powr(_7906, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3405.x = _16502.x;
                out.m_3405.y = _16502.y;
                out.m_3405.z = _16502.z;
            }
            float4 _3581 = out.m_3405;
            float _7915 = _331._m6.w * _331._m34;
            float3 _7989 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz)) * _331._m2[3].xyz;
            float3 _7990 = -_7989;
            float _7942 = _7990.z;
            float _7946 = fast::min(_7942, _3411._m0.z);
            float _7950 = fast::max(_7942, _3411._m0.z);
            float _7953 = _7950 - _7946;
            float _16508;
            if (_7953 > 1.0)
            {
                _16508 = ((fast::min(_7950, _331._m35) - fast::min(_7946, _331._m35)) + (_331._m37 * (exp((-fast::max(fast::max(_7946, _331._m35) - _331._m35, 0.0)) / _331._m37) - exp((-fast::max(fast::max(_7950, _331._m35) - _331._m35, 0.0)) / _331._m37)))) / _7953;
            }
            else
            {
                _16508 = exp((-fast::max((0.5 * (_7946 + _7950)) - _331._m35, 0.0)) / _331._m37);
            }
            float3 _3594 = mix(_3581.xyz, _331._m6.xyz, float3(_7915 * smoothstep(_331._m7.x, fast::max(_331._m7.y, _331._m7.x + 1.0), _3421 * mix(_16508, 1.0, _331._m36))));
            out.m_3405.x = _3594.x;
            out.m_3405.y = _3594.y;
            out.m_3405.z = _3594.z;
            float _16513;
            do
            {
                if (_331._m6.w <= 0.0)
                {
                    _16513 = 0.0;
                    break;
                }
                float _16509;
                do
                {
                    if (_331._m28.y <= 0.0)
                    {
                        _16509 = 0.0;
                        break;
                    }
                    _16509 = smoothstep(_331._m28.x, fast::max(_331._m28.y, _331._m28.x + 1.0), distance(_7990, _3411._m0));
                    break;
                } while(false);
                float _16512;
                do
                {
                    if (_331._m7.w <= 0.0)
                    {
                        _16512 = 0.0;
                        break;
                    }
                    float _16511;
                    _16511 = 0.0;
                    for (int _16510 = 0; _16510 < 16; )
                    {
                        float2 _8157 = mix(_7990.xy, _3411._m0.xy, float2((float(_16510) + 0.5) * 0.0625));
                        float2 _8168 = fast::min(_8157 - _331._m8.xy, _331._m8.zw - _8157);
                        _16511 += (1.0 - smoothstep(0.0, _331._m7.w, fast::min(_8168.x, _8168.y)));
                        _16510++;
                        continue;
                    }
                    _16512 = 1.0 - exp(-(((_16511 * 0.375) * distance(_7990.xy, _3411._m0.xy)) / _331._m7.w));
                    break;
                } while(false);
                _16513 = _331._m6.w * fast::max(_16509, _16512);
                break;
            } while(false);
            if (_16513 > 0.0)
            {
                float4 _3610 = out.m_3405;
                float3 _8208 = fast::normalize(_3411._m0 + _7989);
                float4 _8242 = _893.sample(_893Smplr, float3(-_8208.x, _8208.yz));
                float _8265 = fast::max(dot(_8208, _331._m31.xyz), 0.0);
                float _8269 = 1.0 - abs(_8208.z);
                float _16515;
                do
                {
                    if (_331._m7.z <= 0.0)
                    {
                        _16515 = 0.0;
                        break;
                    }
                    float3 _8324 = fast::normalize(_8208);
                    float _8326 = _8324.z;
                    float _16514;
                    if (_8326 > 0.0)
                    {
                        _16514 = fast::clamp((fast::max(_331._m35 - _7942, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_7942, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_8326 * _331._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16514 = 1.0;
                    }
                    _16515 = (_7915 * (1.0 - smoothstep(0.0, _331._m7.z, _8326))) * mix(_16514, 1.0, _331._m36);
                    break;
                } while(false);
                float3 _3618 = mix(_3610.xyz, mix((_8242.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_8265 * _8265) * _8265) * _8265) * _8269) * _8269) + (0.5 * powr(_8265, 64.0)))), _331._m6.xyz, float3(fast::max(_16515, _331._m6.w * _331._m30.w))), float3(_16513));
                out.m_3405.x = _3618.x;
                out.m_3405.y = _3618.y;
                out.m_3405.z = _3618.z;
            }
        }
        else
        {
            float4 _15542;
            if ((_1023._m14 & 33554432) == 33554432)
            {
                float3 _8456 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz)) * _331._m2[3].xyz;
                float3 _8457 = -_8456;
                float3 _8412 = fast::normalize(_3411._m0 + _8456);
                float3 _8417 = faceforward(fast::normalize(_3411._m1), _8412, _3411._m1);
                float _8422 = fast::clamp(1.0 + dot(_8417, _8412), 0.0, 1.0);
                float3 _8425 = reflect(_8412, _8417);
                float4 _8473 = _893.sample(_893Smplr, float3(-_8425.x, _8425.yz));
                float _8496 = fast::max(dot(_8425, _331._m31.xyz), 0.0);
                float _8500 = 1.0 - abs(_8425.z);
                float _15541;
                do
                {
                    if (_331._m7.z <= 0.0)
                    {
                        _15541 = 0.0;
                        break;
                    }
                    float3 _8555 = fast::normalize(_8425);
                    float _8557 = _8555.z;
                    float _15540;
                    if (_8557 > 0.0)
                    {
                        float _8561 = _8457.z;
                        _15540 = fast::clamp((fast::max(_331._m35 - _8561, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_8561, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_8557 * _331._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15540 = 1.0;
                    }
                    _15541 = ((_331._m6.w * _331._m34) * (1.0 - smoothstep(0.0, _331._m7.z, _8557))) * mix(_15540, 1.0, _331._m36);
                    break;
                } while(false);
                float3 _8484 = mix((_8473.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_8496 * _8496) * _8496) * _8496) * _8500) * _8500) + (0.5 * powr(_8496, 64.0)))), _331._m6.xyz, float3(fast::max(_15541, _331._m6.w * _331._m30.w)));
                _15542 = float4(_8484, mix(0.07999999821186065673828125, 1.0, (((_8422 * _8422) * _8422) * _8422) * _8422)) * _3411._m8;
            }
            else
            {
                float4 _15539;
                do
                {
                    if ((_1023._m14 & 2048) == 2048)
                    {
                        _15539 = mix(_1160.sample(_1160Smplr, _3411._m6), _1164.sample(_1164Smplr, _3411._m6), float4(_1023._m21));
                        break;
                    }
                    _15539 = _1160.sample(_1160Smplr, _3411._m6);
                    break;
                } while(false);
                _15542 = _15539 * _3411._m8;
            }
            float4 _15545;
            if (_331._m26 == 2)
            {
                float3 _15543;
                do
                {
                    int3 _8719 = clamp(int3(floor(((_3411._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                    int _8746 = (((((_8719.z * int(_331._m5._m3.y)) + _8719.y) * int(_331._m5._m3.x)) + _8719.x) * 2) + 1;
                    if (_1368._m0[_8746] < 3)
                    {
                        _15543 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1368._m0[_8746] < 6)
                        {
                            _15543 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1368._m0[_8746] < 9)
                            {
                                _15543 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15543 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8668 = _15543 * (0.5 + dot(_15542.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15239 = _15542;
                _15239.x = _8668.x;
                _15239.y = _8668.y;
                _15239.z = _8668.z;
                _15545 = _15239;
            }
            else
            {
                _15545 = _15542;
            }
            out.m_3405 = _15545;
            if ((_1023._m14 & 65536) == 65536)
            {
                float _8783 = fast::clamp((_3421 - _331._m17) * 0.0078125, 0.0, 1.0);
                float3 _15719;
                float3 _15720;
                float3 _15725;
                if (_8783 < 1.0)
                {
                    float4 _15647;
                    float3 _15648;
                    if ((_1023._m14 & 131072) == 131072)
                    {
                        _15648 = fast::normalize(_3411._m3);
                        _15647 = float4(_15545.xyz, powr(1.0 + _1023._m11, 4.0));
                    }
                    else
                    {
                        float3 _8915 = float3(_3411._m6, 1.0);
                        float3 _8926 = float3(_1023._m9, _1023._m9, 1.0);
                        float3 _8951 = float3(_3411._m6, 2.0);
                        float4 _8952 = _998.sample(_998Smplr, _8951.xy, uint(rint(_8951.z)));
                        float3 _8957 = _8952.xyz * _1023._m10;
                        float4 _15245;
                        _15245.x = _8957.x;
                        _15245.y = _8957.y;
                        _15245.z = _8957.z;
                        float2 _8984;
                        _8984.x = _998.calculate_clamped_lod(_998Smplr, _3411._m6);
                        _8984.y = _998.calculate_unclamped_lod(_998Smplr, _3411._m6);
                        float _9006 = powr(1.0 + (_1023._m11 * _8952.w), 4.0);
                        _15648 = fast::normalize(float3x3(_3411._m4, _3411._m5, _3411._m3) * (((_998.sample(_998Smplr, _8915.xy, uint(rint(_8915.z))).xyz * 2.0) - float3(1.0)) * _8926));
                        _15647 = float4(_15245.xyz * powr((_9006 + 8.0) / (powr(1.0 + _1023._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9006 * fast::min(1.0 / (1.0 + (_9006 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _8915.xy, uint(rint(_8915.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8926), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9006 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _8915.xy, uint(rint(_8915.z)), level(fast::max(1.0, _8984.x))).xyz * 2.0) - float3(1.0)) * _8926), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9077 = powr(fast::max(_15647.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15260;
                    _15260.x = _9077.x;
                    _15260.y = _9077.y;
                    _15260.z = _9077.z;
                    float _9085 = fract(sin(dot(_3411._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8795 = sin(_9085);
                    float _8797 = cos(_9085);
                    float3 _9200 = fast::normalize(_3411._m1);
                    float _9221 = 0.5 * _9200.z;
                    float4 _9259 = _1457.sample(_1457Smplr, _3411._m7);
                    float4 _9266 = _1457.sample(_1457Smplr, _3411._m7);
                    float _9231 = fast::max(0.25, _9259.y) * (1.0 - (_9266.x * _331._m16));
                    float3 _15650;
                    _15650 = float3(0.0);
                    for (int _15649 = 0; _15649 < _331._m27; )
                    {
                        float3 _9319 = (_331._m29[_15649]._m1.xyz * _331._m29[_15649]._m1.w) * _331._m13;
                        _15650 += (powr(fast::max(mix(float3(dot(_9319, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9319, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_331._m29[_15649]._m0.z, 0.0));
                        _15649++;
                        continue;
                    }
                    float3 _9254 = (powr(fast::max((powr(float3(2.0) + _893.sample(_893Smplr, _9200, level(6.0)).xyz, float3(2.0)) * float3(_331._m12)) * _9231, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9221)) + (((_15650 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9231), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9221));
                    float3 _15662;
                    float3 _15665;
                    if (_331._m23 == 0)
                    {
                        int3 _9360 = clamp(int3(floor(((_3411._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                        int _9381 = ((((_9360.z * int(_331._m5._m3.y)) + _9360.y) * int(_331._m5._m3.x)) + _9360.x) * 2;
                        int _9387 = _9381 + 1;
                        float3 _15663;
                        float3 _15666;
                        _15666 = float3(0.0);
                        _15663 = float3(0.0);
                        float3 _16282;
                        float3 _16283;
                        for (int _15651 = 0; _15651 < _1368._m0[_9387]; _15666 = _16283, _15663 = _16282, _15651++)
                        {
                            int _9130 = _1368._m0[_9381] + _15651;
                            do
                            {
                                float3 _9424 = _2831._m1[_1385._m0[_9130]]._m0.xyz - _3411._m0;
                                float _9433 = fast::clamp(1.0 - (length(_9424) / _2831._m1[_1385._m0[_9130]]._m0.w), 0.0, 1.0);
                                if (_9433 <= 0.0)
                                {
                                    _16283 = _15666;
                                    _16282 = _15663;
                                    break;
                                }
                                float3 _9447 = fast::normalize(_331._m2 * float4(_9424, 0.0)).xyz;
                                float _9462 = dot(_9447, _15648);
                                float _16130;
                                if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m14 != 0))
                                {
                                    _16130 = abs(_9462);
                                }
                                else
                                {
                                    _16130 = fast::max(0.0, _9462);
                                }
                                if ((_9433 * _16130) <= 0.0)
                                {
                                    _16283 = _15666;
                                    _16282 = _15663;
                                    break;
                                }
                                float3 _9534 = (_2831._m1[_1385._m0[_9130]]._m1.xyz * _2831._m1[_1385._m0[_9130]]._m1.w) * _331._m13;
                                float3 _9547 = powr(fast::max(mix(float3(dot(_9534, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9534, float3(_331._m14)) * _9433, float3(0.0)), float3(2.2000000476837158203125));
                                float _16188;
                                do
                                {
                                    if (_2831._m1[_1385._m0[_9130]]._m2.x < 0.0)
                                    {
                                        _16188 = 1.0;
                                        break;
                                    }
                                    float2 _9610 = float2(int2(_2179.get_width(), _2179.get_height()));
                                    float2 _9617 = _2831._m1[_1385._m0[_9130]]._m2 / _9610;
                                    float3 _9627 = _3411._m0 - _2831._m1[_1385._m0[_9130]]._m0.xyz;
                                    float _9639 = ((_2831._m1[_1385._m0[_9130]]._m0.w * 3.0) * (length(_9627) / _2831._m1[_1385._m0[_9130]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9661 = (_3411._m0 + ((_3411._m1 * _9639) * (1.0 - fast::max(dot(_3411._m1, fast::normalize(-_9627)), 0.0)))) - _2831._m1[_1385._m0[_9130]]._m0.xyz;
                                    float _9667 = length(_9661) / _2831._m1[_1385._m0[_9130]]._m0.w;
                                    float3 _9798 = abs(_9661);
                                    float _9800 = _9798.x;
                                    float _9802 = _9798.y;
                                    bool _9803 = _9800 >= _9802;
                                    bool _9811;
                                    if (_9803)
                                    {
                                        _9811 = _9800 >= _9798.z;
                                    }
                                    else
                                    {
                                        _9811 = _9803;
                                    }
                                    int _16133;
                                    if (_9811)
                                    {
                                        _16133 = (_9661.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9837 = _9802 >= _9800;
                                        bool _9845;
                                        if (_9837)
                                        {
                                            _9845 = _9802 >= _9798.z;
                                        }
                                        else
                                        {
                                            _9845 = _9837;
                                        }
                                        int _16135;
                                        if (_9845)
                                        {
                                            _16135 = (_9661.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16135 = (_9661.z > 0.0) ? 4 : 5;
                                        }
                                        _16133 = _16135;
                                    }
                                    float3 _16138;
                                    float3 _16143;
                                    if (_16133 == 0)
                                    {
                                        _16143 = float3(0.0, -1.0, 0.0);
                                        _16138 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16139;
                                        float3 _16144;
                                        if (_16133 == 1)
                                        {
                                            _16144 = float3(0.0, -1.0, 0.0);
                                            _16139 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16140;
                                            float3 _16145;
                                            if (_16133 == 2)
                                            {
                                                _16145 = float3(0.0, 0.0, 1.0);
                                                _16140 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9909 = _16133 == 3;
                                                float3 _16141;
                                                if (_9909)
                                                {
                                                    _16141 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16141 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16133 == 4));
                                                }
                                                _16145 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9909));
                                                _16140 = _16141;
                                            }
                                            _16144 = _16145;
                                            _16139 = _16140;
                                        }
                                        _16143 = _16144;
                                        _16138 = _16139;
                                    }
                                    float2 _9679 = float2(0.5) / _9610;
                                    float2 _9682 = _9617 + _9679;
                                    float2 _9688 = (_9617 + float2(0.03125)) - _9679;
                                    float _9695 = _9433 * fast::clamp(1.0 - (_3421 * 0.00048828125), 0.0, 1.0);
                                    int _16148;
                                    if (_9695 > 0.300000011920928955078125)
                                    {
                                        _16148 = 1;
                                    }
                                    else
                                    {
                                        _16148 = (_9695 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9708 = max(1, (_331._m18 / _16148));
                                    float _16150;
                                    _16150 = 0.0;
                                    float _9782;
                                    for (int _16149 = 0; _16149 < _9708; _16150 = _9782, _16149++)
                                    {
                                        float3 _9754 = _9661 + (((_16138 * ((_8797 * _2446[_16149].x) - (_8795 * _2446[_16149].y))) - (_16143 * ((_8795 * _2446[_16149].x) + (_8797 * _2446[_16149].y)))) * _9639);
                                        float3 _9926 = abs(_9754);
                                        float _9928 = _9926.x;
                                        float _9930 = _9926.y;
                                        bool _9931 = _9928 >= _9930;
                                        bool _9939;
                                        if (_9931)
                                        {
                                            _9939 = _9928 >= _9926.z;
                                        }
                                        else
                                        {
                                            _9939 = _9931;
                                        }
                                        float _16151;
                                        float _16156;
                                        float _16161;
                                        int _16166;
                                        if (_9939)
                                        {
                                            bool _9945 = _9754.x > 0.0;
                                            float _16152;
                                            if (_9945)
                                            {
                                                _16152 = -_9754.z;
                                            }
                                            else
                                            {
                                                _16152 = _9754.z;
                                            }
                                            _16166 = _9945 ? 0 : 1;
                                            _16161 = _9928;
                                            _16156 = -_9754.y;
                                            _16151 = _16152;
                                        }
                                        else
                                        {
                                            bool _9965 = _9930 >= _9928;
                                            bool _9973;
                                            if (_9965)
                                            {
                                                _9973 = _9930 >= _9926.z;
                                            }
                                            else
                                            {
                                                _9973 = _9965;
                                            }
                                            float _16153;
                                            float _16158;
                                            float _16163;
                                            int _16168;
                                            if (_9973)
                                            {
                                                bool _9979 = _9754.y > 0.0;
                                                float _16159;
                                                if (_9979)
                                                {
                                                    _16159 = _9754.z;
                                                }
                                                else
                                                {
                                                    _16159 = -_9754.z;
                                                }
                                                _16168 = _9979 ? 2 : 3;
                                                _16163 = _9930;
                                                _16158 = _16159;
                                                _16153 = _9754.x;
                                            }
                                            else
                                            {
                                                bool _9997 = _9754.z > 0.0;
                                                float _16155;
                                                if (_9997)
                                                {
                                                    _16155 = _9754.x;
                                                }
                                                else
                                                {
                                                    _16155 = -_9754.x;
                                                }
                                                _16168 = _9997 ? 4 : 5;
                                                _16163 = _9926.z;
                                                _16158 = -_9754.y;
                                                _16153 = _16155;
                                            }
                                            _16166 = _16168;
                                            _16161 = _16163;
                                            _16156 = _16158;
                                            _16151 = _16153;
                                        }
                                        float2 _10022 = (float2(_16151, _16156) / float2(2.0 * _16161)) + float2(0.5);
                                        _10022.y = 1.0 - _10022.y;
                                        float3 _9778 = float3(fast::clamp(_9617 + (_10022 * float2(0.03125)), _9682, _9688), _9667);
                                        float _16171;
                                        do
                                        {
                                            if (_16166 == 0)
                                            {
                                                _16171 = _2179.sample_compare(_2179Smplr, _9778.xy, _9667);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16166 == 1)
                                                {
                                                    _16171 = _2190.sample_compare(_2190Smplr, _9778.xy, _9667);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16166 == 2)
                                                    {
                                                        _16171 = _2201.sample_compare(_2201Smplr, _9778.xy, _9667);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16166 == 3)
                                                        {
                                                            _16171 = _2212.sample_compare(_2212Smplr, _9778.xy, _9667);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16166 == 4)
                                                            {
                                                                _16171 = _2223.sample_compare(_2223Smplr, _9778.xy, _9667);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16171 = _2230.sample_compare(_2230Smplr, _9778.xy, _9667);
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
                                        _9782 = _16150 + _16171;
                                    }
                                    _16188 = _16150 / float(_9708);
                                    break;
                                } while(false);
                                if (_16188 <= 0.0)
                                {
                                    _16283 = _15666;
                                    _16282 = _15663;
                                    break;
                                }
                                _16283 = _15666 + ((_9547 * _16130) * _16188);
                                _16282 = _15663 + (((_9547 * _16188) * _15260.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9447 + _3416), _15648)), _15647.w));
                                break;
                            } while(false);
                        }
                        _15665 = _15666;
                        _15662 = _15663;
                    }
                    else
                    {
                        _15665 = float3(0.0);
                        _15662 = float3(0.0);
                    }
                    float3 _15661;
                    float3 _15664;
                    _15664 = _15665;
                    _15661 = _15662;
                    spvUnsafeArray<uint4, 4> _9098;
                    float3 _17014;
                    float3 _17015;
                    for (int _15652 = 0; _15652 < _2861._m0; _15664 = _17015, _15661 = _17014, _15652++)
                    {
                        _9098[0] = _2868._m0[0u];
                        _9098[1] = _2868._m0[1u];
                        _9098[2] = _2868._m0[2u];
                        _9098[3] = _2868._m0[3u];
                        if ((_9098[_15652 >> 7][(_15652 >> 5) & 3] & (1u << uint(_15652 & 31))) != 0u)
                        {
                            float3 _16102;
                            float3 _16103;
                            do
                            {
                                float3 _10148 = _2861._m1[_15652]._m0.xyz - _3411._m0;
                                float _10157 = fast::clamp(1.0 - (length(_10148) / _2861._m1[_15652]._m0.w), 0.0, 1.0);
                                if (_10157 <= 0.0)
                                {
                                    _16103 = _15664;
                                    _16102 = _15661;
                                    break;
                                }
                                float3 _10171 = fast::normalize(_331._m2 * float4(_10148, 0.0)).xyz;
                                float _10186 = dot(_10171, _15648);
                                float _15950;
                                if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m14 != 0))
                                {
                                    _15950 = abs(_10186);
                                }
                                else
                                {
                                    _15950 = fast::max(0.0, _10186);
                                }
                                if ((_10157 * _15950) <= 0.0)
                                {
                                    _16103 = _15664;
                                    _16102 = _15661;
                                    break;
                                }
                                float3 _10258 = (_2861._m1[_15652]._m1.xyz * _2861._m1[_15652]._m1.w) * _331._m13;
                                float3 _10271 = powr(fast::max(mix(float3(dot(_10258, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10258, float3(_331._m14)) * _10157, float3(0.0)), float3(2.2000000476837158203125));
                                float _16008;
                                do
                                {
                                    if (_2861._m1[_15652]._m2.x < 0.0)
                                    {
                                        _16008 = 1.0;
                                        break;
                                    }
                                    float2 _10334 = float2(int2(_2179.get_width(), _2179.get_height()));
                                    float2 _10341 = _2861._m1[_15652]._m2 / _10334;
                                    float3 _10351 = _3411._m0 - _2861._m1[_15652]._m0.xyz;
                                    float _10363 = ((_2861._m1[_15652]._m0.w * 3.0) * (length(_10351) / _2861._m1[_15652]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10385 = (_3411._m0 + ((_3411._m1 * _10363) * (1.0 - fast::max(dot(_3411._m1, fast::normalize(-_10351)), 0.0)))) - _2861._m1[_15652]._m0.xyz;
                                    float _10391 = length(_10385) / _2861._m1[_15652]._m0.w;
                                    float3 _10522 = abs(_10385);
                                    float _10524 = _10522.x;
                                    float _10526 = _10522.y;
                                    bool _10527 = _10524 >= _10526;
                                    bool _10535;
                                    if (_10527)
                                    {
                                        _10535 = _10524 >= _10522.z;
                                    }
                                    else
                                    {
                                        _10535 = _10527;
                                    }
                                    int _15953;
                                    if (_10535)
                                    {
                                        _15953 = (_10385.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10561 = _10526 >= _10524;
                                        bool _10569;
                                        if (_10561)
                                        {
                                            _10569 = _10526 >= _10522.z;
                                        }
                                        else
                                        {
                                            _10569 = _10561;
                                        }
                                        int _15955;
                                        if (_10569)
                                        {
                                            _15955 = (_10385.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15955 = (_10385.z > 0.0) ? 4 : 5;
                                        }
                                        _15953 = _15955;
                                    }
                                    float3 _15958;
                                    float3 _15963;
                                    if (_15953 == 0)
                                    {
                                        _15963 = float3(0.0, -1.0, 0.0);
                                        _15958 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15959;
                                        float3 _15964;
                                        if (_15953 == 1)
                                        {
                                            _15964 = float3(0.0, -1.0, 0.0);
                                            _15959 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15960;
                                            float3 _15965;
                                            if (_15953 == 2)
                                            {
                                                _15965 = float3(0.0, 0.0, 1.0);
                                                _15960 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10633 = _15953 == 3;
                                                float3 _15961;
                                                if (_10633)
                                                {
                                                    _15961 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15961 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15953 == 4));
                                                }
                                                _15965 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10633));
                                                _15960 = _15961;
                                            }
                                            _15964 = _15965;
                                            _15959 = _15960;
                                        }
                                        _15963 = _15964;
                                        _15958 = _15959;
                                    }
                                    float2 _10403 = float2(0.5) / _10334;
                                    float2 _10406 = _10341 + _10403;
                                    float2 _10412 = (_10341 + float2(0.03125)) - _10403;
                                    float _10419 = _10157 * fast::clamp(1.0 - (_3421 * 0.00048828125), 0.0, 1.0);
                                    int _15968;
                                    if (_10419 > 0.300000011920928955078125)
                                    {
                                        _15968 = 1;
                                    }
                                    else
                                    {
                                        _15968 = (_10419 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10432 = max(1, (_331._m18 / _15968));
                                    float _15970;
                                    _15970 = 0.0;
                                    float _10506;
                                    for (int _15969 = 0; _15969 < _10432; _15970 = _10506, _15969++)
                                    {
                                        float3 _10478 = _10385 + (((_15958 * ((_8797 * _2446[_15969].x) - (_8795 * _2446[_15969].y))) - (_15963 * ((_8795 * _2446[_15969].x) + (_8797 * _2446[_15969].y)))) * _10363);
                                        float3 _10650 = abs(_10478);
                                        float _10652 = _10650.x;
                                        float _10654 = _10650.y;
                                        bool _10655 = _10652 >= _10654;
                                        bool _10663;
                                        if (_10655)
                                        {
                                            _10663 = _10652 >= _10650.z;
                                        }
                                        else
                                        {
                                            _10663 = _10655;
                                        }
                                        float _15971;
                                        float _15976;
                                        float _15981;
                                        int _15986;
                                        if (_10663)
                                        {
                                            bool _10669 = _10478.x > 0.0;
                                            float _15972;
                                            if (_10669)
                                            {
                                                _15972 = -_10478.z;
                                            }
                                            else
                                            {
                                                _15972 = _10478.z;
                                            }
                                            _15986 = _10669 ? 0 : 1;
                                            _15981 = _10652;
                                            _15976 = -_10478.y;
                                            _15971 = _15972;
                                        }
                                        else
                                        {
                                            bool _10689 = _10654 >= _10652;
                                            bool _10697;
                                            if (_10689)
                                            {
                                                _10697 = _10654 >= _10650.z;
                                            }
                                            else
                                            {
                                                _10697 = _10689;
                                            }
                                            float _15973;
                                            float _15978;
                                            float _15983;
                                            int _15988;
                                            if (_10697)
                                            {
                                                bool _10703 = _10478.y > 0.0;
                                                float _15979;
                                                if (_10703)
                                                {
                                                    _15979 = _10478.z;
                                                }
                                                else
                                                {
                                                    _15979 = -_10478.z;
                                                }
                                                _15988 = _10703 ? 2 : 3;
                                                _15983 = _10654;
                                                _15978 = _15979;
                                                _15973 = _10478.x;
                                            }
                                            else
                                            {
                                                bool _10721 = _10478.z > 0.0;
                                                float _15975;
                                                if (_10721)
                                                {
                                                    _15975 = _10478.x;
                                                }
                                                else
                                                {
                                                    _15975 = -_10478.x;
                                                }
                                                _15988 = _10721 ? 4 : 5;
                                                _15983 = _10650.z;
                                                _15978 = -_10478.y;
                                                _15973 = _15975;
                                            }
                                            _15986 = _15988;
                                            _15981 = _15983;
                                            _15976 = _15978;
                                            _15971 = _15973;
                                        }
                                        float2 _10746 = (float2(_15971, _15976) / float2(2.0 * _15981)) + float2(0.5);
                                        _10746.y = 1.0 - _10746.y;
                                        float3 _10502 = float3(fast::clamp(_10341 + (_10746 * float2(0.03125)), _10406, _10412), _10391);
                                        float _15991;
                                        do
                                        {
                                            if (_15986 == 0)
                                            {
                                                _15991 = _2179.sample_compare(_2179Smplr, _10502.xy, _10391);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15986 == 1)
                                                {
                                                    _15991 = _2190.sample_compare(_2190Smplr, _10502.xy, _10391);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15986 == 2)
                                                    {
                                                        _15991 = _2201.sample_compare(_2201Smplr, _10502.xy, _10391);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15986 == 3)
                                                        {
                                                            _15991 = _2212.sample_compare(_2212Smplr, _10502.xy, _10391);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15986 == 4)
                                                            {
                                                                _15991 = _2223.sample_compare(_2223Smplr, _10502.xy, _10391);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15991 = _2230.sample_compare(_2230Smplr, _10502.xy, _10391);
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
                                        _10506 = _15970 + _15991;
                                    }
                                    _16008 = _15970 / float(_10432);
                                    break;
                                } while(false);
                                if (_16008 <= 0.0)
                                {
                                    _16103 = _15664;
                                    _16102 = _15661;
                                    break;
                                }
                                _16103 = _15664 + ((_10271 * _15950) * _16008);
                                _16102 = _15661 + (((_10271 * _16008) * _15260.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10171 + _3416), _15648)), _15647.w));
                                break;
                            } while(false);
                            _17015 = _16103;
                            _17014 = _16102;
                        }
                        else
                        {
                            _17015 = _15664;
                            _17014 = _15661;
                        }
                    }
                    float3 _15715;
                    do
                    {
                        float4 _10922 = _1442.sample(_1442Smplr, _3411._m7);
                        float3 _10930 = ((_10922.xyz * 2.0) - float3(1.0)) * _331._m15;
                        float _10848 = length(_10930);
                        if (_10848 == 0.0)
                        {
                            _15715 = _15664;
                            break;
                        }
                        float _10874 = _10848 * ((dot(_3411._m3, fast::normalize(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz) * _10930)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10874 == 0.0)
                        {
                            _15715 = _15664;
                            break;
                        }
                        float3 _10890 = (_3411._m0 * 0.0500000007450580596923828125) + float3(float(_331._m11) * 0.0005000000237487256526947021484375);
                        float3 _10945 = floor(_10890);
                        float3 _10948 = _10890 - _10945;
                        float3 _10956 = (_10948 * _10948) * (float3(3.0) - (_10948 * 2.0));
                        float3 _11030 = fract(_10945 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11039 = _11030 + float3(dot(_11030, _11030.yxz + float3(19.1900005340576171875)));
                        float _11041 = _11039.x;
                        float _11043 = _11039.y;
                        float _11046 = _11039.z;
                        float3 _11073 = fract((_10945 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11082 = _11073 + float3(dot(_11073, _11073.yxz + float3(19.1900005340576171875)));
                        float _11084 = _11082.x;
                        float _11086 = _11082.y;
                        float _11089 = _11082.z;
                        float _10970 = _10956.x;
                        float3 _11116 = fract((_10945 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11125 = _11116 + float3(dot(_11116, _11116.yxz + float3(19.1900005340576171875)));
                        float _11127 = _11125.x;
                        float _11129 = _11125.y;
                        float _11132 = _11125.z;
                        float3 _11159 = fract((_10945 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11168 = _11159 + float3(dot(_11159, _11159.yxz + float3(19.1900005340576171875)));
                        float _11170 = _11168.x;
                        float _11172 = _11168.y;
                        float _11175 = _11168.z;
                        float _10988 = _10956.z;
                        float3 _11202 = fract((_10945 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11211 = _11202 + float3(dot(_11202, _11202.yxz + float3(19.1900005340576171875)));
                        float _11213 = _11211.x;
                        float _11215 = _11211.y;
                        float _11218 = _11211.z;
                        float3 _11245 = fract((_10945 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11254 = _11245 + float3(dot(_11245, _11245.yxz + float3(19.1900005340576171875)));
                        float _11256 = _11254.x;
                        float _11258 = _11254.y;
                        float _11261 = _11254.z;
                        float3 _11288 = fract((_10945 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11297 = _11288 + float3(dot(_11288, _11288.yxz + float3(19.1900005340576171875)));
                        float _11299 = _11297.x;
                        float _11301 = _11297.y;
                        float _11304 = _11297.z;
                        float3 _11331 = fract((_10945 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11340 = _11331 + float3(dot(_11331, _11331.yxz + float3(19.1900005340576171875)));
                        float _11342 = _11340.x;
                        float _11344 = _11340.y;
                        float _11347 = _11340.z;
                        float _11025 = mix(mix(mix(dot(_10948, float3(-1.0) + (fract(float3((_11041 + _11043) * _11046, (_11041 + _11046) * _11043, (_11043 + _11046) * _11041)) * 2.0)), dot(_10948 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11084 + _11086) * _11089, (_11084 + _11089) * _11086, (_11086 + _11089) * _11084)) * 2.0)), _10970), mix(dot(_10948 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11127 + _11129) * _11132, (_11127 + _11132) * _11129, (_11129 + _11132) * _11127)) * 2.0)), dot(_10948 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11170 + _11172) * _11175, (_11170 + _11175) * _11172, (_11172 + _11175) * _11170)) * 2.0)), _10970), _10988), mix(mix(dot(_10948 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11213 + _11215) * _11218, (_11213 + _11218) * _11215, (_11215 + _11218) * _11213)) * 2.0)), dot(_10948 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11256 + _11258) * _11261, (_11256 + _11261) * _11258, (_11258 + _11261) * _11256)) * 2.0)), _10970), mix(dot(_10948 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11299 + _11301) * _11304, (_11299 + _11304) * _11301, (_11301 + _11304) * _11299)) * 2.0)), dot(_10948 - float3(1.0), float3(-1.0) + (fract(float3((_11342 + _11344) * _11347, (_11342 + _11347) * _11344, (_11344 + _11347) * _11342)) * 2.0)), _10970), _10988), _10956.y);
                        _15715 = _15664 + fast::max(float3(0.0), ((_9254 + _15664) * _10874) * fast::clamp(powr(1.019999980926513671875 - abs(_11025), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11392 = (_1023._m7 & 112) != int(0u);
                    bool _11396 = (_1023._m7 & 8) != int(0u);
                    bool _11399 = _1023._m14 != 0;
                    float3 _15717;
                    float3 _15718;
                    _15718 = _15715;
                    _15717 = _15661;
                    float3 _17028;
                    float3 _17029;
                    float _17174;
                    float _15865;
                    for (int _15716 = 0; _15716 < _331._m27; _15865 = _17174, _15718 = _17029, _15717 = _17028, _15716++)
                    {
                        float3 _11419 = fast::normalize(_331._m2 * float4(_331._m29[_15716]._m0.xyz, 0.0)).xyz;
                        float _11423 = dot(_11419, _15648);
                        float _15833;
                        if ((_11392 || _11396) || _11399)
                        {
                            _15833 = abs(_11423);
                        }
                        else
                        {
                            _15833 = fast::max(0.0, _11423);
                        }
                        if (_15833 <= 0.0)
                        {
                            _17174 = _15865;
                            _17029 = _15718;
                            _17028 = _15717;
                            continue;
                        }
                        float _15879;
                        if (_331._m29[_15716]._m5 > 0.0)
                        {
                            float _11538 = mix(1.0, _1634.sample(_1634Smplr, (((_3411._m0.xy + (_331._m41.xy * (_331._m41.z - _3411._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_15716]._m5 * fast::clamp(1.0 - ((_3411._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                            if (_11538 <= 0.0)
                            {
                                _17174 = _15865;
                                _17029 = _15718;
                                _17028 = _15717;
                                continue;
                            }
                            _15879 = _11538;
                        }
                        else
                        {
                            _15879 = 1.0;
                        }
                        float _15860;
                        do
                        {
                            if (_331._m29[_15716]._m3 == 0)
                            {
                                _15860 = 1.0;
                                break;
                            }
                            float2 _11590 = float2(1.0) / float2(int3(_1749.get_width(), _1749.get_height(), _1749.get_array_size()).xy);
                            bool _15852;
                            float _15861;
                            int _15836 = 0;
                            for (;;)
                            {
                                if (_15836 < _331._m29[_15716]._m3)
                                {
                                    int _11673 = _15836 / 4;
                                    int _11675 = spvSMod(_15836, 4);
                                    float4 _11691 = _331._m29[_15716]._m7[_15836] * float4(_3411._m0 + (_9200 * _331._m29[_15716]._m2[_11673][_11675]), 1.0);
                                    float _11694 = _11691.x * 0.5;
                                    float _11695 = _11694 + 0.5;
                                    float _11698 = _11691.y * 0.5;
                                    float _11699 = 0.5 - _11698;
                                    float _11701 = _11691.z;
                                    float3 _11702 = float3(_11695, _11699, _11701);
                                    float _11718 = _11590.x * 2.0;
                                    float _11719 = fast::min(fast::min(_11695, _11699), fast::min(0.5 - _11694, _11698 + 0.5)) - _11718;
                                    if ((isunordered(_11719, 0.0) || _11719 < 0.0))
                                    {
                                        _15836++;
                                        continue;
                                    }
                                    float _11767 = float(_331._m29[_15716]._m4 + _15836);
                                    int _15837;
                                    float _15838;
                                    _15838 = 0.0;
                                    _15837 = -1;
                                    float _15859;
                                    for (; _15837 <= 1; _15838 = _15859, _15837++)
                                    {
                                        _15859 = _15838;
                                        for (int _15857 = -1; _15857 <= 1; )
                                        {
                                            float4 _11794 = float4(_11702.xy + (float2(float(_15837), float(_15857)) * _11590), _11767, _11701);
                                            _15859 += _1749.sample_compare(_1749Smplr, _11794.xy, uint(rint(_11794.z)), _11701);
                                            _15857++;
                                            continue;
                                        }
                                    }
                                    float _11808 = _15838 * 0.111111111938953399658203125;
                                    int _11739 = _15836 + 1;
                                    bool _11745 = _331._m29[_15716]._m6 > 0.0;
                                    float _15839;
                                    if ((_11739 == _331._m29[_15716]._m3) && _11745)
                                    {
                                        _15839 = mix(1.0, _11808, fast::clamp(_11719 / _331._m29[_15716]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15839 = _11808;
                                    }
                                    float _11615 = _11719 * 10.0;
                                    bool _11617 = _11615 < 1.0;
                                    bool _11624;
                                    if (_11617)
                                    {
                                        _11624 = _11739 < _331._m29[_15716]._m3;
                                    }
                                    else
                                    {
                                        _11624 = _11617;
                                    }
                                    float _15849;
                                    if (_11624)
                                    {
                                        float4 _11833 = _331._m29[_15716]._m7[_11739] * float4(_3411._m0 + (_9200 * _331._m29[_15716]._m2[_11739 / 4][spvSMod(_11739, 4)]), 1.0);
                                        float _11836 = _11833.x * 0.5;
                                        float _11837 = _11836 + 0.5;
                                        float _11840 = _11833.y * 0.5;
                                        float _11841 = 0.5 - _11840;
                                        float _11843 = _11833.z;
                                        float3 _11844 = float3(_11837, _11841, _11843);
                                        float _11861 = fast::min(fast::min(_11837, _11841), fast::min(0.5 - _11836, _11840 + 0.5)) - _11718;
                                        float _15850;
                                        if (_11861 >= 0.0)
                                        {
                                            float _11909 = float(_331._m29[_15716]._m4 + _11739);
                                            int _15844;
                                            float _15845;
                                            _15845 = 0.0;
                                            _15844 = -1;
                                            float _15856;
                                            for (; _15844 <= 1; _15845 = _15856, _15844++)
                                            {
                                                _15856 = _15845;
                                                for (int _15854 = -1; _15854 <= 1; )
                                                {
                                                    float4 _11936 = float4(_11844.xy + (float2(float(_15844), float(_15854)) * _11590), _11909, _11843);
                                                    _15856 += _1749.sample_compare(_1749Smplr, _11936.xy, uint(rint(_11936.z)), _11843);
                                                    _15854++;
                                                    continue;
                                                }
                                            }
                                            float _11950 = _15845 * 0.111111111938953399658203125;
                                            float _15846;
                                            if (((_15836 + 2) == _331._m29[_15716]._m3) && _11745)
                                            {
                                                _15846 = mix(1.0, _11950, fast::clamp(_11861 / _331._m29[_15716]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15846 = _11950;
                                            }
                                            _15850 = mix(_15846, _15839, _11615);
                                        }
                                        else
                                        {
                                            float _15851;
                                            if (_11745)
                                            {
                                                _15851 = mix(1.0, _15839, _11615);
                                            }
                                            else
                                            {
                                                _15851 = _15839;
                                            }
                                            _15850 = _15851;
                                        }
                                        _15849 = _15850;
                                    }
                                    else
                                    {
                                        _15849 = _15839;
                                    }
                                    _15861 = _15849;
                                    _15852 = true;
                                    break;
                                }
                                else
                                {
                                    _15861 = _15865;
                                    _15852 = false;
                                    break;
                                }
                            }
                            if (_15852)
                            {
                                _15860 = _15861;
                                break;
                            }
                            _15860 = 1.0;
                            break;
                        } while(false);
                        float _11465 = _15879 * _15860;
                        if (_11465 <= 0.0)
                        {
                            _17174 = _15860;
                            _17029 = _15718;
                            _17028 = _15717;
                            continue;
                        }
                        float3 _11970 = (_331._m29[_15716]._m1.xyz * _331._m29[_15716]._m1.w) * _331._m13;
                        float3 _11983 = powr(fast::max(mix(float3(dot(_11970, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11970, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17174 = _15860;
                        _17029 = _15718 + ((_11983 * _15833) * _11465);
                        _17028 = _15717 + (((_11983 * _11465) * _15260.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11419 + _3416), _15648)), _15647.w));
                    }
                    _15725 = _15717;
                    _15720 = _15718;
                    _15719 = _9254;
                }
                else
                {
                    _15725 = float3(0.0);
                    _15720 = float3(0.0);
                    _15719 = float3(0.0);
                }
                float3 _15734;
                float3 _15735;
                float3 _15736;
                if (_8783 > 0.0)
                {
                    float3 _8821 = float3(_8783);
                    bool _12035;
                    if (_3431)
                    {
                        _12035 = (_1023._m7 & 120) == 0;
                    }
                    else
                    {
                        _12035 = _3431;
                    }
                    float3 _12038 = fast::normalize(_3411._m1);
                    float3 _15722;
                    _15722 = float3(0.0);
                    float3 _17030;
                    for (int _15721 = 0; _15721 < _331._m27; _15722 = _17030, _15721++)
                    {
                        float _12051 = dot(_331._m29[_15721]._m0.xyz, _12038);
                        float _15811;
                        if (_12035)
                        {
                            _15811 = fast::max(0.0, _12051);
                        }
                        else
                        {
                            _15811 = abs(_12051);
                        }
                        if (_15811 <= 0.0)
                        {
                            _17030 = _15722;
                            continue;
                        }
                        float _15813;
                        if (_331._m29[_15721]._m5 > 0.0)
                        {
                            _15813 = mix(1.0, _1634.sample(_1634Smplr, (((_3411._m0.xy + (_331._m41.xy * (_331._m41.z - _3411._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_15721]._m5 * fast::clamp(1.0 - ((_3411._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15813 = 1.0;
                        }
                        float _15826;
                        if (_15813 > 0.0)
                        {
                            float _15816;
                            do
                            {
                                int _12167 = _331._m29[_15721]._m3 - 1;
                                if (_12167 < 0)
                                {
                                    _15816 = 1.0;
                                    break;
                                }
                                float4 _12248 = _331._m29[_15721]._m7[_12167] * float4(_3411._m0 + (_12038 * _331._m29[_15721]._m2[_12167 / 4][spvSMod(_12167, 4)]), 1.0);
                                float _12251 = _12248.x * 0.5;
                                float _12252 = _12251 + 0.5;
                                float _12255 = _12248.y * 0.5;
                                float _12256 = 0.5 - _12255;
                                float _12258 = _12248.z;
                                float _12276 = fast::min(fast::min(_12252, _12256), fast::min(0.5 - _12251, _12255 + 0.5)) - ((float2(1.0) / float2(int3(_1749.get_width(), _1749.get_height(), _1749.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12276, 0.0) || _12276 < 0.0))
                                {
                                    _15816 = 1.0;
                                    break;
                                }
                                float4 _12203 = float4(_12252, _12256, float(_331._m29[_15721]._m4 + _12167), _12258);
                                float _12205 = _1749.sample_compare(_1749Smplr, _12203.xy, uint(rint(_12203.z)), _12258);
                                float _15815;
                                if (_331._m29[_15721]._m6 > 0.0)
                                {
                                    _15815 = mix(1.0, _12205, fast::clamp(_12276 / _331._m29[_15721]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15815 = _12205;
                                }
                                _15816 = _15815;
                                break;
                            } while(false);
                            _15826 = _15813 * _15816;
                        }
                        else
                        {
                            _15826 = _15813;
                        }
                        float3 _12298 = (_331._m29[_15721]._m1.xyz * _331._m29[_15721]._m1.w) * _331._m13;
                        _17030 = _15722 + ((powr(fast::max(mix(float3(dot(_12298, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12298, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15811) * _15826);
                    }
                    _15736 = mix(_15719, _3411._m9, _8821);
                    _15735 = mix(_15720, _3411._m10 + _15722, _8821);
                    _15734 = _15725 * (1.0 - _8783);
                }
                else
                {
                    _15736 = _15719;
                    _15735 = _15720;
                    _15734 = _15725;
                }
                float4 _3704 = out.m_3405;
                float3 _12332 = powr(fast::max((powr(fast::max(_3704.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15736 * (1.0 - (in.m_3279 * _331._m16))) + _15735, float3(_1023._m19))) + (_15734 * _1023._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3405.x = _12332.x;
                out.m_3405.y = _12332.y;
                out.m_3405.z = _12332.z;
            }
            if ((_1023._m14 & 262144) == 262144)
            {
                float4 _3730 = out.m_3405;
                float3 _3732 = _3730.xyz + (_15545.xyz * _1023._m20);
                out.m_3405.x = _3732.x;
                out.m_3405.y = _3732.y;
                out.m_3405.z = _3732.z;
            }
            float4 _3740 = out.m_3405;
            float4 _15809;
            do
            {
                float _12460 = _331._m6.w * _331._m34;
                float3 _12534 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz)) * _331._m2[3].xyz;
                float3 _12535 = -_12534;
                float _12487 = _12535.z;
                float _12491 = fast::min(_12487, _3411._m0.z);
                float _12495 = fast::max(_12487, _3411._m0.z);
                float _12498 = _12495 - _12491;
                float _15786;
                if (_12498 > 1.0)
                {
                    _15786 = ((fast::min(_12495, _331._m35) - fast::min(_12491, _331._m35)) + (_331._m37 * (exp((-fast::max(fast::max(_12491, _331._m35) - _331._m35, 0.0)) / _331._m37) - exp((-fast::max(fast::max(_12495, _331._m35) - _331._m35, 0.0)) / _331._m37)))) / _12498;
                }
                else
                {
                    _15786 = exp((-fast::max((0.5 * (_12491 + _12495)) - _331._m35, 0.0)) / _331._m37);
                }
                float _12474 = _12460 * smoothstep(_331._m7.x, fast::max(_331._m7.y, _331._m7.x + 1.0), _3421 * mix(_15786, 1.0, _331._m36));
                float _15791;
                do
                {
                    if (_331._m6.w <= 0.0)
                    {
                        _15791 = 0.0;
                        break;
                    }
                    float _15787;
                    do
                    {
                        if (_331._m28.y <= 0.0)
                        {
                            _15787 = 0.0;
                            break;
                        }
                        _15787 = smoothstep(_331._m28.x, fast::max(_331._m28.y, _331._m28.x + 1.0), distance(_12535, _3411._m0));
                        break;
                    } while(false);
                    float _15790;
                    do
                    {
                        if (_331._m7.w <= 0.0)
                        {
                            _15790 = 0.0;
                            break;
                        }
                        float _15789;
                        _15789 = 0.0;
                        for (int _15788 = 0; _15788 < 16; )
                        {
                            float2 _12702 = mix(_12535.xy, _3411._m0.xy, float2((float(_15788) + 0.5) * 0.0625));
                            float2 _12713 = fast::min(_12702 - _331._m8.xy, _331._m8.zw - _12702);
                            _15789 += (1.0 - smoothstep(0.0, _331._m7.w, fast::min(_12713.x, _12713.y)));
                            _15788++;
                            continue;
                        }
                        _15790 = 1.0 - exp(-(((_15789 * 0.375) * distance(_12535.xy, _3411._m0.xy)) / _331._m7.w));
                        break;
                    } while(false);
                    _15791 = _331._m6.w * fast::max(_15787, _15790);
                    break;
                } while(false);
                float _15798;
                if ((_1023._m14 & 16777216) == 16777216)
                {
                    _15798 = 1.0 - smoothstep(_1023._m24, _1023._m25, _3421);
                }
                else
                {
                    _15798 = 1.0;
                }
                if ((_1023._m14 & 67108864) == 67108864)
                {
                    float3 _12374 = mix(_3740.xyz, _331._m6.xyz, float3(_12474));
                    float4 _15496;
                    _15496.x = _12374.x;
                    _15496.y = _12374.y;
                    _15496.z = _12374.z;
                    float3 _12753 = fast::normalize(_3411._m0 + _12534);
                    float4 _12787 = _893.sample(_893Smplr, float3(-_12753.x, _12753.yz));
                    float _12810 = fast::max(dot(_12753, _331._m31.xyz), 0.0);
                    float _12814 = 1.0 - abs(_12753.z);
                    float _15804;
                    do
                    {
                        if (_331._m7.z <= 0.0)
                        {
                            _15804 = 0.0;
                            break;
                        }
                        float3 _12869 = fast::normalize(_12753);
                        float _12871 = _12869.z;
                        float _15803;
                        if (_12871 > 0.0)
                        {
                            _15803 = fast::clamp((fast::max(_331._m35 - _12487, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_12487, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_12871 * _331._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15803 = 1.0;
                        }
                        _15804 = (_12460 * (1.0 - smoothstep(0.0, _331._m7.z, _12871))) * mix(_15803, 1.0, _331._m36);
                        break;
                    } while(false);
                    _15809 = float4(mix(_15496.xyz, mix((_12787.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_12810 * _12810) * _12810) * _12810) * _12814) * _12814) + (0.5 * powr(_12810, 64.0)))), _331._m6.xyz, float3(fast::max(_15804, _331._m6.w * _331._m30.w))), float3(_15791)), _3740.w * _15798);
                    break;
                }
                float4 _15810;
                if (_1023._m26 < 0.0)
                {
                    float3 _12411 = mix(_3740.xyz, _331._m6.xyz, float3(_12474));
                    float4 _15518 = _3740;
                    _15518.x = _12411.x;
                    _15518.y = _12411.y;
                    _15518.z = _12411.z;
                    float3 _12954 = fast::normalize(_3411._m0 + _12534);
                    float4 _12988 = _893.sample(_893Smplr, float3(-_12954.x, _12954.yz));
                    float _13011 = fast::max(dot(_12954, _331._m31.xyz), 0.0);
                    float _13015 = 1.0 - abs(_12954.z);
                    float _15800;
                    do
                    {
                        if (_331._m7.z <= 0.0)
                        {
                            _15800 = 0.0;
                            break;
                        }
                        float3 _13070 = fast::normalize(_12954);
                        float _13072 = _13070.z;
                        float _15799;
                        if (_13072 > 0.0)
                        {
                            _15799 = fast::clamp((fast::max(_331._m35 - _12487, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_12487, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_13072 * _331._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15799 = 1.0;
                        }
                        _15800 = (_12460 * (1.0 - smoothstep(0.0, _331._m7.z, _13072))) * mix(_15799, 1.0, _331._m36);
                        break;
                    } while(false);
                    float3 _12424 = mix(_15518.xyz, mix((_12988.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_13011 * _13011) * _13011) * _13011) * _13015) * _13015) + (0.5 * powr(_13011, 64.0)))), _331._m6.xyz, float3(fast::max(_15800, _331._m6.w * _331._m30.w))), float3(_15791));
                    float4 _15531 = _15518;
                    _15531.x = _12424.x;
                    _15531.y = _12424.y;
                    _15531.z = _12424.z;
                    _15810 = _15531;
                }
                else
                {
                    _15810 = mix(float4(_1023._m26, _1023._m26, _1023._m26, _1023._m27), _3740, float4(((1.0 - _12474) * (1.0 - _15791)) * _15798));
                }
                _15809 = _15810;
                break;
            } while(false);
            out.m_3405 = _15809;
        }
        if (_331._m26 == 1)
        {
            float3 _16516;
            do
            {
                int3 _13199 = clamp(int3(floor(((_3411._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                int _13226 = (((((_13199.z * int(_331._m5._m3.y)) + _13199.y) * int(_331._m5._m3.x)) + _13199.x) * 2) + 1;
                if (_1368._m0[_13226] < 3)
                {
                    _16516 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1368._m0[_13226] < 6)
                    {
                        _16516 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1368._m0[_13226] < 9)
                        {
                            _16516 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16516 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3405.x = _16516.x;
            out.m_3405.y = _16516.y;
            out.m_3405.z = _16516.z;
        }
        break;
    } while(false);
    return out;
}


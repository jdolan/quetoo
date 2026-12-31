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

struct _262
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

struct _329
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _334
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

struct _336
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _329 _m5;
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
    _334 _m29[2];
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

struct _1039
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

struct _1389
{
    int _m0[1];
};

struct _1406
{
    int _m0[1];
};

struct _3005
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3007
{
    int _m0;
    _3005 _m1[1];
};

struct _3037
{
    int _m0;
    _3005 _m1[1];
};

struct _3044
{
    uint4 _m0[4];
    float _m1;
};

constant float _16446 = {};
constant float3 _16455 = {};
constant float4 _16480 = {};
constant float4 _18500 = {};

constant spvUnsafeArray<float2, 16> _2626 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3617 [[color(0)]];
    float m_3578 [[color(1)]];
};

struct main0_in
{
    float3 m_3623_m0 [[user(locn0)]];
    float3 m_3623_m1 [[user(locn1)]];
    float3 m_3623_m2 [[user(locn2)]];
    float3 m_3623_m3 [[user(locn3)]];
    float3 m_3623_m4 [[user(locn4)]];
    float3 m_3623_m5 [[user(locn5)]];
    float2 m_3623_m6 [[user(locn6)]];
    float3 m_3623_m7 [[user(locn7)]];
    float4 m_3623_m8 [[user(locn8)]];
    float3 m_3623_m9 [[user(locn9)]];
    float3 m_3623_m10 [[user(locn10)]];
    float m_3623_m11 [[user(locn11)]];
    float m_3581 [[user(locn12), flat]];
    float m_3456 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _336& _338 [[buffer(0)]], constant _3044& _3046 [[buffer(1)]], constant _1039& _1041 [[buffer(2)]], const device _3007& _3009 [[buffer(3)]], const device _3037& _3039 [[buffer(4)]], const device _1389& _1391 [[buffer(5)]], const device _1406& _1408 [[buffer(6)]], texture2d_array<float> _1016 [[texture(0)]], depth2d<float> _2359 [[texture(1)]], depth2d<float> _2370 [[texture(2)]], depth2d<float> _2381 [[texture(3)]], depth2d<float> _2392 [[texture(4)]], depth2d<float> _2403 [[texture(5)]], depth2d<float> _2410 [[texture(6)]], texture3d<float> _1465 [[texture(7)]], texture3d<float> _1480 [[texture(8)]], texturecube<float> _911 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], depth2d_array<float> _1929 [[texture(12)]], texture2d<float> _1814 [[texture(13)]], texture2d<float> _1542 [[texture(14)]], sampler _1016Smplr [[sampler(0)]], sampler _2359Smplr [[sampler(1)]], sampler _2370Smplr [[sampler(2)]], sampler _2381Smplr [[sampler(3)]], sampler _2392Smplr [[sampler(4)]], sampler _2403Smplr [[sampler(5)]], sampler _2410Smplr [[sampler(6)]], sampler _1465Smplr [[sampler(7)]], sampler _1480Smplr [[sampler(8)]], sampler _911Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _1929Smplr [[sampler(12)]], sampler _1814Smplr [[sampler(13)]], sampler _1542Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _262 _3623 = {};
    _3623._m0 = in.m_3623_m0;
    _3623._m1 = in.m_3623_m1;
    _3623._m2 = in.m_3623_m2;
    _3623._m3 = in.m_3623_m3;
    _3623._m4 = in.m_3623_m4;
    _3623._m5 = in.m_3623_m5;
    _3623._m6 = in.m_3623_m6;
    _3623._m7 = in.m_3623_m7;
    _3623._m8 = in.m_3623_m8;
    _3623._m9 = in.m_3623_m9;
    _3623._m10 = in.m_3623_m10;
    _3623._m11 = in.m_3623_m11;
    do
    {
        out.m_3578 = gl_FragCoord.z;
        bool _3583 = in.m_3581 > 0.0;
        bool _3592;
        if (_3583)
        {
            _3592 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3581;
        }
        else
        {
            _3592 = _3583;
        }
        if (_3592)
        {
            discard_fragment();
        }
        bool _3597 = in.m_3581 < 0.0;
        bool _3607;
        if (_3597)
        {
            _3607 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3581);
        }
        else
        {
            _3607 = _3597;
        }
        if (_3607)
        {
            discard_fragment();
        }
        if (_338._m25 != 0)
        {
            out.m_3617 = float4(1.0);
            break;
        }
        float3 _3628 = fast::normalize(-_3623._m2);
        float _3633 = length(_3623._m2);
        bool _3643 = _1041._m14 == 0;
        if (_3643)
        {
            float3 _4114 = float3(_3623._m6, 0.0);
            float4 _4115 = _1016.sample(_1016Smplr, _4114.xy, uint(rint(_4114.z)));
            if ((_1041._m7 & 1024) == 1024)
            {
                if (_4115.w < _1041._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17277;
            do
            {
                if (int3(_1016.get_width(), _1016.get_height(), _1016.get_array_size()).z < 4)
                {
                    _17277 = float4(0.0);
                    break;
                }
                float3 _4132 = float3(_3623._m6, 3.0);
                _17277 = _1016.sample(_1016Smplr, _4132.xy, uint(rint(_4132.z)));
                break;
            } while(false);
            float3 _3678 = _4115.xyz * (1.0 - _17277.w);
            _4115.x = _3678.x;
            _4115.y = _3678.y;
            _4115.z = _3678.z;
            float3 _3697 = _4115.xyz + ((_1041._m34[0] * _17277.x).xyz * _17277.w);
            float4 _15800 = _4115;
            _15800.x = _3697.x;
            _15800.y = _3697.y;
            _15800.z = _3697.z;
            float3 _3716 = _15800.xyz + ((_1041._m34[1] * _17277.y).xyz * _17277.w);
            float4 _15808 = _15800;
            _15808.x = _3716.x;
            _15808.y = _3716.y;
            _15808.z = _3716.z;
            float3 _3735 = _15808.xyz + ((_1041._m34[2] * _17277.z).xyz * _17277.w);
            float4 _15816 = _15808;
            _15816.x = _3735.x;
            _15816.y = _3735.y;
            _15816.z = _3735.z;
            float4 _17282;
            if (_338._m26 == 2)
            {
                float3 _17280;
                do
                {
                    int3 _4195 = clamp(int3(floor(((_3623._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4222 = (((((_4195.z * int(_338._m5._m3.y)) + _4195.y) * int(_338._m5._m3.x)) + _4195.x) * 2) + 1;
                    if (_1391._m0[_4222] < 3)
                    {
                        _17280 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_4222] < 6)
                        {
                            _17280 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_4222] < 9)
                            {
                                _17280 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17280 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4144 = _17280 * (0.5 + dot(_15816.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15825 = _15816;
                _15825.x = _4144.x;
                _15825.y = _4144.y;
                _15825.z = _4144.z;
                _17282 = _15825;
            }
            else
            {
                _17282 = _15816;
            }
            out.m_3617 = _17282 * _3623._m8;
            float _4264 = fast::clamp((_3633 - _338._m17) * 0.0078125, 0.0, 1.0);
            float3 _17420;
            float3 _17421;
            float3 _17426;
            float4 _17441;
            float3 _17445;
            if (_4264 < 1.0)
            {
                float4 _17348;
                float3 _17349;
                if ((_1041._m14 & 131072) == 131072)
                {
                    _17349 = fast::normalize(_3623._m3);
                    _17348 = float4(_17282.xyz, powr(1.0 + _1041._m11, 4.0));
                }
                else
                {
                    float3 _4396 = float3(_3623._m6, 1.0);
                    float3 _4407 = float3(_1041._m9, _1041._m9, 1.0);
                    float3 _4432 = float3(_3623._m6, 2.0);
                    float4 _4433 = _1016.sample(_1016Smplr, _4432.xy, uint(rint(_4432.z)));
                    float3 _4438 = _4433.xyz * _1041._m10;
                    float4 _15831;
                    _15831.x = _4438.x;
                    _15831.y = _4438.y;
                    _15831.z = _4438.z;
                    float2 _4465;
                    _4465.x = _1016.calculate_clamped_lod(_1016Smplr, _3623._m6);
                    _4465.y = _1016.calculate_unclamped_lod(_1016Smplr, _3623._m6);
                    float _4487 = powr(1.0 + (_1041._m11 * _4433.w), 4.0);
                    _17349 = fast::normalize(float3x3(_3623._m4, _3623._m5, _3623._m3) * (((_1016.sample(_1016Smplr, _4396.xy, uint(rint(_4396.z))).xyz * 2.0) - float3(1.0)) * _4407));
                    _17348 = float4(_15831.xyz * powr((_4487 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4487 * fast::min(1.0 / (1.0 + (_4487 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4396.xy, uint(rint(_4396.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4407), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4487 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4396.xy, uint(rint(_4396.z)), level(fast::max(1.0, _4465.x))).xyz * 2.0) - float3(1.0)) * _4407), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4558 = powr(fast::max(_17348.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15846 = _17348;
                _15846.x = _4558.x;
                _15846.y = _4558.y;
                _15846.z = _4558.z;
                float _4566 = fract(sin(dot(_3623._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4276 = sin(_4566);
                float _4278 = cos(_4566);
                float3 _4681 = fast::normalize(_3623._m1);
                float _4702 = 0.5 * _4681.z;
                float4 _4740 = _1480.sample(_1480Smplr, _3623._m7);
                float4 _4747 = _1480.sample(_1480Smplr, _3623._m7);
                float _4712 = fast::max(0.25, _4740.y) * (1.0 - (_4747.x * _338._m16));
                float3 _17351;
                _17351 = float3(0.0);
                for (int _17350 = 0; _17350 < _338._m27; )
                {
                    float3 _4800 = (_338._m29[_17350]._m1.xyz * _338._m29[_17350]._m1.w) * _338._m13;
                    _17351 += (powr(fast::max(mix(float3(dot(_4800, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4800, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17350]._m0.z, 0.0));
                    _17350++;
                    continue;
                }
                float3 _4735 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _4681, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _4712, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4702)) + (((_17351 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4712), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4702));
                float3 _17363;
                float3 _17366;
                if (_338._m23 == 0)
                {
                    int3 _4841 = clamp(int3(floor(((_3623._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4862 = ((((_4841.z * int(_338._m5._m3.y)) + _4841.y) * int(_338._m5._m3.x)) + _4841.x) * 2;
                    int _4868 = _4862 + 1;
                    float3 _17364;
                    float3 _17367;
                    _17367 = float3(0.0);
                    _17364 = float3(0.0);
                    float3 _18040;
                    float3 _18041;
                    for (int _17352 = 0; _17352 < _1391._m0[_4868]; _17367 = _18041, _17364 = _18040, _17352++)
                    {
                        int _4611 = _1391._m0[_4862] + _17352;
                        do
                        {
                            float3 _4905 = _3009._m1[_1408._m0[_4611]]._m0.xyz - _3623._m0;
                            float _4914 = fast::clamp(1.0 - (length(_4905) / _3009._m1[_1408._m0[_4611]]._m0.w), 0.0, 1.0);
                            if (_4914 <= 0.0)
                            {
                                _18041 = _17367;
                                _18040 = _17364;
                                break;
                            }
                            float3 _4928 = fast::normalize(_338._m2 * float4(_4905, 0.0)).xyz;
                            float _4943 = dot(_4928, _17349);
                            float _17888;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17888 = abs(_4943);
                            }
                            else
                            {
                                _17888 = fast::max(0.0, _4943);
                            }
                            if ((_4914 * _17888) <= 0.0)
                            {
                                _18041 = _17367;
                                _18040 = _17364;
                                break;
                            }
                            float3 _5015 = (_3009._m1[_1408._m0[_4611]]._m1.xyz * _3009._m1[_1408._m0[_4611]]._m1.w) * _338._m13;
                            float3 _5028 = powr(fast::max(mix(float3(dot(_5015, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5015, float3(_338._m14)) * _4914, float3(0.0)), float3(2.2000000476837158203125));
                            float _17946;
                            do
                            {
                                if (_3009._m1[_1408._m0[_4611]]._m2.x < 0.0)
                                {
                                    _17946 = 1.0;
                                    break;
                                }
                                float2 _5091 = float2(int2(_2359.get_width(), _2359.get_height()));
                                float2 _5098 = _3009._m1[_1408._m0[_4611]]._m2 / _5091;
                                float3 _5108 = _3623._m0 - _3009._m1[_1408._m0[_4611]]._m0.xyz;
                                float _5120 = ((_3009._m1[_1408._m0[_4611]]._m0.w * 3.0) * (length(_5108) / _3009._m1[_1408._m0[_4611]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5142 = (_3623._m0 + ((_3623._m1 * _5120) * (1.0 - fast::max(dot(_3623._m1, fast::normalize(-_5108)), 0.0)))) - _3009._m1[_1408._m0[_4611]]._m0.xyz;
                                float _5148 = length(_5142) / _3009._m1[_1408._m0[_4611]]._m0.w;
                                float3 _5279 = abs(_5142);
                                float _5281 = _5279.x;
                                float _5283 = _5279.y;
                                bool _5284 = _5281 >= _5283;
                                bool _5292;
                                if (_5284)
                                {
                                    _5292 = _5281 >= _5279.z;
                                }
                                else
                                {
                                    _5292 = _5284;
                                }
                                int _17891;
                                if (_5292)
                                {
                                    _17891 = (_5142.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5318 = _5283 >= _5281;
                                    bool _5326;
                                    if (_5318)
                                    {
                                        _5326 = _5283 >= _5279.z;
                                    }
                                    else
                                    {
                                        _5326 = _5318;
                                    }
                                    int _17893;
                                    if (_5326)
                                    {
                                        _17893 = (_5142.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17893 = (_5142.z > 0.0) ? 4 : 5;
                                    }
                                    _17891 = _17893;
                                }
                                float3 _17896;
                                float3 _17901;
                                if (_17891 == 0)
                                {
                                    _17901 = float3(0.0, -1.0, 0.0);
                                    _17896 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17897;
                                    float3 _17902;
                                    if (_17891 == 1)
                                    {
                                        _17902 = float3(0.0, -1.0, 0.0);
                                        _17897 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17898;
                                        float3 _17903;
                                        if (_17891 == 2)
                                        {
                                            _17903 = float3(0.0, 0.0, 1.0);
                                            _17898 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5390 = _17891 == 3;
                                            float3 _17899;
                                            if (_5390)
                                            {
                                                _17899 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17899 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17891 == 4));
                                            }
                                            _17903 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5390));
                                            _17898 = _17899;
                                        }
                                        _17902 = _17903;
                                        _17897 = _17898;
                                    }
                                    _17901 = _17902;
                                    _17896 = _17897;
                                }
                                float2 _5160 = float2(0.5) / _5091;
                                float2 _5163 = _5098 + _5160;
                                float2 _5169 = (_5098 + float2(0.03125)) - _5160;
                                float _5176 = _4914 * fast::clamp(1.0 - (_3633 * 0.00048828125), 0.0, 1.0);
                                int _17906;
                                if (_5176 > 0.300000011920928955078125)
                                {
                                    _17906 = 1;
                                }
                                else
                                {
                                    _17906 = (_5176 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5189 = max(1, (_338._m18 / _17906));
                                float _17908;
                                _17908 = 0.0;
                                float _5263;
                                for (int _17907 = 0; _17907 < _5189; _17908 = _5263, _17907++)
                                {
                                    float3 _5235 = _5142 + (((_17896 * ((_4278 * _2626[_17907].x) - (_4276 * _2626[_17907].y))) - (_17901 * ((_4276 * _2626[_17907].x) + (_4278 * _2626[_17907].y)))) * _5120);
                                    float3 _5407 = abs(_5235);
                                    float _5409 = _5407.x;
                                    float _5411 = _5407.y;
                                    bool _5412 = _5409 >= _5411;
                                    bool _5420;
                                    if (_5412)
                                    {
                                        _5420 = _5409 >= _5407.z;
                                    }
                                    else
                                    {
                                        _5420 = _5412;
                                    }
                                    float _17909;
                                    float _17914;
                                    float _17919;
                                    int _17924;
                                    if (_5420)
                                    {
                                        bool _5426 = _5235.x > 0.0;
                                        float _17910;
                                        if (_5426)
                                        {
                                            _17910 = -_5235.z;
                                        }
                                        else
                                        {
                                            _17910 = _5235.z;
                                        }
                                        _17924 = _5426 ? 0 : 1;
                                        _17919 = _5409;
                                        _17914 = -_5235.y;
                                        _17909 = _17910;
                                    }
                                    else
                                    {
                                        bool _5446 = _5411 >= _5409;
                                        bool _5454;
                                        if (_5446)
                                        {
                                            _5454 = _5411 >= _5407.z;
                                        }
                                        else
                                        {
                                            _5454 = _5446;
                                        }
                                        float _17911;
                                        float _17916;
                                        float _17921;
                                        int _17926;
                                        if (_5454)
                                        {
                                            bool _5460 = _5235.y > 0.0;
                                            float _17917;
                                            if (_5460)
                                            {
                                                _17917 = _5235.z;
                                            }
                                            else
                                            {
                                                _17917 = -_5235.z;
                                            }
                                            _17926 = _5460 ? 2 : 3;
                                            _17921 = _5411;
                                            _17916 = _17917;
                                            _17911 = _5235.x;
                                        }
                                        else
                                        {
                                            bool _5478 = _5235.z > 0.0;
                                            float _17913;
                                            if (_5478)
                                            {
                                                _17913 = _5235.x;
                                            }
                                            else
                                            {
                                                _17913 = -_5235.x;
                                            }
                                            _17926 = _5478 ? 4 : 5;
                                            _17921 = _5407.z;
                                            _17916 = -_5235.y;
                                            _17911 = _17913;
                                        }
                                        _17924 = _17926;
                                        _17919 = _17921;
                                        _17914 = _17916;
                                        _17909 = _17911;
                                    }
                                    float2 _5503 = (float2(_17909, _17914) / float2(2.0 * _17919)) + float2(0.5);
                                    _5503.y = 1.0 - _5503.y;
                                    float3 _5259 = float3(fast::clamp(_5098 + (_5503 * float2(0.03125)), _5163, _5169), _5148);
                                    float _17929;
                                    do
                                    {
                                        if (_17924 == 0)
                                        {
                                            _17929 = _2359.sample_compare(_2359Smplr, _5259.xy, _5148);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17924 == 1)
                                            {
                                                _17929 = _2370.sample_compare(_2370Smplr, _5259.xy, _5148);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17924 == 2)
                                                {
                                                    _17929 = _2381.sample_compare(_2381Smplr, _5259.xy, _5148);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17924 == 3)
                                                    {
                                                        _17929 = _2392.sample_compare(_2392Smplr, _5259.xy, _5148);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17924 == 4)
                                                        {
                                                            _17929 = _2403.sample_compare(_2403Smplr, _5259.xy, _5148);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17929 = _2410.sample_compare(_2410Smplr, _5259.xy, _5148);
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
                                    _5263 = _17908 + _17929;
                                }
                                _17946 = _17908 / float(_5189);
                                break;
                            } while(false);
                            if (_17946 <= 0.0)
                            {
                                _18041 = _17367;
                                _18040 = _17364;
                                break;
                            }
                            _18041 = _17367 + ((_5028 * _17888) * _17946);
                            _18040 = _17364 + (((_5028 * _17946) * _15846.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4928 + _3628), _17349)), _17348.w));
                            break;
                        } while(false);
                    }
                    _17366 = _17367;
                    _17363 = _17364;
                }
                else
                {
                    _17366 = float3(0.0);
                    _17363 = float3(0.0);
                }
                float3 _17362;
                float3 _17365;
                _17365 = _17366;
                _17362 = _17363;
                spvUnsafeArray<uint4, 4> _4579;
                float3 _18233;
                float3 _18234;
                for (int _17353 = 0; _17353 < _3039._m0; _17365 = _18234, _17362 = _18233, _17353++)
                {
                    _4579[0] = _3046._m0[0u];
                    _4579[1] = _3046._m0[1u];
                    _4579[2] = _3046._m0[2u];
                    _4579[3] = _3046._m0[3u];
                    if ((_4579[_17353 >> 7][(_17353 >> 5) & 3] & (1u << uint(_17353 & 31))) != 0u)
                    {
                        float3 _17860;
                        float3 _17861;
                        do
                        {
                            float3 _5629 = _3039._m1[_17353]._m0.xyz - _3623._m0;
                            float _5638 = fast::clamp(1.0 - (length(_5629) / _3039._m1[_17353]._m0.w), 0.0, 1.0);
                            if (_5638 <= 0.0)
                            {
                                _17861 = _17365;
                                _17860 = _17362;
                                break;
                            }
                            float3 _5652 = fast::normalize(_338._m2 * float4(_5629, 0.0)).xyz;
                            float _5667 = dot(_5652, _17349);
                            float _17708;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17708 = abs(_5667);
                            }
                            else
                            {
                                _17708 = fast::max(0.0, _5667);
                            }
                            if ((_5638 * _17708) <= 0.0)
                            {
                                _17861 = _17365;
                                _17860 = _17362;
                                break;
                            }
                            float3 _5739 = (_3039._m1[_17353]._m1.xyz * _3039._m1[_17353]._m1.w) * _338._m13;
                            float3 _5752 = powr(fast::max(mix(float3(dot(_5739, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5739, float3(_338._m14)) * _5638, float3(0.0)), float3(2.2000000476837158203125));
                            float _17766;
                            do
                            {
                                if (_3039._m1[_17353]._m2.x < 0.0)
                                {
                                    _17766 = 1.0;
                                    break;
                                }
                                float2 _5815 = float2(int2(_2359.get_width(), _2359.get_height()));
                                float2 _5822 = _3039._m1[_17353]._m2 / _5815;
                                float3 _5832 = _3623._m0 - _3039._m1[_17353]._m0.xyz;
                                float _5844 = ((_3039._m1[_17353]._m0.w * 3.0) * (length(_5832) / _3039._m1[_17353]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5866 = (_3623._m0 + ((_3623._m1 * _5844) * (1.0 - fast::max(dot(_3623._m1, fast::normalize(-_5832)), 0.0)))) - _3039._m1[_17353]._m0.xyz;
                                float _5872 = length(_5866) / _3039._m1[_17353]._m0.w;
                                float3 _6003 = abs(_5866);
                                float _6005 = _6003.x;
                                float _6007 = _6003.y;
                                bool _6008 = _6005 >= _6007;
                                bool _6016;
                                if (_6008)
                                {
                                    _6016 = _6005 >= _6003.z;
                                }
                                else
                                {
                                    _6016 = _6008;
                                }
                                int _17711;
                                if (_6016)
                                {
                                    _17711 = (_5866.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6042 = _6007 >= _6005;
                                    bool _6050;
                                    if (_6042)
                                    {
                                        _6050 = _6007 >= _6003.z;
                                    }
                                    else
                                    {
                                        _6050 = _6042;
                                    }
                                    int _17713;
                                    if (_6050)
                                    {
                                        _17713 = (_5866.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17713 = (_5866.z > 0.0) ? 4 : 5;
                                    }
                                    _17711 = _17713;
                                }
                                float3 _17716;
                                float3 _17721;
                                if (_17711 == 0)
                                {
                                    _17721 = float3(0.0, -1.0, 0.0);
                                    _17716 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17717;
                                    float3 _17722;
                                    if (_17711 == 1)
                                    {
                                        _17722 = float3(0.0, -1.0, 0.0);
                                        _17717 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17718;
                                        float3 _17723;
                                        if (_17711 == 2)
                                        {
                                            _17723 = float3(0.0, 0.0, 1.0);
                                            _17718 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6114 = _17711 == 3;
                                            float3 _17719;
                                            if (_6114)
                                            {
                                                _17719 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17719 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17711 == 4));
                                            }
                                            _17723 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6114));
                                            _17718 = _17719;
                                        }
                                        _17722 = _17723;
                                        _17717 = _17718;
                                    }
                                    _17721 = _17722;
                                    _17716 = _17717;
                                }
                                float2 _5884 = float2(0.5) / _5815;
                                float2 _5887 = _5822 + _5884;
                                float2 _5893 = (_5822 + float2(0.03125)) - _5884;
                                float _5900 = _5638 * fast::clamp(1.0 - (_3633 * 0.00048828125), 0.0, 1.0);
                                int _17726;
                                if (_5900 > 0.300000011920928955078125)
                                {
                                    _17726 = 1;
                                }
                                else
                                {
                                    _17726 = (_5900 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5913 = max(1, (_338._m18 / _17726));
                                float _17728;
                                _17728 = 0.0;
                                float _5987;
                                for (int _17727 = 0; _17727 < _5913; _17728 = _5987, _17727++)
                                {
                                    float3 _5959 = _5866 + (((_17716 * ((_4278 * _2626[_17727].x) - (_4276 * _2626[_17727].y))) - (_17721 * ((_4276 * _2626[_17727].x) + (_4278 * _2626[_17727].y)))) * _5844);
                                    float3 _6131 = abs(_5959);
                                    float _6133 = _6131.x;
                                    float _6135 = _6131.y;
                                    bool _6136 = _6133 >= _6135;
                                    bool _6144;
                                    if (_6136)
                                    {
                                        _6144 = _6133 >= _6131.z;
                                    }
                                    else
                                    {
                                        _6144 = _6136;
                                    }
                                    float _17729;
                                    float _17734;
                                    float _17739;
                                    int _17744;
                                    if (_6144)
                                    {
                                        bool _6150 = _5959.x > 0.0;
                                        float _17730;
                                        if (_6150)
                                        {
                                            _17730 = -_5959.z;
                                        }
                                        else
                                        {
                                            _17730 = _5959.z;
                                        }
                                        _17744 = _6150 ? 0 : 1;
                                        _17739 = _6133;
                                        _17734 = -_5959.y;
                                        _17729 = _17730;
                                    }
                                    else
                                    {
                                        bool _6170 = _6135 >= _6133;
                                        bool _6178;
                                        if (_6170)
                                        {
                                            _6178 = _6135 >= _6131.z;
                                        }
                                        else
                                        {
                                            _6178 = _6170;
                                        }
                                        float _17731;
                                        float _17736;
                                        float _17741;
                                        int _17746;
                                        if (_6178)
                                        {
                                            bool _6184 = _5959.y > 0.0;
                                            float _17737;
                                            if (_6184)
                                            {
                                                _17737 = _5959.z;
                                            }
                                            else
                                            {
                                                _17737 = -_5959.z;
                                            }
                                            _17746 = _6184 ? 2 : 3;
                                            _17741 = _6135;
                                            _17736 = _17737;
                                            _17731 = _5959.x;
                                        }
                                        else
                                        {
                                            bool _6202 = _5959.z > 0.0;
                                            float _17733;
                                            if (_6202)
                                            {
                                                _17733 = _5959.x;
                                            }
                                            else
                                            {
                                                _17733 = -_5959.x;
                                            }
                                            _17746 = _6202 ? 4 : 5;
                                            _17741 = _6131.z;
                                            _17736 = -_5959.y;
                                            _17731 = _17733;
                                        }
                                        _17744 = _17746;
                                        _17739 = _17741;
                                        _17734 = _17736;
                                        _17729 = _17731;
                                    }
                                    float2 _6227 = (float2(_17729, _17734) / float2(2.0 * _17739)) + float2(0.5);
                                    _6227.y = 1.0 - _6227.y;
                                    float3 _5983 = float3(fast::clamp(_5822 + (_6227 * float2(0.03125)), _5887, _5893), _5872);
                                    float _17749;
                                    do
                                    {
                                        if (_17744 == 0)
                                        {
                                            _17749 = _2359.sample_compare(_2359Smplr, _5983.xy, _5872);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17744 == 1)
                                            {
                                                _17749 = _2370.sample_compare(_2370Smplr, _5983.xy, _5872);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17744 == 2)
                                                {
                                                    _17749 = _2381.sample_compare(_2381Smplr, _5983.xy, _5872);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17744 == 3)
                                                    {
                                                        _17749 = _2392.sample_compare(_2392Smplr, _5983.xy, _5872);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17744 == 4)
                                                        {
                                                            _17749 = _2403.sample_compare(_2403Smplr, _5983.xy, _5872);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17749 = _2410.sample_compare(_2410Smplr, _5983.xy, _5872);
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
                                    _5987 = _17728 + _17749;
                                }
                                _17766 = _17728 / float(_5913);
                                break;
                            } while(false);
                            if (_17766 <= 0.0)
                            {
                                _17861 = _17365;
                                _17860 = _17362;
                                break;
                            }
                            _17861 = _17365 + ((_5752 * _17708) * _17766);
                            _17860 = _17362 + (((_5752 * _17766) * _15846.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5652 + _3628), _17349)), _17348.w));
                            break;
                        } while(false);
                        _18234 = _17861;
                        _18233 = _17860;
                    }
                    else
                    {
                        _18234 = _17365;
                        _18233 = _17362;
                    }
                }
                float3 _17416;
                do
                {
                    float4 _6403 = _1465.sample(_1465Smplr, _3623._m7);
                    float3 _6411 = ((_6403.xyz * 2.0) - float3(1.0)) * _338._m15;
                    float _6329 = length(_6411);
                    if (_6329 == 0.0)
                    {
                        _17416 = _17365;
                        break;
                    }
                    float _6355 = _6329 * ((dot(_3623._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _6411)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6355 == 0.0)
                    {
                        _17416 = _17365;
                        break;
                    }
                    float3 _6371 = (_3623._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                    float3 _6426 = floor(_6371);
                    float3 _6429 = _6371 - _6426;
                    float3 _6437 = (_6429 * _6429) * (float3(3.0) - (_6429 * 2.0));
                    float3 _6511 = fract(_6426 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6520 = _6511 + float3(dot(_6511, _6511.yxz + float3(19.1900005340576171875)));
                    float _6522 = _6520.x;
                    float _6524 = _6520.y;
                    float _6527 = _6520.z;
                    float3 _6554 = fract((_6426 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6563 = _6554 + float3(dot(_6554, _6554.yxz + float3(19.1900005340576171875)));
                    float _6565 = _6563.x;
                    float _6567 = _6563.y;
                    float _6570 = _6563.z;
                    float _6451 = _6437.x;
                    float3 _6597 = fract((_6426 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6606 = _6597 + float3(dot(_6597, _6597.yxz + float3(19.1900005340576171875)));
                    float _6608 = _6606.x;
                    float _6610 = _6606.y;
                    float _6613 = _6606.z;
                    float3 _6640 = fract((_6426 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6649 = _6640 + float3(dot(_6640, _6640.yxz + float3(19.1900005340576171875)));
                    float _6651 = _6649.x;
                    float _6653 = _6649.y;
                    float _6656 = _6649.z;
                    float _6469 = _6437.z;
                    float3 _6683 = fract((_6426 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6692 = _6683 + float3(dot(_6683, _6683.yxz + float3(19.1900005340576171875)));
                    float _6694 = _6692.x;
                    float _6696 = _6692.y;
                    float _6699 = _6692.z;
                    float3 _6726 = fract((_6426 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6735 = _6726 + float3(dot(_6726, _6726.yxz + float3(19.1900005340576171875)));
                    float _6737 = _6735.x;
                    float _6739 = _6735.y;
                    float _6742 = _6735.z;
                    float3 _6769 = fract((_6426 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6778 = _6769 + float3(dot(_6769, _6769.yxz + float3(19.1900005340576171875)));
                    float _6780 = _6778.x;
                    float _6782 = _6778.y;
                    float _6785 = _6778.z;
                    float3 _6812 = fract((_6426 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6821 = _6812 + float3(dot(_6812, _6812.yxz + float3(19.1900005340576171875)));
                    float _6823 = _6821.x;
                    float _6825 = _6821.y;
                    float _6828 = _6821.z;
                    float _6506 = mix(mix(mix(dot(_6429, float3(-1.0) + (fract(float3((_6522 + _6524) * _6527, (_6522 + _6527) * _6524, (_6524 + _6527) * _6522)) * 2.0)), dot(_6429 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6565 + _6567) * _6570, (_6565 + _6570) * _6567, (_6567 + _6570) * _6565)) * 2.0)), _6451), mix(dot(_6429 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6608 + _6610) * _6613, (_6608 + _6613) * _6610, (_6610 + _6613) * _6608)) * 2.0)), dot(_6429 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6651 + _6653) * _6656, (_6651 + _6656) * _6653, (_6653 + _6656) * _6651)) * 2.0)), _6451), _6469), mix(mix(dot(_6429 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6694 + _6696) * _6699, (_6694 + _6699) * _6696, (_6696 + _6699) * _6694)) * 2.0)), dot(_6429 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6737 + _6739) * _6742, (_6737 + _6742) * _6739, (_6739 + _6742) * _6737)) * 2.0)), _6451), mix(dot(_6429 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6780 + _6782) * _6785, (_6780 + _6785) * _6782, (_6782 + _6785) * _6780)) * 2.0)), dot(_6429 - float3(1.0), float3(-1.0) + (fract(float3((_6823 + _6825) * _6828, (_6823 + _6828) * _6825, (_6825 + _6828) * _6823)) * 2.0)), _6451), _6469), _6437.y);
                    _17416 = _17365 + fast::max(float3(0.0), ((_4735 + _17365) * _6355) * fast::clamp(powr(1.019999980926513671875 - abs(_6506), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6873 = (_1041._m7 & 112) != int(0u);
                bool _6877 = (_1041._m7 & 8) != int(0u);
                bool _6880 = _1041._m14 != 0;
                float3 _17418;
                float3 _17419;
                _17419 = _17416;
                _17418 = _17362;
                float3 _18247;
                float3 _18248;
                float _18393;
                float _17623;
                for (int _17417 = 0; _17417 < _338._m27; _17623 = _18393, _17419 = _18248, _17418 = _18247, _17417++)
                {
                    float3 _6900 = fast::normalize(_338._m2 * float4(_338._m29[_17417]._m0.xyz, 0.0)).xyz;
                    float _6904 = dot(_6900, _17349);
                    float _17591;
                    if ((_6873 || _6877) || _6880)
                    {
                        _17591 = abs(_6904);
                    }
                    else
                    {
                        _17591 = fast::max(0.0, _6904);
                    }
                    if (_17591 <= 0.0)
                    {
                        _18393 = _17623;
                        _18248 = _17419;
                        _18247 = _17418;
                        continue;
                    }
                    float _17637;
                    if (_338._m29[_17417]._m5 > 0.0)
                    {
                        float _7019 = mix(1.0, _1814.sample(_1814Smplr, (((_3623._m0.xy + (_338._m41.xy * (_338._m41.z - _3623._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17417]._m5 * fast::clamp(1.0 - ((_3623._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        if (_7019 <= 0.0)
                        {
                            _18393 = _17623;
                            _18248 = _17419;
                            _18247 = _17418;
                            continue;
                        }
                        _17637 = _7019;
                    }
                    else
                    {
                        _17637 = 1.0;
                    }
                    float _17618;
                    do
                    {
                        if (_338._m29[_17417]._m3 == 0)
                        {
                            _17618 = 1.0;
                            break;
                        }
                        float2 _7071 = float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy);
                        bool _17610;
                        float _17619;
                        int _17594 = 0;
                        for (;;)
                        {
                            if (_17594 < _338._m29[_17417]._m3)
                            {
                                int _7154 = _17594 / 4;
                                int _7156 = spvSMod(_17594, 4);
                                float4 _7172 = _338._m29[_17417]._m7[_17594] * float4(_3623._m0 + (_4681 * _338._m29[_17417]._m2[_7154][_7156]), 1.0);
                                float _7175 = _7172.x * 0.5;
                                float _7176 = _7175 + 0.5;
                                float _7179 = _7172.y * 0.5;
                                float _7180 = 0.5 - _7179;
                                float _7182 = _7172.z;
                                float3 _7183 = float3(_7176, _7180, _7182);
                                float _7199 = _7071.x * 2.0;
                                float _7200 = fast::min(fast::min(_7176, _7180), fast::min(0.5 - _7175, _7179 + 0.5)) - _7199;
                                if ((isunordered(_7200, 0.0) || _7200 < 0.0))
                                {
                                    _17594++;
                                    continue;
                                }
                                float _7248 = float(_338._m29[_17417]._m4 + _17594);
                                int _17595;
                                float _17596;
                                _17596 = 0.0;
                                _17595 = -1;
                                float _17617;
                                for (; _17595 <= 1; _17596 = _17617, _17595++)
                                {
                                    _17617 = _17596;
                                    for (int _17615 = -1; _17615 <= 1; )
                                    {
                                        float4 _7275 = float4(_7183.xy + (float2(float(_17595), float(_17615)) * _7071), _7248, _7182);
                                        _17617 += _1929.sample_compare(_1929Smplr, _7275.xy, uint(rint(_7275.z)), _7182);
                                        _17615++;
                                        continue;
                                    }
                                }
                                float _7289 = _17596 * 0.111111111938953399658203125;
                                int _7220 = _17594 + 1;
                                bool _7226 = _338._m29[_17417]._m6 > 0.0;
                                float _17597;
                                if ((_7220 == _338._m29[_17417]._m3) && _7226)
                                {
                                    _17597 = mix(1.0, _7289, fast::clamp(_7200 / _338._m29[_17417]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17597 = _7289;
                                }
                                float _7096 = _7200 * 10.0;
                                bool _7098 = _7096 < 1.0;
                                bool _7105;
                                if (_7098)
                                {
                                    _7105 = _7220 < _338._m29[_17417]._m3;
                                }
                                else
                                {
                                    _7105 = _7098;
                                }
                                float _17607;
                                if (_7105)
                                {
                                    float4 _7314 = _338._m29[_17417]._m7[_7220] * float4(_3623._m0 + (_4681 * _338._m29[_17417]._m2[_7220 / 4][spvSMod(_7220, 4)]), 1.0);
                                    float _7317 = _7314.x * 0.5;
                                    float _7318 = _7317 + 0.5;
                                    float _7321 = _7314.y * 0.5;
                                    float _7322 = 0.5 - _7321;
                                    float _7324 = _7314.z;
                                    float3 _7325 = float3(_7318, _7322, _7324);
                                    float _7342 = fast::min(fast::min(_7318, _7322), fast::min(0.5 - _7317, _7321 + 0.5)) - _7199;
                                    float _17608;
                                    if (_7342 >= 0.0)
                                    {
                                        float _7390 = float(_338._m29[_17417]._m4 + _7220);
                                        int _17602;
                                        float _17603;
                                        _17603 = 0.0;
                                        _17602 = -1;
                                        float _17614;
                                        for (; _17602 <= 1; _17603 = _17614, _17602++)
                                        {
                                            _17614 = _17603;
                                            for (int _17612 = -1; _17612 <= 1; )
                                            {
                                                float4 _7417 = float4(_7325.xy + (float2(float(_17602), float(_17612)) * _7071), _7390, _7324);
                                                _17614 += _1929.sample_compare(_1929Smplr, _7417.xy, uint(rint(_7417.z)), _7324);
                                                _17612++;
                                                continue;
                                            }
                                        }
                                        float _7431 = _17603 * 0.111111111938953399658203125;
                                        float _17604;
                                        if (((_17594 + 2) == _338._m29[_17417]._m3) && _7226)
                                        {
                                            _17604 = mix(1.0, _7431, fast::clamp(_7342 / _338._m29[_17417]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17604 = _7431;
                                        }
                                        _17608 = mix(_17604, _17597, _7096);
                                    }
                                    else
                                    {
                                        float _17609;
                                        if (_7226)
                                        {
                                            _17609 = mix(1.0, _17597, _7096);
                                        }
                                        else
                                        {
                                            _17609 = _17597;
                                        }
                                        _17608 = _17609;
                                    }
                                    _17607 = _17608;
                                }
                                else
                                {
                                    _17607 = _17597;
                                }
                                _17619 = _17607;
                                _17610 = true;
                                break;
                            }
                            else
                            {
                                _17619 = _17623;
                                _17610 = false;
                                break;
                            }
                        }
                        if (_17610)
                        {
                            _17618 = _17619;
                            break;
                        }
                        _17618 = 1.0;
                        break;
                    } while(false);
                    float _6946 = _17637 * _17618;
                    if (_6946 <= 0.0)
                    {
                        _18393 = _17618;
                        _18248 = _17419;
                        _18247 = _17418;
                        continue;
                    }
                    float3 _7451 = (_338._m29[_17417]._m1.xyz * _338._m29[_17417]._m1.w) * _338._m13;
                    float3 _7464 = powr(fast::max(mix(float3(dot(_7451, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7451, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18393 = _17618;
                    _18248 = _17419 + ((_7464 * _17591) * _6946);
                    _18247 = _17418 + (((_7464 * _6946) * _15846.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6900 + _3628), _17349)), _17348.w));
                }
                _17445 = _17349;
                _17441 = _15846;
                _17426 = _17418;
                _17421 = _17419;
                _17420 = _4735;
            }
            else
            {
                _17445 = _16455;
                _17441 = _16480;
                _17426 = float3(0.0);
                _17421 = float3(0.0);
                _17420 = float3(0.0);
            }
            float3 _17435;
            float3 _17436;
            float3 _17437;
            if (_4264 > 0.0)
            {
                float3 _4302 = float3(_4264);
                bool _7516;
                if (_3643)
                {
                    _7516 = (_1041._m7 & 120) == 0;
                }
                else
                {
                    _7516 = _3643;
                }
                float3 _7519 = fast::normalize(_3623._m1);
                float3 _17423;
                _17423 = float3(0.0);
                float3 _18249;
                for (int _17422 = 0; _17422 < _338._m27; _17423 = _18249, _17422++)
                {
                    float _7532 = dot(_338._m29[_17422]._m0.xyz, _7519);
                    float _17569;
                    if (_7516)
                    {
                        _17569 = fast::max(0.0, _7532);
                    }
                    else
                    {
                        _17569 = abs(_7532);
                    }
                    if (_17569 <= 0.0)
                    {
                        _18249 = _17423;
                        continue;
                    }
                    float _17571;
                    if (_338._m29[_17422]._m5 > 0.0)
                    {
                        _17571 = mix(1.0, _1814.sample(_1814Smplr, (((_3623._m0.xy + (_338._m41.xy * (_338._m41.z - _3623._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17422]._m5 * fast::clamp(1.0 - ((_3623._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17571 = 1.0;
                    }
                    float _17584;
                    if (_17571 > 0.0)
                    {
                        float _17574;
                        do
                        {
                            int _7648 = _338._m29[_17422]._m3 - 1;
                            if (_7648 < 0)
                            {
                                _17574 = 1.0;
                                break;
                            }
                            float4 _7729 = _338._m29[_17422]._m7[_7648] * float4(_3623._m0 + (_7519 * _338._m29[_17422]._m2[_7648 / 4][spvSMod(_7648, 4)]), 1.0);
                            float _7732 = _7729.x * 0.5;
                            float _7733 = _7732 + 0.5;
                            float _7736 = _7729.y * 0.5;
                            float _7737 = 0.5 - _7736;
                            float _7739 = _7729.z;
                            float _7757 = fast::min(fast::min(_7733, _7737), fast::min(0.5 - _7732, _7736 + 0.5)) - ((float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7757, 0.0) || _7757 < 0.0))
                            {
                                _17574 = 1.0;
                                break;
                            }
                            float4 _7684 = float4(_7733, _7737, float(_338._m29[_17422]._m4 + _7648), _7739);
                            float _7686 = _1929.sample_compare(_1929Smplr, _7684.xy, uint(rint(_7684.z)), _7739);
                            float _17573;
                            if (_338._m29[_17422]._m6 > 0.0)
                            {
                                _17573 = mix(1.0, _7686, fast::clamp(_7757 / _338._m29[_17422]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17573 = _7686;
                            }
                            _17574 = _17573;
                            break;
                        } while(false);
                        _17584 = _17571 * _17574;
                    }
                    else
                    {
                        _17584 = _17571;
                    }
                    float3 _7779 = (_338._m29[_17422]._m1.xyz * _338._m29[_17422]._m1.w) * _338._m13;
                    _18249 = _17423 + ((powr(fast::max(mix(float3(dot(_7779, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7779, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17569) * _17584);
                }
                _17437 = mix(_17420, _3623._m9, _4302);
                _17436 = mix(_17421, _3623._m10 + _17423, _4302);
                _17435 = _17426 * (1.0 - _4264);
            }
            else
            {
                _17437 = _17420;
                _17436 = _17421;
                _17435 = _17426;
            }
            bool _7818;
            float _17488;
            do
            {
                _7818 = _338._m42.x <= 0.0;
                if (_7818)
                {
                    _17488 = 1.0;
                    break;
                }
                float _17484;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _17484 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _17484 = gl_FragCoord.z;
                }
                float _7848 = (_338._m9.x * _338._m9.y) / ((_17484 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                int2 _7851 = int2(_1542.get_width(), _1542.get_height());
                float2 _7863 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_7851)) - float2(0.5);
                int2 _7866 = int2(floor(_7863));
                float2 _7870 = _7863 - float2(_7866);
                float _7873 = (0.02999999932944774627685546875 * _7848) + 0.0500000007450580596923828125;
                float _17486;
                float _17487;
                _17487 = 0.0;
                _17486 = 0.0;
                for (int _17485 = 0; _17485 < 4; )
                {
                    int2 _7883 = int2(_17485 & 1, _17485 >> 1);
                    float4 _7893 = _1542.read(uint2(clamp(_7866 + _7883, int2(0), _7851 - int2(1))), 0);
                    float2 _7900 = mix(float2(1.0) - _7870, _7870, float2(_7883));
                    float _7906 = (_7893.y - _7848) / _7873;
                    float _7916 = 1.0 + (_7906 * _7906);
                    float _7922 = ((_7900.x * _7900.y) + 0.001000000047497451305389404296875) / (_7916 * _7916);
                    _17487 += _7922;
                    _17486 += (_7893.x * _7922);
                    _17485++;
                    continue;
                }
                _17488 = _17486 / _17487;
                break;
            } while(false);
            float4 _3778 = out.m_3617;
            float3 _7961 = powr(fast::max((powr(fast::max(_3778.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_17437 * (1.0 - (in.m_3456 * _338._m16))) * _17488) + _17436)) + _17435, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3617.x = _7961.x;
            out.m_3617.y = _7961.y;
            out.m_3617.z = _7961.z;
            if (_1041._m31 > 0.0)
            {
                float3 _17546;
                do
                {
                    float _7989 = 1.0 - _4264;
                    if (_7989 <= 0.0)
                    {
                        _17546 = out.m_3617.xyz;
                        break;
                    }
                    float3x3 _8004 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz));
                    float3 _8011 = _8004 * reflect(-_3628, _17445);
                    float _8083 = _8011.z;
                    float _8109 = fast::max(dot(_8011, _338._m31.xyz), 0.0);
                    float _8113 = 1.0 - abs(_8083);
                    float _17538;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _17538 = 0.0;
                            break;
                        }
                        float3 _8168 = fast::normalize(_8011);
                        float _8170 = _8168.z;
                        float _17537;
                        if (_8170 > 0.0)
                        {
                            float3 _8234 = -(_8004 * _338._m2[3].xyz);
                            float _8174 = _8234.z;
                            _17537 = fast::clamp((fast::max(_338._m35 - _8174, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8174, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_8170 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17537 = 1.0;
                        }
                        _17538 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _8170))) * mix(_17537, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _17540;
                    _17540 = float3(0.0);
                    for (int _17539 = 0; _17539 < _338._m27; )
                    {
                        float3 _8298 = (_338._m29[_17539]._m1.xyz * _338._m29[_17539]._m1.w) * _338._m13;
                        _17540 += (powr(fast::max(mix(float3(dot(_8298, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8298, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17539]._m0.z, 0.0));
                        _17539++;
                        continue;
                    }
                    float _8035 = 1.0 - fast::clamp(dot(_17445, _3628), 0.0, 1.0);
                    float _8038 = _8035 * _8035;
                    float3 _8042 = fast::min(_17441.xyz, float3(1.0));
                    float _17545;
                    do
                    {
                        if (_7818)
                        {
                            _17545 = 1.0;
                            break;
                        }
                        float _17541;
                        if (gl_FragCoord.z >= 0.89999997615814208984375)
                        {
                            _17541 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                        }
                        else
                        {
                            _17541 = gl_FragCoord.z;
                        }
                        float _8367 = (_338._m9.x * _338._m9.y) / ((_17541 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                        int2 _8370 = int2(_1542.get_width(), _1542.get_height());
                        float2 _8382 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_8370)) - float2(0.5);
                        int2 _8385 = int2(floor(_8382));
                        float2 _8389 = _8382 - float2(_8385);
                        float _8392 = (0.02999999932944774627685546875 * _8367) + 0.0500000007450580596923828125;
                        float _17543;
                        float _17544;
                        _17544 = 0.0;
                        _17543 = 0.0;
                        for (int _17542 = 0; _17542 < 4; )
                        {
                            int2 _8402 = int2(_17542 & 1, _17542 >> 1);
                            float4 _8412 = _1542.read(uint2(clamp(_8385 + _8402, int2(0), _8370 - int2(1))), 0);
                            float2 _8419 = mix(float2(1.0) - _8389, _8389, float2(_8402));
                            float _8425 = (_8412.y - _8367) / _8392;
                            float _8435 = 1.0 + (_8425 * _8425);
                            float _8441 = ((_8419.x * _8419.y) + 0.001000000047497451305389404296875) / (_8435 * _8435);
                            _17544 += _8441;
                            _17543 += (_8412.x * _8441);
                            _17542++;
                            continue;
                        }
                        _17545 = _17543 / _17544;
                        break;
                    } while(false);
                    float3 _8468 = fast::max(powr(fast::max(out.m_3617.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_8042 + ((float3(1.0) - _8042) * ((_8038 * _8038) * _8035))) * mix(_17540 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_911.sample(_911Smplr, float3(-_8011.x, _8011.y, _8083), level(fast::clamp(7.0 - log2(_17441.w + 1.0), 0.0, 6.0))).xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8109 * _8109) * _8109) * _8109) * _8113) * _8113) + (0.5 * powr(_8109, 64.0)))), _338._m6.xyz, float3(fast::max(_17538, _338._m6.w * _338._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8083)))) * _17545) * _1041._m31) * _7989), float3(0.0));
                    _17546 = powr(_8468, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3617.x = _17546.x;
                out.m_3617.y = _17546.y;
                out.m_3617.z = _17546.z;
            }
            float4 _3808 = out.m_3617;
            float _8477 = _338._m6.w * _338._m34;
            float3 _8551 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
            float3 _8552 = -_8551;
            float _8504 = _8552.z;
            float _8508 = fast::min(_8504, _3623._m0.z);
            float _8512 = fast::max(_8504, _3623._m0.z);
            float _8515 = _8512 - _8508;
            float _17555;
            if (_8515 > 1.0)
            {
                _17555 = ((fast::min(_8512, _338._m35) - fast::min(_8508, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_8508, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_8512, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _8515;
            }
            else
            {
                _17555 = exp((-fast::max((0.5 * (_8508 + _8512)) - _338._m35, 0.0)) / _338._m37);
            }
            float3 _3821 = mix(_3808.xyz, _338._m6.xyz, float3(_8477 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3633 * mix(_17555, 1.0, _338._m36))));
            out.m_3617.x = _3821.x;
            out.m_3617.y = _3821.y;
            out.m_3617.z = _3821.z;
            if (_338._m42.z > 0.0)
            {
                float _17560;
                do
                {
                    if (_7818)
                    {
                        _17560 = 1.0;
                        break;
                    }
                    float _17556;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _17556 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _17556 = gl_FragCoord.z;
                    }
                    float _8676 = (_338._m9.x * _338._m9.y) / ((_17556 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _8679 = int2(_1542.get_width(), _1542.get_height());
                    float2 _8691 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_8679)) - float2(0.5);
                    int2 _8694 = int2(floor(_8691));
                    float2 _8698 = _8691 - float2(_8694);
                    float _8701 = (0.02999999932944774627685546875 * _8676) + 0.0500000007450580596923828125;
                    float _17558;
                    float _17559;
                    _17559 = 0.0;
                    _17558 = 0.0;
                    for (int _17557 = 0; _17557 < 4; )
                    {
                        int2 _8711 = int2(_17557 & 1, _17557 >> 1);
                        float4 _8721 = _1542.read(uint2(clamp(_8694 + _8711, int2(0), _8679 - int2(1))), 0);
                        float2 _8728 = mix(float2(1.0) - _8698, _8698, float2(_8711));
                        float _8734 = (_8721.y - _8676) / _8701;
                        float _8744 = 1.0 + (_8734 * _8734);
                        float _8750 = ((_8728.x * _8728.y) + 0.001000000047497451305389404296875) / (_8744 * _8744);
                        _17559 += _8750;
                        _17558 += (_8721.x * _8750);
                        _17557++;
                        continue;
                    }
                    _17560 = _17558 / _17559;
                    break;
                } while(false);
                out.m_3617.x = _17560;
                out.m_3617.y = _17560;
                out.m_3617.z = _17560;
            }
            float _17565;
            do
            {
                if (_338._m6.w <= 0.0)
                {
                    _17565 = 0.0;
                    break;
                }
                float _17561;
                do
                {
                    if (_338._m28.y <= 0.0)
                    {
                        _17561 = 0.0;
                        break;
                    }
                    _17561 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_8552, _3623._m0));
                    break;
                } while(false);
                float _17564;
                do
                {
                    if (_338._m7.w <= 0.0)
                    {
                        _17564 = 0.0;
                        break;
                    }
                    float _17563;
                    _17563 = 0.0;
                    for (int _17562 = 0; _17562 < 16; )
                    {
                        float2 _8867 = mix(_8552.xy, _3623._m0.xy, float2((float(_17562) + 0.5) * 0.0625));
                        float2 _8878 = fast::min(_8867 - _338._m8.xy, _338._m8.zw - _8867);
                        _17563 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_8878.x, _8878.y)));
                        _17562++;
                        continue;
                    }
                    _17564 = 1.0 - exp(-(((_17563 * 0.375) * distance(_8552.xy, _3623._m0.xy)) / _338._m7.w));
                    break;
                } while(false);
                _17565 = _338._m6.w * fast::max(_17561, _17564);
                break;
            } while(false);
            if (_17565 > 0.0)
            {
                float4 _3850 = out.m_3617;
                float3 _8918 = fast::normalize(_3623._m0 + _8551);
                float4 _8952 = _911.sample(_911Smplr, float3(-_8918.x, _8918.yz));
                float _8975 = fast::max(dot(_8918, _338._m31.xyz), 0.0);
                float _8979 = 1.0 - abs(_8918.z);
                float _17567;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _17567 = 0.0;
                        break;
                    }
                    float3 _9034 = fast::normalize(_8918);
                    float _9036 = _9034.z;
                    float _17566;
                    if (_9036 > 0.0)
                    {
                        _17566 = fast::clamp((fast::max(_338._m35 - _8504, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8504, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_9036 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17566 = 1.0;
                    }
                    _17567 = (_8477 * (1.0 - smoothstep(0.0, _338._m7.z, _9036))) * mix(_17566, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _3858 = mix(_3850.xyz, mix((_8952.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8975 * _8975) * _8975) * _8975) * _8979) * _8979) + (0.5 * powr(_8975, 64.0)))), _338._m6.xyz, float3(fast::max(_17567, _338._m6.w * _338._m30.w))), float3(_17565));
                out.m_3617.x = _3858.x;
                out.m_3617.y = _3858.y;
                out.m_3617.z = _3858.z;
            }
        }
        else
        {
            float4 _16428;
            if ((_1041._m14 & 33554432) == 33554432)
            {
                float3 _9166 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _9167 = -_9166;
                float3 _9122 = fast::normalize(_3623._m0 + _9166);
                float3 _9127 = faceforward(fast::normalize(_3623._m1), _9122, _3623._m1);
                float _9132 = fast::clamp(1.0 + dot(_9127, _9122), 0.0, 1.0);
                float3 _9135 = reflect(_9122, _9127);
                float4 _9183 = _911.sample(_911Smplr, float3(-_9135.x, _9135.yz));
                float _9206 = fast::max(dot(_9135, _338._m31.xyz), 0.0);
                float _9210 = 1.0 - abs(_9135.z);
                float _16427;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _16427 = 0.0;
                        break;
                    }
                    float3 _9265 = fast::normalize(_9135);
                    float _9267 = _9265.z;
                    float _16426;
                    if (_9267 > 0.0)
                    {
                        float _9271 = _9167.z;
                        _16426 = fast::clamp((fast::max(_338._m35 - _9271, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_9271, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_9267 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16426 = 1.0;
                    }
                    _16427 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _9267))) * mix(_16426, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _9194 = mix((_9183.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_9206 * _9206) * _9206) * _9206) * _9210) * _9210) + (0.5 * powr(_9206, 64.0)))), _338._m6.xyz, float3(fast::max(_16427, _338._m6.w * _338._m30.w)));
                _16428 = float4(_9194, mix(0.07999999821186065673828125, 1.0, (((_9132 * _9132) * _9132) * _9132) * _9132)) * _3623._m8;
            }
            else
            {
                float4 _16425;
                do
                {
                    if ((_1041._m14 & 2048) == 2048)
                    {
                        _16425 = mix(_1178.sample(_1178Smplr, _3623._m6), _1182.sample(_1182Smplr, _3623._m6), float4(_1041._m21));
                        break;
                    }
                    _16425 = _1178.sample(_1178Smplr, _3623._m6);
                    break;
                } while(false);
                _16428 = _16425 * _3623._m8;
            }
            float4 _16431;
            if (_338._m26 == 2)
            {
                float3 _16429;
                do
                {
                    int3 _9429 = clamp(int3(floor(((_3623._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _9456 = (((((_9429.z * int(_338._m5._m3.y)) + _9429.y) * int(_338._m5._m3.x)) + _9429.x) * 2) + 1;
                    if (_1391._m0[_9456] < 3)
                    {
                        _16429 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_9456] < 6)
                        {
                            _16429 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_9456] < 9)
                            {
                                _16429 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16429 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9378 = _16429 * (0.5 + dot(_16428.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16121 = _16428;
                _16121.x = _9378.x;
                _16121.y = _9378.y;
                _16121.z = _9378.z;
                _16431 = _16121;
            }
            else
            {
                _16431 = _16428;
            }
            out.m_3617 = _16431;
            if ((_1041._m14 & 65536) == 65536)
            {
                float _9498 = fast::clamp((_3633 - _338._m17) * 0.0078125, 0.0, 1.0);
                float3 _16631;
                float3 _16632;
                float3 _16637;
                if (_9498 < 1.0)
                {
                    float4 _16559;
                    float3 _16560;
                    if ((_1041._m14 & 131072) == 131072)
                    {
                        _16560 = fast::normalize(_3623._m3);
                        _16559 = float4(_16431.xyz, powr(1.0 + _1041._m11, 4.0));
                    }
                    else
                    {
                        float3 _9630 = float3(_3623._m6, 1.0);
                        float3 _9641 = float3(_1041._m9, _1041._m9, 1.0);
                        float3 _9666 = float3(_3623._m6, 2.0);
                        float4 _9667 = _1016.sample(_1016Smplr, _9666.xy, uint(rint(_9666.z)));
                        float3 _9672 = _9667.xyz * _1041._m10;
                        float4 _16127;
                        _16127.x = _9672.x;
                        _16127.y = _9672.y;
                        _16127.z = _9672.z;
                        float2 _9699;
                        _9699.x = _1016.calculate_clamped_lod(_1016Smplr, _3623._m6);
                        _9699.y = _1016.calculate_unclamped_lod(_1016Smplr, _3623._m6);
                        float _9721 = powr(1.0 + (_1041._m11 * _9667.w), 4.0);
                        _16560 = fast::normalize(float3x3(_3623._m4, _3623._m5, _3623._m3) * (((_1016.sample(_1016Smplr, _9630.xy, uint(rint(_9630.z))).xyz * 2.0) - float3(1.0)) * _9641));
                        _16559 = float4(_16127.xyz * powr((_9721 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9721 * fast::min(1.0 / (1.0 + (_9721 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9630.xy, uint(rint(_9630.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9641), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9721 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9630.xy, uint(rint(_9630.z)), level(fast::max(1.0, _9699.x))).xyz * 2.0) - float3(1.0)) * _9641), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9792 = powr(fast::max(_16559.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _16142;
                    _16142.x = _9792.x;
                    _16142.y = _9792.y;
                    _16142.z = _9792.z;
                    float _9800 = fract(sin(dot(_3623._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9510 = sin(_9800);
                    float _9512 = cos(_9800);
                    float3 _9915 = fast::normalize(_3623._m1);
                    float _9936 = 0.5 * _9915.z;
                    float4 _9974 = _1480.sample(_1480Smplr, _3623._m7);
                    float4 _9981 = _1480.sample(_1480Smplr, _3623._m7);
                    float _9946 = fast::max(0.25, _9974.y) * (1.0 - (_9981.x * _338._m16));
                    float3 _16562;
                    _16562 = float3(0.0);
                    for (int _16561 = 0; _16561 < _338._m27; )
                    {
                        float3 _10034 = (_338._m29[_16561]._m1.xyz * _338._m29[_16561]._m1.w) * _338._m13;
                        _16562 += (powr(fast::max(mix(float3(dot(_10034, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10034, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_16561]._m0.z, 0.0));
                        _16561++;
                        continue;
                    }
                    float3 _9969 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _9915, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _9946, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9936)) + (((_16562 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9946), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9936));
                    float3 _16574;
                    float3 _16577;
                    if (_338._m23 == 0)
                    {
                        int3 _10075 = clamp(int3(floor(((_3623._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                        int _10096 = ((((_10075.z * int(_338._m5._m3.y)) + _10075.y) * int(_338._m5._m3.x)) + _10075.x) * 2;
                        int _10102 = _10096 + 1;
                        float3 _16575;
                        float3 _16578;
                        _16578 = float3(0.0);
                        _16575 = float3(0.0);
                        float3 _17249;
                        float3 _17250;
                        for (int _16563 = 0; _16563 < _1391._m0[_10102]; _16578 = _17250, _16575 = _17249, _16563++)
                        {
                            int _9845 = _1391._m0[_10096] + _16563;
                            do
                            {
                                float3 _10139 = _3009._m1[_1408._m0[_9845]]._m0.xyz - _3623._m0;
                                float _10148 = fast::clamp(1.0 - (length(_10139) / _3009._m1[_1408._m0[_9845]]._m0.w), 0.0, 1.0);
                                if (_10148 <= 0.0)
                                {
                                    _17250 = _16578;
                                    _17249 = _16575;
                                    break;
                                }
                                float3 _10162 = fast::normalize(_338._m2 * float4(_10139, 0.0)).xyz;
                                float _10177 = dot(_10162, _16560);
                                float _17097;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _17097 = abs(_10177);
                                }
                                else
                                {
                                    _17097 = fast::max(0.0, _10177);
                                }
                                if ((_10148 * _17097) <= 0.0)
                                {
                                    _17250 = _16578;
                                    _17249 = _16575;
                                    break;
                                }
                                float3 _10249 = (_3009._m1[_1408._m0[_9845]]._m1.xyz * _3009._m1[_1408._m0[_9845]]._m1.w) * _338._m13;
                                float3 _10262 = powr(fast::max(mix(float3(dot(_10249, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10249, float3(_338._m14)) * _10148, float3(0.0)), float3(2.2000000476837158203125));
                                float _17155;
                                do
                                {
                                    if (_3009._m1[_1408._m0[_9845]]._m2.x < 0.0)
                                    {
                                        _17155 = 1.0;
                                        break;
                                    }
                                    float2 _10325 = float2(int2(_2359.get_width(), _2359.get_height()));
                                    float2 _10332 = _3009._m1[_1408._m0[_9845]]._m2 / _10325;
                                    float3 _10342 = _3623._m0 - _3009._m1[_1408._m0[_9845]]._m0.xyz;
                                    float _10354 = ((_3009._m1[_1408._m0[_9845]]._m0.w * 3.0) * (length(_10342) / _3009._m1[_1408._m0[_9845]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10376 = (_3623._m0 + ((_3623._m1 * _10354) * (1.0 - fast::max(dot(_3623._m1, fast::normalize(-_10342)), 0.0)))) - _3009._m1[_1408._m0[_9845]]._m0.xyz;
                                    float _10382 = length(_10376) / _3009._m1[_1408._m0[_9845]]._m0.w;
                                    float3 _10513 = abs(_10376);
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
                                    int _17100;
                                    if (_10526)
                                    {
                                        _17100 = (_10376.x > 0.0) ? 0 : 1;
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
                                        int _17102;
                                        if (_10560)
                                        {
                                            _17102 = (_10376.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17102 = (_10376.z > 0.0) ? 4 : 5;
                                        }
                                        _17100 = _17102;
                                    }
                                    float3 _17105;
                                    float3 _17110;
                                    if (_17100 == 0)
                                    {
                                        _17110 = float3(0.0, -1.0, 0.0);
                                        _17105 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17106;
                                        float3 _17111;
                                        if (_17100 == 1)
                                        {
                                            _17111 = float3(0.0, -1.0, 0.0);
                                            _17106 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17107;
                                            float3 _17112;
                                            if (_17100 == 2)
                                            {
                                                _17112 = float3(0.0, 0.0, 1.0);
                                                _17107 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10624 = _17100 == 3;
                                                float3 _17108;
                                                if (_10624)
                                                {
                                                    _17108 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17108 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17100 == 4));
                                                }
                                                _17112 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10624));
                                                _17107 = _17108;
                                            }
                                            _17111 = _17112;
                                            _17106 = _17107;
                                        }
                                        _17110 = _17111;
                                        _17105 = _17106;
                                    }
                                    float2 _10394 = float2(0.5) / _10325;
                                    float2 _10397 = _10332 + _10394;
                                    float2 _10403 = (_10332 + float2(0.03125)) - _10394;
                                    float _10410 = _10148 * fast::clamp(1.0 - (_3633 * 0.00048828125), 0.0, 1.0);
                                    int _17115;
                                    if (_10410 > 0.300000011920928955078125)
                                    {
                                        _17115 = 1;
                                    }
                                    else
                                    {
                                        _17115 = (_10410 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10423 = max(1, (_338._m18 / _17115));
                                    float _17117;
                                    _17117 = 0.0;
                                    float _10497;
                                    for (int _17116 = 0; _17116 < _10423; _17117 = _10497, _17116++)
                                    {
                                        float3 _10469 = _10376 + (((_17105 * ((_9512 * _2626[_17116].x) - (_9510 * _2626[_17116].y))) - (_17110 * ((_9510 * _2626[_17116].x) + (_9512 * _2626[_17116].y)))) * _10354);
                                        float3 _10641 = abs(_10469);
                                        float _10643 = _10641.x;
                                        float _10645 = _10641.y;
                                        bool _10646 = _10643 >= _10645;
                                        bool _10654;
                                        if (_10646)
                                        {
                                            _10654 = _10643 >= _10641.z;
                                        }
                                        else
                                        {
                                            _10654 = _10646;
                                        }
                                        float _17118;
                                        float _17123;
                                        float _17128;
                                        int _17133;
                                        if (_10654)
                                        {
                                            bool _10660 = _10469.x > 0.0;
                                            float _17119;
                                            if (_10660)
                                            {
                                                _17119 = -_10469.z;
                                            }
                                            else
                                            {
                                                _17119 = _10469.z;
                                            }
                                            _17133 = _10660 ? 0 : 1;
                                            _17128 = _10643;
                                            _17123 = -_10469.y;
                                            _17118 = _17119;
                                        }
                                        else
                                        {
                                            bool _10680 = _10645 >= _10643;
                                            bool _10688;
                                            if (_10680)
                                            {
                                                _10688 = _10645 >= _10641.z;
                                            }
                                            else
                                            {
                                                _10688 = _10680;
                                            }
                                            float _17120;
                                            float _17125;
                                            float _17130;
                                            int _17135;
                                            if (_10688)
                                            {
                                                bool _10694 = _10469.y > 0.0;
                                                float _17126;
                                                if (_10694)
                                                {
                                                    _17126 = _10469.z;
                                                }
                                                else
                                                {
                                                    _17126 = -_10469.z;
                                                }
                                                _17135 = _10694 ? 2 : 3;
                                                _17130 = _10645;
                                                _17125 = _17126;
                                                _17120 = _10469.x;
                                            }
                                            else
                                            {
                                                bool _10712 = _10469.z > 0.0;
                                                float _17122;
                                                if (_10712)
                                                {
                                                    _17122 = _10469.x;
                                                }
                                                else
                                                {
                                                    _17122 = -_10469.x;
                                                }
                                                _17135 = _10712 ? 4 : 5;
                                                _17130 = _10641.z;
                                                _17125 = -_10469.y;
                                                _17120 = _17122;
                                            }
                                            _17133 = _17135;
                                            _17128 = _17130;
                                            _17123 = _17125;
                                            _17118 = _17120;
                                        }
                                        float2 _10737 = (float2(_17118, _17123) / float2(2.0 * _17128)) + float2(0.5);
                                        _10737.y = 1.0 - _10737.y;
                                        float3 _10493 = float3(fast::clamp(_10332 + (_10737 * float2(0.03125)), _10397, _10403), _10382);
                                        float _17138;
                                        do
                                        {
                                            if (_17133 == 0)
                                            {
                                                _17138 = _2359.sample_compare(_2359Smplr, _10493.xy, _10382);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17133 == 1)
                                                {
                                                    _17138 = _2370.sample_compare(_2370Smplr, _10493.xy, _10382);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17133 == 2)
                                                    {
                                                        _17138 = _2381.sample_compare(_2381Smplr, _10493.xy, _10382);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17133 == 3)
                                                        {
                                                            _17138 = _2392.sample_compare(_2392Smplr, _10493.xy, _10382);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17133 == 4)
                                                            {
                                                                _17138 = _2403.sample_compare(_2403Smplr, _10493.xy, _10382);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17138 = _2410.sample_compare(_2410Smplr, _10493.xy, _10382);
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
                                        _10497 = _17117 + _17138;
                                    }
                                    _17155 = _17117 / float(_10423);
                                    break;
                                } while(false);
                                if (_17155 <= 0.0)
                                {
                                    _17250 = _16578;
                                    _17249 = _16575;
                                    break;
                                }
                                _17250 = _16578 + ((_10262 * _17097) * _17155);
                                _17249 = _16575 + (((_10262 * _17155) * _16142.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10162 + _3628), _16560)), _16559.w));
                                break;
                            } while(false);
                        }
                        _16577 = _16578;
                        _16574 = _16575;
                    }
                    else
                    {
                        _16577 = float3(0.0);
                        _16574 = float3(0.0);
                    }
                    float3 _16573;
                    float3 _16576;
                    _16576 = _16577;
                    _16573 = _16574;
                    spvUnsafeArray<uint4, 4> _9813;
                    float3 _18069;
                    float3 _18070;
                    for (int _16564 = 0; _16564 < _3039._m0; _16576 = _18070, _16573 = _18069, _16564++)
                    {
                        _9813[0] = _3046._m0[0u];
                        _9813[1] = _3046._m0[1u];
                        _9813[2] = _3046._m0[2u];
                        _9813[3] = _3046._m0[3u];
                        if ((_9813[_16564 >> 7][(_16564 >> 5) & 3] & (1u << uint(_16564 & 31))) != 0u)
                        {
                            float3 _17069;
                            float3 _17070;
                            do
                            {
                                float3 _10863 = _3039._m1[_16564]._m0.xyz - _3623._m0;
                                float _10872 = fast::clamp(1.0 - (length(_10863) / _3039._m1[_16564]._m0.w), 0.0, 1.0);
                                if (_10872 <= 0.0)
                                {
                                    _17070 = _16576;
                                    _17069 = _16573;
                                    break;
                                }
                                float3 _10886 = fast::normalize(_338._m2 * float4(_10863, 0.0)).xyz;
                                float _10901 = dot(_10886, _16560);
                                float _16917;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _16917 = abs(_10901);
                                }
                                else
                                {
                                    _16917 = fast::max(0.0, _10901);
                                }
                                if ((_10872 * _16917) <= 0.0)
                                {
                                    _17070 = _16576;
                                    _17069 = _16573;
                                    break;
                                }
                                float3 _10973 = (_3039._m1[_16564]._m1.xyz * _3039._m1[_16564]._m1.w) * _338._m13;
                                float3 _10986 = powr(fast::max(mix(float3(dot(_10973, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10973, float3(_338._m14)) * _10872, float3(0.0)), float3(2.2000000476837158203125));
                                float _16975;
                                do
                                {
                                    if (_3039._m1[_16564]._m2.x < 0.0)
                                    {
                                        _16975 = 1.0;
                                        break;
                                    }
                                    float2 _11049 = float2(int2(_2359.get_width(), _2359.get_height()));
                                    float2 _11056 = _3039._m1[_16564]._m2 / _11049;
                                    float3 _11066 = _3623._m0 - _3039._m1[_16564]._m0.xyz;
                                    float _11078 = ((_3039._m1[_16564]._m0.w * 3.0) * (length(_11066) / _3039._m1[_16564]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11100 = (_3623._m0 + ((_3623._m1 * _11078) * (1.0 - fast::max(dot(_3623._m1, fast::normalize(-_11066)), 0.0)))) - _3039._m1[_16564]._m0.xyz;
                                    float _11106 = length(_11100) / _3039._m1[_16564]._m0.w;
                                    float3 _11237 = abs(_11100);
                                    float _11239 = _11237.x;
                                    float _11241 = _11237.y;
                                    bool _11242 = _11239 >= _11241;
                                    bool _11250;
                                    if (_11242)
                                    {
                                        _11250 = _11239 >= _11237.z;
                                    }
                                    else
                                    {
                                        _11250 = _11242;
                                    }
                                    int _16920;
                                    if (_11250)
                                    {
                                        _16920 = (_11100.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11276 = _11241 >= _11239;
                                        bool _11284;
                                        if (_11276)
                                        {
                                            _11284 = _11241 >= _11237.z;
                                        }
                                        else
                                        {
                                            _11284 = _11276;
                                        }
                                        int _16922;
                                        if (_11284)
                                        {
                                            _16922 = (_11100.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16922 = (_11100.z > 0.0) ? 4 : 5;
                                        }
                                        _16920 = _16922;
                                    }
                                    float3 _16925;
                                    float3 _16930;
                                    if (_16920 == 0)
                                    {
                                        _16930 = float3(0.0, -1.0, 0.0);
                                        _16925 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16926;
                                        float3 _16931;
                                        if (_16920 == 1)
                                        {
                                            _16931 = float3(0.0, -1.0, 0.0);
                                            _16926 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16927;
                                            float3 _16932;
                                            if (_16920 == 2)
                                            {
                                                _16932 = float3(0.0, 0.0, 1.0);
                                                _16927 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11348 = _16920 == 3;
                                                float3 _16928;
                                                if (_11348)
                                                {
                                                    _16928 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16928 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16920 == 4));
                                                }
                                                _16932 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11348));
                                                _16927 = _16928;
                                            }
                                            _16931 = _16932;
                                            _16926 = _16927;
                                        }
                                        _16930 = _16931;
                                        _16925 = _16926;
                                    }
                                    float2 _11118 = float2(0.5) / _11049;
                                    float2 _11121 = _11056 + _11118;
                                    float2 _11127 = (_11056 + float2(0.03125)) - _11118;
                                    float _11134 = _10872 * fast::clamp(1.0 - (_3633 * 0.00048828125), 0.0, 1.0);
                                    int _16935;
                                    if (_11134 > 0.300000011920928955078125)
                                    {
                                        _16935 = 1;
                                    }
                                    else
                                    {
                                        _16935 = (_11134 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11147 = max(1, (_338._m18 / _16935));
                                    float _16937;
                                    _16937 = 0.0;
                                    float _11221;
                                    for (int _16936 = 0; _16936 < _11147; _16937 = _11221, _16936++)
                                    {
                                        float3 _11193 = _11100 + (((_16925 * ((_9512 * _2626[_16936].x) - (_9510 * _2626[_16936].y))) - (_16930 * ((_9510 * _2626[_16936].x) + (_9512 * _2626[_16936].y)))) * _11078);
                                        float3 _11365 = abs(_11193);
                                        float _11367 = _11365.x;
                                        float _11369 = _11365.y;
                                        bool _11370 = _11367 >= _11369;
                                        bool _11378;
                                        if (_11370)
                                        {
                                            _11378 = _11367 >= _11365.z;
                                        }
                                        else
                                        {
                                            _11378 = _11370;
                                        }
                                        float _16938;
                                        float _16943;
                                        float _16948;
                                        int _16953;
                                        if (_11378)
                                        {
                                            bool _11384 = _11193.x > 0.0;
                                            float _16939;
                                            if (_11384)
                                            {
                                                _16939 = -_11193.z;
                                            }
                                            else
                                            {
                                                _16939 = _11193.z;
                                            }
                                            _16953 = _11384 ? 0 : 1;
                                            _16948 = _11367;
                                            _16943 = -_11193.y;
                                            _16938 = _16939;
                                        }
                                        else
                                        {
                                            bool _11404 = _11369 >= _11367;
                                            bool _11412;
                                            if (_11404)
                                            {
                                                _11412 = _11369 >= _11365.z;
                                            }
                                            else
                                            {
                                                _11412 = _11404;
                                            }
                                            float _16940;
                                            float _16945;
                                            float _16950;
                                            int _16955;
                                            if (_11412)
                                            {
                                                bool _11418 = _11193.y > 0.0;
                                                float _16946;
                                                if (_11418)
                                                {
                                                    _16946 = _11193.z;
                                                }
                                                else
                                                {
                                                    _16946 = -_11193.z;
                                                }
                                                _16955 = _11418 ? 2 : 3;
                                                _16950 = _11369;
                                                _16945 = _16946;
                                                _16940 = _11193.x;
                                            }
                                            else
                                            {
                                                bool _11436 = _11193.z > 0.0;
                                                float _16942;
                                                if (_11436)
                                                {
                                                    _16942 = _11193.x;
                                                }
                                                else
                                                {
                                                    _16942 = -_11193.x;
                                                }
                                                _16955 = _11436 ? 4 : 5;
                                                _16950 = _11365.z;
                                                _16945 = -_11193.y;
                                                _16940 = _16942;
                                            }
                                            _16953 = _16955;
                                            _16948 = _16950;
                                            _16943 = _16945;
                                            _16938 = _16940;
                                        }
                                        float2 _11461 = (float2(_16938, _16943) / float2(2.0 * _16948)) + float2(0.5);
                                        _11461.y = 1.0 - _11461.y;
                                        float3 _11217 = float3(fast::clamp(_11056 + (_11461 * float2(0.03125)), _11121, _11127), _11106);
                                        float _16958;
                                        do
                                        {
                                            if (_16953 == 0)
                                            {
                                                _16958 = _2359.sample_compare(_2359Smplr, _11217.xy, _11106);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16953 == 1)
                                                {
                                                    _16958 = _2370.sample_compare(_2370Smplr, _11217.xy, _11106);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16953 == 2)
                                                    {
                                                        _16958 = _2381.sample_compare(_2381Smplr, _11217.xy, _11106);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16953 == 3)
                                                        {
                                                            _16958 = _2392.sample_compare(_2392Smplr, _11217.xy, _11106);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16953 == 4)
                                                            {
                                                                _16958 = _2403.sample_compare(_2403Smplr, _11217.xy, _11106);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16958 = _2410.sample_compare(_2410Smplr, _11217.xy, _11106);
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
                                        _11221 = _16937 + _16958;
                                    }
                                    _16975 = _16937 / float(_11147);
                                    break;
                                } while(false);
                                if (_16975 <= 0.0)
                                {
                                    _17070 = _16576;
                                    _17069 = _16573;
                                    break;
                                }
                                _17070 = _16576 + ((_10986 * _16917) * _16975);
                                _17069 = _16573 + (((_10986 * _16975) * _16142.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10886 + _3628), _16560)), _16559.w));
                                break;
                            } while(false);
                            _18070 = _17070;
                            _18069 = _17069;
                        }
                        else
                        {
                            _18070 = _16576;
                            _18069 = _16573;
                        }
                    }
                    float3 _16627;
                    do
                    {
                        float4 _11637 = _1465.sample(_1465Smplr, _3623._m7);
                        float3 _11645 = ((_11637.xyz * 2.0) - float3(1.0)) * _338._m15;
                        float _11563 = length(_11645);
                        if (_11563 == 0.0)
                        {
                            _16627 = _16576;
                            break;
                        }
                        float _11589 = _11563 * ((dot(_3623._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _11645)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11589 == 0.0)
                        {
                            _16627 = _16576;
                            break;
                        }
                        float3 _11605 = (_3623._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                        float3 _11660 = floor(_11605);
                        float3 _11663 = _11605 - _11660;
                        float3 _11671 = (_11663 * _11663) * (float3(3.0) - (_11663 * 2.0));
                        float3 _11745 = fract(_11660 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11754 = _11745 + float3(dot(_11745, _11745.yxz + float3(19.1900005340576171875)));
                        float _11756 = _11754.x;
                        float _11758 = _11754.y;
                        float _11761 = _11754.z;
                        float3 _11788 = fract((_11660 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11797 = _11788 + float3(dot(_11788, _11788.yxz + float3(19.1900005340576171875)));
                        float _11799 = _11797.x;
                        float _11801 = _11797.y;
                        float _11804 = _11797.z;
                        float _11685 = _11671.x;
                        float3 _11831 = fract((_11660 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11840 = _11831 + float3(dot(_11831, _11831.yxz + float3(19.1900005340576171875)));
                        float _11842 = _11840.x;
                        float _11844 = _11840.y;
                        float _11847 = _11840.z;
                        float3 _11874 = fract((_11660 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11883 = _11874 + float3(dot(_11874, _11874.yxz + float3(19.1900005340576171875)));
                        float _11885 = _11883.x;
                        float _11887 = _11883.y;
                        float _11890 = _11883.z;
                        float _11703 = _11671.z;
                        float3 _11917 = fract((_11660 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11926 = _11917 + float3(dot(_11917, _11917.yxz + float3(19.1900005340576171875)));
                        float _11928 = _11926.x;
                        float _11930 = _11926.y;
                        float _11933 = _11926.z;
                        float3 _11960 = fract((_11660 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11969 = _11960 + float3(dot(_11960, _11960.yxz + float3(19.1900005340576171875)));
                        float _11971 = _11969.x;
                        float _11973 = _11969.y;
                        float _11976 = _11969.z;
                        float3 _12003 = fract((_11660 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12012 = _12003 + float3(dot(_12003, _12003.yxz + float3(19.1900005340576171875)));
                        float _12014 = _12012.x;
                        float _12016 = _12012.y;
                        float _12019 = _12012.z;
                        float3 _12046 = fract((_11660 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12055 = _12046 + float3(dot(_12046, _12046.yxz + float3(19.1900005340576171875)));
                        float _12057 = _12055.x;
                        float _12059 = _12055.y;
                        float _12062 = _12055.z;
                        float _11740 = mix(mix(mix(dot(_11663, float3(-1.0) + (fract(float3((_11756 + _11758) * _11761, (_11756 + _11761) * _11758, (_11758 + _11761) * _11756)) * 2.0)), dot(_11663 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11799 + _11801) * _11804, (_11799 + _11804) * _11801, (_11801 + _11804) * _11799)) * 2.0)), _11685), mix(dot(_11663 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11842 + _11844) * _11847, (_11842 + _11847) * _11844, (_11844 + _11847) * _11842)) * 2.0)), dot(_11663 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11885 + _11887) * _11890, (_11885 + _11890) * _11887, (_11887 + _11890) * _11885)) * 2.0)), _11685), _11703), mix(mix(dot(_11663 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11928 + _11930) * _11933, (_11928 + _11933) * _11930, (_11930 + _11933) * _11928)) * 2.0)), dot(_11663 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11971 + _11973) * _11976, (_11971 + _11976) * _11973, (_11973 + _11976) * _11971)) * 2.0)), _11685), mix(dot(_11663 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12014 + _12016) * _12019, (_12014 + _12019) * _12016, (_12016 + _12019) * _12014)) * 2.0)), dot(_11663 - float3(1.0), float3(-1.0) + (fract(float3((_12057 + _12059) * _12062, (_12057 + _12062) * _12059, (_12059 + _12062) * _12057)) * 2.0)), _11685), _11703), _11671.y);
                        _16627 = _16576 + fast::max(float3(0.0), ((_9969 + _16576) * _11589) * fast::clamp(powr(1.019999980926513671875 - abs(_11740), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12107 = (_1041._m7 & 112) != int(0u);
                    bool _12111 = (_1041._m7 & 8) != int(0u);
                    bool _12114 = _1041._m14 != 0;
                    float3 _16629;
                    float3 _16630;
                    _16630 = _16627;
                    _16629 = _16573;
                    float3 _18083;
                    float3 _18084;
                    float _18229;
                    float _16830;
                    for (int _16628 = 0; _16628 < _338._m27; _16830 = _18229, _16630 = _18084, _16629 = _18083, _16628++)
                    {
                        float3 _12134 = fast::normalize(_338._m2 * float4(_338._m29[_16628]._m0.xyz, 0.0)).xyz;
                        float _12138 = dot(_12134, _16560);
                        float _16798;
                        if ((_12107 || _12111) || _12114)
                        {
                            _16798 = abs(_12138);
                        }
                        else
                        {
                            _16798 = fast::max(0.0, _12138);
                        }
                        if (_16798 <= 0.0)
                        {
                            _18229 = _16830;
                            _18084 = _16630;
                            _18083 = _16629;
                            continue;
                        }
                        float _16846;
                        if (_338._m29[_16628]._m5 > 0.0)
                        {
                            float _12253 = mix(1.0, _1814.sample(_1814Smplr, (((_3623._m0.xy + (_338._m41.xy * (_338._m41.z - _3623._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16628]._m5 * fast::clamp(1.0 - ((_3623._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                            if (_12253 <= 0.0)
                            {
                                _18229 = _16830;
                                _18084 = _16630;
                                _18083 = _16629;
                                continue;
                            }
                            _16846 = _12253;
                        }
                        else
                        {
                            _16846 = 1.0;
                        }
                        float _16825;
                        do
                        {
                            if (_338._m29[_16628]._m3 == 0)
                            {
                                _16825 = 1.0;
                                break;
                            }
                            float2 _12305 = float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy);
                            bool _16817;
                            float _16826;
                            int _16801 = 0;
                            for (;;)
                            {
                                if (_16801 < _338._m29[_16628]._m3)
                                {
                                    int _12388 = _16801 / 4;
                                    int _12390 = spvSMod(_16801, 4);
                                    float4 _12406 = _338._m29[_16628]._m7[_16801] * float4(_3623._m0 + (_9915 * _338._m29[_16628]._m2[_12388][_12390]), 1.0);
                                    float _12409 = _12406.x * 0.5;
                                    float _12410 = _12409 + 0.5;
                                    float _12413 = _12406.y * 0.5;
                                    float _12414 = 0.5 - _12413;
                                    float _12416 = _12406.z;
                                    float3 _12417 = float3(_12410, _12414, _12416);
                                    float _12433 = _12305.x * 2.0;
                                    float _12434 = fast::min(fast::min(_12410, _12414), fast::min(0.5 - _12409, _12413 + 0.5)) - _12433;
                                    if ((isunordered(_12434, 0.0) || _12434 < 0.0))
                                    {
                                        _16801++;
                                        continue;
                                    }
                                    float _12482 = float(_338._m29[_16628]._m4 + _16801);
                                    int _16802;
                                    float _16803;
                                    _16803 = 0.0;
                                    _16802 = -1;
                                    float _16824;
                                    for (; _16802 <= 1; _16803 = _16824, _16802++)
                                    {
                                        _16824 = _16803;
                                        for (int _16822 = -1; _16822 <= 1; )
                                        {
                                            float4 _12509 = float4(_12417.xy + (float2(float(_16802), float(_16822)) * _12305), _12482, _12416);
                                            _16824 += _1929.sample_compare(_1929Smplr, _12509.xy, uint(rint(_12509.z)), _12416);
                                            _16822++;
                                            continue;
                                        }
                                    }
                                    float _12523 = _16803 * 0.111111111938953399658203125;
                                    int _12454 = _16801 + 1;
                                    bool _12460 = _338._m29[_16628]._m6 > 0.0;
                                    float _16804;
                                    if ((_12454 == _338._m29[_16628]._m3) && _12460)
                                    {
                                        _16804 = mix(1.0, _12523, fast::clamp(_12434 / _338._m29[_16628]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16804 = _12523;
                                    }
                                    float _12330 = _12434 * 10.0;
                                    bool _12332 = _12330 < 1.0;
                                    bool _12339;
                                    if (_12332)
                                    {
                                        _12339 = _12454 < _338._m29[_16628]._m3;
                                    }
                                    else
                                    {
                                        _12339 = _12332;
                                    }
                                    float _16814;
                                    if (_12339)
                                    {
                                        float4 _12548 = _338._m29[_16628]._m7[_12454] * float4(_3623._m0 + (_9915 * _338._m29[_16628]._m2[_12454 / 4][spvSMod(_12454, 4)]), 1.0);
                                        float _12551 = _12548.x * 0.5;
                                        float _12552 = _12551 + 0.5;
                                        float _12555 = _12548.y * 0.5;
                                        float _12556 = 0.5 - _12555;
                                        float _12558 = _12548.z;
                                        float3 _12559 = float3(_12552, _12556, _12558);
                                        float _12576 = fast::min(fast::min(_12552, _12556), fast::min(0.5 - _12551, _12555 + 0.5)) - _12433;
                                        float _16815;
                                        if (_12576 >= 0.0)
                                        {
                                            float _12624 = float(_338._m29[_16628]._m4 + _12454);
                                            int _16809;
                                            float _16810;
                                            _16810 = 0.0;
                                            _16809 = -1;
                                            float _16821;
                                            for (; _16809 <= 1; _16810 = _16821, _16809++)
                                            {
                                                _16821 = _16810;
                                                for (int _16819 = -1; _16819 <= 1; )
                                                {
                                                    float4 _12651 = float4(_12559.xy + (float2(float(_16809), float(_16819)) * _12305), _12624, _12558);
                                                    _16821 += _1929.sample_compare(_1929Smplr, _12651.xy, uint(rint(_12651.z)), _12558);
                                                    _16819++;
                                                    continue;
                                                }
                                            }
                                            float _12665 = _16810 * 0.111111111938953399658203125;
                                            float _16811;
                                            if (((_16801 + 2) == _338._m29[_16628]._m3) && _12460)
                                            {
                                                _16811 = mix(1.0, _12665, fast::clamp(_12576 / _338._m29[_16628]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16811 = _12665;
                                            }
                                            _16815 = mix(_16811, _16804, _12330);
                                        }
                                        else
                                        {
                                            float _16816;
                                            if (_12460)
                                            {
                                                _16816 = mix(1.0, _16804, _12330);
                                            }
                                            else
                                            {
                                                _16816 = _16804;
                                            }
                                            _16815 = _16816;
                                        }
                                        _16814 = _16815;
                                    }
                                    else
                                    {
                                        _16814 = _16804;
                                    }
                                    _16826 = _16814;
                                    _16817 = true;
                                    break;
                                }
                                else
                                {
                                    _16826 = _16830;
                                    _16817 = false;
                                    break;
                                }
                            }
                            if (_16817)
                            {
                                _16825 = _16826;
                                break;
                            }
                            _16825 = 1.0;
                            break;
                        } while(false);
                        float _12180 = _16846 * _16825;
                        if (_12180 <= 0.0)
                        {
                            _18229 = _16825;
                            _18084 = _16630;
                            _18083 = _16629;
                            continue;
                        }
                        float3 _12685 = (_338._m29[_16628]._m1.xyz * _338._m29[_16628]._m1.w) * _338._m13;
                        float3 _12698 = powr(fast::max(mix(float3(dot(_12685, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12685, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _18229 = _16825;
                        _18084 = _16630 + ((_12698 * _16798) * _12180);
                        _18083 = _16629 + (((_12698 * _12180) * _16142.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12134 + _3628), _16560)), _16559.w));
                    }
                    _16637 = _16629;
                    _16632 = _16630;
                    _16631 = _9969;
                }
                else
                {
                    _16637 = float3(0.0);
                    _16632 = float3(0.0);
                    _16631 = float3(0.0);
                }
                float3 _16646;
                float3 _16647;
                float3 _16648;
                if (_9498 > 0.0)
                {
                    float3 _9536 = float3(_9498);
                    bool _12750;
                    if (_3643)
                    {
                        _12750 = (_1041._m7 & 120) == 0;
                    }
                    else
                    {
                        _12750 = _3643;
                    }
                    float3 _12753 = fast::normalize(_3623._m1);
                    float3 _16634;
                    _16634 = float3(0.0);
                    float3 _18085;
                    for (int _16633 = 0; _16633 < _338._m27; _16634 = _18085, _16633++)
                    {
                        float _12766 = dot(_338._m29[_16633]._m0.xyz, _12753);
                        float _16776;
                        if (_12750)
                        {
                            _16776 = fast::max(0.0, _12766);
                        }
                        else
                        {
                            _16776 = abs(_12766);
                        }
                        if (_16776 <= 0.0)
                        {
                            _18085 = _16634;
                            continue;
                        }
                        float _16778;
                        if (_338._m29[_16633]._m5 > 0.0)
                        {
                            _16778 = mix(1.0, _1814.sample(_1814Smplr, (((_3623._m0.xy + (_338._m41.xy * (_338._m41.z - _3623._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16633]._m5 * fast::clamp(1.0 - ((_3623._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16778 = 1.0;
                        }
                        float _16791;
                        if (_16778 > 0.0)
                        {
                            float _16781;
                            do
                            {
                                int _12882 = _338._m29[_16633]._m3 - 1;
                                if (_12882 < 0)
                                {
                                    _16781 = 1.0;
                                    break;
                                }
                                float4 _12963 = _338._m29[_16633]._m7[_12882] * float4(_3623._m0 + (_12753 * _338._m29[_16633]._m2[_12882 / 4][spvSMod(_12882, 4)]), 1.0);
                                float _12966 = _12963.x * 0.5;
                                float _12967 = _12966 + 0.5;
                                float _12970 = _12963.y * 0.5;
                                float _12971 = 0.5 - _12970;
                                float _12973 = _12963.z;
                                float _12991 = fast::min(fast::min(_12967, _12971), fast::min(0.5 - _12966, _12970 + 0.5)) - ((float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12991, 0.0) || _12991 < 0.0))
                                {
                                    _16781 = 1.0;
                                    break;
                                }
                                float4 _12918 = float4(_12967, _12971, float(_338._m29[_16633]._m4 + _12882), _12973);
                                float _12920 = _1929.sample_compare(_1929Smplr, _12918.xy, uint(rint(_12918.z)), _12973);
                                float _16780;
                                if (_338._m29[_16633]._m6 > 0.0)
                                {
                                    _16780 = mix(1.0, _12920, fast::clamp(_12991 / _338._m29[_16633]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16780 = _12920;
                                }
                                _16781 = _16780;
                                break;
                            } while(false);
                            _16791 = _16778 * _16781;
                        }
                        else
                        {
                            _16791 = _16778;
                        }
                        float3 _13013 = (_338._m29[_16633]._m1.xyz * _338._m29[_16633]._m1.w) * _338._m13;
                        _18085 = _16634 + ((powr(fast::max(mix(float3(dot(_13013, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13013, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16776) * _16791);
                    }
                    _16648 = mix(_16631, _3623._m9, _9536);
                    _16647 = mix(_16632, _3623._m10 + _16634, _9536);
                    _16646 = _16637 * (1.0 - _9498);
                }
                else
                {
                    _16648 = _16631;
                    _16647 = _16632;
                    _16646 = _16637;
                }
                float _16699;
                do
                {
                    if (_338._m42.x <= 0.0)
                    {
                        _16699 = 1.0;
                        break;
                    }
                    float _16695;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16695 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16695 = gl_FragCoord.z;
                    }
                    float _13082 = (_338._m9.x * _338._m9.y) / ((_16695 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _13085 = int2(_1542.get_width(), _1542.get_height());
                    float2 _13097 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_13085)) - float2(0.5);
                    int2 _13100 = int2(floor(_13097));
                    float2 _13104 = _13097 - float2(_13100);
                    float _13107 = (0.02999999932944774627685546875 * _13082) + 0.0500000007450580596923828125;
                    float _16697;
                    float _16698;
                    _16698 = 0.0;
                    _16697 = 0.0;
                    for (int _16696 = 0; _16696 < 4; )
                    {
                        int2 _13117 = int2(_16696 & 1, _16696 >> 1);
                        float4 _13127 = _1542.read(uint2(clamp(_13100 + _13117, int2(0), _13085 - int2(1))), 0);
                        float2 _13134 = mix(float2(1.0) - _13104, _13104, float2(_13117));
                        float _13140 = (_13127.y - _13082) / _13107;
                        float _13150 = 1.0 + (_13140 * _13140);
                        float _13156 = ((_13134.x * _13134.y) + 0.001000000047497451305389404296875) / (_13150 * _13150);
                        _16698 += _13156;
                        _16697 += (_13127.x * _13156);
                        _16696++;
                        continue;
                    }
                    _16699 = _16697 / _16698;
                    break;
                } while(false);
                float4 _3944 = out.m_3617;
                float3 _13195 = powr(fast::max((powr(fast::max(_3944.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_16648 * (1.0 - (in.m_3456 * _338._m16))) * _16699) + _16647, float3(_1041._m19))) + (_16646 * _1041._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3617.x = _13195.x;
                out.m_3617.y = _13195.y;
                out.m_3617.z = _13195.z;
            }
            if ((_1041._m14 & 262144) == 262144)
            {
                float4 _3970 = out.m_3617;
                float3 _3972 = _3970.xyz + (_16431.xyz * _1041._m20);
                out.m_3617.x = _3972.x;
                out.m_3617.y = _3972.y;
                out.m_3617.z = _3972.z;
            }
            float4 _3980 = out.m_3617;
            float4 _16774;
            do
            {
                float _13328 = _338._m6.w * _338._m34;
                float3 _13402 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _13403 = -_13402;
                float _13355 = _13403.z;
                float _13359 = fast::min(_13355, _3623._m0.z);
                float _13363 = fast::max(_13355, _3623._m0.z);
                float _13366 = _13363 - _13359;
                float _16751;
                if (_13366 > 1.0)
                {
                    _16751 = ((fast::min(_13363, _338._m35) - fast::min(_13359, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_13359, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_13363, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _13366;
                }
                else
                {
                    _16751 = exp((-fast::max((0.5 * (_13359 + _13363)) - _338._m35, 0.0)) / _338._m37);
                }
                float _13342 = _13328 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3633 * mix(_16751, 1.0, _338._m36));
                float _16756;
                do
                {
                    if (_338._m6.w <= 0.0)
                    {
                        _16756 = 0.0;
                        break;
                    }
                    float _16752;
                    do
                    {
                        if (_338._m28.y <= 0.0)
                        {
                            _16752 = 0.0;
                            break;
                        }
                        _16752 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_13403, _3623._m0));
                        break;
                    } while(false);
                    float _16755;
                    do
                    {
                        if (_338._m7.w <= 0.0)
                        {
                            _16755 = 0.0;
                            break;
                        }
                        float _16754;
                        _16754 = 0.0;
                        for (int _16753 = 0; _16753 < 16; )
                        {
                            float2 _13570 = mix(_13403.xy, _3623._m0.xy, float2((float(_16753) + 0.5) * 0.0625));
                            float2 _13581 = fast::min(_13570 - _338._m8.xy, _338._m8.zw - _13570);
                            _16754 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_13581.x, _13581.y)));
                            _16753++;
                            continue;
                        }
                        _16755 = 1.0 - exp(-(((_16754 * 0.375) * distance(_13403.xy, _3623._m0.xy)) / _338._m7.w));
                        break;
                    } while(false);
                    _16756 = _338._m6.w * fast::max(_16752, _16755);
                    break;
                } while(false);
                float _16763;
                if ((_1041._m14 & 16777216) == 16777216)
                {
                    _16763 = 1.0 - smoothstep(_1041._m24, _1041._m25, _3633);
                }
                else
                {
                    _16763 = 1.0;
                }
                if ((_1041._m14 & 67108864) == 67108864)
                {
                    float3 _13237 = mix(_3980.xyz, _338._m6.xyz, float3(_13342));
                    float4 _16382;
                    _16382.x = _13237.x;
                    _16382.y = _13237.y;
                    _16382.z = _13237.z;
                    float3 _13621 = fast::normalize(_3623._m0 + _13402);
                    float4 _13655 = _911.sample(_911Smplr, float3(-_13621.x, _13621.yz));
                    float _13678 = fast::max(dot(_13621, _338._m31.xyz), 0.0);
                    float _13682 = 1.0 - abs(_13621.z);
                    float _16769;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16769 = 0.0;
                            break;
                        }
                        float3 _13737 = fast::normalize(_13621);
                        float _13739 = _13737.z;
                        float _16768;
                        if (_13739 > 0.0)
                        {
                            _16768 = fast::clamp((fast::max(_338._m35 - _13355, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13355, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13739 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16768 = 1.0;
                        }
                        _16769 = (_13328 * (1.0 - smoothstep(0.0, _338._m7.z, _13739))) * mix(_16768, 1.0, _338._m36);
                        break;
                    } while(false);
                    _16774 = float4(mix(_16382.xyz, mix((_13655.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13678 * _13678) * _13678) * _13678) * _13682) * _13682) + (0.5 * powr(_13678, 64.0)))), _338._m6.xyz, float3(fast::max(_16769, _338._m6.w * _338._m30.w))), float3(_16756)), _3980.w * _16763);
                    break;
                }
                float4 _16775;
                if (_1041._m26 < 0.0)
                {
                    if (_16763 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13278 = mix(_3980.xyz, _338._m6.xyz, float3(_13342));
                    float4 _16404 = _3980;
                    _16404.x = _13278.x;
                    _16404.y = _13278.y;
                    _16404.z = _13278.z;
                    float3 _13822 = fast::normalize(_3623._m0 + _13402);
                    float4 _13856 = _911.sample(_911Smplr, float3(-_13822.x, _13822.yz));
                    float _13879 = fast::max(dot(_13822, _338._m31.xyz), 0.0);
                    float _13883 = 1.0 - abs(_13822.z);
                    float _16765;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16765 = 0.0;
                            break;
                        }
                        float3 _13938 = fast::normalize(_13822);
                        float _13940 = _13938.z;
                        float _16764;
                        if (_13940 > 0.0)
                        {
                            _16764 = fast::clamp((fast::max(_338._m35 - _13355, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13355, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13940 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16764 = 1.0;
                        }
                        _16765 = (_13328 * (1.0 - smoothstep(0.0, _338._m7.z, _13940))) * mix(_16764, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _13291 = mix(_16404.xyz, mix((_13856.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13879 * _13879) * _13879) * _13879) * _13883) * _13883) + (0.5 * powr(_13879, 64.0)))), _338._m6.xyz, float3(fast::max(_16765, _338._m6.w * _338._m30.w))), float3(_16756));
                    float4 _16417 = _16404;
                    _16417.x = _13291.x;
                    _16417.y = _13291.y;
                    _16417.z = _13291.z;
                    _16775 = _16417;
                }
                else
                {
                    _16775 = mix(float4(_1041._m26, _1041._m26, _1041._m26, _1041._m27), _3980, float4(((1.0 - _13342) * (1.0 - _16756)) * _16763));
                }
                _16774 = _16775;
                break;
            } while(false);
            out.m_3617 = _16774;
        }
        if (_338._m26 == 1)
        {
            float3 _17568;
            do
            {
                int3 _14067 = clamp(int3(floor(((_3623._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                int _14094 = (((((_14067.z * int(_338._m5._m3.y)) + _14067.y) * int(_338._m5._m3.x)) + _14067.x) * 2) + 1;
                if (_1391._m0[_14094] < 3)
                {
                    _17568 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1391._m0[_14094] < 6)
                    {
                        _17568 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_14094] < 9)
                        {
                            _17568 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17568 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3617.x = _17568.x;
            out.m_3617.y = _17568.y;
            out.m_3617.z = _17568.z;
        }
        break;
    } while(false);
    return out;
}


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
    float4 _m32[3];
};

struct _1335
{
    int _m0[1];
};

struct _1352
{
    int _m0[1];
};

struct _2898
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2900
{
    int _m0;
    _2898 _m1[1];
};

struct _2930
{
    int _m0;
    _2898 _m1[1];
};

struct _2937
{
    uint4 _m0[4];
    float _m1;
};

constant float _16211 = {};
constant float3 _16218 = {};
constant float4 _16237 = {};
constant float4 _18090 = {};

constant spvUnsafeArray<float2, 16> _2417 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3489 [[color(0)]];
    float m_3478 [[color(1)]];
};

struct main0_in
{
    float3 m_3495_m0 [[user(locn0)]];
    float3 m_3495_m1 [[user(locn1)]];
    float3 m_3495_m2 [[user(locn2)]];
    float3 m_3495_m3 [[user(locn3)]];
    float3 m_3495_m4 [[user(locn4)]];
    float3 m_3495_m5 [[user(locn5)]];
    float2 m_3495_m6 [[user(locn6)]];
    float3 m_3495_m7 [[user(locn7)]];
    float4 m_3495_m8 [[user(locn8)]];
    float3 m_3495_m9 [[user(locn9)]];
    float3 m_3495_m10 [[user(locn10)]];
    float m_3495_m11 [[user(locn11)]];
    float m_3467 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _329& _331 [[buffer(0)]], constant _2937& _2939 [[buffer(1)]], constant _1021& _1023 [[buffer(2)]], const device _2900& _2902 [[buffer(3)]], const device _2930& _2932 [[buffer(4)]], const device _1335& _1337 [[buffer(5)]], const device _1352& _1354 [[buffer(6)]], texture2d_array<float> _998 [[texture(0)]], depth2d<float> _2150 [[texture(1)]], depth2d<float> _2161 [[texture(2)]], depth2d<float> _2172 [[texture(3)]], depth2d<float> _2183 [[texture(4)]], depth2d<float> _2194 [[texture(5)]], depth2d<float> _2201 [[texture(6)]], texture3d<float> _1411 [[texture(7)]], texture3d<float> _1426 [[texture(8)]], texturecube<float> _893 [[texture(9)]], texture2d<float> _1129 [[texture(10)]], texture2d<float> _1133 [[texture(11)]], depth2d_array<float> _1720 [[texture(12)]], texture2d<float> _1605 [[texture(13)]], sampler _998Smplr [[sampler(0)]], sampler _2150Smplr [[sampler(1)]], sampler _2161Smplr [[sampler(2)]], sampler _2172Smplr [[sampler(3)]], sampler _2183Smplr [[sampler(4)]], sampler _2194Smplr [[sampler(5)]], sampler _2201Smplr [[sampler(6)]], sampler _1411Smplr [[sampler(7)]], sampler _1426Smplr [[sampler(8)]], sampler _893Smplr [[sampler(9)]], sampler _1129Smplr [[sampler(10)]], sampler _1133Smplr [[sampler(11)]], sampler _1720Smplr [[sampler(12)]], sampler _1605Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _255 _3495 = {};
    _3495._m0 = in.m_3495_m0;
    _3495._m1 = in.m_3495_m1;
    _3495._m2 = in.m_3495_m2;
    _3495._m3 = in.m_3495_m3;
    _3495._m4 = in.m_3495_m4;
    _3495._m5 = in.m_3495_m5;
    _3495._m6 = in.m_3495_m6;
    _3495._m7 = in.m_3495_m7;
    _3495._m8 = in.m_3495_m8;
    _3495._m9 = in.m_3495_m9;
    _3495._m10 = in.m_3495_m10;
    _3495._m11 = in.m_3495_m11;
    do
    {
        out.m_3478 = gl_FragCoord.z;
        if (_331._m25 != 0)
        {
            out.m_3489 = float4(1.0);
            break;
        }
        float3 _3500 = fast::normalize(-_3495._m2);
        float _3505 = length(_3495._m2);
        bool _3515 = _1023._m13 == 0;
        if (_3515)
        {
            float3 _3942 = float3(_3495._m6, 0.0);
            float4 _3943 = _998.sample(_998Smplr, _3942.xy, uint(rint(_3942.z)));
            float4 _16958;
            do
            {
                if (int3(_998.get_width(), _998.get_height(), _998.get_array_size()).z < 4)
                {
                    _16958 = float4(0.0);
                    break;
                }
                float3 _3960 = float3(_3495._m6, 3.0);
                _16958 = _998.sample(_998Smplr, _3960.xy, uint(rint(_3960.z)));
                break;
            } while(false);
            float3 _3535 = _3943.xyz * (1.0 - _16958.w);
            _3943.x = _3535.x;
            _3943.y = _3535.y;
            _3943.z = _3535.z;
            float3 _3555 = _3943.xyz + ((_1023._m32[0] * _16958.x).xyz * _16958.w);
            float4 _15592 = _3943;
            _15592.x = _3555.x;
            _15592.y = _3555.y;
            _15592.z = _3555.z;
            float3 _3574 = _15592.xyz + ((_1023._m32[1] * _16958.y).xyz * _16958.w);
            float4 _15600 = _15592;
            _15600.x = _3574.x;
            _15600.y = _3574.y;
            _15600.z = _3574.z;
            float3 _3593 = _15600.xyz + ((_1023._m32[2] * _16958.z).xyz * _16958.w);
            float4 _15608 = _15600;
            _15608.x = _3593.x;
            _15608.y = _3593.y;
            _15608.z = _3593.z;
            float4 _16962;
            if (_331._m26 == 2)
            {
                float3 _16960;
                do
                {
                    int3 _4023 = clamp(int3(floor(((_3495._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                    int _4050 = (((((_4023.z * int(_331._m5._m3.y)) + _4023.y) * int(_331._m5._m3.x)) + _4023.x) * 2) + 1;
                    if (_1337._m0[_4050] < 3)
                    {
                        _16960 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1337._m0[_4050] < 6)
                        {
                            _16960 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1337._m0[_4050] < 9)
                            {
                                _16960 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16960 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3972 = _16960 * (0.5 + dot(_15608.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15617 = _15608;
                _15617.x = _3972.x;
                _15617.y = _3972.y;
                _15617.z = _3972.z;
                _16962 = _15617;
            }
            else
            {
                _16962 = _15608;
            }
            out.m_3489 = _16962 * _3495._m8;
            float _4087 = fast::clamp((_3505 - _331._m17) * 0.0078125, 0.0, 1.0);
            float3 _17080;
            float3 _17081;
            float3 _17086;
            float4 _17101;
            float3 _17105;
            if (_4087 < 1.0)
            {
                float4 _17008;
                float3 _17009;
                if ((_1023._m13 & 131072) == 131072)
                {
                    float _4164 = powr(1.0 + _1023._m10, 4.0);
                    _17009 = fast::normalize(_3495._m3);
                    _17008 = float4(_16962.xyz * powr(8.0 / (_4164 + 2.0), 0.4545454680919647216796875), _4164);
                }
                else
                {
                    float3 _4226 = float3(_3495._m6, 1.0);
                    float3 _4237 = float3(_1023._m9, _1023._m9, 1.0);
                    float3 _4260 = float3(_3495._m6, 2.0);
                    float4 _4261 = _998.sample(_998Smplr, _4260.xy, uint(rint(_4260.z)));
                    float2 _4282;
                    _4282.x = _998.calculate_clamped_lod(_998Smplr, _3495._m6);
                    _4282.y = _998.calculate_unclamped_lod(_998Smplr, _3495._m6);
                    float _4304 = powr(1.0 + (_1023._m10 * _4261.w), 4.0);
                    _17009 = fast::normalize(float3x3(_3495._m4, _3495._m5, _3495._m3) * (((_998.sample(_998Smplr, _4226.xy, uint(rint(_4226.z))).xyz * 2.0) - float3(1.0)) * _4237));
                    _17008 = float4(_4261.xyz, _4304 * fast::min(1.0 / (1.0 + (_4304 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _4226.xy, uint(rint(_4226.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4237), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4304 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _4226.xy, uint(rint(_4226.z)), level(fast::max(1.0, _4282.x))).xyz * 2.0) - float3(1.0)) * _4237), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4360 = powr(fast::max(_17008.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4213 = _4360.x;
                float4 _15624 = _17008;
                _15624.x = _4213;
                float _4215 = _4360.y;
                _15624.y = _4215;
                float _4217 = _4360.z;
                _15624.z = _4217;
                float _4368 = fract(sin(dot(_3495._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4099 = sin(_4368);
                float _4101 = cos(_4368);
                float3 _4483 = fast::normalize(_3495._m1);
                float _4504 = 0.5 * _4483.z;
                float4 _4542 = _1426.sample(_1426Smplr, _3495._m7);
                float4 _4549 = _1426.sample(_1426Smplr, _3495._m7);
                float _4514 = fast::max(0.25, _4542.y) * (1.0 - (_4549.x * _331._m16));
                float3 _17011;
                _17011 = float3(0.0);
                for (int _17010 = 0; _17010 < _331._m27; )
                {
                    float3 _4602 = (_331._m29[_17010]._m1.xyz * _331._m29[_17010]._m1.w) * _331._m13;
                    _17011 += (powr(fast::max(mix(float3(dot(_4602, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4602, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_331._m29[_17010]._m0.z, 0.0));
                    _17010++;
                    continue;
                }
                float3 _4537 = (powr(fast::max((powr(float3(2.0) + _893.sample(_893Smplr, _4483, level(6.0)).xyz, float3(2.0)) * float3(_331._m12)) * _4514, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4504)) + (((_17011 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4514), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4504));
                float3 _17023;
                float3 _17026;
                if (_331._m23 == 0)
                {
                    int3 _4643 = clamp(int3(floor(((_3495._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                    int _4664 = ((((_4643.z * int(_331._m5._m3.y)) + _4643.y) * int(_331._m5._m3.x)) + _4643.x) * 2;
                    int _4670 = _4664 + 1;
                    float3 _17024;
                    float3 _17027;
                    _17027 = float3(0.0);
                    _17024 = float3(0.0);
                    float3 _17631;
                    float3 _17632;
                    for (int _17012 = 0; _17012 < _1337._m0[_4670]; _17027 = _17632, _17024 = _17631, _17012++)
                    {
                        int _4413 = _1337._m0[_4664] + _17012;
                        do
                        {
                            float3 _4707 = _2902._m1[_1354._m0[_4413]]._m0.xyz - _3495._m0;
                            float _4716 = fast::clamp(1.0 - (length(_4707) / _2902._m1[_1354._m0[_4413]]._m0.w), 0.0, 1.0);
                            if (_4716 <= 0.0)
                            {
                                _17632 = _17027;
                                _17631 = _17024;
                                break;
                            }
                            float3 _4730 = fast::normalize(_331._m2 * float4(_4707, 0.0)).xyz;
                            float _4745 = dot(_4730, _17009);
                            float _17479;
                            if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m13 != 0))
                            {
                                _17479 = abs(_4745);
                            }
                            else
                            {
                                _17479 = fast::max(0.0, _4745);
                            }
                            if ((_4716 * _17479) <= 0.0)
                            {
                                _17632 = _17027;
                                _17631 = _17024;
                                break;
                            }
                            float3 _4817 = (_2902._m1[_1354._m0[_4413]]._m1.xyz * _2902._m1[_1354._m0[_4413]]._m1.w) * _331._m13;
                            float3 _4830 = powr(fast::max(mix(float3(dot(_4817, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4817, float3(_331._m14)) * _4716, float3(0.0)), float3(2.2000000476837158203125));
                            float _17537;
                            do
                            {
                                if (_2902._m1[_1354._m0[_4413]]._m2.x < 0.0)
                                {
                                    _17537 = 1.0;
                                    break;
                                }
                                float2 _4893 = float2(int2(_2150.get_width(), _2150.get_height()));
                                float2 _4900 = _2902._m1[_1354._m0[_4413]]._m2 / _4893;
                                float3 _4910 = _3495._m0 - _2902._m1[_1354._m0[_4413]]._m0.xyz;
                                float _4922 = ((_2902._m1[_1354._m0[_4413]]._m0.w * 3.0) * (length(_4910) / _2902._m1[_1354._m0[_4413]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4944 = (_3495._m0 + ((_3495._m1 * _4922) * (1.0 - fast::max(dot(_3495._m1, fast::normalize(-_4910)), 0.0)))) - _2902._m1[_1354._m0[_4413]]._m0.xyz;
                                float _4950 = length(_4944) / _2902._m1[_1354._m0[_4413]]._m0.w;
                                float3 _5081 = abs(_4944);
                                float _5083 = _5081.x;
                                float _5085 = _5081.y;
                                bool _5086 = _5083 >= _5085;
                                bool _5094;
                                if (_5086)
                                {
                                    _5094 = _5083 >= _5081.z;
                                }
                                else
                                {
                                    _5094 = _5086;
                                }
                                int _17482;
                                if (_5094)
                                {
                                    _17482 = (_4944.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5120 = _5085 >= _5083;
                                    bool _5128;
                                    if (_5120)
                                    {
                                        _5128 = _5085 >= _5081.z;
                                    }
                                    else
                                    {
                                        _5128 = _5120;
                                    }
                                    int _17484;
                                    if (_5128)
                                    {
                                        _17484 = (_4944.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17484 = (_4944.z > 0.0) ? 4 : 5;
                                    }
                                    _17482 = _17484;
                                }
                                float3 _17487;
                                float3 _17492;
                                if (_17482 == 0)
                                {
                                    _17492 = float3(0.0, -1.0, 0.0);
                                    _17487 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17488;
                                    float3 _17493;
                                    if (_17482 == 1)
                                    {
                                        _17493 = float3(0.0, -1.0, 0.0);
                                        _17488 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17489;
                                        float3 _17494;
                                        if (_17482 == 2)
                                        {
                                            _17494 = float3(0.0, 0.0, 1.0);
                                            _17489 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5192 = _17482 == 3;
                                            float3 _17490;
                                            if (_5192)
                                            {
                                                _17490 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17490 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17482 == 4));
                                            }
                                            _17494 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5192));
                                            _17489 = _17490;
                                        }
                                        _17493 = _17494;
                                        _17488 = _17489;
                                    }
                                    _17492 = _17493;
                                    _17487 = _17488;
                                }
                                float2 _4962 = float2(0.5) / _4893;
                                float2 _4965 = _4900 + _4962;
                                float2 _4971 = (_4900 + float2(0.03125)) - _4962;
                                float _4978 = _4716 * fast::clamp(1.0 - (_3505 * 0.00048828125), 0.0, 1.0);
                                int _17497;
                                if (_4978 > 0.300000011920928955078125)
                                {
                                    _17497 = 1;
                                }
                                else
                                {
                                    _17497 = (_4978 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4991 = max(1, (_331._m18 / _17497));
                                float _17499;
                                _17499 = 0.0;
                                float _5065;
                                for (int _17498 = 0; _17498 < _4991; _17499 = _5065, _17498++)
                                {
                                    float3 _5037 = _4944 + (((_17487 * ((_4101 * _2417[_17498].x) - (_4099 * _2417[_17498].y))) - (_17492 * ((_4099 * _2417[_17498].x) + (_4101 * _2417[_17498].y)))) * _4922);
                                    float3 _5209 = abs(_5037);
                                    float _5211 = _5209.x;
                                    float _5213 = _5209.y;
                                    bool _5214 = _5211 >= _5213;
                                    bool _5222;
                                    if (_5214)
                                    {
                                        _5222 = _5211 >= _5209.z;
                                    }
                                    else
                                    {
                                        _5222 = _5214;
                                    }
                                    float _17500;
                                    float _17505;
                                    float _17510;
                                    int _17515;
                                    if (_5222)
                                    {
                                        bool _5228 = _5037.x > 0.0;
                                        float _17501;
                                        if (_5228)
                                        {
                                            _17501 = -_5037.z;
                                        }
                                        else
                                        {
                                            _17501 = _5037.z;
                                        }
                                        _17515 = _5228 ? 0 : 1;
                                        _17510 = _5211;
                                        _17505 = -_5037.y;
                                        _17500 = _17501;
                                    }
                                    else
                                    {
                                        bool _5248 = _5213 >= _5211;
                                        bool _5256;
                                        if (_5248)
                                        {
                                            _5256 = _5213 >= _5209.z;
                                        }
                                        else
                                        {
                                            _5256 = _5248;
                                        }
                                        float _17502;
                                        float _17507;
                                        float _17512;
                                        int _17517;
                                        if (_5256)
                                        {
                                            bool _5262 = _5037.y > 0.0;
                                            float _17508;
                                            if (_5262)
                                            {
                                                _17508 = _5037.z;
                                            }
                                            else
                                            {
                                                _17508 = -_5037.z;
                                            }
                                            _17517 = _5262 ? 2 : 3;
                                            _17512 = _5213;
                                            _17507 = _17508;
                                            _17502 = _5037.x;
                                        }
                                        else
                                        {
                                            bool _5280 = _5037.z > 0.0;
                                            float _17504;
                                            if (_5280)
                                            {
                                                _17504 = _5037.x;
                                            }
                                            else
                                            {
                                                _17504 = -_5037.x;
                                            }
                                            _17517 = _5280 ? 4 : 5;
                                            _17512 = _5209.z;
                                            _17507 = -_5037.y;
                                            _17502 = _17504;
                                        }
                                        _17515 = _17517;
                                        _17510 = _17512;
                                        _17505 = _17507;
                                        _17500 = _17502;
                                    }
                                    float2 _5305 = (float2(_17500, _17505) / float2(2.0 * _17510)) + float2(0.5);
                                    _5305.y = 1.0 - _5305.y;
                                    float3 _5061 = float3(fast::clamp(_4900 + (_5305 * float2(0.03125)), _4965, _4971), _4950);
                                    float _17520;
                                    do
                                    {
                                        if (_17515 == 0)
                                        {
                                            _17520 = _2150.sample_compare(_2150Smplr, _5061.xy, _4950);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17515 == 1)
                                            {
                                                _17520 = _2161.sample_compare(_2161Smplr, _5061.xy, _4950);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17515 == 2)
                                                {
                                                    _17520 = _2172.sample_compare(_2172Smplr, _5061.xy, _4950);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17515 == 3)
                                                    {
                                                        _17520 = _2183.sample_compare(_2183Smplr, _5061.xy, _4950);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17515 == 4)
                                                        {
                                                            _17520 = _2194.sample_compare(_2194Smplr, _5061.xy, _4950);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17520 = _2201.sample_compare(_2201Smplr, _5061.xy, _4950);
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
                                    _5065 = _17499 + _17520;
                                }
                                _17537 = _17499 / float(_4991);
                                break;
                            } while(false);
                            if (_17537 <= 0.0)
                            {
                                _17632 = _17027;
                                _17631 = _17024;
                                break;
                            }
                            float _5380 = fast::max(0.0, _4745);
                            float3 _5385 = fast::normalize(_4730 + _3500);
                            float _5398 = fast::max(0.0, dot(_3500, _17009));
                            float _5400 = _17008.w + 2.0;
                            float _5401 = 2.0 / _5400;
                            float _5407 = 1.0 - _5401;
                            float _5460 = 1.0 - fast::clamp(fast::max(0.0, dot(_5385, _3500)), 0.0, 1.0);
                            float _5463 = _5460 * _5460;
                            _17632 = _17027 + ((_4830 * _17479) * _17537);
                            _17631 = _17024 + (((_4830 * _17537) * (_15624.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4213, fast::max(_4215, _4217)), 0.0, 1.0)) - _15624.xyz) * ((_5463 * _5463) * _5460)))) * ((((_5400 * 0.5) * powr(fast::max(0.0, dot(_5385, _17009)), _17008.w)) * (0.5 / fast::max((_5398 * sqrt(((_5380 * _5380) * _5407) + _5401)) + (_5380 * sqrt(((_5398 * _5398) * _5407) + _5401)), 9.9999997473787516355514526367188e-05))) * _5380));
                            break;
                        } while(false);
                    }
                    _17026 = _17027;
                    _17023 = _17024;
                }
                else
                {
                    _17026 = float3(0.0);
                    _17023 = float3(0.0);
                }
                float3 _17022;
                float3 _17025;
                _17025 = _17026;
                _17022 = _17023;
                spvUnsafeArray<uint4, 4> _4381;
                float3 _17824;
                float3 _17825;
                for (int _17013 = 0; _17013 < _2932._m0; _17025 = _17825, _17022 = _17824, _17013++)
                {
                    _4381[0] = _2939._m0[0u];
                    _4381[1] = _2939._m0[1u];
                    _4381[2] = _2939._m0[2u];
                    _4381[3] = _2939._m0[3u];
                    if ((_4381[_17013 >> 7][(_17013 >> 5) & 3] & (1u << uint(_17013 & 31))) != 0u)
                    {
                        float3 _17451;
                        float3 _17452;
                        do
                        {
                            float3 _5529 = _2932._m1[_17013]._m0.xyz - _3495._m0;
                            float _5538 = fast::clamp(1.0 - (length(_5529) / _2932._m1[_17013]._m0.w), 0.0, 1.0);
                            if (_5538 <= 0.0)
                            {
                                _17452 = _17025;
                                _17451 = _17022;
                                break;
                            }
                            float3 _5552 = fast::normalize(_331._m2 * float4(_5529, 0.0)).xyz;
                            float _5567 = dot(_5552, _17009);
                            float _17299;
                            if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m13 != 0))
                            {
                                _17299 = abs(_5567);
                            }
                            else
                            {
                                _17299 = fast::max(0.0, _5567);
                            }
                            if ((_5538 * _17299) <= 0.0)
                            {
                                _17452 = _17025;
                                _17451 = _17022;
                                break;
                            }
                            float3 _5639 = (_2932._m1[_17013]._m1.xyz * _2932._m1[_17013]._m1.w) * _331._m13;
                            float3 _5652 = powr(fast::max(mix(float3(dot(_5639, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5639, float3(_331._m14)) * _5538, float3(0.0)), float3(2.2000000476837158203125));
                            float _17357;
                            do
                            {
                                if (_2932._m1[_17013]._m2.x < 0.0)
                                {
                                    _17357 = 1.0;
                                    break;
                                }
                                float2 _5715 = float2(int2(_2150.get_width(), _2150.get_height()));
                                float2 _5722 = _2932._m1[_17013]._m2 / _5715;
                                float3 _5732 = _3495._m0 - _2932._m1[_17013]._m0.xyz;
                                float _5744 = ((_2932._m1[_17013]._m0.w * 3.0) * (length(_5732) / _2932._m1[_17013]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5766 = (_3495._m0 + ((_3495._m1 * _5744) * (1.0 - fast::max(dot(_3495._m1, fast::normalize(-_5732)), 0.0)))) - _2932._m1[_17013]._m0.xyz;
                                float _5772 = length(_5766) / _2932._m1[_17013]._m0.w;
                                float3 _5903 = abs(_5766);
                                float _5905 = _5903.x;
                                float _5907 = _5903.y;
                                bool _5908 = _5905 >= _5907;
                                bool _5916;
                                if (_5908)
                                {
                                    _5916 = _5905 >= _5903.z;
                                }
                                else
                                {
                                    _5916 = _5908;
                                }
                                int _17302;
                                if (_5916)
                                {
                                    _17302 = (_5766.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5942 = _5907 >= _5905;
                                    bool _5950;
                                    if (_5942)
                                    {
                                        _5950 = _5907 >= _5903.z;
                                    }
                                    else
                                    {
                                        _5950 = _5942;
                                    }
                                    int _17304;
                                    if (_5950)
                                    {
                                        _17304 = (_5766.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17304 = (_5766.z > 0.0) ? 4 : 5;
                                    }
                                    _17302 = _17304;
                                }
                                float3 _17307;
                                float3 _17312;
                                if (_17302 == 0)
                                {
                                    _17312 = float3(0.0, -1.0, 0.0);
                                    _17307 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17308;
                                    float3 _17313;
                                    if (_17302 == 1)
                                    {
                                        _17313 = float3(0.0, -1.0, 0.0);
                                        _17308 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17309;
                                        float3 _17314;
                                        if (_17302 == 2)
                                        {
                                            _17314 = float3(0.0, 0.0, 1.0);
                                            _17309 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6014 = _17302 == 3;
                                            float3 _17310;
                                            if (_6014)
                                            {
                                                _17310 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17310 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17302 == 4));
                                            }
                                            _17314 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6014));
                                            _17309 = _17310;
                                        }
                                        _17313 = _17314;
                                        _17308 = _17309;
                                    }
                                    _17312 = _17313;
                                    _17307 = _17308;
                                }
                                float2 _5784 = float2(0.5) / _5715;
                                float2 _5787 = _5722 + _5784;
                                float2 _5793 = (_5722 + float2(0.03125)) - _5784;
                                float _5800 = _5538 * fast::clamp(1.0 - (_3505 * 0.00048828125), 0.0, 1.0);
                                int _17317;
                                if (_5800 > 0.300000011920928955078125)
                                {
                                    _17317 = 1;
                                }
                                else
                                {
                                    _17317 = (_5800 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5813 = max(1, (_331._m18 / _17317));
                                float _17319;
                                _17319 = 0.0;
                                float _5887;
                                for (int _17318 = 0; _17318 < _5813; _17319 = _5887, _17318++)
                                {
                                    float3 _5859 = _5766 + (((_17307 * ((_4101 * _2417[_17318].x) - (_4099 * _2417[_17318].y))) - (_17312 * ((_4099 * _2417[_17318].x) + (_4101 * _2417[_17318].y)))) * _5744);
                                    float3 _6031 = abs(_5859);
                                    float _6033 = _6031.x;
                                    float _6035 = _6031.y;
                                    bool _6036 = _6033 >= _6035;
                                    bool _6044;
                                    if (_6036)
                                    {
                                        _6044 = _6033 >= _6031.z;
                                    }
                                    else
                                    {
                                        _6044 = _6036;
                                    }
                                    float _17320;
                                    float _17325;
                                    float _17330;
                                    int _17335;
                                    if (_6044)
                                    {
                                        bool _6050 = _5859.x > 0.0;
                                        float _17321;
                                        if (_6050)
                                        {
                                            _17321 = -_5859.z;
                                        }
                                        else
                                        {
                                            _17321 = _5859.z;
                                        }
                                        _17335 = _6050 ? 0 : 1;
                                        _17330 = _6033;
                                        _17325 = -_5859.y;
                                        _17320 = _17321;
                                    }
                                    else
                                    {
                                        bool _6070 = _6035 >= _6033;
                                        bool _6078;
                                        if (_6070)
                                        {
                                            _6078 = _6035 >= _6031.z;
                                        }
                                        else
                                        {
                                            _6078 = _6070;
                                        }
                                        float _17322;
                                        float _17327;
                                        float _17332;
                                        int _17337;
                                        if (_6078)
                                        {
                                            bool _6084 = _5859.y > 0.0;
                                            float _17328;
                                            if (_6084)
                                            {
                                                _17328 = _5859.z;
                                            }
                                            else
                                            {
                                                _17328 = -_5859.z;
                                            }
                                            _17337 = _6084 ? 2 : 3;
                                            _17332 = _6035;
                                            _17327 = _17328;
                                            _17322 = _5859.x;
                                        }
                                        else
                                        {
                                            bool _6102 = _5859.z > 0.0;
                                            float _17324;
                                            if (_6102)
                                            {
                                                _17324 = _5859.x;
                                            }
                                            else
                                            {
                                                _17324 = -_5859.x;
                                            }
                                            _17337 = _6102 ? 4 : 5;
                                            _17332 = _6031.z;
                                            _17327 = -_5859.y;
                                            _17322 = _17324;
                                        }
                                        _17335 = _17337;
                                        _17330 = _17332;
                                        _17325 = _17327;
                                        _17320 = _17322;
                                    }
                                    float2 _6127 = (float2(_17320, _17325) / float2(2.0 * _17330)) + float2(0.5);
                                    _6127.y = 1.0 - _6127.y;
                                    float3 _5883 = float3(fast::clamp(_5722 + (_6127 * float2(0.03125)), _5787, _5793), _5772);
                                    float _17340;
                                    do
                                    {
                                        if (_17335 == 0)
                                        {
                                            _17340 = _2150.sample_compare(_2150Smplr, _5883.xy, _5772);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17335 == 1)
                                            {
                                                _17340 = _2161.sample_compare(_2161Smplr, _5883.xy, _5772);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17335 == 2)
                                                {
                                                    _17340 = _2172.sample_compare(_2172Smplr, _5883.xy, _5772);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17335 == 3)
                                                    {
                                                        _17340 = _2183.sample_compare(_2183Smplr, _5883.xy, _5772);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17335 == 4)
                                                        {
                                                            _17340 = _2194.sample_compare(_2194Smplr, _5883.xy, _5772);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17340 = _2201.sample_compare(_2201Smplr, _5883.xy, _5772);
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
                                    _5887 = _17319 + _17340;
                                }
                                _17357 = _17319 / float(_5813);
                                break;
                            } while(false);
                            if (_17357 <= 0.0)
                            {
                                _17452 = _17025;
                                _17451 = _17022;
                                break;
                            }
                            float _6202 = fast::max(0.0, _5567);
                            float3 _6207 = fast::normalize(_5552 + _3500);
                            float _6220 = fast::max(0.0, dot(_3500, _17009));
                            float _6222 = _17008.w + 2.0;
                            float _6223 = 2.0 / _6222;
                            float _6229 = 1.0 - _6223;
                            float _6282 = 1.0 - fast::clamp(fast::max(0.0, dot(_6207, _3500)), 0.0, 1.0);
                            float _6285 = _6282 * _6282;
                            _17452 = _17025 + ((_5652 * _17299) * _17357);
                            _17451 = _17022 + (((_5652 * _17357) * (_15624.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4213, fast::max(_4215, _4217)), 0.0, 1.0)) - _15624.xyz) * ((_6285 * _6285) * _6282)))) * ((((_6222 * 0.5) * powr(fast::max(0.0, dot(_6207, _17009)), _17008.w)) * (0.5 / fast::max((_6220 * sqrt(((_6202 * _6202) * _6229) + _6223)) + (_6202 * sqrt(((_6220 * _6220) * _6229) + _6223)), 9.9999997473787516355514526367188e-05))) * _6202));
                            break;
                        } while(false);
                        _17825 = _17452;
                        _17824 = _17451;
                    }
                    else
                    {
                        _17825 = _17025;
                        _17824 = _17022;
                    }
                }
                float3 _17076;
                do
                {
                    float4 _6401 = _1411.sample(_1411Smplr, _3495._m7);
                    float3 _6409 = ((_6401.xyz * 2.0) - float3(1.0)) * _331._m15;
                    float _6327 = length(_6409);
                    if (_6327 == 0.0)
                    {
                        _17076 = _17025;
                        break;
                    }
                    float _6353 = _6327 * ((dot(_3495._m3, fast::normalize(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz) * _6409)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6353 == 0.0)
                    {
                        _17076 = _17025;
                        break;
                    }
                    float3 _6369 = (_3495._m0 * 0.0500000007450580596923828125) + float3(float(_331._m11) * 0.0005000000237487256526947021484375);
                    float3 _6424 = floor(_6369);
                    float3 _6427 = _6369 - _6424;
                    float3 _6435 = (_6427 * _6427) * (float3(3.0) - (_6427 * 2.0));
                    float3 _6509 = fract(_6424 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6518 = _6509 + float3(dot(_6509, _6509.yxz + float3(19.1900005340576171875)));
                    float _6520 = _6518.x;
                    float _6522 = _6518.y;
                    float _6525 = _6518.z;
                    float3 _6552 = fract((_6424 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6561 = _6552 + float3(dot(_6552, _6552.yxz + float3(19.1900005340576171875)));
                    float _6563 = _6561.x;
                    float _6565 = _6561.y;
                    float _6568 = _6561.z;
                    float _6449 = _6435.x;
                    float3 _6595 = fract((_6424 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6604 = _6595 + float3(dot(_6595, _6595.yxz + float3(19.1900005340576171875)));
                    float _6606 = _6604.x;
                    float _6608 = _6604.y;
                    float _6611 = _6604.z;
                    float3 _6638 = fract((_6424 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6647 = _6638 + float3(dot(_6638, _6638.yxz + float3(19.1900005340576171875)));
                    float _6649 = _6647.x;
                    float _6651 = _6647.y;
                    float _6654 = _6647.z;
                    float _6467 = _6435.z;
                    float3 _6681 = fract((_6424 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6690 = _6681 + float3(dot(_6681, _6681.yxz + float3(19.1900005340576171875)));
                    float _6692 = _6690.x;
                    float _6694 = _6690.y;
                    float _6697 = _6690.z;
                    float3 _6724 = fract((_6424 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6733 = _6724 + float3(dot(_6724, _6724.yxz + float3(19.1900005340576171875)));
                    float _6735 = _6733.x;
                    float _6737 = _6733.y;
                    float _6740 = _6733.z;
                    float3 _6767 = fract((_6424 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6776 = _6767 + float3(dot(_6767, _6767.yxz + float3(19.1900005340576171875)));
                    float _6778 = _6776.x;
                    float _6780 = _6776.y;
                    float _6783 = _6776.z;
                    float3 _6810 = fract((_6424 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6819 = _6810 + float3(dot(_6810, _6810.yxz + float3(19.1900005340576171875)));
                    float _6821 = _6819.x;
                    float _6823 = _6819.y;
                    float _6826 = _6819.z;
                    float _6504 = mix(mix(mix(dot(_6427, float3(-1.0) + (fract(float3((_6520 + _6522) * _6525, (_6520 + _6525) * _6522, (_6522 + _6525) * _6520)) * 2.0)), dot(_6427 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6563 + _6565) * _6568, (_6563 + _6568) * _6565, (_6565 + _6568) * _6563)) * 2.0)), _6449), mix(dot(_6427 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6606 + _6608) * _6611, (_6606 + _6611) * _6608, (_6608 + _6611) * _6606)) * 2.0)), dot(_6427 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6649 + _6651) * _6654, (_6649 + _6654) * _6651, (_6651 + _6654) * _6649)) * 2.0)), _6449), _6467), mix(mix(dot(_6427 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6692 + _6694) * _6697, (_6692 + _6697) * _6694, (_6694 + _6697) * _6692)) * 2.0)), dot(_6427 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6735 + _6737) * _6740, (_6735 + _6740) * _6737, (_6737 + _6740) * _6735)) * 2.0)), _6449), mix(dot(_6427 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6778 + _6780) * _6783, (_6778 + _6783) * _6780, (_6780 + _6783) * _6778)) * 2.0)), dot(_6427 - float3(1.0), float3(-1.0) + (fract(float3((_6821 + _6823) * _6826, (_6821 + _6826) * _6823, (_6823 + _6826) * _6821)) * 2.0)), _6449), _6467), _6435.y);
                    _17076 = _17025 + fast::max(float3(0.0), ((_4537 + _17025) * _6353) * fast::clamp(powr(1.019999980926513671875 - abs(_6504), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6871 = (_1023._m7 & 112) != int(0u);
                bool _6875 = (_1023._m7 & 8) != int(0u);
                bool _6878 = _1023._m13 != 0;
                float3 _17078;
                float3 _17079;
                _17079 = _17076;
                _17078 = _17022;
                float3 _17838;
                float3 _17839;
                float _17984;
                float _17217;
                for (int _17077 = 0; _17077 < _331._m27; _17217 = _17984, _17079 = _17839, _17078 = _17838, _17077++)
                {
                    float3 _6898 = fast::normalize(_331._m2 * float4(_331._m29[_17077]._m0.xyz, 0.0)).xyz;
                    float _6902 = dot(_6898, _17009);
                    float _17185;
                    if ((_6871 || _6875) || _6878)
                    {
                        _17185 = abs(_6902);
                    }
                    else
                    {
                        _17185 = fast::max(0.0, _6902);
                    }
                    if (_17185 <= 0.0)
                    {
                        _17984 = _17217;
                        _17839 = _17079;
                        _17838 = _17078;
                        continue;
                    }
                    float _17228;
                    if (_331._m29[_17077]._m5 > 0.0)
                    {
                        float _7017 = mix(1.0, _1605.sample(_1605Smplr, (((_3495._m0.xy + (_331._m41.xy * (_331._m41.z - _3495._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_17077]._m5 * fast::clamp(1.0 - ((_3495._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                        if (_7017 <= 0.0)
                        {
                            _17984 = _17217;
                            _17839 = _17079;
                            _17838 = _17078;
                            continue;
                        }
                        _17228 = _7017;
                    }
                    else
                    {
                        _17228 = 1.0;
                    }
                    float _17212;
                    do
                    {
                        if (_331._m29[_17077]._m3 == 0)
                        {
                            _17212 = 1.0;
                            break;
                        }
                        float2 _7069 = float2(1.0) / float2(int3(_1720.get_width(), _1720.get_height(), _1720.get_array_size()).xy);
                        bool _17204;
                        float _17213;
                        int _17188 = 0;
                        for (;;)
                        {
                            if (_17188 < _331._m29[_17077]._m3)
                            {
                                int _7152 = _17188 / 4;
                                int _7154 = spvSMod(_17188, 4);
                                float4 _7170 = _331._m29[_17077]._m7[_17188] * float4(_3495._m0 + (_4483 * _331._m29[_17077]._m2[_7152][_7154]), 1.0);
                                float _7173 = _7170.x * 0.5;
                                float _7174 = _7173 + 0.5;
                                float _7177 = _7170.y * 0.5;
                                float _7178 = 0.5 - _7177;
                                float _7180 = _7170.z;
                                float3 _7181 = float3(_7174, _7178, _7180);
                                float _7197 = _7069.x * 2.0;
                                float _7198 = fast::min(fast::min(_7174, _7178), fast::min(0.5 - _7173, _7177 + 0.5)) - _7197;
                                if ((isunordered(_7198, 0.0) || _7198 < 0.0))
                                {
                                    _17188++;
                                    continue;
                                }
                                float _7246 = float(_331._m29[_17077]._m4 + _17188);
                                int _17189;
                                float _17190;
                                _17190 = 0.0;
                                _17189 = -1;
                                float _17211;
                                for (; _17189 <= 1; _17190 = _17211, _17189++)
                                {
                                    _17211 = _17190;
                                    for (int _17209 = -1; _17209 <= 1; )
                                    {
                                        float4 _7273 = float4(_7181.xy + (float2(float(_17189), float(_17209)) * _7069), _7246, _7180);
                                        _17211 += _1720.sample_compare(_1720Smplr, _7273.xy, uint(rint(_7273.z)), _7180);
                                        _17209++;
                                        continue;
                                    }
                                }
                                float _7287 = _17190 * 0.111111111938953399658203125;
                                int _7218 = _17188 + 1;
                                bool _7224 = _331._m29[_17077]._m6 > 0.0;
                                float _17191;
                                if ((_7218 == _331._m29[_17077]._m3) && _7224)
                                {
                                    _17191 = mix(1.0, _7287, fast::clamp(_7198 / _331._m29[_17077]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17191 = _7287;
                                }
                                float _7094 = _7198 * 10.0;
                                bool _7096 = _7094 < 1.0;
                                bool _7103;
                                if (_7096)
                                {
                                    _7103 = _7218 < _331._m29[_17077]._m3;
                                }
                                else
                                {
                                    _7103 = _7096;
                                }
                                float _17201;
                                if (_7103)
                                {
                                    float4 _7312 = _331._m29[_17077]._m7[_7218] * float4(_3495._m0 + (_4483 * _331._m29[_17077]._m2[_7218 / 4][spvSMod(_7218, 4)]), 1.0);
                                    float _7315 = _7312.x * 0.5;
                                    float _7316 = _7315 + 0.5;
                                    float _7319 = _7312.y * 0.5;
                                    float _7320 = 0.5 - _7319;
                                    float _7322 = _7312.z;
                                    float3 _7323 = float3(_7316, _7320, _7322);
                                    float _7340 = fast::min(fast::min(_7316, _7320), fast::min(0.5 - _7315, _7319 + 0.5)) - _7197;
                                    float _17202;
                                    if (_7340 >= 0.0)
                                    {
                                        float _7388 = float(_331._m29[_17077]._m4 + _7218);
                                        int _17196;
                                        float _17197;
                                        _17197 = 0.0;
                                        _17196 = -1;
                                        float _17208;
                                        for (; _17196 <= 1; _17197 = _17208, _17196++)
                                        {
                                            _17208 = _17197;
                                            for (int _17206 = -1; _17206 <= 1; )
                                            {
                                                float4 _7415 = float4(_7323.xy + (float2(float(_17196), float(_17206)) * _7069), _7388, _7322);
                                                _17208 += _1720.sample_compare(_1720Smplr, _7415.xy, uint(rint(_7415.z)), _7322);
                                                _17206++;
                                                continue;
                                            }
                                        }
                                        float _7429 = _17197 * 0.111111111938953399658203125;
                                        float _17198;
                                        if (((_17188 + 2) == _331._m29[_17077]._m3) && _7224)
                                        {
                                            _17198 = mix(1.0, _7429, fast::clamp(_7340 / _331._m29[_17077]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17198 = _7429;
                                        }
                                        _17202 = mix(_17198, _17191, _7094);
                                    }
                                    else
                                    {
                                        float _17203;
                                        if (_7224)
                                        {
                                            _17203 = mix(1.0, _17191, _7094);
                                        }
                                        else
                                        {
                                            _17203 = _17191;
                                        }
                                        _17202 = _17203;
                                    }
                                    _17201 = _17202;
                                }
                                else
                                {
                                    _17201 = _17191;
                                }
                                _17213 = _17201;
                                _17204 = true;
                                break;
                            }
                            else
                            {
                                _17213 = _17217;
                                _17204 = false;
                                break;
                            }
                        }
                        if (_17204)
                        {
                            _17212 = _17213;
                            break;
                        }
                        _17212 = 1.0;
                        break;
                    } while(false);
                    float _6944 = _17228 * _17212;
                    if (_6944 <= 0.0)
                    {
                        _17984 = _17212;
                        _17839 = _17079;
                        _17838 = _17078;
                        continue;
                    }
                    float3 _7449 = (_331._m29[_17077]._m1.xyz * _331._m29[_17077]._m1.w) * _331._m13;
                    float3 _7462 = powr(fast::max(mix(float3(dot(_7449, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7449, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7481 = fast::max(0.0, _6902);
                    float3 _7486 = fast::normalize(_6898 + _3500);
                    float _7499 = fast::max(0.0, dot(_3500, _17009));
                    float _7501 = _17008.w + 2.0;
                    float _7502 = 2.0 / _7501;
                    float _7508 = 1.0 - _7502;
                    float _7561 = 1.0 - fast::clamp(fast::max(0.0, dot(_7486, _3500)), 0.0, 1.0);
                    float _7564 = _7561 * _7561;
                    _17984 = _17212;
                    _17839 = _17079 + ((_7462 * _17185) * _6944);
                    _17838 = _17078 + (((_7462 * _6944) * (_15624.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4213, fast::max(_4215, _4217)), 0.0, 1.0)) - _15624.xyz) * ((_7564 * _7564) * _7561)))) * ((((_7501 * 0.5) * powr(fast::max(0.0, dot(_7486, _17009)), _17008.w)) * (0.5 / fast::max((_7499 * sqrt(((_7481 * _7481) * _7508) + _7502)) + (_7481 * sqrt(((_7499 * _7499) * _7508) + _7502)), 9.9999997473787516355514526367188e-05))) * _7481));
                }
                _17105 = _17009;
                _17101 = _15624;
                _17086 = _17078;
                _17081 = _17079;
                _17080 = _4537;
            }
            else
            {
                _17105 = _16218;
                _17101 = _16237;
                _17086 = float3(0.0);
                _17081 = float3(0.0);
                _17080 = float3(0.0);
            }
            float3 _17095;
            float3 _17096;
            float3 _17097;
            if (_4087 > 0.0)
            {
                float3 _4125 = float3(_4087);
                bool _7612;
                if (_3515)
                {
                    _7612 = (_1023._m7 & 120) == 0;
                }
                else
                {
                    _7612 = _3515;
                }
                float3 _7615 = fast::normalize(_3495._m1);
                float3 _17083;
                _17083 = float3(0.0);
                float3 _17840;
                for (int _17082 = 0; _17082 < _331._m27; _17083 = _17840, _17082++)
                {
                    float _7628 = dot(_331._m29[_17082]._m0.xyz, _7615);
                    float _17163;
                    if (_7612)
                    {
                        _17163 = fast::max(0.0, _7628);
                    }
                    else
                    {
                        _17163 = abs(_7628);
                    }
                    if (_17163 <= 0.0)
                    {
                        _17840 = _17083;
                        continue;
                    }
                    float _17165;
                    if (_331._m29[_17082]._m5 > 0.0)
                    {
                        _17165 = mix(1.0, _1605.sample(_1605Smplr, (((_3495._m0.xy + (_331._m41.xy * (_331._m41.z - _3495._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_17082]._m5 * fast::clamp(1.0 - ((_3495._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17165 = 1.0;
                    }
                    float _17178;
                    if (_17165 > 0.0)
                    {
                        float _17168;
                        do
                        {
                            int _7744 = _331._m29[_17082]._m3 - 1;
                            if (_7744 < 0)
                            {
                                _17168 = 1.0;
                                break;
                            }
                            float4 _7825 = _331._m29[_17082]._m7[_7744] * float4(_3495._m0 + (_7615 * _331._m29[_17082]._m2[_7744 / 4][spvSMod(_7744, 4)]), 1.0);
                            float _7828 = _7825.x * 0.5;
                            float _7829 = _7828 + 0.5;
                            float _7832 = _7825.y * 0.5;
                            float _7833 = 0.5 - _7832;
                            float _7835 = _7825.z;
                            float _7853 = fast::min(fast::min(_7829, _7833), fast::min(0.5 - _7828, _7832 + 0.5)) - ((float2(1.0) / float2(int3(_1720.get_width(), _1720.get_height(), _1720.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7853, 0.0) || _7853 < 0.0))
                            {
                                _17168 = 1.0;
                                break;
                            }
                            float4 _7780 = float4(_7829, _7833, float(_331._m29[_17082]._m4 + _7744), _7835);
                            float _7782 = _1720.sample_compare(_1720Smplr, _7780.xy, uint(rint(_7780.z)), _7835);
                            float _17167;
                            if (_331._m29[_17082]._m6 > 0.0)
                            {
                                _17167 = mix(1.0, _7782, fast::clamp(_7853 / _331._m29[_17082]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17167 = _7782;
                            }
                            _17168 = _17167;
                            break;
                        } while(false);
                        _17178 = _17165 * _17168;
                    }
                    else
                    {
                        _17178 = _17165;
                    }
                    float3 _7875 = (_331._m29[_17082]._m1.xyz * _331._m29[_17082]._m1.w) * _331._m13;
                    _17840 = _17083 + ((powr(fast::max(mix(float3(dot(_7875, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7875, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17163) * _17178);
                }
                _17097 = mix(_17080, _3495._m9, _4125);
                _17096 = mix(_17081, _3495._m10 + _17083, _4125);
                _17095 = _17086 * (1.0 - _4087);
            }
            else
            {
                _17097 = _17080;
                _17096 = _17081;
                _17095 = _17086;
            }
            float _4065 = 1.0 - (in.m_3467 * _331._m16);
            float4 _3636 = out.m_3489;
            float3 _7909 = powr(fast::max((powr(fast::max(_3636.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17097 * _4065) + _17096)) + _17095, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3489.x = _7909.x;
            out.m_3489.y = _7909.y;
            out.m_3489.z = _7909.z;
            if ((_1023._m7 & 65536) != int(0u))
            {
                float3 _17148;
                do
                {
                    float _7937 = 1.0 - _4087;
                    if (_7937 <= 0.0)
                    {
                        _17148 = out.m_3489.xyz;
                        break;
                    }
                    float3 _7948 = float3(_3495._m6, 2.0);
                    float4 _7949 = _998.sample(_998Smplr, _7948.xy, uint(rint(_7948.z)));
                    float3x3 _7961 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz));
                    float3 _7968 = _7961 * reflect(-_3500, _17105);
                    float _8034 = _7968.z;
                    float _8060 = fast::max(dot(_7968, _331._m31.xyz), 0.0);
                    float _8064 = 1.0 - abs(_8034);
                    float _17145;
                    do
                    {
                        if (_331._m7.z <= 0.0)
                        {
                            _17145 = 0.0;
                            break;
                        }
                        float3 _8119 = fast::normalize(_7968);
                        float _8121 = _8119.z;
                        float _17144;
                        if (_8121 > 0.0)
                        {
                            float3 _8185 = -(_7961 * _331._m2[3].xyz);
                            float _8125 = _8185.z;
                            _17144 = fast::clamp((fast::max(_331._m35 - _8125, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_8125, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_8121 * _331._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17144 = 1.0;
                        }
                        _17145 = ((_331._m6.w * _331._m34) * (1.0 - smoothstep(0.0, _331._m7.z, _8121))) * mix(_17144, 1.0, _331._m36);
                        break;
                    } while(false);
                    float3 _17147;
                    _17147 = float3(0.0);
                    for (int _17146 = 0; _17146 < _331._m27; )
                    {
                        float3 _8249 = (_331._m29[_17146]._m1.xyz * _331._m29[_17146]._m1.w) * _331._m13;
                        _17147 += (powr(fast::max(mix(float3(dot(_8249, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8249, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_331._m29[_17146]._m0.z, 0.0));
                        _17146++;
                        continue;
                    }
                    float3 _7985 = mix(_17147 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_893.sample(_893Smplr, float3(-_7968.x, _7968.y, _8034), level(fast::clamp(7.0 - log2(_17101.w + 1.0), 0.0, 6.0))).xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_8060 * _8060) * _8060) * _8060) * _8064) * _8064) + (0.5 * powr(_8060, 64.0)))), _331._m6.xyz, float3(fast::max(_17145, _331._m6.w * _331._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8034)));
                    float _8270 = 1.0 - fast::clamp(dot(_17105, _3500), 0.0, 1.0);
                    float _8273 = _8270 * _8270;
                    _17148 = powr(fast::max(powr(fast::max(out.m_3489.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_17101.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17101.x, fast::max(_17101.y, _17101.z)), 0.0, 1.0)) - _17101.xyz) * ((_8273 * _8273) * _8270))) * mix(float3(dot(_7985, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7985, float3(0.1500000059604644775390625))) * powr(_7949.w, 4.0)) * _4065) * _7937), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3489.x = _17148.x;
                out.m_3489.y = _17148.y;
                out.m_3489.z = _17148.z;
            }
            float4 _3670 = out.m_3489;
            float _8314 = _331._m6.w * _331._m34;
            float3 _8388 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz)) * _331._m2[3].xyz;
            float3 _8389 = -_8388;
            float _8341 = _8389.z;
            float _8345 = fast::min(_8341, _3495._m0.z);
            float _8349 = fast::max(_8341, _3495._m0.z);
            float _8352 = _8349 - _8345;
            float _17154;
            if (_8352 > 1.0)
            {
                _17154 = ((fast::min(_8349, _331._m35) - fast::min(_8345, _331._m35)) + (_331._m37 * (exp((-fast::max(fast::max(_8345, _331._m35) - _331._m35, 0.0)) / _331._m37) - exp((-fast::max(fast::max(_8349, _331._m35) - _331._m35, 0.0)) / _331._m37)))) / _8352;
            }
            else
            {
                _17154 = exp((-fast::max((0.5 * (_8345 + _8349)) - _331._m35, 0.0)) / _331._m37);
            }
            float3 _3683 = mix(_3670.xyz, _331._m6.xyz, float3(_8314 * smoothstep(_331._m7.x, fast::max(_331._m7.y, _331._m7.x + 1.0), _3505 * mix(_17154, 1.0, _331._m36))));
            out.m_3489.x = _3683.x;
            out.m_3489.y = _3683.y;
            out.m_3489.z = _3683.z;
            float _17159;
            do
            {
                if (_331._m6.w <= 0.0)
                {
                    _17159 = 0.0;
                    break;
                }
                float _17155;
                do
                {
                    if (_331._m28.y <= 0.0)
                    {
                        _17155 = 0.0;
                        break;
                    }
                    _17155 = smoothstep(_331._m28.x, fast::max(_331._m28.y, _331._m28.x + 1.0), distance(_8389, _3495._m0));
                    break;
                } while(false);
                float _17158;
                do
                {
                    if (_331._m7.w <= 0.0)
                    {
                        _17158 = 0.0;
                        break;
                    }
                    float _17157;
                    _17157 = 0.0;
                    for (int _17156 = 0; _17156 < 16; )
                    {
                        float2 _8556 = mix(_8389.xy, _3495._m0.xy, float2((float(_17156) + 0.5) * 0.0625));
                        float2 _8567 = fast::min(_8556 - _331._m8.xy, _331._m8.zw - _8556);
                        _17157 += (1.0 - smoothstep(0.0, _331._m7.w, fast::min(_8567.x, _8567.y)));
                        _17156++;
                        continue;
                    }
                    _17158 = 1.0 - exp(-(((_17157 * 0.375) * distance(_8389.xy, _3495._m0.xy)) / _331._m7.w));
                    break;
                } while(false);
                _17159 = _331._m6.w * fast::max(_17155, _17158);
                break;
            } while(false);
            if (_17159 > 0.0)
            {
                float4 _3699 = out.m_3489;
                float3 _8607 = fast::normalize(_3495._m0 + _8388);
                float4 _8641 = _893.sample(_893Smplr, float3(-_8607.x, _8607.yz));
                float _8664 = fast::max(dot(_8607, _331._m31.xyz), 0.0);
                float _8668 = 1.0 - abs(_8607.z);
                float _17161;
                do
                {
                    if (_331._m7.z <= 0.0)
                    {
                        _17161 = 0.0;
                        break;
                    }
                    float3 _8723 = fast::normalize(_8607);
                    float _8725 = _8723.z;
                    float _17160;
                    if (_8725 > 0.0)
                    {
                        _17160 = fast::clamp((fast::max(_331._m35 - _8341, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_8341, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_8725 * _331._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17160 = 1.0;
                    }
                    _17161 = (_8314 * (1.0 - smoothstep(0.0, _331._m7.z, _8725))) * mix(_17160, 1.0, _331._m36);
                    break;
                } while(false);
                float3 _3707 = mix(_3699.xyz, mix((_8641.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_8664 * _8664) * _8664) * _8664) * _8668) * _8668) + (0.5 * powr(_8664, 64.0)))), _331._m6.xyz, float3(fast::max(_17161, _331._m6.w * _331._m30.w))), float3(_17159));
                out.m_3489.x = _3707.x;
                out.m_3489.y = _3707.y;
                out.m_3489.z = _3707.z;
            }
        }
        else
        {
            float4 _16197;
            if ((_1023._m13 & 33554432) == 33554432)
            {
                float3 _8855 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz)) * _331._m2[3].xyz;
                float3 _8856 = -_8855;
                float3 _8811 = fast::normalize(_3495._m0 + _8855);
                float3 _8816 = faceforward(fast::normalize(_3495._m1), _8811, _3495._m1);
                float _8821 = fast::clamp(1.0 + dot(_8816, _8811), 0.0, 1.0);
                float3 _8824 = reflect(_8811, _8816);
                float4 _8872 = _893.sample(_893Smplr, float3(-_8824.x, _8824.yz));
                float _8895 = fast::max(dot(_8824, _331._m31.xyz), 0.0);
                float _8899 = 1.0 - abs(_8824.z);
                float _16196;
                do
                {
                    if (_331._m7.z <= 0.0)
                    {
                        _16196 = 0.0;
                        break;
                    }
                    float3 _8954 = fast::normalize(_8824);
                    float _8956 = _8954.z;
                    float _16195;
                    if (_8956 > 0.0)
                    {
                        float _8960 = _8856.z;
                        _16195 = fast::clamp((fast::max(_331._m35 - _8960, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_8960, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_8956 * _331._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16195 = 1.0;
                    }
                    _16196 = ((_331._m6.w * _331._m34) * (1.0 - smoothstep(0.0, _331._m7.z, _8956))) * mix(_16195, 1.0, _331._m36);
                    break;
                } while(false);
                float3 _8883 = mix((_8872.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_8895 * _8895) * _8895) * _8895) * _8899) * _8899) + (0.5 * powr(_8895, 64.0)))), _331._m6.xyz, float3(fast::max(_16196, _331._m6.w * _331._m30.w)));
                _16197 = float4(_8883, mix(0.07999999821186065673828125, 1.0, (((_8821 * _8821) * _8821) * _8821) * _8821)) * _3495._m8;
            }
            else
            {
                float4 _16194;
                do
                {
                    if ((_1023._m13 & 2048) == 2048)
                    {
                        _16194 = mix(_1129.sample(_1129Smplr, _3495._m6), _1133.sample(_1133Smplr, _3495._m6), float4(_1023._m20));
                        break;
                    }
                    _16194 = _1129.sample(_1129Smplr, _3495._m6);
                    break;
                } while(false);
                _16197 = _16194 * _3495._m8;
            }
            float4 _16200;
            if (_331._m26 == 2)
            {
                float3 _16198;
                do
                {
                    int3 _9118 = clamp(int3(floor(((_3495._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                    int _9145 = (((((_9118.z * int(_331._m5._m3.y)) + _9118.y) * int(_331._m5._m3.x)) + _9118.x) * 2) + 1;
                    if (_1337._m0[_9145] < 3)
                    {
                        _16198 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1337._m0[_9145] < 6)
                        {
                            _16198 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1337._m0[_9145] < 9)
                            {
                                _16198 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16198 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9067 = _16198 * (0.5 + dot(_16197.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15899 = _16197;
                _15899.x = _9067.x;
                _15899.y = _9067.y;
                _15899.z = _9067.z;
                _16200 = _15899;
            }
            else
            {
                _16200 = _16197;
            }
            out.m_3489 = _16200;
            if ((_1023._m13 & 65536) == 65536)
            {
                float _9182 = fast::clamp((_3505 - _331._m17) * 0.0078125, 0.0, 1.0);
                float3 _16368;
                float3 _16369;
                float3 _16374;
                if (_9182 < 1.0)
                {
                    float4 _16296;
                    float3 _16297;
                    if ((_1023._m13 & 131072) == 131072)
                    {
                        float _9259 = powr(1.0 + _1023._m10, 4.0);
                        _16297 = fast::normalize(_3495._m3);
                        _16296 = float4(_16200.xyz * powr(8.0 / (_9259 + 2.0), 0.4545454680919647216796875), _9259);
                    }
                    else
                    {
                        float3 _9321 = float3(_3495._m6, 1.0);
                        float3 _9332 = float3(_1023._m9, _1023._m9, 1.0);
                        float3 _9355 = float3(_3495._m6, 2.0);
                        float4 _9356 = _998.sample(_998Smplr, _9355.xy, uint(rint(_9355.z)));
                        float2 _9377;
                        _9377.x = _998.calculate_clamped_lod(_998Smplr, _3495._m6);
                        _9377.y = _998.calculate_unclamped_lod(_998Smplr, _3495._m6);
                        float _9399 = powr(1.0 + (_1023._m10 * _9356.w), 4.0);
                        _16297 = fast::normalize(float3x3(_3495._m4, _3495._m5, _3495._m3) * (((_998.sample(_998Smplr, _9321.xy, uint(rint(_9321.z))).xyz * 2.0) - float3(1.0)) * _9332));
                        _16296 = float4(_9356.xyz, _9399 * fast::min(1.0 / (1.0 + (_9399 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _9321.xy, uint(rint(_9321.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9332), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9399 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _9321.xy, uint(rint(_9321.z)), level(fast::max(1.0, _9377.x))).xyz * 2.0) - float3(1.0)) * _9332), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9455 = powr(fast::max(_16296.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9308 = _9455.x;
                    float4 _15906;
                    _15906.x = _9308;
                    float _9310 = _9455.y;
                    _15906.y = _9310;
                    float _9312 = _9455.z;
                    _15906.z = _9312;
                    float _9463 = fract(sin(dot(_3495._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9194 = sin(_9463);
                    float _9196 = cos(_9463);
                    float3 _9578 = fast::normalize(_3495._m1);
                    float _9599 = 0.5 * _9578.z;
                    float4 _9637 = _1426.sample(_1426Smplr, _3495._m7);
                    float4 _9644 = _1426.sample(_1426Smplr, _3495._m7);
                    float _9609 = fast::max(0.25, _9637.y) * (1.0 - (_9644.x * _331._m16));
                    float3 _16299;
                    _16299 = float3(0.0);
                    for (int _16298 = 0; _16298 < _331._m27; )
                    {
                        float3 _9697 = (_331._m29[_16298]._m1.xyz * _331._m29[_16298]._m1.w) * _331._m13;
                        _16299 += (powr(fast::max(mix(float3(dot(_9697, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9697, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_331._m29[_16298]._m0.z, 0.0));
                        _16298++;
                        continue;
                    }
                    float3 _9632 = (powr(fast::max((powr(float3(2.0) + _893.sample(_893Smplr, _9578, level(6.0)).xyz, float3(2.0)) * float3(_331._m12)) * _9609, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9599)) + (((_16299 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9609), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9599));
                    float3 _16311;
                    float3 _16314;
                    if (_331._m23 == 0)
                    {
                        int3 _9738 = clamp(int3(floor(((_3495._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                        int _9759 = ((((_9738.z * int(_331._m5._m3.y)) + _9738.y) * int(_331._m5._m3.x)) + _9738.x) * 2;
                        int _9765 = _9759 + 1;
                        float3 _16312;
                        float3 _16315;
                        _16315 = float3(0.0);
                        _16312 = float3(0.0);
                        float3 _16931;
                        float3 _16932;
                        for (int _16300 = 0; _16300 < _1337._m0[_9765]; _16315 = _16932, _16312 = _16931, _16300++)
                        {
                            int _9508 = _1337._m0[_9759] + _16300;
                            do
                            {
                                float3 _9802 = _2902._m1[_1354._m0[_9508]]._m0.xyz - _3495._m0;
                                float _9811 = fast::clamp(1.0 - (length(_9802) / _2902._m1[_1354._m0[_9508]]._m0.w), 0.0, 1.0);
                                if (_9811 <= 0.0)
                                {
                                    _16932 = _16315;
                                    _16931 = _16312;
                                    break;
                                }
                                float3 _9825 = fast::normalize(_331._m2 * float4(_9802, 0.0)).xyz;
                                float _9840 = dot(_9825, _16297);
                                float _16779;
                                if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m13 != 0))
                                {
                                    _16779 = abs(_9840);
                                }
                                else
                                {
                                    _16779 = fast::max(0.0, _9840);
                                }
                                if ((_9811 * _16779) <= 0.0)
                                {
                                    _16932 = _16315;
                                    _16931 = _16312;
                                    break;
                                }
                                float3 _9912 = (_2902._m1[_1354._m0[_9508]]._m1.xyz * _2902._m1[_1354._m0[_9508]]._m1.w) * _331._m13;
                                float3 _9925 = powr(fast::max(mix(float3(dot(_9912, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9912, float3(_331._m14)) * _9811, float3(0.0)), float3(2.2000000476837158203125));
                                float _16837;
                                do
                                {
                                    if (_2902._m1[_1354._m0[_9508]]._m2.x < 0.0)
                                    {
                                        _16837 = 1.0;
                                        break;
                                    }
                                    float2 _9988 = float2(int2(_2150.get_width(), _2150.get_height()));
                                    float2 _9995 = _2902._m1[_1354._m0[_9508]]._m2 / _9988;
                                    float3 _10005 = _3495._m0 - _2902._m1[_1354._m0[_9508]]._m0.xyz;
                                    float _10017 = ((_2902._m1[_1354._m0[_9508]]._m0.w * 3.0) * (length(_10005) / _2902._m1[_1354._m0[_9508]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10039 = (_3495._m0 + ((_3495._m1 * _10017) * (1.0 - fast::max(dot(_3495._m1, fast::normalize(-_10005)), 0.0)))) - _2902._m1[_1354._m0[_9508]]._m0.xyz;
                                    float _10045 = length(_10039) / _2902._m1[_1354._m0[_9508]]._m0.w;
                                    float3 _10176 = abs(_10039);
                                    float _10178 = _10176.x;
                                    float _10180 = _10176.y;
                                    bool _10181 = _10178 >= _10180;
                                    bool _10189;
                                    if (_10181)
                                    {
                                        _10189 = _10178 >= _10176.z;
                                    }
                                    else
                                    {
                                        _10189 = _10181;
                                    }
                                    int _16782;
                                    if (_10189)
                                    {
                                        _16782 = (_10039.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10215 = _10180 >= _10178;
                                        bool _10223;
                                        if (_10215)
                                        {
                                            _10223 = _10180 >= _10176.z;
                                        }
                                        else
                                        {
                                            _10223 = _10215;
                                        }
                                        int _16784;
                                        if (_10223)
                                        {
                                            _16784 = (_10039.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16784 = (_10039.z > 0.0) ? 4 : 5;
                                        }
                                        _16782 = _16784;
                                    }
                                    float3 _16787;
                                    float3 _16792;
                                    if (_16782 == 0)
                                    {
                                        _16792 = float3(0.0, -1.0, 0.0);
                                        _16787 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16788;
                                        float3 _16793;
                                        if (_16782 == 1)
                                        {
                                            _16793 = float3(0.0, -1.0, 0.0);
                                            _16788 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16789;
                                            float3 _16794;
                                            if (_16782 == 2)
                                            {
                                                _16794 = float3(0.0, 0.0, 1.0);
                                                _16789 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10287 = _16782 == 3;
                                                float3 _16790;
                                                if (_10287)
                                                {
                                                    _16790 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16790 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16782 == 4));
                                                }
                                                _16794 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10287));
                                                _16789 = _16790;
                                            }
                                            _16793 = _16794;
                                            _16788 = _16789;
                                        }
                                        _16792 = _16793;
                                        _16787 = _16788;
                                    }
                                    float2 _10057 = float2(0.5) / _9988;
                                    float2 _10060 = _9995 + _10057;
                                    float2 _10066 = (_9995 + float2(0.03125)) - _10057;
                                    float _10073 = _9811 * fast::clamp(1.0 - (_3505 * 0.00048828125), 0.0, 1.0);
                                    int _16797;
                                    if (_10073 > 0.300000011920928955078125)
                                    {
                                        _16797 = 1;
                                    }
                                    else
                                    {
                                        _16797 = (_10073 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10086 = max(1, (_331._m18 / _16797));
                                    float _16799;
                                    _16799 = 0.0;
                                    float _10160;
                                    for (int _16798 = 0; _16798 < _10086; _16799 = _10160, _16798++)
                                    {
                                        float3 _10132 = _10039 + (((_16787 * ((_9196 * _2417[_16798].x) - (_9194 * _2417[_16798].y))) - (_16792 * ((_9194 * _2417[_16798].x) + (_9196 * _2417[_16798].y)))) * _10017);
                                        float3 _10304 = abs(_10132);
                                        float _10306 = _10304.x;
                                        float _10308 = _10304.y;
                                        bool _10309 = _10306 >= _10308;
                                        bool _10317;
                                        if (_10309)
                                        {
                                            _10317 = _10306 >= _10304.z;
                                        }
                                        else
                                        {
                                            _10317 = _10309;
                                        }
                                        float _16800;
                                        float _16805;
                                        float _16810;
                                        int _16815;
                                        if (_10317)
                                        {
                                            bool _10323 = _10132.x > 0.0;
                                            float _16801;
                                            if (_10323)
                                            {
                                                _16801 = -_10132.z;
                                            }
                                            else
                                            {
                                                _16801 = _10132.z;
                                            }
                                            _16815 = _10323 ? 0 : 1;
                                            _16810 = _10306;
                                            _16805 = -_10132.y;
                                            _16800 = _16801;
                                        }
                                        else
                                        {
                                            bool _10343 = _10308 >= _10306;
                                            bool _10351;
                                            if (_10343)
                                            {
                                                _10351 = _10308 >= _10304.z;
                                            }
                                            else
                                            {
                                                _10351 = _10343;
                                            }
                                            float _16802;
                                            float _16807;
                                            float _16812;
                                            int _16817;
                                            if (_10351)
                                            {
                                                bool _10357 = _10132.y > 0.0;
                                                float _16808;
                                                if (_10357)
                                                {
                                                    _16808 = _10132.z;
                                                }
                                                else
                                                {
                                                    _16808 = -_10132.z;
                                                }
                                                _16817 = _10357 ? 2 : 3;
                                                _16812 = _10308;
                                                _16807 = _16808;
                                                _16802 = _10132.x;
                                            }
                                            else
                                            {
                                                bool _10375 = _10132.z > 0.0;
                                                float _16804;
                                                if (_10375)
                                                {
                                                    _16804 = _10132.x;
                                                }
                                                else
                                                {
                                                    _16804 = -_10132.x;
                                                }
                                                _16817 = _10375 ? 4 : 5;
                                                _16812 = _10304.z;
                                                _16807 = -_10132.y;
                                                _16802 = _16804;
                                            }
                                            _16815 = _16817;
                                            _16810 = _16812;
                                            _16805 = _16807;
                                            _16800 = _16802;
                                        }
                                        float2 _10400 = (float2(_16800, _16805) / float2(2.0 * _16810)) + float2(0.5);
                                        _10400.y = 1.0 - _10400.y;
                                        float3 _10156 = float3(fast::clamp(_9995 + (_10400 * float2(0.03125)), _10060, _10066), _10045);
                                        float _16820;
                                        do
                                        {
                                            if (_16815 == 0)
                                            {
                                                _16820 = _2150.sample_compare(_2150Smplr, _10156.xy, _10045);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16815 == 1)
                                                {
                                                    _16820 = _2161.sample_compare(_2161Smplr, _10156.xy, _10045);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16815 == 2)
                                                    {
                                                        _16820 = _2172.sample_compare(_2172Smplr, _10156.xy, _10045);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16815 == 3)
                                                        {
                                                            _16820 = _2183.sample_compare(_2183Smplr, _10156.xy, _10045);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16815 == 4)
                                                            {
                                                                _16820 = _2194.sample_compare(_2194Smplr, _10156.xy, _10045);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16820 = _2201.sample_compare(_2201Smplr, _10156.xy, _10045);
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
                                        _10160 = _16799 + _16820;
                                    }
                                    _16837 = _16799 / float(_10086);
                                    break;
                                } while(false);
                                if (_16837 <= 0.0)
                                {
                                    _16932 = _16315;
                                    _16931 = _16312;
                                    break;
                                }
                                float _10475 = fast::max(0.0, _9840);
                                float3 _10480 = fast::normalize(_9825 + _3500);
                                float _10493 = fast::max(0.0, dot(_3500, _16297));
                                float _10495 = _16296.w + 2.0;
                                float _10496 = 2.0 / _10495;
                                float _10502 = 1.0 - _10496;
                                float _10555 = 1.0 - fast::clamp(fast::max(0.0, dot(_10480, _3500)), 0.0, 1.0);
                                float _10558 = _10555 * _10555;
                                _16932 = _16315 + ((_9925 * _16779) * _16837);
                                _16931 = _16312 + (((_9925 * _16837) * (_15906.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9308, fast::max(_9310, _9312)), 0.0, 1.0)) - _15906.xyz) * ((_10558 * _10558) * _10555)))) * ((((_10495 * 0.5) * powr(fast::max(0.0, dot(_10480, _16297)), _16296.w)) * (0.5 / fast::max((_10493 * sqrt(((_10475 * _10475) * _10502) + _10496)) + (_10475 * sqrt(((_10493 * _10493) * _10502) + _10496)), 9.9999997473787516355514526367188e-05))) * _10475));
                                break;
                            } while(false);
                        }
                        _16314 = _16315;
                        _16311 = _16312;
                    }
                    else
                    {
                        _16314 = float3(0.0);
                        _16311 = float3(0.0);
                    }
                    float3 _16310;
                    float3 _16313;
                    _16313 = _16314;
                    _16310 = _16311;
                    spvUnsafeArray<uint4, 4> _9476;
                    float3 _17660;
                    float3 _17661;
                    for (int _16301 = 0; _16301 < _2932._m0; _16313 = _17661, _16310 = _17660, _16301++)
                    {
                        _9476[0] = _2939._m0[0u];
                        _9476[1] = _2939._m0[1u];
                        _9476[2] = _2939._m0[2u];
                        _9476[3] = _2939._m0[3u];
                        if ((_9476[_16301 >> 7][(_16301 >> 5) & 3] & (1u << uint(_16301 & 31))) != 0u)
                        {
                            float3 _16751;
                            float3 _16752;
                            do
                            {
                                float3 _10624 = _2932._m1[_16301]._m0.xyz - _3495._m0;
                                float _10633 = fast::clamp(1.0 - (length(_10624) / _2932._m1[_16301]._m0.w), 0.0, 1.0);
                                if (_10633 <= 0.0)
                                {
                                    _16752 = _16313;
                                    _16751 = _16310;
                                    break;
                                }
                                float3 _10647 = fast::normalize(_331._m2 * float4(_10624, 0.0)).xyz;
                                float _10662 = dot(_10647, _16297);
                                float _16599;
                                if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m13 != 0))
                                {
                                    _16599 = abs(_10662);
                                }
                                else
                                {
                                    _16599 = fast::max(0.0, _10662);
                                }
                                if ((_10633 * _16599) <= 0.0)
                                {
                                    _16752 = _16313;
                                    _16751 = _16310;
                                    break;
                                }
                                float3 _10734 = (_2932._m1[_16301]._m1.xyz * _2932._m1[_16301]._m1.w) * _331._m13;
                                float3 _10747 = powr(fast::max(mix(float3(dot(_10734, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10734, float3(_331._m14)) * _10633, float3(0.0)), float3(2.2000000476837158203125));
                                float _16657;
                                do
                                {
                                    if (_2932._m1[_16301]._m2.x < 0.0)
                                    {
                                        _16657 = 1.0;
                                        break;
                                    }
                                    float2 _10810 = float2(int2(_2150.get_width(), _2150.get_height()));
                                    float2 _10817 = _2932._m1[_16301]._m2 / _10810;
                                    float3 _10827 = _3495._m0 - _2932._m1[_16301]._m0.xyz;
                                    float _10839 = ((_2932._m1[_16301]._m0.w * 3.0) * (length(_10827) / _2932._m1[_16301]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10861 = (_3495._m0 + ((_3495._m1 * _10839) * (1.0 - fast::max(dot(_3495._m1, fast::normalize(-_10827)), 0.0)))) - _2932._m1[_16301]._m0.xyz;
                                    float _10867 = length(_10861) / _2932._m1[_16301]._m0.w;
                                    float3 _10998 = abs(_10861);
                                    float _11000 = _10998.x;
                                    float _11002 = _10998.y;
                                    bool _11003 = _11000 >= _11002;
                                    bool _11011;
                                    if (_11003)
                                    {
                                        _11011 = _11000 >= _10998.z;
                                    }
                                    else
                                    {
                                        _11011 = _11003;
                                    }
                                    int _16602;
                                    if (_11011)
                                    {
                                        _16602 = (_10861.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11037 = _11002 >= _11000;
                                        bool _11045;
                                        if (_11037)
                                        {
                                            _11045 = _11002 >= _10998.z;
                                        }
                                        else
                                        {
                                            _11045 = _11037;
                                        }
                                        int _16604;
                                        if (_11045)
                                        {
                                            _16604 = (_10861.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16604 = (_10861.z > 0.0) ? 4 : 5;
                                        }
                                        _16602 = _16604;
                                    }
                                    float3 _16607;
                                    float3 _16612;
                                    if (_16602 == 0)
                                    {
                                        _16612 = float3(0.0, -1.0, 0.0);
                                        _16607 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16608;
                                        float3 _16613;
                                        if (_16602 == 1)
                                        {
                                            _16613 = float3(0.0, -1.0, 0.0);
                                            _16608 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16609;
                                            float3 _16614;
                                            if (_16602 == 2)
                                            {
                                                _16614 = float3(0.0, 0.0, 1.0);
                                                _16609 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11109 = _16602 == 3;
                                                float3 _16610;
                                                if (_11109)
                                                {
                                                    _16610 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16610 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16602 == 4));
                                                }
                                                _16614 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11109));
                                                _16609 = _16610;
                                            }
                                            _16613 = _16614;
                                            _16608 = _16609;
                                        }
                                        _16612 = _16613;
                                        _16607 = _16608;
                                    }
                                    float2 _10879 = float2(0.5) / _10810;
                                    float2 _10882 = _10817 + _10879;
                                    float2 _10888 = (_10817 + float2(0.03125)) - _10879;
                                    float _10895 = _10633 * fast::clamp(1.0 - (_3505 * 0.00048828125), 0.0, 1.0);
                                    int _16617;
                                    if (_10895 > 0.300000011920928955078125)
                                    {
                                        _16617 = 1;
                                    }
                                    else
                                    {
                                        _16617 = (_10895 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10908 = max(1, (_331._m18 / _16617));
                                    float _16619;
                                    _16619 = 0.0;
                                    float _10982;
                                    for (int _16618 = 0; _16618 < _10908; _16619 = _10982, _16618++)
                                    {
                                        float3 _10954 = _10861 + (((_16607 * ((_9196 * _2417[_16618].x) - (_9194 * _2417[_16618].y))) - (_16612 * ((_9194 * _2417[_16618].x) + (_9196 * _2417[_16618].y)))) * _10839);
                                        float3 _11126 = abs(_10954);
                                        float _11128 = _11126.x;
                                        float _11130 = _11126.y;
                                        bool _11131 = _11128 >= _11130;
                                        bool _11139;
                                        if (_11131)
                                        {
                                            _11139 = _11128 >= _11126.z;
                                        }
                                        else
                                        {
                                            _11139 = _11131;
                                        }
                                        float _16620;
                                        float _16625;
                                        float _16630;
                                        int _16635;
                                        if (_11139)
                                        {
                                            bool _11145 = _10954.x > 0.0;
                                            float _16621;
                                            if (_11145)
                                            {
                                                _16621 = -_10954.z;
                                            }
                                            else
                                            {
                                                _16621 = _10954.z;
                                            }
                                            _16635 = _11145 ? 0 : 1;
                                            _16630 = _11128;
                                            _16625 = -_10954.y;
                                            _16620 = _16621;
                                        }
                                        else
                                        {
                                            bool _11165 = _11130 >= _11128;
                                            bool _11173;
                                            if (_11165)
                                            {
                                                _11173 = _11130 >= _11126.z;
                                            }
                                            else
                                            {
                                                _11173 = _11165;
                                            }
                                            float _16622;
                                            float _16627;
                                            float _16632;
                                            int _16637;
                                            if (_11173)
                                            {
                                                bool _11179 = _10954.y > 0.0;
                                                float _16628;
                                                if (_11179)
                                                {
                                                    _16628 = _10954.z;
                                                }
                                                else
                                                {
                                                    _16628 = -_10954.z;
                                                }
                                                _16637 = _11179 ? 2 : 3;
                                                _16632 = _11130;
                                                _16627 = _16628;
                                                _16622 = _10954.x;
                                            }
                                            else
                                            {
                                                bool _11197 = _10954.z > 0.0;
                                                float _16624;
                                                if (_11197)
                                                {
                                                    _16624 = _10954.x;
                                                }
                                                else
                                                {
                                                    _16624 = -_10954.x;
                                                }
                                                _16637 = _11197 ? 4 : 5;
                                                _16632 = _11126.z;
                                                _16627 = -_10954.y;
                                                _16622 = _16624;
                                            }
                                            _16635 = _16637;
                                            _16630 = _16632;
                                            _16625 = _16627;
                                            _16620 = _16622;
                                        }
                                        float2 _11222 = (float2(_16620, _16625) / float2(2.0 * _16630)) + float2(0.5);
                                        _11222.y = 1.0 - _11222.y;
                                        float3 _10978 = float3(fast::clamp(_10817 + (_11222 * float2(0.03125)), _10882, _10888), _10867);
                                        float _16640;
                                        do
                                        {
                                            if (_16635 == 0)
                                            {
                                                _16640 = _2150.sample_compare(_2150Smplr, _10978.xy, _10867);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16635 == 1)
                                                {
                                                    _16640 = _2161.sample_compare(_2161Smplr, _10978.xy, _10867);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16635 == 2)
                                                    {
                                                        _16640 = _2172.sample_compare(_2172Smplr, _10978.xy, _10867);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16635 == 3)
                                                        {
                                                            _16640 = _2183.sample_compare(_2183Smplr, _10978.xy, _10867);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16635 == 4)
                                                            {
                                                                _16640 = _2194.sample_compare(_2194Smplr, _10978.xy, _10867);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16640 = _2201.sample_compare(_2201Smplr, _10978.xy, _10867);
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
                                        _10982 = _16619 + _16640;
                                    }
                                    _16657 = _16619 / float(_10908);
                                    break;
                                } while(false);
                                if (_16657 <= 0.0)
                                {
                                    _16752 = _16313;
                                    _16751 = _16310;
                                    break;
                                }
                                float _11297 = fast::max(0.0, _10662);
                                float3 _11302 = fast::normalize(_10647 + _3500);
                                float _11315 = fast::max(0.0, dot(_3500, _16297));
                                float _11317 = _16296.w + 2.0;
                                float _11318 = 2.0 / _11317;
                                float _11324 = 1.0 - _11318;
                                float _11377 = 1.0 - fast::clamp(fast::max(0.0, dot(_11302, _3500)), 0.0, 1.0);
                                float _11380 = _11377 * _11377;
                                _16752 = _16313 + ((_10747 * _16599) * _16657);
                                _16751 = _16310 + (((_10747 * _16657) * (_15906.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9308, fast::max(_9310, _9312)), 0.0, 1.0)) - _15906.xyz) * ((_11380 * _11380) * _11377)))) * ((((_11317 * 0.5) * powr(fast::max(0.0, dot(_11302, _16297)), _16296.w)) * (0.5 / fast::max((_11315 * sqrt(((_11297 * _11297) * _11324) + _11318)) + (_11297 * sqrt(((_11315 * _11315) * _11324) + _11318)), 9.9999997473787516355514526367188e-05))) * _11297));
                                break;
                            } while(false);
                            _17661 = _16752;
                            _17660 = _16751;
                        }
                        else
                        {
                            _17661 = _16313;
                            _17660 = _16310;
                        }
                    }
                    float3 _16364;
                    do
                    {
                        float4 _11496 = _1411.sample(_1411Smplr, _3495._m7);
                        float3 _11504 = ((_11496.xyz * 2.0) - float3(1.0)) * _331._m15;
                        float _11422 = length(_11504);
                        if (_11422 == 0.0)
                        {
                            _16364 = _16313;
                            break;
                        }
                        float _11448 = _11422 * ((dot(_3495._m3, fast::normalize(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz) * _11504)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11448 == 0.0)
                        {
                            _16364 = _16313;
                            break;
                        }
                        float3 _11464 = (_3495._m0 * 0.0500000007450580596923828125) + float3(float(_331._m11) * 0.0005000000237487256526947021484375);
                        float3 _11519 = floor(_11464);
                        float3 _11522 = _11464 - _11519;
                        float3 _11530 = (_11522 * _11522) * (float3(3.0) - (_11522 * 2.0));
                        float3 _11604 = fract(_11519 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11613 = _11604 + float3(dot(_11604, _11604.yxz + float3(19.1900005340576171875)));
                        float _11615 = _11613.x;
                        float _11617 = _11613.y;
                        float _11620 = _11613.z;
                        float3 _11647 = fract((_11519 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11656 = _11647 + float3(dot(_11647, _11647.yxz + float3(19.1900005340576171875)));
                        float _11658 = _11656.x;
                        float _11660 = _11656.y;
                        float _11663 = _11656.z;
                        float _11544 = _11530.x;
                        float3 _11690 = fract((_11519 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11699 = _11690 + float3(dot(_11690, _11690.yxz + float3(19.1900005340576171875)));
                        float _11701 = _11699.x;
                        float _11703 = _11699.y;
                        float _11706 = _11699.z;
                        float3 _11733 = fract((_11519 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11742 = _11733 + float3(dot(_11733, _11733.yxz + float3(19.1900005340576171875)));
                        float _11744 = _11742.x;
                        float _11746 = _11742.y;
                        float _11749 = _11742.z;
                        float _11562 = _11530.z;
                        float3 _11776 = fract((_11519 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11785 = _11776 + float3(dot(_11776, _11776.yxz + float3(19.1900005340576171875)));
                        float _11787 = _11785.x;
                        float _11789 = _11785.y;
                        float _11792 = _11785.z;
                        float3 _11819 = fract((_11519 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11828 = _11819 + float3(dot(_11819, _11819.yxz + float3(19.1900005340576171875)));
                        float _11830 = _11828.x;
                        float _11832 = _11828.y;
                        float _11835 = _11828.z;
                        float3 _11862 = fract((_11519 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11871 = _11862 + float3(dot(_11862, _11862.yxz + float3(19.1900005340576171875)));
                        float _11873 = _11871.x;
                        float _11875 = _11871.y;
                        float _11878 = _11871.z;
                        float3 _11905 = fract((_11519 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11914 = _11905 + float3(dot(_11905, _11905.yxz + float3(19.1900005340576171875)));
                        float _11916 = _11914.x;
                        float _11918 = _11914.y;
                        float _11921 = _11914.z;
                        float _11599 = mix(mix(mix(dot(_11522, float3(-1.0) + (fract(float3((_11615 + _11617) * _11620, (_11615 + _11620) * _11617, (_11617 + _11620) * _11615)) * 2.0)), dot(_11522 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11658 + _11660) * _11663, (_11658 + _11663) * _11660, (_11660 + _11663) * _11658)) * 2.0)), _11544), mix(dot(_11522 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11701 + _11703) * _11706, (_11701 + _11706) * _11703, (_11703 + _11706) * _11701)) * 2.0)), dot(_11522 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11744 + _11746) * _11749, (_11744 + _11749) * _11746, (_11746 + _11749) * _11744)) * 2.0)), _11544), _11562), mix(mix(dot(_11522 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11787 + _11789) * _11792, (_11787 + _11792) * _11789, (_11789 + _11792) * _11787)) * 2.0)), dot(_11522 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11830 + _11832) * _11835, (_11830 + _11835) * _11832, (_11832 + _11835) * _11830)) * 2.0)), _11544), mix(dot(_11522 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11873 + _11875) * _11878, (_11873 + _11878) * _11875, (_11875 + _11878) * _11873)) * 2.0)), dot(_11522 - float3(1.0), float3(-1.0) + (fract(float3((_11916 + _11918) * _11921, (_11916 + _11921) * _11918, (_11918 + _11921) * _11916)) * 2.0)), _11544), _11562), _11530.y);
                        _16364 = _16313 + fast::max(float3(0.0), ((_9632 + _16313) * _11448) * fast::clamp(powr(1.019999980926513671875 - abs(_11599), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11966 = (_1023._m7 & 112) != int(0u);
                    bool _11970 = (_1023._m7 & 8) != int(0u);
                    bool _11973 = _1023._m13 != 0;
                    float3 _16366;
                    float3 _16367;
                    _16367 = _16364;
                    _16366 = _16310;
                    float3 _17674;
                    float3 _17675;
                    float _17820;
                    float _16514;
                    for (int _16365 = 0; _16365 < _331._m27; _16514 = _17820, _16367 = _17675, _16366 = _17674, _16365++)
                    {
                        float3 _11993 = fast::normalize(_331._m2 * float4(_331._m29[_16365]._m0.xyz, 0.0)).xyz;
                        float _11997 = dot(_11993, _16297);
                        float _16482;
                        if ((_11966 || _11970) || _11973)
                        {
                            _16482 = abs(_11997);
                        }
                        else
                        {
                            _16482 = fast::max(0.0, _11997);
                        }
                        if (_16482 <= 0.0)
                        {
                            _17820 = _16514;
                            _17675 = _16367;
                            _17674 = _16366;
                            continue;
                        }
                        float _16528;
                        if (_331._m29[_16365]._m5 > 0.0)
                        {
                            float _12112 = mix(1.0, _1605.sample(_1605Smplr, (((_3495._m0.xy + (_331._m41.xy * (_331._m41.z - _3495._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_16365]._m5 * fast::clamp(1.0 - ((_3495._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                            if (_12112 <= 0.0)
                            {
                                _17820 = _16514;
                                _17675 = _16367;
                                _17674 = _16366;
                                continue;
                            }
                            _16528 = _12112;
                        }
                        else
                        {
                            _16528 = 1.0;
                        }
                        float _16509;
                        do
                        {
                            if (_331._m29[_16365]._m3 == 0)
                            {
                                _16509 = 1.0;
                                break;
                            }
                            float2 _12164 = float2(1.0) / float2(int3(_1720.get_width(), _1720.get_height(), _1720.get_array_size()).xy);
                            bool _16501;
                            float _16510;
                            int _16485 = 0;
                            for (;;)
                            {
                                if (_16485 < _331._m29[_16365]._m3)
                                {
                                    int _12247 = _16485 / 4;
                                    int _12249 = spvSMod(_16485, 4);
                                    float4 _12265 = _331._m29[_16365]._m7[_16485] * float4(_3495._m0 + (_9578 * _331._m29[_16365]._m2[_12247][_12249]), 1.0);
                                    float _12268 = _12265.x * 0.5;
                                    float _12269 = _12268 + 0.5;
                                    float _12272 = _12265.y * 0.5;
                                    float _12273 = 0.5 - _12272;
                                    float _12275 = _12265.z;
                                    float3 _12276 = float3(_12269, _12273, _12275);
                                    float _12292 = _12164.x * 2.0;
                                    float _12293 = fast::min(fast::min(_12269, _12273), fast::min(0.5 - _12268, _12272 + 0.5)) - _12292;
                                    if ((isunordered(_12293, 0.0) || _12293 < 0.0))
                                    {
                                        _16485++;
                                        continue;
                                    }
                                    float _12341 = float(_331._m29[_16365]._m4 + _16485);
                                    int _16486;
                                    float _16487;
                                    _16487 = 0.0;
                                    _16486 = -1;
                                    float _16508;
                                    for (; _16486 <= 1; _16487 = _16508, _16486++)
                                    {
                                        _16508 = _16487;
                                        for (int _16506 = -1; _16506 <= 1; )
                                        {
                                            float4 _12368 = float4(_12276.xy + (float2(float(_16486), float(_16506)) * _12164), _12341, _12275);
                                            _16508 += _1720.sample_compare(_1720Smplr, _12368.xy, uint(rint(_12368.z)), _12275);
                                            _16506++;
                                            continue;
                                        }
                                    }
                                    float _12382 = _16487 * 0.111111111938953399658203125;
                                    int _12313 = _16485 + 1;
                                    bool _12319 = _331._m29[_16365]._m6 > 0.0;
                                    float _16488;
                                    if ((_12313 == _331._m29[_16365]._m3) && _12319)
                                    {
                                        _16488 = mix(1.0, _12382, fast::clamp(_12293 / _331._m29[_16365]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16488 = _12382;
                                    }
                                    float _12189 = _12293 * 10.0;
                                    bool _12191 = _12189 < 1.0;
                                    bool _12198;
                                    if (_12191)
                                    {
                                        _12198 = _12313 < _331._m29[_16365]._m3;
                                    }
                                    else
                                    {
                                        _12198 = _12191;
                                    }
                                    float _16498;
                                    if (_12198)
                                    {
                                        float4 _12407 = _331._m29[_16365]._m7[_12313] * float4(_3495._m0 + (_9578 * _331._m29[_16365]._m2[_12313 / 4][spvSMod(_12313, 4)]), 1.0);
                                        float _12410 = _12407.x * 0.5;
                                        float _12411 = _12410 + 0.5;
                                        float _12414 = _12407.y * 0.5;
                                        float _12415 = 0.5 - _12414;
                                        float _12417 = _12407.z;
                                        float3 _12418 = float3(_12411, _12415, _12417);
                                        float _12435 = fast::min(fast::min(_12411, _12415), fast::min(0.5 - _12410, _12414 + 0.5)) - _12292;
                                        float _16499;
                                        if (_12435 >= 0.0)
                                        {
                                            float _12483 = float(_331._m29[_16365]._m4 + _12313);
                                            int _16493;
                                            float _16494;
                                            _16494 = 0.0;
                                            _16493 = -1;
                                            float _16505;
                                            for (; _16493 <= 1; _16494 = _16505, _16493++)
                                            {
                                                _16505 = _16494;
                                                for (int _16503 = -1; _16503 <= 1; )
                                                {
                                                    float4 _12510 = float4(_12418.xy + (float2(float(_16493), float(_16503)) * _12164), _12483, _12417);
                                                    _16505 += _1720.sample_compare(_1720Smplr, _12510.xy, uint(rint(_12510.z)), _12417);
                                                    _16503++;
                                                    continue;
                                                }
                                            }
                                            float _12524 = _16494 * 0.111111111938953399658203125;
                                            float _16495;
                                            if (((_16485 + 2) == _331._m29[_16365]._m3) && _12319)
                                            {
                                                _16495 = mix(1.0, _12524, fast::clamp(_12435 / _331._m29[_16365]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16495 = _12524;
                                            }
                                            _16499 = mix(_16495, _16488, _12189);
                                        }
                                        else
                                        {
                                            float _16500;
                                            if (_12319)
                                            {
                                                _16500 = mix(1.0, _16488, _12189);
                                            }
                                            else
                                            {
                                                _16500 = _16488;
                                            }
                                            _16499 = _16500;
                                        }
                                        _16498 = _16499;
                                    }
                                    else
                                    {
                                        _16498 = _16488;
                                    }
                                    _16510 = _16498;
                                    _16501 = true;
                                    break;
                                }
                                else
                                {
                                    _16510 = _16514;
                                    _16501 = false;
                                    break;
                                }
                            }
                            if (_16501)
                            {
                                _16509 = _16510;
                                break;
                            }
                            _16509 = 1.0;
                            break;
                        } while(false);
                        float _12039 = _16528 * _16509;
                        if (_12039 <= 0.0)
                        {
                            _17820 = _16509;
                            _17675 = _16367;
                            _17674 = _16366;
                            continue;
                        }
                        float3 _12544 = (_331._m29[_16365]._m1.xyz * _331._m29[_16365]._m1.w) * _331._m13;
                        float3 _12557 = powr(fast::max(mix(float3(dot(_12544, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12544, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12576 = fast::max(0.0, _11997);
                        float3 _12581 = fast::normalize(_11993 + _3500);
                        float _12594 = fast::max(0.0, dot(_3500, _16297));
                        float _12596 = _16296.w + 2.0;
                        float _12597 = 2.0 / _12596;
                        float _12603 = 1.0 - _12597;
                        float _12656 = 1.0 - fast::clamp(fast::max(0.0, dot(_12581, _3500)), 0.0, 1.0);
                        float _12659 = _12656 * _12656;
                        _17820 = _16509;
                        _17675 = _16367 + ((_12557 * _16482) * _12039);
                        _17674 = _16366 + (((_12557 * _12039) * (_15906.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9308, fast::max(_9310, _9312)), 0.0, 1.0)) - _15906.xyz) * ((_12659 * _12659) * _12656)))) * ((((_12596 * 0.5) * powr(fast::max(0.0, dot(_12581, _16297)), _16296.w)) * (0.5 / fast::max((_12594 * sqrt(((_12576 * _12576) * _12603) + _12597)) + (_12576 * sqrt(((_12594 * _12594) * _12603) + _12597)), 9.9999997473787516355514526367188e-05))) * _12576));
                    }
                    _16374 = _16366;
                    _16369 = _16367;
                    _16368 = _9632;
                }
                else
                {
                    _16374 = float3(0.0);
                    _16369 = float3(0.0);
                    _16368 = float3(0.0);
                }
                float3 _16383;
                float3 _16384;
                float3 _16385;
                if (_9182 > 0.0)
                {
                    float3 _9220 = float3(_9182);
                    bool _12707;
                    if (_3515)
                    {
                        _12707 = (_1023._m7 & 120) == 0;
                    }
                    else
                    {
                        _12707 = _3515;
                    }
                    float3 _12710 = fast::normalize(_3495._m1);
                    float3 _16371;
                    _16371 = float3(0.0);
                    float3 _17676;
                    for (int _16370 = 0; _16370 < _331._m27; _16371 = _17676, _16370++)
                    {
                        float _12723 = dot(_331._m29[_16370]._m0.xyz, _12710);
                        float _16460;
                        if (_12707)
                        {
                            _16460 = fast::max(0.0, _12723);
                        }
                        else
                        {
                            _16460 = abs(_12723);
                        }
                        if (_16460 <= 0.0)
                        {
                            _17676 = _16371;
                            continue;
                        }
                        float _16462;
                        if (_331._m29[_16370]._m5 > 0.0)
                        {
                            _16462 = mix(1.0, _1605.sample(_1605Smplr, (((_3495._m0.xy + (_331._m41.xy * (_331._m41.z - _3495._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_16370]._m5 * fast::clamp(1.0 - ((_3495._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16462 = 1.0;
                        }
                        float _16475;
                        if (_16462 > 0.0)
                        {
                            float _16465;
                            do
                            {
                                int _12839 = _331._m29[_16370]._m3 - 1;
                                if (_12839 < 0)
                                {
                                    _16465 = 1.0;
                                    break;
                                }
                                float4 _12920 = _331._m29[_16370]._m7[_12839] * float4(_3495._m0 + (_12710 * _331._m29[_16370]._m2[_12839 / 4][spvSMod(_12839, 4)]), 1.0);
                                float _12923 = _12920.x * 0.5;
                                float _12924 = _12923 + 0.5;
                                float _12927 = _12920.y * 0.5;
                                float _12928 = 0.5 - _12927;
                                float _12930 = _12920.z;
                                float _12948 = fast::min(fast::min(_12924, _12928), fast::min(0.5 - _12923, _12927 + 0.5)) - ((float2(1.0) / float2(int3(_1720.get_width(), _1720.get_height(), _1720.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12948, 0.0) || _12948 < 0.0))
                                {
                                    _16465 = 1.0;
                                    break;
                                }
                                float4 _12875 = float4(_12924, _12928, float(_331._m29[_16370]._m4 + _12839), _12930);
                                float _12877 = _1720.sample_compare(_1720Smplr, _12875.xy, uint(rint(_12875.z)), _12930);
                                float _16464;
                                if (_331._m29[_16370]._m6 > 0.0)
                                {
                                    _16464 = mix(1.0, _12877, fast::clamp(_12948 / _331._m29[_16370]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16464 = _12877;
                                }
                                _16465 = _16464;
                                break;
                            } while(false);
                            _16475 = _16462 * _16465;
                        }
                        else
                        {
                            _16475 = _16462;
                        }
                        float3 _12970 = (_331._m29[_16370]._m1.xyz * _331._m29[_16370]._m1.w) * _331._m13;
                        _17676 = _16371 + ((powr(fast::max(mix(float3(dot(_12970, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12970, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16460) * _16475);
                    }
                    _16385 = mix(_16368, _3495._m9, _9220);
                    _16384 = mix(_16369, _3495._m10 + _16371, _9220);
                    _16383 = _16374 * (1.0 - _9182);
                }
                else
                {
                    _16385 = _16368;
                    _16384 = _16369;
                    _16383 = _16374;
                }
                float4 _3791 = out.m_3489;
                float3 _13004 = powr(fast::max((powr(fast::max(_3791.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16385 * (1.0 - (in.m_3467 * _331._m16))) + _16384, float3(_1023._m18))) + (_16383 * _1023._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3489.x = _13004.x;
                out.m_3489.y = _13004.y;
                out.m_3489.z = _13004.z;
            }
            if ((_1023._m13 & 262144) == 262144)
            {
                float4 _3817 = out.m_3489;
                float3 _3819 = _3817.xyz + (_16200.xyz * _1023._m19);
                out.m_3489.x = _3819.x;
                out.m_3489.y = _3819.y;
                out.m_3489.z = _3819.z;
            }
            float4 _3827 = out.m_3489;
            float4 _16458;
            do
            {
                float _13132 = _331._m6.w * _331._m34;
                float3 _13206 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz)) * _331._m2[3].xyz;
                float3 _13207 = -_13206;
                float _13159 = _13207.z;
                float _13163 = fast::min(_13159, _3495._m0.z);
                float _13167 = fast::max(_13159, _3495._m0.z);
                float _13170 = _13167 - _13163;
                float _16435;
                if (_13170 > 1.0)
                {
                    _16435 = ((fast::min(_13167, _331._m35) - fast::min(_13163, _331._m35)) + (_331._m37 * (exp((-fast::max(fast::max(_13163, _331._m35) - _331._m35, 0.0)) / _331._m37) - exp((-fast::max(fast::max(_13167, _331._m35) - _331._m35, 0.0)) / _331._m37)))) / _13170;
                }
                else
                {
                    _16435 = exp((-fast::max((0.5 * (_13163 + _13167)) - _331._m35, 0.0)) / _331._m37);
                }
                float _13146 = _13132 * smoothstep(_331._m7.x, fast::max(_331._m7.y, _331._m7.x + 1.0), _3505 * mix(_16435, 1.0, _331._m36));
                float _16440;
                do
                {
                    if (_331._m6.w <= 0.0)
                    {
                        _16440 = 0.0;
                        break;
                    }
                    float _16436;
                    do
                    {
                        if (_331._m28.y <= 0.0)
                        {
                            _16436 = 0.0;
                            break;
                        }
                        _16436 = smoothstep(_331._m28.x, fast::max(_331._m28.y, _331._m28.x + 1.0), distance(_13207, _3495._m0));
                        break;
                    } while(false);
                    float _16439;
                    do
                    {
                        if (_331._m7.w <= 0.0)
                        {
                            _16439 = 0.0;
                            break;
                        }
                        float _16438;
                        _16438 = 0.0;
                        for (int _16437 = 0; _16437 < 16; )
                        {
                            float2 _13374 = mix(_13207.xy, _3495._m0.xy, float2((float(_16437) + 0.5) * 0.0625));
                            float2 _13385 = fast::min(_13374 - _331._m8.xy, _331._m8.zw - _13374);
                            _16438 += (1.0 - smoothstep(0.0, _331._m7.w, fast::min(_13385.x, _13385.y)));
                            _16437++;
                            continue;
                        }
                        _16439 = 1.0 - exp(-(((_16438 * 0.375) * distance(_13207.xy, _3495._m0.xy)) / _331._m7.w));
                        break;
                    } while(false);
                    _16440 = _331._m6.w * fast::max(_16436, _16439);
                    break;
                } while(false);
                float _16447;
                if ((_1023._m13 & 16777216) == 16777216)
                {
                    _16447 = 1.0 - smoothstep(_1023._m23, _1023._m24, _3505);
                }
                else
                {
                    _16447 = 1.0;
                }
                if ((_1023._m13 & 67108864) == 67108864)
                {
                    float3 _13046 = mix(_3827.xyz, _331._m6.xyz, float3(_13146));
                    float4 _16151;
                    _16151.x = _13046.x;
                    _16151.y = _13046.y;
                    _16151.z = _13046.z;
                    float3 _13425 = fast::normalize(_3495._m0 + _13206);
                    float4 _13459 = _893.sample(_893Smplr, float3(-_13425.x, _13425.yz));
                    float _13482 = fast::max(dot(_13425, _331._m31.xyz), 0.0);
                    float _13486 = 1.0 - abs(_13425.z);
                    float _16453;
                    do
                    {
                        if (_331._m7.z <= 0.0)
                        {
                            _16453 = 0.0;
                            break;
                        }
                        float3 _13541 = fast::normalize(_13425);
                        float _13543 = _13541.z;
                        float _16452;
                        if (_13543 > 0.0)
                        {
                            _16452 = fast::clamp((fast::max(_331._m35 - _13159, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_13159, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_13543 * _331._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16452 = 1.0;
                        }
                        _16453 = (_13132 * (1.0 - smoothstep(0.0, _331._m7.z, _13543))) * mix(_16452, 1.0, _331._m36);
                        break;
                    } while(false);
                    _16458 = float4(mix(_16151.xyz, mix((_13459.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_13482 * _13482) * _13482) * _13482) * _13486) * _13486) + (0.5 * powr(_13482, 64.0)))), _331._m6.xyz, float3(fast::max(_16453, _331._m6.w * _331._m30.w))), float3(_16440)), _3827.w * _16447);
                    break;
                }
                float4 _16459;
                if (_1023._m25 < 0.0)
                {
                    float3 _13083 = mix(_3827.xyz, _331._m6.xyz, float3(_13146));
                    float4 _16173 = _3827;
                    _16173.x = _13083.x;
                    _16173.y = _13083.y;
                    _16173.z = _13083.z;
                    float3 _13626 = fast::normalize(_3495._m0 + _13206);
                    float4 _13660 = _893.sample(_893Smplr, float3(-_13626.x, _13626.yz));
                    float _13683 = fast::max(dot(_13626, _331._m31.xyz), 0.0);
                    float _13687 = 1.0 - abs(_13626.z);
                    float _16449;
                    do
                    {
                        if (_331._m7.z <= 0.0)
                        {
                            _16449 = 0.0;
                            break;
                        }
                        float3 _13742 = fast::normalize(_13626);
                        float _13744 = _13742.z;
                        float _16448;
                        if (_13744 > 0.0)
                        {
                            _16448 = fast::clamp((fast::max(_331._m35 - _13159, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_13159, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_13744 * _331._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16448 = 1.0;
                        }
                        _16449 = (_13132 * (1.0 - smoothstep(0.0, _331._m7.z, _13744))) * mix(_16448, 1.0, _331._m36);
                        break;
                    } while(false);
                    float3 _13096 = mix(_16173.xyz, mix((_13660.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_13683 * _13683) * _13683) * _13683) * _13687) * _13687) + (0.5 * powr(_13683, 64.0)))), _331._m6.xyz, float3(fast::max(_16449, _331._m6.w * _331._m30.w))), float3(_16440));
                    float4 _16186 = _16173;
                    _16186.x = _13096.x;
                    _16186.y = _13096.y;
                    _16186.z = _13096.z;
                    _16459 = _16186;
                }
                else
                {
                    _16459 = mix(float4(_1023._m25, _1023._m25, _1023._m25, _1023._m26), _3827, float4(((1.0 - _13146) * (1.0 - _16440)) * _16447));
                }
                _16458 = _16459;
                break;
            } while(false);
            out.m_3489 = _16458;
        }
        if (_331._m26 == 1)
        {
            float3 _17162;
            do
            {
                int3 _13871 = clamp(int3(floor(((_3495._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                int _13898 = (((((_13871.z * int(_331._m5._m3.y)) + _13871.y) * int(_331._m5._m3.x)) + _13871.x) * 2) + 1;
                if (_1337._m0[_13898] < 3)
                {
                    _17162 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1337._m0[_13898] < 6)
                    {
                        _17162 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1337._m0[_13898] < 9)
                        {
                            _17162 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17162 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3489.x = _17162.x;
            out.m_3489.y = _17162.y;
            out.m_3489.z = _17162.z;
        }
        break;
    } while(false);
    return out;
}


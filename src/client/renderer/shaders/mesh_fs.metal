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

struct _2860
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2862
{
    int _m0;
    _2860 _m1[1];
};

struct _2892
{
    int _m0;
    _2860 _m1[1];
};

struct _2899
{
    uint4 _m0[4];
    float _m1;
};

constant float _15944 = {};
constant float3 _15951 = {};
constant float4 _15970 = {};
constant float4 _17824 = {};

constant spvUnsafeArray<float2, 16> _2417 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3450 [[color(0)]];
    float m_3439 [[color(1)]];
};

struct main0_in
{
    float3 m_3456_m0 [[user(locn0)]];
    float3 m_3456_m1 [[user(locn1)]];
    float3 m_3456_m2 [[user(locn2)]];
    float3 m_3456_m3 [[user(locn3)]];
    float3 m_3456_m4 [[user(locn4)]];
    float3 m_3456_m5 [[user(locn5)]];
    float2 m_3456_m6 [[user(locn6)]];
    float3 m_3456_m7 [[user(locn7)]];
    float4 m_3456_m8 [[user(locn8)]];
    float3 m_3456_m9 [[user(locn9)]];
    float3 m_3456_m10 [[user(locn10)]];
    float m_3456_m11 [[user(locn11)]];
    float m_3428 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _329& _331 [[buffer(0)]], constant _2899& _2901 [[buffer(1)]], constant _1021& _1023 [[buffer(2)]], const device _2862& _2864 [[buffer(3)]], const device _2892& _2894 [[buffer(4)]], const device _1335& _1337 [[buffer(5)]], const device _1352& _1354 [[buffer(6)]], texture2d_array<float> _998 [[texture(0)]], depth2d<float> _2150 [[texture(1)]], depth2d<float> _2161 [[texture(2)]], depth2d<float> _2172 [[texture(3)]], depth2d<float> _2183 [[texture(4)]], depth2d<float> _2194 [[texture(5)]], depth2d<float> _2201 [[texture(6)]], texture3d<float> _1411 [[texture(7)]], texture3d<float> _1426 [[texture(8)]], texturecube<float> _893 [[texture(9)]], texture2d<float> _1129 [[texture(10)]], texture2d<float> _1133 [[texture(11)]], depth2d_array<float> _1720 [[texture(12)]], texture2d<float> _1605 [[texture(13)]], sampler _998Smplr [[sampler(0)]], sampler _2150Smplr [[sampler(1)]], sampler _2161Smplr [[sampler(2)]], sampler _2172Smplr [[sampler(3)]], sampler _2183Smplr [[sampler(4)]], sampler _2194Smplr [[sampler(5)]], sampler _2201Smplr [[sampler(6)]], sampler _1411Smplr [[sampler(7)]], sampler _1426Smplr [[sampler(8)]], sampler _893Smplr [[sampler(9)]], sampler _1129Smplr [[sampler(10)]], sampler _1133Smplr [[sampler(11)]], sampler _1720Smplr [[sampler(12)]], sampler _1605Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _255 _3456 = {};
    _3456._m0 = in.m_3456_m0;
    _3456._m1 = in.m_3456_m1;
    _3456._m2 = in.m_3456_m2;
    _3456._m3 = in.m_3456_m3;
    _3456._m4 = in.m_3456_m4;
    _3456._m5 = in.m_3456_m5;
    _3456._m6 = in.m_3456_m6;
    _3456._m7 = in.m_3456_m7;
    _3456._m8 = in.m_3456_m8;
    _3456._m9 = in.m_3456_m9;
    _3456._m10 = in.m_3456_m10;
    _3456._m11 = in.m_3456_m11;
    do
    {
        out.m_3439 = gl_FragCoord.z;
        if (_331._m25 != 0)
        {
            out.m_3450 = float4(1.0);
            break;
        }
        float3 _3461 = fast::normalize(-_3456._m2);
        float _3466 = length(_3456._m2);
        bool _3476 = _1023._m13 == 0;
        if (_3476)
        {
            float3 _3903 = float3(_3456._m6, 0.0);
            float4 _3904 = _998.sample(_998Smplr, _3903.xy, uint(rint(_3903.z)));
            float4 _16691;
            do
            {
                if (int3(_998.get_width(), _998.get_height(), _998.get_array_size()).z < 4)
                {
                    _16691 = float4(0.0);
                    break;
                }
                float3 _3921 = float3(_3456._m6, 3.0);
                _16691 = _998.sample(_998Smplr, _3921.xy, uint(rint(_3921.z)));
                break;
            } while(false);
            float3 _3496 = _3904.xyz * (1.0 - _16691.w);
            _3904.x = _3496.x;
            _3904.y = _3496.y;
            _3904.z = _3496.z;
            float3 _3516 = _3904.xyz + ((_1023._m32[0] * _16691.x).xyz * _16691.w);
            float4 _15325 = _3904;
            _15325.x = _3516.x;
            _15325.y = _3516.y;
            _15325.z = _3516.z;
            float3 _3535 = _15325.xyz + ((_1023._m32[1] * _16691.y).xyz * _16691.w);
            float4 _15333 = _15325;
            _15333.x = _3535.x;
            _15333.y = _3535.y;
            _15333.z = _3535.z;
            float3 _3554 = _15333.xyz + ((_1023._m32[2] * _16691.z).xyz * _16691.w);
            float4 _15341 = _15333;
            _15341.x = _3554.x;
            _15341.y = _3554.y;
            _15341.z = _3554.z;
            float4 _16695;
            if (_331._m26 == 2)
            {
                float3 _16693;
                do
                {
                    int3 _3984 = clamp(int3(floor(((_3456._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                    int _4011 = (((((_3984.z * int(_331._m5._m3.y)) + _3984.y) * int(_331._m5._m3.x)) + _3984.x) * 2) + 1;
                    if (_1337._m0[_4011] < 3)
                    {
                        _16693 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1337._m0[_4011] < 6)
                        {
                            _16693 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1337._m0[_4011] < 9)
                            {
                                _16693 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16693 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3933 = _16693 * (0.5 + dot(_15341.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15350 = _15341;
                _15350.x = _3933.x;
                _15350.y = _3933.y;
                _15350.z = _3933.z;
                _16695 = _15350;
            }
            else
            {
                _16695 = _15341;
            }
            out.m_3450 = _16695 * _3456._m8;
            float _4048 = fast::clamp((_3466 - _331._m17) * 0.0078125, 0.0, 1.0);
            float3 _16813;
            float3 _16814;
            float3 _16819;
            float4 _16834;
            float3 _16838;
            if (_4048 < 1.0)
            {
                float4 _16741;
                float3 _16742;
                if ((_1023._m13 & 131072) == 131072)
                {
                    float _4125 = powr(1.0 + _1023._m10, 4.0);
                    _16742 = fast::normalize(_3456._m3);
                    _16741 = float4(_16695.xyz * powr(8.0 / (_4125 + 2.0), 0.4545454680919647216796875), _4125);
                }
                else
                {
                    float3 _4187 = float3(_3456._m6, 1.0);
                    float3 _4198 = float3(_1023._m9, _1023._m9, 1.0);
                    float3 _4221 = float3(_3456._m6, 2.0);
                    float4 _4222 = _998.sample(_998Smplr, _4221.xy, uint(rint(_4221.z)));
                    float2 _4243;
                    _4243.x = _998.calculate_clamped_lod(_998Smplr, _3456._m6);
                    _4243.y = _998.calculate_unclamped_lod(_998Smplr, _3456._m6);
                    float _4265 = powr(1.0 + (_1023._m10 * _4222.w), 4.0);
                    _16742 = fast::normalize(float3x3(_3456._m4, _3456._m5, _3456._m3) * (((_998.sample(_998Smplr, _4187.xy, uint(rint(_4187.z))).xyz * 2.0) - float3(1.0)) * _4198));
                    _16741 = float4(_4222.xyz, _4265 * fast::min(1.0 / (1.0 + (_4265 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _4187.xy, uint(rint(_4187.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4198), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4265 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _4187.xy, uint(rint(_4187.z)), level(fast::max(1.0, _4243.x))).xyz * 2.0) - float3(1.0)) * _4198), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4321 = powr(fast::max(_16741.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4174 = _4321.x;
                float4 _15357 = _16741;
                _15357.x = _4174;
                float _4176 = _4321.y;
                _15357.y = _4176;
                float _4178 = _4321.z;
                _15357.z = _4178;
                float _4329 = fract(sin(dot(_3456._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4060 = sin(_4329);
                float _4062 = cos(_4329);
                float3 _4444 = fast::normalize(_3456._m1);
                float _4465 = 0.5 * _4444.z;
                float4 _4503 = _1426.sample(_1426Smplr, _3456._m7);
                float4 _4510 = _1426.sample(_1426Smplr, _3456._m7);
                float _4475 = fast::max(0.25, _4503.y) * (1.0 - (_4510.x * _331._m16));
                float3 _16744;
                _16744 = float3(0.0);
                for (int _16743 = 0; _16743 < _331._m27; )
                {
                    float3 _4563 = (_331._m29[_16743]._m1.xyz * _331._m29[_16743]._m1.w) * _331._m13;
                    _16744 += (powr(fast::max(mix(float3(dot(_4563, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4563, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_331._m29[_16743]._m0.z, 0.0));
                    _16743++;
                    continue;
                }
                float3 _4498 = (powr(fast::max((powr(float3(2.0) + _893.sample(_893Smplr, _4444, level(6.0)).xyz, float3(2.0)) * float3(_331._m12)) * _4475, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4465)) + (((_16744 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4475), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4465));
                float3 _16756;
                float3 _16759;
                if (_331._m23 == 0)
                {
                    int3 _4604 = clamp(int3(floor(((_3456._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                    int _4625 = ((((_4604.z * int(_331._m5._m3.y)) + _4604.y) * int(_331._m5._m3.x)) + _4604.x) * 2;
                    int _4631 = _4625 + 1;
                    float3 _16757;
                    float3 _16760;
                    _16760 = float3(0.0);
                    _16757 = float3(0.0);
                    float3 _17364;
                    float3 _17365;
                    for (int _16745 = 0; _16745 < _1337._m0[_4631]; _16760 = _17365, _16757 = _17364, _16745++)
                    {
                        int _4374 = _1337._m0[_4625] + _16745;
                        do
                        {
                            float3 _4668 = _2864._m1[_1354._m0[_4374]]._m0.xyz - _3456._m0;
                            float _4677 = fast::clamp(1.0 - (length(_4668) / _2864._m1[_1354._m0[_4374]]._m0.w), 0.0, 1.0);
                            if (_4677 <= 0.0)
                            {
                                _17365 = _16760;
                                _17364 = _16757;
                                break;
                            }
                            float3 _4691 = fast::normalize(_331._m2 * float4(_4668, 0.0)).xyz;
                            float _4706 = dot(_4691, _16742);
                            float _17212;
                            if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m13 != 0))
                            {
                                _17212 = abs(_4706);
                            }
                            else
                            {
                                _17212 = fast::max(0.0, _4706);
                            }
                            if ((_4677 * _17212) <= 0.0)
                            {
                                _17365 = _16760;
                                _17364 = _16757;
                                break;
                            }
                            float3 _4778 = (_2864._m1[_1354._m0[_4374]]._m1.xyz * _2864._m1[_1354._m0[_4374]]._m1.w) * _331._m13;
                            float3 _4791 = powr(fast::max(mix(float3(dot(_4778, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4778, float3(_331._m14)) * _4677, float3(0.0)), float3(2.2000000476837158203125));
                            float _17270;
                            do
                            {
                                if (_2864._m1[_1354._m0[_4374]]._m2.x < 0.0)
                                {
                                    _17270 = 1.0;
                                    break;
                                }
                                float2 _4854 = float2(int2(_2150.get_width(), _2150.get_height()));
                                float2 _4861 = _2864._m1[_1354._m0[_4374]]._m2 / _4854;
                                float3 _4871 = _3456._m0 - _2864._m1[_1354._m0[_4374]]._m0.xyz;
                                float _4883 = ((_2864._m1[_1354._m0[_4374]]._m0.w * 3.0) * (length(_4871) / _2864._m1[_1354._m0[_4374]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4905 = (_3456._m0 + ((_3456._m1 * _4883) * (1.0 - fast::max(dot(_3456._m1, fast::normalize(-_4871)), 0.0)))) - _2864._m1[_1354._m0[_4374]]._m0.xyz;
                                float _4911 = length(_4905) / _2864._m1[_1354._m0[_4374]]._m0.w;
                                float3 _5042 = abs(_4905);
                                float _5044 = _5042.x;
                                float _5046 = _5042.y;
                                bool _5047 = _5044 >= _5046;
                                bool _5055;
                                if (_5047)
                                {
                                    _5055 = _5044 >= _5042.z;
                                }
                                else
                                {
                                    _5055 = _5047;
                                }
                                int _17215;
                                if (_5055)
                                {
                                    _17215 = (_4905.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5081 = _5046 >= _5044;
                                    bool _5089;
                                    if (_5081)
                                    {
                                        _5089 = _5046 >= _5042.z;
                                    }
                                    else
                                    {
                                        _5089 = _5081;
                                    }
                                    int _17217;
                                    if (_5089)
                                    {
                                        _17217 = (_4905.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17217 = (_4905.z > 0.0) ? 4 : 5;
                                    }
                                    _17215 = _17217;
                                }
                                float3 _17220;
                                float3 _17225;
                                if (_17215 == 0)
                                {
                                    _17225 = float3(0.0, -1.0, 0.0);
                                    _17220 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17221;
                                    float3 _17226;
                                    if (_17215 == 1)
                                    {
                                        _17226 = float3(0.0, -1.0, 0.0);
                                        _17221 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17222;
                                        float3 _17227;
                                        if (_17215 == 2)
                                        {
                                            _17227 = float3(0.0, 0.0, 1.0);
                                            _17222 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5153 = _17215 == 3;
                                            float3 _17223;
                                            if (_5153)
                                            {
                                                _17223 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17223 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17215 == 4));
                                            }
                                            _17227 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5153));
                                            _17222 = _17223;
                                        }
                                        _17226 = _17227;
                                        _17221 = _17222;
                                    }
                                    _17225 = _17226;
                                    _17220 = _17221;
                                }
                                float2 _4923 = float2(0.5) / _4854;
                                float2 _4926 = _4861 + _4923;
                                float2 _4932 = (_4861 + float2(0.03125)) - _4923;
                                float _4939 = _4677 * fast::clamp(1.0 - (_3466 * 0.00048828125), 0.0, 1.0);
                                int _17230;
                                if (_4939 > 0.300000011920928955078125)
                                {
                                    _17230 = 1;
                                }
                                else
                                {
                                    _17230 = (_4939 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4952 = max(1, (_331._m18 / _17230));
                                float _17232;
                                _17232 = 0.0;
                                float _5026;
                                for (int _17231 = 0; _17231 < _4952; _17232 = _5026, _17231++)
                                {
                                    float3 _4998 = _4905 + (((_17220 * ((_4062 * _2417[_17231].x) - (_4060 * _2417[_17231].y))) - (_17225 * ((_4060 * _2417[_17231].x) + (_4062 * _2417[_17231].y)))) * _4883);
                                    float3 _5170 = abs(_4998);
                                    float _5172 = _5170.x;
                                    float _5174 = _5170.y;
                                    bool _5175 = _5172 >= _5174;
                                    bool _5183;
                                    if (_5175)
                                    {
                                        _5183 = _5172 >= _5170.z;
                                    }
                                    else
                                    {
                                        _5183 = _5175;
                                    }
                                    float _17233;
                                    float _17238;
                                    float _17243;
                                    int _17248;
                                    if (_5183)
                                    {
                                        bool _5189 = _4998.x > 0.0;
                                        float _17234;
                                        if (_5189)
                                        {
                                            _17234 = -_4998.z;
                                        }
                                        else
                                        {
                                            _17234 = _4998.z;
                                        }
                                        _17248 = _5189 ? 0 : 1;
                                        _17243 = _5172;
                                        _17238 = -_4998.y;
                                        _17233 = _17234;
                                    }
                                    else
                                    {
                                        bool _5209 = _5174 >= _5172;
                                        bool _5217;
                                        if (_5209)
                                        {
                                            _5217 = _5174 >= _5170.z;
                                        }
                                        else
                                        {
                                            _5217 = _5209;
                                        }
                                        float _17235;
                                        float _17240;
                                        float _17245;
                                        int _17250;
                                        if (_5217)
                                        {
                                            bool _5223 = _4998.y > 0.0;
                                            float _17241;
                                            if (_5223)
                                            {
                                                _17241 = _4998.z;
                                            }
                                            else
                                            {
                                                _17241 = -_4998.z;
                                            }
                                            _17250 = _5223 ? 2 : 3;
                                            _17245 = _5174;
                                            _17240 = _17241;
                                            _17235 = _4998.x;
                                        }
                                        else
                                        {
                                            bool _5241 = _4998.z > 0.0;
                                            float _17237;
                                            if (_5241)
                                            {
                                                _17237 = _4998.x;
                                            }
                                            else
                                            {
                                                _17237 = -_4998.x;
                                            }
                                            _17250 = _5241 ? 4 : 5;
                                            _17245 = _5170.z;
                                            _17240 = -_4998.y;
                                            _17235 = _17237;
                                        }
                                        _17248 = _17250;
                                        _17243 = _17245;
                                        _17238 = _17240;
                                        _17233 = _17235;
                                    }
                                    float2 _5266 = (float2(_17233, _17238) / float2(2.0 * _17243)) + float2(0.5);
                                    _5266.y = 1.0 - _5266.y;
                                    float3 _5022 = float3(fast::clamp(_4861 + (_5266 * float2(0.03125)), _4926, _4932), _4911);
                                    float _17253;
                                    do
                                    {
                                        if (_17248 == 0)
                                        {
                                            _17253 = _2150.sample_compare(_2150Smplr, _5022.xy, _4911);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17248 == 1)
                                            {
                                                _17253 = _2161.sample_compare(_2161Smplr, _5022.xy, _4911);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17248 == 2)
                                                {
                                                    _17253 = _2172.sample_compare(_2172Smplr, _5022.xy, _4911);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17248 == 3)
                                                    {
                                                        _17253 = _2183.sample_compare(_2183Smplr, _5022.xy, _4911);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17248 == 4)
                                                        {
                                                            _17253 = _2194.sample_compare(_2194Smplr, _5022.xy, _4911);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17253 = _2201.sample_compare(_2201Smplr, _5022.xy, _4911);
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
                                    _5026 = _17232 + _17253;
                                }
                                _17270 = _17232 / float(_4952);
                                break;
                            } while(false);
                            if (_17270 <= 0.0)
                            {
                                _17365 = _16760;
                                _17364 = _16757;
                                break;
                            }
                            float3 _5341 = fast::normalize(_4691 + _3461);
                            float _5346 = fast::max(0.0, dot(_5341, _3461));
                            float _5383 = 1.0 - fast::clamp(_5346, 0.0, 1.0);
                            float _5386 = _5383 * _5383;
                            _17365 = _16760 + ((_4791 * _17212) * _17270);
                            _17364 = _16757 + (((_4791 * _17270) * (_15357.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4174, fast::max(_4176, _4178)), 0.0, 1.0)) - _15357.xyz) * ((_5386 * _5386) * _5383)))) * (((((_16741.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_5341, _16742)), _16741.w)) / fast::max(_5346 * _5346, 0.0199999995529651641845703125)) * fast::max(0.0, _4706)));
                            break;
                        } while(false);
                    }
                    _16759 = _16760;
                    _16756 = _16757;
                }
                else
                {
                    _16759 = float3(0.0);
                    _16756 = float3(0.0);
                }
                float3 _16755;
                float3 _16758;
                _16758 = _16759;
                _16755 = _16756;
                spvUnsafeArray<uint4, 4> _4342;
                float3 _17557;
                float3 _17558;
                for (int _16746 = 0; _16746 < _2894._m0; _16758 = _17558, _16755 = _17557, _16746++)
                {
                    _4342[0] = _2901._m0[0u];
                    _4342[1] = _2901._m0[1u];
                    _4342[2] = _2901._m0[2u];
                    _4342[3] = _2901._m0[3u];
                    if ((_4342[_16746 >> 7][(_16746 >> 5) & 3] & (1u << uint(_16746 & 31))) != 0u)
                    {
                        float3 _17184;
                        float3 _17185;
                        do
                        {
                            float3 _5452 = _2894._m1[_16746]._m0.xyz - _3456._m0;
                            float _5461 = fast::clamp(1.0 - (length(_5452) / _2894._m1[_16746]._m0.w), 0.0, 1.0);
                            if (_5461 <= 0.0)
                            {
                                _17185 = _16758;
                                _17184 = _16755;
                                break;
                            }
                            float3 _5475 = fast::normalize(_331._m2 * float4(_5452, 0.0)).xyz;
                            float _5490 = dot(_5475, _16742);
                            float _17032;
                            if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m13 != 0))
                            {
                                _17032 = abs(_5490);
                            }
                            else
                            {
                                _17032 = fast::max(0.0, _5490);
                            }
                            if ((_5461 * _17032) <= 0.0)
                            {
                                _17185 = _16758;
                                _17184 = _16755;
                                break;
                            }
                            float3 _5562 = (_2894._m1[_16746]._m1.xyz * _2894._m1[_16746]._m1.w) * _331._m13;
                            float3 _5575 = powr(fast::max(mix(float3(dot(_5562, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5562, float3(_331._m14)) * _5461, float3(0.0)), float3(2.2000000476837158203125));
                            float _17090;
                            do
                            {
                                if (_2894._m1[_16746]._m2.x < 0.0)
                                {
                                    _17090 = 1.0;
                                    break;
                                }
                                float2 _5638 = float2(int2(_2150.get_width(), _2150.get_height()));
                                float2 _5645 = _2894._m1[_16746]._m2 / _5638;
                                float3 _5655 = _3456._m0 - _2894._m1[_16746]._m0.xyz;
                                float _5667 = ((_2894._m1[_16746]._m0.w * 3.0) * (length(_5655) / _2894._m1[_16746]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5689 = (_3456._m0 + ((_3456._m1 * _5667) * (1.0 - fast::max(dot(_3456._m1, fast::normalize(-_5655)), 0.0)))) - _2894._m1[_16746]._m0.xyz;
                                float _5695 = length(_5689) / _2894._m1[_16746]._m0.w;
                                float3 _5826 = abs(_5689);
                                float _5828 = _5826.x;
                                float _5830 = _5826.y;
                                bool _5831 = _5828 >= _5830;
                                bool _5839;
                                if (_5831)
                                {
                                    _5839 = _5828 >= _5826.z;
                                }
                                else
                                {
                                    _5839 = _5831;
                                }
                                int _17035;
                                if (_5839)
                                {
                                    _17035 = (_5689.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5865 = _5830 >= _5828;
                                    bool _5873;
                                    if (_5865)
                                    {
                                        _5873 = _5830 >= _5826.z;
                                    }
                                    else
                                    {
                                        _5873 = _5865;
                                    }
                                    int _17037;
                                    if (_5873)
                                    {
                                        _17037 = (_5689.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17037 = (_5689.z > 0.0) ? 4 : 5;
                                    }
                                    _17035 = _17037;
                                }
                                float3 _17040;
                                float3 _17045;
                                if (_17035 == 0)
                                {
                                    _17045 = float3(0.0, -1.0, 0.0);
                                    _17040 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17041;
                                    float3 _17046;
                                    if (_17035 == 1)
                                    {
                                        _17046 = float3(0.0, -1.0, 0.0);
                                        _17041 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17042;
                                        float3 _17047;
                                        if (_17035 == 2)
                                        {
                                            _17047 = float3(0.0, 0.0, 1.0);
                                            _17042 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5937 = _17035 == 3;
                                            float3 _17043;
                                            if (_5937)
                                            {
                                                _17043 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17043 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17035 == 4));
                                            }
                                            _17047 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5937));
                                            _17042 = _17043;
                                        }
                                        _17046 = _17047;
                                        _17041 = _17042;
                                    }
                                    _17045 = _17046;
                                    _17040 = _17041;
                                }
                                float2 _5707 = float2(0.5) / _5638;
                                float2 _5710 = _5645 + _5707;
                                float2 _5716 = (_5645 + float2(0.03125)) - _5707;
                                float _5723 = _5461 * fast::clamp(1.0 - (_3466 * 0.00048828125), 0.0, 1.0);
                                int _17050;
                                if (_5723 > 0.300000011920928955078125)
                                {
                                    _17050 = 1;
                                }
                                else
                                {
                                    _17050 = (_5723 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5736 = max(1, (_331._m18 / _17050));
                                float _17052;
                                _17052 = 0.0;
                                float _5810;
                                for (int _17051 = 0; _17051 < _5736; _17052 = _5810, _17051++)
                                {
                                    float3 _5782 = _5689 + (((_17040 * ((_4062 * _2417[_17051].x) - (_4060 * _2417[_17051].y))) - (_17045 * ((_4060 * _2417[_17051].x) + (_4062 * _2417[_17051].y)))) * _5667);
                                    float3 _5954 = abs(_5782);
                                    float _5956 = _5954.x;
                                    float _5958 = _5954.y;
                                    bool _5959 = _5956 >= _5958;
                                    bool _5967;
                                    if (_5959)
                                    {
                                        _5967 = _5956 >= _5954.z;
                                    }
                                    else
                                    {
                                        _5967 = _5959;
                                    }
                                    float _17053;
                                    float _17058;
                                    float _17063;
                                    int _17068;
                                    if (_5967)
                                    {
                                        bool _5973 = _5782.x > 0.0;
                                        float _17054;
                                        if (_5973)
                                        {
                                            _17054 = -_5782.z;
                                        }
                                        else
                                        {
                                            _17054 = _5782.z;
                                        }
                                        _17068 = _5973 ? 0 : 1;
                                        _17063 = _5956;
                                        _17058 = -_5782.y;
                                        _17053 = _17054;
                                    }
                                    else
                                    {
                                        bool _5993 = _5958 >= _5956;
                                        bool _6001;
                                        if (_5993)
                                        {
                                            _6001 = _5958 >= _5954.z;
                                        }
                                        else
                                        {
                                            _6001 = _5993;
                                        }
                                        float _17055;
                                        float _17060;
                                        float _17065;
                                        int _17070;
                                        if (_6001)
                                        {
                                            bool _6007 = _5782.y > 0.0;
                                            float _17061;
                                            if (_6007)
                                            {
                                                _17061 = _5782.z;
                                            }
                                            else
                                            {
                                                _17061 = -_5782.z;
                                            }
                                            _17070 = _6007 ? 2 : 3;
                                            _17065 = _5958;
                                            _17060 = _17061;
                                            _17055 = _5782.x;
                                        }
                                        else
                                        {
                                            bool _6025 = _5782.z > 0.0;
                                            float _17057;
                                            if (_6025)
                                            {
                                                _17057 = _5782.x;
                                            }
                                            else
                                            {
                                                _17057 = -_5782.x;
                                            }
                                            _17070 = _6025 ? 4 : 5;
                                            _17065 = _5954.z;
                                            _17060 = -_5782.y;
                                            _17055 = _17057;
                                        }
                                        _17068 = _17070;
                                        _17063 = _17065;
                                        _17058 = _17060;
                                        _17053 = _17055;
                                    }
                                    float2 _6050 = (float2(_17053, _17058) / float2(2.0 * _17063)) + float2(0.5);
                                    _6050.y = 1.0 - _6050.y;
                                    float3 _5806 = float3(fast::clamp(_5645 + (_6050 * float2(0.03125)), _5710, _5716), _5695);
                                    float _17073;
                                    do
                                    {
                                        if (_17068 == 0)
                                        {
                                            _17073 = _2150.sample_compare(_2150Smplr, _5806.xy, _5695);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17068 == 1)
                                            {
                                                _17073 = _2161.sample_compare(_2161Smplr, _5806.xy, _5695);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17068 == 2)
                                                {
                                                    _17073 = _2172.sample_compare(_2172Smplr, _5806.xy, _5695);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17068 == 3)
                                                    {
                                                        _17073 = _2183.sample_compare(_2183Smplr, _5806.xy, _5695);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17068 == 4)
                                                        {
                                                            _17073 = _2194.sample_compare(_2194Smplr, _5806.xy, _5695);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17073 = _2201.sample_compare(_2201Smplr, _5806.xy, _5695);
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
                                    _5810 = _17052 + _17073;
                                }
                                _17090 = _17052 / float(_5736);
                                break;
                            } while(false);
                            if (_17090 <= 0.0)
                            {
                                _17185 = _16758;
                                _17184 = _16755;
                                break;
                            }
                            float3 _6125 = fast::normalize(_5475 + _3461);
                            float _6130 = fast::max(0.0, dot(_6125, _3461));
                            float _6167 = 1.0 - fast::clamp(_6130, 0.0, 1.0);
                            float _6170 = _6167 * _6167;
                            _17185 = _16758 + ((_5575 * _17032) * _17090);
                            _17184 = _16755 + (((_5575 * _17090) * (_15357.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4174, fast::max(_4176, _4178)), 0.0, 1.0)) - _15357.xyz) * ((_6170 * _6170) * _6167)))) * (((((_16741.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_6125, _16742)), _16741.w)) / fast::max(_6130 * _6130, 0.0199999995529651641845703125)) * fast::max(0.0, _5490)));
                            break;
                        } while(false);
                        _17558 = _17185;
                        _17557 = _17184;
                    }
                    else
                    {
                        _17558 = _16758;
                        _17557 = _16755;
                    }
                }
                float3 _16809;
                do
                {
                    float4 _6286 = _1411.sample(_1411Smplr, _3456._m7);
                    float3 _6294 = ((_6286.xyz * 2.0) - float3(1.0)) * _331._m15;
                    float _6212 = length(_6294);
                    if (_6212 == 0.0)
                    {
                        _16809 = _16758;
                        break;
                    }
                    float _6238 = _6212 * ((dot(_3456._m3, fast::normalize(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz) * _6294)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6238 == 0.0)
                    {
                        _16809 = _16758;
                        break;
                    }
                    float3 _6254 = (_3456._m0 * 0.0500000007450580596923828125) + float3(float(_331._m11) * 0.0005000000237487256526947021484375);
                    float3 _6309 = floor(_6254);
                    float3 _6312 = _6254 - _6309;
                    float3 _6320 = (_6312 * _6312) * (float3(3.0) - (_6312 * 2.0));
                    float3 _6394 = fract(_6309 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6403 = _6394 + float3(dot(_6394, _6394.yxz + float3(19.1900005340576171875)));
                    float _6405 = _6403.x;
                    float _6407 = _6403.y;
                    float _6410 = _6403.z;
                    float3 _6437 = fract((_6309 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6446 = _6437 + float3(dot(_6437, _6437.yxz + float3(19.1900005340576171875)));
                    float _6448 = _6446.x;
                    float _6450 = _6446.y;
                    float _6453 = _6446.z;
                    float _6334 = _6320.x;
                    float3 _6480 = fract((_6309 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6489 = _6480 + float3(dot(_6480, _6480.yxz + float3(19.1900005340576171875)));
                    float _6491 = _6489.x;
                    float _6493 = _6489.y;
                    float _6496 = _6489.z;
                    float3 _6523 = fract((_6309 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6532 = _6523 + float3(dot(_6523, _6523.yxz + float3(19.1900005340576171875)));
                    float _6534 = _6532.x;
                    float _6536 = _6532.y;
                    float _6539 = _6532.z;
                    float _6352 = _6320.z;
                    float3 _6566 = fract((_6309 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6575 = _6566 + float3(dot(_6566, _6566.yxz + float3(19.1900005340576171875)));
                    float _6577 = _6575.x;
                    float _6579 = _6575.y;
                    float _6582 = _6575.z;
                    float3 _6609 = fract((_6309 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6618 = _6609 + float3(dot(_6609, _6609.yxz + float3(19.1900005340576171875)));
                    float _6620 = _6618.x;
                    float _6622 = _6618.y;
                    float _6625 = _6618.z;
                    float3 _6652 = fract((_6309 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6661 = _6652 + float3(dot(_6652, _6652.yxz + float3(19.1900005340576171875)));
                    float _6663 = _6661.x;
                    float _6665 = _6661.y;
                    float _6668 = _6661.z;
                    float3 _6695 = fract((_6309 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6704 = _6695 + float3(dot(_6695, _6695.yxz + float3(19.1900005340576171875)));
                    float _6706 = _6704.x;
                    float _6708 = _6704.y;
                    float _6711 = _6704.z;
                    float _6389 = mix(mix(mix(dot(_6312, float3(-1.0) + (fract(float3((_6405 + _6407) * _6410, (_6405 + _6410) * _6407, (_6407 + _6410) * _6405)) * 2.0)), dot(_6312 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6448 + _6450) * _6453, (_6448 + _6453) * _6450, (_6450 + _6453) * _6448)) * 2.0)), _6334), mix(dot(_6312 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6491 + _6493) * _6496, (_6491 + _6496) * _6493, (_6493 + _6496) * _6491)) * 2.0)), dot(_6312 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6534 + _6536) * _6539, (_6534 + _6539) * _6536, (_6536 + _6539) * _6534)) * 2.0)), _6334), _6352), mix(mix(dot(_6312 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6577 + _6579) * _6582, (_6577 + _6582) * _6579, (_6579 + _6582) * _6577)) * 2.0)), dot(_6312 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6620 + _6622) * _6625, (_6620 + _6625) * _6622, (_6622 + _6625) * _6620)) * 2.0)), _6334), mix(dot(_6312 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6663 + _6665) * _6668, (_6663 + _6668) * _6665, (_6665 + _6668) * _6663)) * 2.0)), dot(_6312 - float3(1.0), float3(-1.0) + (fract(float3((_6706 + _6708) * _6711, (_6706 + _6711) * _6708, (_6708 + _6711) * _6706)) * 2.0)), _6334), _6352), _6320.y);
                    _16809 = _16758 + fast::max(float3(0.0), ((_4498 + _16758) * _6238) * fast::clamp(powr(1.019999980926513671875 - abs(_6389), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6756 = (_1023._m7 & 112) != int(0u);
                bool _6760 = (_1023._m7 & 8) != int(0u);
                bool _6763 = _1023._m13 != 0;
                float3 _16811;
                float3 _16812;
                _16812 = _16809;
                _16811 = _16755;
                float3 _17571;
                float3 _17572;
                float _17717;
                float _16950;
                for (int _16810 = 0; _16810 < _331._m27; _16950 = _17717, _16812 = _17572, _16811 = _17571, _16810++)
                {
                    float3 _6783 = fast::normalize(_331._m2 * float4(_331._m29[_16810]._m0.xyz, 0.0)).xyz;
                    float _6787 = dot(_6783, _16742);
                    float _16918;
                    if ((_6756 || _6760) || _6763)
                    {
                        _16918 = abs(_6787);
                    }
                    else
                    {
                        _16918 = fast::max(0.0, _6787);
                    }
                    if (_16918 <= 0.0)
                    {
                        _17717 = _16950;
                        _17572 = _16812;
                        _17571 = _16811;
                        continue;
                    }
                    float _16961;
                    if (_331._m29[_16810]._m5 > 0.0)
                    {
                        float _6902 = mix(1.0, _1605.sample(_1605Smplr, (((_3456._m0.xy + (_331._m41.xy * (_331._m41.z - _3456._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_16810]._m5 * fast::clamp(1.0 - ((_3456._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                        if (_6902 <= 0.0)
                        {
                            _17717 = _16950;
                            _17572 = _16812;
                            _17571 = _16811;
                            continue;
                        }
                        _16961 = _6902;
                    }
                    else
                    {
                        _16961 = 1.0;
                    }
                    float _16945;
                    do
                    {
                        if (_331._m29[_16810]._m3 == 0)
                        {
                            _16945 = 1.0;
                            break;
                        }
                        float2 _6954 = float2(1.0) / float2(int3(_1720.get_width(), _1720.get_height(), _1720.get_array_size()).xy);
                        bool _16937;
                        float _16946;
                        int _16921 = 0;
                        for (;;)
                        {
                            if (_16921 < _331._m29[_16810]._m3)
                            {
                                int _7037 = _16921 / 4;
                                int _7039 = spvSMod(_16921, 4);
                                float4 _7055 = _331._m29[_16810]._m7[_16921] * float4(_3456._m0 + (_4444 * _331._m29[_16810]._m2[_7037][_7039]), 1.0);
                                float _7058 = _7055.x * 0.5;
                                float _7059 = _7058 + 0.5;
                                float _7062 = _7055.y * 0.5;
                                float _7063 = 0.5 - _7062;
                                float _7065 = _7055.z;
                                float3 _7066 = float3(_7059, _7063, _7065);
                                float _7082 = _6954.x * 2.0;
                                float _7083 = fast::min(fast::min(_7059, _7063), fast::min(0.5 - _7058, _7062 + 0.5)) - _7082;
                                if ((isunordered(_7083, 0.0) || _7083 < 0.0))
                                {
                                    _16921++;
                                    continue;
                                }
                                float _7131 = float(_331._m29[_16810]._m4 + _16921);
                                int _16922;
                                float _16923;
                                _16923 = 0.0;
                                _16922 = -1;
                                float _16944;
                                for (; _16922 <= 1; _16923 = _16944, _16922++)
                                {
                                    _16944 = _16923;
                                    for (int _16942 = -1; _16942 <= 1; )
                                    {
                                        float4 _7158 = float4(_7066.xy + (float2(float(_16922), float(_16942)) * _6954), _7131, _7065);
                                        _16944 += _1720.sample_compare(_1720Smplr, _7158.xy, uint(rint(_7158.z)), _7065);
                                        _16942++;
                                        continue;
                                    }
                                }
                                float _7172 = _16923 * 0.111111111938953399658203125;
                                int _7103 = _16921 + 1;
                                bool _7109 = _331._m29[_16810]._m6 > 0.0;
                                float _16924;
                                if ((_7103 == _331._m29[_16810]._m3) && _7109)
                                {
                                    _16924 = mix(1.0, _7172, fast::clamp(_7083 / _331._m29[_16810]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16924 = _7172;
                                }
                                float _6979 = _7083 * 10.0;
                                bool _6981 = _6979 < 1.0;
                                bool _6988;
                                if (_6981)
                                {
                                    _6988 = _7103 < _331._m29[_16810]._m3;
                                }
                                else
                                {
                                    _6988 = _6981;
                                }
                                float _16934;
                                if (_6988)
                                {
                                    float4 _7197 = _331._m29[_16810]._m7[_7103] * float4(_3456._m0 + (_4444 * _331._m29[_16810]._m2[_7103 / 4][spvSMod(_7103, 4)]), 1.0);
                                    float _7200 = _7197.x * 0.5;
                                    float _7201 = _7200 + 0.5;
                                    float _7204 = _7197.y * 0.5;
                                    float _7205 = 0.5 - _7204;
                                    float _7207 = _7197.z;
                                    float3 _7208 = float3(_7201, _7205, _7207);
                                    float _7225 = fast::min(fast::min(_7201, _7205), fast::min(0.5 - _7200, _7204 + 0.5)) - _7082;
                                    float _16935;
                                    if (_7225 >= 0.0)
                                    {
                                        float _7273 = float(_331._m29[_16810]._m4 + _7103);
                                        int _16929;
                                        float _16930;
                                        _16930 = 0.0;
                                        _16929 = -1;
                                        float _16941;
                                        for (; _16929 <= 1; _16930 = _16941, _16929++)
                                        {
                                            _16941 = _16930;
                                            for (int _16939 = -1; _16939 <= 1; )
                                            {
                                                float4 _7300 = float4(_7208.xy + (float2(float(_16929), float(_16939)) * _6954), _7273, _7207);
                                                _16941 += _1720.sample_compare(_1720Smplr, _7300.xy, uint(rint(_7300.z)), _7207);
                                                _16939++;
                                                continue;
                                            }
                                        }
                                        float _7314 = _16930 * 0.111111111938953399658203125;
                                        float _16931;
                                        if (((_16921 + 2) == _331._m29[_16810]._m3) && _7109)
                                        {
                                            _16931 = mix(1.0, _7314, fast::clamp(_7225 / _331._m29[_16810]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16931 = _7314;
                                        }
                                        _16935 = mix(_16931, _16924, _6979);
                                    }
                                    else
                                    {
                                        float _16936;
                                        if (_7109)
                                        {
                                            _16936 = mix(1.0, _16924, _6979);
                                        }
                                        else
                                        {
                                            _16936 = _16924;
                                        }
                                        _16935 = _16936;
                                    }
                                    _16934 = _16935;
                                }
                                else
                                {
                                    _16934 = _16924;
                                }
                                _16946 = _16934;
                                _16937 = true;
                                break;
                            }
                            else
                            {
                                _16946 = _16950;
                                _16937 = false;
                                break;
                            }
                        }
                        if (_16937)
                        {
                            _16945 = _16946;
                            break;
                        }
                        _16945 = 1.0;
                        break;
                    } while(false);
                    float _6829 = _16961 * _16945;
                    if (_6829 <= 0.0)
                    {
                        _17717 = _16945;
                        _17572 = _16812;
                        _17571 = _16811;
                        continue;
                    }
                    float3 _7334 = (_331._m29[_16810]._m1.xyz * _331._m29[_16810]._m1.w) * _331._m13;
                    float3 _7347 = powr(fast::max(mix(float3(dot(_7334, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7334, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _7366 = fast::normalize(_6783 + _3461);
                    float _7371 = fast::max(0.0, dot(_7366, _3461));
                    float _7408 = 1.0 - fast::clamp(_7371, 0.0, 1.0);
                    float _7411 = _7408 * _7408;
                    _17717 = _16945;
                    _17572 = _16812 + ((_7347 * _16918) * _6829);
                    _17571 = _16811 + (((_7347 * _6829) * (_15357.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4174, fast::max(_4176, _4178)), 0.0, 1.0)) - _15357.xyz) * ((_7411 * _7411) * _7408)))) * (((((_16741.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_7366, _16742)), _16741.w)) / fast::max(_7371 * _7371, 0.0199999995529651641845703125)) * fast::max(0.0, _6787)));
                }
                _16838 = _16742;
                _16834 = _15357;
                _16819 = _16811;
                _16814 = _16812;
                _16813 = _4498;
            }
            else
            {
                _16838 = _15951;
                _16834 = _15970;
                _16819 = float3(0.0);
                _16814 = float3(0.0);
                _16813 = float3(0.0);
            }
            float3 _16828;
            float3 _16829;
            float3 _16830;
            if (_4048 > 0.0)
            {
                float3 _4086 = float3(_4048);
                bool _7459;
                if (_3476)
                {
                    _7459 = (_1023._m7 & 120) == 0;
                }
                else
                {
                    _7459 = _3476;
                }
                float3 _7462 = fast::normalize(_3456._m1);
                float3 _16816;
                _16816 = float3(0.0);
                float3 _17573;
                for (int _16815 = 0; _16815 < _331._m27; _16816 = _17573, _16815++)
                {
                    float _7475 = dot(_331._m29[_16815]._m0.xyz, _7462);
                    float _16896;
                    if (_7459)
                    {
                        _16896 = fast::max(0.0, _7475);
                    }
                    else
                    {
                        _16896 = abs(_7475);
                    }
                    if (_16896 <= 0.0)
                    {
                        _17573 = _16816;
                        continue;
                    }
                    float _16898;
                    if (_331._m29[_16815]._m5 > 0.0)
                    {
                        _16898 = mix(1.0, _1605.sample(_1605Smplr, (((_3456._m0.xy + (_331._m41.xy * (_331._m41.z - _3456._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_16815]._m5 * fast::clamp(1.0 - ((_3456._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16898 = 1.0;
                    }
                    float _16911;
                    if (_16898 > 0.0)
                    {
                        float _16901;
                        do
                        {
                            int _7591 = _331._m29[_16815]._m3 - 1;
                            if (_7591 < 0)
                            {
                                _16901 = 1.0;
                                break;
                            }
                            float4 _7672 = _331._m29[_16815]._m7[_7591] * float4(_3456._m0 + (_7462 * _331._m29[_16815]._m2[_7591 / 4][spvSMod(_7591, 4)]), 1.0);
                            float _7675 = _7672.x * 0.5;
                            float _7676 = _7675 + 0.5;
                            float _7679 = _7672.y * 0.5;
                            float _7680 = 0.5 - _7679;
                            float _7682 = _7672.z;
                            float _7700 = fast::min(fast::min(_7676, _7680), fast::min(0.5 - _7675, _7679 + 0.5)) - ((float2(1.0) / float2(int3(_1720.get_width(), _1720.get_height(), _1720.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7700, 0.0) || _7700 < 0.0))
                            {
                                _16901 = 1.0;
                                break;
                            }
                            float4 _7627 = float4(_7676, _7680, float(_331._m29[_16815]._m4 + _7591), _7682);
                            float _7629 = _1720.sample_compare(_1720Smplr, _7627.xy, uint(rint(_7627.z)), _7682);
                            float _16900;
                            if (_331._m29[_16815]._m6 > 0.0)
                            {
                                _16900 = mix(1.0, _7629, fast::clamp(_7700 / _331._m29[_16815]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16900 = _7629;
                            }
                            _16901 = _16900;
                            break;
                        } while(false);
                        _16911 = _16898 * _16901;
                    }
                    else
                    {
                        _16911 = _16898;
                    }
                    float3 _7722 = (_331._m29[_16815]._m1.xyz * _331._m29[_16815]._m1.w) * _331._m13;
                    _17573 = _16816 + ((powr(fast::max(mix(float3(dot(_7722, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7722, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16896) * _16911);
                }
                _16830 = mix(_16813, _3456._m9, _4086);
                _16829 = mix(_16814, _3456._m10 + _16816, _4086);
                _16828 = _16819 * (1.0 - _4048);
            }
            else
            {
                _16830 = _16813;
                _16829 = _16814;
                _16828 = _16819;
            }
            float _4026 = 1.0 - (in.m_3428 * _331._m16);
            float4 _3597 = out.m_3450;
            float3 _7756 = powr(fast::max((powr(fast::max(_3597.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16830 * _4026) + _16829)) + _16828, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3450.x = _7756.x;
            out.m_3450.y = _7756.y;
            out.m_3450.z = _7756.z;
            if ((_1023._m7 & 65536) != int(0u))
            {
                float3 _16881;
                do
                {
                    float _7784 = 1.0 - _4048;
                    if (_7784 <= 0.0)
                    {
                        _16881 = out.m_3450.xyz;
                        break;
                    }
                    float3 _7795 = float3(_3456._m6, 2.0);
                    float4 _7796 = _998.sample(_998Smplr, _7795.xy, uint(rint(_7795.z)));
                    float3x3 _7808 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz));
                    float3 _7815 = _7808 * reflect(-_3461, _16838);
                    float _7881 = _7815.z;
                    float _7907 = fast::max(dot(_7815, _331._m31.xyz), 0.0);
                    float _7911 = 1.0 - abs(_7881);
                    float _16878;
                    do
                    {
                        if (_331._m7.z <= 0.0)
                        {
                            _16878 = 0.0;
                            break;
                        }
                        float3 _7966 = fast::normalize(_7815);
                        float _7968 = _7966.z;
                        float _16877;
                        if (_7968 > 0.0)
                        {
                            float3 _8032 = -(_7808 * _331._m2[3].xyz);
                            float _7972 = _8032.z;
                            _16877 = fast::clamp((fast::max(_331._m35 - _7972, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_7972, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_7968 * _331._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16877 = 1.0;
                        }
                        _16878 = ((_331._m6.w * _331._m34) * (1.0 - smoothstep(0.0, _331._m7.z, _7968))) * mix(_16877, 1.0, _331._m36);
                        break;
                    } while(false);
                    float3 _16880;
                    _16880 = float3(0.0);
                    for (int _16879 = 0; _16879 < _331._m27; )
                    {
                        float3 _8096 = (_331._m29[_16879]._m1.xyz * _331._m29[_16879]._m1.w) * _331._m13;
                        _16880 += (powr(fast::max(mix(float3(dot(_8096, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8096, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_331._m29[_16879]._m0.z, 0.0));
                        _16879++;
                        continue;
                    }
                    float3 _7832 = mix(_16880 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_893.sample(_893Smplr, float3(-_7815.x, _7815.y, _7881), level(fast::clamp(7.0 - log2(_16834.w + 1.0), 0.0, 6.0))).xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_7907 * _7907) * _7907) * _7907) * _7911) * _7911) + (0.5 * powr(_7907, 64.0)))), _331._m6.xyz, float3(fast::max(_16878, _331._m6.w * _331._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7881)));
                    float _8117 = 1.0 - fast::clamp(dot(_16838, _3461), 0.0, 1.0);
                    float _8120 = _8117 * _8117;
                    _16881 = powr(fast::max(powr(fast::max(out.m_3450.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_16834.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_16834.x, fast::max(_16834.y, _16834.z)), 0.0, 1.0)) - _16834.xyz) * ((_8120 * _8120) * _8117))) * mix(float3(dot(_7832, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7832, float3(0.1500000059604644775390625))) * powr(_7796.w, 4.0)) * _4026) * _7784), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3450.x = _16881.x;
                out.m_3450.y = _16881.y;
                out.m_3450.z = _16881.z;
            }
            float4 _3631 = out.m_3450;
            float _8161 = _331._m6.w * _331._m34;
            float3 _8235 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz)) * _331._m2[3].xyz;
            float3 _8236 = -_8235;
            float _8188 = _8236.z;
            float _8192 = fast::min(_8188, _3456._m0.z);
            float _8196 = fast::max(_8188, _3456._m0.z);
            float _8199 = _8196 - _8192;
            float _16887;
            if (_8199 > 1.0)
            {
                _16887 = ((fast::min(_8196, _331._m35) - fast::min(_8192, _331._m35)) + (_331._m37 * (exp((-fast::max(fast::max(_8192, _331._m35) - _331._m35, 0.0)) / _331._m37) - exp((-fast::max(fast::max(_8196, _331._m35) - _331._m35, 0.0)) / _331._m37)))) / _8199;
            }
            else
            {
                _16887 = exp((-fast::max((0.5 * (_8192 + _8196)) - _331._m35, 0.0)) / _331._m37);
            }
            float3 _3644 = mix(_3631.xyz, _331._m6.xyz, float3(_8161 * smoothstep(_331._m7.x, fast::max(_331._m7.y, _331._m7.x + 1.0), _3466 * mix(_16887, 1.0, _331._m36))));
            out.m_3450.x = _3644.x;
            out.m_3450.y = _3644.y;
            out.m_3450.z = _3644.z;
            float _16892;
            do
            {
                if (_331._m6.w <= 0.0)
                {
                    _16892 = 0.0;
                    break;
                }
                float _16888;
                do
                {
                    if (_331._m28.y <= 0.0)
                    {
                        _16888 = 0.0;
                        break;
                    }
                    _16888 = smoothstep(_331._m28.x, fast::max(_331._m28.y, _331._m28.x + 1.0), distance(_8236, _3456._m0));
                    break;
                } while(false);
                float _16891;
                do
                {
                    if (_331._m7.w <= 0.0)
                    {
                        _16891 = 0.0;
                        break;
                    }
                    float _16890;
                    _16890 = 0.0;
                    for (int _16889 = 0; _16889 < 16; )
                    {
                        float2 _8403 = mix(_8236.xy, _3456._m0.xy, float2((float(_16889) + 0.5) * 0.0625));
                        float2 _8414 = fast::min(_8403 - _331._m8.xy, _331._m8.zw - _8403);
                        _16890 += (1.0 - smoothstep(0.0, _331._m7.w, fast::min(_8414.x, _8414.y)));
                        _16889++;
                        continue;
                    }
                    _16891 = 1.0 - exp(-(((_16890 * 0.375) * distance(_8236.xy, _3456._m0.xy)) / _331._m7.w));
                    break;
                } while(false);
                _16892 = _331._m6.w * fast::max(_16888, _16891);
                break;
            } while(false);
            if (_16892 > 0.0)
            {
                float4 _3660 = out.m_3450;
                float3 _8454 = fast::normalize(_3456._m0 + _8235);
                float4 _8488 = _893.sample(_893Smplr, float3(-_8454.x, _8454.yz));
                float _8511 = fast::max(dot(_8454, _331._m31.xyz), 0.0);
                float _8515 = 1.0 - abs(_8454.z);
                float _16894;
                do
                {
                    if (_331._m7.z <= 0.0)
                    {
                        _16894 = 0.0;
                        break;
                    }
                    float3 _8570 = fast::normalize(_8454);
                    float _8572 = _8570.z;
                    float _16893;
                    if (_8572 > 0.0)
                    {
                        _16893 = fast::clamp((fast::max(_331._m35 - _8188, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_8188, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_8572 * _331._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16893 = 1.0;
                    }
                    _16894 = (_8161 * (1.0 - smoothstep(0.0, _331._m7.z, _8572))) * mix(_16893, 1.0, _331._m36);
                    break;
                } while(false);
                float3 _3668 = mix(_3660.xyz, mix((_8488.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_8511 * _8511) * _8511) * _8511) * _8515) * _8515) + (0.5 * powr(_8511, 64.0)))), _331._m6.xyz, float3(fast::max(_16894, _331._m6.w * _331._m30.w))), float3(_16892));
                out.m_3450.x = _3668.x;
                out.m_3450.y = _3668.y;
                out.m_3450.z = _3668.z;
            }
        }
        else
        {
            float4 _15930;
            if ((_1023._m13 & 33554432) == 33554432)
            {
                float3 _8702 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz)) * _331._m2[3].xyz;
                float3 _8703 = -_8702;
                float3 _8658 = fast::normalize(_3456._m0 + _8702);
                float3 _8663 = faceforward(fast::normalize(_3456._m1), _8658, _3456._m1);
                float _8668 = fast::clamp(1.0 + dot(_8663, _8658), 0.0, 1.0);
                float3 _8671 = reflect(_8658, _8663);
                float4 _8719 = _893.sample(_893Smplr, float3(-_8671.x, _8671.yz));
                float _8742 = fast::max(dot(_8671, _331._m31.xyz), 0.0);
                float _8746 = 1.0 - abs(_8671.z);
                float _15929;
                do
                {
                    if (_331._m7.z <= 0.0)
                    {
                        _15929 = 0.0;
                        break;
                    }
                    float3 _8801 = fast::normalize(_8671);
                    float _8803 = _8801.z;
                    float _15928;
                    if (_8803 > 0.0)
                    {
                        float _8807 = _8703.z;
                        _15928 = fast::clamp((fast::max(_331._m35 - _8807, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_8807, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_8803 * _331._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15928 = 1.0;
                    }
                    _15929 = ((_331._m6.w * _331._m34) * (1.0 - smoothstep(0.0, _331._m7.z, _8803))) * mix(_15928, 1.0, _331._m36);
                    break;
                } while(false);
                float3 _8730 = mix((_8719.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_8742 * _8742) * _8742) * _8742) * _8746) * _8746) + (0.5 * powr(_8742, 64.0)))), _331._m6.xyz, float3(fast::max(_15929, _331._m6.w * _331._m30.w)));
                _15930 = float4(_8730, mix(0.07999999821186065673828125, 1.0, (((_8668 * _8668) * _8668) * _8668) * _8668)) * _3456._m8;
            }
            else
            {
                float4 _15927;
                do
                {
                    if ((_1023._m13 & 2048) == 2048)
                    {
                        _15927 = mix(_1129.sample(_1129Smplr, _3456._m6), _1133.sample(_1133Smplr, _3456._m6), float4(_1023._m20));
                        break;
                    }
                    _15927 = _1129.sample(_1129Smplr, _3456._m6);
                    break;
                } while(false);
                _15930 = _15927 * _3456._m8;
            }
            float4 _15933;
            if (_331._m26 == 2)
            {
                float3 _15931;
                do
                {
                    int3 _8965 = clamp(int3(floor(((_3456._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                    int _8992 = (((((_8965.z * int(_331._m5._m3.y)) + _8965.y) * int(_331._m5._m3.x)) + _8965.x) * 2) + 1;
                    if (_1337._m0[_8992] < 3)
                    {
                        _15931 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1337._m0[_8992] < 6)
                        {
                            _15931 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1337._m0[_8992] < 9)
                            {
                                _15931 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15931 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8914 = _15931 * (0.5 + dot(_15930.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15632 = _15930;
                _15632.x = _8914.x;
                _15632.y = _8914.y;
                _15632.z = _8914.z;
                _15933 = _15632;
            }
            else
            {
                _15933 = _15930;
            }
            out.m_3450 = _15933;
            if ((_1023._m13 & 65536) == 65536)
            {
                float _9029 = fast::clamp((_3466 - _331._m17) * 0.0078125, 0.0, 1.0);
                float3 _16101;
                float3 _16102;
                float3 _16107;
                if (_9029 < 1.0)
                {
                    float4 _16029;
                    float3 _16030;
                    if ((_1023._m13 & 131072) == 131072)
                    {
                        float _9106 = powr(1.0 + _1023._m10, 4.0);
                        _16030 = fast::normalize(_3456._m3);
                        _16029 = float4(_15933.xyz * powr(8.0 / (_9106 + 2.0), 0.4545454680919647216796875), _9106);
                    }
                    else
                    {
                        float3 _9168 = float3(_3456._m6, 1.0);
                        float3 _9179 = float3(_1023._m9, _1023._m9, 1.0);
                        float3 _9202 = float3(_3456._m6, 2.0);
                        float4 _9203 = _998.sample(_998Smplr, _9202.xy, uint(rint(_9202.z)));
                        float2 _9224;
                        _9224.x = _998.calculate_clamped_lod(_998Smplr, _3456._m6);
                        _9224.y = _998.calculate_unclamped_lod(_998Smplr, _3456._m6);
                        float _9246 = powr(1.0 + (_1023._m10 * _9203.w), 4.0);
                        _16030 = fast::normalize(float3x3(_3456._m4, _3456._m5, _3456._m3) * (((_998.sample(_998Smplr, _9168.xy, uint(rint(_9168.z))).xyz * 2.0) - float3(1.0)) * _9179));
                        _16029 = float4(_9203.xyz, _9246 * fast::min(1.0 / (1.0 + (_9246 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _9168.xy, uint(rint(_9168.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9179), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9246 * ((1.0 / fast::clamp(length(((_998.sample(_998Smplr, _9168.xy, uint(rint(_9168.z)), level(fast::max(1.0, _9224.x))).xyz * 2.0) - float3(1.0)) * _9179), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9302 = powr(fast::max(_16029.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9155 = _9302.x;
                    float4 _15639;
                    _15639.x = _9155;
                    float _9157 = _9302.y;
                    _15639.y = _9157;
                    float _9159 = _9302.z;
                    _15639.z = _9159;
                    float _9310 = fract(sin(dot(_3456._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9041 = sin(_9310);
                    float _9043 = cos(_9310);
                    float3 _9425 = fast::normalize(_3456._m1);
                    float _9446 = 0.5 * _9425.z;
                    float4 _9484 = _1426.sample(_1426Smplr, _3456._m7);
                    float4 _9491 = _1426.sample(_1426Smplr, _3456._m7);
                    float _9456 = fast::max(0.25, _9484.y) * (1.0 - (_9491.x * _331._m16));
                    float3 _16032;
                    _16032 = float3(0.0);
                    for (int _16031 = 0; _16031 < _331._m27; )
                    {
                        float3 _9544 = (_331._m29[_16031]._m1.xyz * _331._m29[_16031]._m1.w) * _331._m13;
                        _16032 += (powr(fast::max(mix(float3(dot(_9544, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9544, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_331._m29[_16031]._m0.z, 0.0));
                        _16031++;
                        continue;
                    }
                    float3 _9479 = (powr(fast::max((powr(float3(2.0) + _893.sample(_893Smplr, _9425, level(6.0)).xyz, float3(2.0)) * float3(_331._m12)) * _9456, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9446)) + (((_16032 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9456), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9446));
                    float3 _16044;
                    float3 _16047;
                    if (_331._m23 == 0)
                    {
                        int3 _9585 = clamp(int3(floor(((_3456._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                        int _9606 = ((((_9585.z * int(_331._m5._m3.y)) + _9585.y) * int(_331._m5._m3.x)) + _9585.x) * 2;
                        int _9612 = _9606 + 1;
                        float3 _16045;
                        float3 _16048;
                        _16048 = float3(0.0);
                        _16045 = float3(0.0);
                        float3 _16664;
                        float3 _16665;
                        for (int _16033 = 0; _16033 < _1337._m0[_9612]; _16048 = _16665, _16045 = _16664, _16033++)
                        {
                            int _9355 = _1337._m0[_9606] + _16033;
                            do
                            {
                                float3 _9649 = _2864._m1[_1354._m0[_9355]]._m0.xyz - _3456._m0;
                                float _9658 = fast::clamp(1.0 - (length(_9649) / _2864._m1[_1354._m0[_9355]]._m0.w), 0.0, 1.0);
                                if (_9658 <= 0.0)
                                {
                                    _16665 = _16048;
                                    _16664 = _16045;
                                    break;
                                }
                                float3 _9672 = fast::normalize(_331._m2 * float4(_9649, 0.0)).xyz;
                                float _9687 = dot(_9672, _16030);
                                float _16512;
                                if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m13 != 0))
                                {
                                    _16512 = abs(_9687);
                                }
                                else
                                {
                                    _16512 = fast::max(0.0, _9687);
                                }
                                if ((_9658 * _16512) <= 0.0)
                                {
                                    _16665 = _16048;
                                    _16664 = _16045;
                                    break;
                                }
                                float3 _9759 = (_2864._m1[_1354._m0[_9355]]._m1.xyz * _2864._m1[_1354._m0[_9355]]._m1.w) * _331._m13;
                                float3 _9772 = powr(fast::max(mix(float3(dot(_9759, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9759, float3(_331._m14)) * _9658, float3(0.0)), float3(2.2000000476837158203125));
                                float _16570;
                                do
                                {
                                    if (_2864._m1[_1354._m0[_9355]]._m2.x < 0.0)
                                    {
                                        _16570 = 1.0;
                                        break;
                                    }
                                    float2 _9835 = float2(int2(_2150.get_width(), _2150.get_height()));
                                    float2 _9842 = _2864._m1[_1354._m0[_9355]]._m2 / _9835;
                                    float3 _9852 = _3456._m0 - _2864._m1[_1354._m0[_9355]]._m0.xyz;
                                    float _9864 = ((_2864._m1[_1354._m0[_9355]]._m0.w * 3.0) * (length(_9852) / _2864._m1[_1354._m0[_9355]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9886 = (_3456._m0 + ((_3456._m1 * _9864) * (1.0 - fast::max(dot(_3456._m1, fast::normalize(-_9852)), 0.0)))) - _2864._m1[_1354._m0[_9355]]._m0.xyz;
                                    float _9892 = length(_9886) / _2864._m1[_1354._m0[_9355]]._m0.w;
                                    float3 _10023 = abs(_9886);
                                    float _10025 = _10023.x;
                                    float _10027 = _10023.y;
                                    bool _10028 = _10025 >= _10027;
                                    bool _10036;
                                    if (_10028)
                                    {
                                        _10036 = _10025 >= _10023.z;
                                    }
                                    else
                                    {
                                        _10036 = _10028;
                                    }
                                    int _16515;
                                    if (_10036)
                                    {
                                        _16515 = (_9886.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10062 = _10027 >= _10025;
                                        bool _10070;
                                        if (_10062)
                                        {
                                            _10070 = _10027 >= _10023.z;
                                        }
                                        else
                                        {
                                            _10070 = _10062;
                                        }
                                        int _16517;
                                        if (_10070)
                                        {
                                            _16517 = (_9886.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16517 = (_9886.z > 0.0) ? 4 : 5;
                                        }
                                        _16515 = _16517;
                                    }
                                    float3 _16520;
                                    float3 _16525;
                                    if (_16515 == 0)
                                    {
                                        _16525 = float3(0.0, -1.0, 0.0);
                                        _16520 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16521;
                                        float3 _16526;
                                        if (_16515 == 1)
                                        {
                                            _16526 = float3(0.0, -1.0, 0.0);
                                            _16521 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16522;
                                            float3 _16527;
                                            if (_16515 == 2)
                                            {
                                                _16527 = float3(0.0, 0.0, 1.0);
                                                _16522 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10134 = _16515 == 3;
                                                float3 _16523;
                                                if (_10134)
                                                {
                                                    _16523 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16523 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16515 == 4));
                                                }
                                                _16527 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10134));
                                                _16522 = _16523;
                                            }
                                            _16526 = _16527;
                                            _16521 = _16522;
                                        }
                                        _16525 = _16526;
                                        _16520 = _16521;
                                    }
                                    float2 _9904 = float2(0.5) / _9835;
                                    float2 _9907 = _9842 + _9904;
                                    float2 _9913 = (_9842 + float2(0.03125)) - _9904;
                                    float _9920 = _9658 * fast::clamp(1.0 - (_3466 * 0.00048828125), 0.0, 1.0);
                                    int _16530;
                                    if (_9920 > 0.300000011920928955078125)
                                    {
                                        _16530 = 1;
                                    }
                                    else
                                    {
                                        _16530 = (_9920 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9933 = max(1, (_331._m18 / _16530));
                                    float _16532;
                                    _16532 = 0.0;
                                    float _10007;
                                    for (int _16531 = 0; _16531 < _9933; _16532 = _10007, _16531++)
                                    {
                                        float3 _9979 = _9886 + (((_16520 * ((_9043 * _2417[_16531].x) - (_9041 * _2417[_16531].y))) - (_16525 * ((_9041 * _2417[_16531].x) + (_9043 * _2417[_16531].y)))) * _9864);
                                        float3 _10151 = abs(_9979);
                                        float _10153 = _10151.x;
                                        float _10155 = _10151.y;
                                        bool _10156 = _10153 >= _10155;
                                        bool _10164;
                                        if (_10156)
                                        {
                                            _10164 = _10153 >= _10151.z;
                                        }
                                        else
                                        {
                                            _10164 = _10156;
                                        }
                                        float _16533;
                                        float _16538;
                                        float _16543;
                                        int _16548;
                                        if (_10164)
                                        {
                                            bool _10170 = _9979.x > 0.0;
                                            float _16534;
                                            if (_10170)
                                            {
                                                _16534 = -_9979.z;
                                            }
                                            else
                                            {
                                                _16534 = _9979.z;
                                            }
                                            _16548 = _10170 ? 0 : 1;
                                            _16543 = _10153;
                                            _16538 = -_9979.y;
                                            _16533 = _16534;
                                        }
                                        else
                                        {
                                            bool _10190 = _10155 >= _10153;
                                            bool _10198;
                                            if (_10190)
                                            {
                                                _10198 = _10155 >= _10151.z;
                                            }
                                            else
                                            {
                                                _10198 = _10190;
                                            }
                                            float _16535;
                                            float _16540;
                                            float _16545;
                                            int _16550;
                                            if (_10198)
                                            {
                                                bool _10204 = _9979.y > 0.0;
                                                float _16541;
                                                if (_10204)
                                                {
                                                    _16541 = _9979.z;
                                                }
                                                else
                                                {
                                                    _16541 = -_9979.z;
                                                }
                                                _16550 = _10204 ? 2 : 3;
                                                _16545 = _10155;
                                                _16540 = _16541;
                                                _16535 = _9979.x;
                                            }
                                            else
                                            {
                                                bool _10222 = _9979.z > 0.0;
                                                float _16537;
                                                if (_10222)
                                                {
                                                    _16537 = _9979.x;
                                                }
                                                else
                                                {
                                                    _16537 = -_9979.x;
                                                }
                                                _16550 = _10222 ? 4 : 5;
                                                _16545 = _10151.z;
                                                _16540 = -_9979.y;
                                                _16535 = _16537;
                                            }
                                            _16548 = _16550;
                                            _16543 = _16545;
                                            _16538 = _16540;
                                            _16533 = _16535;
                                        }
                                        float2 _10247 = (float2(_16533, _16538) / float2(2.0 * _16543)) + float2(0.5);
                                        _10247.y = 1.0 - _10247.y;
                                        float3 _10003 = float3(fast::clamp(_9842 + (_10247 * float2(0.03125)), _9907, _9913), _9892);
                                        float _16553;
                                        do
                                        {
                                            if (_16548 == 0)
                                            {
                                                _16553 = _2150.sample_compare(_2150Smplr, _10003.xy, _9892);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16548 == 1)
                                                {
                                                    _16553 = _2161.sample_compare(_2161Smplr, _10003.xy, _9892);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16548 == 2)
                                                    {
                                                        _16553 = _2172.sample_compare(_2172Smplr, _10003.xy, _9892);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16548 == 3)
                                                        {
                                                            _16553 = _2183.sample_compare(_2183Smplr, _10003.xy, _9892);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16548 == 4)
                                                            {
                                                                _16553 = _2194.sample_compare(_2194Smplr, _10003.xy, _9892);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16553 = _2201.sample_compare(_2201Smplr, _10003.xy, _9892);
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
                                        _10007 = _16532 + _16553;
                                    }
                                    _16570 = _16532 / float(_9933);
                                    break;
                                } while(false);
                                if (_16570 <= 0.0)
                                {
                                    _16665 = _16048;
                                    _16664 = _16045;
                                    break;
                                }
                                float3 _10322 = fast::normalize(_9672 + _3461);
                                float _10327 = fast::max(0.0, dot(_10322, _3461));
                                float _10364 = 1.0 - fast::clamp(_10327, 0.0, 1.0);
                                float _10367 = _10364 * _10364;
                                _16665 = _16048 + ((_9772 * _16512) * _16570);
                                _16664 = _16045 + (((_9772 * _16570) * (_15639.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9155, fast::max(_9157, _9159)), 0.0, 1.0)) - _15639.xyz) * ((_10367 * _10367) * _10364)))) * (((((_16029.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_10322, _16030)), _16029.w)) / fast::max(_10327 * _10327, 0.0199999995529651641845703125)) * fast::max(0.0, _9687)));
                                break;
                            } while(false);
                        }
                        _16047 = _16048;
                        _16044 = _16045;
                    }
                    else
                    {
                        _16047 = float3(0.0);
                        _16044 = float3(0.0);
                    }
                    float3 _16043;
                    float3 _16046;
                    _16046 = _16047;
                    _16043 = _16044;
                    spvUnsafeArray<uint4, 4> _9323;
                    float3 _17393;
                    float3 _17394;
                    for (int _16034 = 0; _16034 < _2894._m0; _16046 = _17394, _16043 = _17393, _16034++)
                    {
                        _9323[0] = _2901._m0[0u];
                        _9323[1] = _2901._m0[1u];
                        _9323[2] = _2901._m0[2u];
                        _9323[3] = _2901._m0[3u];
                        if ((_9323[_16034 >> 7][(_16034 >> 5) & 3] & (1u << uint(_16034 & 31))) != 0u)
                        {
                            float3 _16484;
                            float3 _16485;
                            do
                            {
                                float3 _10433 = _2894._m1[_16034]._m0.xyz - _3456._m0;
                                float _10442 = fast::clamp(1.0 - (length(_10433) / _2894._m1[_16034]._m0.w), 0.0, 1.0);
                                if (_10442 <= 0.0)
                                {
                                    _16485 = _16046;
                                    _16484 = _16043;
                                    break;
                                }
                                float3 _10456 = fast::normalize(_331._m2 * float4(_10433, 0.0)).xyz;
                                float _10471 = dot(_10456, _16030);
                                float _16332;
                                if ((((_1023._m7 & 112) != int(0u)) || ((_1023._m7 & 8) != int(0u))) || (_1023._m13 != 0))
                                {
                                    _16332 = abs(_10471);
                                }
                                else
                                {
                                    _16332 = fast::max(0.0, _10471);
                                }
                                if ((_10442 * _16332) <= 0.0)
                                {
                                    _16485 = _16046;
                                    _16484 = _16043;
                                    break;
                                }
                                float3 _10543 = (_2894._m1[_16034]._m1.xyz * _2894._m1[_16034]._m1.w) * _331._m13;
                                float3 _10556 = powr(fast::max(mix(float3(dot(_10543, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10543, float3(_331._m14)) * _10442, float3(0.0)), float3(2.2000000476837158203125));
                                float _16390;
                                do
                                {
                                    if (_2894._m1[_16034]._m2.x < 0.0)
                                    {
                                        _16390 = 1.0;
                                        break;
                                    }
                                    float2 _10619 = float2(int2(_2150.get_width(), _2150.get_height()));
                                    float2 _10626 = _2894._m1[_16034]._m2 / _10619;
                                    float3 _10636 = _3456._m0 - _2894._m1[_16034]._m0.xyz;
                                    float _10648 = ((_2894._m1[_16034]._m0.w * 3.0) * (length(_10636) / _2894._m1[_16034]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10670 = (_3456._m0 + ((_3456._m1 * _10648) * (1.0 - fast::max(dot(_3456._m1, fast::normalize(-_10636)), 0.0)))) - _2894._m1[_16034]._m0.xyz;
                                    float _10676 = length(_10670) / _2894._m1[_16034]._m0.w;
                                    float3 _10807 = abs(_10670);
                                    float _10809 = _10807.x;
                                    float _10811 = _10807.y;
                                    bool _10812 = _10809 >= _10811;
                                    bool _10820;
                                    if (_10812)
                                    {
                                        _10820 = _10809 >= _10807.z;
                                    }
                                    else
                                    {
                                        _10820 = _10812;
                                    }
                                    int _16335;
                                    if (_10820)
                                    {
                                        _16335 = (_10670.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10846 = _10811 >= _10809;
                                        bool _10854;
                                        if (_10846)
                                        {
                                            _10854 = _10811 >= _10807.z;
                                        }
                                        else
                                        {
                                            _10854 = _10846;
                                        }
                                        int _16337;
                                        if (_10854)
                                        {
                                            _16337 = (_10670.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16337 = (_10670.z > 0.0) ? 4 : 5;
                                        }
                                        _16335 = _16337;
                                    }
                                    float3 _16340;
                                    float3 _16345;
                                    if (_16335 == 0)
                                    {
                                        _16345 = float3(0.0, -1.0, 0.0);
                                        _16340 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16341;
                                        float3 _16346;
                                        if (_16335 == 1)
                                        {
                                            _16346 = float3(0.0, -1.0, 0.0);
                                            _16341 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16342;
                                            float3 _16347;
                                            if (_16335 == 2)
                                            {
                                                _16347 = float3(0.0, 0.0, 1.0);
                                                _16342 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10918 = _16335 == 3;
                                                float3 _16343;
                                                if (_10918)
                                                {
                                                    _16343 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16343 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16335 == 4));
                                                }
                                                _16347 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10918));
                                                _16342 = _16343;
                                            }
                                            _16346 = _16347;
                                            _16341 = _16342;
                                        }
                                        _16345 = _16346;
                                        _16340 = _16341;
                                    }
                                    float2 _10688 = float2(0.5) / _10619;
                                    float2 _10691 = _10626 + _10688;
                                    float2 _10697 = (_10626 + float2(0.03125)) - _10688;
                                    float _10704 = _10442 * fast::clamp(1.0 - (_3466 * 0.00048828125), 0.0, 1.0);
                                    int _16350;
                                    if (_10704 > 0.300000011920928955078125)
                                    {
                                        _16350 = 1;
                                    }
                                    else
                                    {
                                        _16350 = (_10704 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10717 = max(1, (_331._m18 / _16350));
                                    float _16352;
                                    _16352 = 0.0;
                                    float _10791;
                                    for (int _16351 = 0; _16351 < _10717; _16352 = _10791, _16351++)
                                    {
                                        float3 _10763 = _10670 + (((_16340 * ((_9043 * _2417[_16351].x) - (_9041 * _2417[_16351].y))) - (_16345 * ((_9041 * _2417[_16351].x) + (_9043 * _2417[_16351].y)))) * _10648);
                                        float3 _10935 = abs(_10763);
                                        float _10937 = _10935.x;
                                        float _10939 = _10935.y;
                                        bool _10940 = _10937 >= _10939;
                                        bool _10948;
                                        if (_10940)
                                        {
                                            _10948 = _10937 >= _10935.z;
                                        }
                                        else
                                        {
                                            _10948 = _10940;
                                        }
                                        float _16353;
                                        float _16358;
                                        float _16363;
                                        int _16368;
                                        if (_10948)
                                        {
                                            bool _10954 = _10763.x > 0.0;
                                            float _16354;
                                            if (_10954)
                                            {
                                                _16354 = -_10763.z;
                                            }
                                            else
                                            {
                                                _16354 = _10763.z;
                                            }
                                            _16368 = _10954 ? 0 : 1;
                                            _16363 = _10937;
                                            _16358 = -_10763.y;
                                            _16353 = _16354;
                                        }
                                        else
                                        {
                                            bool _10974 = _10939 >= _10937;
                                            bool _10982;
                                            if (_10974)
                                            {
                                                _10982 = _10939 >= _10935.z;
                                            }
                                            else
                                            {
                                                _10982 = _10974;
                                            }
                                            float _16355;
                                            float _16360;
                                            float _16365;
                                            int _16370;
                                            if (_10982)
                                            {
                                                bool _10988 = _10763.y > 0.0;
                                                float _16361;
                                                if (_10988)
                                                {
                                                    _16361 = _10763.z;
                                                }
                                                else
                                                {
                                                    _16361 = -_10763.z;
                                                }
                                                _16370 = _10988 ? 2 : 3;
                                                _16365 = _10939;
                                                _16360 = _16361;
                                                _16355 = _10763.x;
                                            }
                                            else
                                            {
                                                bool _11006 = _10763.z > 0.0;
                                                float _16357;
                                                if (_11006)
                                                {
                                                    _16357 = _10763.x;
                                                }
                                                else
                                                {
                                                    _16357 = -_10763.x;
                                                }
                                                _16370 = _11006 ? 4 : 5;
                                                _16365 = _10935.z;
                                                _16360 = -_10763.y;
                                                _16355 = _16357;
                                            }
                                            _16368 = _16370;
                                            _16363 = _16365;
                                            _16358 = _16360;
                                            _16353 = _16355;
                                        }
                                        float2 _11031 = (float2(_16353, _16358) / float2(2.0 * _16363)) + float2(0.5);
                                        _11031.y = 1.0 - _11031.y;
                                        float3 _10787 = float3(fast::clamp(_10626 + (_11031 * float2(0.03125)), _10691, _10697), _10676);
                                        float _16373;
                                        do
                                        {
                                            if (_16368 == 0)
                                            {
                                                _16373 = _2150.sample_compare(_2150Smplr, _10787.xy, _10676);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16368 == 1)
                                                {
                                                    _16373 = _2161.sample_compare(_2161Smplr, _10787.xy, _10676);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16368 == 2)
                                                    {
                                                        _16373 = _2172.sample_compare(_2172Smplr, _10787.xy, _10676);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16368 == 3)
                                                        {
                                                            _16373 = _2183.sample_compare(_2183Smplr, _10787.xy, _10676);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16368 == 4)
                                                            {
                                                                _16373 = _2194.sample_compare(_2194Smplr, _10787.xy, _10676);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16373 = _2201.sample_compare(_2201Smplr, _10787.xy, _10676);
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
                                        _10791 = _16352 + _16373;
                                    }
                                    _16390 = _16352 / float(_10717);
                                    break;
                                } while(false);
                                if (_16390 <= 0.0)
                                {
                                    _16485 = _16046;
                                    _16484 = _16043;
                                    break;
                                }
                                float3 _11106 = fast::normalize(_10456 + _3461);
                                float _11111 = fast::max(0.0, dot(_11106, _3461));
                                float _11148 = 1.0 - fast::clamp(_11111, 0.0, 1.0);
                                float _11151 = _11148 * _11148;
                                _16485 = _16046 + ((_10556 * _16332) * _16390);
                                _16484 = _16043 + (((_10556 * _16390) * (_15639.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9155, fast::max(_9157, _9159)), 0.0, 1.0)) - _15639.xyz) * ((_11151 * _11151) * _11148)))) * (((((_16029.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_11106, _16030)), _16029.w)) / fast::max(_11111 * _11111, 0.0199999995529651641845703125)) * fast::max(0.0, _10471)));
                                break;
                            } while(false);
                            _17394 = _16485;
                            _17393 = _16484;
                        }
                        else
                        {
                            _17394 = _16046;
                            _17393 = _16043;
                        }
                    }
                    float3 _16097;
                    do
                    {
                        float4 _11267 = _1411.sample(_1411Smplr, _3456._m7);
                        float3 _11275 = ((_11267.xyz * 2.0) - float3(1.0)) * _331._m15;
                        float _11193 = length(_11275);
                        if (_11193 == 0.0)
                        {
                            _16097 = _16046;
                            break;
                        }
                        float _11219 = _11193 * ((dot(_3456._m3, fast::normalize(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz) * _11275)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11219 == 0.0)
                        {
                            _16097 = _16046;
                            break;
                        }
                        float3 _11235 = (_3456._m0 * 0.0500000007450580596923828125) + float3(float(_331._m11) * 0.0005000000237487256526947021484375);
                        float3 _11290 = floor(_11235);
                        float3 _11293 = _11235 - _11290;
                        float3 _11301 = (_11293 * _11293) * (float3(3.0) - (_11293 * 2.0));
                        float3 _11375 = fract(_11290 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11384 = _11375 + float3(dot(_11375, _11375.yxz + float3(19.1900005340576171875)));
                        float _11386 = _11384.x;
                        float _11388 = _11384.y;
                        float _11391 = _11384.z;
                        float3 _11418 = fract((_11290 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11427 = _11418 + float3(dot(_11418, _11418.yxz + float3(19.1900005340576171875)));
                        float _11429 = _11427.x;
                        float _11431 = _11427.y;
                        float _11434 = _11427.z;
                        float _11315 = _11301.x;
                        float3 _11461 = fract((_11290 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11470 = _11461 + float3(dot(_11461, _11461.yxz + float3(19.1900005340576171875)));
                        float _11472 = _11470.x;
                        float _11474 = _11470.y;
                        float _11477 = _11470.z;
                        float3 _11504 = fract((_11290 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11513 = _11504 + float3(dot(_11504, _11504.yxz + float3(19.1900005340576171875)));
                        float _11515 = _11513.x;
                        float _11517 = _11513.y;
                        float _11520 = _11513.z;
                        float _11333 = _11301.z;
                        float3 _11547 = fract((_11290 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11556 = _11547 + float3(dot(_11547, _11547.yxz + float3(19.1900005340576171875)));
                        float _11558 = _11556.x;
                        float _11560 = _11556.y;
                        float _11563 = _11556.z;
                        float3 _11590 = fract((_11290 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11599 = _11590 + float3(dot(_11590, _11590.yxz + float3(19.1900005340576171875)));
                        float _11601 = _11599.x;
                        float _11603 = _11599.y;
                        float _11606 = _11599.z;
                        float3 _11633 = fract((_11290 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11642 = _11633 + float3(dot(_11633, _11633.yxz + float3(19.1900005340576171875)));
                        float _11644 = _11642.x;
                        float _11646 = _11642.y;
                        float _11649 = _11642.z;
                        float3 _11676 = fract((_11290 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11685 = _11676 + float3(dot(_11676, _11676.yxz + float3(19.1900005340576171875)));
                        float _11687 = _11685.x;
                        float _11689 = _11685.y;
                        float _11692 = _11685.z;
                        float _11370 = mix(mix(mix(dot(_11293, float3(-1.0) + (fract(float3((_11386 + _11388) * _11391, (_11386 + _11391) * _11388, (_11388 + _11391) * _11386)) * 2.0)), dot(_11293 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11429 + _11431) * _11434, (_11429 + _11434) * _11431, (_11431 + _11434) * _11429)) * 2.0)), _11315), mix(dot(_11293 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11472 + _11474) * _11477, (_11472 + _11477) * _11474, (_11474 + _11477) * _11472)) * 2.0)), dot(_11293 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11515 + _11517) * _11520, (_11515 + _11520) * _11517, (_11517 + _11520) * _11515)) * 2.0)), _11315), _11333), mix(mix(dot(_11293 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11558 + _11560) * _11563, (_11558 + _11563) * _11560, (_11560 + _11563) * _11558)) * 2.0)), dot(_11293 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11601 + _11603) * _11606, (_11601 + _11606) * _11603, (_11603 + _11606) * _11601)) * 2.0)), _11315), mix(dot(_11293 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11644 + _11646) * _11649, (_11644 + _11649) * _11646, (_11646 + _11649) * _11644)) * 2.0)), dot(_11293 - float3(1.0), float3(-1.0) + (fract(float3((_11687 + _11689) * _11692, (_11687 + _11692) * _11689, (_11689 + _11692) * _11687)) * 2.0)), _11315), _11333), _11301.y);
                        _16097 = _16046 + fast::max(float3(0.0), ((_9479 + _16046) * _11219) * fast::clamp(powr(1.019999980926513671875 - abs(_11370), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11737 = (_1023._m7 & 112) != int(0u);
                    bool _11741 = (_1023._m7 & 8) != int(0u);
                    bool _11744 = _1023._m13 != 0;
                    float3 _16099;
                    float3 _16100;
                    _16100 = _16097;
                    _16099 = _16043;
                    float3 _17407;
                    float3 _17408;
                    float _17553;
                    float _16247;
                    for (int _16098 = 0; _16098 < _331._m27; _16247 = _17553, _16100 = _17408, _16099 = _17407, _16098++)
                    {
                        float3 _11764 = fast::normalize(_331._m2 * float4(_331._m29[_16098]._m0.xyz, 0.0)).xyz;
                        float _11768 = dot(_11764, _16030);
                        float _16215;
                        if ((_11737 || _11741) || _11744)
                        {
                            _16215 = abs(_11768);
                        }
                        else
                        {
                            _16215 = fast::max(0.0, _11768);
                        }
                        if (_16215 <= 0.0)
                        {
                            _17553 = _16247;
                            _17408 = _16100;
                            _17407 = _16099;
                            continue;
                        }
                        float _16261;
                        if (_331._m29[_16098]._m5 > 0.0)
                        {
                            float _11883 = mix(1.0, _1605.sample(_1605Smplr, (((_3456._m0.xy + (_331._m41.xy * (_331._m41.z - _3456._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_16098]._m5 * fast::clamp(1.0 - ((_3456._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                            if (_11883 <= 0.0)
                            {
                                _17553 = _16247;
                                _17408 = _16100;
                                _17407 = _16099;
                                continue;
                            }
                            _16261 = _11883;
                        }
                        else
                        {
                            _16261 = 1.0;
                        }
                        float _16242;
                        do
                        {
                            if (_331._m29[_16098]._m3 == 0)
                            {
                                _16242 = 1.0;
                                break;
                            }
                            float2 _11935 = float2(1.0) / float2(int3(_1720.get_width(), _1720.get_height(), _1720.get_array_size()).xy);
                            bool _16234;
                            float _16243;
                            int _16218 = 0;
                            for (;;)
                            {
                                if (_16218 < _331._m29[_16098]._m3)
                                {
                                    int _12018 = _16218 / 4;
                                    int _12020 = spvSMod(_16218, 4);
                                    float4 _12036 = _331._m29[_16098]._m7[_16218] * float4(_3456._m0 + (_9425 * _331._m29[_16098]._m2[_12018][_12020]), 1.0);
                                    float _12039 = _12036.x * 0.5;
                                    float _12040 = _12039 + 0.5;
                                    float _12043 = _12036.y * 0.5;
                                    float _12044 = 0.5 - _12043;
                                    float _12046 = _12036.z;
                                    float3 _12047 = float3(_12040, _12044, _12046);
                                    float _12063 = _11935.x * 2.0;
                                    float _12064 = fast::min(fast::min(_12040, _12044), fast::min(0.5 - _12039, _12043 + 0.5)) - _12063;
                                    if ((isunordered(_12064, 0.0) || _12064 < 0.0))
                                    {
                                        _16218++;
                                        continue;
                                    }
                                    float _12112 = float(_331._m29[_16098]._m4 + _16218);
                                    int _16219;
                                    float _16220;
                                    _16220 = 0.0;
                                    _16219 = -1;
                                    float _16241;
                                    for (; _16219 <= 1; _16220 = _16241, _16219++)
                                    {
                                        _16241 = _16220;
                                        for (int _16239 = -1; _16239 <= 1; )
                                        {
                                            float4 _12139 = float4(_12047.xy + (float2(float(_16219), float(_16239)) * _11935), _12112, _12046);
                                            _16241 += _1720.sample_compare(_1720Smplr, _12139.xy, uint(rint(_12139.z)), _12046);
                                            _16239++;
                                            continue;
                                        }
                                    }
                                    float _12153 = _16220 * 0.111111111938953399658203125;
                                    int _12084 = _16218 + 1;
                                    bool _12090 = _331._m29[_16098]._m6 > 0.0;
                                    float _16221;
                                    if ((_12084 == _331._m29[_16098]._m3) && _12090)
                                    {
                                        _16221 = mix(1.0, _12153, fast::clamp(_12064 / _331._m29[_16098]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16221 = _12153;
                                    }
                                    float _11960 = _12064 * 10.0;
                                    bool _11962 = _11960 < 1.0;
                                    bool _11969;
                                    if (_11962)
                                    {
                                        _11969 = _12084 < _331._m29[_16098]._m3;
                                    }
                                    else
                                    {
                                        _11969 = _11962;
                                    }
                                    float _16231;
                                    if (_11969)
                                    {
                                        float4 _12178 = _331._m29[_16098]._m7[_12084] * float4(_3456._m0 + (_9425 * _331._m29[_16098]._m2[_12084 / 4][spvSMod(_12084, 4)]), 1.0);
                                        float _12181 = _12178.x * 0.5;
                                        float _12182 = _12181 + 0.5;
                                        float _12185 = _12178.y * 0.5;
                                        float _12186 = 0.5 - _12185;
                                        float _12188 = _12178.z;
                                        float3 _12189 = float3(_12182, _12186, _12188);
                                        float _12206 = fast::min(fast::min(_12182, _12186), fast::min(0.5 - _12181, _12185 + 0.5)) - _12063;
                                        float _16232;
                                        if (_12206 >= 0.0)
                                        {
                                            float _12254 = float(_331._m29[_16098]._m4 + _12084);
                                            int _16226;
                                            float _16227;
                                            _16227 = 0.0;
                                            _16226 = -1;
                                            float _16238;
                                            for (; _16226 <= 1; _16227 = _16238, _16226++)
                                            {
                                                _16238 = _16227;
                                                for (int _16236 = -1; _16236 <= 1; )
                                                {
                                                    float4 _12281 = float4(_12189.xy + (float2(float(_16226), float(_16236)) * _11935), _12254, _12188);
                                                    _16238 += _1720.sample_compare(_1720Smplr, _12281.xy, uint(rint(_12281.z)), _12188);
                                                    _16236++;
                                                    continue;
                                                }
                                            }
                                            float _12295 = _16227 * 0.111111111938953399658203125;
                                            float _16228;
                                            if (((_16218 + 2) == _331._m29[_16098]._m3) && _12090)
                                            {
                                                _16228 = mix(1.0, _12295, fast::clamp(_12206 / _331._m29[_16098]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16228 = _12295;
                                            }
                                            _16232 = mix(_16228, _16221, _11960);
                                        }
                                        else
                                        {
                                            float _16233;
                                            if (_12090)
                                            {
                                                _16233 = mix(1.0, _16221, _11960);
                                            }
                                            else
                                            {
                                                _16233 = _16221;
                                            }
                                            _16232 = _16233;
                                        }
                                        _16231 = _16232;
                                    }
                                    else
                                    {
                                        _16231 = _16221;
                                    }
                                    _16243 = _16231;
                                    _16234 = true;
                                    break;
                                }
                                else
                                {
                                    _16243 = _16247;
                                    _16234 = false;
                                    break;
                                }
                            }
                            if (_16234)
                            {
                                _16242 = _16243;
                                break;
                            }
                            _16242 = 1.0;
                            break;
                        } while(false);
                        float _11810 = _16261 * _16242;
                        if (_11810 <= 0.0)
                        {
                            _17553 = _16242;
                            _17408 = _16100;
                            _17407 = _16099;
                            continue;
                        }
                        float3 _12315 = (_331._m29[_16098]._m1.xyz * _331._m29[_16098]._m1.w) * _331._m13;
                        float3 _12328 = powr(fast::max(mix(float3(dot(_12315, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12315, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _12347 = fast::normalize(_11764 + _3461);
                        float _12352 = fast::max(0.0, dot(_12347, _3461));
                        float _12389 = 1.0 - fast::clamp(_12352, 0.0, 1.0);
                        float _12392 = _12389 * _12389;
                        _17553 = _16242;
                        _17408 = _16100 + ((_12328 * _16215) * _11810);
                        _17407 = _16099 + (((_12328 * _11810) * (_15639.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9155, fast::max(_9157, _9159)), 0.0, 1.0)) - _15639.xyz) * ((_12392 * _12392) * _12389)))) * (((((_16029.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_12347, _16030)), _16029.w)) / fast::max(_12352 * _12352, 0.0199999995529651641845703125)) * fast::max(0.0, _11768)));
                    }
                    _16107 = _16099;
                    _16102 = _16100;
                    _16101 = _9479;
                }
                else
                {
                    _16107 = float3(0.0);
                    _16102 = float3(0.0);
                    _16101 = float3(0.0);
                }
                float3 _16116;
                float3 _16117;
                float3 _16118;
                if (_9029 > 0.0)
                {
                    float3 _9067 = float3(_9029);
                    bool _12440;
                    if (_3476)
                    {
                        _12440 = (_1023._m7 & 120) == 0;
                    }
                    else
                    {
                        _12440 = _3476;
                    }
                    float3 _12443 = fast::normalize(_3456._m1);
                    float3 _16104;
                    _16104 = float3(0.0);
                    float3 _17409;
                    for (int _16103 = 0; _16103 < _331._m27; _16104 = _17409, _16103++)
                    {
                        float _12456 = dot(_331._m29[_16103]._m0.xyz, _12443);
                        float _16193;
                        if (_12440)
                        {
                            _16193 = fast::max(0.0, _12456);
                        }
                        else
                        {
                            _16193 = abs(_12456);
                        }
                        if (_16193 <= 0.0)
                        {
                            _17409 = _16104;
                            continue;
                        }
                        float _16195;
                        if (_331._m29[_16103]._m5 > 0.0)
                        {
                            _16195 = mix(1.0, _1605.sample(_1605Smplr, (((_3456._m0.xy + (_331._m41.xy * (_331._m41.z - _3456._m0.z))) - _331._m40.xy) * _331._m40.zw), level(0.0)).x, _331._m29[_16103]._m5 * fast::clamp(1.0 - ((_3456._m0.z - _331._m41.z) * _331._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16195 = 1.0;
                        }
                        float _16208;
                        if (_16195 > 0.0)
                        {
                            float _16198;
                            do
                            {
                                int _12572 = _331._m29[_16103]._m3 - 1;
                                if (_12572 < 0)
                                {
                                    _16198 = 1.0;
                                    break;
                                }
                                float4 _12653 = _331._m29[_16103]._m7[_12572] * float4(_3456._m0 + (_12443 * _331._m29[_16103]._m2[_12572 / 4][spvSMod(_12572, 4)]), 1.0);
                                float _12656 = _12653.x * 0.5;
                                float _12657 = _12656 + 0.5;
                                float _12660 = _12653.y * 0.5;
                                float _12661 = 0.5 - _12660;
                                float _12663 = _12653.z;
                                float _12681 = fast::min(fast::min(_12657, _12661), fast::min(0.5 - _12656, _12660 + 0.5)) - ((float2(1.0) / float2(int3(_1720.get_width(), _1720.get_height(), _1720.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12681, 0.0) || _12681 < 0.0))
                                {
                                    _16198 = 1.0;
                                    break;
                                }
                                float4 _12608 = float4(_12657, _12661, float(_331._m29[_16103]._m4 + _12572), _12663);
                                float _12610 = _1720.sample_compare(_1720Smplr, _12608.xy, uint(rint(_12608.z)), _12663);
                                float _16197;
                                if (_331._m29[_16103]._m6 > 0.0)
                                {
                                    _16197 = mix(1.0, _12610, fast::clamp(_12681 / _331._m29[_16103]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16197 = _12610;
                                }
                                _16198 = _16197;
                                break;
                            } while(false);
                            _16208 = _16195 * _16198;
                        }
                        else
                        {
                            _16208 = _16195;
                        }
                        float3 _12703 = (_331._m29[_16103]._m1.xyz * _331._m29[_16103]._m1.w) * _331._m13;
                        _17409 = _16104 + ((powr(fast::max(mix(float3(dot(_12703, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12703, float3(_331._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16193) * _16208);
                    }
                    _16118 = mix(_16101, _3456._m9, _9067);
                    _16117 = mix(_16102, _3456._m10 + _16104, _9067);
                    _16116 = _16107 * (1.0 - _9029);
                }
                else
                {
                    _16118 = _16101;
                    _16117 = _16102;
                    _16116 = _16107;
                }
                float4 _3752 = out.m_3450;
                float3 _12737 = powr(fast::max((powr(fast::max(_3752.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16118 * (1.0 - (in.m_3428 * _331._m16))) + _16117, float3(_1023._m18))) + (_16116 * _1023._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3450.x = _12737.x;
                out.m_3450.y = _12737.y;
                out.m_3450.z = _12737.z;
            }
            if ((_1023._m13 & 262144) == 262144)
            {
                float4 _3778 = out.m_3450;
                float3 _3780 = _3778.xyz + (_15933.xyz * _1023._m19);
                out.m_3450.x = _3780.x;
                out.m_3450.y = _3780.y;
                out.m_3450.z = _3780.z;
            }
            float4 _3788 = out.m_3450;
            float4 _16191;
            do
            {
                float _12865 = _331._m6.w * _331._m34;
                float3 _12939 = transpose(float3x3(_331._m2[0].xyz, _331._m2[1].xyz, _331._m2[2].xyz)) * _331._m2[3].xyz;
                float3 _12940 = -_12939;
                float _12892 = _12940.z;
                float _12896 = fast::min(_12892, _3456._m0.z);
                float _12900 = fast::max(_12892, _3456._m0.z);
                float _12903 = _12900 - _12896;
                float _16168;
                if (_12903 > 1.0)
                {
                    _16168 = ((fast::min(_12900, _331._m35) - fast::min(_12896, _331._m35)) + (_331._m37 * (exp((-fast::max(fast::max(_12896, _331._m35) - _331._m35, 0.0)) / _331._m37) - exp((-fast::max(fast::max(_12900, _331._m35) - _331._m35, 0.0)) / _331._m37)))) / _12903;
                }
                else
                {
                    _16168 = exp((-fast::max((0.5 * (_12896 + _12900)) - _331._m35, 0.0)) / _331._m37);
                }
                float _12879 = _12865 * smoothstep(_331._m7.x, fast::max(_331._m7.y, _331._m7.x + 1.0), _3466 * mix(_16168, 1.0, _331._m36));
                float _16173;
                do
                {
                    if (_331._m6.w <= 0.0)
                    {
                        _16173 = 0.0;
                        break;
                    }
                    float _16169;
                    do
                    {
                        if (_331._m28.y <= 0.0)
                        {
                            _16169 = 0.0;
                            break;
                        }
                        _16169 = smoothstep(_331._m28.x, fast::max(_331._m28.y, _331._m28.x + 1.0), distance(_12940, _3456._m0));
                        break;
                    } while(false);
                    float _16172;
                    do
                    {
                        if (_331._m7.w <= 0.0)
                        {
                            _16172 = 0.0;
                            break;
                        }
                        float _16171;
                        _16171 = 0.0;
                        for (int _16170 = 0; _16170 < 16; )
                        {
                            float2 _13107 = mix(_12940.xy, _3456._m0.xy, float2((float(_16170) + 0.5) * 0.0625));
                            float2 _13118 = fast::min(_13107 - _331._m8.xy, _331._m8.zw - _13107);
                            _16171 += (1.0 - smoothstep(0.0, _331._m7.w, fast::min(_13118.x, _13118.y)));
                            _16170++;
                            continue;
                        }
                        _16172 = 1.0 - exp(-(((_16171 * 0.375) * distance(_12940.xy, _3456._m0.xy)) / _331._m7.w));
                        break;
                    } while(false);
                    _16173 = _331._m6.w * fast::max(_16169, _16172);
                    break;
                } while(false);
                float _16180;
                if ((_1023._m13 & 16777216) == 16777216)
                {
                    _16180 = 1.0 - smoothstep(_1023._m23, _1023._m24, _3466);
                }
                else
                {
                    _16180 = 1.0;
                }
                if ((_1023._m13 & 67108864) == 67108864)
                {
                    float3 _12779 = mix(_3788.xyz, _331._m6.xyz, float3(_12879));
                    float4 _15884;
                    _15884.x = _12779.x;
                    _15884.y = _12779.y;
                    _15884.z = _12779.z;
                    float3 _13158 = fast::normalize(_3456._m0 + _12939);
                    float4 _13192 = _893.sample(_893Smplr, float3(-_13158.x, _13158.yz));
                    float _13215 = fast::max(dot(_13158, _331._m31.xyz), 0.0);
                    float _13219 = 1.0 - abs(_13158.z);
                    float _16186;
                    do
                    {
                        if (_331._m7.z <= 0.0)
                        {
                            _16186 = 0.0;
                            break;
                        }
                        float3 _13274 = fast::normalize(_13158);
                        float _13276 = _13274.z;
                        float _16185;
                        if (_13276 > 0.0)
                        {
                            _16185 = fast::clamp((fast::max(_331._m35 - _12892, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_12892, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_13276 * _331._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16185 = 1.0;
                        }
                        _16186 = (_12865 * (1.0 - smoothstep(0.0, _331._m7.z, _13276))) * mix(_16185, 1.0, _331._m36);
                        break;
                    } while(false);
                    _16191 = float4(mix(_15884.xyz, mix((_13192.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_13215 * _13215) * _13215) * _13215) * _13219) * _13219) + (0.5 * powr(_13215, 64.0)))), _331._m6.xyz, float3(fast::max(_16186, _331._m6.w * _331._m30.w))), float3(_16173)), _3788.w * _16180);
                    break;
                }
                float4 _16192;
                if (_1023._m25 < 0.0)
                {
                    float3 _12816 = mix(_3788.xyz, _331._m6.xyz, float3(_12879));
                    float4 _15906 = _3788;
                    _15906.x = _12816.x;
                    _15906.y = _12816.y;
                    _15906.z = _12816.z;
                    float3 _13359 = fast::normalize(_3456._m0 + _12939);
                    float4 _13393 = _893.sample(_893Smplr, float3(-_13359.x, _13359.yz));
                    float _13416 = fast::max(dot(_13359, _331._m31.xyz), 0.0);
                    float _13420 = 1.0 - abs(_13359.z);
                    float _16182;
                    do
                    {
                        if (_331._m7.z <= 0.0)
                        {
                            _16182 = 0.0;
                            break;
                        }
                        float3 _13475 = fast::normalize(_13359);
                        float _13477 = _13475.z;
                        float _16181;
                        if (_13477 > 0.0)
                        {
                            _16181 = fast::clamp((fast::max(_331._m35 - _12892, 0.0) + (_331._m37 * exp((-fast::max(fast::max(_12892, _331._m35) - _331._m35, 0.0)) / _331._m37))) / (_13477 * _331._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16181 = 1.0;
                        }
                        _16182 = (_12865 * (1.0 - smoothstep(0.0, _331._m7.z, _13477))) * mix(_16181, 1.0, _331._m36);
                        break;
                    } while(false);
                    float3 _12829 = mix(_15906.xyz, mix((_13393.xyz * _331._m30.xyz) + (_331._m33.xyz * ((((((_13416 * _13416) * _13416) * _13416) * _13420) * _13420) + (0.5 * powr(_13416, 64.0)))), _331._m6.xyz, float3(fast::max(_16182, _331._m6.w * _331._m30.w))), float3(_16173));
                    float4 _15919 = _15906;
                    _15919.x = _12829.x;
                    _15919.y = _12829.y;
                    _15919.z = _12829.z;
                    _16192 = _15919;
                }
                else
                {
                    _16192 = mix(float4(_1023._m25, _1023._m25, _1023._m25, _1023._m26), _3788, float4(((1.0 - _12879) * (1.0 - _16173)) * _16180));
                }
                _16191 = _16192;
                break;
            } while(false);
            out.m_3450 = _16191;
        }
        if (_331._m26 == 1)
        {
            float3 _16895;
            do
            {
                int3 _13604 = clamp(int3(floor(((_3456._m0 - _331._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_331._m5._m3.xyz) - int3(1));
                int _13631 = (((((_13604.z * int(_331._m5._m3.y)) + _13604.y) * int(_331._m5._m3.x)) + _13604.x) * 2) + 1;
                if (_1337._m0[_13631] < 3)
                {
                    _16895 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1337._m0[_13631] < 6)
                    {
                        _16895 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1337._m0[_13631] < 9)
                        {
                            _16895 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16895 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3450.x = _16895.x;
            out.m_3450.y = _16895.y;
            out.m_3450.z = _16895.z;
        }
        break;
    } while(false);
    return out;
}


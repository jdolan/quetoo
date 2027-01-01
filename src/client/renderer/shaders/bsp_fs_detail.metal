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

struct _291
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

struct _364
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _369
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

struct _371
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _364 _m5;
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
    _369 _m29[2];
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

struct _1072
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

struct _1386
{
    int _m0[1];
};

struct _1403
{
    int _m0[1];
};

struct _3969
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3971
{
    int _m0;
    _3969 _m1[1];
};

struct _4001
{
    int _m0;
    _3969 _m1[1];
};

struct _4008
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _35046 = {};
constant float3 _35050 = {};
constant float4 _35060 = {};
constant float4 _37823 = {};

constant spvUnsafeArray<float2, 16> _3374 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_4870 [[color(0)]];
    float m_5016 [[color(1)]];
};

struct main0_in
{
    float3 m_4838_m0 [[user(locn0)]];
    float3 m_4838_m1 [[user(locn1)]];
    float3 m_4838_m2 [[user(locn2)]];
    float3 m_4838_m3 [[user(locn3)]];
    float3 m_4838_m4 [[user(locn4)]];
    float3 m_4838_m5 [[user(locn5)]];
    float2 m_4838_m6 [[user(locn6)]];
    float3 m_4838_m7 [[user(locn7)]];
    float4 m_4838_m8 [[user(locn8)]];
    float3 m_4838_m9 [[user(locn9)]];
    float3 m_4838_m10 [[user(locn10)]];
    float m_4838_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _371& _373 [[buffer(0)]], constant _4008& _4010 [[buffer(1)]], constant _1072& _1074 [[buffer(2)]], const device _3971& _3973 [[buffer(3)]], const device _4001& _4003 [[buffer(4)]], const device _1386& _1388 [[buffer(5)]], const device _1403& _1405 [[buffer(6)]], texture2d_array<float> _1050 [[texture(0)]], depth2d<float> _3109 [[texture(1)]], depth2d<float> _3120 [[texture(2)]], depth2d<float> _3131 [[texture(3)]], depth2d<float> _3142 [[texture(4)]], depth2d<float> _3153 [[texture(5)]], depth2d<float> _3160 [[texture(6)]], texture3d<float> _1462 [[texture(7)]], texture3d<float> _1477 [[texture(8)]], texturecube<float> _945 [[texture(9)]], texture2d<float> _1198 [[texture(10)]], texture2d<float> _1202 [[texture(11)]], texture2d<float> _4835 [[texture(12)]], texture2d_array<float> _5072 [[texture(13)]], depth2d_array<float> _2669 [[texture(14)]], texture2d<float> _2553 [[texture(15)]], sampler _1050Smplr [[sampler(0)]], sampler _3109Smplr [[sampler(1)]], sampler _3120Smplr [[sampler(2)]], sampler _3131Smplr [[sampler(3)]], sampler _3142Smplr [[sampler(4)]], sampler _3153Smplr [[sampler(5)]], sampler _3160Smplr [[sampler(6)]], sampler _1462Smplr [[sampler(7)]], sampler _1477Smplr [[sampler(8)]], sampler _945Smplr [[sampler(9)]], sampler _1198Smplr [[sampler(10)]], sampler _1202Smplr [[sampler(11)]], sampler _4835Smplr [[sampler(12)]], sampler _5072Smplr [[sampler(13)]], sampler _2669Smplr [[sampler(14)]], sampler _2553Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _291 _4838 = {};
    _4838._m0 = in.m_4838_m0;
    _4838._m1 = in.m_4838_m1;
    _4838._m2 = in.m_4838_m2;
    _4838._m3 = in.m_4838_m3;
    _4838._m4 = in.m_4838_m4;
    _4838._m5 = in.m_4838_m5;
    _4838._m6 = in.m_4838_m6;
    _4838._m7 = in.m_4838_m7;
    _4838._m8 = in.m_4838_m8;
    _4838._m9 = in.m_4838_m9;
    _4838._m10 = in.m_4838_m10;
    _4838._m11 = in.m_4838_m11;
    do
    {
        out.m_5016 = gl_FragCoord.z;
        if (_373._m25 != 0)
        {
            out.m_4870 = float4(1.0);
            break;
        }
        bool _5030 = _1074._m13 == 0;
        bool _5038;
        if (_5030)
        {
            _5038 = (_1074._m7 & 24576) != 0;
        }
        else
        {
            _5038 = _5030;
        }
        bool _5045;
        if (_5038)
        {
            _5045 = (_1074._m7 & 112) == 0;
        }
        else
        {
            _5045 = _5038;
        }
        bool _5051;
        if (_5045)
        {
            _5051 = _4010._m2 >= 0;
        }
        else
        {
            _5051 = _5045;
        }
        if (_5051)
        {
            float2 _5062 = gl_FragCoord.xy / float2(_373._m0.zw);
            float2 _37019;
            if (_4010._m3 != 0)
            {
                float2 _31444 = _5062;
                _31444.x = 1.0 - _5062.x;
                _37019 = _31444;
            }
            else
            {
                _37019 = _5062;
            }
            float3 _5080 = float3(_37019, float(_4010._m2));
            out.m_4870 = float4(_5072.sample(_5072Smplr, _5080.xy, uint(rint(_5080.z))).xyz, 1.0);
            break;
        }
        float _5678;
        float3 _5091 = fast::normalize(-_4838._m2);
        float _5095 = length(_4838._m2);
        float2 _5100;
        _5100.x = _1050.calculate_clamped_lod(_1050Smplr, _4838._m6);
        _5100.y = _1050.calculate_unclamped_lod(_1050Smplr, _4838._m6);
        float2 _35098;
        do
        {
            _5678 = _1074._m11;
            if (_5678 == 0.0)
            {
                _35098 = _4838._m6;
                break;
            }
            float _5877 = 1.0 - fast::clamp((_5095 - _373._m17) * 0.001953125, 0.0, 1.0);
            if (_5877 <= 0.0)
            {
                _35098 = _4838._m6;
                break;
            }
            float3 _5710 = fast::normalize(_5091 * float3x3(_4838._m4, _4838._m5, _4838._m3));
            float2 _5723 = ((_5710.xy / float2(fast::max(_5710.z, 0.100000001490116119384765625))) * _5678) * _5678;
            float _5729 = length(_5723) / exp2(_5100.y);
            float _5733 = fast::clamp((_5729 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _5877;
            if (_5733 <= 0.0)
            {
                _35098 = _4838._m6;
                break;
            }
            float _5753 = fast::clamp(ceil(((_5729 * _5733) * 2.0) * _373._m20), 1.0, 64.0 * _373._m20);
            float2 _5763 = (_5723 * _5733) * (float2(1.0) / float2(int3(_1050.get_width(), _1050.get_height(), _1050.get_array_size()).xy));
            float2 _5766 = _5763 / float2(_5753);
            float _5768 = 1.0 / _5753;
            float2 _5778 = _4838._m6 + (_5763 * (1.0 - _1074._m12));
            float3 _5902 = float3(_5778, 1.0);
            float _5895 = 1.0 - _1050.sample(_1050Smplr, _5902.xy, uint(rint(_5902.z)), level(_5100.y)).w;
            float _35084;
            float _35085;
            float _35088;
            float _35090;
            float2 _35094;
            float2 _35096;
            float2 _35096_copy;
            _35096 = _5778;
            _35094 = _5778;
            _35090 = 0.0;
            _35088 = _5895;
            _35085 = _5895;
            _35084 = 0.0;
            for (int _35083 = 0; (_35083 < int(_5753)) && (_35084 < _35085); )
            {
                float2 _5802 = _35096 - _5766;
                float3 _5920 = float3(_5802, 1.0);
                _35096_copy = _35096;
                _35096 = _5802;
                _35094 = _35096_copy;
                _35090 = _35084;
                _35088 = _35085;
                _35085 = 1.0 - _1050.sample(_1050Smplr, _5920.xy, uint(rint(_5920.z)), level(_5100.y)).w;
                _35084 += _5768;
                _35083++;
                continue;
            }
            float _35087;
            float _35089;
            float _35091;
            float _35092;
            float2 _35093;
            float2 _35095;
            _35095 = _35096;
            _35093 = _35094;
            _35092 = _35084;
            _35091 = _35085;
            _35089 = _35090;
            _35087 = _35088;
            for (int _35086 = 0; _35086 < _373._m22; )
            {
                float2 _5823 = _35093 + _35095;
                float2 _5824 = _5823 * 0.5;
                float _5827 = _35089 + _35092;
                float _5828 = _5827 * 0.5;
                float3 _5938 = float3(_5824, 1.0);
                float _5931 = 1.0 - _1050.sample(_1050Smplr, _5938.xy, uint(rint(_5938.z)), level(_5100.y)).w;
                bool _5835 = _5828 < _5931;
                bool2 _37825 = bool2(_5835);
                _35095 = select(_5824, _35095, _37825);
                _35093 = select(_35093, _5824, _37825);
                _35092 = _5835 ? _35092 : _5828;
                _35091 = _5835 ? _35091 : _5931;
                _35089 = _5835 ? _5828 : _35089;
                _35087 = _5835 ? _5931 : _35087;
                _35086++;
                continue;
            }
            float _5851 = _35087 - _35089;
            _35098 = mix(_35093, _35095, float2(fast::clamp(_5851 / fast::max(_5851 - (_35091 - _35092), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5030)
        {
            float3 _5948 = float3(_35098, 0.0);
            float4 _5949 = _1050.sample(_1050Smplr, _5948.xy, uint(rint(_5948.z)));
            float4 _36146;
            if (_373._m26 == 2)
            {
                float3 _36144;
                do
                {
                    int3 _6009 = clamp(int3(floor(((_4838._m0 - _373._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_373._m5._m3.xyz) - int3(1));
                    int _6036 = (((((_6009.z * int(_373._m5._m3.y)) + _6009.y) * int(_373._m5._m3.x)) + _6009.x) * 2) + 1;
                    if (_1388._m0[_6036] < 3)
                    {
                        _36144 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1388._m0[_6036] < 6)
                        {
                            _36144 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1388._m0[_6036] < 9)
                            {
                                _36144 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _36144 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5958 = _36144 * (0.5 + dot(_5949.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _31450 = _5949;
                _31450.x = _5958.x;
                _31450.y = _5958.y;
                _31450.z = _5958.z;
                _36146 = _31450;
            }
            else
            {
                _36146 = _5949;
            }
            out.m_4870 = _36146;
            out.m_4870 *= _4838._m8;
            float _6055 = _5095 - _373._m17;
            float _6057 = fast::clamp(_6055 * 0.0078125, 0.0, 1.0);
            float3 _36249;
            float3 _36250;
            float3 _36255;
            float4 _36270;
            float3 _36274;
            if (_6057 < 1.0)
            {
                float4 _36177;
                float3 _36178;
                if ((_1074._m13 & 131072) == 131072)
                {
                    _36178 = fast::normalize(_4838._m3);
                    _36177 = float4(_36146.xyz, powr(1.0 + _1074._m10, 4.0));
                }
                else
                {
                    float3 _6189 = float3(_35098, 1.0);
                    float3 _6200 = float3(_1074._m9, _1074._m9, 1.0);
                    float3 _6223 = float3(_35098, 2.0);
                    float4 _6224 = _1050.sample(_1050Smplr, _6223.xy, uint(rint(_6223.z)));
                    float2 _6245;
                    _6245.x = _1050.calculate_clamped_lod(_1050Smplr, _35098);
                    _6245.y = _1050.calculate_unclamped_lod(_1050Smplr, _35098);
                    float _6267 = powr(1.0 + (_1074._m10 * _6224.w), 4.0);
                    _36178 = fast::normalize(float3x3(_4838._m4, _4838._m5, _4838._m3) * (((_1050.sample(_1050Smplr, _6189.xy, uint(rint(_6189.z))).xyz * 2.0) - float3(1.0)) * _6200));
                    _36177 = float4(_6224.xyz, _6267 * fast::min(1.0 / (1.0 + (_6267 * ((1.0 / fast::clamp(length(((_1050.sample(_1050Smplr, _6189.xy, uint(rint(_6189.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _6200), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6267 * ((1.0 / fast::clamp(length(((_1050.sample(_1050Smplr, _6189.xy, uint(rint(_6189.z)), level(fast::max(1.0, _6245.x))).xyz * 2.0) - float3(1.0)) * _6200), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6323 = powr(fast::max(_36177.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _6176 = _6323.x;
                float4 _31457 = _36177;
                _31457.x = _6176;
                float _6178 = _6323.y;
                _31457.y = _6178;
                float _6180 = _6323.z;
                _31457.z = _6180;
                float _6331 = fract(sin(dot(_4838._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6069 = sin(_6331);
                float _6071 = cos(_6331);
                float3 _6446 = fast::normalize(_4838._m1);
                float _6467 = 0.5 * _6446.z;
                float4 _6505 = _1477.sample(_1477Smplr, _4838._m7);
                float4 _6512 = _1477.sample(_1477Smplr, _4838._m7);
                float _6477 = fast::max(0.25, _6505.y) * (1.0 - (_6512.x * _373._m16));
                float3 _36180;
                _36180 = float3(0.0);
                for (int _36179 = 0; _36179 < _373._m27; )
                {
                    float3 _6565 = (_373._m29[_36179]._m1.xyz * _373._m29[_36179]._m1.w) * _373._m13;
                    _36180 += (powr(fast::max(mix(float3(dot(_6565, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6565, float3(_373._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_373._m29[_36179]._m0.z, 0.0));
                    _36179++;
                    continue;
                }
                float3 _6500 = (powr(fast::max((powr(float3(2.0) + _945.sample(_945Smplr, _6446, level(6.0)).xyz, float3(2.0)) * float3(_373._m12)) * _6477, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6467)) + (((_36180 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6477), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6467));
                float3 _36192;
                float3 _36195;
                if (_373._m23 == 0)
                {
                    int3 _6606 = clamp(int3(floor(((_4838._m0 - _373._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_373._m5._m3.xyz) - int3(1));
                    int _6627 = ((((_6606.z * int(_373._m5._m3.y)) + _6606.y) * int(_373._m5._m3.x)) + _6606.x) * 2;
                    int _6633 = _6627 + 1;
                    float3 _36193;
                    float3 _36196;
                    _36196 = float3(0.0);
                    _36193 = float3(0.0);
                    float3 _36987;
                    float3 _36988;
                    for (int _36181 = 0; _36181 < _1388._m0[_6633]; _36196 = _36988, _36193 = _36987, _36181++)
                    {
                        int _6376 = _1388._m0[_6627] + _36181;
                        do
                        {
                            float3 _6674 = _3973._m1[_1405._m0[_6376]]._m0.xyz - _4838._m0;
                            float _6683 = fast::clamp(1.0 - (length(_6674) / _3973._m1[_1405._m0[_6376]]._m0.w), 0.0, 1.0);
                            if (_6683 <= 0.0)
                            {
                                _36988 = _36196;
                                _36987 = _36193;
                                break;
                            }
                            float3 _6697 = fast::normalize(_373._m2 * float4(_6674, 0.0)).xyz;
                            bool _6708 = _1074._m13 != 0;
                            float _6712 = dot(_6697, _36178);
                            float _36803;
                            if ((((_1074._m7 & 112) != int(0u)) || ((_1074._m7 & 8) != int(0u))) || _6708)
                            {
                                _36803 = abs(_6712);
                            }
                            else
                            {
                                _36803 = fast::max(0.0, _6712);
                            }
                            if ((_6683 * _36803) <= 0.0)
                            {
                                _36988 = _36196;
                                _36987 = _36193;
                                break;
                            }
                            float3 _6805 = (_3973._m1[_1405._m0[_6376]]._m1.xyz * _3973._m1[_1405._m0[_6376]]._m1.w) * _373._m13;
                            float3 _6818 = powr(fast::max(mix(float3(dot(_6805, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6805, float3(_373._m14)) * _6683, float3(0.0)), float3(2.2000000476837158203125));
                            float _36861;
                            do
                            {
                                if (_3973._m1[_1405._m0[_6376]]._m2.x < 0.0)
                                {
                                    _36861 = 1.0;
                                    break;
                                }
                                float2 _6881 = float2(int2(_3109.get_width(), _3109.get_height()));
                                float2 _6888 = _3973._m1[_1405._m0[_6376]]._m2 / _6881;
                                float3 _6898 = _4838._m0 - _3973._m1[_1405._m0[_6376]]._m0.xyz;
                                float _6910 = ((_3973._m1[_1405._m0[_6376]]._m0.w * 3.0) * (length(_6898) / _3973._m1[_1405._m0[_6376]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6932 = (_4838._m0 + ((_4838._m1 * _6910) * (1.0 - fast::max(dot(_4838._m1, fast::normalize(-_6898)), 0.0)))) - _3973._m1[_1405._m0[_6376]]._m0.xyz;
                                float _6938 = length(_6932) / _3973._m1[_1405._m0[_6376]]._m0.w;
                                float3 _7069 = abs(_6932);
                                float _7071 = _7069.x;
                                float _7073 = _7069.y;
                                bool _7074 = _7071 >= _7073;
                                bool _7082;
                                if (_7074)
                                {
                                    _7082 = _7071 >= _7069.z;
                                }
                                else
                                {
                                    _7082 = _7074;
                                }
                                int _36806;
                                if (_7082)
                                {
                                    _36806 = (_6932.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7108 = _7073 >= _7071;
                                    bool _7116;
                                    if (_7108)
                                    {
                                        _7116 = _7073 >= _7069.z;
                                    }
                                    else
                                    {
                                        _7116 = _7108;
                                    }
                                    int _36808;
                                    if (_7116)
                                    {
                                        _36808 = (_6932.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _36808 = (_6932.z > 0.0) ? 4 : 5;
                                    }
                                    _36806 = _36808;
                                }
                                float3 _36811;
                                float3 _36816;
                                if (_36806 == 0)
                                {
                                    _36816 = float3(0.0, -1.0, 0.0);
                                    _36811 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _36812;
                                    float3 _36817;
                                    if (_36806 == 1)
                                    {
                                        _36817 = float3(0.0, -1.0, 0.0);
                                        _36812 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _36813;
                                        float3 _36818;
                                        if (_36806 == 2)
                                        {
                                            _36818 = float3(0.0, 0.0, 1.0);
                                            _36813 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7180 = _36806 == 3;
                                            float3 _36814;
                                            if (_7180)
                                            {
                                                _36814 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _36814 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_36806 == 4));
                                            }
                                            _36818 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7180));
                                            _36813 = _36814;
                                        }
                                        _36817 = _36818;
                                        _36812 = _36813;
                                    }
                                    _36816 = _36817;
                                    _36811 = _36812;
                                }
                                float2 _6950 = float2(0.5) / _6881;
                                float2 _6953 = _6888 + _6950;
                                float2 _6959 = (_6888 + float2(0.03125)) - _6950;
                                float _6966 = _6683 * fast::clamp(1.0 - (_5095 * 0.00048828125), 0.0, 1.0);
                                int _36821;
                                if (_6966 > 0.300000011920928955078125)
                                {
                                    _36821 = 1;
                                }
                                else
                                {
                                    _36821 = (_6966 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6979 = max(1, (_373._m18 / _36821));
                                float _36823;
                                _36823 = 0.0;
                                float _7053;
                                for (int _36822 = 0; _36822 < _6979; _36823 = _7053, _36822++)
                                {
                                    float3 _7025 = _6932 + (((_36811 * ((_6071 * _3374[_36822].x) - (_6069 * _3374[_36822].y))) - (_36816 * ((_6069 * _3374[_36822].x) + (_6071 * _3374[_36822].y)))) * _6910);
                                    float3 _7197 = abs(_7025);
                                    float _7199 = _7197.x;
                                    float _7201 = _7197.y;
                                    bool _7202 = _7199 >= _7201;
                                    bool _7210;
                                    if (_7202)
                                    {
                                        _7210 = _7199 >= _7197.z;
                                    }
                                    else
                                    {
                                        _7210 = _7202;
                                    }
                                    float _36824;
                                    float _36829;
                                    float _36834;
                                    int _36839;
                                    if (_7210)
                                    {
                                        bool _7216 = _7025.x > 0.0;
                                        float _36825;
                                        if (_7216)
                                        {
                                            _36825 = -_7025.z;
                                        }
                                        else
                                        {
                                            _36825 = _7025.z;
                                        }
                                        _36839 = _7216 ? 0 : 1;
                                        _36834 = _7199;
                                        _36829 = -_7025.y;
                                        _36824 = _36825;
                                    }
                                    else
                                    {
                                        bool _7236 = _7201 >= _7199;
                                        bool _7244;
                                        if (_7236)
                                        {
                                            _7244 = _7201 >= _7197.z;
                                        }
                                        else
                                        {
                                            _7244 = _7236;
                                        }
                                        float _36826;
                                        float _36831;
                                        float _36836;
                                        int _36841;
                                        if (_7244)
                                        {
                                            bool _7250 = _7025.y > 0.0;
                                            float _36832;
                                            if (_7250)
                                            {
                                                _36832 = _7025.z;
                                            }
                                            else
                                            {
                                                _36832 = -_7025.z;
                                            }
                                            _36841 = _7250 ? 2 : 3;
                                            _36836 = _7201;
                                            _36831 = _36832;
                                            _36826 = _7025.x;
                                        }
                                        else
                                        {
                                            bool _7268 = _7025.z > 0.0;
                                            float _36828;
                                            if (_7268)
                                            {
                                                _36828 = _7025.x;
                                            }
                                            else
                                            {
                                                _36828 = -_7025.x;
                                            }
                                            _36841 = _7268 ? 4 : 5;
                                            _36836 = _7197.z;
                                            _36831 = -_7025.y;
                                            _36826 = _36828;
                                        }
                                        _36839 = _36841;
                                        _36834 = _36836;
                                        _36829 = _36831;
                                        _36824 = _36826;
                                    }
                                    float2 _7293 = (float2(_36824, _36829) / float2(2.0 * _36834)) + float2(0.5);
                                    _7293.y = 1.0 - _7293.y;
                                    float3 _7049 = float3(fast::clamp(_6888 + (_7293 * float2(0.03125)), _6953, _6959), _6938);
                                    float _36844;
                                    do
                                    {
                                        if (_36839 == 0)
                                        {
                                            _36844 = _3109.sample_compare(_3109Smplr, _7049.xy, _6938);
                                            break;
                                        }
                                        else
                                        {
                                            if (_36839 == 1)
                                            {
                                                _36844 = _3120.sample_compare(_3120Smplr, _7049.xy, _6938);
                                                break;
                                            }
                                            else
                                            {
                                                if (_36839 == 2)
                                                {
                                                    _36844 = _3131.sample_compare(_3131Smplr, _7049.xy, _6938);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_36839 == 3)
                                                    {
                                                        _36844 = _3142.sample_compare(_3142Smplr, _7049.xy, _6938);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_36839 == 4)
                                                        {
                                                            _36844 = _3153.sample_compare(_3153Smplr, _7049.xy, _6938);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _36844 = _3160.sample_compare(_3160Smplr, _7049.xy, _6938);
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
                                    _7053 = _36823 + _36844;
                                }
                                _36861 = _36823 / float(_6979);
                                break;
                            } while(false);
                            if (_36861 <= 0.0)
                            {
                                _36988 = _36196;
                                _36987 = _36193;
                                break;
                            }
                            bool _6745 = !_6708;
                            bool _6751;
                            if (_6745)
                            {
                                _6751 = _373._m19 != 0;
                            }
                            else
                            {
                                _6751 = _6745;
                            }
                            float _36974;
                            if (_6751)
                            {
                                float _36941;
                                do
                                {
                                    float3 _7387 = fast::normalize(float3(dot(_6697, _4838._m4), dot(_6697, _4838._m5), dot(_6697, _4838._m3)));
                                    float2 _7400 = ((_7387.xy / float2(fast::max(_7387.z, 0.100000001490116119384765625))) * _5678) * _5678;
                                    float _7406 = length(_7400) / exp2(_5100.y);
                                    float _7508 = fast::clamp((_7406 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7508 <= 0.0)
                                    {
                                        _36941 = 1.0;
                                        break;
                                    }
                                    float3 _7515 = float3(_35098, 1.0);
                                    float4 _7517 = _1050.sample(_1050Smplr, _7515.xy, uint(rint(_7515.z)), level(_5100.y));
                                    float _7518 = _7517.w;
                                    float _7419 = 1.0 - _7518;
                                    float _7422 = _7508 * _7419;
                                    float _7439 = fast::clamp(ceil(((_7406 * _7422) * 2.0) * _373._m21), 1.0, 16.0 * _373._m21);
                                    float3 _7456 = float3((_7400 * _7422) * (float2(1.0) / float2(int3(_1050.get_width(), _1050.get_height(), _1050.get_array_size()).xy)), _7419) / float3(_7439);
                                    float _36936;
                                    float3 _36939;
                                    _36939 = float3(_35098, _7518);
                                    _36936 = 0.0;
                                    int _36935 = 0;
                                    for (;;)
                                    {
                                        bool _7468 = _36935 < int(_7439);
                                        bool _7474;
                                        if (_7468)
                                        {
                                            _7474 = (_36936 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7474 = _7468;
                                        }
                                        if (_7474)
                                        {
                                            float3 _7478 = _36939 + _7456;
                                            float3 _7525 = float3(_7478.xy, 1.0);
                                            _36939 = _7478;
                                            _36936 = fast::max(_36936, _1050.sample(_1050Smplr, _7525.xy, uint(rint(_7525.z)), level(_5100.y)).w - _7478.z);
                                            _36935++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36941 = fast::clamp(1.0 - (_36936 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6758 = _36861 * _36941;
                                if (_6758 <= 0.0)
                                {
                                    _36988 = _36196;
                                    _36987 = _36193;
                                    break;
                                }
                                _36974 = _6758;
                            }
                            else
                            {
                                _36974 = _36861;
                            }
                            float3 _7543 = fast::normalize(_6697 + _5091);
                            float _7554 = 1.0 - fast::clamp(dot(_7543, _5091), 0.0, 1.0);
                            float _7557 = _7554 * _7554;
                            _36988 = _36196 + ((_6818 * _36803) * _36974);
                            _36987 = _36193 + (((_6818 * _36974) * (_31457.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6176, fast::max(_6178, _6180)), 0.0, 1.0)) - _31457.xyz) * ((_7557 * _7557) * _7554)))) * ((((_36177.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_7543, _36178)), _36177.w)) * _36803));
                            break;
                        } while(false);
                    }
                    _36195 = _36196;
                    _36192 = _36193;
                }
                else
                {
                    _36195 = float3(0.0);
                    _36192 = float3(0.0);
                }
                float3 _36191;
                float3 _36194;
                _36194 = _36195;
                _36191 = _36192;
                spvUnsafeArray<uint4, 4> _6344;
                float3 _37208;
                float3 _37209;
                for (int _36182 = 0; _36182 < _4003._m0; _36194 = _37209, _36191 = _37208, _36182++)
                {
                    _6344[0] = _4010._m1[0u];
                    _6344[1] = _4010._m1[1u];
                    _6344[2] = _4010._m1[2u];
                    _6344[3] = _4010._m1[3u];
                    if ((_6344[_36182 >> 7][(_36182 >> 5) & 3] & (1u << uint(_36182 & 31))) != 0u)
                    {
                        float3 _36770;
                        float3 _36771;
                        do
                        {
                            float3 _7645 = _4003._m1[_36182]._m0.xyz - _4838._m0;
                            float _7654 = fast::clamp(1.0 - (length(_7645) / _4003._m1[_36182]._m0.w), 0.0, 1.0);
                            if (_7654 <= 0.0)
                            {
                                _36771 = _36194;
                                _36770 = _36191;
                                break;
                            }
                            float3 _7668 = fast::normalize(_373._m2 * float4(_7645, 0.0)).xyz;
                            bool _7679 = _1074._m13 != 0;
                            float _7683 = dot(_7668, _36178);
                            float _36586;
                            if ((((_1074._m7 & 112) != int(0u)) || ((_1074._m7 & 8) != int(0u))) || _7679)
                            {
                                _36586 = abs(_7683);
                            }
                            else
                            {
                                _36586 = fast::max(0.0, _7683);
                            }
                            if ((_7654 * _36586) <= 0.0)
                            {
                                _36771 = _36194;
                                _36770 = _36191;
                                break;
                            }
                            float3 _7776 = (_4003._m1[_36182]._m1.xyz * _4003._m1[_36182]._m1.w) * _373._m13;
                            float3 _7789 = powr(fast::max(mix(float3(dot(_7776, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7776, float3(_373._m14)) * _7654, float3(0.0)), float3(2.2000000476837158203125));
                            float _36644;
                            do
                            {
                                if (_4003._m1[_36182]._m2.x < 0.0)
                                {
                                    _36644 = 1.0;
                                    break;
                                }
                                float2 _7852 = float2(int2(_3109.get_width(), _3109.get_height()));
                                float2 _7859 = _4003._m1[_36182]._m2 / _7852;
                                float3 _7869 = _4838._m0 - _4003._m1[_36182]._m0.xyz;
                                float _7881 = ((_4003._m1[_36182]._m0.w * 3.0) * (length(_7869) / _4003._m1[_36182]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7903 = (_4838._m0 + ((_4838._m1 * _7881) * (1.0 - fast::max(dot(_4838._m1, fast::normalize(-_7869)), 0.0)))) - _4003._m1[_36182]._m0.xyz;
                                float _7909 = length(_7903) / _4003._m1[_36182]._m0.w;
                                float3 _8040 = abs(_7903);
                                float _8042 = _8040.x;
                                float _8044 = _8040.y;
                                bool _8045 = _8042 >= _8044;
                                bool _8053;
                                if (_8045)
                                {
                                    _8053 = _8042 >= _8040.z;
                                }
                                else
                                {
                                    _8053 = _8045;
                                }
                                int _36589;
                                if (_8053)
                                {
                                    _36589 = (_7903.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8079 = _8044 >= _8042;
                                    bool _8087;
                                    if (_8079)
                                    {
                                        _8087 = _8044 >= _8040.z;
                                    }
                                    else
                                    {
                                        _8087 = _8079;
                                    }
                                    int _36591;
                                    if (_8087)
                                    {
                                        _36591 = (_7903.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _36591 = (_7903.z > 0.0) ? 4 : 5;
                                    }
                                    _36589 = _36591;
                                }
                                float3 _36594;
                                float3 _36599;
                                if (_36589 == 0)
                                {
                                    _36599 = float3(0.0, -1.0, 0.0);
                                    _36594 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _36595;
                                    float3 _36600;
                                    if (_36589 == 1)
                                    {
                                        _36600 = float3(0.0, -1.0, 0.0);
                                        _36595 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _36596;
                                        float3 _36601;
                                        if (_36589 == 2)
                                        {
                                            _36601 = float3(0.0, 0.0, 1.0);
                                            _36596 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8151 = _36589 == 3;
                                            float3 _36597;
                                            if (_8151)
                                            {
                                                _36597 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _36597 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_36589 == 4));
                                            }
                                            _36601 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8151));
                                            _36596 = _36597;
                                        }
                                        _36600 = _36601;
                                        _36595 = _36596;
                                    }
                                    _36599 = _36600;
                                    _36594 = _36595;
                                }
                                float2 _7921 = float2(0.5) / _7852;
                                float2 _7924 = _7859 + _7921;
                                float2 _7930 = (_7859 + float2(0.03125)) - _7921;
                                float _7937 = _7654 * fast::clamp(1.0 - (_5095 * 0.00048828125), 0.0, 1.0);
                                int _36604;
                                if (_7937 > 0.300000011920928955078125)
                                {
                                    _36604 = 1;
                                }
                                else
                                {
                                    _36604 = (_7937 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7950 = max(1, (_373._m18 / _36604));
                                float _36606;
                                _36606 = 0.0;
                                float _8024;
                                for (int _36605 = 0; _36605 < _7950; _36606 = _8024, _36605++)
                                {
                                    float3 _7996 = _7903 + (((_36594 * ((_6071 * _3374[_36605].x) - (_6069 * _3374[_36605].y))) - (_36599 * ((_6069 * _3374[_36605].x) + (_6071 * _3374[_36605].y)))) * _7881);
                                    float3 _8168 = abs(_7996);
                                    float _8170 = _8168.x;
                                    float _8172 = _8168.y;
                                    bool _8173 = _8170 >= _8172;
                                    bool _8181;
                                    if (_8173)
                                    {
                                        _8181 = _8170 >= _8168.z;
                                    }
                                    else
                                    {
                                        _8181 = _8173;
                                    }
                                    float _36607;
                                    float _36612;
                                    float _36617;
                                    int _36622;
                                    if (_8181)
                                    {
                                        bool _8187 = _7996.x > 0.0;
                                        float _36608;
                                        if (_8187)
                                        {
                                            _36608 = -_7996.z;
                                        }
                                        else
                                        {
                                            _36608 = _7996.z;
                                        }
                                        _36622 = _8187 ? 0 : 1;
                                        _36617 = _8170;
                                        _36612 = -_7996.y;
                                        _36607 = _36608;
                                    }
                                    else
                                    {
                                        bool _8207 = _8172 >= _8170;
                                        bool _8215;
                                        if (_8207)
                                        {
                                            _8215 = _8172 >= _8168.z;
                                        }
                                        else
                                        {
                                            _8215 = _8207;
                                        }
                                        float _36609;
                                        float _36614;
                                        float _36619;
                                        int _36624;
                                        if (_8215)
                                        {
                                            bool _8221 = _7996.y > 0.0;
                                            float _36615;
                                            if (_8221)
                                            {
                                                _36615 = _7996.z;
                                            }
                                            else
                                            {
                                                _36615 = -_7996.z;
                                            }
                                            _36624 = _8221 ? 2 : 3;
                                            _36619 = _8172;
                                            _36614 = _36615;
                                            _36609 = _7996.x;
                                        }
                                        else
                                        {
                                            bool _8239 = _7996.z > 0.0;
                                            float _36611;
                                            if (_8239)
                                            {
                                                _36611 = _7996.x;
                                            }
                                            else
                                            {
                                                _36611 = -_7996.x;
                                            }
                                            _36624 = _8239 ? 4 : 5;
                                            _36619 = _8168.z;
                                            _36614 = -_7996.y;
                                            _36609 = _36611;
                                        }
                                        _36622 = _36624;
                                        _36617 = _36619;
                                        _36612 = _36614;
                                        _36607 = _36609;
                                    }
                                    float2 _8264 = (float2(_36607, _36612) / float2(2.0 * _36617)) + float2(0.5);
                                    _8264.y = 1.0 - _8264.y;
                                    float3 _8020 = float3(fast::clamp(_7859 + (_8264 * float2(0.03125)), _7924, _7930), _7909);
                                    float _36627;
                                    do
                                    {
                                        if (_36622 == 0)
                                        {
                                            _36627 = _3109.sample_compare(_3109Smplr, _8020.xy, _7909);
                                            break;
                                        }
                                        else
                                        {
                                            if (_36622 == 1)
                                            {
                                                _36627 = _3120.sample_compare(_3120Smplr, _8020.xy, _7909);
                                                break;
                                            }
                                            else
                                            {
                                                if (_36622 == 2)
                                                {
                                                    _36627 = _3131.sample_compare(_3131Smplr, _8020.xy, _7909);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_36622 == 3)
                                                    {
                                                        _36627 = _3142.sample_compare(_3142Smplr, _8020.xy, _7909);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_36622 == 4)
                                                        {
                                                            _36627 = _3153.sample_compare(_3153Smplr, _8020.xy, _7909);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _36627 = _3160.sample_compare(_3160Smplr, _8020.xy, _7909);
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
                                    _8024 = _36606 + _36627;
                                }
                                _36644 = _36606 / float(_7950);
                                break;
                            } while(false);
                            if (_36644 <= 0.0)
                            {
                                _36771 = _36194;
                                _36770 = _36191;
                                break;
                            }
                            bool _7716 = !_7679;
                            bool _7722;
                            if (_7716)
                            {
                                _7722 = _373._m19 != 0;
                            }
                            else
                            {
                                _7722 = _7716;
                            }
                            float _36757;
                            if (_7722)
                            {
                                float _36724;
                                do
                                {
                                    float3 _8358 = fast::normalize(float3(dot(_7668, _4838._m4), dot(_7668, _4838._m5), dot(_7668, _4838._m3)));
                                    float2 _8371 = ((_8358.xy / float2(fast::max(_8358.z, 0.100000001490116119384765625))) * _5678) * _5678;
                                    float _8377 = length(_8371) / exp2(_5100.y);
                                    float _8479 = fast::clamp((_8377 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8479 <= 0.0)
                                    {
                                        _36724 = 1.0;
                                        break;
                                    }
                                    float3 _8486 = float3(_35098, 1.0);
                                    float4 _8488 = _1050.sample(_1050Smplr, _8486.xy, uint(rint(_8486.z)), level(_5100.y));
                                    float _8489 = _8488.w;
                                    float _8390 = 1.0 - _8489;
                                    float _8393 = _8479 * _8390;
                                    float _8410 = fast::clamp(ceil(((_8377 * _8393) * 2.0) * _373._m21), 1.0, 16.0 * _373._m21);
                                    float3 _8427 = float3((_8371 * _8393) * (float2(1.0) / float2(int3(_1050.get_width(), _1050.get_height(), _1050.get_array_size()).xy)), _8390) / float3(_8410);
                                    float _36719;
                                    float3 _36722;
                                    _36722 = float3(_35098, _8489);
                                    _36719 = 0.0;
                                    int _36718 = 0;
                                    for (;;)
                                    {
                                        bool _8439 = _36718 < int(_8410);
                                        bool _8445;
                                        if (_8439)
                                        {
                                            _8445 = (_36719 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8445 = _8439;
                                        }
                                        if (_8445)
                                        {
                                            float3 _8449 = _36722 + _8427;
                                            float3 _8496 = float3(_8449.xy, 1.0);
                                            _36722 = _8449;
                                            _36719 = fast::max(_36719, _1050.sample(_1050Smplr, _8496.xy, uint(rint(_8496.z)), level(_5100.y)).w - _8449.z);
                                            _36718++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36724 = fast::clamp(1.0 - (_36719 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7729 = _36644 * _36724;
                                if (_7729 <= 0.0)
                                {
                                    _36771 = _36194;
                                    _36770 = _36191;
                                    break;
                                }
                                _36757 = _7729;
                            }
                            else
                            {
                                _36757 = _36644;
                            }
                            float3 _8514 = fast::normalize(_7668 + _5091);
                            float _8525 = 1.0 - fast::clamp(dot(_8514, _5091), 0.0, 1.0);
                            float _8528 = _8525 * _8525;
                            _36771 = _36194 + ((_7789 * _36586) * _36757);
                            _36770 = _36191 + (((_7789 * _36757) * (_31457.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6176, fast::max(_6178, _6180)), 0.0, 1.0)) - _31457.xyz) * ((_8528 * _8528) * _8525)))) * ((((_36177.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_8514, _36178)), _36177.w)) * _36586));
                            break;
                        } while(false);
                        _37209 = _36771;
                        _37208 = _36770;
                    }
                    else
                    {
                        _37209 = _36194;
                        _37208 = _36191;
                    }
                }
                float3 _36245;
                do
                {
                    float4 _8662 = _1462.sample(_1462Smplr, _4838._m7);
                    float3 _8670 = ((_8662.xyz * 2.0) - float3(1.0)) * _373._m15;
                    float _8588 = length(_8670);
                    if (_8588 == 0.0)
                    {
                        _36245 = _36194;
                        break;
                    }
                    float _8614 = _8588 * ((dot(_4838._m3, fast::normalize(float3x3(_373._m2[0].xyz, _373._m2[1].xyz, _373._m2[2].xyz) * _8670)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8614 == 0.0)
                    {
                        _36245 = _36194;
                        break;
                    }
                    float3 _8630 = (_4838._m0 * 0.0500000007450580596923828125) + float3(float(_373._m11) * 0.0005000000237487256526947021484375);
                    float3 _8685 = floor(_8630);
                    float3 _8688 = _8630 - _8685;
                    float3 _8696 = (_8688 * _8688) * (float3(3.0) - (_8688 * 2.0));
                    float3 _8770 = fract(_8685 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8779 = _8770 + float3(dot(_8770, _8770.yxz + float3(19.1900005340576171875)));
                    float _8781 = _8779.x;
                    float _8783 = _8779.y;
                    float _8786 = _8779.z;
                    float3 _8813 = fract((_8685 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8822 = _8813 + float3(dot(_8813, _8813.yxz + float3(19.1900005340576171875)));
                    float _8824 = _8822.x;
                    float _8826 = _8822.y;
                    float _8829 = _8822.z;
                    float _8710 = _8696.x;
                    float3 _8856 = fract((_8685 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8865 = _8856 + float3(dot(_8856, _8856.yxz + float3(19.1900005340576171875)));
                    float _8867 = _8865.x;
                    float _8869 = _8865.y;
                    float _8872 = _8865.z;
                    float3 _8899 = fract((_8685 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8908 = _8899 + float3(dot(_8899, _8899.yxz + float3(19.1900005340576171875)));
                    float _8910 = _8908.x;
                    float _8912 = _8908.y;
                    float _8915 = _8908.z;
                    float _8728 = _8696.z;
                    float3 _8942 = fract((_8685 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8951 = _8942 + float3(dot(_8942, _8942.yxz + float3(19.1900005340576171875)));
                    float _8953 = _8951.x;
                    float _8955 = _8951.y;
                    float _8958 = _8951.z;
                    float3 _8985 = fract((_8685 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8994 = _8985 + float3(dot(_8985, _8985.yxz + float3(19.1900005340576171875)));
                    float _8996 = _8994.x;
                    float _8998 = _8994.y;
                    float _9001 = _8994.z;
                    float3 _9028 = fract((_8685 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9037 = _9028 + float3(dot(_9028, _9028.yxz + float3(19.1900005340576171875)));
                    float _9039 = _9037.x;
                    float _9041 = _9037.y;
                    float _9044 = _9037.z;
                    float3 _9071 = fract((_8685 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9080 = _9071 + float3(dot(_9071, _9071.yxz + float3(19.1900005340576171875)));
                    float _9082 = _9080.x;
                    float _9084 = _9080.y;
                    float _9087 = _9080.z;
                    float _8765 = mix(mix(mix(dot(_8688, float3(-1.0) + (fract(float3((_8781 + _8783) * _8786, (_8781 + _8786) * _8783, (_8783 + _8786) * _8781)) * 2.0)), dot(_8688 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8824 + _8826) * _8829, (_8824 + _8829) * _8826, (_8826 + _8829) * _8824)) * 2.0)), _8710), mix(dot(_8688 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8867 + _8869) * _8872, (_8867 + _8872) * _8869, (_8869 + _8872) * _8867)) * 2.0)), dot(_8688 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8910 + _8912) * _8915, (_8910 + _8915) * _8912, (_8912 + _8915) * _8910)) * 2.0)), _8710), _8728), mix(mix(dot(_8688 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8953 + _8955) * _8958, (_8953 + _8958) * _8955, (_8955 + _8958) * _8953)) * 2.0)), dot(_8688 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8996 + _8998) * _9001, (_8996 + _9001) * _8998, (_8998 + _9001) * _8996)) * 2.0)), _8710), mix(dot(_8688 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_9039 + _9041) * _9044, (_9039 + _9044) * _9041, (_9041 + _9044) * _9039)) * 2.0)), dot(_8688 - float3(1.0), float3(-1.0) + (fract(float3((_9082 + _9084) * _9087, (_9082 + _9087) * _9084, (_9084 + _9087) * _9082)) * 2.0)), _8710), _8728), _8696.y);
                    _36245 = _36194 + fast::max(float3(0.0), ((_6500 + _36194) * _8614) * fast::clamp(powr(1.019999980926513671875 - abs(_8765), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9138 = (_1074._m7 & 112) != int(0u);
                bool _9142 = (_1074._m7 & 8) != int(0u);
                bool _9145 = _1074._m13 != 0;
                float _9284 = 1.0 - fast::clamp(_6055 * 0.001953125, 0.0, 1.0);
                float3 _36247;
                float3 _36248;
                _36248 = _36245;
                _36247 = _36191;
                float3 _37222;
                float3 _37223;
                float _37386;
                float _36461;
                for (int _36246 = 0; _36246 < _373._m27; _36461 = _37386, _36248 = _37223, _36247 = _37222, _36246++)
                {
                    float3 _9167 = fast::normalize(_373._m2 * float4(_373._m29[_36246]._m0.xyz, 0.0)).xyz;
                    float _9171 = dot(_9167, _36178);
                    float _36429;
                    if ((_9138 || _9142) || _9145)
                    {
                        _36429 = abs(_9171);
                    }
                    else
                    {
                        _36429 = fast::max(0.0, _9171);
                    }
                    if (_36429 <= 0.0)
                    {
                        _37386 = _36461;
                        _37223 = _36248;
                        _37222 = _36247;
                        continue;
                    }
                    float _36478;
                    if (_373._m29[_36246]._m5 > 0.0)
                    {
                        float _9328 = mix(1.0, _2553.sample(_2553Smplr, (((_4838._m0.xy + (_373._m41.xy * (_373._m41.z - _4838._m0.z))) - _373._m40.xy) * _373._m40.zw), level(0.0)).x, _373._m29[_36246]._m5 * fast::clamp(1.0 - ((_4838._m0.z - _373._m41.z) * _373._m41.w), 0.0, 1.0));
                        if (_9328 <= 0.0)
                        {
                            _37386 = _36461;
                            _37223 = _36248;
                            _37222 = _36247;
                            continue;
                        }
                        _36478 = _9328;
                    }
                    else
                    {
                        _36478 = 1.0;
                    }
                    float _36456;
                    do
                    {
                        if (_373._m29[_36246]._m3 == 0)
                        {
                            _36456 = 1.0;
                            break;
                        }
                        float2 _9380 = float2(1.0) / float2(int3(_2669.get_width(), _2669.get_height(), _2669.get_array_size()).xy);
                        bool _36448;
                        float _36457;
                        int _36432 = 0;
                        for (;;)
                        {
                            if (_36432 < _373._m29[_36246]._m3)
                            {
                                int _9463 = _36432 / 4;
                                int _9465 = spvSMod(_36432, 4);
                                float4 _9481 = _373._m29[_36246]._m7[_36432] * float4(_4838._m0 + (_6446 * _373._m29[_36246]._m2[_9463][_9465]), 1.0);
                                float _9484 = _9481.x * 0.5;
                                float _9485 = _9484 + 0.5;
                                float _9488 = _9481.y * 0.5;
                                float _9489 = 0.5 - _9488;
                                float _9491 = _9481.z;
                                float3 _9492 = float3(_9485, _9489, _9491);
                                float _9508 = _9380.x * 2.0;
                                float _9509 = fast::min(fast::min(_9485, _9489), fast::min(0.5 - _9484, _9488 + 0.5)) - _9508;
                                if ((isunordered(_9509, 0.0) || _9509 < 0.0))
                                {
                                    _36432++;
                                    continue;
                                }
                                float _9557 = float(_373._m29[_36246]._m4 + _36432);
                                int _36433;
                                float _36434;
                                _36434 = 0.0;
                                _36433 = -1;
                                float _36455;
                                for (; _36433 <= 1; _36434 = _36455, _36433++)
                                {
                                    _36455 = _36434;
                                    for (int _36453 = -1; _36453 <= 1; )
                                    {
                                        float4 _9584 = float4(_9492.xy + (float2(float(_36433), float(_36453)) * _9380), _9557, _9491);
                                        _36455 += _2669.sample_compare(_2669Smplr, _9584.xy, uint(rint(_9584.z)), _9491);
                                        _36453++;
                                        continue;
                                    }
                                }
                                float _9598 = _36434 * 0.111111111938953399658203125;
                                int _9529 = _36432 + 1;
                                bool _9535 = _373._m29[_36246]._m6 > 0.0;
                                float _36435;
                                if ((_9529 == _373._m29[_36246]._m3) && _9535)
                                {
                                    _36435 = mix(1.0, _9598, fast::clamp(_9509 / _373._m29[_36246]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _36435 = _9598;
                                }
                                float _9405 = _9509 * 10.0;
                                bool _9407 = _9405 < 1.0;
                                bool _9414;
                                if (_9407)
                                {
                                    _9414 = _9529 < _373._m29[_36246]._m3;
                                }
                                else
                                {
                                    _9414 = _9407;
                                }
                                float _36445;
                                if (_9414)
                                {
                                    float4 _9623 = _373._m29[_36246]._m7[_9529] * float4(_4838._m0 + (_6446 * _373._m29[_36246]._m2[_9529 / 4][spvSMod(_9529, 4)]), 1.0);
                                    float _9626 = _9623.x * 0.5;
                                    float _9627 = _9626 + 0.5;
                                    float _9630 = _9623.y * 0.5;
                                    float _9631 = 0.5 - _9630;
                                    float _9633 = _9623.z;
                                    float3 _9634 = float3(_9627, _9631, _9633);
                                    float _9651 = fast::min(fast::min(_9627, _9631), fast::min(0.5 - _9626, _9630 + 0.5)) - _9508;
                                    float _36446;
                                    if (_9651 >= 0.0)
                                    {
                                        float _9699 = float(_373._m29[_36246]._m4 + _9529);
                                        int _36440;
                                        float _36441;
                                        _36441 = 0.0;
                                        _36440 = -1;
                                        float _36452;
                                        for (; _36440 <= 1; _36441 = _36452, _36440++)
                                        {
                                            _36452 = _36441;
                                            for (int _36450 = -1; _36450 <= 1; )
                                            {
                                                float4 _9726 = float4(_9634.xy + (float2(float(_36440), float(_36450)) * _9380), _9699, _9633);
                                                _36452 += _2669.sample_compare(_2669Smplr, _9726.xy, uint(rint(_9726.z)), _9633);
                                                _36450++;
                                                continue;
                                            }
                                        }
                                        float _9740 = _36441 * 0.111111111938953399658203125;
                                        float _36442;
                                        if (((_36432 + 2) == _373._m29[_36246]._m3) && _9535)
                                        {
                                            _36442 = mix(1.0, _9740, fast::clamp(_9651 / _373._m29[_36246]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _36442 = _9740;
                                        }
                                        _36446 = mix(_36442, _36435, _9405);
                                    }
                                    else
                                    {
                                        float _36447;
                                        if (_9535)
                                        {
                                            _36447 = mix(1.0, _36435, _9405);
                                        }
                                        else
                                        {
                                            _36447 = _36435;
                                        }
                                        _36446 = _36447;
                                    }
                                    _36445 = _36446;
                                }
                                else
                                {
                                    _36445 = _36435;
                                }
                                _36457 = _36445;
                                _36448 = true;
                                break;
                            }
                            else
                            {
                                _36457 = _36461;
                                _36448 = false;
                                break;
                            }
                        }
                        if (_36448)
                        {
                            _36456 = _36457;
                            break;
                        }
                        _36456 = 1.0;
                        break;
                    } while(false);
                    float _9213 = _36478 * _36456;
                    if (_9213 <= 0.0)
                    {
                        _37386 = _36456;
                        _37223 = _36248;
                        _37222 = _36247;
                        continue;
                    }
                    bool _9219 = !_9145;
                    bool _9225;
                    if (_9219)
                    {
                        _9225 = _373._m19 != 0;
                    }
                    else
                    {
                        _9225 = _9219;
                    }
                    bool _9231;
                    if (_9225)
                    {
                        _9231 = _5678 != 0.0;
                    }
                    else
                    {
                        _9231 = _9225;
                    }
                    float _36576;
                    if (_9231 && (_9284 > 0.0))
                    {
                        float _36531;
                        do
                        {
                            float3 _9778 = fast::normalize(float3(dot(_9167, _4838._m4), dot(_9167, _4838._m5), dot(_9167, _4838._m3)));
                            float2 _9791 = ((_9778.xy / float2(fast::max(_9778.z, 0.100000001490116119384765625))) * _5678) * _5678;
                            float _9797 = length(_9791) / exp2(_5100.y);
                            float _9899 = fast::clamp((_9797 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9899 <= 0.0)
                            {
                                _36531 = 1.0;
                                break;
                            }
                            float3 _9906 = float3(_35098, 1.0);
                            float4 _9908 = _1050.sample(_1050Smplr, _9906.xy, uint(rint(_9906.z)), level(_5100.y));
                            float _9909 = _9908.w;
                            float _9810 = 1.0 - _9909;
                            float _9813 = _9899 * _9810;
                            float _9830 = fast::clamp(ceil(((_9797 * _9813) * 2.0) * _373._m21), 1.0, 16.0 * _373._m21);
                            float3 _9847 = float3((_9791 * _9813) * (float2(1.0) / float2(int3(_1050.get_width(), _1050.get_height(), _1050.get_array_size()).xy)), _9810) / float3(_9830);
                            float _36526;
                            float3 _36529;
                            _36529 = float3(_35098, _9909);
                            _36526 = 0.0;
                            int _36525 = 0;
                            for (;;)
                            {
                                bool _9859 = _36525 < int(_9830);
                                bool _9865;
                                if (_9859)
                                {
                                    _9865 = (_36526 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9865 = _9859;
                                }
                                if (_9865)
                                {
                                    float3 _9869 = _36529 + _9847;
                                    float3 _9916 = float3(_9869.xy, 1.0);
                                    _36529 = _9869;
                                    _36526 = fast::max(_36526, _1050.sample(_1050Smplr, _9916.xy, uint(rint(_9916.z)), level(_5100.y)).w - _9869.z);
                                    _36525++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _36531 = fast::clamp(1.0 - (_36526 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9243 = _9213 * mix(1.0, _36531, _9284);
                        if (_9243 <= 0.0)
                        {
                            _37386 = _36456;
                            _37223 = _36248;
                            _37222 = _36247;
                            continue;
                        }
                        _36576 = _9243;
                    }
                    else
                    {
                        _36576 = _9213;
                    }
                    float3 _9939 = (_373._m29[_36246]._m1.xyz * _373._m29[_36246]._m1.w) * _373._m13;
                    float3 _9952 = powr(fast::max(mix(float3(dot(_9939, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9939, float3(_373._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _9967 = fast::normalize(_9167 + _5091);
                    float _9978 = 1.0 - fast::clamp(dot(_9967, _5091), 0.0, 1.0);
                    float _9981 = _9978 * _9978;
                    _37386 = _36456;
                    _37223 = _36248 + ((_9952 * _36429) * _36576);
                    _37222 = _36247 + (((_9952 * _36576) * (_31457.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6176, fast::max(_6178, _6180)), 0.0, 1.0)) - _31457.xyz) * ((_9981 * _9981) * _9978)))) * ((((_36177.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_9967, _36178)), _36177.w)) * _36429));
                }
                _36274 = _36178;
                _36270 = _31457;
                _36255 = _36247;
                _36250 = _36248;
                _36249 = _6500;
            }
            else
            {
                _36274 = _35050;
                _36270 = _35060;
                _36255 = float3(0.0);
                _36250 = float3(0.0);
                _36249 = float3(0.0);
            }
            float3 _36264;
            float3 _36265;
            float3 _36266;
            if (_6057 > 0.0)
            {
                float3 _6095 = float3(_6057);
                bool _10047;
                if (_5030)
                {
                    _10047 = (_1074._m7 & 120) == 0;
                }
                else
                {
                    _10047 = _5030;
                }
                float3 _10050 = fast::normalize(_4838._m1);
                float3 _36252;
                _36252 = float3(0.0);
                float3 _37224;
                for (int _36251 = 0; _36251 < _373._m27; _36252 = _37224, _36251++)
                {
                    float _10063 = dot(_373._m29[_36251]._m0.xyz, _10050);
                    float _36407;
                    if (_10047)
                    {
                        _36407 = fast::max(0.0, _10063);
                    }
                    else
                    {
                        _36407 = abs(_10063);
                    }
                    if (_36407 <= 0.0)
                    {
                        _37224 = _36252;
                        continue;
                    }
                    float _36409;
                    if (_373._m29[_36251]._m5 > 0.0)
                    {
                        _36409 = mix(1.0, _2553.sample(_2553Smplr, (((_4838._m0.xy + (_373._m41.xy * (_373._m41.z - _4838._m0.z))) - _373._m40.xy) * _373._m40.zw), level(0.0)).x, _373._m29[_36251]._m5 * fast::clamp(1.0 - ((_4838._m0.z - _373._m41.z) * _373._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _36409 = 1.0;
                    }
                    float _36422;
                    if (_36409 > 0.0)
                    {
                        float _36412;
                        do
                        {
                            int _10179 = _373._m29[_36251]._m3 - 1;
                            if (_10179 < 0)
                            {
                                _36412 = 1.0;
                                break;
                            }
                            float4 _10260 = _373._m29[_36251]._m7[_10179] * float4(_4838._m0 + (_10050 * _373._m29[_36251]._m2[_10179 / 4][spvSMod(_10179, 4)]), 1.0);
                            float _10263 = _10260.x * 0.5;
                            float _10264 = _10263 + 0.5;
                            float _10267 = _10260.y * 0.5;
                            float _10268 = 0.5 - _10267;
                            float _10270 = _10260.z;
                            float _10288 = fast::min(fast::min(_10264, _10268), fast::min(0.5 - _10263, _10267 + 0.5)) - ((float2(1.0) / float2(int3(_2669.get_width(), _2669.get_height(), _2669.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10288, 0.0) || _10288 < 0.0))
                            {
                                _36412 = 1.0;
                                break;
                            }
                            float4 _10215 = float4(_10264, _10268, float(_373._m29[_36251]._m4 + _10179), _10270);
                            float _10217 = _2669.sample_compare(_2669Smplr, _10215.xy, uint(rint(_10215.z)), _10270);
                            float _36411;
                            if (_373._m29[_36251]._m6 > 0.0)
                            {
                                _36411 = mix(1.0, _10217, fast::clamp(_10288 / _373._m29[_36251]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _36411 = _10217;
                            }
                            _36412 = _36411;
                            break;
                        } while(false);
                        _36422 = _36409 * _36412;
                    }
                    else
                    {
                        _36422 = _36409;
                    }
                    float3 _10310 = (_373._m29[_36251]._m1.xyz * _373._m29[_36251]._m1.w) * _373._m13;
                    _37224 = _36252 + ((powr(fast::max(mix(float3(dot(_10310, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10310, float3(_373._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _36407) * _36422);
                }
                _36266 = mix(_36249, _4838._m9, _6095);
                _36265 = mix(_36250, _4838._m10 + _36252, _6095);
                _36264 = _36255 * (1.0 - _6057);
            }
            else
            {
                _36266 = _36249;
                _36265 = _36250;
                _36264 = _36255;
            }
            float3 _5156 = _36266 + _36265;
            float4 _5158 = out.m_4870;
            float3 _10344 = powr(fast::max((powr(fast::max(_5158.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5156) + _36264, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_4870.x = _10344.x;
            out.m_4870.y = _10344.y;
            out.m_4870.z = _10344.z;
            if ((_1074._m7 & 65536) != int(0u))
            {
                float4 _10349 = _1477.sample(_1477Smplr, _4838._m7);
                float3 _36317;
                do
                {
                    float _10379 = 1.0 - _6057;
                    if (_10379 <= 0.0)
                    {
                        _36317 = out.m_4870.xyz;
                        break;
                    }
                    float3 _10390 = float3(_35098, 2.0);
                    float4 _10391 = _1050.sample(_1050Smplr, _10390.xy, uint(rint(_10390.z)));
                    float3x3 _10403 = transpose(float3x3(_373._m2[0].xyz, _373._m2[1].xyz, _373._m2[2].xyz));
                    float3 _10410 = _10403 * reflect(-_5091, _36274);
                    float _10490 = _10410.z;
                    float _10516 = fast::max(dot(_10410, _373._m31.xyz), 0.0);
                    float _10520 = 1.0 - abs(_10490);
                    float _36314;
                    do
                    {
                        if (_373._m7.z <= 0.0)
                        {
                            _36314 = 0.0;
                            break;
                        }
                        float3 _10575 = fast::normalize(_10410);
                        float _10577 = _10575.z;
                        float _36313;
                        if (_10577 > 0.0)
                        {
                            float3 _10641 = -(_10403 * _373._m2[3].xyz);
                            float _10581 = _10641.z;
                            _36313 = fast::clamp((fast::max(_373._m35 - _10581, 0.0) + (_373._m37 * exp((-fast::max(fast::max(_10581, _373._m35) - _373._m35, 0.0)) / _373._m37))) / (_10577 * _373._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _36313 = 1.0;
                        }
                        _36314 = ((_373._m6.w * _373._m34) * (1.0 - smoothstep(0.0, _373._m7.z, _10577))) * mix(_36313, 1.0, _373._m36);
                        break;
                    } while(false);
                    float3 _36316;
                    _36316 = float3(0.0);
                    for (int _36315 = 0; _36315 < _373._m27; )
                    {
                        float3 _10705 = (_373._m29[_36315]._m1.xyz * _373._m29[_36315]._m1.w) * _373._m13;
                        _36316 += (powr(fast::max(mix(float3(dot(_10705, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10705, float3(_373._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_373._m29[_36315]._m0.z, 0.0));
                        _36315++;
                        continue;
                    }
                    float3 _10427 = mix(_36316 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_945.sample(_945Smplr, float3(-_10410.x, _10410.y, _10490), level(fast::clamp(7.0 - log2(_36270.w + 1.0), 0.0, 6.0))).xyz * _373._m30.xyz) + (_373._m33.xyz * ((((((_10516 * _10516) * _10516) * _10516) * _10520) * _10520) + (0.5 * powr(_10516, 64.0)))), _373._m6.xyz, float3(fast::max(_36314, _373._m6.w * _373._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _10490)));
                    float _10440 = 1.0 - fast::clamp(dot(_36274, _5091), 0.0, 1.0);
                    float _10443 = _10440 * _10440;
                    _36317 = powr(fast::max(powr(fast::max(out.m_4870.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_36270.xyz + ((float3(1.0) - _36270.xyz) * ((_10443 * _10443) * _10440))) * mix(float3(dot(_10427, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10427, float3(0.1500000059604644775390625))) * powr(_10391.w, 4.0)) * (1.0 - (_10349.x * _373._m16))) * _10379), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_4870.x = _36317.x;
                out.m_4870.y = _36317.y;
                out.m_4870.z = _36317.z;
            }
            float _10736 = _373._m6.w * _373._m34;
            float3 _10810 = transpose(float3x3(_373._m2[0].xyz, _373._m2[1].xyz, _373._m2[2].xyz)) * _373._m2[3].xyz;
            float3 _10811 = -_10810;
            float _10763 = _10811.z;
            float _10767 = fast::min(_10763, _4838._m0.z);
            float _10771 = fast::max(_10763, _4838._m0.z);
            float _10774 = _10771 - _10767;
            float _36323;
            if (_10774 > 1.0)
            {
                _36323 = ((fast::min(_10771, _373._m35) - fast::min(_10767, _373._m35)) + (_373._m37 * (exp((-fast::max(fast::max(_10767, _373._m35) - _373._m35, 0.0)) / _373._m37) - exp((-fast::max(fast::max(_10771, _373._m35) - _373._m35, 0.0)) / _373._m37)))) / _10774;
            }
            else
            {
                _36323 = exp((-fast::max((0.5 * (_10767 + _10771)) - _373._m35, 0.0)) / _373._m37);
            }
            float _10750 = _10736 * smoothstep(_373._m7.x, fast::max(_373._m7.y, _373._m7.x + 1.0), _5095 * mix(_36323, 1.0, _373._m36));
            float4 _5203 = out.m_4870;
            float3 _5209 = float3(_10750);
            float3 _5210 = mix(_5203.xyz, _373._m6.xyz, _5209);
            out.m_4870.x = _5210.x;
            out.m_4870.y = _5210.y;
            out.m_4870.z = _5210.z;
            float _36328;
            do
            {
                if (_373._m6.w <= 0.0)
                {
                    _36328 = 0.0;
                    break;
                }
                float _36324;
                do
                {
                    if (_373._m28.y <= 0.0)
                    {
                        _36324 = 0.0;
                        break;
                    }
                    _36324 = smoothstep(_373._m28.x, fast::max(_373._m28.y, _373._m28.x + 1.0), distance(_10811, _4838._m0));
                    break;
                } while(false);
                float _36327;
                do
                {
                    if (_373._m7.w <= 0.0)
                    {
                        _36327 = 0.0;
                        break;
                    }
                    float _36326;
                    _36326 = 0.0;
                    for (int _36325 = 0; _36325 < 16; )
                    {
                        float2 _10978 = mix(_10811.xy, _4838._m0.xy, float2((float(_36325) + 0.5) * 0.0625));
                        float2 _10989 = fast::min(_10978 - _373._m8.xy, _373._m8.zw - _10978);
                        _36326 += (1.0 - smoothstep(0.0, _373._m7.w, fast::min(_10989.x, _10989.y)));
                        _36325++;
                        continue;
                    }
                    _36327 = 1.0 - exp(-(((_36326 * 0.375) * distance(_10811.xy, _4838._m0.xy)) / _373._m7.w));
                    break;
                } while(false);
                _36328 = _373._m6.w * fast::max(_36324, _36327);
                break;
            } while(false);
            bool _5223 = _36328 > 0.0;
            if (_5223)
            {
                float4 _5226 = out.m_4870;
                float3 _11029 = fast::normalize(_4838._m0 + _10810);
                float4 _11063 = _945.sample(_945Smplr, float3(-_11029.x, _11029.yz));
                float _11086 = fast::max(dot(_11029, _373._m31.xyz), 0.0);
                float _11090 = 1.0 - abs(_11029.z);
                float _36330;
                do
                {
                    if (_373._m7.z <= 0.0)
                    {
                        _36330 = 0.0;
                        break;
                    }
                    float3 _11145 = fast::normalize(_11029);
                    float _11147 = _11145.z;
                    float _36329;
                    if (_11147 > 0.0)
                    {
                        _36329 = fast::clamp((fast::max(_373._m35 - _10763, 0.0) + (_373._m37 * exp((-fast::max(fast::max(_10763, _373._m35) - _373._m35, 0.0)) / _373._m37))) / (_11147 * _373._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _36329 = 1.0;
                    }
                    _36330 = (_10736 * (1.0 - smoothstep(0.0, _373._m7.z, _11147))) * mix(_36329, 1.0, _373._m36);
                    break;
                } while(false);
                float3 _5234 = mix(_5226.xyz, mix((_11063.xyz * _373._m30.xyz) + (_373._m33.xyz * ((((((_11086 * _11086) * _11086) * _11086) * _11090) * _11090) + (0.5 * powr(_11086, 64.0)))), _373._m6.xyz, float3(fast::max(_36330, _373._m6.w * _373._m30.w))), float3(_36328));
                out.m_4870.x = _5234.x;
                out.m_4870.y = _5234.y;
                out.m_4870.z = _5234.z;
            }
            if (_1074._m30 != 0)
            {
                do
                {
                    float _11246 = (1.0 - _10750) * (1.0 - _36328);
                    for (int _36331 = 0; _36331 < 2; _36331++)
                    {
                        if ((_1074._m30 & (1 << _36331)) == 0)
                        {
                            continue;
                        }
                        float4 _11269 = _4835.sample(_4835Smplr, (_4838._m6 * _1074._m31[_36331].xy));
                        float _36404;
                        if (_1074._m31[_36331].w > 0.0)
                        {
                            _36404 = 1.0 - smoothstep(_1074._m31[_36331].z, _1074._m31[_36331].w, _5095);
                        }
                        else
                        {
                            _36404 = 1.0;
                        }
                        float4 _11295 = out.m_4870;
                        float3 _11297 = _11295.xyz * (float3(1.0) - ((_11269.xyz * _4838._m8.xyz) * (_11246 * _36404)));
                        out.m_4870.x = _11297.x;
                        out.m_4870.y = _11297.y;
                        out.m_4870.z = _11297.z;
                    }
                    if ((_1074._m30 & 4) == 0)
                    {
                        break;
                    }
                    bool _11316 = _1074._m24 > 0.0;
                    bool _11324;
                    if (_11316)
                    {
                        _11324 = _5095 >= _1074._m24;
                    }
                    else
                    {
                        _11324 = _11316;
                    }
                    if (_11324)
                    {
                        break;
                    }
                    float2 _11519 = float2(_4838._m0.x - _1074._m27, _1074._m28 - _4838._m0.y) * _1074._m29;
                    float2 _11523 = fast::clamp(_11519, float2(0.0), float2(1.0));
                    float4 _11526 = _1202.sample(_1202Smplr, _11523);
                    float2 _11528 = _4838._m0.xy * 1.7000000476837158203125;
                    float2 _12077 = fract(_11528);
                    int2 _12080 = int2(floor(_11528));
                    float2 _12088 = (_12077 * _12077) * (float2(3.0) - (_12077 * 2.0));
                    uint2 _12133 = (uint2(_12080) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12135 = _12133.y;
                    uint _12139 = _12133.x + (_12135 * 1664525u);
                    uint2 _37651 = uint2(_12139, _12135 + (_12139 * 1664525u));
                    uint2 _12152 = _37651 ^ (_37651 >> uint2(16u));
                    uint _12154 = _12152.y;
                    uint _12158 = _12152.x + (_12154 * 1664525u);
                    uint2 _37652 = uint2(_12158, _12154 + (_12158 * 1664525u));
                    uint2 _12171 = _37652 ^ (_37652 >> uint2(16u));
                    uint2 _12185 = (uint2(_12080 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12187 = _12185.y;
                    uint _12191 = _12185.x + (_12187 * 1664525u);
                    uint2 _37653 = uint2(_12191, _12187 + (_12191 * 1664525u));
                    uint2 _12204 = _37653 ^ (_37653 >> uint2(16u));
                    uint _12206 = _12204.y;
                    uint _12210 = _12204.x + (_12206 * 1664525u);
                    uint2 _37654 = uint2(_12210, _12206 + (_12210 * 1664525u));
                    uint2 _12223 = _37654 ^ (_37654 >> uint2(16u));
                    uint2 _12237 = (uint2(_12080 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12239 = _12237.y;
                    uint _12243 = _12237.x + (_12239 * 1664525u);
                    uint2 _37655 = uint2(_12243, _12239 + (_12243 * 1664525u));
                    uint2 _12256 = _37655 ^ (_37655 >> uint2(16u));
                    uint _12258 = _12256.y;
                    uint _12262 = _12256.x + (_12258 * 1664525u);
                    uint2 _37656 = uint2(_12262, _12258 + (_12262 * 1664525u));
                    uint2 _12275 = _37656 ^ (_37656 >> uint2(16u));
                    uint2 _12289 = (uint2(_12080 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12291 = _12289.y;
                    uint _12295 = _12289.x + (_12291 * 1664525u);
                    uint2 _37657 = uint2(_12295, _12291 + (_12295 * 1664525u));
                    uint2 _12308 = _37657 ^ (_37657 >> uint2(16u));
                    uint _12310 = _12308.y;
                    uint _12314 = _12308.x + (_12310 * 1664525u);
                    uint2 _37658 = uint2(_12314, _12310 + (_12314 * 1664525u));
                    uint2 _12327 = _37658 ^ (_37658 >> uint2(16u));
                    float _12115 = _12088.x;
                    float2 _11535 = (_4838._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _12347 = fract(_11535);
                    int2 _12350 = int2(floor(_11535));
                    float2 _12358 = (_12347 * _12347) * (float2(3.0) - (_12347 * 2.0));
                    uint2 _12403 = (uint2(_12350) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12405 = _12403.y;
                    uint _12409 = _12403.x + (_12405 * 1664525u);
                    uint2 _37659 = uint2(_12409, _12405 + (_12409 * 1664525u));
                    uint2 _12422 = _37659 ^ (_37659 >> uint2(16u));
                    uint _12424 = _12422.y;
                    uint _12428 = _12422.x + (_12424 * 1664525u);
                    uint2 _37660 = uint2(_12428, _12424 + (_12428 * 1664525u));
                    uint2 _12441 = _37660 ^ (_37660 >> uint2(16u));
                    uint2 _12455 = (uint2(_12350 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12457 = _12455.y;
                    uint _12461 = _12455.x + (_12457 * 1664525u);
                    uint2 _37661 = uint2(_12461, _12457 + (_12461 * 1664525u));
                    uint2 _12474 = _37661 ^ (_37661 >> uint2(16u));
                    uint _12476 = _12474.y;
                    uint _12480 = _12474.x + (_12476 * 1664525u);
                    uint2 _37662 = uint2(_12480, _12476 + (_12480 * 1664525u));
                    uint2 _12493 = _37662 ^ (_37662 >> uint2(16u));
                    uint2 _12507 = (uint2(_12350 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12509 = _12507.y;
                    uint _12513 = _12507.x + (_12509 * 1664525u);
                    uint2 _37663 = uint2(_12513, _12509 + (_12513 * 1664525u));
                    uint2 _12526 = _37663 ^ (_37663 >> uint2(16u));
                    uint _12528 = _12526.y;
                    uint _12532 = _12526.x + (_12528 * 1664525u);
                    uint2 _37664 = uint2(_12532, _12528 + (_12532 * 1664525u));
                    uint2 _12545 = _37664 ^ (_37664 >> uint2(16u));
                    uint2 _12559 = (uint2(_12350 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12561 = _12559.y;
                    uint _12565 = _12559.x + (_12561 * 1664525u);
                    uint2 _37665 = uint2(_12565, _12561 + (_12565 * 1664525u));
                    uint2 _12578 = _37665 ^ (_37665 >> uint2(16u));
                    uint _12580 = _12578.y;
                    uint _12584 = _12578.x + (_12580 * 1664525u);
                    uint2 _37666 = uint2(_12584, _12580 + (_12584 * 1664525u));
                    uint2 _12597 = _37666 ^ (_37666 >> uint2(16u));
                    float _12385 = _12358.x;
                    float _11544 = ((_11526.z * 255.0) - 128.0) * 0.25;
                    float _11547 = _11544 + (((mix(mix(float((_12171.x ^ _12171.y) >> 8u) * 5.9604644775390625e-08, float((_12223.x ^ _12223.y) >> 8u) * 5.9604644775390625e-08, _12115), mix(float((_12275.x ^ _12275.y) >> 8u) * 5.9604644775390625e-08, float((_12327.x ^ _12327.y) >> 8u) * 5.9604644775390625e-08, _12115), _12088.y) - 0.5) * 0.5) + ((mix(mix(float((_12441.x ^ _12441.y) >> 8u) * 5.9604644775390625e-08, float((_12493.x ^ _12493.y) >> 8u) * 5.9604644775390625e-08, _12385), mix(float((_12545.x ^ _12545.y) >> 8u) * 5.9604644775390625e-08, float((_12597.x ^ _12597.y) >> 8u) * 5.9604644775390625e-08, _12385), _12358.y) - 0.5) * 0.89999997615814208984375));
                    float _11550 = fast::max(fwidth(_11547), 0.0199999995529651641845703125);
                    float _11554 = _11526.x * 15.9375;
                    float _11559 = smoothstep(-_11550, _11550, _11547);
                    float2 _11563 = (_4838._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _12617 = fract(_11563);
                    int2 _12620 = int2(floor(_11563));
                    float2 _12628 = (_12617 * _12617) * (float2(3.0) - (_12617 * 2.0));
                    uint2 _12673 = (uint2(_12620) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12675 = _12673.y;
                    uint _12679 = _12673.x + (_12675 * 1664525u);
                    uint2 _37667 = uint2(_12679, _12675 + (_12679 * 1664525u));
                    uint2 _12692 = _37667 ^ (_37667 >> uint2(16u));
                    uint _12694 = _12692.y;
                    uint _12698 = _12692.x + (_12694 * 1664525u);
                    uint2 _37668 = uint2(_12698, _12694 + (_12698 * 1664525u));
                    uint2 _12711 = _37668 ^ (_37668 >> uint2(16u));
                    uint2 _12725 = (uint2(_12620 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12727 = _12725.y;
                    uint _12731 = _12725.x + (_12727 * 1664525u);
                    uint2 _37669 = uint2(_12731, _12727 + (_12731 * 1664525u));
                    uint2 _12744 = _37669 ^ (_37669 >> uint2(16u));
                    uint _12746 = _12744.y;
                    uint _12750 = _12744.x + (_12746 * 1664525u);
                    uint2 _37670 = uint2(_12750, _12746 + (_12750 * 1664525u));
                    uint2 _12763 = _37670 ^ (_37670 >> uint2(16u));
                    uint2 _12777 = (uint2(_12620 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12779 = _12777.y;
                    uint _12783 = _12777.x + (_12779 * 1664525u);
                    uint2 _37671 = uint2(_12783, _12779 + (_12783 * 1664525u));
                    uint2 _12796 = _37671 ^ (_37671 >> uint2(16u));
                    uint _12798 = _12796.y;
                    uint _12802 = _12796.x + (_12798 * 1664525u);
                    uint2 _37672 = uint2(_12802, _12798 + (_12802 * 1664525u));
                    uint2 _12815 = _37672 ^ (_37672 >> uint2(16u));
                    uint2 _12829 = (uint2(_12620 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12831 = _12829.y;
                    uint _12835 = _12829.x + (_12831 * 1664525u);
                    uint2 _37673 = uint2(_12835, _12831 + (_12835 * 1664525u));
                    uint2 _12848 = _37673 ^ (_37673 >> uint2(16u));
                    uint _12850 = _12848.y;
                    uint _12854 = _12848.x + (_12850 * 1664525u);
                    uint2 _37674 = uint2(_12854, _12850 + (_12854 * 1664525u));
                    uint2 _12867 = _37674 ^ (_37674 >> uint2(16u));
                    float _12655 = _12628.x;
                    float _12664 = mix(mix(float((_12711.x ^ _12711.y) >> 8u) * 5.9604644775390625e-08, float((_12763.x ^ _12763.y) >> 8u) * 5.9604644775390625e-08, _12655), mix(float((_12815.x ^ _12815.y) >> 8u) * 5.9604644775390625e-08, float((_12867.x ^ _12867.y) >> 8u) * 5.9604644775390625e-08, _12655), _12628.y);
                    float2 _11579 = (_4838._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _12887 = fract(_11579);
                    int2 _12890 = int2(floor(_11579));
                    float2 _12898 = (_12887 * _12887) * (float2(3.0) - (_12887 * 2.0));
                    uint2 _12943 = (uint2(_12890) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12945 = _12943.y;
                    uint _12949 = _12943.x + (_12945 * 1664525u);
                    uint2 _37675 = uint2(_12949, _12945 + (_12949 * 1664525u));
                    uint2 _12962 = _37675 ^ (_37675 >> uint2(16u));
                    uint _12964 = _12962.y;
                    uint _12968 = _12962.x + (_12964 * 1664525u);
                    uint2 _37676 = uint2(_12968, _12964 + (_12968 * 1664525u));
                    uint2 _12981 = _37676 ^ (_37676 >> uint2(16u));
                    uint2 _12995 = (uint2(_12890 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12997 = _12995.y;
                    uint _13001 = _12995.x + (_12997 * 1664525u);
                    uint2 _37677 = uint2(_13001, _12997 + (_13001 * 1664525u));
                    uint2 _13014 = _37677 ^ (_37677 >> uint2(16u));
                    uint _13016 = _13014.y;
                    uint _13020 = _13014.x + (_13016 * 1664525u);
                    uint2 _37678 = uint2(_13020, _13016 + (_13020 * 1664525u));
                    uint2 _13033 = _37678 ^ (_37678 >> uint2(16u));
                    uint2 _13047 = (uint2(_12890 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13049 = _13047.y;
                    uint _13053 = _13047.x + (_13049 * 1664525u);
                    uint2 _37679 = uint2(_13053, _13049 + (_13053 * 1664525u));
                    uint2 _13066 = _37679 ^ (_37679 >> uint2(16u));
                    uint _13068 = _13066.y;
                    uint _13072 = _13066.x + (_13068 * 1664525u);
                    uint2 _37680 = uint2(_13072, _13068 + (_13072 * 1664525u));
                    uint2 _13085 = _37680 ^ (_37680 >> uint2(16u));
                    uint2 _13099 = (uint2(_12890 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13101 = _13099.y;
                    uint _13105 = _13099.x + (_13101 * 1664525u);
                    uint2 _37681 = uint2(_13105, _13101 + (_13105 * 1664525u));
                    uint2 _13118 = _37681 ^ (_37681 >> uint2(16u));
                    uint _13120 = _13118.y;
                    uint _13124 = _13118.x + (_13120 * 1664525u);
                    uint2 _37682 = uint2(_13124, _13120 + (_13124 * 1664525u));
                    uint2 _13137 = _37682 ^ (_37682 >> uint2(16u));
                    float _12925 = _12898.x;
                    float _11583 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _12664), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _12664), _11547) * (1.0 - _11559)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_12981.x ^ _12981.y) >> 8u) * 5.9604644775390625e-08, float((_13033.x ^ _13033.y) >> 8u) * 5.9604644775390625e-08, _12925), mix(float((_13085.x ^ _13085.y) >> 8u) * 5.9604644775390625e-08, float((_13137.x ^ _13137.y) >> 8u) * 5.9604644775390625e-08, _12925), _12898.y)));
                    float2 _11585 = _4838._m0.xy * 0.23299999535083770751953125;
                    float2 _13152 = dfdx(_11585);
                    float2 _13154 = dfdy(_11585);
                    float _13159 = float(int2(_1198.get_width(), _1198.get_height()).x);
                    float _13173 = (0.5 * exp2(log2(fast::max(fast::max(length(_13152), length(_13154)) * _13159, 1.0)))) / _13159;
                    float2 _13181 = fast::clamp(fract(_11585), float2(_13173), float2(1.0 - _13173));
                    float3 _13196 = _1198.sample(_1198Smplr, float2(_13181.x, _13181.y * 0.5), gradient2d(_13152 * float2(1.0, 0.5), _13154 * float2(1.0, 0.5))).xyz;
                    float2 _11595 = (float2(_4838._m0.y, -_4838._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _13206 = dfdx(_11595);
                    float2 _13208 = dfdy(_11595);
                    float _13213 = float(int2(_1198.get_width(), _1198.get_height()).x);
                    float _13227 = (0.5 * exp2(log2(fast::max(fast::max(length(_13206), length(_13208)) * _13213, 1.0)))) / _13213;
                    float2 _13235 = fast::clamp(fract(_11595), float2(_13227), float2(1.0 - _13227));
                    float2 _11609 = float2(1.0) / float2(int2(_1202.get_width(), _1202.get_height()));
                    float2 _11614 = float2(_11609.x, 0.0);
                    float2 _11631 = float2(0.0, _11609.y);
                    float _11649 = floor((_11526.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _11670 = (_4838._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _13265 = fract(_11670);
                    int2 _13268 = int2(floor(_11670));
                    float2 _13276 = (_13265 * _13265) * (float2(3.0) - (_13265 * 2.0));
                    uint2 _13321 = (uint2(_13268) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13323 = _13321.y;
                    uint _13327 = _13321.x + (_13323 * 1664525u);
                    uint2 _37683 = uint2(_13327, _13323 + (_13327 * 1664525u));
                    uint2 _13340 = _37683 ^ (_37683 >> uint2(16u));
                    uint _13342 = _13340.y;
                    uint _13346 = _13340.x + (_13342 * 1664525u);
                    uint2 _37684 = uint2(_13346, _13342 + (_13346 * 1664525u));
                    uint2 _13359 = _37684 ^ (_37684 >> uint2(16u));
                    uint2 _13373 = (uint2(_13268 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13375 = _13373.y;
                    uint _13379 = _13373.x + (_13375 * 1664525u);
                    uint2 _37685 = uint2(_13379, _13375 + (_13379 * 1664525u));
                    uint2 _13392 = _37685 ^ (_37685 >> uint2(16u));
                    uint _13394 = _13392.y;
                    uint _13398 = _13392.x + (_13394 * 1664525u);
                    uint2 _37686 = uint2(_13398, _13394 + (_13398 * 1664525u));
                    uint2 _13411 = _37686 ^ (_37686 >> uint2(16u));
                    uint2 _13425 = (uint2(_13268 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13427 = _13425.y;
                    uint _13431 = _13425.x + (_13427 * 1664525u);
                    uint2 _37687 = uint2(_13431, _13427 + (_13431 * 1664525u));
                    uint2 _13444 = _37687 ^ (_37687 >> uint2(16u));
                    uint _13446 = _13444.y;
                    uint _13450 = _13444.x + (_13446 * 1664525u);
                    uint2 _37688 = uint2(_13450, _13446 + (_13450 * 1664525u));
                    uint2 _13463 = _37688 ^ (_37688 >> uint2(16u));
                    uint2 _13477 = (uint2(_13268 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13479 = _13477.y;
                    uint _13483 = _13477.x + (_13479 * 1664525u);
                    uint2 _37689 = uint2(_13483, _13479 + (_13483 * 1664525u));
                    uint2 _13496 = _37689 ^ (_37689 >> uint2(16u));
                    uint _13498 = _13496.y;
                    uint _13502 = _13496.x + (_13498 * 1664525u);
                    uint2 _37690 = uint2(_13502, _13498 + (_13502 * 1664525u));
                    uint2 _13515 = _37690 ^ (_37690 >> uint2(16u));
                    float _13303 = _13276.x;
                    float _11674 = ((_11554 - _11544) * ((dot(float2(_1202.sample(_1202Smplr, (_11523 + _11614)).z - _1202.sample(_1202Smplr, (_11523 - _11614)).z, _1202.sample(_1202Smplr, (_11523 - _11631)).z - _1202.sample(_1202Smplr, (_11523 + _11631)).z), float2(-sin(_11649), cos(_11649))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_13359.x ^ _13359.y) >> 8u) * 5.9604644775390625e-08, float((_13411.x ^ _13411.y) >> 8u) * 5.9604644775390625e-08, _13303), mix(float((_13463.x ^ _13463.y) >> 8u) * 5.9604644775390625e-08, float((_13515.x ^ _13515.y) >> 8u) * 5.9604644775390625e-08, _13303), _13276.y) - 0.5));
                    float _11677 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _11554);
                    float2 _11691 = (_4838._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _13535 = fract(_11691);
                    int2 _13538 = int2(floor(_11691));
                    float2 _13546 = (_13535 * _13535) * (float2(3.0) - (_13535 * 2.0));
                    uint2 _13591 = (uint2(_13538) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13593 = _13591.y;
                    uint _13597 = _13591.x + (_13593 * 1664525u);
                    uint2 _37691 = uint2(_13597, _13593 + (_13597 * 1664525u));
                    uint2 _13610 = _37691 ^ (_37691 >> uint2(16u));
                    uint _13612 = _13610.y;
                    uint _13616 = _13610.x + (_13612 * 1664525u);
                    uint2 _37692 = uint2(_13616, _13612 + (_13616 * 1664525u));
                    uint2 _13629 = _37692 ^ (_37692 >> uint2(16u));
                    uint2 _13643 = (uint2(_13538 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13645 = _13643.y;
                    uint _13649 = _13643.x + (_13645 * 1664525u);
                    uint2 _37693 = uint2(_13649, _13645 + (_13649 * 1664525u));
                    uint2 _13662 = _37693 ^ (_37693 >> uint2(16u));
                    uint _13664 = _13662.y;
                    uint _13668 = _13662.x + (_13664 * 1664525u);
                    uint2 _37694 = uint2(_13668, _13664 + (_13668 * 1664525u));
                    uint2 _13681 = _37694 ^ (_37694 >> uint2(16u));
                    uint2 _13695 = (uint2(_13538 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13697 = _13695.y;
                    uint _13701 = _13695.x + (_13697 * 1664525u);
                    uint2 _37695 = uint2(_13701, _13697 + (_13701 * 1664525u));
                    uint2 _13714 = _37695 ^ (_37695 >> uint2(16u));
                    uint _13716 = _13714.y;
                    uint _13720 = _13714.x + (_13716 * 1664525u);
                    uint2 _37696 = uint2(_13720, _13716 + (_13720 * 1664525u));
                    uint2 _13733 = _37696 ^ (_37696 >> uint2(16u));
                    uint2 _13747 = (uint2(_13538 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13749 = _13747.y;
                    uint _13753 = _13747.x + (_13749 * 1664525u);
                    uint2 _37697 = uint2(_13753, _13749 + (_13753 * 1664525u));
                    uint2 _13766 = _37697 ^ (_37697 >> uint2(16u));
                    uint _13768 = _13766.y;
                    uint _13772 = _13766.x + (_13768 * 1664525u);
                    uint2 _37698 = uint2(_13772, _13768 + (_13772 * 1664525u));
                    uint2 _13785 = _37698 ^ (_37698 >> uint2(16u));
                    float _13573 = _13546.x;
                    float2 _11706 = (_4838._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _13805 = fract(_11706);
                    int2 _13808 = int2(floor(_11706));
                    float2 _13816 = (_13805 * _13805) * (float2(3.0) - (_13805 * 2.0));
                    uint2 _13861 = (uint2(_13808) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13863 = _13861.y;
                    uint _13867 = _13861.x + (_13863 * 1664525u);
                    uint2 _37699 = uint2(_13867, _13863 + (_13867 * 1664525u));
                    uint2 _13880 = _37699 ^ (_37699 >> uint2(16u));
                    uint _13882 = _13880.y;
                    uint _13886 = _13880.x + (_13882 * 1664525u);
                    uint2 _37700 = uint2(_13886, _13882 + (_13886 * 1664525u));
                    uint2 _13899 = _37700 ^ (_37700 >> uint2(16u));
                    uint2 _13913 = (uint2(_13808 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13915 = _13913.y;
                    uint _13919 = _13913.x + (_13915 * 1664525u);
                    uint2 _37701 = uint2(_13919, _13915 + (_13919 * 1664525u));
                    uint2 _13932 = _37701 ^ (_37701 >> uint2(16u));
                    uint _13934 = _13932.y;
                    uint _13938 = _13932.x + (_13934 * 1664525u);
                    uint2 _37702 = uint2(_13938, _13934 + (_13938 * 1664525u));
                    uint2 _13951 = _37702 ^ (_37702 >> uint2(16u));
                    uint2 _13965 = (uint2(_13808 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13967 = _13965.y;
                    uint _13971 = _13965.x + (_13967 * 1664525u);
                    uint2 _37703 = uint2(_13971, _13967 + (_13971 * 1664525u));
                    uint2 _13984 = _37703 ^ (_37703 >> uint2(16u));
                    uint _13986 = _13984.y;
                    uint _13990 = _13984.x + (_13986 * 1664525u);
                    uint2 _37704 = uint2(_13990, _13986 + (_13990 * 1664525u));
                    uint2 _14003 = _37704 ^ (_37704 >> uint2(16u));
                    uint2 _14017 = (uint2(_13808 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14019 = _14017.y;
                    uint _14023 = _14017.x + (_14019 * 1664525u);
                    uint2 _37705 = uint2(_14023, _14019 + (_14023 * 1664525u));
                    uint2 _14036 = _37705 ^ (_37705 >> uint2(16u));
                    uint _14038 = _14036.y;
                    uint _14042 = _14036.x + (_14038 * 1664525u);
                    uint2 _37706 = uint2(_14042, _14038 + (_14042 * 1664525u));
                    uint2 _14055 = _37706 ^ (_37706 >> uint2(16u));
                    float _13843 = _13816.x;
                    float2 _11712 = (_4838._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _14075 = fract(_11712);
                    int2 _14078 = int2(floor(_11712));
                    float2 _14086 = (_14075 * _14075) * (float2(3.0) - (_14075 * 2.0));
                    uint2 _14131 = (uint2(_14078) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14133 = _14131.y;
                    uint _14137 = _14131.x + (_14133 * 1664525u);
                    uint2 _37707 = uint2(_14137, _14133 + (_14137 * 1664525u));
                    uint2 _14150 = _37707 ^ (_37707 >> uint2(16u));
                    uint _14152 = _14150.y;
                    uint _14156 = _14150.x + (_14152 * 1664525u);
                    uint2 _37708 = uint2(_14156, _14152 + (_14156 * 1664525u));
                    uint2 _14169 = _37708 ^ (_37708 >> uint2(16u));
                    uint2 _14183 = (uint2(_14078 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14185 = _14183.y;
                    uint _14189 = _14183.x + (_14185 * 1664525u);
                    uint2 _37709 = uint2(_14189, _14185 + (_14189 * 1664525u));
                    uint2 _14202 = _37709 ^ (_37709 >> uint2(16u));
                    uint _14204 = _14202.y;
                    uint _14208 = _14202.x + (_14204 * 1664525u);
                    uint2 _37710 = uint2(_14208, _14204 + (_14208 * 1664525u));
                    uint2 _14221 = _37710 ^ (_37710 >> uint2(16u));
                    uint2 _14235 = (uint2(_14078 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14237 = _14235.y;
                    uint _14241 = _14235.x + (_14237 * 1664525u);
                    uint2 _37711 = uint2(_14241, _14237 + (_14241 * 1664525u));
                    uint2 _14254 = _37711 ^ (_37711 >> uint2(16u));
                    uint _14256 = _14254.y;
                    uint _14260 = _14254.x + (_14256 * 1664525u);
                    uint2 _37712 = uint2(_14260, _14256 + (_14260 * 1664525u));
                    uint2 _14273 = _37712 ^ (_37712 >> uint2(16u));
                    uint2 _14287 = (uint2(_14078 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14289 = _14287.y;
                    uint _14293 = _14287.x + (_14289 * 1664525u);
                    uint2 _37713 = uint2(_14293, _14289 + (_14293 * 1664525u));
                    uint2 _14306 = _37713 ^ (_37713 >> uint2(16u));
                    uint _14308 = _14306.y;
                    uint _14312 = _14306.x + (_14308 * 1664525u);
                    uint2 _37714 = uint2(_14312, _14308 + (_14312 * 1664525u));
                    uint2 _14325 = _37714 ^ (_37714 >> uint2(16u));
                    float _14113 = _14086.x;
                    float _11729 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_11674))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _11554))) * _11677) * _11559) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_13899.x ^ _13899.y) >> 8u) * 5.9604644775390625e-08, float((_13951.x ^ _13951.y) >> 8u) * 5.9604644775390625e-08, _13843), mix(float((_14003.x ^ _14003.y) >> 8u) * 5.9604644775390625e-08, float((_14055.x ^ _14055.y) >> 8u) * 5.9604644775390625e-08, _13843), _13816.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_14169.x ^ _14169.y) >> 8u) * 5.9604644775390625e-08, float((_14221.x ^ _14221.y) >> 8u) * 5.9604644775390625e-08, _14113), mix(float((_14273.x ^ _14273.y) >> 8u) * 5.9604644775390625e-08, float((_14325.x ^ _14325.y) >> 8u) * 5.9604644775390625e-08, _14113), _14086.y)));
                    float3 _11734 = (_13196 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1198.sample(_1198Smplr, float2(_13235.x, _13235.y * 0.5), gradient2d(_13206 * float2(1.0, 0.5), _13208 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11674 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11674 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_13629.x ^ _13629.y) >> 8u) * 5.9604644775390625e-08, float((_13681.x ^ _13681.y) >> 8u) * 5.9604644775390625e-08, _13573), mix(float((_13733.x ^ _13733.y) >> 8u) * 5.9604644775390625e-08, float((_13785.x ^ _13785.y) >> 8u) * 5.9604644775390625e-08, _13573), _13546.y))) * _11677) * _11559)));
                    float3 _11741 = mix(_11734, _11734 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _11729));
                    float _11755 = _11519.x;
                    float _11762 = _11519.y;
                    float _11774 = _11526.w * 63.75;
                    float2 _11778 = (_4838._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _14345 = fract(_11778);
                    int2 _14348 = int2(floor(_11778));
                    float2 _14356 = (_14345 * _14345) * (float2(3.0) - (_14345 * 2.0));
                    uint2 _14401 = (uint2(_14348) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14403 = _14401.y;
                    uint _14407 = _14401.x + (_14403 * 1664525u);
                    uint2 _37715 = uint2(_14407, _14403 + (_14407 * 1664525u));
                    uint2 _14420 = _37715 ^ (_37715 >> uint2(16u));
                    uint _14422 = _14420.y;
                    uint _14426 = _14420.x + (_14422 * 1664525u);
                    uint2 _37716 = uint2(_14426, _14422 + (_14426 * 1664525u));
                    uint2 _14439 = _37716 ^ (_37716 >> uint2(16u));
                    uint2 _14453 = (uint2(_14348 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14455 = _14453.y;
                    uint _14459 = _14453.x + (_14455 * 1664525u);
                    uint2 _37717 = uint2(_14459, _14455 + (_14459 * 1664525u));
                    uint2 _14472 = _37717 ^ (_37717 >> uint2(16u));
                    uint _14474 = _14472.y;
                    uint _14478 = _14472.x + (_14474 * 1664525u);
                    uint2 _37718 = uint2(_14478, _14474 + (_14478 * 1664525u));
                    uint2 _14491 = _37718 ^ (_37718 >> uint2(16u));
                    uint2 _14505 = (uint2(_14348 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14507 = _14505.y;
                    uint _14511 = _14505.x + (_14507 * 1664525u);
                    uint2 _37719 = uint2(_14511, _14507 + (_14511 * 1664525u));
                    uint2 _14524 = _37719 ^ (_37719 >> uint2(16u));
                    uint _14526 = _14524.y;
                    uint _14530 = _14524.x + (_14526 * 1664525u);
                    uint2 _37720 = uint2(_14530, _14526 + (_14530 * 1664525u));
                    uint2 _14543 = _37720 ^ (_37720 >> uint2(16u));
                    uint2 _14557 = (uint2(_14348 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14559 = _14557.y;
                    uint _14563 = _14557.x + (_14559 * 1664525u);
                    uint2 _37721 = uint2(_14563, _14559 + (_14563 * 1664525u));
                    uint2 _14576 = _37721 ^ (_37721 >> uint2(16u));
                    uint _14578 = _14576.y;
                    uint _14582 = _14576.x + (_14578 * 1664525u);
                    uint2 _37722 = uint2(_14582, _14578 + (_14582 * 1664525u));
                    uint2 _14595 = _37722 ^ (_37722 >> uint2(16u));
                    float _14383 = _14356.x;
                    float _11781 = (mix(mix(float((_14439.x ^ _14439.y) >> 8u) * 5.9604644775390625e-08, float((_14491.x ^ _14491.y) >> 8u) * 5.9604644775390625e-08, _14383), mix(float((_14543.x ^ _14543.y) >> 8u) * 5.9604644775390625e-08, float((_14595.x ^ _14595.y) >> 8u) * 5.9604644775390625e-08, _14383), _14356.y) - 0.5) * 1.60000002384185791015625;
                    float _11792 = (1.0 - smoothstep(1.0 + _11781, 3.0 + _11781, _11774)) * (1.0 - step(60.0, _11774));
                    float3 _11804 = fast::normalize(_4838._m1);
                    float2 _11808 = (_4838._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _14615 = fract(_11808);
                    int2 _14618 = int2(floor(_11808));
                    float2 _14626 = (_14615 * _14615) * (float2(3.0) - (_14615 * 2.0));
                    uint2 _14671 = (uint2(_14618) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14673 = _14671.y;
                    uint _14677 = _14671.x + (_14673 * 1664525u);
                    uint2 _37723 = uint2(_14677, _14673 + (_14677 * 1664525u));
                    uint2 _14690 = _37723 ^ (_37723 >> uint2(16u));
                    uint _14692 = _14690.y;
                    uint _14696 = _14690.x + (_14692 * 1664525u);
                    uint2 _37724 = uint2(_14696, _14692 + (_14696 * 1664525u));
                    uint2 _14709 = _37724 ^ (_37724 >> uint2(16u));
                    uint2 _14723 = (uint2(_14618 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14725 = _14723.y;
                    uint _14729 = _14723.x + (_14725 * 1664525u);
                    uint2 _37725 = uint2(_14729, _14725 + (_14729 * 1664525u));
                    uint2 _14742 = _37725 ^ (_37725 >> uint2(16u));
                    uint _14744 = _14742.y;
                    uint _14748 = _14742.x + (_14744 * 1664525u);
                    uint2 _37726 = uint2(_14748, _14744 + (_14748 * 1664525u));
                    uint2 _14761 = _37726 ^ (_37726 >> uint2(16u));
                    uint2 _14775 = (uint2(_14618 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14777 = _14775.y;
                    uint _14781 = _14775.x + (_14777 * 1664525u);
                    uint2 _37727 = uint2(_14781, _14777 + (_14781 * 1664525u));
                    uint2 _14794 = _37727 ^ (_37727 >> uint2(16u));
                    uint _14796 = _14794.y;
                    uint _14800 = _14794.x + (_14796 * 1664525u);
                    uint2 _37728 = uint2(_14800, _14796 + (_14800 * 1664525u));
                    uint2 _14813 = _37728 ^ (_37728 >> uint2(16u));
                    uint2 _14827 = (uint2(_14618 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14829 = _14827.y;
                    uint _14833 = _14827.x + (_14829 * 1664525u);
                    uint2 _37729 = uint2(_14833, _14829 + (_14833 * 1664525u));
                    uint2 _14846 = _37729 ^ (_37729 >> uint2(16u));
                    uint _14848 = _14846.y;
                    uint _14852 = _14846.x + (_14848 * 1664525u);
                    uint2 _37730 = uint2(_14852, _14848 + (_14852 * 1664525u));
                    uint2 _14865 = _37730 ^ (_37730 >> uint2(16u));
                    float _14653 = _14626.x;
                    float2 _11815 = (_4838._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _14885 = fract(_11815);
                    int2 _14888 = int2(floor(_11815));
                    float2 _14896 = (_14885 * _14885) * (float2(3.0) - (_14885 * 2.0));
                    uint2 _14941 = (uint2(_14888) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14943 = _14941.y;
                    uint _14947 = _14941.x + (_14943 * 1664525u);
                    uint2 _37731 = uint2(_14947, _14943 + (_14947 * 1664525u));
                    uint2 _14960 = _37731 ^ (_37731 >> uint2(16u));
                    uint _14962 = _14960.y;
                    uint _14966 = _14960.x + (_14962 * 1664525u);
                    uint2 _37732 = uint2(_14966, _14962 + (_14966 * 1664525u));
                    uint2 _14979 = _37732 ^ (_37732 >> uint2(16u));
                    uint2 _14993 = (uint2(_14888 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14995 = _14993.y;
                    uint _14999 = _14993.x + (_14995 * 1664525u);
                    uint2 _37733 = uint2(_14999, _14995 + (_14999 * 1664525u));
                    uint2 _15012 = _37733 ^ (_37733 >> uint2(16u));
                    uint _15014 = _15012.y;
                    uint _15018 = _15012.x + (_15014 * 1664525u);
                    uint2 _37734 = uint2(_15018, _15014 + (_15018 * 1664525u));
                    uint2 _15031 = _37734 ^ (_37734 >> uint2(16u));
                    uint2 _15045 = (uint2(_14888 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15047 = _15045.y;
                    uint _15051 = _15045.x + (_15047 * 1664525u);
                    uint2 _37735 = uint2(_15051, _15047 + (_15051 * 1664525u));
                    uint2 _15064 = _37735 ^ (_37735 >> uint2(16u));
                    uint _15066 = _15064.y;
                    uint _15070 = _15064.x + (_15066 * 1664525u);
                    uint2 _37736 = uint2(_15070, _15066 + (_15070 * 1664525u));
                    uint2 _15083 = _37736 ^ (_37736 >> uint2(16u));
                    uint2 _15097 = (uint2(_14888 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15099 = _15097.y;
                    uint _15103 = _15097.x + (_15099 * 1664525u);
                    uint2 _37737 = uint2(_15103, _15099 + (_15103 * 1664525u));
                    uint2 _15116 = _37737 ^ (_37737 >> uint2(16u));
                    uint _15118 = _15116.y;
                    uint _15122 = _15116.x + (_15118 * 1664525u);
                    uint2 _37738 = uint2(_15122, _15118 + (_15122 * 1664525u));
                    uint2 _15135 = _37738 ^ (_37738 >> uint2(16u));
                    float _14923 = _14896.x;
                    float2 _11823 = (_4838._m0.xy * 9.0) + float2(71.0);
                    float2 _15155 = fract(_11823);
                    int2 _15158 = int2(floor(_11823));
                    float2 _15166 = (_15155 * _15155) * (float2(3.0) - (_15155 * 2.0));
                    uint2 _15211 = (uint2(_15158) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15213 = _15211.y;
                    uint _15217 = _15211.x + (_15213 * 1664525u);
                    uint2 _37739 = uint2(_15217, _15213 + (_15217 * 1664525u));
                    uint2 _15230 = _37739 ^ (_37739 >> uint2(16u));
                    uint _15232 = _15230.y;
                    uint _15236 = _15230.x + (_15232 * 1664525u);
                    uint2 _37740 = uint2(_15236, _15232 + (_15236 * 1664525u));
                    uint2 _15249 = _37740 ^ (_37740 >> uint2(16u));
                    uint2 _15263 = (uint2(_15158 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15265 = _15263.y;
                    uint _15269 = _15263.x + (_15265 * 1664525u);
                    uint2 _37741 = uint2(_15269, _15265 + (_15269 * 1664525u));
                    uint2 _15282 = _37741 ^ (_37741 >> uint2(16u));
                    uint _15284 = _15282.y;
                    uint _15288 = _15282.x + (_15284 * 1664525u);
                    uint2 _37742 = uint2(_15288, _15284 + (_15288 * 1664525u));
                    uint2 _15301 = _37742 ^ (_37742 >> uint2(16u));
                    uint2 _15315 = (uint2(_15158 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15317 = _15315.y;
                    uint _15321 = _15315.x + (_15317 * 1664525u);
                    uint2 _37743 = uint2(_15321, _15317 + (_15321 * 1664525u));
                    uint2 _15334 = _37743 ^ (_37743 >> uint2(16u));
                    uint _15336 = _15334.y;
                    uint _15340 = _15334.x + (_15336 * 1664525u);
                    uint2 _37744 = uint2(_15340, _15336 + (_15340 * 1664525u));
                    uint2 _15353 = _37744 ^ (_37744 >> uint2(16u));
                    uint2 _15367 = (uint2(_15158 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15369 = _15367.y;
                    uint _15373 = _15367.x + (_15369 * 1664525u);
                    uint2 _37745 = uint2(_15373, _15369 + (_15373 * 1664525u));
                    uint2 _15386 = _37745 ^ (_37745 >> uint2(16u));
                    uint _15388 = _15386.y;
                    uint _15392 = _15386.x + (_15388 * 1664525u);
                    uint2 _37746 = uint2(_15392, _15388 + (_15392 * 1664525u));
                    uint2 _15405 = _37746 ^ (_37746 >> uint2(16u));
                    float _15193 = _15166.x;
                    float _11827 = (((mix(mix(float((_14709.x ^ _14709.y) >> 8u) * 5.9604644775390625e-08, float((_14761.x ^ _14761.y) >> 8u) * 5.9604644775390625e-08, _14653), mix(float((_14813.x ^ _14813.y) >> 8u) * 5.9604644775390625e-08, float((_14865.x ^ _14865.y) >> 8u) * 5.9604644775390625e-08, _14653), _14626.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_14979.x ^ _14979.y) >> 8u) * 5.9604644775390625e-08, float((_15031.x ^ _15031.y) >> 8u) * 5.9604644775390625e-08, _14923), mix(float((_15083.x ^ _15083.y) >> 8u) * 5.9604644775390625e-08, float((_15135.x ^ _15135.y) >> 8u) * 5.9604644775390625e-08, _14923), _14896.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_15249.x ^ _15249.y) >> 8u) * 5.9604644775390625e-08, float((_15301.x ^ _15301.y) >> 8u) * 5.9604644775390625e-08, _15193), mix(float((_15353.x ^ _15353.y) >> 8u) * 5.9604644775390625e-08, float((_15405.x ^ _15405.y) >> 8u) * 5.9604644775390625e-08, _15193), _15166.y) - 0.5) * 0.02999999932944774627685546875);
                    float _11830 = _11804.z;
                    float _11833 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _11830 + fast::clamp(_11827, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _11837 = powr(abs(_11804.xy), float2(4.0));
                    float2 _11846 = _11837 / float2((_11837.x + _11837.y) + 9.9999997473787516355514526367188e-05);
                    float _11852 = _11846.x;
                    float _11853 = mix(_4838._m0.y, _4838._m0.x, _11852);
                    float2 _11864 = float2(_4838._m0.xz);
                    float2 _11865 = _11864 * 0.20000000298023223876953125;
                    float2 _15420 = dfdx(_11865);
                    float2 _15422 = dfdy(_11865);
                    float _15427 = float(int2(_1198.get_width(), _1198.get_height()).x);
                    float _15441 = (0.5 * exp2(log2(fast::max(fast::max(length(_15420), length(_15422)) * _15427, 1.0)))) / _15427;
                    float2 _15449 = fast::clamp(fract(_11865), float2(_15441), float2(1.0 - _15441));
                    float2 _11871 = float2(_4838._m0.yz);
                    float2 _11872 = _11871 * 0.20000000298023223876953125;
                    float2 _15474 = dfdx(_11872);
                    float2 _15476 = dfdy(_11872);
                    float _15481 = float(int2(_1198.get_width(), _1198.get_height()).x);
                    float _15495 = (0.5 * exp2(log2(fast::max(fast::max(length(_15474), length(_15476)) * _15481, 1.0)))) / _15481;
                    float2 _15503 = fast::clamp(fract(_11872), float2(_15495), float2(1.0 - _15495));
                    float3 _11876 = float3(_11852);
                    float2 _11879 = _4838._m0.xy * 0.20000000298023223876953125;
                    float2 _15528 = dfdx(_11879);
                    float2 _15530 = dfdy(_11879);
                    float _15535 = float(int2(_1198.get_width(), _1198.get_height()).x);
                    float _15549 = (0.5 * exp2(log2(fast::max(fast::max(length(_15528), length(_15530)) * _15535, 1.0)))) / _15535;
                    float2 _15557 = fast::clamp(fract(_11879), float2(_15549), float2(1.0 - _15549));
                    float3 _11882 = float3(smoothstep(0.5, 0.800000011920928955078125, _11830));
                    float2 _11891 = (_11864 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15582 = dfdx(_11891);
                    float2 _15584 = dfdy(_11891);
                    float _15589 = float(int2(_1198.get_width(), _1198.get_height()).x);
                    float _15603 = (0.5 * exp2(log2(fast::max(fast::max(length(_15582), length(_15584)) * _15589, 1.0)))) / _15589;
                    float2 _15611 = fast::clamp(fract(_11891), float2(_15603), float2(1.0 - _15603));
                    float2 _11900 = (_11871 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15636 = dfdx(_11900);
                    float2 _15638 = dfdy(_11900);
                    float _15643 = float(int2(_1198.get_width(), _1198.get_height()).x);
                    float _15657 = (0.5 * exp2(log2(fast::max(fast::max(length(_15636), length(_15638)) * _15643, 1.0)))) / _15643;
                    float2 _15665 = fast::clamp(fract(_11900), float2(_15657), float2(1.0 - _15657));
                    float2 _11909 = (_4838._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15690 = dfdx(_11909);
                    float2 _15692 = dfdy(_11909);
                    float _15697 = float(int2(_1198.get_width(), _1198.get_height()).x);
                    float _15711 = (0.5 * exp2(log2(fast::max(fast::max(length(_15690), length(_15692)) * _15697, 1.0)))) / _15697;
                    float2 _15719 = fast::clamp(fract(_11909), float2(_15711), float2(1.0 - _15711));
                    float2 _11917 = (_4838._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _15749 = fract(_11917);
                    int2 _15752 = int2(floor(_11917));
                    float2 _15760 = (_15749 * _15749) * (float2(3.0) - (_15749 * 2.0));
                    uint2 _15805 = (uint2(_15752) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15807 = _15805.y;
                    uint _15811 = _15805.x + (_15807 * 1664525u);
                    uint2 _37747 = uint2(_15811, _15807 + (_15811 * 1664525u));
                    uint2 _15824 = _37747 ^ (_37747 >> uint2(16u));
                    uint _15826 = _15824.y;
                    uint _15830 = _15824.x + (_15826 * 1664525u);
                    uint2 _37748 = uint2(_15830, _15826 + (_15830 * 1664525u));
                    uint2 _15843 = _37748 ^ (_37748 >> uint2(16u));
                    uint2 _15857 = (uint2(_15752 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15859 = _15857.y;
                    uint _15863 = _15857.x + (_15859 * 1664525u);
                    uint2 _37749 = uint2(_15863, _15859 + (_15863 * 1664525u));
                    uint2 _15876 = _37749 ^ (_37749 >> uint2(16u));
                    uint _15878 = _15876.y;
                    uint _15882 = _15876.x + (_15878 * 1664525u);
                    uint2 _37750 = uint2(_15882, _15878 + (_15882 * 1664525u));
                    uint2 _15895 = _37750 ^ (_37750 >> uint2(16u));
                    uint2 _15909 = (uint2(_15752 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15911 = _15909.y;
                    uint _15915 = _15909.x + (_15911 * 1664525u);
                    uint2 _37751 = uint2(_15915, _15911 + (_15915 * 1664525u));
                    uint2 _15928 = _37751 ^ (_37751 >> uint2(16u));
                    uint _15930 = _15928.y;
                    uint _15934 = _15928.x + (_15930 * 1664525u);
                    uint2 _37752 = uint2(_15934, _15930 + (_15934 * 1664525u));
                    uint2 _15947 = _37752 ^ (_37752 >> uint2(16u));
                    uint2 _15961 = (uint2(_15752 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15963 = _15961.y;
                    uint _15967 = _15961.x + (_15963 * 1664525u);
                    uint2 _37753 = uint2(_15967, _15963 + (_15967 * 1664525u));
                    uint2 _15980 = _37753 ^ (_37753 >> uint2(16u));
                    uint _15982 = _15980.y;
                    uint _15986 = _15980.x + (_15982 * 1664525u);
                    uint2 _37754 = uint2(_15986, _15982 + (_15986 * 1664525u));
                    uint2 _15999 = _37754 ^ (_37754 >> uint2(16u));
                    float _15787 = _15760.x;
                    float2 _11930 = (float2(_4838._m0.x + _4838._m0.y, _4838._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _16019 = fract(_11930);
                    int2 _16022 = int2(floor(_11930));
                    float2 _16030 = (_16019 * _16019) * (float2(3.0) - (_16019 * 2.0));
                    uint2 _16075 = (uint2(_16022) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16077 = _16075.y;
                    uint _16081 = _16075.x + (_16077 * 1664525u);
                    uint2 _37755 = uint2(_16081, _16077 + (_16081 * 1664525u));
                    uint2 _16094 = _37755 ^ (_37755 >> uint2(16u));
                    uint _16096 = _16094.y;
                    uint _16100 = _16094.x + (_16096 * 1664525u);
                    uint2 _37756 = uint2(_16100, _16096 + (_16100 * 1664525u));
                    uint2 _16113 = _37756 ^ (_37756 >> uint2(16u));
                    uint2 _16127 = (uint2(_16022 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16129 = _16127.y;
                    uint _16133 = _16127.x + (_16129 * 1664525u);
                    uint2 _37757 = uint2(_16133, _16129 + (_16133 * 1664525u));
                    uint2 _16146 = _37757 ^ (_37757 >> uint2(16u));
                    uint _16148 = _16146.y;
                    uint _16152 = _16146.x + (_16148 * 1664525u);
                    uint2 _37758 = uint2(_16152, _16148 + (_16152 * 1664525u));
                    uint2 _16165 = _37758 ^ (_37758 >> uint2(16u));
                    uint2 _16179 = (uint2(_16022 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16181 = _16179.y;
                    uint _16185 = _16179.x + (_16181 * 1664525u);
                    uint2 _37759 = uint2(_16185, _16181 + (_16185 * 1664525u));
                    uint2 _16198 = _37759 ^ (_37759 >> uint2(16u));
                    uint _16200 = _16198.y;
                    uint _16204 = _16198.x + (_16200 * 1664525u);
                    uint2 _37760 = uint2(_16204, _16200 + (_16204 * 1664525u));
                    uint2 _16217 = _37760 ^ (_37760 >> uint2(16u));
                    uint2 _16231 = (uint2(_16022 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16233 = _16231.y;
                    uint _16237 = _16231.x + (_16233 * 1664525u);
                    uint2 _37761 = uint2(_16237, _16233 + (_16237 * 1664525u));
                    uint2 _16250 = _37761 ^ (_37761 >> uint2(16u));
                    uint _16252 = _16250.y;
                    uint _16256 = _16250.x + (_16252 * 1664525u);
                    uint2 _37762 = uint2(_16256, _16252 + (_16256 * 1664525u));
                    uint2 _16269 = _37762 ^ (_37762 >> uint2(16u));
                    float _16057 = _16030.x;
                    float2 _11953 = float2(_11853 * 0.17000000178813934326171875, _4838._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _16289 = fract(_11953);
                    int2 _16292 = int2(floor(_11953));
                    float2 _16300 = (_16289 * _16289) * (float2(3.0) - (_16289 * 2.0));
                    uint2 _16345 = (uint2(_16292) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16347 = _16345.y;
                    uint _16351 = _16345.x + (_16347 * 1664525u);
                    uint2 _37763 = uint2(_16351, _16347 + (_16351 * 1664525u));
                    uint2 _16364 = _37763 ^ (_37763 >> uint2(16u));
                    uint _16366 = _16364.y;
                    uint _16370 = _16364.x + (_16366 * 1664525u);
                    uint2 _37764 = uint2(_16370, _16366 + (_16370 * 1664525u));
                    uint2 _16383 = _37764 ^ (_37764 >> uint2(16u));
                    uint2 _16397 = (uint2(_16292 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16399 = _16397.y;
                    uint _16403 = _16397.x + (_16399 * 1664525u);
                    uint2 _37765 = uint2(_16403, _16399 + (_16403 * 1664525u));
                    uint2 _16416 = _37765 ^ (_37765 >> uint2(16u));
                    uint _16418 = _16416.y;
                    uint _16422 = _16416.x + (_16418 * 1664525u);
                    uint2 _37766 = uint2(_16422, _16418 + (_16422 * 1664525u));
                    uint2 _16435 = _37766 ^ (_37766 >> uint2(16u));
                    uint2 _16449 = (uint2(_16292 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16451 = _16449.y;
                    uint _16455 = _16449.x + (_16451 * 1664525u);
                    uint2 _37767 = uint2(_16455, _16451 + (_16455 * 1664525u));
                    uint2 _16468 = _37767 ^ (_37767 >> uint2(16u));
                    uint _16470 = _16468.y;
                    uint _16474 = _16468.x + (_16470 * 1664525u);
                    uint2 _37768 = uint2(_16474, _16470 + (_16474 * 1664525u));
                    uint2 _16487 = _37768 ^ (_37768 >> uint2(16u));
                    uint2 _16501 = (uint2(_16292 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16503 = _16501.y;
                    uint _16507 = _16501.x + (_16503 * 1664525u);
                    uint2 _37769 = uint2(_16507, _16503 + (_16507 * 1664525u));
                    uint2 _16520 = _37769 ^ (_37769 >> uint2(16u));
                    uint _16522 = _16520.y;
                    uint _16526 = _16520.x + (_16522 * 1664525u);
                    uint2 _37770 = uint2(_16526, _16522 + (_16526 * 1664525u));
                    uint2 _16539 = _37770 ^ (_37770 >> uint2(16u));
                    float _16327 = _16300.x;
                    float2 _11964 = float2(_11853 * 0.300000011920928955078125, 3.0);
                    float2 _16559 = fract(_11964);
                    int2 _16562 = int2(floor(_11964));
                    float2 _16570 = (_16559 * _16559) * (float2(3.0) - (_16559 * 2.0));
                    uint2 _16615 = (uint2(_16562) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16617 = _16615.y;
                    uint _16621 = _16615.x + (_16617 * 1664525u);
                    uint2 _37771 = uint2(_16621, _16617 + (_16621 * 1664525u));
                    uint2 _16634 = _37771 ^ (_37771 >> uint2(16u));
                    uint _16636 = _16634.y;
                    uint _16640 = _16634.x + (_16636 * 1664525u);
                    uint2 _37772 = uint2(_16640, _16636 + (_16640 * 1664525u));
                    uint2 _16653 = _37772 ^ (_37772 >> uint2(16u));
                    uint2 _16667 = (uint2(_16562 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16669 = _16667.y;
                    uint _16673 = _16667.x + (_16669 * 1664525u);
                    uint2 _37773 = uint2(_16673, _16669 + (_16673 * 1664525u));
                    uint2 _16686 = _37773 ^ (_37773 >> uint2(16u));
                    uint _16688 = _16686.y;
                    uint _16692 = _16686.x + (_16688 * 1664525u);
                    uint2 _37774 = uint2(_16692, _16688 + (_16692 * 1664525u));
                    uint2 _16705 = _37774 ^ (_37774 >> uint2(16u));
                    uint2 _16719 = (uint2(_16562 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16721 = _16719.y;
                    uint _16725 = _16719.x + (_16721 * 1664525u);
                    uint2 _37775 = uint2(_16725, _16721 + (_16725 * 1664525u));
                    uint2 _16738 = _37775 ^ (_37775 >> uint2(16u));
                    uint _16740 = _16738.y;
                    uint _16744 = _16738.x + (_16740 * 1664525u);
                    uint2 _37776 = uint2(_16744, _16740 + (_16744 * 1664525u));
                    uint2 _16757 = _37776 ^ (_37776 >> uint2(16u));
                    uint2 _16771 = (uint2(_16562 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16773 = _16771.y;
                    uint _16777 = _16771.x + (_16773 * 1664525u);
                    uint2 _37777 = uint2(_16777, _16773 + (_16777 * 1664525u));
                    uint2 _16790 = _37777 ^ (_37777 >> uint2(16u));
                    uint _16792 = _16790.y;
                    uint _16796 = _16790.x + (_16792 * 1664525u);
                    uint2 _37778 = uint2(_16796, _16792 + (_16796 * 1664525u));
                    uint2 _16809 = _37778 ^ (_37778 >> uint2(16u));
                    float _16597 = _16570.x;
                    float _11968 = fract(((_4838._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_16383.x ^ _16383.y) >> 8u) * 5.9604644775390625e-08, float((_16435.x ^ _16435.y) >> 8u) * 5.9604644775390625e-08, _16327), mix(float((_16487.x ^ _16487.y) >> 8u) * 5.9604644775390625e-08, float((_16539.x ^ _16539.y) >> 8u) * 5.9604644775390625e-08, _16327), _16300.y))) + (0.5 * mix(mix(float((_16653.x ^ _16653.y) >> 8u) * 5.9604644775390625e-08, float((_16705.x ^ _16705.y) >> 8u) * 5.9604644775390625e-08, _16597), mix(float((_16757.x ^ _16757.y) >> 8u) * 5.9604644775390625e-08, float((_16809.x ^ _16809.y) >> 8u) * 5.9604644775390625e-08, _16597), _16570.y)));
                    float2 _11977 = float2(_11853 * 0.3300000131130218505859375, _4838._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _16829 = fract(_11977);
                    int2 _16832 = int2(floor(_11977));
                    float2 _16840 = (_16829 * _16829) * (float2(3.0) - (_16829 * 2.0));
                    uint2 _16885 = (uint2(_16832) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16887 = _16885.y;
                    uint _16891 = _16885.x + (_16887 * 1664525u);
                    uint2 _37779 = uint2(_16891, _16887 + (_16891 * 1664525u));
                    uint2 _16904 = _37779 ^ (_37779 >> uint2(16u));
                    uint _16906 = _16904.y;
                    uint _16910 = _16904.x + (_16906 * 1664525u);
                    uint2 _37780 = uint2(_16910, _16906 + (_16910 * 1664525u));
                    uint2 _16923 = _37780 ^ (_37780 >> uint2(16u));
                    uint2 _16937 = (uint2(_16832 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16939 = _16937.y;
                    uint _16943 = _16937.x + (_16939 * 1664525u);
                    uint2 _37781 = uint2(_16943, _16939 + (_16943 * 1664525u));
                    uint2 _16956 = _37781 ^ (_37781 >> uint2(16u));
                    uint _16958 = _16956.y;
                    uint _16962 = _16956.x + (_16958 * 1664525u);
                    uint2 _37782 = uint2(_16962, _16958 + (_16962 * 1664525u));
                    uint2 _16975 = _37782 ^ (_37782 >> uint2(16u));
                    uint2 _16989 = (uint2(_16832 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16991 = _16989.y;
                    uint _16995 = _16989.x + (_16991 * 1664525u);
                    uint2 _37783 = uint2(_16995, _16991 + (_16995 * 1664525u));
                    uint2 _17008 = _37783 ^ (_37783 >> uint2(16u));
                    uint _17010 = _17008.y;
                    uint _17014 = _17008.x + (_17010 * 1664525u);
                    uint2 _37784 = uint2(_17014, _17010 + (_17014 * 1664525u));
                    uint2 _17027 = _37784 ^ (_37784 >> uint2(16u));
                    uint2 _17041 = (uint2(_16832 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17043 = _17041.y;
                    uint _17047 = _17041.x + (_17043 * 1664525u);
                    uint2 _37785 = uint2(_17047, _17043 + (_17047 * 1664525u));
                    uint2 _17060 = _37785 ^ (_37785 >> uint2(16u));
                    uint _17062 = _17060.y;
                    uint _17066 = _17060.x + (_17062 * 1664525u);
                    uint2 _37786 = uint2(_17066, _17062 + (_17066 * 1664525u));
                    uint2 _17079 = _37786 ^ (_37786 >> uint2(16u));
                    float _16867 = _16840.x;
                    float2 _12005 = float2((_11853 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4838._m0.z), _4838._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _17099 = fract(_12005);
                    int2 _17102 = int2(floor(_12005));
                    float2 _17110 = (_17099 * _17099) * (float2(3.0) - (_17099 * 2.0));
                    uint2 _17155 = (uint2(_17102) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17157 = _17155.y;
                    uint _17161 = _17155.x + (_17157 * 1664525u);
                    uint2 _37787 = uint2(_17161, _17157 + (_17161 * 1664525u));
                    uint2 _17174 = _37787 ^ (_37787 >> uint2(16u));
                    uint _17176 = _17174.y;
                    uint _17180 = _17174.x + (_17176 * 1664525u);
                    uint2 _37788 = uint2(_17180, _17176 + (_17180 * 1664525u));
                    uint2 _17193 = _37788 ^ (_37788 >> uint2(16u));
                    uint2 _17207 = (uint2(_17102 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17209 = _17207.y;
                    uint _17213 = _17207.x + (_17209 * 1664525u);
                    uint2 _37789 = uint2(_17213, _17209 + (_17213 * 1664525u));
                    uint2 _17226 = _37789 ^ (_37789 >> uint2(16u));
                    uint _17228 = _17226.y;
                    uint _17232 = _17226.x + (_17228 * 1664525u);
                    uint2 _37790 = uint2(_17232, _17228 + (_17232 * 1664525u));
                    uint2 _17245 = _37790 ^ (_37790 >> uint2(16u));
                    uint2 _17259 = (uint2(_17102 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17261 = _17259.y;
                    uint _17265 = _17259.x + (_17261 * 1664525u);
                    uint2 _37791 = uint2(_17265, _17261 + (_17265 * 1664525u));
                    uint2 _17278 = _37791 ^ (_37791 >> uint2(16u));
                    uint _17280 = _17278.y;
                    uint _17284 = _17278.x + (_17280 * 1664525u);
                    uint2 _37792 = uint2(_17284, _17280 + (_17284 * 1664525u));
                    uint2 _17297 = _37792 ^ (_37792 >> uint2(16u));
                    uint2 _17311 = (uint2(_17102 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17313 = _17311.y;
                    uint _17317 = _17311.x + (_17313 * 1664525u);
                    uint2 _37793 = uint2(_17317, _17313 + (_17317 * 1664525u));
                    uint2 _17330 = _37793 ^ (_37793 >> uint2(16u));
                    uint _17332 = _17330.y;
                    uint _17336 = _17330.x + (_17332 * 1664525u);
                    uint2 _37794 = uint2(_17336, _17332 + (_17336 * 1664525u));
                    uint2 _17349 = _37794 ^ (_37794 >> uint2(16u));
                    float _17137 = _17110.x;
                    float2 _12019 = float2(_11853 * 2.099999904632568359375, _4838._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _17369 = fract(_12019);
                    int2 _17372 = int2(floor(_12019));
                    float2 _17380 = (_17369 * _17369) * (float2(3.0) - (_17369 * 2.0));
                    uint2 _17425 = (uint2(_17372) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17427 = _17425.y;
                    uint _17431 = _17425.x + (_17427 * 1664525u);
                    uint2 _37795 = uint2(_17431, _17427 + (_17431 * 1664525u));
                    uint2 _17444 = _37795 ^ (_37795 >> uint2(16u));
                    uint _17446 = _17444.y;
                    uint _17450 = _17444.x + (_17446 * 1664525u);
                    uint2 _37796 = uint2(_17450, _17446 + (_17450 * 1664525u));
                    uint2 _17463 = _37796 ^ (_37796 >> uint2(16u));
                    uint2 _17477 = (uint2(_17372 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17479 = _17477.y;
                    uint _17483 = _17477.x + (_17479 * 1664525u);
                    uint2 _37797 = uint2(_17483, _17479 + (_17483 * 1664525u));
                    uint2 _17496 = _37797 ^ (_37797 >> uint2(16u));
                    uint _17498 = _17496.y;
                    uint _17502 = _17496.x + (_17498 * 1664525u);
                    uint2 _37798 = uint2(_17502, _17498 + (_17502 * 1664525u));
                    uint2 _17515 = _37798 ^ (_37798 >> uint2(16u));
                    uint2 _17529 = (uint2(_17372 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17531 = _17529.y;
                    uint _17535 = _17529.x + (_17531 * 1664525u);
                    uint2 _37799 = uint2(_17535, _17531 + (_17535 * 1664525u));
                    uint2 _17548 = _37799 ^ (_37799 >> uint2(16u));
                    uint _17550 = _17548.y;
                    uint _17554 = _17548.x + (_17550 * 1664525u);
                    uint2 _37800 = uint2(_17554, _17550 + (_17554 * 1664525u));
                    uint2 _17567 = _37800 ^ (_37800 >> uint2(16u));
                    uint2 _17581 = (uint2(_17372 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17583 = _17581.y;
                    uint _17587 = _17581.x + (_17583 * 1664525u);
                    uint2 _37801 = uint2(_17587, _17583 + (_17587 * 1664525u));
                    uint2 _17600 = _37801 ^ (_37801 >> uint2(16u));
                    uint _17602 = _17600.y;
                    uint _17606 = _17600.x + (_17602 * 1664525u);
                    uint2 _37802 = uint2(_17606, _17602 + (_17606 * 1664525u));
                    uint2 _17619 = _37802 ^ (_37802 >> uint2(16u));
                    float _17407 = _17380.x;
                    float3 _12029 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1198.sample(_1198Smplr, float2(_15449.x, (_15449.y + 1.0) * 0.5), gradient2d(_15420 * float2(1.0, 0.5), _15422 * float2(1.0, 0.5))).xyz, _1198.sample(_1198Smplr, float2(_15503.x, (_15503.y + 1.0) * 0.5), gradient2d(_15474 * float2(1.0, 0.5), _15476 * float2(1.0, 0.5))).xyz, _11876), _1198.sample(_1198Smplr, float2(_15557.x, (_15557.y + 1.0) * 0.5), gradient2d(_15528 * float2(1.0, 0.5), _15530 * float2(1.0, 0.5))).xyz, _11882), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1198.sample(_1198Smplr, float2(_15611.x, (_15611.y + 1.0) * 0.5), gradient2d(_15582 * float2(1.0, 0.5), _15584 * float2(1.0, 0.5))).xyz, _1198.sample(_1198Smplr, float2(_15665.x, (_15665.y + 1.0) * 0.5), gradient2d(_15636 * float2(1.0, 0.5), _15638 * float2(1.0, 0.5))).xyz, _11876), _1198.sample(_1198Smplr, float2(_15719.x, (_15719.y + 1.0) * 0.5), gradient2d(_15690 * float2(1.0, 0.5), _15692 * float2(1.0, 0.5))).xyz, _11882), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _11968) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _11968))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _11968) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_16923.x ^ _16923.y) >> 8u) * 5.9604644775390625e-08, float((_16975.x ^ _16975.y) >> 8u) * 5.9604644775390625e-08, _16867), mix(float((_17027.x ^ _17027.y) >> 8u) * 5.9604644775390625e-08, float((_17079.x ^ _17079.y) >> 8u) * 5.9604644775390625e-08, _16867), _16840.y)))));
                    float _12034 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_17193.x ^ _17193.y) >> 8u) * 5.9604644775390625e-08, float((_17245.x ^ _17245.y) >> 8u) * 5.9604644775390625e-08, _17137), mix(float((_17297.x ^ _17297.y) >> 8u) * 5.9604644775390625e-08, float((_17349.x ^ _17349.y) >> 8u) * 5.9604644775390625e-08, _17137), _17110.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_17463.x ^ _17463.y) >> 8u) * 5.9604644775390625e-08, float((_17515.x ^ _17515.y) >> 8u) * 5.9604644775390625e-08, _17407), mix(float((_17567.x ^ _17567.y) >> 8u) * 5.9604644775390625e-08, float((_17619.x ^ _17619.y) >> 8u) * 5.9604644775390625e-08, _17407), _17380.y) - 0.5))));
                    float _12039 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_15843.x ^ _15843.y) >> 8u) * 5.9604644775390625e-08, float((_15895.x ^ _15895.y) >> 8u) * 5.9604644775390625e-08, _15787), mix(float((_15947.x ^ _15947.y) >> 8u) * 5.9604644775390625e-08, float((_15999.x ^ _15999.y) >> 8u) * 5.9604644775390625e-08, _15787), _15760.y)) + (0.4000000059604644775390625 * mix(mix(float((_16113.x ^ _16113.y) >> 8u) * 5.9604644775390625e-08, float((_16165.x ^ _16165.y) >> 8u) * 5.9604644775390625e-08, _16057), mix(float((_16217.x ^ _16217.y) >> 8u) * 5.9604644775390625e-08, float((_16269.x ^ _16269.y) >> 8u) * 5.9604644775390625e-08, _16057), _16030.y)));
                    float3 _12052 = mix(mix(mix(_11741, _11741 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_11583 * 0.89999997615814208984375)), _13196 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_11792)), ((_12029 * (1.0 - _12034)) * (0.800000011920928955078125 + _12039)) / fast::max(_1074._m0.xyz, float3(0.0500000007450580596923828125)), float3(_11833));
                    float4 _11345 = float4(_12052, fast::max(fast::max(fast::max(_11559 * 0.949999988079071044921875, _11583 * 0.550000011920928955078125) * (((step(0.0, _11755) * step(_11755, 1.0)) * step(0.0, _11762)) * step(_11762, 1.0)), _11792 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _11833))) * select(_4838._m8, _1074._m0, bool4((_1074._m30 & 8) != 0));
                    float4 _36345;
                    if (_11316)
                    {
                        float4 _33218 = _11345;
                        _33218.w = _11345.w * (1.0 - smoothstep(_1074._m23, _1074._m24, _5095));
                        _36345 = _33218;
                    }
                    else
                    {
                        _36345 = _11345;
                    }
                    if ((isunordered(_36345.w, 0.0040000001899898052215576171875) || _36345.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11393 = mix(powr(fast::max((powr(fast::max(_36345.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5156, float3(_1074._m18))) + (_36264 * _1074._m18), float3(0.0)), float3(0.4545454680919647216796875)), _373._m6.xyz, _5209);
                    float3 _36399;
                    if (_5223)
                    {
                        float3 _17652 = fast::normalize(_4838._m0 + _10810);
                        float4 _17686 = _945.sample(_945Smplr, float3(-_17652.x, _17652.yz));
                        float _17709 = fast::max(dot(_17652, _373._m31.xyz), 0.0);
                        float _17713 = 1.0 - abs(_17652.z);
                        float _36398;
                        do
                        {
                            if (_373._m7.z <= 0.0)
                            {
                                _36398 = 0.0;
                                break;
                            }
                            float3 _17768 = fast::normalize(_17652);
                            float _17770 = _17768.z;
                            float _36397;
                            if (_17770 > 0.0)
                            {
                                _36397 = fast::clamp((fast::max(_373._m35 - _10763, 0.0) + (_373._m37 * exp((-fast::max(fast::max(_10763, _373._m35) - _373._m35, 0.0)) / _373._m37))) / (_17770 * _373._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _36397 = 1.0;
                            }
                            _36398 = (_10736 * (1.0 - smoothstep(0.0, _373._m7.z, _17770))) * mix(_36397, 1.0, _373._m36);
                            break;
                        } while(false);
                        _36399 = mix(_11393, mix((_17686.xyz * _373._m30.xyz) + (_373._m33.xyz * ((((((_17709 * _17709) * _17709) * _17709) * _17713) * _17713) + (0.5 * powr(_17709, 64.0)))), _373._m6.xyz, float3(fast::max(_36398, _373._m6.w * _373._m30.w))), float3(_36328));
                    }
                    else
                    {
                        _36399 = _11393;
                    }
                    float4 _11405 = out.m_4870;
                    float3 _11411 = mix(_11405.xyz, _36399, float3(_36345.w));
                    out.m_4870.x = _11411.x;
                    out.m_4870.y = _11411.y;
                    out.m_4870.z = _11411.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5257 = (_1074._m13 & 6291456) != 0;
            bool _5263;
            if (_5257)
            {
                _5263 = _4010._m2 >= 0;
            }
            else
            {
                _5263 = _5257;
            }
            bool _5271;
            if (_5263)
            {
                _5271 = _4010._m3 != 0;
            }
            else
            {
                _5271 = _5263;
            }
            float2 _35101;
            if (_5263)
            {
                _35101 = gl_FragCoord.xy / float2(_373._m0.zw);
            }
            else
            {
                _35101 = _35098;
            }
            float2 _35108;
            if (_5271)
            {
                float2 _33230 = _35101;
                _33230.x = 1.0 - _35101.x;
                _35108 = _33230;
            }
            else
            {
                _35108 = _35101;
            }
            bool _5303;
            if (_5263)
            {
                _5303 = (_1074._m13 & 16384) == 16384;
            }
            else
            {
                _5303 = _5263;
            }
            float2 _35109;
            if (_5303)
            {
                float3 _5309 = fast::normalize(_4838._m3);
                float3 _17855 = float3(_35098, 1.0);
                float4 _17856 = _1050.sample(_1050Smplr, _17855.xy, uint(rint(_17855.z)));
                float2 _5341 = (fast::normalize(float3x3(_4838._m4, _4838._m5, _5309) * (((_17856.xyz * 2.0) - float3(1.0)) * float3(_1074._m9, _1074._m9, 1.0))) - _5309).xy * _1074._m22;
                float _5344 = -_5341.y;
                float2 _33233 = _5341;
                _33233.y = _5344;
                float2 _35105;
                if (_5271)
                {
                    _35105 = float2(-_5341.x, _5344);
                }
                else
                {
                    _35105 = _33233;
                }
                _35109 = _35108 + _35105;
            }
            else
            {
                _35109 = _35108;
            }
            float4 _35120;
            if (_5263)
            {
                float3 _5366 = float3(_35109, float(_4010._m2));
                _35120 = float4(_5072.sample(_5072Smplr, _5366.xy, uint(rint(_5366.z))).xyz, 1.0);
            }
            else
            {
                float4 _35121;
                if ((_1074._m13 & 33554432) == 33554432)
                {
                    float3 _17926 = transpose(float3x3(_373._m2[0].xyz, _373._m2[1].xyz, _373._m2[2].xyz)) * _373._m2[3].xyz;
                    float3 _17927 = -_17926;
                    float3 _17882 = fast::normalize(_4838._m0 + _17926);
                    float3 _17887 = faceforward(fast::normalize(_4838._m1), _17882, _4838._m1);
                    float _17892 = fast::clamp(1.0 + dot(_17887, _17882), 0.0, 1.0);
                    float3 _17895 = reflect(_17882, _17887);
                    float4 _17943 = _945.sample(_945Smplr, float3(-_17895.x, _17895.yz));
                    float _17966 = fast::max(dot(_17895, _373._m31.xyz), 0.0);
                    float _17970 = 1.0 - abs(_17895.z);
                    float _35119;
                    do
                    {
                        if (_373._m7.z <= 0.0)
                        {
                            _35119 = 0.0;
                            break;
                        }
                        float3 _18025 = fast::normalize(_17895);
                        float _18027 = _18025.z;
                        float _35118;
                        if (_18027 > 0.0)
                        {
                            float _18031 = _17927.z;
                            _35118 = fast::clamp((fast::max(_373._m35 - _18031, 0.0) + (_373._m37 * exp((-fast::max(fast::max(_18031, _373._m35) - _373._m35, 0.0)) / _373._m37))) / (_18027 * _373._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _35118 = 1.0;
                        }
                        _35119 = ((_373._m6.w * _373._m34) * (1.0 - smoothstep(0.0, _373._m7.z, _18027))) * mix(_35118, 1.0, _373._m36);
                        break;
                    } while(false);
                    float3 _17954 = mix((_17943.xyz * _373._m30.xyz) + (_373._m33.xyz * ((((((_17966 * _17966) * _17966) * _17966) * _17970) * _17970) + (0.5 * powr(_17966, 64.0)))), _373._m6.xyz, float3(fast::max(_35119, _373._m6.w * _373._m30.w)));
                    _35121 = float4(_17954, mix(0.07999999821186065673828125, 1.0, (((_17892 * _17892) * _17892) * _17892) * _17892));
                }
                else
                {
                    float4 _35122;
                    if ((_1074._m13 & 67108864) == 67108864)
                    {
                        bool _5400 = (_1074._m13 & 16777216) == 16777216;
                        bool _5408;
                        if (_5400)
                        {
                            _5408 = _5095 >= _1074._m24;
                        }
                        else
                        {
                            _5408 = _5400;
                        }
                        if (_5408)
                        {
                            out.m_4870 = float4(0.0);
                            break;
                        }
                        float2 _18204 = float2(_4838._m0.x - _1074._m27, _1074._m28 - _4838._m0.y) * _1074._m29;
                        float2 _18208 = fast::clamp(_18204, float2(0.0), float2(1.0));
                        float4 _18211 = _1202.sample(_1202Smplr, _18208);
                        float2 _18213 = _4838._m0.xy * 1.7000000476837158203125;
                        float2 _18762 = fract(_18213);
                        int2 _18765 = int2(floor(_18213));
                        float2 _18773 = (_18762 * _18762) * (float2(3.0) - (_18762 * 2.0));
                        uint2 _18818 = (uint2(_18765) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18820 = _18818.y;
                        uint _18824 = _18818.x + (_18820 * 1664525u);
                        uint2 _37435 = uint2(_18824, _18820 + (_18824 * 1664525u));
                        uint2 _18837 = _37435 ^ (_37435 >> uint2(16u));
                        uint _18839 = _18837.y;
                        uint _18843 = _18837.x + (_18839 * 1664525u);
                        uint2 _37436 = uint2(_18843, _18839 + (_18843 * 1664525u));
                        uint2 _18856 = _37436 ^ (_37436 >> uint2(16u));
                        uint2 _18870 = (uint2(_18765 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18872 = _18870.y;
                        uint _18876 = _18870.x + (_18872 * 1664525u);
                        uint2 _37437 = uint2(_18876, _18872 + (_18876 * 1664525u));
                        uint2 _18889 = _37437 ^ (_37437 >> uint2(16u));
                        uint _18891 = _18889.y;
                        uint _18895 = _18889.x + (_18891 * 1664525u);
                        uint2 _37438 = uint2(_18895, _18891 + (_18895 * 1664525u));
                        uint2 _18908 = _37438 ^ (_37438 >> uint2(16u));
                        uint2 _18922 = (uint2(_18765 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18924 = _18922.y;
                        uint _18928 = _18922.x + (_18924 * 1664525u);
                        uint2 _37439 = uint2(_18928, _18924 + (_18928 * 1664525u));
                        uint2 _18941 = _37439 ^ (_37439 >> uint2(16u));
                        uint _18943 = _18941.y;
                        uint _18947 = _18941.x + (_18943 * 1664525u);
                        uint2 _37440 = uint2(_18947, _18943 + (_18947 * 1664525u));
                        uint2 _18960 = _37440 ^ (_37440 >> uint2(16u));
                        uint2 _18974 = (uint2(_18765 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18976 = _18974.y;
                        uint _18980 = _18974.x + (_18976 * 1664525u);
                        uint2 _37441 = uint2(_18980, _18976 + (_18980 * 1664525u));
                        uint2 _18993 = _37441 ^ (_37441 >> uint2(16u));
                        uint _18995 = _18993.y;
                        uint _18999 = _18993.x + (_18995 * 1664525u);
                        uint2 _37442 = uint2(_18999, _18995 + (_18999 * 1664525u));
                        uint2 _19012 = _37442 ^ (_37442 >> uint2(16u));
                        float _18800 = _18773.x;
                        float2 _18220 = (_4838._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _19032 = fract(_18220);
                        int2 _19035 = int2(floor(_18220));
                        float2 _19043 = (_19032 * _19032) * (float2(3.0) - (_19032 * 2.0));
                        uint2 _19088 = (uint2(_19035) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19090 = _19088.y;
                        uint _19094 = _19088.x + (_19090 * 1664525u);
                        uint2 _37443 = uint2(_19094, _19090 + (_19094 * 1664525u));
                        uint2 _19107 = _37443 ^ (_37443 >> uint2(16u));
                        uint _19109 = _19107.y;
                        uint _19113 = _19107.x + (_19109 * 1664525u);
                        uint2 _37444 = uint2(_19113, _19109 + (_19113 * 1664525u));
                        uint2 _19126 = _37444 ^ (_37444 >> uint2(16u));
                        uint2 _19140 = (uint2(_19035 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19142 = _19140.y;
                        uint _19146 = _19140.x + (_19142 * 1664525u);
                        uint2 _37445 = uint2(_19146, _19142 + (_19146 * 1664525u));
                        uint2 _19159 = _37445 ^ (_37445 >> uint2(16u));
                        uint _19161 = _19159.y;
                        uint _19165 = _19159.x + (_19161 * 1664525u);
                        uint2 _37446 = uint2(_19165, _19161 + (_19165 * 1664525u));
                        uint2 _19178 = _37446 ^ (_37446 >> uint2(16u));
                        uint2 _19192 = (uint2(_19035 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19194 = _19192.y;
                        uint _19198 = _19192.x + (_19194 * 1664525u);
                        uint2 _37447 = uint2(_19198, _19194 + (_19198 * 1664525u));
                        uint2 _19211 = _37447 ^ (_37447 >> uint2(16u));
                        uint _19213 = _19211.y;
                        uint _19217 = _19211.x + (_19213 * 1664525u);
                        uint2 _37448 = uint2(_19217, _19213 + (_19217 * 1664525u));
                        uint2 _19230 = _37448 ^ (_37448 >> uint2(16u));
                        uint2 _19244 = (uint2(_19035 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19246 = _19244.y;
                        uint _19250 = _19244.x + (_19246 * 1664525u);
                        uint2 _37449 = uint2(_19250, _19246 + (_19250 * 1664525u));
                        uint2 _19263 = _37449 ^ (_37449 >> uint2(16u));
                        uint _19265 = _19263.y;
                        uint _19269 = _19263.x + (_19265 * 1664525u);
                        uint2 _37450 = uint2(_19269, _19265 + (_19269 * 1664525u));
                        uint2 _19282 = _37450 ^ (_37450 >> uint2(16u));
                        float _19070 = _19043.x;
                        float _18229 = ((_18211.z * 255.0) - 128.0) * 0.25;
                        float _18232 = _18229 + (((mix(mix(float((_18856.x ^ _18856.y) >> 8u) * 5.9604644775390625e-08, float((_18908.x ^ _18908.y) >> 8u) * 5.9604644775390625e-08, _18800), mix(float((_18960.x ^ _18960.y) >> 8u) * 5.9604644775390625e-08, float((_19012.x ^ _19012.y) >> 8u) * 5.9604644775390625e-08, _18800), _18773.y) - 0.5) * 0.5) + ((mix(mix(float((_19126.x ^ _19126.y) >> 8u) * 5.9604644775390625e-08, float((_19178.x ^ _19178.y) >> 8u) * 5.9604644775390625e-08, _19070), mix(float((_19230.x ^ _19230.y) >> 8u) * 5.9604644775390625e-08, float((_19282.x ^ _19282.y) >> 8u) * 5.9604644775390625e-08, _19070), _19043.y) - 0.5) * 0.89999997615814208984375));
                        float _18235 = fast::max(fwidth(_18232), 0.0199999995529651641845703125);
                        float _18239 = _18211.x * 15.9375;
                        float _18244 = smoothstep(-_18235, _18235, _18232);
                        float2 _18248 = (_4838._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _19302 = fract(_18248);
                        int2 _19305 = int2(floor(_18248));
                        float2 _19313 = (_19302 * _19302) * (float2(3.0) - (_19302 * 2.0));
                        uint2 _19358 = (uint2(_19305) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19360 = _19358.y;
                        uint _19364 = _19358.x + (_19360 * 1664525u);
                        uint2 _37453 = uint2(_19364, _19360 + (_19364 * 1664525u));
                        uint2 _19377 = _37453 ^ (_37453 >> uint2(16u));
                        uint _19379 = _19377.y;
                        uint _19383 = _19377.x + (_19379 * 1664525u);
                        uint2 _37454 = uint2(_19383, _19379 + (_19383 * 1664525u));
                        uint2 _19396 = _37454 ^ (_37454 >> uint2(16u));
                        uint2 _19410 = (uint2(_19305 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19412 = _19410.y;
                        uint _19416 = _19410.x + (_19412 * 1664525u);
                        uint2 _37455 = uint2(_19416, _19412 + (_19416 * 1664525u));
                        uint2 _19429 = _37455 ^ (_37455 >> uint2(16u));
                        uint _19431 = _19429.y;
                        uint _19435 = _19429.x + (_19431 * 1664525u);
                        uint2 _37456 = uint2(_19435, _19431 + (_19435 * 1664525u));
                        uint2 _19448 = _37456 ^ (_37456 >> uint2(16u));
                        uint2 _19462 = (uint2(_19305 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19464 = _19462.y;
                        uint _19468 = _19462.x + (_19464 * 1664525u);
                        uint2 _37457 = uint2(_19468, _19464 + (_19468 * 1664525u));
                        uint2 _19481 = _37457 ^ (_37457 >> uint2(16u));
                        uint _19483 = _19481.y;
                        uint _19487 = _19481.x + (_19483 * 1664525u);
                        uint2 _37458 = uint2(_19487, _19483 + (_19487 * 1664525u));
                        uint2 _19500 = _37458 ^ (_37458 >> uint2(16u));
                        uint2 _19514 = (uint2(_19305 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19516 = _19514.y;
                        uint _19520 = _19514.x + (_19516 * 1664525u);
                        uint2 _37459 = uint2(_19520, _19516 + (_19520 * 1664525u));
                        uint2 _19533 = _37459 ^ (_37459 >> uint2(16u));
                        uint _19535 = _19533.y;
                        uint _19539 = _19533.x + (_19535 * 1664525u);
                        uint2 _37460 = uint2(_19539, _19535 + (_19539 * 1664525u));
                        uint2 _19552 = _37460 ^ (_37460 >> uint2(16u));
                        float _19340 = _19313.x;
                        float _19349 = mix(mix(float((_19396.x ^ _19396.y) >> 8u) * 5.9604644775390625e-08, float((_19448.x ^ _19448.y) >> 8u) * 5.9604644775390625e-08, _19340), mix(float((_19500.x ^ _19500.y) >> 8u) * 5.9604644775390625e-08, float((_19552.x ^ _19552.y) >> 8u) * 5.9604644775390625e-08, _19340), _19313.y);
                        float2 _18264 = (_4838._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _19572 = fract(_18264);
                        int2 _19575 = int2(floor(_18264));
                        float2 _19583 = (_19572 * _19572) * (float2(3.0) - (_19572 * 2.0));
                        uint2 _19628 = (uint2(_19575) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19630 = _19628.y;
                        uint _19634 = _19628.x + (_19630 * 1664525u);
                        uint2 _37461 = uint2(_19634, _19630 + (_19634 * 1664525u));
                        uint2 _19647 = _37461 ^ (_37461 >> uint2(16u));
                        uint _19649 = _19647.y;
                        uint _19653 = _19647.x + (_19649 * 1664525u);
                        uint2 _37462 = uint2(_19653, _19649 + (_19653 * 1664525u));
                        uint2 _19666 = _37462 ^ (_37462 >> uint2(16u));
                        uint2 _19680 = (uint2(_19575 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19682 = _19680.y;
                        uint _19686 = _19680.x + (_19682 * 1664525u);
                        uint2 _37463 = uint2(_19686, _19682 + (_19686 * 1664525u));
                        uint2 _19699 = _37463 ^ (_37463 >> uint2(16u));
                        uint _19701 = _19699.y;
                        uint _19705 = _19699.x + (_19701 * 1664525u);
                        uint2 _37464 = uint2(_19705, _19701 + (_19705 * 1664525u));
                        uint2 _19718 = _37464 ^ (_37464 >> uint2(16u));
                        uint2 _19732 = (uint2(_19575 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19734 = _19732.y;
                        uint _19738 = _19732.x + (_19734 * 1664525u);
                        uint2 _37465 = uint2(_19738, _19734 + (_19738 * 1664525u));
                        uint2 _19751 = _37465 ^ (_37465 >> uint2(16u));
                        uint _19753 = _19751.y;
                        uint _19757 = _19751.x + (_19753 * 1664525u);
                        uint2 _37466 = uint2(_19757, _19753 + (_19757 * 1664525u));
                        uint2 _19770 = _37466 ^ (_37466 >> uint2(16u));
                        uint2 _19784 = (uint2(_19575 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19786 = _19784.y;
                        uint _19790 = _19784.x + (_19786 * 1664525u);
                        uint2 _37467 = uint2(_19790, _19786 + (_19790 * 1664525u));
                        uint2 _19803 = _37467 ^ (_37467 >> uint2(16u));
                        uint _19805 = _19803.y;
                        uint _19809 = _19803.x + (_19805 * 1664525u);
                        uint2 _37468 = uint2(_19809, _19805 + (_19809 * 1664525u));
                        uint2 _19822 = _37468 ^ (_37468 >> uint2(16u));
                        float _19610 = _19583.x;
                        float _18268 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _19349), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _19349), _18232) * (1.0 - _18244)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_19666.x ^ _19666.y) >> 8u) * 5.9604644775390625e-08, float((_19718.x ^ _19718.y) >> 8u) * 5.9604644775390625e-08, _19610), mix(float((_19770.x ^ _19770.y) >> 8u) * 5.9604644775390625e-08, float((_19822.x ^ _19822.y) >> 8u) * 5.9604644775390625e-08, _19610), _19583.y)));
                        float2 _18270 = _4838._m0.xy * 0.23299999535083770751953125;
                        float2 _19837 = dfdx(_18270);
                        float2 _19839 = dfdy(_18270);
                        float _19844 = float(int2(_1198.get_width(), _1198.get_height()).x);
                        float _19858 = (0.5 * exp2(log2(fast::max(fast::max(length(_19837), length(_19839)) * _19844, 1.0)))) / _19844;
                        float2 _19866 = fast::clamp(fract(_18270), float2(_19858), float2(1.0 - _19858));
                        float3 _19881 = _1198.sample(_1198Smplr, float2(_19866.x, _19866.y * 0.5), gradient2d(_19837 * float2(1.0, 0.5), _19839 * float2(1.0, 0.5))).xyz;
                        float2 _18280 = (float2(_4838._m0.y, -_4838._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _19891 = dfdx(_18280);
                        float2 _19893 = dfdy(_18280);
                        float _19898 = float(int2(_1198.get_width(), _1198.get_height()).x);
                        float _19912 = (0.5 * exp2(log2(fast::max(fast::max(length(_19891), length(_19893)) * _19898, 1.0)))) / _19898;
                        float2 _19920 = fast::clamp(fract(_18280), float2(_19912), float2(1.0 - _19912));
                        float2 _18294 = float2(1.0) / float2(int2(_1202.get_width(), _1202.get_height()));
                        float2 _18299 = float2(_18294.x, 0.0);
                        float2 _18316 = float2(0.0, _18294.y);
                        float _18334 = floor((_18211.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _18355 = (_4838._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _19950 = fract(_18355);
                        int2 _19953 = int2(floor(_18355));
                        float2 _19961 = (_19950 * _19950) * (float2(3.0) - (_19950 * 2.0));
                        uint2 _20006 = (uint2(_19953) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20008 = _20006.y;
                        uint _20012 = _20006.x + (_20008 * 1664525u);
                        uint2 _37469 = uint2(_20012, _20008 + (_20012 * 1664525u));
                        uint2 _20025 = _37469 ^ (_37469 >> uint2(16u));
                        uint _20027 = _20025.y;
                        uint _20031 = _20025.x + (_20027 * 1664525u);
                        uint2 _37470 = uint2(_20031, _20027 + (_20031 * 1664525u));
                        uint2 _20044 = _37470 ^ (_37470 >> uint2(16u));
                        uint2 _20058 = (uint2(_19953 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20060 = _20058.y;
                        uint _20064 = _20058.x + (_20060 * 1664525u);
                        uint2 _37471 = uint2(_20064, _20060 + (_20064 * 1664525u));
                        uint2 _20077 = _37471 ^ (_37471 >> uint2(16u));
                        uint _20079 = _20077.y;
                        uint _20083 = _20077.x + (_20079 * 1664525u);
                        uint2 _37472 = uint2(_20083, _20079 + (_20083 * 1664525u));
                        uint2 _20096 = _37472 ^ (_37472 >> uint2(16u));
                        uint2 _20110 = (uint2(_19953 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20112 = _20110.y;
                        uint _20116 = _20110.x + (_20112 * 1664525u);
                        uint2 _37473 = uint2(_20116, _20112 + (_20116 * 1664525u));
                        uint2 _20129 = _37473 ^ (_37473 >> uint2(16u));
                        uint _20131 = _20129.y;
                        uint _20135 = _20129.x + (_20131 * 1664525u);
                        uint2 _37474 = uint2(_20135, _20131 + (_20135 * 1664525u));
                        uint2 _20148 = _37474 ^ (_37474 >> uint2(16u));
                        uint2 _20162 = (uint2(_19953 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20164 = _20162.y;
                        uint _20168 = _20162.x + (_20164 * 1664525u);
                        uint2 _37475 = uint2(_20168, _20164 + (_20168 * 1664525u));
                        uint2 _20181 = _37475 ^ (_37475 >> uint2(16u));
                        uint _20183 = _20181.y;
                        uint _20187 = _20181.x + (_20183 * 1664525u);
                        uint2 _37476 = uint2(_20187, _20183 + (_20187 * 1664525u));
                        uint2 _20200 = _37476 ^ (_37476 >> uint2(16u));
                        float _19988 = _19961.x;
                        float _18359 = ((_18239 - _18229) * ((dot(float2(_1202.sample(_1202Smplr, (_18208 + _18299)).z - _1202.sample(_1202Smplr, (_18208 - _18299)).z, _1202.sample(_1202Smplr, (_18208 - _18316)).z - _1202.sample(_1202Smplr, (_18208 + _18316)).z), float2(-sin(_18334), cos(_18334))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_20044.x ^ _20044.y) >> 8u) * 5.9604644775390625e-08, float((_20096.x ^ _20096.y) >> 8u) * 5.9604644775390625e-08, _19988), mix(float((_20148.x ^ _20148.y) >> 8u) * 5.9604644775390625e-08, float((_20200.x ^ _20200.y) >> 8u) * 5.9604644775390625e-08, _19988), _19961.y) - 0.5));
                        float _18362 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _18239);
                        float2 _18376 = (_4838._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _20220 = fract(_18376);
                        int2 _20223 = int2(floor(_18376));
                        float2 _20231 = (_20220 * _20220) * (float2(3.0) - (_20220 * 2.0));
                        uint2 _20276 = (uint2(_20223) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20278 = _20276.y;
                        uint _20282 = _20276.x + (_20278 * 1664525u);
                        uint2 _37477 = uint2(_20282, _20278 + (_20282 * 1664525u));
                        uint2 _20295 = _37477 ^ (_37477 >> uint2(16u));
                        uint _20297 = _20295.y;
                        uint _20301 = _20295.x + (_20297 * 1664525u);
                        uint2 _37478 = uint2(_20301, _20297 + (_20301 * 1664525u));
                        uint2 _20314 = _37478 ^ (_37478 >> uint2(16u));
                        uint2 _20328 = (uint2(_20223 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20330 = _20328.y;
                        uint _20334 = _20328.x + (_20330 * 1664525u);
                        uint2 _37479 = uint2(_20334, _20330 + (_20334 * 1664525u));
                        uint2 _20347 = _37479 ^ (_37479 >> uint2(16u));
                        uint _20349 = _20347.y;
                        uint _20353 = _20347.x + (_20349 * 1664525u);
                        uint2 _37480 = uint2(_20353, _20349 + (_20353 * 1664525u));
                        uint2 _20366 = _37480 ^ (_37480 >> uint2(16u));
                        uint2 _20380 = (uint2(_20223 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20382 = _20380.y;
                        uint _20386 = _20380.x + (_20382 * 1664525u);
                        uint2 _37481 = uint2(_20386, _20382 + (_20386 * 1664525u));
                        uint2 _20399 = _37481 ^ (_37481 >> uint2(16u));
                        uint _20401 = _20399.y;
                        uint _20405 = _20399.x + (_20401 * 1664525u);
                        uint2 _37482 = uint2(_20405, _20401 + (_20405 * 1664525u));
                        uint2 _20418 = _37482 ^ (_37482 >> uint2(16u));
                        uint2 _20432 = (uint2(_20223 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20434 = _20432.y;
                        uint _20438 = _20432.x + (_20434 * 1664525u);
                        uint2 _37483 = uint2(_20438, _20434 + (_20438 * 1664525u));
                        uint2 _20451 = _37483 ^ (_37483 >> uint2(16u));
                        uint _20453 = _20451.y;
                        uint _20457 = _20451.x + (_20453 * 1664525u);
                        uint2 _37484 = uint2(_20457, _20453 + (_20457 * 1664525u));
                        uint2 _20470 = _37484 ^ (_37484 >> uint2(16u));
                        float _20258 = _20231.x;
                        float2 _18391 = (_4838._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _20490 = fract(_18391);
                        int2 _20493 = int2(floor(_18391));
                        float2 _20501 = (_20490 * _20490) * (float2(3.0) - (_20490 * 2.0));
                        uint2 _20546 = (uint2(_20493) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20548 = _20546.y;
                        uint _20552 = _20546.x + (_20548 * 1664525u);
                        uint2 _37485 = uint2(_20552, _20548 + (_20552 * 1664525u));
                        uint2 _20565 = _37485 ^ (_37485 >> uint2(16u));
                        uint _20567 = _20565.y;
                        uint _20571 = _20565.x + (_20567 * 1664525u);
                        uint2 _37486 = uint2(_20571, _20567 + (_20571 * 1664525u));
                        uint2 _20584 = _37486 ^ (_37486 >> uint2(16u));
                        uint2 _20598 = (uint2(_20493 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20600 = _20598.y;
                        uint _20604 = _20598.x + (_20600 * 1664525u);
                        uint2 _37487 = uint2(_20604, _20600 + (_20604 * 1664525u));
                        uint2 _20617 = _37487 ^ (_37487 >> uint2(16u));
                        uint _20619 = _20617.y;
                        uint _20623 = _20617.x + (_20619 * 1664525u);
                        uint2 _37488 = uint2(_20623, _20619 + (_20623 * 1664525u));
                        uint2 _20636 = _37488 ^ (_37488 >> uint2(16u));
                        uint2 _20650 = (uint2(_20493 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20652 = _20650.y;
                        uint _20656 = _20650.x + (_20652 * 1664525u);
                        uint2 _37489 = uint2(_20656, _20652 + (_20656 * 1664525u));
                        uint2 _20669 = _37489 ^ (_37489 >> uint2(16u));
                        uint _20671 = _20669.y;
                        uint _20675 = _20669.x + (_20671 * 1664525u);
                        uint2 _37490 = uint2(_20675, _20671 + (_20675 * 1664525u));
                        uint2 _20688 = _37490 ^ (_37490 >> uint2(16u));
                        uint2 _20702 = (uint2(_20493 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20704 = _20702.y;
                        uint _20708 = _20702.x + (_20704 * 1664525u);
                        uint2 _37491 = uint2(_20708, _20704 + (_20708 * 1664525u));
                        uint2 _20721 = _37491 ^ (_37491 >> uint2(16u));
                        uint _20723 = _20721.y;
                        uint _20727 = _20721.x + (_20723 * 1664525u);
                        uint2 _37492 = uint2(_20727, _20723 + (_20727 * 1664525u));
                        uint2 _20740 = _37492 ^ (_37492 >> uint2(16u));
                        float _20528 = _20501.x;
                        float2 _18397 = (_4838._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _20760 = fract(_18397);
                        int2 _20763 = int2(floor(_18397));
                        float2 _20771 = (_20760 * _20760) * (float2(3.0) - (_20760 * 2.0));
                        uint2 _20816 = (uint2(_20763) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20818 = _20816.y;
                        uint _20822 = _20816.x + (_20818 * 1664525u);
                        uint2 _37493 = uint2(_20822, _20818 + (_20822 * 1664525u));
                        uint2 _20835 = _37493 ^ (_37493 >> uint2(16u));
                        uint _20837 = _20835.y;
                        uint _20841 = _20835.x + (_20837 * 1664525u);
                        uint2 _37494 = uint2(_20841, _20837 + (_20841 * 1664525u));
                        uint2 _20854 = _37494 ^ (_37494 >> uint2(16u));
                        uint2 _20868 = (uint2(_20763 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20870 = _20868.y;
                        uint _20874 = _20868.x + (_20870 * 1664525u);
                        uint2 _37495 = uint2(_20874, _20870 + (_20874 * 1664525u));
                        uint2 _20887 = _37495 ^ (_37495 >> uint2(16u));
                        uint _20889 = _20887.y;
                        uint _20893 = _20887.x + (_20889 * 1664525u);
                        uint2 _37496 = uint2(_20893, _20889 + (_20893 * 1664525u));
                        uint2 _20906 = _37496 ^ (_37496 >> uint2(16u));
                        uint2 _20920 = (uint2(_20763 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20922 = _20920.y;
                        uint _20926 = _20920.x + (_20922 * 1664525u);
                        uint2 _37497 = uint2(_20926, _20922 + (_20926 * 1664525u));
                        uint2 _20939 = _37497 ^ (_37497 >> uint2(16u));
                        uint _20941 = _20939.y;
                        uint _20945 = _20939.x + (_20941 * 1664525u);
                        uint2 _37498 = uint2(_20945, _20941 + (_20945 * 1664525u));
                        uint2 _20958 = _37498 ^ (_37498 >> uint2(16u));
                        uint2 _20972 = (uint2(_20763 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20974 = _20972.y;
                        uint _20978 = _20972.x + (_20974 * 1664525u);
                        uint2 _37499 = uint2(_20978, _20974 + (_20978 * 1664525u));
                        uint2 _20991 = _37499 ^ (_37499 >> uint2(16u));
                        uint _20993 = _20991.y;
                        uint _20997 = _20991.x + (_20993 * 1664525u);
                        uint2 _37500 = uint2(_20997, _20993 + (_20997 * 1664525u));
                        uint2 _21010 = _37500 ^ (_37500 >> uint2(16u));
                        float _20798 = _20771.x;
                        float _18414 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_18359))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _18239))) * _18362) * _18244) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_20584.x ^ _20584.y) >> 8u) * 5.9604644775390625e-08, float((_20636.x ^ _20636.y) >> 8u) * 5.9604644775390625e-08, _20528), mix(float((_20688.x ^ _20688.y) >> 8u) * 5.9604644775390625e-08, float((_20740.x ^ _20740.y) >> 8u) * 5.9604644775390625e-08, _20528), _20501.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_20854.x ^ _20854.y) >> 8u) * 5.9604644775390625e-08, float((_20906.x ^ _20906.y) >> 8u) * 5.9604644775390625e-08, _20798), mix(float((_20958.x ^ _20958.y) >> 8u) * 5.9604644775390625e-08, float((_21010.x ^ _21010.y) >> 8u) * 5.9604644775390625e-08, _20798), _20771.y)));
                        float3 _18419 = (_19881 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1198.sample(_1198Smplr, float2(_19920.x, _19920.y * 0.5), gradient2d(_19891 * float2(1.0, 0.5), _19893 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_18359 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_18359 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_20314.x ^ _20314.y) >> 8u) * 5.9604644775390625e-08, float((_20366.x ^ _20366.y) >> 8u) * 5.9604644775390625e-08, _20258), mix(float((_20418.x ^ _20418.y) >> 8u) * 5.9604644775390625e-08, float((_20470.x ^ _20470.y) >> 8u) * 5.9604644775390625e-08, _20258), _20231.y))) * _18362) * _18244)));
                        float3 _18426 = mix(_18419, _18419 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _18414));
                        float _18440 = _18204.x;
                        float _18447 = _18204.y;
                        float _18459 = _18211.w * 63.75;
                        float2 _18463 = (_4838._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _21030 = fract(_18463);
                        int2 _21033 = int2(floor(_18463));
                        float2 _21041 = (_21030 * _21030) * (float2(3.0) - (_21030 * 2.0));
                        uint2 _21086 = (uint2(_21033) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21088 = _21086.y;
                        uint _21092 = _21086.x + (_21088 * 1664525u);
                        uint2 _37502 = uint2(_21092, _21088 + (_21092 * 1664525u));
                        uint2 _21105 = _37502 ^ (_37502 >> uint2(16u));
                        uint _21107 = _21105.y;
                        uint _21111 = _21105.x + (_21107 * 1664525u);
                        uint2 _37503 = uint2(_21111, _21107 + (_21111 * 1664525u));
                        uint2 _21124 = _37503 ^ (_37503 >> uint2(16u));
                        uint2 _21138 = (uint2(_21033 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21140 = _21138.y;
                        uint _21144 = _21138.x + (_21140 * 1664525u);
                        uint2 _37504 = uint2(_21144, _21140 + (_21144 * 1664525u));
                        uint2 _21157 = _37504 ^ (_37504 >> uint2(16u));
                        uint _21159 = _21157.y;
                        uint _21163 = _21157.x + (_21159 * 1664525u);
                        uint2 _37505 = uint2(_21163, _21159 + (_21163 * 1664525u));
                        uint2 _21176 = _37505 ^ (_37505 >> uint2(16u));
                        uint2 _21190 = (uint2(_21033 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21192 = _21190.y;
                        uint _21196 = _21190.x + (_21192 * 1664525u);
                        uint2 _37506 = uint2(_21196, _21192 + (_21196 * 1664525u));
                        uint2 _21209 = _37506 ^ (_37506 >> uint2(16u));
                        uint _21211 = _21209.y;
                        uint _21215 = _21209.x + (_21211 * 1664525u);
                        uint2 _37507 = uint2(_21215, _21211 + (_21215 * 1664525u));
                        uint2 _21228 = _37507 ^ (_37507 >> uint2(16u));
                        uint2 _21242 = (uint2(_21033 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21244 = _21242.y;
                        uint _21248 = _21242.x + (_21244 * 1664525u);
                        uint2 _37508 = uint2(_21248, _21244 + (_21248 * 1664525u));
                        uint2 _21261 = _37508 ^ (_37508 >> uint2(16u));
                        uint _21263 = _21261.y;
                        uint _21267 = _21261.x + (_21263 * 1664525u);
                        uint2 _37509 = uint2(_21267, _21263 + (_21267 * 1664525u));
                        uint2 _21280 = _37509 ^ (_37509 >> uint2(16u));
                        float _21068 = _21041.x;
                        float _18466 = (mix(mix(float((_21124.x ^ _21124.y) >> 8u) * 5.9604644775390625e-08, float((_21176.x ^ _21176.y) >> 8u) * 5.9604644775390625e-08, _21068), mix(float((_21228.x ^ _21228.y) >> 8u) * 5.9604644775390625e-08, float((_21280.x ^ _21280.y) >> 8u) * 5.9604644775390625e-08, _21068), _21041.y) - 0.5) * 1.60000002384185791015625;
                        float _18477 = (1.0 - smoothstep(1.0 + _18466, 3.0 + _18466, _18459)) * (1.0 - step(60.0, _18459));
                        float3 _18489 = fast::normalize(_4838._m1);
                        float2 _18493 = (_4838._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _21300 = fract(_18493);
                        int2 _21303 = int2(floor(_18493));
                        float2 _21311 = (_21300 * _21300) * (float2(3.0) - (_21300 * 2.0));
                        uint2 _21356 = (uint2(_21303) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21358 = _21356.y;
                        uint _21362 = _21356.x + (_21358 * 1664525u);
                        uint2 _37510 = uint2(_21362, _21358 + (_21362 * 1664525u));
                        uint2 _21375 = _37510 ^ (_37510 >> uint2(16u));
                        uint _21377 = _21375.y;
                        uint _21381 = _21375.x + (_21377 * 1664525u);
                        uint2 _37511 = uint2(_21381, _21377 + (_21381 * 1664525u));
                        uint2 _21394 = _37511 ^ (_37511 >> uint2(16u));
                        uint2 _21408 = (uint2(_21303 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21410 = _21408.y;
                        uint _21414 = _21408.x + (_21410 * 1664525u);
                        uint2 _37512 = uint2(_21414, _21410 + (_21414 * 1664525u));
                        uint2 _21427 = _37512 ^ (_37512 >> uint2(16u));
                        uint _21429 = _21427.y;
                        uint _21433 = _21427.x + (_21429 * 1664525u);
                        uint2 _37513 = uint2(_21433, _21429 + (_21433 * 1664525u));
                        uint2 _21446 = _37513 ^ (_37513 >> uint2(16u));
                        uint2 _21460 = (uint2(_21303 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21462 = _21460.y;
                        uint _21466 = _21460.x + (_21462 * 1664525u);
                        uint2 _37514 = uint2(_21466, _21462 + (_21466 * 1664525u));
                        uint2 _21479 = _37514 ^ (_37514 >> uint2(16u));
                        uint _21481 = _21479.y;
                        uint _21485 = _21479.x + (_21481 * 1664525u);
                        uint2 _37515 = uint2(_21485, _21481 + (_21485 * 1664525u));
                        uint2 _21498 = _37515 ^ (_37515 >> uint2(16u));
                        uint2 _21512 = (uint2(_21303 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21514 = _21512.y;
                        uint _21518 = _21512.x + (_21514 * 1664525u);
                        uint2 _37516 = uint2(_21518, _21514 + (_21518 * 1664525u));
                        uint2 _21531 = _37516 ^ (_37516 >> uint2(16u));
                        uint _21533 = _21531.y;
                        uint _21537 = _21531.x + (_21533 * 1664525u);
                        uint2 _37517 = uint2(_21537, _21533 + (_21537 * 1664525u));
                        uint2 _21550 = _37517 ^ (_37517 >> uint2(16u));
                        float _21338 = _21311.x;
                        float2 _18500 = (_4838._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _21570 = fract(_18500);
                        int2 _21573 = int2(floor(_18500));
                        float2 _21581 = (_21570 * _21570) * (float2(3.0) - (_21570 * 2.0));
                        uint2 _21626 = (uint2(_21573) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21628 = _21626.y;
                        uint _21632 = _21626.x + (_21628 * 1664525u);
                        uint2 _37518 = uint2(_21632, _21628 + (_21632 * 1664525u));
                        uint2 _21645 = _37518 ^ (_37518 >> uint2(16u));
                        uint _21647 = _21645.y;
                        uint _21651 = _21645.x + (_21647 * 1664525u);
                        uint2 _37519 = uint2(_21651, _21647 + (_21651 * 1664525u));
                        uint2 _21664 = _37519 ^ (_37519 >> uint2(16u));
                        uint2 _21678 = (uint2(_21573 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21680 = _21678.y;
                        uint _21684 = _21678.x + (_21680 * 1664525u);
                        uint2 _37520 = uint2(_21684, _21680 + (_21684 * 1664525u));
                        uint2 _21697 = _37520 ^ (_37520 >> uint2(16u));
                        uint _21699 = _21697.y;
                        uint _21703 = _21697.x + (_21699 * 1664525u);
                        uint2 _37521 = uint2(_21703, _21699 + (_21703 * 1664525u));
                        uint2 _21716 = _37521 ^ (_37521 >> uint2(16u));
                        uint2 _21730 = (uint2(_21573 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21732 = _21730.y;
                        uint _21736 = _21730.x + (_21732 * 1664525u);
                        uint2 _37522 = uint2(_21736, _21732 + (_21736 * 1664525u));
                        uint2 _21749 = _37522 ^ (_37522 >> uint2(16u));
                        uint _21751 = _21749.y;
                        uint _21755 = _21749.x + (_21751 * 1664525u);
                        uint2 _37523 = uint2(_21755, _21751 + (_21755 * 1664525u));
                        uint2 _21768 = _37523 ^ (_37523 >> uint2(16u));
                        uint2 _21782 = (uint2(_21573 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21784 = _21782.y;
                        uint _21788 = _21782.x + (_21784 * 1664525u);
                        uint2 _37524 = uint2(_21788, _21784 + (_21788 * 1664525u));
                        uint2 _21801 = _37524 ^ (_37524 >> uint2(16u));
                        uint _21803 = _21801.y;
                        uint _21807 = _21801.x + (_21803 * 1664525u);
                        uint2 _37525 = uint2(_21807, _21803 + (_21807 * 1664525u));
                        uint2 _21820 = _37525 ^ (_37525 >> uint2(16u));
                        float _21608 = _21581.x;
                        float2 _18508 = (_4838._m0.xy * 9.0) + float2(71.0);
                        float2 _21840 = fract(_18508);
                        int2 _21843 = int2(floor(_18508));
                        float2 _21851 = (_21840 * _21840) * (float2(3.0) - (_21840 * 2.0));
                        uint2 _21896 = (uint2(_21843) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21898 = _21896.y;
                        uint _21902 = _21896.x + (_21898 * 1664525u);
                        uint2 _37526 = uint2(_21902, _21898 + (_21902 * 1664525u));
                        uint2 _21915 = _37526 ^ (_37526 >> uint2(16u));
                        uint _21917 = _21915.y;
                        uint _21921 = _21915.x + (_21917 * 1664525u);
                        uint2 _37527 = uint2(_21921, _21917 + (_21921 * 1664525u));
                        uint2 _21934 = _37527 ^ (_37527 >> uint2(16u));
                        uint2 _21948 = (uint2(_21843 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21950 = _21948.y;
                        uint _21954 = _21948.x + (_21950 * 1664525u);
                        uint2 _37528 = uint2(_21954, _21950 + (_21954 * 1664525u));
                        uint2 _21967 = _37528 ^ (_37528 >> uint2(16u));
                        uint _21969 = _21967.y;
                        uint _21973 = _21967.x + (_21969 * 1664525u);
                        uint2 _37529 = uint2(_21973, _21969 + (_21973 * 1664525u));
                        uint2 _21986 = _37529 ^ (_37529 >> uint2(16u));
                        uint2 _22000 = (uint2(_21843 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22002 = _22000.y;
                        uint _22006 = _22000.x + (_22002 * 1664525u);
                        uint2 _37530 = uint2(_22006, _22002 + (_22006 * 1664525u));
                        uint2 _22019 = _37530 ^ (_37530 >> uint2(16u));
                        uint _22021 = _22019.y;
                        uint _22025 = _22019.x + (_22021 * 1664525u);
                        uint2 _37531 = uint2(_22025, _22021 + (_22025 * 1664525u));
                        uint2 _22038 = _37531 ^ (_37531 >> uint2(16u));
                        uint2 _22052 = (uint2(_21843 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22054 = _22052.y;
                        uint _22058 = _22052.x + (_22054 * 1664525u);
                        uint2 _37532 = uint2(_22058, _22054 + (_22058 * 1664525u));
                        uint2 _22071 = _37532 ^ (_37532 >> uint2(16u));
                        uint _22073 = _22071.y;
                        uint _22077 = _22071.x + (_22073 * 1664525u);
                        uint2 _37533 = uint2(_22077, _22073 + (_22077 * 1664525u));
                        uint2 _22090 = _37533 ^ (_37533 >> uint2(16u));
                        float _21878 = _21851.x;
                        float _18512 = (((mix(mix(float((_21394.x ^ _21394.y) >> 8u) * 5.9604644775390625e-08, float((_21446.x ^ _21446.y) >> 8u) * 5.9604644775390625e-08, _21338), mix(float((_21498.x ^ _21498.y) >> 8u) * 5.9604644775390625e-08, float((_21550.x ^ _21550.y) >> 8u) * 5.9604644775390625e-08, _21338), _21311.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_21664.x ^ _21664.y) >> 8u) * 5.9604644775390625e-08, float((_21716.x ^ _21716.y) >> 8u) * 5.9604644775390625e-08, _21608), mix(float((_21768.x ^ _21768.y) >> 8u) * 5.9604644775390625e-08, float((_21820.x ^ _21820.y) >> 8u) * 5.9604644775390625e-08, _21608), _21581.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_21934.x ^ _21934.y) >> 8u) * 5.9604644775390625e-08, float((_21986.x ^ _21986.y) >> 8u) * 5.9604644775390625e-08, _21878), mix(float((_22038.x ^ _22038.y) >> 8u) * 5.9604644775390625e-08, float((_22090.x ^ _22090.y) >> 8u) * 5.9604644775390625e-08, _21878), _21851.y) - 0.5) * 0.02999999932944774627685546875);
                        float _18515 = _18489.z;
                        float _18518 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _18515 + fast::clamp(_18512, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _18522 = powr(abs(_18489.xy), float2(4.0));
                        float2 _18531 = _18522 / float2((_18522.x + _18522.y) + 9.9999997473787516355514526367188e-05);
                        float _18537 = _18531.x;
                        float _18538 = mix(_4838._m0.y, _4838._m0.x, _18537);
                        float2 _18549 = float2(_4838._m0.xz);
                        float2 _18550 = _18549 * 0.20000000298023223876953125;
                        float2 _22105 = dfdx(_18550);
                        float2 _22107 = dfdy(_18550);
                        float _22112 = float(int2(_1198.get_width(), _1198.get_height()).x);
                        float _22126 = (0.5 * exp2(log2(fast::max(fast::max(length(_22105), length(_22107)) * _22112, 1.0)))) / _22112;
                        float2 _22134 = fast::clamp(fract(_18550), float2(_22126), float2(1.0 - _22126));
                        float2 _18556 = float2(_4838._m0.yz);
                        float2 _18557 = _18556 * 0.20000000298023223876953125;
                        float2 _22159 = dfdx(_18557);
                        float2 _22161 = dfdy(_18557);
                        float _22166 = float(int2(_1198.get_width(), _1198.get_height()).x);
                        float _22180 = (0.5 * exp2(log2(fast::max(fast::max(length(_22159), length(_22161)) * _22166, 1.0)))) / _22166;
                        float2 _22188 = fast::clamp(fract(_18557), float2(_22180), float2(1.0 - _22180));
                        float3 _18561 = float3(_18537);
                        float2 _18564 = _4838._m0.xy * 0.20000000298023223876953125;
                        float2 _22213 = dfdx(_18564);
                        float2 _22215 = dfdy(_18564);
                        float _22220 = float(int2(_1198.get_width(), _1198.get_height()).x);
                        float _22234 = (0.5 * exp2(log2(fast::max(fast::max(length(_22213), length(_22215)) * _22220, 1.0)))) / _22220;
                        float2 _22242 = fast::clamp(fract(_18564), float2(_22234), float2(1.0 - _22234));
                        float3 _18567 = float3(smoothstep(0.5, 0.800000011920928955078125, _18515));
                        float2 _18576 = (_18549 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22267 = dfdx(_18576);
                        float2 _22269 = dfdy(_18576);
                        float _22274 = float(int2(_1198.get_width(), _1198.get_height()).x);
                        float _22288 = (0.5 * exp2(log2(fast::max(fast::max(length(_22267), length(_22269)) * _22274, 1.0)))) / _22274;
                        float2 _22296 = fast::clamp(fract(_18576), float2(_22288), float2(1.0 - _22288));
                        float2 _18585 = (_18556 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22321 = dfdx(_18585);
                        float2 _22323 = dfdy(_18585);
                        float _22328 = float(int2(_1198.get_width(), _1198.get_height()).x);
                        float _22342 = (0.5 * exp2(log2(fast::max(fast::max(length(_22321), length(_22323)) * _22328, 1.0)))) / _22328;
                        float2 _22350 = fast::clamp(fract(_18585), float2(_22342), float2(1.0 - _22342));
                        float2 _18594 = (_4838._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22375 = dfdx(_18594);
                        float2 _22377 = dfdy(_18594);
                        float _22382 = float(int2(_1198.get_width(), _1198.get_height()).x);
                        float _22396 = (0.5 * exp2(log2(fast::max(fast::max(length(_22375), length(_22377)) * _22382, 1.0)))) / _22382;
                        float2 _22404 = fast::clamp(fract(_18594), float2(_22396), float2(1.0 - _22396));
                        float2 _18602 = (_4838._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _22434 = fract(_18602);
                        int2 _22437 = int2(floor(_18602));
                        float2 _22445 = (_22434 * _22434) * (float2(3.0) - (_22434 * 2.0));
                        uint2 _22490 = (uint2(_22437) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22492 = _22490.y;
                        uint _22496 = _22490.x + (_22492 * 1664525u);
                        uint2 _37534 = uint2(_22496, _22492 + (_22496 * 1664525u));
                        uint2 _22509 = _37534 ^ (_37534 >> uint2(16u));
                        uint _22511 = _22509.y;
                        uint _22515 = _22509.x + (_22511 * 1664525u);
                        uint2 _37535 = uint2(_22515, _22511 + (_22515 * 1664525u));
                        uint2 _22528 = _37535 ^ (_37535 >> uint2(16u));
                        uint2 _22542 = (uint2(_22437 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22544 = _22542.y;
                        uint _22548 = _22542.x + (_22544 * 1664525u);
                        uint2 _37536 = uint2(_22548, _22544 + (_22548 * 1664525u));
                        uint2 _22561 = _37536 ^ (_37536 >> uint2(16u));
                        uint _22563 = _22561.y;
                        uint _22567 = _22561.x + (_22563 * 1664525u);
                        uint2 _37537 = uint2(_22567, _22563 + (_22567 * 1664525u));
                        uint2 _22580 = _37537 ^ (_37537 >> uint2(16u));
                        uint2 _22594 = (uint2(_22437 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22596 = _22594.y;
                        uint _22600 = _22594.x + (_22596 * 1664525u);
                        uint2 _37538 = uint2(_22600, _22596 + (_22600 * 1664525u));
                        uint2 _22613 = _37538 ^ (_37538 >> uint2(16u));
                        uint _22615 = _22613.y;
                        uint _22619 = _22613.x + (_22615 * 1664525u);
                        uint2 _37539 = uint2(_22619, _22615 + (_22619 * 1664525u));
                        uint2 _22632 = _37539 ^ (_37539 >> uint2(16u));
                        uint2 _22646 = (uint2(_22437 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22648 = _22646.y;
                        uint _22652 = _22646.x + (_22648 * 1664525u);
                        uint2 _37540 = uint2(_22652, _22648 + (_22652 * 1664525u));
                        uint2 _22665 = _37540 ^ (_37540 >> uint2(16u));
                        uint _22667 = _22665.y;
                        uint _22671 = _22665.x + (_22667 * 1664525u);
                        uint2 _37541 = uint2(_22671, _22667 + (_22671 * 1664525u));
                        uint2 _22684 = _37541 ^ (_37541 >> uint2(16u));
                        float _22472 = _22445.x;
                        float2 _18615 = (float2(_4838._m0.x + _4838._m0.y, _4838._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _22704 = fract(_18615);
                        int2 _22707 = int2(floor(_18615));
                        float2 _22715 = (_22704 * _22704) * (float2(3.0) - (_22704 * 2.0));
                        uint2 _22760 = (uint2(_22707) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22762 = _22760.y;
                        uint _22766 = _22760.x + (_22762 * 1664525u);
                        uint2 _37542 = uint2(_22766, _22762 + (_22766 * 1664525u));
                        uint2 _22779 = _37542 ^ (_37542 >> uint2(16u));
                        uint _22781 = _22779.y;
                        uint _22785 = _22779.x + (_22781 * 1664525u);
                        uint2 _37543 = uint2(_22785, _22781 + (_22785 * 1664525u));
                        uint2 _22798 = _37543 ^ (_37543 >> uint2(16u));
                        uint2 _22812 = (uint2(_22707 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22814 = _22812.y;
                        uint _22818 = _22812.x + (_22814 * 1664525u);
                        uint2 _37544 = uint2(_22818, _22814 + (_22818 * 1664525u));
                        uint2 _22831 = _37544 ^ (_37544 >> uint2(16u));
                        uint _22833 = _22831.y;
                        uint _22837 = _22831.x + (_22833 * 1664525u);
                        uint2 _37545 = uint2(_22837, _22833 + (_22837 * 1664525u));
                        uint2 _22850 = _37545 ^ (_37545 >> uint2(16u));
                        uint2 _22864 = (uint2(_22707 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22866 = _22864.y;
                        uint _22870 = _22864.x + (_22866 * 1664525u);
                        uint2 _37546 = uint2(_22870, _22866 + (_22870 * 1664525u));
                        uint2 _22883 = _37546 ^ (_37546 >> uint2(16u));
                        uint _22885 = _22883.y;
                        uint _22889 = _22883.x + (_22885 * 1664525u);
                        uint2 _37547 = uint2(_22889, _22885 + (_22889 * 1664525u));
                        uint2 _22902 = _37547 ^ (_37547 >> uint2(16u));
                        uint2 _22916 = (uint2(_22707 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22918 = _22916.y;
                        uint _22922 = _22916.x + (_22918 * 1664525u);
                        uint2 _37548 = uint2(_22922, _22918 + (_22922 * 1664525u));
                        uint2 _22935 = _37548 ^ (_37548 >> uint2(16u));
                        uint _22937 = _22935.y;
                        uint _22941 = _22935.x + (_22937 * 1664525u);
                        uint2 _37549 = uint2(_22941, _22937 + (_22941 * 1664525u));
                        uint2 _22954 = _37549 ^ (_37549 >> uint2(16u));
                        float _22742 = _22715.x;
                        float2 _18638 = float2(_18538 * 0.17000000178813934326171875, _4838._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _22974 = fract(_18638);
                        int2 _22977 = int2(floor(_18638));
                        float2 _22985 = (_22974 * _22974) * (float2(3.0) - (_22974 * 2.0));
                        uint2 _23030 = (uint2(_22977) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23032 = _23030.y;
                        uint _23036 = _23030.x + (_23032 * 1664525u);
                        uint2 _37550 = uint2(_23036, _23032 + (_23036 * 1664525u));
                        uint2 _23049 = _37550 ^ (_37550 >> uint2(16u));
                        uint _23051 = _23049.y;
                        uint _23055 = _23049.x + (_23051 * 1664525u);
                        uint2 _37551 = uint2(_23055, _23051 + (_23055 * 1664525u));
                        uint2 _23068 = _37551 ^ (_37551 >> uint2(16u));
                        uint2 _23082 = (uint2(_22977 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23084 = _23082.y;
                        uint _23088 = _23082.x + (_23084 * 1664525u);
                        uint2 _37552 = uint2(_23088, _23084 + (_23088 * 1664525u));
                        uint2 _23101 = _37552 ^ (_37552 >> uint2(16u));
                        uint _23103 = _23101.y;
                        uint _23107 = _23101.x + (_23103 * 1664525u);
                        uint2 _37553 = uint2(_23107, _23103 + (_23107 * 1664525u));
                        uint2 _23120 = _37553 ^ (_37553 >> uint2(16u));
                        uint2 _23134 = (uint2(_22977 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23136 = _23134.y;
                        uint _23140 = _23134.x + (_23136 * 1664525u);
                        uint2 _37554 = uint2(_23140, _23136 + (_23140 * 1664525u));
                        uint2 _23153 = _37554 ^ (_37554 >> uint2(16u));
                        uint _23155 = _23153.y;
                        uint _23159 = _23153.x + (_23155 * 1664525u);
                        uint2 _37555 = uint2(_23159, _23155 + (_23159 * 1664525u));
                        uint2 _23172 = _37555 ^ (_37555 >> uint2(16u));
                        uint2 _23186 = (uint2(_22977 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23188 = _23186.y;
                        uint _23192 = _23186.x + (_23188 * 1664525u);
                        uint2 _37556 = uint2(_23192, _23188 + (_23192 * 1664525u));
                        uint2 _23205 = _37556 ^ (_37556 >> uint2(16u));
                        uint _23207 = _23205.y;
                        uint _23211 = _23205.x + (_23207 * 1664525u);
                        uint2 _37557 = uint2(_23211, _23207 + (_23211 * 1664525u));
                        uint2 _23224 = _37557 ^ (_37557 >> uint2(16u));
                        float _23012 = _22985.x;
                        float2 _18649 = float2(_18538 * 0.300000011920928955078125, 3.0);
                        float2 _23244 = fract(_18649);
                        int2 _23247 = int2(floor(_18649));
                        float2 _23255 = (_23244 * _23244) * (float2(3.0) - (_23244 * 2.0));
                        uint2 _23300 = (uint2(_23247) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23302 = _23300.y;
                        uint _23306 = _23300.x + (_23302 * 1664525u);
                        uint2 _37558 = uint2(_23306, _23302 + (_23306 * 1664525u));
                        uint2 _23319 = _37558 ^ (_37558 >> uint2(16u));
                        uint _23321 = _23319.y;
                        uint _23325 = _23319.x + (_23321 * 1664525u);
                        uint2 _37559 = uint2(_23325, _23321 + (_23325 * 1664525u));
                        uint2 _23338 = _37559 ^ (_37559 >> uint2(16u));
                        uint2 _23352 = (uint2(_23247 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23354 = _23352.y;
                        uint _23358 = _23352.x + (_23354 * 1664525u);
                        uint2 _37560 = uint2(_23358, _23354 + (_23358 * 1664525u));
                        uint2 _23371 = _37560 ^ (_37560 >> uint2(16u));
                        uint _23373 = _23371.y;
                        uint _23377 = _23371.x + (_23373 * 1664525u);
                        uint2 _37561 = uint2(_23377, _23373 + (_23377 * 1664525u));
                        uint2 _23390 = _37561 ^ (_37561 >> uint2(16u));
                        uint2 _23404 = (uint2(_23247 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23406 = _23404.y;
                        uint _23410 = _23404.x + (_23406 * 1664525u);
                        uint2 _37562 = uint2(_23410, _23406 + (_23410 * 1664525u));
                        uint2 _23423 = _37562 ^ (_37562 >> uint2(16u));
                        uint _23425 = _23423.y;
                        uint _23429 = _23423.x + (_23425 * 1664525u);
                        uint2 _37563 = uint2(_23429, _23425 + (_23429 * 1664525u));
                        uint2 _23442 = _37563 ^ (_37563 >> uint2(16u));
                        uint2 _23456 = (uint2(_23247 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23458 = _23456.y;
                        uint _23462 = _23456.x + (_23458 * 1664525u);
                        uint2 _37564 = uint2(_23462, _23458 + (_23462 * 1664525u));
                        uint2 _23475 = _37564 ^ (_37564 >> uint2(16u));
                        uint _23477 = _23475.y;
                        uint _23481 = _23475.x + (_23477 * 1664525u);
                        uint2 _37565 = uint2(_23481, _23477 + (_23481 * 1664525u));
                        uint2 _23494 = _37565 ^ (_37565 >> uint2(16u));
                        float _23282 = _23255.x;
                        float _18653 = fract(((_4838._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_23068.x ^ _23068.y) >> 8u) * 5.9604644775390625e-08, float((_23120.x ^ _23120.y) >> 8u) * 5.9604644775390625e-08, _23012), mix(float((_23172.x ^ _23172.y) >> 8u) * 5.9604644775390625e-08, float((_23224.x ^ _23224.y) >> 8u) * 5.9604644775390625e-08, _23012), _22985.y))) + (0.5 * mix(mix(float((_23338.x ^ _23338.y) >> 8u) * 5.9604644775390625e-08, float((_23390.x ^ _23390.y) >> 8u) * 5.9604644775390625e-08, _23282), mix(float((_23442.x ^ _23442.y) >> 8u) * 5.9604644775390625e-08, float((_23494.x ^ _23494.y) >> 8u) * 5.9604644775390625e-08, _23282), _23255.y)));
                        float2 _18662 = float2(_18538 * 0.3300000131130218505859375, _4838._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _23514 = fract(_18662);
                        int2 _23517 = int2(floor(_18662));
                        float2 _23525 = (_23514 * _23514) * (float2(3.0) - (_23514 * 2.0));
                        uint2 _23570 = (uint2(_23517) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23572 = _23570.y;
                        uint _23576 = _23570.x + (_23572 * 1664525u);
                        uint2 _37566 = uint2(_23576, _23572 + (_23576 * 1664525u));
                        uint2 _23589 = _37566 ^ (_37566 >> uint2(16u));
                        uint _23591 = _23589.y;
                        uint _23595 = _23589.x + (_23591 * 1664525u);
                        uint2 _37567 = uint2(_23595, _23591 + (_23595 * 1664525u));
                        uint2 _23608 = _37567 ^ (_37567 >> uint2(16u));
                        uint2 _23622 = (uint2(_23517 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23624 = _23622.y;
                        uint _23628 = _23622.x + (_23624 * 1664525u);
                        uint2 _37568 = uint2(_23628, _23624 + (_23628 * 1664525u));
                        uint2 _23641 = _37568 ^ (_37568 >> uint2(16u));
                        uint _23643 = _23641.y;
                        uint _23647 = _23641.x + (_23643 * 1664525u);
                        uint2 _37569 = uint2(_23647, _23643 + (_23647 * 1664525u));
                        uint2 _23660 = _37569 ^ (_37569 >> uint2(16u));
                        uint2 _23674 = (uint2(_23517 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23676 = _23674.y;
                        uint _23680 = _23674.x + (_23676 * 1664525u);
                        uint2 _37570 = uint2(_23680, _23676 + (_23680 * 1664525u));
                        uint2 _23693 = _37570 ^ (_37570 >> uint2(16u));
                        uint _23695 = _23693.y;
                        uint _23699 = _23693.x + (_23695 * 1664525u);
                        uint2 _37571 = uint2(_23699, _23695 + (_23699 * 1664525u));
                        uint2 _23712 = _37571 ^ (_37571 >> uint2(16u));
                        uint2 _23726 = (uint2(_23517 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23728 = _23726.y;
                        uint _23732 = _23726.x + (_23728 * 1664525u);
                        uint2 _37572 = uint2(_23732, _23728 + (_23732 * 1664525u));
                        uint2 _23745 = _37572 ^ (_37572 >> uint2(16u));
                        uint _23747 = _23745.y;
                        uint _23751 = _23745.x + (_23747 * 1664525u);
                        uint2 _37573 = uint2(_23751, _23747 + (_23751 * 1664525u));
                        uint2 _23764 = _37573 ^ (_37573 >> uint2(16u));
                        float _23552 = _23525.x;
                        float2 _18690 = float2((_18538 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4838._m0.z), _4838._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _23784 = fract(_18690);
                        int2 _23787 = int2(floor(_18690));
                        float2 _23795 = (_23784 * _23784) * (float2(3.0) - (_23784 * 2.0));
                        uint2 _23840 = (uint2(_23787) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23842 = _23840.y;
                        uint _23846 = _23840.x + (_23842 * 1664525u);
                        uint2 _37574 = uint2(_23846, _23842 + (_23846 * 1664525u));
                        uint2 _23859 = _37574 ^ (_37574 >> uint2(16u));
                        uint _23861 = _23859.y;
                        uint _23865 = _23859.x + (_23861 * 1664525u);
                        uint2 _37575 = uint2(_23865, _23861 + (_23865 * 1664525u));
                        uint2 _23878 = _37575 ^ (_37575 >> uint2(16u));
                        uint2 _23892 = (uint2(_23787 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23894 = _23892.y;
                        uint _23898 = _23892.x + (_23894 * 1664525u);
                        uint2 _37576 = uint2(_23898, _23894 + (_23898 * 1664525u));
                        uint2 _23911 = _37576 ^ (_37576 >> uint2(16u));
                        uint _23913 = _23911.y;
                        uint _23917 = _23911.x + (_23913 * 1664525u);
                        uint2 _37577 = uint2(_23917, _23913 + (_23917 * 1664525u));
                        uint2 _23930 = _37577 ^ (_37577 >> uint2(16u));
                        uint2 _23944 = (uint2(_23787 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23946 = _23944.y;
                        uint _23950 = _23944.x + (_23946 * 1664525u);
                        uint2 _37578 = uint2(_23950, _23946 + (_23950 * 1664525u));
                        uint2 _23963 = _37578 ^ (_37578 >> uint2(16u));
                        uint _23965 = _23963.y;
                        uint _23969 = _23963.x + (_23965 * 1664525u);
                        uint2 _37579 = uint2(_23969, _23965 + (_23969 * 1664525u));
                        uint2 _23982 = _37579 ^ (_37579 >> uint2(16u));
                        uint2 _23996 = (uint2(_23787 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23998 = _23996.y;
                        uint _24002 = _23996.x + (_23998 * 1664525u);
                        uint2 _37580 = uint2(_24002, _23998 + (_24002 * 1664525u));
                        uint2 _24015 = _37580 ^ (_37580 >> uint2(16u));
                        uint _24017 = _24015.y;
                        uint _24021 = _24015.x + (_24017 * 1664525u);
                        uint2 _37581 = uint2(_24021, _24017 + (_24021 * 1664525u));
                        uint2 _24034 = _37581 ^ (_37581 >> uint2(16u));
                        float _23822 = _23795.x;
                        float2 _18704 = float2(_18538 * 2.099999904632568359375, _4838._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _24054 = fract(_18704);
                        int2 _24057 = int2(floor(_18704));
                        float2 _24065 = (_24054 * _24054) * (float2(3.0) - (_24054 * 2.0));
                        uint2 _24110 = (uint2(_24057) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24112 = _24110.y;
                        uint _24116 = _24110.x + (_24112 * 1664525u);
                        uint2 _37582 = uint2(_24116, _24112 + (_24116 * 1664525u));
                        uint2 _24129 = _37582 ^ (_37582 >> uint2(16u));
                        uint _24131 = _24129.y;
                        uint _24135 = _24129.x + (_24131 * 1664525u);
                        uint2 _37583 = uint2(_24135, _24131 + (_24135 * 1664525u));
                        uint2 _24148 = _37583 ^ (_37583 >> uint2(16u));
                        uint2 _24162 = (uint2(_24057 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24164 = _24162.y;
                        uint _24168 = _24162.x + (_24164 * 1664525u);
                        uint2 _37584 = uint2(_24168, _24164 + (_24168 * 1664525u));
                        uint2 _24181 = _37584 ^ (_37584 >> uint2(16u));
                        uint _24183 = _24181.y;
                        uint _24187 = _24181.x + (_24183 * 1664525u);
                        uint2 _37585 = uint2(_24187, _24183 + (_24187 * 1664525u));
                        uint2 _24200 = _37585 ^ (_37585 >> uint2(16u));
                        uint2 _24214 = (uint2(_24057 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24216 = _24214.y;
                        uint _24220 = _24214.x + (_24216 * 1664525u);
                        uint2 _37586 = uint2(_24220, _24216 + (_24220 * 1664525u));
                        uint2 _24233 = _37586 ^ (_37586 >> uint2(16u));
                        uint _24235 = _24233.y;
                        uint _24239 = _24233.x + (_24235 * 1664525u);
                        uint2 _37587 = uint2(_24239, _24235 + (_24239 * 1664525u));
                        uint2 _24252 = _37587 ^ (_37587 >> uint2(16u));
                        uint2 _24266 = (uint2(_24057 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24268 = _24266.y;
                        uint _24272 = _24266.x + (_24268 * 1664525u);
                        uint2 _37588 = uint2(_24272, _24268 + (_24272 * 1664525u));
                        uint2 _24285 = _37588 ^ (_37588 >> uint2(16u));
                        uint _24287 = _24285.y;
                        uint _24291 = _24285.x + (_24287 * 1664525u);
                        uint2 _37589 = uint2(_24291, _24287 + (_24291 * 1664525u));
                        uint2 _24304 = _37589 ^ (_37589 >> uint2(16u));
                        float _24092 = _24065.x;
                        float3 _18714 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1198.sample(_1198Smplr, float2(_22134.x, (_22134.y + 1.0) * 0.5), gradient2d(_22105 * float2(1.0, 0.5), _22107 * float2(1.0, 0.5))).xyz, _1198.sample(_1198Smplr, float2(_22188.x, (_22188.y + 1.0) * 0.5), gradient2d(_22159 * float2(1.0, 0.5), _22161 * float2(1.0, 0.5))).xyz, _18561), _1198.sample(_1198Smplr, float2(_22242.x, (_22242.y + 1.0) * 0.5), gradient2d(_22213 * float2(1.0, 0.5), _22215 * float2(1.0, 0.5))).xyz, _18567), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1198.sample(_1198Smplr, float2(_22296.x, (_22296.y + 1.0) * 0.5), gradient2d(_22267 * float2(1.0, 0.5), _22269 * float2(1.0, 0.5))).xyz, _1198.sample(_1198Smplr, float2(_22350.x, (_22350.y + 1.0) * 0.5), gradient2d(_22321 * float2(1.0, 0.5), _22323 * float2(1.0, 0.5))).xyz, _18561), _1198.sample(_1198Smplr, float2(_22404.x, (_22404.y + 1.0) * 0.5), gradient2d(_22375 * float2(1.0, 0.5), _22377 * float2(1.0, 0.5))).xyz, _18567), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _18653) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _18653))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _18653) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_23608.x ^ _23608.y) >> 8u) * 5.9604644775390625e-08, float((_23660.x ^ _23660.y) >> 8u) * 5.9604644775390625e-08, _23552), mix(float((_23712.x ^ _23712.y) >> 8u) * 5.9604644775390625e-08, float((_23764.x ^ _23764.y) >> 8u) * 5.9604644775390625e-08, _23552), _23525.y)))));
                        float _18719 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_23878.x ^ _23878.y) >> 8u) * 5.9604644775390625e-08, float((_23930.x ^ _23930.y) >> 8u) * 5.9604644775390625e-08, _23822), mix(float((_23982.x ^ _23982.y) >> 8u) * 5.9604644775390625e-08, float((_24034.x ^ _24034.y) >> 8u) * 5.9604644775390625e-08, _23822), _23795.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_24148.x ^ _24148.y) >> 8u) * 5.9604644775390625e-08, float((_24200.x ^ _24200.y) >> 8u) * 5.9604644775390625e-08, _24092), mix(float((_24252.x ^ _24252.y) >> 8u) * 5.9604644775390625e-08, float((_24304.x ^ _24304.y) >> 8u) * 5.9604644775390625e-08, _24092), _24065.y) - 0.5))));
                        float _18724 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_22528.x ^ _22528.y) >> 8u) * 5.9604644775390625e-08, float((_22580.x ^ _22580.y) >> 8u) * 5.9604644775390625e-08, _22472), mix(float((_22632.x ^ _22632.y) >> 8u) * 5.9604644775390625e-08, float((_22684.x ^ _22684.y) >> 8u) * 5.9604644775390625e-08, _22472), _22445.y)) + (0.4000000059604644775390625 * mix(mix(float((_22798.x ^ _22798.y) >> 8u) * 5.9604644775390625e-08, float((_22850.x ^ _22850.y) >> 8u) * 5.9604644775390625e-08, _22742), mix(float((_22902.x ^ _22902.y) >> 8u) * 5.9604644775390625e-08, float((_22954.x ^ _22954.y) >> 8u) * 5.9604644775390625e-08, _22742), _22715.y)));
                        float3 _18737 = mix(mix(mix(_18426, _18426 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_18268 * 0.89999997615814208984375)), _19881 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_18477)), ((_18714 * (1.0 - _18719)) * (0.800000011920928955078125 + _18724)) / fast::max(_1074._m0.xyz, float3(0.0500000007450580596923828125)), float3(_18518));
                        float _18741 = fast::max(fast::max(fast::max(_18244 * 0.949999988079071044921875, _18268 * 0.550000011920928955078125) * (((step(0.0, _18440) * step(_18440, 1.0)) * step(0.0, _18447)) * step(_18447, 1.0)), _18477 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _18518));
                        if ((_18741 * _4838._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_4870 = float4(0.0);
                            break;
                        }
                        _35122 = float4(_18737, _18741);
                    }
                    else
                    {
                        float4 _35110;
                        do
                        {
                            if ((_1074._m13 & 2048) == 2048)
                            {
                                _35110 = mix(_1198.sample(_1198Smplr, _35109), _1202.sample(_1202Smplr, _35109), float4(_1074._m20));
                                break;
                            }
                            _35110 = _1198.sample(_1198Smplr, _35109);
                            break;
                        } while(false);
                        _35122 = _35110;
                    }
                    _35121 = _35122;
                }
                _35120 = _35121;
            }
            float4 _5439 = _35120 * _4838._m8;
            float4 _35125;
            if (_373._m26 == 2)
            {
                float3 _35123;
                do
                {
                    int3 _24395 = clamp(int3(floor(((_4838._m0 - _373._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_373._m5._m3.xyz) - int3(1));
                    int _24422 = (((((_24395.z * int(_373._m5._m3.y)) + _24395.y) * int(_373._m5._m3.x)) + _24395.x) * 2) + 1;
                    if (_1388._m0[_24422] < 3)
                    {
                        _35123 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1388._m0[_24422] < 6)
                        {
                            _35123 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1388._m0[_24422] < 9)
                            {
                                _35123 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _35123 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _24344 = _35123 * (0.5 + dot(_5439.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _34738 = _5439;
                _34738.x = _24344.x;
                _34738.y = _24344.y;
                _34738.z = _24344.z;
                _35125 = _34738;
            }
            else
            {
                _35125 = _5439;
            }
            out.m_4870 = _35125;
            if ((_1074._m13 & 65536) == 65536)
            {
                float _24441 = _5095 - _373._m17;
                float _24443 = fast::clamp(_24441 * 0.0078125, 0.0, 1.0);
                float3 _35426;
                float3 _35427;
                float3 _35432;
                if (_24443 < 1.0)
                {
                    float4 _35354;
                    float3 _35355;
                    if ((_1074._m13 & 131072) == 131072)
                    {
                        _35355 = fast::normalize(_4838._m3);
                        _35354 = float4(_35125.xyz, powr(1.0 + _1074._m10, 4.0));
                    }
                    else
                    {
                        float3 _24575 = float3(_35098, 1.0);
                        float3 _24586 = float3(_1074._m9, _1074._m9, 1.0);
                        float3 _24609 = float3(_35098, 2.0);
                        float4 _24610 = _1050.sample(_1050Smplr, _24609.xy, uint(rint(_24609.z)));
                        float2 _24631;
                        _24631.x = _1050.calculate_clamped_lod(_1050Smplr, _35098);
                        _24631.y = _1050.calculate_unclamped_lod(_1050Smplr, _35098);
                        float _24653 = powr(1.0 + (_1074._m10 * _24610.w), 4.0);
                        _35355 = fast::normalize(float3x3(_4838._m4, _4838._m5, _4838._m3) * (((_1050.sample(_1050Smplr, _24575.xy, uint(rint(_24575.z))).xyz * 2.0) - float3(1.0)) * _24586));
                        _35354 = float4(_24610.xyz, _24653 * fast::min(1.0 / (1.0 + (_24653 * ((1.0 / fast::clamp(length(((_1050.sample(_1050Smplr, _24575.xy, uint(rint(_24575.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _24586), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_24653 * ((1.0 / fast::clamp(length(((_1050.sample(_1050Smplr, _24575.xy, uint(rint(_24575.z)), level(fast::max(1.0, _24631.x))).xyz * 2.0) - float3(1.0)) * _24586), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _24709 = powr(fast::max(_35354.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _24562 = _24709.x;
                    float4 _34745;
                    _34745.x = _24562;
                    float _24564 = _24709.y;
                    _34745.y = _24564;
                    float _24566 = _24709.z;
                    _34745.z = _24566;
                    float _24717 = fract(sin(dot(_4838._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _24455 = sin(_24717);
                    float _24457 = cos(_24717);
                    float3 _24832 = fast::normalize(_4838._m1);
                    float _24853 = 0.5 * _24832.z;
                    float4 _24891 = _1477.sample(_1477Smplr, _4838._m7);
                    float4 _24898 = _1477.sample(_1477Smplr, _4838._m7);
                    float _24863 = fast::max(0.25, _24891.y) * (1.0 - (_24898.x * _373._m16));
                    float3 _35357;
                    _35357 = float3(0.0);
                    for (int _35356 = 0; _35356 < _373._m27; )
                    {
                        float3 _24951 = (_373._m29[_35356]._m1.xyz * _373._m29[_35356]._m1.w) * _373._m13;
                        _35357 += (powr(fast::max(mix(float3(dot(_24951, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _24951, float3(_373._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_373._m29[_35356]._m0.z, 0.0));
                        _35356++;
                        continue;
                    }
                    float3 _24886 = (powr(fast::max((powr(float3(2.0) + _945.sample(_945Smplr, _24832, level(6.0)).xyz, float3(2.0)) * float3(_373._m12)) * _24863, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _24853)) + (((_35357 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_24863), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _24853));
                    float3 _35369;
                    float3 _35372;
                    if (_373._m23 == 0)
                    {
                        int3 _24992 = clamp(int3(floor(((_4838._m0 - _373._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_373._m5._m3.xyz) - int3(1));
                        int _25013 = ((((_24992.z * int(_373._m5._m3.y)) + _24992.y) * int(_373._m5._m3.x)) + _24992.x) * 2;
                        int _25019 = _25013 + 1;
                        float3 _35370;
                        float3 _35373;
                        _35373 = float3(0.0);
                        _35370 = float3(0.0);
                        float3 _36112;
                        float3 _36113;
                        for (int _35358 = 0; _35358 < _1388._m0[_25019]; _35373 = _36113, _35370 = _36112, _35358++)
                        {
                            int _24762 = _1388._m0[_25013] + _35358;
                            do
                            {
                                float3 _25060 = _3973._m1[_1405._m0[_24762]]._m0.xyz - _4838._m0;
                                float _25069 = fast::clamp(1.0 - (length(_25060) / _3973._m1[_1405._m0[_24762]]._m0.w), 0.0, 1.0);
                                if (_25069 <= 0.0)
                                {
                                    _36113 = _35373;
                                    _36112 = _35370;
                                    break;
                                }
                                float3 _25083 = fast::normalize(_373._m2 * float4(_25060, 0.0)).xyz;
                                bool _25094 = _1074._m13 != 0;
                                float _25098 = dot(_25083, _35355);
                                float _35928;
                                if ((((_1074._m7 & 112) != int(0u)) || ((_1074._m7 & 8) != int(0u))) || _25094)
                                {
                                    _35928 = abs(_25098);
                                }
                                else
                                {
                                    _35928 = fast::max(0.0, _25098);
                                }
                                if ((_25069 * _35928) <= 0.0)
                                {
                                    _36113 = _35373;
                                    _36112 = _35370;
                                    break;
                                }
                                float3 _25191 = (_3973._m1[_1405._m0[_24762]]._m1.xyz * _3973._m1[_1405._m0[_24762]]._m1.w) * _373._m13;
                                float3 _25204 = powr(fast::max(mix(float3(dot(_25191, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _25191, float3(_373._m14)) * _25069, float3(0.0)), float3(2.2000000476837158203125));
                                float _35986;
                                do
                                {
                                    if (_3973._m1[_1405._m0[_24762]]._m2.x < 0.0)
                                    {
                                        _35986 = 1.0;
                                        break;
                                    }
                                    float2 _25267 = float2(int2(_3109.get_width(), _3109.get_height()));
                                    float2 _25274 = _3973._m1[_1405._m0[_24762]]._m2 / _25267;
                                    float3 _25284 = _4838._m0 - _3973._m1[_1405._m0[_24762]]._m0.xyz;
                                    float _25296 = ((_3973._m1[_1405._m0[_24762]]._m0.w * 3.0) * (length(_25284) / _3973._m1[_1405._m0[_24762]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _25318 = (_4838._m0 + ((_4838._m1 * _25296) * (1.0 - fast::max(dot(_4838._m1, fast::normalize(-_25284)), 0.0)))) - _3973._m1[_1405._m0[_24762]]._m0.xyz;
                                    float _25324 = length(_25318) / _3973._m1[_1405._m0[_24762]]._m0.w;
                                    float3 _25455 = abs(_25318);
                                    float _25457 = _25455.x;
                                    float _25459 = _25455.y;
                                    bool _25460 = _25457 >= _25459;
                                    bool _25468;
                                    if (_25460)
                                    {
                                        _25468 = _25457 >= _25455.z;
                                    }
                                    else
                                    {
                                        _25468 = _25460;
                                    }
                                    int _35931;
                                    if (_25468)
                                    {
                                        _35931 = (_25318.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _25494 = _25459 >= _25457;
                                        bool _25502;
                                        if (_25494)
                                        {
                                            _25502 = _25459 >= _25455.z;
                                        }
                                        else
                                        {
                                            _25502 = _25494;
                                        }
                                        int _35933;
                                        if (_25502)
                                        {
                                            _35933 = (_25318.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35933 = (_25318.z > 0.0) ? 4 : 5;
                                        }
                                        _35931 = _35933;
                                    }
                                    float3 _35936;
                                    float3 _35941;
                                    if (_35931 == 0)
                                    {
                                        _35941 = float3(0.0, -1.0, 0.0);
                                        _35936 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35937;
                                        float3 _35942;
                                        if (_35931 == 1)
                                        {
                                            _35942 = float3(0.0, -1.0, 0.0);
                                            _35937 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35938;
                                            float3 _35943;
                                            if (_35931 == 2)
                                            {
                                                _35943 = float3(0.0, 0.0, 1.0);
                                                _35938 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _25566 = _35931 == 3;
                                                float3 _35939;
                                                if (_25566)
                                                {
                                                    _35939 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35939 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35931 == 4));
                                                }
                                                _35943 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_25566));
                                                _35938 = _35939;
                                            }
                                            _35942 = _35943;
                                            _35937 = _35938;
                                        }
                                        _35941 = _35942;
                                        _35936 = _35937;
                                    }
                                    float2 _25336 = float2(0.5) / _25267;
                                    float2 _25339 = _25274 + _25336;
                                    float2 _25345 = (_25274 + float2(0.03125)) - _25336;
                                    float _25352 = _25069 * fast::clamp(1.0 - (_5095 * 0.00048828125), 0.0, 1.0);
                                    int _35946;
                                    if (_25352 > 0.300000011920928955078125)
                                    {
                                        _35946 = 1;
                                    }
                                    else
                                    {
                                        _35946 = (_25352 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _25365 = max(1, (_373._m18 / _35946));
                                    float _35948;
                                    _35948 = 0.0;
                                    float _25439;
                                    for (int _35947 = 0; _35947 < _25365; _35948 = _25439, _35947++)
                                    {
                                        float3 _25411 = _25318 + (((_35936 * ((_24457 * _3374[_35947].x) - (_24455 * _3374[_35947].y))) - (_35941 * ((_24455 * _3374[_35947].x) + (_24457 * _3374[_35947].y)))) * _25296);
                                        float3 _25583 = abs(_25411);
                                        float _25585 = _25583.x;
                                        float _25587 = _25583.y;
                                        bool _25588 = _25585 >= _25587;
                                        bool _25596;
                                        if (_25588)
                                        {
                                            _25596 = _25585 >= _25583.z;
                                        }
                                        else
                                        {
                                            _25596 = _25588;
                                        }
                                        float _35949;
                                        float _35954;
                                        float _35959;
                                        int _35964;
                                        if (_25596)
                                        {
                                            bool _25602 = _25411.x > 0.0;
                                            float _35950;
                                            if (_25602)
                                            {
                                                _35950 = -_25411.z;
                                            }
                                            else
                                            {
                                                _35950 = _25411.z;
                                            }
                                            _35964 = _25602 ? 0 : 1;
                                            _35959 = _25585;
                                            _35954 = -_25411.y;
                                            _35949 = _35950;
                                        }
                                        else
                                        {
                                            bool _25622 = _25587 >= _25585;
                                            bool _25630;
                                            if (_25622)
                                            {
                                                _25630 = _25587 >= _25583.z;
                                            }
                                            else
                                            {
                                                _25630 = _25622;
                                            }
                                            float _35951;
                                            float _35956;
                                            float _35961;
                                            int _35966;
                                            if (_25630)
                                            {
                                                bool _25636 = _25411.y > 0.0;
                                                float _35957;
                                                if (_25636)
                                                {
                                                    _35957 = _25411.z;
                                                }
                                                else
                                                {
                                                    _35957 = -_25411.z;
                                                }
                                                _35966 = _25636 ? 2 : 3;
                                                _35961 = _25587;
                                                _35956 = _35957;
                                                _35951 = _25411.x;
                                            }
                                            else
                                            {
                                                bool _25654 = _25411.z > 0.0;
                                                float _35953;
                                                if (_25654)
                                                {
                                                    _35953 = _25411.x;
                                                }
                                                else
                                                {
                                                    _35953 = -_25411.x;
                                                }
                                                _35966 = _25654 ? 4 : 5;
                                                _35961 = _25583.z;
                                                _35956 = -_25411.y;
                                                _35951 = _35953;
                                            }
                                            _35964 = _35966;
                                            _35959 = _35961;
                                            _35954 = _35956;
                                            _35949 = _35951;
                                        }
                                        float2 _25679 = (float2(_35949, _35954) / float2(2.0 * _35959)) + float2(0.5);
                                        _25679.y = 1.0 - _25679.y;
                                        float3 _25435 = float3(fast::clamp(_25274 + (_25679 * float2(0.03125)), _25339, _25345), _25324);
                                        float _35969;
                                        do
                                        {
                                            if (_35964 == 0)
                                            {
                                                _35969 = _3109.sample_compare(_3109Smplr, _25435.xy, _25324);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35964 == 1)
                                                {
                                                    _35969 = _3120.sample_compare(_3120Smplr, _25435.xy, _25324);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35964 == 2)
                                                    {
                                                        _35969 = _3131.sample_compare(_3131Smplr, _25435.xy, _25324);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35964 == 3)
                                                        {
                                                            _35969 = _3142.sample_compare(_3142Smplr, _25435.xy, _25324);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35964 == 4)
                                                            {
                                                                _35969 = _3153.sample_compare(_3153Smplr, _25435.xy, _25324);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35969 = _3160.sample_compare(_3160Smplr, _25435.xy, _25324);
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
                                        _25439 = _35948 + _35969;
                                    }
                                    _35986 = _35948 / float(_25365);
                                    break;
                                } while(false);
                                if (_35986 <= 0.0)
                                {
                                    _36113 = _35373;
                                    _36112 = _35370;
                                    break;
                                }
                                bool _25131 = !_25094;
                                bool _25137;
                                if (_25131)
                                {
                                    _25137 = _373._m19 != 0;
                                }
                                else
                                {
                                    _25137 = _25131;
                                }
                                float _36099;
                                if (_25137)
                                {
                                    float _36066;
                                    do
                                    {
                                        float3 _25773 = fast::normalize(float3(dot(_25083, _4838._m4), dot(_25083, _4838._m5), dot(_25083, _4838._m3)));
                                        float2 _25786 = ((_25773.xy / float2(fast::max(_25773.z, 0.100000001490116119384765625))) * _5678) * _5678;
                                        float _25792 = length(_25786) / exp2(_5100.y);
                                        float _25894 = fast::clamp((_25792 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_25894 <= 0.0)
                                        {
                                            _36066 = 1.0;
                                            break;
                                        }
                                        float3 _25901 = float3(_35098, 1.0);
                                        float4 _25903 = _1050.sample(_1050Smplr, _25901.xy, uint(rint(_25901.z)), level(_5100.y));
                                        float _25904 = _25903.w;
                                        float _25805 = 1.0 - _25904;
                                        float _25808 = _25894 * _25805;
                                        float _25825 = fast::clamp(ceil(((_25792 * _25808) * 2.0) * _373._m21), 1.0, 16.0 * _373._m21);
                                        float3 _25842 = float3((_25786 * _25808) * (float2(1.0) / float2(int3(_1050.get_width(), _1050.get_height(), _1050.get_array_size()).xy)), _25805) / float3(_25825);
                                        float _36061;
                                        float3 _36064;
                                        _36064 = float3(_35098, _25904);
                                        _36061 = 0.0;
                                        int _36060 = 0;
                                        for (;;)
                                        {
                                            bool _25854 = _36060 < int(_25825);
                                            bool _25860;
                                            if (_25854)
                                            {
                                                _25860 = (_36061 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _25860 = _25854;
                                            }
                                            if (_25860)
                                            {
                                                float3 _25864 = _36064 + _25842;
                                                float3 _25911 = float3(_25864.xy, 1.0);
                                                _36064 = _25864;
                                                _36061 = fast::max(_36061, _1050.sample(_1050Smplr, _25911.xy, uint(rint(_25911.z)), level(_5100.y)).w - _25864.z);
                                                _36060++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _36066 = fast::clamp(1.0 - (_36061 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _25144 = _35986 * _36066;
                                    if (_25144 <= 0.0)
                                    {
                                        _36113 = _35373;
                                        _36112 = _35370;
                                        break;
                                    }
                                    _36099 = _25144;
                                }
                                else
                                {
                                    _36099 = _35986;
                                }
                                float3 _25929 = fast::normalize(_25083 + _5091);
                                float _25940 = 1.0 - fast::clamp(dot(_25929, _5091), 0.0, 1.0);
                                float _25943 = _25940 * _25940;
                                _36113 = _35373 + ((_25204 * _35928) * _36099);
                                _36112 = _35370 + (((_25204 * _36099) * (_34745.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_24562, fast::max(_24564, _24566)), 0.0, 1.0)) - _34745.xyz) * ((_25943 * _25943) * _25940)))) * ((((_35354.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_25929, _35355)), _35354.w)) * _35928));
                                break;
                            } while(false);
                        }
                        _35372 = _35373;
                        _35369 = _35370;
                    }
                    else
                    {
                        _35372 = float3(0.0);
                        _35369 = float3(0.0);
                    }
                    float3 _35368;
                    float3 _35371;
                    _35371 = _35372;
                    _35368 = _35369;
                    spvUnsafeArray<uint4, 4> _24730;
                    float3 _37028;
                    float3 _37029;
                    for (int _35359 = 0; _35359 < _4003._m0; _35371 = _37029, _35368 = _37028, _35359++)
                    {
                        _24730[0] = _4010._m1[0u];
                        _24730[1] = _4010._m1[1u];
                        _24730[2] = _4010._m1[2u];
                        _24730[3] = _4010._m1[3u];
                        if ((_24730[_35359 >> 7][(_35359 >> 5) & 3] & (1u << uint(_35359 & 31))) != 0u)
                        {
                            float3 _35895;
                            float3 _35896;
                            do
                            {
                                float3 _26031 = _4003._m1[_35359]._m0.xyz - _4838._m0;
                                float _26040 = fast::clamp(1.0 - (length(_26031) / _4003._m1[_35359]._m0.w), 0.0, 1.0);
                                if (_26040 <= 0.0)
                                {
                                    _35896 = _35371;
                                    _35895 = _35368;
                                    break;
                                }
                                float3 _26054 = fast::normalize(_373._m2 * float4(_26031, 0.0)).xyz;
                                bool _26065 = _1074._m13 != 0;
                                float _26069 = dot(_26054, _35355);
                                float _35711;
                                if ((((_1074._m7 & 112) != int(0u)) || ((_1074._m7 & 8) != int(0u))) || _26065)
                                {
                                    _35711 = abs(_26069);
                                }
                                else
                                {
                                    _35711 = fast::max(0.0, _26069);
                                }
                                if ((_26040 * _35711) <= 0.0)
                                {
                                    _35896 = _35371;
                                    _35895 = _35368;
                                    break;
                                }
                                float3 _26162 = (_4003._m1[_35359]._m1.xyz * _4003._m1[_35359]._m1.w) * _373._m13;
                                float3 _26175 = powr(fast::max(mix(float3(dot(_26162, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26162, float3(_373._m14)) * _26040, float3(0.0)), float3(2.2000000476837158203125));
                                float _35769;
                                do
                                {
                                    if (_4003._m1[_35359]._m2.x < 0.0)
                                    {
                                        _35769 = 1.0;
                                        break;
                                    }
                                    float2 _26238 = float2(int2(_3109.get_width(), _3109.get_height()));
                                    float2 _26245 = _4003._m1[_35359]._m2 / _26238;
                                    float3 _26255 = _4838._m0 - _4003._m1[_35359]._m0.xyz;
                                    float _26267 = ((_4003._m1[_35359]._m0.w * 3.0) * (length(_26255) / _4003._m1[_35359]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _26289 = (_4838._m0 + ((_4838._m1 * _26267) * (1.0 - fast::max(dot(_4838._m1, fast::normalize(-_26255)), 0.0)))) - _4003._m1[_35359]._m0.xyz;
                                    float _26295 = length(_26289) / _4003._m1[_35359]._m0.w;
                                    float3 _26426 = abs(_26289);
                                    float _26428 = _26426.x;
                                    float _26430 = _26426.y;
                                    bool _26431 = _26428 >= _26430;
                                    bool _26439;
                                    if (_26431)
                                    {
                                        _26439 = _26428 >= _26426.z;
                                    }
                                    else
                                    {
                                        _26439 = _26431;
                                    }
                                    int _35714;
                                    if (_26439)
                                    {
                                        _35714 = (_26289.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _26465 = _26430 >= _26428;
                                        bool _26473;
                                        if (_26465)
                                        {
                                            _26473 = _26430 >= _26426.z;
                                        }
                                        else
                                        {
                                            _26473 = _26465;
                                        }
                                        int _35716;
                                        if (_26473)
                                        {
                                            _35716 = (_26289.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35716 = (_26289.z > 0.0) ? 4 : 5;
                                        }
                                        _35714 = _35716;
                                    }
                                    float3 _35719;
                                    float3 _35724;
                                    if (_35714 == 0)
                                    {
                                        _35724 = float3(0.0, -1.0, 0.0);
                                        _35719 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35720;
                                        float3 _35725;
                                        if (_35714 == 1)
                                        {
                                            _35725 = float3(0.0, -1.0, 0.0);
                                            _35720 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35721;
                                            float3 _35726;
                                            if (_35714 == 2)
                                            {
                                                _35726 = float3(0.0, 0.0, 1.0);
                                                _35721 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _26537 = _35714 == 3;
                                                float3 _35722;
                                                if (_26537)
                                                {
                                                    _35722 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35722 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35714 == 4));
                                                }
                                                _35726 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_26537));
                                                _35721 = _35722;
                                            }
                                            _35725 = _35726;
                                            _35720 = _35721;
                                        }
                                        _35724 = _35725;
                                        _35719 = _35720;
                                    }
                                    float2 _26307 = float2(0.5) / _26238;
                                    float2 _26310 = _26245 + _26307;
                                    float2 _26316 = (_26245 + float2(0.03125)) - _26307;
                                    float _26323 = _26040 * fast::clamp(1.0 - (_5095 * 0.00048828125), 0.0, 1.0);
                                    int _35729;
                                    if (_26323 > 0.300000011920928955078125)
                                    {
                                        _35729 = 1;
                                    }
                                    else
                                    {
                                        _35729 = (_26323 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _26336 = max(1, (_373._m18 / _35729));
                                    float _35731;
                                    _35731 = 0.0;
                                    float _26410;
                                    for (int _35730 = 0; _35730 < _26336; _35731 = _26410, _35730++)
                                    {
                                        float3 _26382 = _26289 + (((_35719 * ((_24457 * _3374[_35730].x) - (_24455 * _3374[_35730].y))) - (_35724 * ((_24455 * _3374[_35730].x) + (_24457 * _3374[_35730].y)))) * _26267);
                                        float3 _26554 = abs(_26382);
                                        float _26556 = _26554.x;
                                        float _26558 = _26554.y;
                                        bool _26559 = _26556 >= _26558;
                                        bool _26567;
                                        if (_26559)
                                        {
                                            _26567 = _26556 >= _26554.z;
                                        }
                                        else
                                        {
                                            _26567 = _26559;
                                        }
                                        float _35732;
                                        float _35737;
                                        float _35742;
                                        int _35747;
                                        if (_26567)
                                        {
                                            bool _26573 = _26382.x > 0.0;
                                            float _35733;
                                            if (_26573)
                                            {
                                                _35733 = -_26382.z;
                                            }
                                            else
                                            {
                                                _35733 = _26382.z;
                                            }
                                            _35747 = _26573 ? 0 : 1;
                                            _35742 = _26556;
                                            _35737 = -_26382.y;
                                            _35732 = _35733;
                                        }
                                        else
                                        {
                                            bool _26593 = _26558 >= _26556;
                                            bool _26601;
                                            if (_26593)
                                            {
                                                _26601 = _26558 >= _26554.z;
                                            }
                                            else
                                            {
                                                _26601 = _26593;
                                            }
                                            float _35734;
                                            float _35739;
                                            float _35744;
                                            int _35749;
                                            if (_26601)
                                            {
                                                bool _26607 = _26382.y > 0.0;
                                                float _35740;
                                                if (_26607)
                                                {
                                                    _35740 = _26382.z;
                                                }
                                                else
                                                {
                                                    _35740 = -_26382.z;
                                                }
                                                _35749 = _26607 ? 2 : 3;
                                                _35744 = _26558;
                                                _35739 = _35740;
                                                _35734 = _26382.x;
                                            }
                                            else
                                            {
                                                bool _26625 = _26382.z > 0.0;
                                                float _35736;
                                                if (_26625)
                                                {
                                                    _35736 = _26382.x;
                                                }
                                                else
                                                {
                                                    _35736 = -_26382.x;
                                                }
                                                _35749 = _26625 ? 4 : 5;
                                                _35744 = _26554.z;
                                                _35739 = -_26382.y;
                                                _35734 = _35736;
                                            }
                                            _35747 = _35749;
                                            _35742 = _35744;
                                            _35737 = _35739;
                                            _35732 = _35734;
                                        }
                                        float2 _26650 = (float2(_35732, _35737) / float2(2.0 * _35742)) + float2(0.5);
                                        _26650.y = 1.0 - _26650.y;
                                        float3 _26406 = float3(fast::clamp(_26245 + (_26650 * float2(0.03125)), _26310, _26316), _26295);
                                        float _35752;
                                        do
                                        {
                                            if (_35747 == 0)
                                            {
                                                _35752 = _3109.sample_compare(_3109Smplr, _26406.xy, _26295);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35747 == 1)
                                                {
                                                    _35752 = _3120.sample_compare(_3120Smplr, _26406.xy, _26295);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35747 == 2)
                                                    {
                                                        _35752 = _3131.sample_compare(_3131Smplr, _26406.xy, _26295);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35747 == 3)
                                                        {
                                                            _35752 = _3142.sample_compare(_3142Smplr, _26406.xy, _26295);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35747 == 4)
                                                            {
                                                                _35752 = _3153.sample_compare(_3153Smplr, _26406.xy, _26295);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35752 = _3160.sample_compare(_3160Smplr, _26406.xy, _26295);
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
                                        _26410 = _35731 + _35752;
                                    }
                                    _35769 = _35731 / float(_26336);
                                    break;
                                } while(false);
                                if (_35769 <= 0.0)
                                {
                                    _35896 = _35371;
                                    _35895 = _35368;
                                    break;
                                }
                                bool _26102 = !_26065;
                                bool _26108;
                                if (_26102)
                                {
                                    _26108 = _373._m19 != 0;
                                }
                                else
                                {
                                    _26108 = _26102;
                                }
                                float _35882;
                                if (_26108)
                                {
                                    float _35849;
                                    do
                                    {
                                        float3 _26744 = fast::normalize(float3(dot(_26054, _4838._m4), dot(_26054, _4838._m5), dot(_26054, _4838._m3)));
                                        float2 _26757 = ((_26744.xy / float2(fast::max(_26744.z, 0.100000001490116119384765625))) * _5678) * _5678;
                                        float _26763 = length(_26757) / exp2(_5100.y);
                                        float _26865 = fast::clamp((_26763 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_26865 <= 0.0)
                                        {
                                            _35849 = 1.0;
                                            break;
                                        }
                                        float3 _26872 = float3(_35098, 1.0);
                                        float4 _26874 = _1050.sample(_1050Smplr, _26872.xy, uint(rint(_26872.z)), level(_5100.y));
                                        float _26875 = _26874.w;
                                        float _26776 = 1.0 - _26875;
                                        float _26779 = _26865 * _26776;
                                        float _26796 = fast::clamp(ceil(((_26763 * _26779) * 2.0) * _373._m21), 1.0, 16.0 * _373._m21);
                                        float3 _26813 = float3((_26757 * _26779) * (float2(1.0) / float2(int3(_1050.get_width(), _1050.get_height(), _1050.get_array_size()).xy)), _26776) / float3(_26796);
                                        float _35844;
                                        float3 _35847;
                                        _35847 = float3(_35098, _26875);
                                        _35844 = 0.0;
                                        int _35843 = 0;
                                        for (;;)
                                        {
                                            bool _26825 = _35843 < int(_26796);
                                            bool _26831;
                                            if (_26825)
                                            {
                                                _26831 = (_35844 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _26831 = _26825;
                                            }
                                            if (_26831)
                                            {
                                                float3 _26835 = _35847 + _26813;
                                                float3 _26882 = float3(_26835.xy, 1.0);
                                                _35847 = _26835;
                                                _35844 = fast::max(_35844, _1050.sample(_1050Smplr, _26882.xy, uint(rint(_26882.z)), level(_5100.y)).w - _26835.z);
                                                _35843++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35849 = fast::clamp(1.0 - (_35844 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _26115 = _35769 * _35849;
                                    if (_26115 <= 0.0)
                                    {
                                        _35896 = _35371;
                                        _35895 = _35368;
                                        break;
                                    }
                                    _35882 = _26115;
                                }
                                else
                                {
                                    _35882 = _35769;
                                }
                                float3 _26900 = fast::normalize(_26054 + _5091);
                                float _26911 = 1.0 - fast::clamp(dot(_26900, _5091), 0.0, 1.0);
                                float _26914 = _26911 * _26911;
                                _35896 = _35371 + ((_26175 * _35711) * _35882);
                                _35895 = _35368 + (((_26175 * _35882) * (_34745.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_24562, fast::max(_24564, _24566)), 0.0, 1.0)) - _34745.xyz) * ((_26914 * _26914) * _26911)))) * ((((_35354.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_26900, _35355)), _35354.w)) * _35711));
                                break;
                            } while(false);
                            _37029 = _35896;
                            _37028 = _35895;
                        }
                        else
                        {
                            _37029 = _35371;
                            _37028 = _35368;
                        }
                    }
                    float3 _35422;
                    do
                    {
                        float4 _27048 = _1462.sample(_1462Smplr, _4838._m7);
                        float3 _27056 = ((_27048.xyz * 2.0) - float3(1.0)) * _373._m15;
                        float _26974 = length(_27056);
                        if (_26974 == 0.0)
                        {
                            _35422 = _35371;
                            break;
                        }
                        float _27000 = _26974 * ((dot(_4838._m3, fast::normalize(float3x3(_373._m2[0].xyz, _373._m2[1].xyz, _373._m2[2].xyz) * _27056)) < (-0.25)) ? 0.25 : 1.0);
                        if (_27000 == 0.0)
                        {
                            _35422 = _35371;
                            break;
                        }
                        float3 _27016 = (_4838._m0 * 0.0500000007450580596923828125) + float3(float(_373._m11) * 0.0005000000237487256526947021484375);
                        float3 _27071 = floor(_27016);
                        float3 _27074 = _27016 - _27071;
                        float3 _27082 = (_27074 * _27074) * (float3(3.0) - (_27074 * 2.0));
                        float3 _27156 = fract(_27071 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27165 = _27156 + float3(dot(_27156, _27156.yxz + float3(19.1900005340576171875)));
                        float _27167 = _27165.x;
                        float _27169 = _27165.y;
                        float _27172 = _27165.z;
                        float3 _27199 = fract((_27071 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27208 = _27199 + float3(dot(_27199, _27199.yxz + float3(19.1900005340576171875)));
                        float _27210 = _27208.x;
                        float _27212 = _27208.y;
                        float _27215 = _27208.z;
                        float _27096 = _27082.x;
                        float3 _27242 = fract((_27071 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27251 = _27242 + float3(dot(_27242, _27242.yxz + float3(19.1900005340576171875)));
                        float _27253 = _27251.x;
                        float _27255 = _27251.y;
                        float _27258 = _27251.z;
                        float3 _27285 = fract((_27071 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27294 = _27285 + float3(dot(_27285, _27285.yxz + float3(19.1900005340576171875)));
                        float _27296 = _27294.x;
                        float _27298 = _27294.y;
                        float _27301 = _27294.z;
                        float _27114 = _27082.z;
                        float3 _27328 = fract((_27071 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27337 = _27328 + float3(dot(_27328, _27328.yxz + float3(19.1900005340576171875)));
                        float _27339 = _27337.x;
                        float _27341 = _27337.y;
                        float _27344 = _27337.z;
                        float3 _27371 = fract((_27071 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27380 = _27371 + float3(dot(_27371, _27371.yxz + float3(19.1900005340576171875)));
                        float _27382 = _27380.x;
                        float _27384 = _27380.y;
                        float _27387 = _27380.z;
                        float3 _27414 = fract((_27071 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27423 = _27414 + float3(dot(_27414, _27414.yxz + float3(19.1900005340576171875)));
                        float _27425 = _27423.x;
                        float _27427 = _27423.y;
                        float _27430 = _27423.z;
                        float3 _27457 = fract((_27071 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27466 = _27457 + float3(dot(_27457, _27457.yxz + float3(19.1900005340576171875)));
                        float _27468 = _27466.x;
                        float _27470 = _27466.y;
                        float _27473 = _27466.z;
                        float _27151 = mix(mix(mix(dot(_27074, float3(-1.0) + (fract(float3((_27167 + _27169) * _27172, (_27167 + _27172) * _27169, (_27169 + _27172) * _27167)) * 2.0)), dot(_27074 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_27210 + _27212) * _27215, (_27210 + _27215) * _27212, (_27212 + _27215) * _27210)) * 2.0)), _27096), mix(dot(_27074 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_27253 + _27255) * _27258, (_27253 + _27258) * _27255, (_27255 + _27258) * _27253)) * 2.0)), dot(_27074 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_27296 + _27298) * _27301, (_27296 + _27301) * _27298, (_27298 + _27301) * _27296)) * 2.0)), _27096), _27114), mix(mix(dot(_27074 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_27339 + _27341) * _27344, (_27339 + _27344) * _27341, (_27341 + _27344) * _27339)) * 2.0)), dot(_27074 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_27382 + _27384) * _27387, (_27382 + _27387) * _27384, (_27384 + _27387) * _27382)) * 2.0)), _27096), mix(dot(_27074 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_27425 + _27427) * _27430, (_27425 + _27430) * _27427, (_27427 + _27430) * _27425)) * 2.0)), dot(_27074 - float3(1.0), float3(-1.0) + (fract(float3((_27468 + _27470) * _27473, (_27468 + _27473) * _27470, (_27470 + _27473) * _27468)) * 2.0)), _27096), _27114), _27082.y);
                        _35422 = _35371 + fast::max(float3(0.0), ((_24886 + _35371) * _27000) * fast::clamp(powr(1.019999980926513671875 - abs(_27151), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _27524 = (_1074._m7 & 112) != int(0u);
                    bool _27528 = (_1074._m7 & 8) != int(0u);
                    bool _27531 = _1074._m13 != 0;
                    float _27670 = 1.0 - fast::clamp(_24441 * 0.001953125, 0.0, 1.0);
                    float3 _35424;
                    float3 _35425;
                    _35425 = _35422;
                    _35424 = _35368;
                    float3 _37042;
                    float3 _37043;
                    float _37198;
                    float _35572;
                    for (int _35423 = 0; _35423 < _373._m27; _35572 = _37198, _35425 = _37043, _35424 = _37042, _35423++)
                    {
                        float3 _27553 = fast::normalize(_373._m2 * float4(_373._m29[_35423]._m0.xyz, 0.0)).xyz;
                        float _27557 = dot(_27553, _35355);
                        float _35540;
                        if ((_27524 || _27528) || _27531)
                        {
                            _35540 = abs(_27557);
                        }
                        else
                        {
                            _35540 = fast::max(0.0, _27557);
                        }
                        if (_35540 <= 0.0)
                        {
                            _37198 = _35572;
                            _37043 = _35425;
                            _37042 = _35424;
                            continue;
                        }
                        float _35603;
                        if (_373._m29[_35423]._m5 > 0.0)
                        {
                            float _27714 = mix(1.0, _2553.sample(_2553Smplr, (((_4838._m0.xy + (_373._m41.xy * (_373._m41.z - _4838._m0.z))) - _373._m40.xy) * _373._m40.zw), level(0.0)).x, _373._m29[_35423]._m5 * fast::clamp(1.0 - ((_4838._m0.z - _373._m41.z) * _373._m41.w), 0.0, 1.0));
                            if (_27714 <= 0.0)
                            {
                                _37198 = _35572;
                                _37043 = _35425;
                                _37042 = _35424;
                                continue;
                            }
                            _35603 = _27714;
                        }
                        else
                        {
                            _35603 = 1.0;
                        }
                        float _35567;
                        do
                        {
                            if (_373._m29[_35423]._m3 == 0)
                            {
                                _35567 = 1.0;
                                break;
                            }
                            float2 _27766 = float2(1.0) / float2(int3(_2669.get_width(), _2669.get_height(), _2669.get_array_size()).xy);
                            bool _35559;
                            float _35568;
                            int _35543 = 0;
                            for (;;)
                            {
                                if (_35543 < _373._m29[_35423]._m3)
                                {
                                    int _27849 = _35543 / 4;
                                    int _27851 = spvSMod(_35543, 4);
                                    float4 _27867 = _373._m29[_35423]._m7[_35543] * float4(_4838._m0 + (_24832 * _373._m29[_35423]._m2[_27849][_27851]), 1.0);
                                    float _27870 = _27867.x * 0.5;
                                    float _27871 = _27870 + 0.5;
                                    float _27874 = _27867.y * 0.5;
                                    float _27875 = 0.5 - _27874;
                                    float _27877 = _27867.z;
                                    float3 _27878 = float3(_27871, _27875, _27877);
                                    float _27894 = _27766.x * 2.0;
                                    float _27895 = fast::min(fast::min(_27871, _27875), fast::min(0.5 - _27870, _27874 + 0.5)) - _27894;
                                    if ((isunordered(_27895, 0.0) || _27895 < 0.0))
                                    {
                                        _35543++;
                                        continue;
                                    }
                                    float _27943 = float(_373._m29[_35423]._m4 + _35543);
                                    int _35544;
                                    float _35545;
                                    _35545 = 0.0;
                                    _35544 = -1;
                                    float _35566;
                                    for (; _35544 <= 1; _35545 = _35566, _35544++)
                                    {
                                        _35566 = _35545;
                                        for (int _35564 = -1; _35564 <= 1; )
                                        {
                                            float4 _27970 = float4(_27878.xy + (float2(float(_35544), float(_35564)) * _27766), _27943, _27877);
                                            _35566 += _2669.sample_compare(_2669Smplr, _27970.xy, uint(rint(_27970.z)), _27877);
                                            _35564++;
                                            continue;
                                        }
                                    }
                                    float _27984 = _35545 * 0.111111111938953399658203125;
                                    int _27915 = _35543 + 1;
                                    bool _27921 = _373._m29[_35423]._m6 > 0.0;
                                    float _35546;
                                    if ((_27915 == _373._m29[_35423]._m3) && _27921)
                                    {
                                        _35546 = mix(1.0, _27984, fast::clamp(_27895 / _373._m29[_35423]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _35546 = _27984;
                                    }
                                    float _27791 = _27895 * 10.0;
                                    bool _27793 = _27791 < 1.0;
                                    bool _27800;
                                    if (_27793)
                                    {
                                        _27800 = _27915 < _373._m29[_35423]._m3;
                                    }
                                    else
                                    {
                                        _27800 = _27793;
                                    }
                                    float _35556;
                                    if (_27800)
                                    {
                                        float4 _28009 = _373._m29[_35423]._m7[_27915] * float4(_4838._m0 + (_24832 * _373._m29[_35423]._m2[_27915 / 4][spvSMod(_27915, 4)]), 1.0);
                                        float _28012 = _28009.x * 0.5;
                                        float _28013 = _28012 + 0.5;
                                        float _28016 = _28009.y * 0.5;
                                        float _28017 = 0.5 - _28016;
                                        float _28019 = _28009.z;
                                        float3 _28020 = float3(_28013, _28017, _28019);
                                        float _28037 = fast::min(fast::min(_28013, _28017), fast::min(0.5 - _28012, _28016 + 0.5)) - _27894;
                                        float _35557;
                                        if (_28037 >= 0.0)
                                        {
                                            float _28085 = float(_373._m29[_35423]._m4 + _27915);
                                            int _35551;
                                            float _35552;
                                            _35552 = 0.0;
                                            _35551 = -1;
                                            float _35563;
                                            for (; _35551 <= 1; _35552 = _35563, _35551++)
                                            {
                                                _35563 = _35552;
                                                for (int _35561 = -1; _35561 <= 1; )
                                                {
                                                    float4 _28112 = float4(_28020.xy + (float2(float(_35551), float(_35561)) * _27766), _28085, _28019);
                                                    _35563 += _2669.sample_compare(_2669Smplr, _28112.xy, uint(rint(_28112.z)), _28019);
                                                    _35561++;
                                                    continue;
                                                }
                                            }
                                            float _28126 = _35552 * 0.111111111938953399658203125;
                                            float _35553;
                                            if (((_35543 + 2) == _373._m29[_35423]._m3) && _27921)
                                            {
                                                _35553 = mix(1.0, _28126, fast::clamp(_28037 / _373._m29[_35423]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _35553 = _28126;
                                            }
                                            _35557 = mix(_35553, _35546, _27791);
                                        }
                                        else
                                        {
                                            float _35558;
                                            if (_27921)
                                            {
                                                _35558 = mix(1.0, _35546, _27791);
                                            }
                                            else
                                            {
                                                _35558 = _35546;
                                            }
                                            _35557 = _35558;
                                        }
                                        _35556 = _35557;
                                    }
                                    else
                                    {
                                        _35556 = _35546;
                                    }
                                    _35568 = _35556;
                                    _35559 = true;
                                    break;
                                }
                                else
                                {
                                    _35568 = _35572;
                                    _35559 = false;
                                    break;
                                }
                            }
                            if (_35559)
                            {
                                _35567 = _35568;
                                break;
                            }
                            _35567 = 1.0;
                            break;
                        } while(false);
                        float _27599 = _35603 * _35567;
                        if (_27599 <= 0.0)
                        {
                            _37198 = _35567;
                            _37043 = _35425;
                            _37042 = _35424;
                            continue;
                        }
                        bool _27605 = !_27531;
                        bool _27611;
                        if (_27605)
                        {
                            _27611 = _373._m19 != 0;
                        }
                        else
                        {
                            _27611 = _27605;
                        }
                        bool _27617;
                        if (_27611)
                        {
                            _27617 = _5678 != 0.0;
                        }
                        else
                        {
                            _27617 = _27611;
                        }
                        float _35701;
                        if (_27617 && (_27670 > 0.0))
                        {
                            float _35656;
                            do
                            {
                                float3 _28164 = fast::normalize(float3(dot(_27553, _4838._m4), dot(_27553, _4838._m5), dot(_27553, _4838._m3)));
                                float2 _28177 = ((_28164.xy / float2(fast::max(_28164.z, 0.100000001490116119384765625))) * _5678) * _5678;
                                float _28183 = length(_28177) / exp2(_5100.y);
                                float _28285 = fast::clamp((_28183 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_28285 <= 0.0)
                                {
                                    _35656 = 1.0;
                                    break;
                                }
                                float3 _28292 = float3(_35098, 1.0);
                                float4 _28294 = _1050.sample(_1050Smplr, _28292.xy, uint(rint(_28292.z)), level(_5100.y));
                                float _28295 = _28294.w;
                                float _28196 = 1.0 - _28295;
                                float _28199 = _28285 * _28196;
                                float _28216 = fast::clamp(ceil(((_28183 * _28199) * 2.0) * _373._m21), 1.0, 16.0 * _373._m21);
                                float3 _28233 = float3((_28177 * _28199) * (float2(1.0) / float2(int3(_1050.get_width(), _1050.get_height(), _1050.get_array_size()).xy)), _28196) / float3(_28216);
                                float _35651;
                                float3 _35654;
                                _35654 = float3(_35098, _28295);
                                _35651 = 0.0;
                                int _35650 = 0;
                                for (;;)
                                {
                                    bool _28245 = _35650 < int(_28216);
                                    bool _28251;
                                    if (_28245)
                                    {
                                        _28251 = (_35651 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _28251 = _28245;
                                    }
                                    if (_28251)
                                    {
                                        float3 _28255 = _35654 + _28233;
                                        float3 _28302 = float3(_28255.xy, 1.0);
                                        _35654 = _28255;
                                        _35651 = fast::max(_35651, _1050.sample(_1050Smplr, _28302.xy, uint(rint(_28302.z)), level(_5100.y)).w - _28255.z);
                                        _35650++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _35656 = fast::clamp(1.0 - (_35651 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _27629 = _27599 * mix(1.0, _35656, _27670);
                            if (_27629 <= 0.0)
                            {
                                _37198 = _35567;
                                _37043 = _35425;
                                _37042 = _35424;
                                continue;
                            }
                            _35701 = _27629;
                        }
                        else
                        {
                            _35701 = _27599;
                        }
                        float3 _28325 = (_373._m29[_35423]._m1.xyz * _373._m29[_35423]._m1.w) * _373._m13;
                        float3 _28338 = powr(fast::max(mix(float3(dot(_28325, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28325, float3(_373._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _28353 = fast::normalize(_27553 + _5091);
                        float _28364 = 1.0 - fast::clamp(dot(_28353, _5091), 0.0, 1.0);
                        float _28367 = _28364 * _28364;
                        _37198 = _35567;
                        _37043 = _35425 + ((_28338 * _35540) * _35701);
                        _37042 = _35424 + (((_28338 * _35701) * (_34745.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_24562, fast::max(_24564, _24566)), 0.0, 1.0)) - _34745.xyz) * ((_28367 * _28367) * _28364)))) * ((((_35354.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_28353, _35355)), _35354.w)) * _35540));
                    }
                    _35432 = _35424;
                    _35427 = _35425;
                    _35426 = _24886;
                }
                else
                {
                    _35432 = float3(0.0);
                    _35427 = float3(0.0);
                    _35426 = float3(0.0);
                }
                float3 _35441;
                float3 _35442;
                float3 _35443;
                if (_24443 > 0.0)
                {
                    float3 _24481 = float3(_24443);
                    bool _28433;
                    if (_5030)
                    {
                        _28433 = (_1074._m7 & 120) == 0;
                    }
                    else
                    {
                        _28433 = _5030;
                    }
                    float3 _28436 = fast::normalize(_4838._m1);
                    float3 _35429;
                    _35429 = float3(0.0);
                    float3 _37044;
                    for (int _35428 = 0; _35428 < _373._m27; _35429 = _37044, _35428++)
                    {
                        float _28449 = dot(_373._m29[_35428]._m0.xyz, _28436);
                        float _35518;
                        if (_28433)
                        {
                            _35518 = fast::max(0.0, _28449);
                        }
                        else
                        {
                            _35518 = abs(_28449);
                        }
                        if (_35518 <= 0.0)
                        {
                            _37044 = _35429;
                            continue;
                        }
                        float _35520;
                        if (_373._m29[_35428]._m5 > 0.0)
                        {
                            _35520 = mix(1.0, _2553.sample(_2553Smplr, (((_4838._m0.xy + (_373._m41.xy * (_373._m41.z - _4838._m0.z))) - _373._m40.xy) * _373._m40.zw), level(0.0)).x, _373._m29[_35428]._m5 * fast::clamp(1.0 - ((_4838._m0.z - _373._m41.z) * _373._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _35520 = 1.0;
                        }
                        float _35533;
                        if (_35520 > 0.0)
                        {
                            float _35523;
                            do
                            {
                                int _28565 = _373._m29[_35428]._m3 - 1;
                                if (_28565 < 0)
                                {
                                    _35523 = 1.0;
                                    break;
                                }
                                float4 _28646 = _373._m29[_35428]._m7[_28565] * float4(_4838._m0 + (_28436 * _373._m29[_35428]._m2[_28565 / 4][spvSMod(_28565, 4)]), 1.0);
                                float _28649 = _28646.x * 0.5;
                                float _28650 = _28649 + 0.5;
                                float _28653 = _28646.y * 0.5;
                                float _28654 = 0.5 - _28653;
                                float _28656 = _28646.z;
                                float _28674 = fast::min(fast::min(_28650, _28654), fast::min(0.5 - _28649, _28653 + 0.5)) - ((float2(1.0) / float2(int3(_2669.get_width(), _2669.get_height(), _2669.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_28674, 0.0) || _28674 < 0.0))
                                {
                                    _35523 = 1.0;
                                    break;
                                }
                                float4 _28601 = float4(_28650, _28654, float(_373._m29[_35428]._m4 + _28565), _28656);
                                float _28603 = _2669.sample_compare(_2669Smplr, _28601.xy, uint(rint(_28601.z)), _28656);
                                float _35522;
                                if (_373._m29[_35428]._m6 > 0.0)
                                {
                                    _35522 = mix(1.0, _28603, fast::clamp(_28674 / _373._m29[_35428]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _35522 = _28603;
                                }
                                _35523 = _35522;
                                break;
                            } while(false);
                            _35533 = _35520 * _35523;
                        }
                        else
                        {
                            _35533 = _35520;
                        }
                        float3 _28696 = (_373._m29[_35428]._m1.xyz * _373._m29[_35428]._m1.w) * _373._m13;
                        _37044 = _35429 + ((powr(fast::max(mix(float3(dot(_28696, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28696, float3(_373._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _35518) * _35533);
                    }
                    _35443 = mix(_35426, _4838._m9, _24481);
                    _35442 = mix(_35427, _4838._m10 + _35429, _24481);
                    _35441 = _35432 * (1.0 - _24443);
                }
                else
                {
                    _35443 = _35426;
                    _35442 = _35427;
                    _35441 = _35432;
                }
                float4 _5490 = out.m_4870;
                float3 _28730 = powr(fast::max((powr(fast::max(_5490.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _35443 + _35442, float3(_1074._m18))) + (_35441 * _1074._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_4870.x = _28730.x;
                out.m_4870.y = _28730.y;
                out.m_4870.z = _28730.z;
            }
            if ((_1074._m13 & 262144) == 262144)
            {
                float4 _5515 = out.m_4870;
                float3 _5517 = _5515.xyz + (_35125.xyz * _1074._m19);
                out.m_4870.x = _5517.x;
                out.m_4870.y = _5517.y;
                out.m_4870.z = _5517.z;
            }
            float4 _5525 = out.m_4870;
            float4 _35516;
            do
            {
                float _28858 = _373._m6.w * _373._m34;
                float3 _28932 = transpose(float3x3(_373._m2[0].xyz, _373._m2[1].xyz, _373._m2[2].xyz)) * _373._m2[3].xyz;
                float3 _28933 = -_28932;
                float _28885 = _28933.z;
                float _28889 = fast::min(_28885, _4838._m0.z);
                float _28893 = fast::max(_28885, _4838._m0.z);
                float _28896 = _28893 - _28889;
                float _35493;
                if (_28896 > 1.0)
                {
                    _35493 = ((fast::min(_28893, _373._m35) - fast::min(_28889, _373._m35)) + (_373._m37 * (exp((-fast::max(fast::max(_28889, _373._m35) - _373._m35, 0.0)) / _373._m37) - exp((-fast::max(fast::max(_28893, _373._m35) - _373._m35, 0.0)) / _373._m37)))) / _28896;
                }
                else
                {
                    _35493 = exp((-fast::max((0.5 * (_28889 + _28893)) - _373._m35, 0.0)) / _373._m37);
                }
                float _28872 = _28858 * smoothstep(_373._m7.x, fast::max(_373._m7.y, _373._m7.x + 1.0), _5095 * mix(_35493, 1.0, _373._m36));
                float _35498;
                do
                {
                    if (_373._m6.w <= 0.0)
                    {
                        _35498 = 0.0;
                        break;
                    }
                    float _35494;
                    do
                    {
                        if (_373._m28.y <= 0.0)
                        {
                            _35494 = 0.0;
                            break;
                        }
                        _35494 = smoothstep(_373._m28.x, fast::max(_373._m28.y, _373._m28.x + 1.0), distance(_28933, _4838._m0));
                        break;
                    } while(false);
                    float _35497;
                    do
                    {
                        if (_373._m7.w <= 0.0)
                        {
                            _35497 = 0.0;
                            break;
                        }
                        float _35496;
                        _35496 = 0.0;
                        for (int _35495 = 0; _35495 < 16; )
                        {
                            float2 _29100 = mix(_28933.xy, _4838._m0.xy, float2((float(_35495) + 0.5) * 0.0625));
                            float2 _29111 = fast::min(_29100 - _373._m8.xy, _373._m8.zw - _29100);
                            _35496 += (1.0 - smoothstep(0.0, _373._m7.w, fast::min(_29111.x, _29111.y)));
                            _35495++;
                            continue;
                        }
                        _35497 = 1.0 - exp(-(((_35496 * 0.375) * distance(_28933.xy, _4838._m0.xy)) / _373._m7.w));
                        break;
                    } while(false);
                    _35498 = _373._m6.w * fast::max(_35494, _35497);
                    break;
                } while(false);
                float _35505;
                if ((_1074._m13 & 16777216) == 16777216)
                {
                    _35505 = 1.0 - smoothstep(_1074._m23, _1074._m24, _5095);
                }
                else
                {
                    _35505 = 1.0;
                }
                if ((_1074._m13 & 67108864) == 67108864)
                {
                    float3 _28772 = mix(_5525.xyz, _373._m6.xyz, float3(_28872));
                    float4 _34996;
                    _34996.x = _28772.x;
                    _34996.y = _28772.y;
                    _34996.z = _28772.z;
                    float3 _29151 = fast::normalize(_4838._m0 + _28932);
                    float4 _29185 = _945.sample(_945Smplr, float3(-_29151.x, _29151.yz));
                    float _29208 = fast::max(dot(_29151, _373._m31.xyz), 0.0);
                    float _29212 = 1.0 - abs(_29151.z);
                    float _35511;
                    do
                    {
                        if (_373._m7.z <= 0.0)
                        {
                            _35511 = 0.0;
                            break;
                        }
                        float3 _29267 = fast::normalize(_29151);
                        float _29269 = _29267.z;
                        float _35510;
                        if (_29269 > 0.0)
                        {
                            _35510 = fast::clamp((fast::max(_373._m35 - _28885, 0.0) + (_373._m37 * exp((-fast::max(fast::max(_28885, _373._m35) - _373._m35, 0.0)) / _373._m37))) / (_29269 * _373._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _35510 = 1.0;
                        }
                        _35511 = (_28858 * (1.0 - smoothstep(0.0, _373._m7.z, _29269))) * mix(_35510, 1.0, _373._m36);
                        break;
                    } while(false);
                    _35516 = float4(mix(_34996.xyz, mix((_29185.xyz * _373._m30.xyz) + (_373._m33.xyz * ((((((_29208 * _29208) * _29208) * _29208) * _29212) * _29212) + (0.5 * powr(_29208, 64.0)))), _373._m6.xyz, float3(fast::max(_35511, _373._m6.w * _373._m30.w))), float3(_35498)), _5525.w * _35505);
                    break;
                }
                float4 _35517;
                if (_1074._m25 < 0.0)
                {
                    float3 _28809 = mix(_5525.xyz, _373._m6.xyz, float3(_28872));
                    float4 _35018 = _5525;
                    _35018.x = _28809.x;
                    _35018.y = _28809.y;
                    _35018.z = _28809.z;
                    float3 _29352 = fast::normalize(_4838._m0 + _28932);
                    float4 _29386 = _945.sample(_945Smplr, float3(-_29352.x, _29352.yz));
                    float _29409 = fast::max(dot(_29352, _373._m31.xyz), 0.0);
                    float _29413 = 1.0 - abs(_29352.z);
                    float _35507;
                    do
                    {
                        if (_373._m7.z <= 0.0)
                        {
                            _35507 = 0.0;
                            break;
                        }
                        float3 _29468 = fast::normalize(_29352);
                        float _29470 = _29468.z;
                        float _35506;
                        if (_29470 > 0.0)
                        {
                            _35506 = fast::clamp((fast::max(_373._m35 - _28885, 0.0) + (_373._m37 * exp((-fast::max(fast::max(_28885, _373._m35) - _373._m35, 0.0)) / _373._m37))) / (_29470 * _373._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _35506 = 1.0;
                        }
                        _35507 = (_28858 * (1.0 - smoothstep(0.0, _373._m7.z, _29470))) * mix(_35506, 1.0, _373._m36);
                        break;
                    } while(false);
                    float3 _28822 = mix(_35018.xyz, mix((_29386.xyz * _373._m30.xyz) + (_373._m33.xyz * ((((((_29409 * _29409) * _29409) * _29409) * _29413) * _29413) + (0.5 * powr(_29409, 64.0)))), _373._m6.xyz, float3(fast::max(_35507, _373._m6.w * _373._m30.w))), float3(_35498));
                    float4 _35031 = _35018;
                    _35031.x = _28822.x;
                    _35031.y = _28822.y;
                    _35031.z = _28822.z;
                    _35517 = _35031;
                }
                else
                {
                    _35517 = mix(float4(_1074._m25, _1074._m25, _1074._m25, _1074._m26), _5525, float4(((1.0 - _28872) * (1.0 - _35498)) * _35505));
                }
                _35516 = _35517;
                break;
            } while(false);
            out.m_4870 = _35516;
        }
        if (_373._m26 == 1)
        {
            float3 _36403;
            do
            {
                int3 _29597 = clamp(int3(floor(((_4838._m0 - _373._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_373._m5._m3.xyz) - int3(1));
                int _29624 = (((((_29597.z * int(_373._m5._m3.y)) + _29597.y) * int(_373._m5._m3.x)) + _29597.x) * 2) + 1;
                if (_1388._m0[_29624] < 3)
                {
                    _36403 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1388._m0[_29624] < 6)
                    {
                        _36403 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1388._m0[_29624] < 9)
                        {
                            _36403 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _36403 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_4870.x = _36403.x;
            out.m_4870.y = _36403.y;
            out.m_4870.z = _36403.z;
        }
        break;
    } while(false);
    return out;
}


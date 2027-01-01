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

struct _277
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

struct _348
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _353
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

struct _355
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _348 _m5;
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
    _353 _m29[2];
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

struct _1076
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

struct _1405
{
    int _m0[1];
};

struct _1422
{
    int _m0[1];
};

struct _3152
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3154
{
    int _m0;
    _3152 _m1[1];
};

struct _3184
{
    int _m0;
    _3152 _m1[1];
};

struct _3191
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18764 = {};
constant float3 _18768 = {};
constant float4 _18778 = {};
constant float4 _21205 = {};

constant spvUnsafeArray<float2, 16> _2500 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3995 [[color(0)]];
    float m_3983 [[color(1)]];
};

struct main0_in
{
    float3 m_4061_m0 [[user(locn0)]];
    float3 m_4061_m1 [[user(locn1)]];
    float3 m_4061_m2 [[user(locn2)]];
    float3 m_4061_m3 [[user(locn3)]];
    float3 m_4061_m4 [[user(locn4)]];
    float3 m_4061_m5 [[user(locn5)]];
    float2 m_4061_m6 [[user(locn6)]];
    float3 m_4061_m7 [[user(locn7)]];
    float4 m_4061_m8 [[user(locn8)]];
    float3 m_4061_m9 [[user(locn9)]];
    float3 m_4061_m10 [[user(locn10)]];
    float m_4061_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _355& _357 [[buffer(0)]], constant _3191& _3193 [[buffer(1)]], constant _1076& _1078 [[buffer(2)]], const device _3154& _3156 [[buffer(3)]], const device _3184& _3186 [[buffer(4)]], const device _1405& _1407 [[buffer(5)]], const device _1422& _1424 [[buffer(6)]], texture2d_array<float> _1054 [[texture(0)]], depth2d<float> _2233 [[texture(1)]], depth2d<float> _2244 [[texture(2)]], depth2d<float> _2255 [[texture(3)]], depth2d<float> _2266 [[texture(4)]], depth2d<float> _2277 [[texture(5)]], depth2d<float> _2284 [[texture(6)]], texture3d<float> _1481 [[texture(7)]], texture3d<float> _1496 [[texture(8)]], texturecube<float> _949 [[texture(9)]], texture2d<float> _1212 [[texture(10)]], texture2d<float> _1216 [[texture(11)]], texture2d<float> _4357 [[texture(12)]], texture2d_array<float> _4042 [[texture(13)]], depth2d_array<float> _1791 [[texture(14)]], texture2d<float> _1675 [[texture(15)]], sampler _1054Smplr [[sampler(0)]], sampler _2233Smplr [[sampler(1)]], sampler _2244Smplr [[sampler(2)]], sampler _2255Smplr [[sampler(3)]], sampler _2266Smplr [[sampler(4)]], sampler _2277Smplr [[sampler(5)]], sampler _2284Smplr [[sampler(6)]], sampler _1481Smplr [[sampler(7)]], sampler _1496Smplr [[sampler(8)]], sampler _949Smplr [[sampler(9)]], sampler _1212Smplr [[sampler(10)]], sampler _1216Smplr [[sampler(11)]], sampler _4357Smplr [[sampler(12)]], sampler _4042Smplr [[sampler(13)]], sampler _1791Smplr [[sampler(14)]], sampler _1675Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _277 _4061 = {};
    _4061._m0 = in.m_4061_m0;
    _4061._m1 = in.m_4061_m1;
    _4061._m2 = in.m_4061_m2;
    _4061._m3 = in.m_4061_m3;
    _4061._m4 = in.m_4061_m4;
    _4061._m5 = in.m_4061_m5;
    _4061._m6 = in.m_4061_m6;
    _4061._m7 = in.m_4061_m7;
    _4061._m8 = in.m_4061_m8;
    _4061._m9 = in.m_4061_m9;
    _4061._m10 = in.m_4061_m10;
    _4061._m11 = in.m_4061_m11;
    do
    {
        out.m_3983 = gl_FragCoord.z;
        if (_357._m25 != 0)
        {
            out.m_3995 = float4(1.0);
            break;
        }
        bool _4000 = _1078._m13 == 0;
        bool _4008;
        if (_4000)
        {
            _4008 = (_1078._m7 & 24576) != 0;
        }
        else
        {
            _4008 = _4000;
        }
        bool _4015;
        if (_4008)
        {
            _4015 = (_1078._m7 & 112) == 0;
        }
        else
        {
            _4015 = _4008;
        }
        bool _4021;
        if (_4015)
        {
            _4021 = _3193._m2 >= 0;
        }
        else
        {
            _4021 = _4015;
        }
        if (_4021)
        {
            float2 _4032 = gl_FragCoord.xy / float2(_357._m0.zw);
            float2 _20733;
            if (_3193._m3 != 0)
            {
                float2 _18137 = _4032;
                _18137.x = 1.0 - _4032.x;
                _20733 = _18137;
            }
            else
            {
                _20733 = _4032;
            }
            float3 _4050 = float3(_20733, float(_3193._m2));
            out.m_3995 = float4(_4042.sample(_4042Smplr, _4050.xy, uint(rint(_4050.z))).xyz, 1.0);
            break;
        }
        float _4732;
        float3 _4066 = fast::normalize(-_4061._m2);
        float _4071 = length(_4061._m2);
        float2 _4078;
        _4078.x = _1054.calculate_clamped_lod(_1054Smplr, _4061._m6);
        _4078.y = _1054.calculate_unclamped_lod(_1054Smplr, _4061._m6);
        float2 _18816;
        do
        {
            _4732 = _1078._m11;
            if (_4732 == 0.0)
            {
                _18816 = _4061._m6;
                break;
            }
            float _4931 = 1.0 - fast::clamp((_4071 - _357._m17) * 0.001953125, 0.0, 1.0);
            if (_4931 <= 0.0)
            {
                _18816 = _4061._m6;
                break;
            }
            float3 _4764 = fast::normalize(_4066 * float3x3(_4061._m4, _4061._m5, _4061._m3));
            float2 _4777 = ((_4764.xy / float2(fast::max(_4764.z, 0.100000001490116119384765625))) * _4732) * _4732;
            float _4783 = length(_4777) / exp2(_4078.y);
            float _4787 = fast::clamp((_4783 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4931;
            if (_4787 <= 0.0)
            {
                _18816 = _4061._m6;
                break;
            }
            float _4807 = fast::clamp(ceil(((_4783 * _4787) * 2.0) * _357._m20), 1.0, 64.0 * _357._m20);
            float2 _4817 = (_4777 * _4787) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy));
            float2 _4820 = _4817 / float2(_4807);
            float _4822 = 1.0 / _4807;
            float2 _4832 = _4061._m6 + (_4817 * (1.0 - _1078._m12));
            float3 _4956 = float3(_4832, 1.0);
            float _4949 = 1.0 - _1054.sample(_1054Smplr, _4956.xy, uint(rint(_4956.z)), level(_4078.y)).w;
            float _18802;
            float _18803;
            float _18806;
            float _18808;
            float2 _18812;
            float2 _18814;
            float2 _18814_copy;
            _18814 = _4832;
            _18812 = _4832;
            _18808 = 0.0;
            _18806 = _4949;
            _18803 = _4949;
            _18802 = 0.0;
            for (int _18801 = 0; (_18801 < int(_4807)) && (_18802 < _18803); )
            {
                float2 _4856 = _18814 - _4820;
                float3 _4974 = float3(_4856, 1.0);
                _18814_copy = _18814;
                _18814 = _4856;
                _18812 = _18814_copy;
                _18808 = _18802;
                _18806 = _18803;
                _18803 = 1.0 - _1054.sample(_1054Smplr, _4974.xy, uint(rint(_4974.z)), level(_4078.y)).w;
                _18802 += _4822;
                _18801++;
                continue;
            }
            float _18805;
            float _18807;
            float _18809;
            float _18810;
            float2 _18811;
            float2 _18813;
            _18813 = _18814;
            _18811 = _18812;
            _18810 = _18802;
            _18809 = _18803;
            _18807 = _18808;
            _18805 = _18806;
            for (int _18804 = 0; _18804 < _357._m22; )
            {
                float2 _4877 = _18811 + _18813;
                float2 _4878 = _4877 * 0.5;
                float _4881 = _18807 + _18810;
                float _4882 = _4881 * 0.5;
                float3 _4992 = float3(_4878, 1.0);
                float _4985 = 1.0 - _1054.sample(_1054Smplr, _4992.xy, uint(rint(_4992.z)), level(_4078.y)).w;
                bool _4889 = _4882 < _4985;
                bool2 _21207 = bool2(_4889);
                _18813 = select(_4878, _18813, _21207);
                _18811 = select(_18811, _4878, _21207);
                _18810 = _4889 ? _18810 : _4882;
                _18809 = _4889 ? _18809 : _4985;
                _18807 = _4889 ? _4882 : _18807;
                _18805 = _4889 ? _4985 : _18805;
                _18804++;
                continue;
            }
            float _4905 = _18805 - _18807;
            _18816 = mix(_18811, _18813, float2(fast::clamp(_4905 / fast::max(_4905 - (_18809 - _18810), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_4000)
        {
            float3 _5002 = float3(_18816, 0.0);
            float4 _5003 = _1054.sample(_1054Smplr, _5002.xy, uint(rint(_5002.z)));
            if ((_1078._m7 & 1024) == 1024)
            {
                if (_5003.w < _1078._m8)
                {
                    discard_fragment();
                }
            }
            float4 _19919;
            if (_357._m26 == 2)
            {
                float3 _19917;
                do
                {
                    int3 _5063 = clamp(int3(floor(((_4061._m0 - _357._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_357._m5._m3.xyz) - int3(1));
                    int _5090 = (((((_5063.z * int(_357._m5._m3.y)) + _5063.y) * int(_357._m5._m3.x)) + _5063.x) * 2) + 1;
                    if (_1407._m0[_5090] < 3)
                    {
                        _19917 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1407._m0[_5090] < 6)
                        {
                            _19917 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1407._m0[_5090] < 9)
                            {
                                _19917 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19917 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5012 = _19917 * (0.5 + dot(_5003.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18144 = _5003;
                _18144.x = _5012.x;
                _18144.y = _5012.y;
                _18144.z = _5012.z;
                _19919 = _18144;
            }
            else
            {
                _19919 = _5003;
            }
            out.m_3995 = _19919;
            out.m_3995 *= _4061._m8;
            float _5109 = _4071 - _357._m17;
            float _5111 = fast::clamp(_5109 * 0.0078125, 0.0, 1.0);
            float3 _20037;
            float3 _20038;
            float3 _20043;
            float4 _20058;
            float3 _20062;
            if (_5111 < 1.0)
            {
                float4 _19965;
                float3 _19966;
                if ((_1078._m13 & 131072) == 131072)
                {
                    float _5188 = powr(1.0 + _1078._m10, 4.0);
                    _19966 = fast::normalize(_4061._m3);
                    _19965 = float4(_19919.xyz * powr(8.0 / (_5188 + 2.0), 0.4545454680919647216796875), _5188);
                }
                else
                {
                    float3 _5250 = float3(_18816, 1.0);
                    float3 _5261 = float3(_1078._m9, _1078._m9, 1.0);
                    float3 _5288 = float3(_18816, 2.0);
                    float4 _5289 = _1054.sample(_1054Smplr, _5288.xy, uint(rint(_5288.z)));
                    float2 _5298;
                    _5298.x = _1054.calculate_clamped_lod(_1054Smplr, _18816);
                    _5298.y = _1054.calculate_unclamped_lod(_1054Smplr, _18816);
                    float3 _5309 = (_1054.sample(_1054Smplr, _5250.xy, uint(rint(_5250.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _5321 = (_1054.sample(_1054Smplr, _5250.xy, uint(rint(_5250.z)), level(fast::max(1.0, _5298.x))).xyz * 2.0) - float3(1.0);
                    float _5359 = length(_5309);
                    float _5365 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _5298.x, 0.0, 1.0);
                    float _5382 = length(_5321);
                    float _5338 = powr(1.0 + (_1078._m10 * _5289.w), 4.0);
                    _19966 = fast::normalize(float3x3(_4061._m4, _4061._m5, _4061._m3) * (((_1054.sample(_1054Smplr, _5250.xy, uint(rint(_5250.z))).xyz * 2.0) - float3(1.0)) * _5261));
                    _19965 = float4(_5289.xyz, _5338 * fast::min(1.0 / (1.0 + (_5338 * ((1.0 / fast::clamp(length((_5309 * (fast::min(_5359 + _5365, fast::max(_5359, 1.0)) / _5359)) * _5261), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5338 * ((1.0 / fast::clamp(length((_5321 * (fast::min(_5382 + _5365, fast::max(_5382, 1.0)) / _5382)) * _5261), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5440 = powr(fast::max(_19965.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _5237 = _5440.x;
                float4 _18151 = _19965;
                _18151.x = _5237;
                float _5239 = _5440.y;
                _18151.y = _5239;
                float _5241 = _5440.z;
                _18151.z = _5241;
                float _5448 = fract(sin(dot(_4061._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5123 = sin(_5448);
                float _5125 = cos(_5448);
                float3 _5563 = fast::normalize(_4061._m1);
                float _5584 = 0.5 * _5563.z;
                float4 _5622 = _1496.sample(_1496Smplr, _4061._m7);
                float4 _5629 = _1496.sample(_1496Smplr, _4061._m7);
                float _5594 = fast::max(0.25, _5622.y) * (1.0 - (_5629.x * _357._m16));
                float3 _19968;
                _19968 = float3(0.0);
                for (int _19967 = 0; _19967 < _357._m27; )
                {
                    float3 _5682 = (_357._m29[_19967]._m1.xyz * _357._m29[_19967]._m1.w) * _357._m13;
                    _19968 += (powr(fast::max(mix(float3(dot(_5682, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5682, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_357._m29[_19967]._m0.z, 0.0));
                    _19967++;
                    continue;
                }
                float3 _5617 = (powr(fast::max((powr(float3(2.0) + _949.sample(_949Smplr, _5563, level(6.0)).xyz, float3(2.0)) * float3(_357._m12)) * _5594, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5584)) + (((_19968 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5594), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5584));
                float3 _19980;
                float3 _19983;
                if (_357._m23 == 0)
                {
                    int3 _5723 = clamp(int3(floor(((_4061._m0 - _357._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_357._m5._m3.xyz) - int3(1));
                    int _5744 = ((((_5723.z * int(_357._m5._m3.y)) + _5723.y) * int(_357._m5._m3.x)) + _5723.x) * 2;
                    int _5750 = _5744 + 1;
                    float3 _19981;
                    float3 _19984;
                    _19984 = float3(0.0);
                    _19981 = float3(0.0);
                    float3 _20701;
                    float3 _20702;
                    for (int _19969 = 0; _19969 < _1407._m0[_5750]; _19984 = _20702, _19981 = _20701, _19969++)
                    {
                        int _5493 = _1407._m0[_5744] + _19969;
                        do
                        {
                            float3 _5790 = _3156._m1[_1424._m0[_5493]]._m0.xyz - _4061._m0;
                            float _5799 = fast::clamp(1.0 - (length(_5790) / _3156._m1[_1424._m0[_5493]]._m0.w), 0.0, 1.0);
                            if (_5799 <= 0.0)
                            {
                                _20702 = _19984;
                                _20701 = _19981;
                                break;
                            }
                            float3 _5813 = fast::normalize(_357._m2 * float4(_5790, 0.0)).xyz;
                            bool _5824 = _1078._m13 != 0;
                            float _5828 = dot(_5813, _19966);
                            float _20517;
                            if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _5824)
                            {
                                _20517 = abs(_5828);
                            }
                            else
                            {
                                _20517 = fast::max(0.0, _5828);
                            }
                            if ((_5799 * _20517) <= 0.0)
                            {
                                _20702 = _19984;
                                _20701 = _19981;
                                break;
                            }
                            float3 _5920 = (_3156._m1[_1424._m0[_5493]]._m1.xyz * _3156._m1[_1424._m0[_5493]]._m1.w) * _357._m13;
                            float3 _5933 = powr(fast::max(mix(float3(dot(_5920, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5920, float3(_357._m14)) * _5799, float3(0.0)), float3(2.2000000476837158203125));
                            float _20575;
                            do
                            {
                                if (_3156._m1[_1424._m0[_5493]]._m2.x < 0.0)
                                {
                                    _20575 = 1.0;
                                    break;
                                }
                                float2 _5996 = float2(int2(_2233.get_width(), _2233.get_height()));
                                float2 _6003 = _3156._m1[_1424._m0[_5493]]._m2 / _5996;
                                float3 _6013 = _4061._m0 - _3156._m1[_1424._m0[_5493]]._m0.xyz;
                                float _6025 = ((_3156._m1[_1424._m0[_5493]]._m0.w * 3.0) * (length(_6013) / _3156._m1[_1424._m0[_5493]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6047 = (_4061._m0 + ((_4061._m1 * _6025) * (1.0 - fast::max(dot(_4061._m1, fast::normalize(-_6013)), 0.0)))) - _3156._m1[_1424._m0[_5493]]._m0.xyz;
                                float _6053 = length(_6047) / _3156._m1[_1424._m0[_5493]]._m0.w;
                                float3 _6184 = abs(_6047);
                                float _6186 = _6184.x;
                                float _6188 = _6184.y;
                                bool _6189 = _6186 >= _6188;
                                bool _6197;
                                if (_6189)
                                {
                                    _6197 = _6186 >= _6184.z;
                                }
                                else
                                {
                                    _6197 = _6189;
                                }
                                int _20520;
                                if (_6197)
                                {
                                    _20520 = (_6047.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6223 = _6188 >= _6186;
                                    bool _6231;
                                    if (_6223)
                                    {
                                        _6231 = _6188 >= _6184.z;
                                    }
                                    else
                                    {
                                        _6231 = _6223;
                                    }
                                    int _20522;
                                    if (_6231)
                                    {
                                        _20522 = (_6047.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20522 = (_6047.z > 0.0) ? 4 : 5;
                                    }
                                    _20520 = _20522;
                                }
                                float3 _20525;
                                float3 _20530;
                                if (_20520 == 0)
                                {
                                    _20530 = float3(0.0, -1.0, 0.0);
                                    _20525 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20526;
                                    float3 _20531;
                                    if (_20520 == 1)
                                    {
                                        _20531 = float3(0.0, -1.0, 0.0);
                                        _20526 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20527;
                                        float3 _20532;
                                        if (_20520 == 2)
                                        {
                                            _20532 = float3(0.0, 0.0, 1.0);
                                            _20527 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6295 = _20520 == 3;
                                            float3 _20528;
                                            if (_6295)
                                            {
                                                _20528 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20528 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20520 == 4));
                                            }
                                            _20532 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6295));
                                            _20527 = _20528;
                                        }
                                        _20531 = _20532;
                                        _20526 = _20527;
                                    }
                                    _20530 = _20531;
                                    _20525 = _20526;
                                }
                                float2 _6065 = float2(0.5) / _5996;
                                float2 _6068 = _6003 + _6065;
                                float2 _6074 = (_6003 + float2(0.03125)) - _6065;
                                float _6081 = _5799 * fast::clamp(1.0 - (_4071 * 0.00048828125), 0.0, 1.0);
                                int _20535;
                                if (_6081 > 0.300000011920928955078125)
                                {
                                    _20535 = 1;
                                }
                                else
                                {
                                    _20535 = (_6081 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6094 = max(1, (_357._m18 / _20535));
                                float _20537;
                                _20537 = 0.0;
                                float _6168;
                                for (int _20536 = 0; _20536 < _6094; _20537 = _6168, _20536++)
                                {
                                    float3 _6140 = _6047 + (((_20525 * ((_5125 * _2500[_20536].x) - (_5123 * _2500[_20536].y))) - (_20530 * ((_5123 * _2500[_20536].x) + (_5125 * _2500[_20536].y)))) * _6025);
                                    float3 _6312 = abs(_6140);
                                    float _6314 = _6312.x;
                                    float _6316 = _6312.y;
                                    bool _6317 = _6314 >= _6316;
                                    bool _6325;
                                    if (_6317)
                                    {
                                        _6325 = _6314 >= _6312.z;
                                    }
                                    else
                                    {
                                        _6325 = _6317;
                                    }
                                    float _20538;
                                    float _20543;
                                    float _20548;
                                    int _20553;
                                    if (_6325)
                                    {
                                        bool _6331 = _6140.x > 0.0;
                                        float _20539;
                                        if (_6331)
                                        {
                                            _20539 = -_6140.z;
                                        }
                                        else
                                        {
                                            _20539 = _6140.z;
                                        }
                                        _20553 = _6331 ? 0 : 1;
                                        _20548 = _6314;
                                        _20543 = -_6140.y;
                                        _20538 = _20539;
                                    }
                                    else
                                    {
                                        bool _6351 = _6316 >= _6314;
                                        bool _6359;
                                        if (_6351)
                                        {
                                            _6359 = _6316 >= _6312.z;
                                        }
                                        else
                                        {
                                            _6359 = _6351;
                                        }
                                        float _20540;
                                        float _20545;
                                        float _20550;
                                        int _20555;
                                        if (_6359)
                                        {
                                            bool _6365 = _6140.y > 0.0;
                                            float _20546;
                                            if (_6365)
                                            {
                                                _20546 = _6140.z;
                                            }
                                            else
                                            {
                                                _20546 = -_6140.z;
                                            }
                                            _20555 = _6365 ? 2 : 3;
                                            _20550 = _6316;
                                            _20545 = _20546;
                                            _20540 = _6140.x;
                                        }
                                        else
                                        {
                                            bool _6383 = _6140.z > 0.0;
                                            float _20542;
                                            if (_6383)
                                            {
                                                _20542 = _6140.x;
                                            }
                                            else
                                            {
                                                _20542 = -_6140.x;
                                            }
                                            _20555 = _6383 ? 4 : 5;
                                            _20550 = _6312.z;
                                            _20545 = -_6140.y;
                                            _20540 = _20542;
                                        }
                                        _20553 = _20555;
                                        _20548 = _20550;
                                        _20543 = _20545;
                                        _20538 = _20540;
                                    }
                                    float2 _6408 = (float2(_20538, _20543) / float2(2.0 * _20548)) + float2(0.5);
                                    _6408.y = 1.0 - _6408.y;
                                    float3 _6164 = float3(fast::clamp(_6003 + (_6408 * float2(0.03125)), _6068, _6074), _6053);
                                    float _20558;
                                    do
                                    {
                                        if (_20553 == 0)
                                        {
                                            _20558 = _2233.sample_compare(_2233Smplr, _6164.xy, _6053);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20553 == 1)
                                            {
                                                _20558 = _2244.sample_compare(_2244Smplr, _6164.xy, _6053);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20553 == 2)
                                                {
                                                    _20558 = _2255.sample_compare(_2255Smplr, _6164.xy, _6053);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20553 == 3)
                                                    {
                                                        _20558 = _2266.sample_compare(_2266Smplr, _6164.xy, _6053);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20553 == 4)
                                                        {
                                                            _20558 = _2277.sample_compare(_2277Smplr, _6164.xy, _6053);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20558 = _2284.sample_compare(_2284Smplr, _6164.xy, _6053);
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
                                    _6168 = _20537 + _20558;
                                }
                                _20575 = _20537 / float(_6094);
                                break;
                            } while(false);
                            if (_20575 <= 0.0)
                            {
                                _20702 = _19984;
                                _20701 = _19981;
                                break;
                            }
                            bool _5861 = !_5824;
                            bool _5867;
                            if (_5861)
                            {
                                _5867 = _357._m19 != 0;
                            }
                            else
                            {
                                _5867 = _5861;
                            }
                            float _20688;
                            if (_5867)
                            {
                                float _20655;
                                do
                                {
                                    float3 _6502 = fast::normalize(float3(dot(_5813, _4061._m4), dot(_5813, _4061._m5), dot(_5813, _4061._m3)));
                                    float2 _6515 = ((_6502.xy / float2(fast::max(_6502.z, 0.100000001490116119384765625))) * _4732) * _4732;
                                    float _6521 = length(_6515) / exp2(_4078.y);
                                    float _6623 = fast::clamp((_6521 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6623 <= 0.0)
                                    {
                                        _20655 = 1.0;
                                        break;
                                    }
                                    float3 _6630 = float3(_18816, 1.0);
                                    float4 _6632 = _1054.sample(_1054Smplr, _6630.xy, uint(rint(_6630.z)), level(_4078.y));
                                    float _6633 = _6632.w;
                                    float _6534 = 1.0 - _6633;
                                    float _6537 = _6623 * _6534;
                                    float _6554 = fast::clamp(ceil(((_6521 * _6537) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                                    float3 _6571 = float3((_6515 * _6537) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _6534) / float3(_6554);
                                    float _20650;
                                    float3 _20653;
                                    _20653 = float3(_18816, _6633);
                                    _20650 = 0.0;
                                    int _20649 = 0;
                                    for (;;)
                                    {
                                        bool _6583 = _20649 < int(_6554);
                                        bool _6589;
                                        if (_6583)
                                        {
                                            _6589 = (_20650 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6589 = _6583;
                                        }
                                        if (_6589)
                                        {
                                            float3 _6593 = _20653 + _6571;
                                            float3 _6640 = float3(_6593.xy, 1.0);
                                            _20653 = _6593;
                                            _20650 = fast::max(_20650, _1054.sample(_1054Smplr, _6640.xy, uint(rint(_6640.z)), level(_4078.y)).w - _6593.z);
                                            _20649++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20655 = fast::clamp(1.0 - (_20650 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5874 = _20575 * _20655;
                                if (_5874 <= 0.0)
                                {
                                    _20702 = _19984;
                                    _20701 = _19981;
                                    break;
                                }
                                _20688 = _5874;
                            }
                            else
                            {
                                _20688 = _20575;
                            }
                            float _6662 = fast::max(0.0, _5828);
                            float3 _6667 = fast::normalize(_5813 + _4066);
                            float _6680 = fast::max(0.0, dot(_4066, _19966));
                            float _6682 = _19965.w + 2.0;
                            float _6683 = 2.0 / _6682;
                            float _6689 = 1.0 - _6683;
                            float _6742 = 1.0 - fast::clamp(fast::max(0.0, dot(_6667, _4066)), 0.0, 1.0);
                            float _6745 = _6742 * _6742;
                            _20702 = _19984 + ((_5933 * _20517) * _20688);
                            _20701 = _19981 + (((_5933 * _20688) * (_18151.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5237, fast::max(_5239, _5241)), 0.0, 1.0)) - _18151.xyz) * ((_6745 * _6745) * _6742)))) * ((((_6682 * 0.5) * powr(fast::max(0.0, dot(_6667, _19966)), _19965.w)) * (0.5 / fast::max((_6680 * sqrt(((_6662 * _6662) * _6689) + _6683)) + (_6662 * sqrt(((_6680 * _6680) * _6689) + _6683)), 9.9999997473787516355514526367188e-05))) * _6662));
                            break;
                        } while(false);
                    }
                    _19983 = _19984;
                    _19980 = _19981;
                }
                else
                {
                    _19983 = float3(0.0);
                    _19980 = float3(0.0);
                }
                float3 _19979;
                float3 _19982;
                _19982 = _19983;
                _19979 = _19980;
                spvUnsafeArray<uint4, 4> _5461;
                float3 _20922;
                float3 _20923;
                for (int _19970 = 0; _19970 < _3186._m0; _19982 = _20923, _19979 = _20922, _19970++)
                {
                    _5461[0] = _3193._m1[0u];
                    _5461[1] = _3193._m1[1u];
                    _5461[2] = _3193._m1[2u];
                    _5461[3] = _3193._m1[3u];
                    if ((_5461[_19970 >> 7][(_19970 >> 5) & 3] & (1u << uint(_19970 & 31))) != 0u)
                    {
                        float3 _20484;
                        float3 _20485;
                        do
                        {
                            float3 _6814 = _3186._m1[_19970]._m0.xyz - _4061._m0;
                            float _6823 = fast::clamp(1.0 - (length(_6814) / _3186._m1[_19970]._m0.w), 0.0, 1.0);
                            if (_6823 <= 0.0)
                            {
                                _20485 = _19982;
                                _20484 = _19979;
                                break;
                            }
                            float3 _6837 = fast::normalize(_357._m2 * float4(_6814, 0.0)).xyz;
                            bool _6848 = _1078._m13 != 0;
                            float _6852 = dot(_6837, _19966);
                            float _20300;
                            if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _6848)
                            {
                                _20300 = abs(_6852);
                            }
                            else
                            {
                                _20300 = fast::max(0.0, _6852);
                            }
                            if ((_6823 * _20300) <= 0.0)
                            {
                                _20485 = _19982;
                                _20484 = _19979;
                                break;
                            }
                            float3 _6944 = (_3186._m1[_19970]._m1.xyz * _3186._m1[_19970]._m1.w) * _357._m13;
                            float3 _6957 = powr(fast::max(mix(float3(dot(_6944, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6944, float3(_357._m14)) * _6823, float3(0.0)), float3(2.2000000476837158203125));
                            float _20358;
                            do
                            {
                                if (_3186._m1[_19970]._m2.x < 0.0)
                                {
                                    _20358 = 1.0;
                                    break;
                                }
                                float2 _7020 = float2(int2(_2233.get_width(), _2233.get_height()));
                                float2 _7027 = _3186._m1[_19970]._m2 / _7020;
                                float3 _7037 = _4061._m0 - _3186._m1[_19970]._m0.xyz;
                                float _7049 = ((_3186._m1[_19970]._m0.w * 3.0) * (length(_7037) / _3186._m1[_19970]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7071 = (_4061._m0 + ((_4061._m1 * _7049) * (1.0 - fast::max(dot(_4061._m1, fast::normalize(-_7037)), 0.0)))) - _3186._m1[_19970]._m0.xyz;
                                float _7077 = length(_7071) / _3186._m1[_19970]._m0.w;
                                float3 _7208 = abs(_7071);
                                float _7210 = _7208.x;
                                float _7212 = _7208.y;
                                bool _7213 = _7210 >= _7212;
                                bool _7221;
                                if (_7213)
                                {
                                    _7221 = _7210 >= _7208.z;
                                }
                                else
                                {
                                    _7221 = _7213;
                                }
                                int _20303;
                                if (_7221)
                                {
                                    _20303 = (_7071.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7247 = _7212 >= _7210;
                                    bool _7255;
                                    if (_7247)
                                    {
                                        _7255 = _7212 >= _7208.z;
                                    }
                                    else
                                    {
                                        _7255 = _7247;
                                    }
                                    int _20305;
                                    if (_7255)
                                    {
                                        _20305 = (_7071.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20305 = (_7071.z > 0.0) ? 4 : 5;
                                    }
                                    _20303 = _20305;
                                }
                                float3 _20308;
                                float3 _20313;
                                if (_20303 == 0)
                                {
                                    _20313 = float3(0.0, -1.0, 0.0);
                                    _20308 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20309;
                                    float3 _20314;
                                    if (_20303 == 1)
                                    {
                                        _20314 = float3(0.0, -1.0, 0.0);
                                        _20309 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20310;
                                        float3 _20315;
                                        if (_20303 == 2)
                                        {
                                            _20315 = float3(0.0, 0.0, 1.0);
                                            _20310 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7319 = _20303 == 3;
                                            float3 _20311;
                                            if (_7319)
                                            {
                                                _20311 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20311 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20303 == 4));
                                            }
                                            _20315 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7319));
                                            _20310 = _20311;
                                        }
                                        _20314 = _20315;
                                        _20309 = _20310;
                                    }
                                    _20313 = _20314;
                                    _20308 = _20309;
                                }
                                float2 _7089 = float2(0.5) / _7020;
                                float2 _7092 = _7027 + _7089;
                                float2 _7098 = (_7027 + float2(0.03125)) - _7089;
                                float _7105 = _6823 * fast::clamp(1.0 - (_4071 * 0.00048828125), 0.0, 1.0);
                                int _20318;
                                if (_7105 > 0.300000011920928955078125)
                                {
                                    _20318 = 1;
                                }
                                else
                                {
                                    _20318 = (_7105 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7118 = max(1, (_357._m18 / _20318));
                                float _20320;
                                _20320 = 0.0;
                                float _7192;
                                for (int _20319 = 0; _20319 < _7118; _20320 = _7192, _20319++)
                                {
                                    float3 _7164 = _7071 + (((_20308 * ((_5125 * _2500[_20319].x) - (_5123 * _2500[_20319].y))) - (_20313 * ((_5123 * _2500[_20319].x) + (_5125 * _2500[_20319].y)))) * _7049);
                                    float3 _7336 = abs(_7164);
                                    float _7338 = _7336.x;
                                    float _7340 = _7336.y;
                                    bool _7341 = _7338 >= _7340;
                                    bool _7349;
                                    if (_7341)
                                    {
                                        _7349 = _7338 >= _7336.z;
                                    }
                                    else
                                    {
                                        _7349 = _7341;
                                    }
                                    float _20321;
                                    float _20326;
                                    float _20331;
                                    int _20336;
                                    if (_7349)
                                    {
                                        bool _7355 = _7164.x > 0.0;
                                        float _20322;
                                        if (_7355)
                                        {
                                            _20322 = -_7164.z;
                                        }
                                        else
                                        {
                                            _20322 = _7164.z;
                                        }
                                        _20336 = _7355 ? 0 : 1;
                                        _20331 = _7338;
                                        _20326 = -_7164.y;
                                        _20321 = _20322;
                                    }
                                    else
                                    {
                                        bool _7375 = _7340 >= _7338;
                                        bool _7383;
                                        if (_7375)
                                        {
                                            _7383 = _7340 >= _7336.z;
                                        }
                                        else
                                        {
                                            _7383 = _7375;
                                        }
                                        float _20323;
                                        float _20328;
                                        float _20333;
                                        int _20338;
                                        if (_7383)
                                        {
                                            bool _7389 = _7164.y > 0.0;
                                            float _20329;
                                            if (_7389)
                                            {
                                                _20329 = _7164.z;
                                            }
                                            else
                                            {
                                                _20329 = -_7164.z;
                                            }
                                            _20338 = _7389 ? 2 : 3;
                                            _20333 = _7340;
                                            _20328 = _20329;
                                            _20323 = _7164.x;
                                        }
                                        else
                                        {
                                            bool _7407 = _7164.z > 0.0;
                                            float _20325;
                                            if (_7407)
                                            {
                                                _20325 = _7164.x;
                                            }
                                            else
                                            {
                                                _20325 = -_7164.x;
                                            }
                                            _20338 = _7407 ? 4 : 5;
                                            _20333 = _7336.z;
                                            _20328 = -_7164.y;
                                            _20323 = _20325;
                                        }
                                        _20336 = _20338;
                                        _20331 = _20333;
                                        _20326 = _20328;
                                        _20321 = _20323;
                                    }
                                    float2 _7432 = (float2(_20321, _20326) / float2(2.0 * _20331)) + float2(0.5);
                                    _7432.y = 1.0 - _7432.y;
                                    float3 _7188 = float3(fast::clamp(_7027 + (_7432 * float2(0.03125)), _7092, _7098), _7077);
                                    float _20341;
                                    do
                                    {
                                        if (_20336 == 0)
                                        {
                                            _20341 = _2233.sample_compare(_2233Smplr, _7188.xy, _7077);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20336 == 1)
                                            {
                                                _20341 = _2244.sample_compare(_2244Smplr, _7188.xy, _7077);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20336 == 2)
                                                {
                                                    _20341 = _2255.sample_compare(_2255Smplr, _7188.xy, _7077);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20336 == 3)
                                                    {
                                                        _20341 = _2266.sample_compare(_2266Smplr, _7188.xy, _7077);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20336 == 4)
                                                        {
                                                            _20341 = _2277.sample_compare(_2277Smplr, _7188.xy, _7077);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20341 = _2284.sample_compare(_2284Smplr, _7188.xy, _7077);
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
                                    _7192 = _20320 + _20341;
                                }
                                _20358 = _20320 / float(_7118);
                                break;
                            } while(false);
                            if (_20358 <= 0.0)
                            {
                                _20485 = _19982;
                                _20484 = _19979;
                                break;
                            }
                            bool _6885 = !_6848;
                            bool _6891;
                            if (_6885)
                            {
                                _6891 = _357._m19 != 0;
                            }
                            else
                            {
                                _6891 = _6885;
                            }
                            float _20471;
                            if (_6891)
                            {
                                float _20438;
                                do
                                {
                                    float3 _7526 = fast::normalize(float3(dot(_6837, _4061._m4), dot(_6837, _4061._m5), dot(_6837, _4061._m3)));
                                    float2 _7539 = ((_7526.xy / float2(fast::max(_7526.z, 0.100000001490116119384765625))) * _4732) * _4732;
                                    float _7545 = length(_7539) / exp2(_4078.y);
                                    float _7647 = fast::clamp((_7545 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7647 <= 0.0)
                                    {
                                        _20438 = 1.0;
                                        break;
                                    }
                                    float3 _7654 = float3(_18816, 1.0);
                                    float4 _7656 = _1054.sample(_1054Smplr, _7654.xy, uint(rint(_7654.z)), level(_4078.y));
                                    float _7657 = _7656.w;
                                    float _7558 = 1.0 - _7657;
                                    float _7561 = _7647 * _7558;
                                    float _7578 = fast::clamp(ceil(((_7545 * _7561) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                                    float3 _7595 = float3((_7539 * _7561) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _7558) / float3(_7578);
                                    float _20433;
                                    float3 _20436;
                                    _20436 = float3(_18816, _7657);
                                    _20433 = 0.0;
                                    int _20432 = 0;
                                    for (;;)
                                    {
                                        bool _7607 = _20432 < int(_7578);
                                        bool _7613;
                                        if (_7607)
                                        {
                                            _7613 = (_20433 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7613 = _7607;
                                        }
                                        if (_7613)
                                        {
                                            float3 _7617 = _20436 + _7595;
                                            float3 _7664 = float3(_7617.xy, 1.0);
                                            _20436 = _7617;
                                            _20433 = fast::max(_20433, _1054.sample(_1054Smplr, _7664.xy, uint(rint(_7664.z)), level(_4078.y)).w - _7617.z);
                                            _20432++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20438 = fast::clamp(1.0 - (_20433 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6898 = _20358 * _20438;
                                if (_6898 <= 0.0)
                                {
                                    _20485 = _19982;
                                    _20484 = _19979;
                                    break;
                                }
                                _20471 = _6898;
                            }
                            else
                            {
                                _20471 = _20358;
                            }
                            float _7686 = fast::max(0.0, _6852);
                            float3 _7691 = fast::normalize(_6837 + _4066);
                            float _7704 = fast::max(0.0, dot(_4066, _19966));
                            float _7706 = _19965.w + 2.0;
                            float _7707 = 2.0 / _7706;
                            float _7713 = 1.0 - _7707;
                            float _7766 = 1.0 - fast::clamp(fast::max(0.0, dot(_7691, _4066)), 0.0, 1.0);
                            float _7769 = _7766 * _7766;
                            _20485 = _19982 + ((_6957 * _20300) * _20471);
                            _20484 = _19979 + (((_6957 * _20471) * (_18151.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5237, fast::max(_5239, _5241)), 0.0, 1.0)) - _18151.xyz) * ((_7769 * _7769) * _7766)))) * ((((_7706 * 0.5) * powr(fast::max(0.0, dot(_7691, _19966)), _19965.w)) * (0.5 / fast::max((_7704 * sqrt(((_7686 * _7686) * _7713) + _7707)) + (_7686 * sqrt(((_7704 * _7704) * _7713) + _7707)), 9.9999997473787516355514526367188e-05))) * _7686));
                            break;
                        } while(false);
                        _20923 = _20485;
                        _20922 = _20484;
                    }
                    else
                    {
                        _20923 = _19982;
                        _20922 = _19979;
                    }
                }
                float3 _20033;
                do
                {
                    float4 _7885 = _1481.sample(_1481Smplr, _4061._m7);
                    float3 _7893 = ((_7885.xyz * 2.0) - float3(1.0)) * _357._m15;
                    float _7811 = length(_7893);
                    if (_7811 == 0.0)
                    {
                        _20033 = _19982;
                        break;
                    }
                    float _7837 = _7811 * ((dot(_4061._m3, fast::normalize(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz) * _7893)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7837 == 0.0)
                    {
                        _20033 = _19982;
                        break;
                    }
                    float3 _7853 = (_4061._m0 * 0.0500000007450580596923828125) + float3(float(_357._m11) * 0.0005000000237487256526947021484375);
                    float3 _7908 = floor(_7853);
                    float3 _7911 = _7853 - _7908;
                    float3 _7919 = (_7911 * _7911) * (float3(3.0) - (_7911 * 2.0));
                    float3 _7993 = fract(_7908 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8002 = _7993 + float3(dot(_7993, _7993.yxz + float3(19.1900005340576171875)));
                    float _8004 = _8002.x;
                    float _8006 = _8002.y;
                    float _8009 = _8002.z;
                    float3 _8036 = fract((_7908 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8045 = _8036 + float3(dot(_8036, _8036.yxz + float3(19.1900005340576171875)));
                    float _8047 = _8045.x;
                    float _8049 = _8045.y;
                    float _8052 = _8045.z;
                    float _7933 = _7919.x;
                    float3 _8079 = fract((_7908 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8088 = _8079 + float3(dot(_8079, _8079.yxz + float3(19.1900005340576171875)));
                    float _8090 = _8088.x;
                    float _8092 = _8088.y;
                    float _8095 = _8088.z;
                    float3 _8122 = fract((_7908 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8131 = _8122 + float3(dot(_8122, _8122.yxz + float3(19.1900005340576171875)));
                    float _8133 = _8131.x;
                    float _8135 = _8131.y;
                    float _8138 = _8131.z;
                    float _7951 = _7919.z;
                    float3 _8165 = fract((_7908 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8174 = _8165 + float3(dot(_8165, _8165.yxz + float3(19.1900005340576171875)));
                    float _8176 = _8174.x;
                    float _8178 = _8174.y;
                    float _8181 = _8174.z;
                    float3 _8208 = fract((_7908 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8217 = _8208 + float3(dot(_8208, _8208.yxz + float3(19.1900005340576171875)));
                    float _8219 = _8217.x;
                    float _8221 = _8217.y;
                    float _8224 = _8217.z;
                    float3 _8251 = fract((_7908 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8260 = _8251 + float3(dot(_8251, _8251.yxz + float3(19.1900005340576171875)));
                    float _8262 = _8260.x;
                    float _8264 = _8260.y;
                    float _8267 = _8260.z;
                    float3 _8294 = fract((_7908 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8303 = _8294 + float3(dot(_8294, _8294.yxz + float3(19.1900005340576171875)));
                    float _8305 = _8303.x;
                    float _8307 = _8303.y;
                    float _8310 = _8303.z;
                    float _7988 = mix(mix(mix(dot(_7911, float3(-1.0) + (fract(float3((_8004 + _8006) * _8009, (_8004 + _8009) * _8006, (_8006 + _8009) * _8004)) * 2.0)), dot(_7911 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8047 + _8049) * _8052, (_8047 + _8052) * _8049, (_8049 + _8052) * _8047)) * 2.0)), _7933), mix(dot(_7911 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8090 + _8092) * _8095, (_8090 + _8095) * _8092, (_8092 + _8095) * _8090)) * 2.0)), dot(_7911 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8133 + _8135) * _8138, (_8133 + _8138) * _8135, (_8135 + _8138) * _8133)) * 2.0)), _7933), _7951), mix(mix(dot(_7911 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8176 + _8178) * _8181, (_8176 + _8181) * _8178, (_8178 + _8181) * _8176)) * 2.0)), dot(_7911 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8219 + _8221) * _8224, (_8219 + _8224) * _8221, (_8221 + _8224) * _8219)) * 2.0)), _7933), mix(dot(_7911 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8262 + _8264) * _8267, (_8262 + _8267) * _8264, (_8264 + _8267) * _8262)) * 2.0)), dot(_7911 - float3(1.0), float3(-1.0) + (fract(float3((_8305 + _8307) * _8310, (_8305 + _8310) * _8307, (_8307 + _8310) * _8305)) * 2.0)), _7933), _7951), _7919.y);
                    _20033 = _19982 + fast::max(float3(0.0), ((_5617 + _19982) * _7837) * fast::clamp(powr(1.019999980926513671875 - abs(_7988), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8360 = (_1078._m7 & 112) != int(0u);
                bool _8364 = (_1078._m7 & 8) != int(0u);
                bool _8367 = _1078._m13 != 0;
                float _8505 = 1.0 - fast::clamp(_5109 * 0.001953125, 0.0, 1.0);
                float3 _20035;
                float3 _20036;
                _20036 = _20033;
                _20035 = _19979;
                float3 _20936;
                float3 _20937;
                float _21092;
                float _20174;
                for (int _20034 = 0; _20034 < _357._m27; _20174 = _21092, _20036 = _20937, _20035 = _20936, _20034++)
                {
                    float3 _8389 = fast::normalize(_357._m2 * float4(_357._m29[_20034]._m0.xyz, 0.0)).xyz;
                    float _8393 = dot(_8389, _19966);
                    float _20142;
                    if ((_8360 || _8364) || _8367)
                    {
                        _20142 = abs(_8393);
                    }
                    else
                    {
                        _20142 = fast::max(0.0, _8393);
                    }
                    if (_20142 <= 0.0)
                    {
                        _21092 = _20174;
                        _20937 = _20036;
                        _20936 = _20035;
                        continue;
                    }
                    float _20192;
                    if (_357._m29[_20034]._m5 > 0.0)
                    {
                        float _8549 = mix(1.0, _1675.sample(_1675Smplr, (((_4061._m0.xy + (_357._m41.xy * (_357._m41.z - _4061._m0.z))) - _357._m40.xy) * _357._m40.zw), level(0.0)).x, _357._m29[_20034]._m5 * fast::clamp(1.0 - ((_4061._m0.z - _357._m41.z) * _357._m41.w), 0.0, 1.0));
                        if (_8549 <= 0.0)
                        {
                            _21092 = _20174;
                            _20937 = _20036;
                            _20936 = _20035;
                            continue;
                        }
                        _20192 = _8549;
                    }
                    else
                    {
                        _20192 = 1.0;
                    }
                    float _20169;
                    do
                    {
                        if (_357._m29[_20034]._m3 == 0)
                        {
                            _20169 = 1.0;
                            break;
                        }
                        float2 _8601 = float2(1.0) / float2(int3(_1791.get_width(), _1791.get_height(), _1791.get_array_size()).xy);
                        bool _20161;
                        float _20170;
                        int _20145 = 0;
                        for (;;)
                        {
                            if (_20145 < _357._m29[_20034]._m3)
                            {
                                int _8684 = _20145 / 4;
                                int _8686 = spvSMod(_20145, 4);
                                float4 _8702 = _357._m29[_20034]._m7[_20145] * float4(_4061._m0 + (_5563 * _357._m29[_20034]._m2[_8684][_8686]), 1.0);
                                float _8705 = _8702.x * 0.5;
                                float _8706 = _8705 + 0.5;
                                float _8709 = _8702.y * 0.5;
                                float _8710 = 0.5 - _8709;
                                float _8712 = _8702.z;
                                float3 _8713 = float3(_8706, _8710, _8712);
                                float _8729 = _8601.x * 2.0;
                                float _8730 = fast::min(fast::min(_8706, _8710), fast::min(0.5 - _8705, _8709 + 0.5)) - _8729;
                                if ((isunordered(_8730, 0.0) || _8730 < 0.0))
                                {
                                    _20145++;
                                    continue;
                                }
                                float _8778 = float(_357._m29[_20034]._m4 + _20145);
                                int _20146;
                                float _20147;
                                _20147 = 0.0;
                                _20146 = -1;
                                float _20168;
                                for (; _20146 <= 1; _20147 = _20168, _20146++)
                                {
                                    _20168 = _20147;
                                    for (int _20166 = -1; _20166 <= 1; )
                                    {
                                        float4 _8805 = float4(_8713.xy + (float2(float(_20146), float(_20166)) * _8601), _8778, _8712);
                                        _20168 += _1791.sample_compare(_1791Smplr, _8805.xy, uint(rint(_8805.z)), _8712);
                                        _20166++;
                                        continue;
                                    }
                                }
                                float _8819 = _20147 * 0.111111111938953399658203125;
                                int _8750 = _20145 + 1;
                                bool _8756 = _357._m29[_20034]._m6 > 0.0;
                                float _20148;
                                if ((_8750 == _357._m29[_20034]._m3) && _8756)
                                {
                                    _20148 = mix(1.0, _8819, fast::clamp(_8730 / _357._m29[_20034]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _20148 = _8819;
                                }
                                float _8626 = _8730 * 10.0;
                                bool _8628 = _8626 < 1.0;
                                bool _8635;
                                if (_8628)
                                {
                                    _8635 = _8750 < _357._m29[_20034]._m3;
                                }
                                else
                                {
                                    _8635 = _8628;
                                }
                                float _20158;
                                if (_8635)
                                {
                                    float4 _8844 = _357._m29[_20034]._m7[_8750] * float4(_4061._m0 + (_5563 * _357._m29[_20034]._m2[_8750 / 4][spvSMod(_8750, 4)]), 1.0);
                                    float _8847 = _8844.x * 0.5;
                                    float _8848 = _8847 + 0.5;
                                    float _8851 = _8844.y * 0.5;
                                    float _8852 = 0.5 - _8851;
                                    float _8854 = _8844.z;
                                    float3 _8855 = float3(_8848, _8852, _8854);
                                    float _8872 = fast::min(fast::min(_8848, _8852), fast::min(0.5 - _8847, _8851 + 0.5)) - _8729;
                                    float _20159;
                                    if (_8872 >= 0.0)
                                    {
                                        float _8920 = float(_357._m29[_20034]._m4 + _8750);
                                        int _20153;
                                        float _20154;
                                        _20154 = 0.0;
                                        _20153 = -1;
                                        float _20165;
                                        for (; _20153 <= 1; _20154 = _20165, _20153++)
                                        {
                                            _20165 = _20154;
                                            for (int _20163 = -1; _20163 <= 1; )
                                            {
                                                float4 _8947 = float4(_8855.xy + (float2(float(_20153), float(_20163)) * _8601), _8920, _8854);
                                                _20165 += _1791.sample_compare(_1791Smplr, _8947.xy, uint(rint(_8947.z)), _8854);
                                                _20163++;
                                                continue;
                                            }
                                        }
                                        float _8961 = _20154 * 0.111111111938953399658203125;
                                        float _20155;
                                        if (((_20145 + 2) == _357._m29[_20034]._m3) && _8756)
                                        {
                                            _20155 = mix(1.0, _8961, fast::clamp(_8872 / _357._m29[_20034]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _20155 = _8961;
                                        }
                                        _20159 = mix(_20155, _20148, _8626);
                                    }
                                    else
                                    {
                                        float _20160;
                                        if (_8756)
                                        {
                                            _20160 = mix(1.0, _20148, _8626);
                                        }
                                        else
                                        {
                                            _20160 = _20148;
                                        }
                                        _20159 = _20160;
                                    }
                                    _20158 = _20159;
                                }
                                else
                                {
                                    _20158 = _20148;
                                }
                                _20170 = _20158;
                                _20161 = true;
                                break;
                            }
                            else
                            {
                                _20170 = _20174;
                                _20161 = false;
                                break;
                            }
                        }
                        if (_20161)
                        {
                            _20169 = _20170;
                            break;
                        }
                        _20169 = 1.0;
                        break;
                    } while(false);
                    float _8435 = _20192 * _20169;
                    if (_8435 <= 0.0)
                    {
                        _21092 = _20169;
                        _20937 = _20036;
                        _20936 = _20035;
                        continue;
                    }
                    bool _8441 = !_8367;
                    bool _8447;
                    if (_8441)
                    {
                        _8447 = _357._m19 != 0;
                    }
                    else
                    {
                        _8447 = _8441;
                    }
                    bool _8453;
                    if (_8447)
                    {
                        _8453 = _4732 != 0.0;
                    }
                    else
                    {
                        _8453 = _8447;
                    }
                    float _20290;
                    if (_8453 && (_8505 > 0.0))
                    {
                        float _20245;
                        do
                        {
                            float3 _8999 = fast::normalize(float3(dot(_8389, _4061._m4), dot(_8389, _4061._m5), dot(_8389, _4061._m3)));
                            float2 _9012 = ((_8999.xy / float2(fast::max(_8999.z, 0.100000001490116119384765625))) * _4732) * _4732;
                            float _9018 = length(_9012) / exp2(_4078.y);
                            float _9120 = fast::clamp((_9018 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9120 <= 0.0)
                            {
                                _20245 = 1.0;
                                break;
                            }
                            float3 _9127 = float3(_18816, 1.0);
                            float4 _9129 = _1054.sample(_1054Smplr, _9127.xy, uint(rint(_9127.z)), level(_4078.y));
                            float _9130 = _9129.w;
                            float _9031 = 1.0 - _9130;
                            float _9034 = _9120 * _9031;
                            float _9051 = fast::clamp(ceil(((_9018 * _9034) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                            float3 _9068 = float3((_9012 * _9034) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _9031) / float3(_9051);
                            float _20240;
                            float3 _20243;
                            _20243 = float3(_18816, _9130);
                            _20240 = 0.0;
                            int _20239 = 0;
                            for (;;)
                            {
                                bool _9080 = _20239 < int(_9051);
                                bool _9086;
                                if (_9080)
                                {
                                    _9086 = (_20240 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9086 = _9080;
                                }
                                if (_9086)
                                {
                                    float3 _9090 = _20243 + _9068;
                                    float3 _9137 = float3(_9090.xy, 1.0);
                                    _20243 = _9090;
                                    _20240 = fast::max(_20240, _1054.sample(_1054Smplr, _9137.xy, uint(rint(_9137.z)), level(_4078.y)).w - _9090.z);
                                    _20239++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _20245 = fast::clamp(1.0 - (_20240 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8465 = _8435 * mix(1.0, _20245, _8505);
                        if (_8465 <= 0.0)
                        {
                            _21092 = _20169;
                            _20937 = _20036;
                            _20936 = _20035;
                            continue;
                        }
                        _20290 = _8465;
                    }
                    else
                    {
                        _20290 = _8435;
                    }
                    float3 _9160 = (_357._m29[_20034]._m1.xyz * _357._m29[_20034]._m1.w) * _357._m13;
                    float3 _9173 = powr(fast::max(mix(float3(dot(_9160, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9160, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _9192 = fast::max(0.0, _8393);
                    float3 _9197 = fast::normalize(_8389 + _4066);
                    float _9210 = fast::max(0.0, dot(_4066, _19966));
                    float _9212 = _19965.w + 2.0;
                    float _9213 = 2.0 / _9212;
                    float _9219 = 1.0 - _9213;
                    float _9272 = 1.0 - fast::clamp(fast::max(0.0, dot(_9197, _4066)), 0.0, 1.0);
                    float _9275 = _9272 * _9272;
                    _21092 = _20169;
                    _20937 = _20036 + ((_9173 * _20142) * _20290);
                    _20936 = _20035 + (((_9173 * _20290) * (_18151.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5237, fast::max(_5239, _5241)), 0.0, 1.0)) - _18151.xyz) * ((_9275 * _9275) * _9272)))) * ((((_9212 * 0.5) * powr(fast::max(0.0, dot(_9197, _19966)), _19965.w)) * (0.5 / fast::max((_9210 * sqrt(((_9192 * _9192) * _9219) + _9213)) + (_9192 * sqrt(((_9210 * _9210) * _9219) + _9213)), 9.9999997473787516355514526367188e-05))) * _9192));
                }
                _20062 = _19966;
                _20058 = _18151;
                _20043 = _20035;
                _20038 = _20036;
                _20037 = _5617;
            }
            else
            {
                _20062 = _18768;
                _20058 = _18778;
                _20043 = float3(0.0);
                _20038 = float3(0.0);
                _20037 = float3(0.0);
            }
            float3 _20052;
            float3 _20053;
            float3 _20054;
            if (_5111 > 0.0)
            {
                float3 _5149 = float3(_5111);
                bool _9323;
                if (_4000)
                {
                    _9323 = (_1078._m7 & 120) == 0;
                }
                else
                {
                    _9323 = _4000;
                }
                float3 _9326 = fast::normalize(_4061._m1);
                float3 _20040;
                _20040 = float3(0.0);
                float3 _20938;
                for (int _20039 = 0; _20039 < _357._m27; _20040 = _20938, _20039++)
                {
                    float _9339 = dot(_357._m29[_20039]._m0.xyz, _9326);
                    float _20120;
                    if (_9323)
                    {
                        _20120 = fast::max(0.0, _9339);
                    }
                    else
                    {
                        _20120 = abs(_9339);
                    }
                    if (_20120 <= 0.0)
                    {
                        _20938 = _20040;
                        continue;
                    }
                    float _20122;
                    if (_357._m29[_20039]._m5 > 0.0)
                    {
                        _20122 = mix(1.0, _1675.sample(_1675Smplr, (((_4061._m0.xy + (_357._m41.xy * (_357._m41.z - _4061._m0.z))) - _357._m40.xy) * _357._m40.zw), level(0.0)).x, _357._m29[_20039]._m5 * fast::clamp(1.0 - ((_4061._m0.z - _357._m41.z) * _357._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _20122 = 1.0;
                    }
                    float _20135;
                    if (_20122 > 0.0)
                    {
                        float _20125;
                        do
                        {
                            int _9455 = _357._m29[_20039]._m3 - 1;
                            if (_9455 < 0)
                            {
                                _20125 = 1.0;
                                break;
                            }
                            float4 _9536 = _357._m29[_20039]._m7[_9455] * float4(_4061._m0 + (_9326 * _357._m29[_20039]._m2[_9455 / 4][spvSMod(_9455, 4)]), 1.0);
                            float _9539 = _9536.x * 0.5;
                            float _9540 = _9539 + 0.5;
                            float _9543 = _9536.y * 0.5;
                            float _9544 = 0.5 - _9543;
                            float _9546 = _9536.z;
                            float _9564 = fast::min(fast::min(_9540, _9544), fast::min(0.5 - _9539, _9543 + 0.5)) - ((float2(1.0) / float2(int3(_1791.get_width(), _1791.get_height(), _1791.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9564, 0.0) || _9564 < 0.0))
                            {
                                _20125 = 1.0;
                                break;
                            }
                            float4 _9491 = float4(_9540, _9544, float(_357._m29[_20039]._m4 + _9455), _9546);
                            float _9493 = _1791.sample_compare(_1791Smplr, _9491.xy, uint(rint(_9491.z)), _9546);
                            float _20124;
                            if (_357._m29[_20039]._m6 > 0.0)
                            {
                                _20124 = mix(1.0, _9493, fast::clamp(_9564 / _357._m29[_20039]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _20124 = _9493;
                            }
                            _20125 = _20124;
                            break;
                        } while(false);
                        _20135 = _20122 * _20125;
                    }
                    else
                    {
                        _20135 = _20122;
                    }
                    float3 _9586 = (_357._m29[_20039]._m1.xyz * _357._m29[_20039]._m1.w) * _357._m13;
                    _20938 = _20040 + ((powr(fast::max(mix(float3(dot(_9586, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9586, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _20120) * _20135);
                }
                _20054 = mix(_20037, _4061._m9, _5149);
                _20053 = mix(_20038, _4061._m10 + _20040, _5149);
                _20052 = _20043 * (1.0 - _5111);
            }
            else
            {
                _20054 = _20037;
                _20053 = _20038;
                _20052 = _20043;
            }
            float4 _4151 = out.m_3995;
            float3 _9620 = powr(fast::max((powr(fast::max(_4151.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_20054 + _20053)) + _20052, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3995.x = _9620.x;
            out.m_3995.y = _9620.y;
            out.m_3995.z = _9620.z;
            if ((_1078._m7 & 65536) != int(0u))
            {
                float4 _9625 = _1496.sample(_1496Smplr, _4061._m7);
                float3 _20105;
                do
                {
                    float _9654 = 1.0 - _5111;
                    if (_9654 <= 0.0)
                    {
                        _20105 = out.m_3995.xyz;
                        break;
                    }
                    float3 _9665 = float3(_18816, 2.0);
                    float4 _9666 = _1054.sample(_1054Smplr, _9665.xy, uint(rint(_9665.z)));
                    float3x3 _9678 = transpose(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz));
                    float3 _9685 = _9678 * reflect(-_4066, _20062);
                    float _9751 = _9685.z;
                    float _9777 = fast::max(dot(_9685, _357._m31.xyz), 0.0);
                    float _9781 = 1.0 - abs(_9751);
                    float _20102;
                    do
                    {
                        if (_357._m7.z <= 0.0)
                        {
                            _20102 = 0.0;
                            break;
                        }
                        float3 _9836 = fast::normalize(_9685);
                        float _9838 = _9836.z;
                        float _20101;
                        if (_9838 > 0.0)
                        {
                            float3 _9902 = -(_9678 * _357._m2[3].xyz);
                            float _9842 = _9902.z;
                            _20101 = fast::clamp((fast::max(_357._m35 - _9842, 0.0) + (_357._m37 * exp((-fast::max(fast::max(_9842, _357._m35) - _357._m35, 0.0)) / _357._m37))) / (_9838 * _357._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _20101 = 1.0;
                        }
                        _20102 = ((_357._m6.w * _357._m34) * (1.0 - smoothstep(0.0, _357._m7.z, _9838))) * mix(_20101, 1.0, _357._m36);
                        break;
                    } while(false);
                    float3 _20104;
                    _20104 = float3(0.0);
                    for (int _20103 = 0; _20103 < _357._m27; )
                    {
                        float3 _9966 = (_357._m29[_20103]._m1.xyz * _357._m29[_20103]._m1.w) * _357._m13;
                        _20104 += (powr(fast::max(mix(float3(dot(_9966, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9966, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_357._m29[_20103]._m0.z, 0.0));
                        _20103++;
                        continue;
                    }
                    float3 _9702 = mix(_20104 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_949.sample(_949Smplr, float3(-_9685.x, _9685.y, _9751), level(fast::clamp(7.0 - log2(_20058.w + 1.0), 0.0, 6.0))).xyz * _357._m30.xyz) + (_357._m33.xyz * ((((((_9777 * _9777) * _9777) * _9777) * _9781) * _9781) + (0.5 * powr(_9777, 64.0)))), _357._m6.xyz, float3(fast::max(_20102, _357._m6.w * _357._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9751)));
                    float _9987 = 1.0 - fast::clamp(dot(_20062, _4066), 0.0, 1.0);
                    float _9990 = _9987 * _9987;
                    _20105 = powr(fast::max(powr(fast::max(out.m_3995.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_20058.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_20058.x, fast::max(_20058.y, _20058.z)), 0.0, 1.0)) - _20058.xyz) * ((_9990 * _9990) * _9987))) * mix(float3(dot(_9702, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9702, float3(0.1500000059604644775390625))) * powr(_9666.w, 4.0)) * (1.0 - (_9625.x * _357._m16))) * _9654), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3995.x = _20105.x;
                out.m_3995.y = _20105.y;
                out.m_3995.z = _20105.z;
            }
            float _10031 = _357._m6.w * _357._m34;
            float3 _10105 = transpose(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz)) * _357._m2[3].xyz;
            float3 _10106 = -_10105;
            float _10058 = _10106.z;
            float _10062 = fast::min(_10058, _4061._m0.z);
            float _10066 = fast::max(_10058, _4061._m0.z);
            float _10069 = _10066 - _10062;
            float _20111;
            if (_10069 > 1.0)
            {
                _20111 = ((fast::min(_10066, _357._m35) - fast::min(_10062, _357._m35)) + (_357._m37 * (exp((-fast::max(fast::max(_10062, _357._m35) - _357._m35, 0.0)) / _357._m37) - exp((-fast::max(fast::max(_10066, _357._m35) - _357._m35, 0.0)) / _357._m37)))) / _10069;
            }
            else
            {
                _20111 = exp((-fast::max((0.5 * (_10062 + _10066)) - _357._m35, 0.0)) / _357._m37);
            }
            float4 _4196 = out.m_3995;
            float3 _4203 = mix(_4196.xyz, _357._m6.xyz, float3(_10031 * smoothstep(_357._m7.x, fast::max(_357._m7.y, _357._m7.x + 1.0), _4071 * mix(_20111, 1.0, _357._m36))));
            out.m_3995.x = _4203.x;
            out.m_3995.y = _4203.y;
            out.m_3995.z = _4203.z;
            float _20116;
            do
            {
                if (_357._m6.w <= 0.0)
                {
                    _20116 = 0.0;
                    break;
                }
                float _20112;
                do
                {
                    if (_357._m28.y <= 0.0)
                    {
                        _20112 = 0.0;
                        break;
                    }
                    _20112 = smoothstep(_357._m28.x, fast::max(_357._m28.y, _357._m28.x + 1.0), distance(_10106, _4061._m0));
                    break;
                } while(false);
                float _20115;
                do
                {
                    if (_357._m7.w <= 0.0)
                    {
                        _20115 = 0.0;
                        break;
                    }
                    float _20114;
                    _20114 = 0.0;
                    for (int _20113 = 0; _20113 < 16; )
                    {
                        float2 _10273 = mix(_10106.xy, _4061._m0.xy, float2((float(_20113) + 0.5) * 0.0625));
                        float2 _10284 = fast::min(_10273 - _357._m8.xy, _357._m8.zw - _10273);
                        _20114 += (1.0 - smoothstep(0.0, _357._m7.w, fast::min(_10284.x, _10284.y)));
                        _20113++;
                        continue;
                    }
                    _20115 = 1.0 - exp(-(((_20114 * 0.375) * distance(_10106.xy, _4061._m0.xy)) / _357._m7.w));
                    break;
                } while(false);
                _20116 = _357._m6.w * fast::max(_20112, _20115);
                break;
            } while(false);
            if (_20116 > 0.0)
            {
                float4 _4219 = out.m_3995;
                float3 _10324 = fast::normalize(_4061._m0 + _10105);
                float4 _10358 = _949.sample(_949Smplr, float3(-_10324.x, _10324.yz));
                float _10381 = fast::max(dot(_10324, _357._m31.xyz), 0.0);
                float _10385 = 1.0 - abs(_10324.z);
                float _20118;
                do
                {
                    if (_357._m7.z <= 0.0)
                    {
                        _20118 = 0.0;
                        break;
                    }
                    float3 _10440 = fast::normalize(_10324);
                    float _10442 = _10440.z;
                    float _20117;
                    if (_10442 > 0.0)
                    {
                        _20117 = fast::clamp((fast::max(_357._m35 - _10058, 0.0) + (_357._m37 * exp((-fast::max(fast::max(_10058, _357._m35) - _357._m35, 0.0)) / _357._m37))) / (_10442 * _357._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _20117 = 1.0;
                    }
                    _20118 = (_10031 * (1.0 - smoothstep(0.0, _357._m7.z, _10442))) * mix(_20117, 1.0, _357._m36);
                    break;
                } while(false);
                float3 _4227 = mix(_4219.xyz, mix((_10358.xyz * _357._m30.xyz) + (_357._m33.xyz * ((((((_10381 * _10381) * _10381) * _10381) * _10385) * _10385) + (0.5 * powr(_10381, 64.0)))), _357._m6.xyz, float3(fast::max(_20118, _357._m6.w * _357._m30.w))), float3(_20116));
                out.m_3995.x = _4227.x;
                out.m_3995.y = _4227.y;
                out.m_3995.z = _4227.z;
            }
        }
        else
        {
            bool _4240 = (_1078._m13 & 6291456) != 0;
            bool _4246;
            if (_4240)
            {
                _4246 = _3193._m2 >= 0;
            }
            else
            {
                _4246 = _4240;
            }
            bool _4254;
            if (_4246)
            {
                _4254 = _3193._m3 != 0;
            }
            else
            {
                _4254 = _4246;
            }
            float2 _18819;
            if (_4246)
            {
                _18819 = gl_FragCoord.xy / float2(_357._m0.zw);
            }
            else
            {
                _18819 = _18816;
            }
            float2 _18826;
            if (_4254)
            {
                float2 _18423 = _18819;
                _18423.x = 1.0 - _18819.x;
                _18826 = _18423;
            }
            else
            {
                _18826 = _18819;
            }
            bool _4286;
            if (_4246)
            {
                _4286 = (_1078._m13 & 16384) == 16384;
            }
            else
            {
                _4286 = _4246;
            }
            float2 _18827;
            if (_4286)
            {
                float3 _4292 = fast::normalize(_4061._m3);
                float3 _10527 = float3(_18816, 1.0);
                float4 _10528 = _1054.sample(_1054Smplr, _10527.xy, uint(rint(_10527.z)));
                float2 _4324 = (fast::normalize(float3x3(_4061._m4, _4061._m5, _4292) * (((_10528.xyz * 2.0) - float3(1.0)) * float3(_1078._m9, _1078._m9, 1.0))) - _4292).xy * _1078._m22;
                float _4327 = -_4324.y;
                float2 _18426 = _4324;
                _18426.y = _4327;
                float2 _18823;
                if (_4254)
                {
                    _18823 = float2(-_4324.x, _4327);
                }
                else
                {
                    _18823 = _18426;
                }
                _18827 = _18826 + _18823;
            }
            else
            {
                _18827 = _18826;
            }
            float2 _18832;
            if ((_1078._m13 & 32768) == 32768)
            {
                float4 _4370 = _4357.sample(_4357Smplr, (select(_18827, _4061._m6, bool2(_4246)) + float2((float(_357._m11) * _1078._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4376 = (_4370.xy - float2(0.5)) * _1078._m6.y;
                float2 _18833;
                if (_4246)
                {
                    float2 _4383 = dfdx(_4061._m6);
                    float2 _4387 = dfdy(_4061._m6);
                    float _4390 = _4383.x;
                    float _4392 = _4387.y;
                    float _4395 = _4387.x;
                    float _4397 = _4383.y;
                    float _4399 = (_4390 * _4392) - (_4395 * _4397);
                    float2 _18834;
                    if (abs(_4399) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4410 = _4376.x;
                        float _4415 = _4376.y;
                        float2 _4432 = float2((_4392 * _4410) - (_4395 * _4415), (_4390 * _4415) - (_4397 * _4410)) / float2(_4399);
                        float2 _18830;
                        if (_4254)
                        {
                            float2 _18444 = _4432;
                            _18444.x = -_4432.x;
                            _18830 = _18444;
                        }
                        else
                        {
                            _18830 = _4432;
                        }
                        _18834 = _18827 + (_18830 / float2(_357._m0.zw));
                    }
                    else
                    {
                        _18834 = _18827;
                    }
                    _18833 = _18834;
                }
                else
                {
                    _18833 = _18827 + _4376;
                }
                _18832 = _18833;
            }
            else
            {
                _18832 = _18827;
            }
            float4 _18838;
            if (_4246)
            {
                float3 _4462 = float3(_18832, float(_3193._m2));
                _18838 = float4(_4042.sample(_4042Smplr, _4462.xy, uint(rint(_4462.z))).xyz, 1.0);
            }
            else
            {
                float4 _18839;
                if ((_1078._m13 & 33554432) == 33554432)
                {
                    float3 _10598 = transpose(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz)) * _357._m2[3].xyz;
                    float3 _10599 = -_10598;
                    float3 _10554 = fast::normalize(_4061._m0 + _10598);
                    float3 _10559 = faceforward(fast::normalize(_4061._m1), _10554, _4061._m1);
                    float _10564 = fast::clamp(1.0 + dot(_10559, _10554), 0.0, 1.0);
                    float3 _10567 = reflect(_10554, _10559);
                    float4 _10615 = _949.sample(_949Smplr, float3(-_10567.x, _10567.yz));
                    float _10638 = fast::max(dot(_10567, _357._m31.xyz), 0.0);
                    float _10642 = 1.0 - abs(_10567.z);
                    float _18837;
                    do
                    {
                        if (_357._m7.z <= 0.0)
                        {
                            _18837 = 0.0;
                            break;
                        }
                        float3 _10697 = fast::normalize(_10567);
                        float _10699 = _10697.z;
                        float _18836;
                        if (_10699 > 0.0)
                        {
                            float _10703 = _10599.z;
                            _18836 = fast::clamp((fast::max(_357._m35 - _10703, 0.0) + (_357._m37 * exp((-fast::max(fast::max(_10703, _357._m35) - _357._m35, 0.0)) / _357._m37))) / (_10699 * _357._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18836 = 1.0;
                        }
                        _18837 = ((_357._m6.w * _357._m34) * (1.0 - smoothstep(0.0, _357._m7.z, _10699))) * mix(_18836, 1.0, _357._m36);
                        break;
                    } while(false);
                    float3 _10626 = mix((_10615.xyz * _357._m30.xyz) + (_357._m33.xyz * ((((((_10638 * _10638) * _10638) * _10638) * _10642) * _10642) + (0.5 * powr(_10638, 64.0)))), _357._m6.xyz, float3(fast::max(_18837, _357._m6.w * _357._m30.w)));
                    _18839 = float4(_10626, mix(0.07999999821186065673828125, 1.0, (((_10564 * _10564) * _10564) * _10564) * _10564));
                }
                else
                {
                    float4 _18835;
                    do
                    {
                        if ((_1078._m13 & 2048) == 2048)
                        {
                            _18835 = mix(_1212.sample(_1212Smplr, _18832), _1216.sample(_1216Smplr, _18832), float4(_1078._m20));
                            break;
                        }
                        _18835 = _1212.sample(_1212Smplr, _18832);
                        break;
                    } while(false);
                    _18839 = _18835;
                }
                _18838 = _18839;
            }
            float4 _4495 = _18838 * _4061._m8;
            float4 _18842;
            if (_357._m26 == 2)
            {
                float3 _18840;
                do
                {
                    int3 _10861 = clamp(int3(floor(((_4061._m0 - _357._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_357._m5._m3.xyz) - int3(1));
                    int _10888 = (((((_10861.z * int(_357._m5._m3.y)) + _10861.y) * int(_357._m5._m3.x)) + _10861.x) * 2) + 1;
                    if (_1407._m0[_10888] < 3)
                    {
                        _18840 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1407._m0[_10888] < 6)
                        {
                            _18840 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1407._m0[_10888] < 9)
                            {
                                _18840 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18840 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10810 = _18840 * (0.5 + dot(_4495.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18456 = _4495;
                _18456.x = _10810.x;
                _18456.y = _10810.y;
                _18456.z = _10810.z;
                _18842 = _18456;
            }
            else
            {
                _18842 = _4495;
            }
            out.m_3995 = _18842;
            if ((_1078._m13 & 65536) == 65536)
            {
                float _10907 = _4071 - _357._m17;
                float _10909 = fast::clamp(_10907 * 0.0078125, 0.0, 1.0);
                float3 _19195;
                float3 _19196;
                float3 _19201;
                if (_10909 < 1.0)
                {
                    float4 _19123;
                    float3 _19124;
                    if ((_1078._m13 & 131072) == 131072)
                    {
                        float _10986 = powr(1.0 + _1078._m10, 4.0);
                        _19124 = fast::normalize(_4061._m3);
                        _19123 = float4(_18842.xyz * powr(8.0 / (_10986 + 2.0), 0.4545454680919647216796875), _10986);
                    }
                    else
                    {
                        float3 _11048 = float3(_18816, 1.0);
                        float3 _11059 = float3(_1078._m9, _1078._m9, 1.0);
                        float3 _11086 = float3(_18816, 2.0);
                        float4 _11087 = _1054.sample(_1054Smplr, _11086.xy, uint(rint(_11086.z)));
                        float2 _11096;
                        _11096.x = _1054.calculate_clamped_lod(_1054Smplr, _18816);
                        _11096.y = _1054.calculate_unclamped_lod(_1054Smplr, _18816);
                        float3 _11107 = (_1054.sample(_1054Smplr, _11048.xy, uint(rint(_11048.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _11119 = (_1054.sample(_1054Smplr, _11048.xy, uint(rint(_11048.z)), level(fast::max(1.0, _11096.x))).xyz * 2.0) - float3(1.0);
                        float _11157 = length(_11107);
                        float _11163 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _11096.x, 0.0, 1.0);
                        float _11180 = length(_11119);
                        float _11136 = powr(1.0 + (_1078._m10 * _11087.w), 4.0);
                        _19124 = fast::normalize(float3x3(_4061._m4, _4061._m5, _4061._m3) * (((_1054.sample(_1054Smplr, _11048.xy, uint(rint(_11048.z))).xyz * 2.0) - float3(1.0)) * _11059));
                        _19123 = float4(_11087.xyz, _11136 * fast::min(1.0 / (1.0 + (_11136 * ((1.0 / fast::clamp(length((_11107 * (fast::min(_11157 + _11163, fast::max(_11157, 1.0)) / _11157)) * _11059), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_11136 * ((1.0 / fast::clamp(length((_11119 * (fast::min(_11180 + _11163, fast::max(_11180, 1.0)) / _11180)) * _11059), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _11238 = powr(fast::max(_19123.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _11035 = _11238.x;
                    float4 _18463;
                    _18463.x = _11035;
                    float _11037 = _11238.y;
                    _18463.y = _11037;
                    float _11039 = _11238.z;
                    _18463.z = _11039;
                    float _11246 = fract(sin(dot(_4061._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10921 = sin(_11246);
                    float _10923 = cos(_11246);
                    float3 _11361 = fast::normalize(_4061._m1);
                    float _11382 = 0.5 * _11361.z;
                    float4 _11420 = _1496.sample(_1496Smplr, _4061._m7);
                    float4 _11427 = _1496.sample(_1496Smplr, _4061._m7);
                    float _11392 = fast::max(0.25, _11420.y) * (1.0 - (_11427.x * _357._m16));
                    float3 _19126;
                    _19126 = float3(0.0);
                    for (int _19125 = 0; _19125 < _357._m27; )
                    {
                        float3 _11480 = (_357._m29[_19125]._m1.xyz * _357._m29[_19125]._m1.w) * _357._m13;
                        _19126 += (powr(fast::max(mix(float3(dot(_11480, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11480, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_357._m29[_19125]._m0.z, 0.0));
                        _19125++;
                        continue;
                    }
                    float3 _11415 = (powr(fast::max((powr(float3(2.0) + _949.sample(_949Smplr, _11361, level(6.0)).xyz, float3(2.0)) * float3(_357._m12)) * _11392, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _11382)) + (((_19126 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_11392), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _11382));
                    float3 _19138;
                    float3 _19141;
                    if (_357._m23 == 0)
                    {
                        int3 _11521 = clamp(int3(floor(((_4061._m0 - _357._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_357._m5._m3.xyz) - int3(1));
                        int _11542 = ((((_11521.z * int(_357._m5._m3.y)) + _11521.y) * int(_357._m5._m3.x)) + _11521.x) * 2;
                        int _11548 = _11542 + 1;
                        float3 _19139;
                        float3 _19142;
                        _19142 = float3(0.0);
                        _19139 = float3(0.0);
                        float3 _19884;
                        float3 _19885;
                        for (int _19127 = 0; _19127 < _1407._m0[_11548]; _19142 = _19885, _19139 = _19884, _19127++)
                        {
                            int _11291 = _1407._m0[_11542] + _19127;
                            do
                            {
                                float3 _11588 = _3156._m1[_1424._m0[_11291]]._m0.xyz - _4061._m0;
                                float _11597 = fast::clamp(1.0 - (length(_11588) / _3156._m1[_1424._m0[_11291]]._m0.w), 0.0, 1.0);
                                if (_11597 <= 0.0)
                                {
                                    _19885 = _19142;
                                    _19884 = _19139;
                                    break;
                                }
                                float3 _11611 = fast::normalize(_357._m2 * float4(_11588, 0.0)).xyz;
                                bool _11622 = _1078._m13 != 0;
                                float _11626 = dot(_11611, _19124);
                                float _19700;
                                if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _11622)
                                {
                                    _19700 = abs(_11626);
                                }
                                else
                                {
                                    _19700 = fast::max(0.0, _11626);
                                }
                                if ((_11597 * _19700) <= 0.0)
                                {
                                    _19885 = _19142;
                                    _19884 = _19139;
                                    break;
                                }
                                float3 _11718 = (_3156._m1[_1424._m0[_11291]]._m1.xyz * _3156._m1[_1424._m0[_11291]]._m1.w) * _357._m13;
                                float3 _11731 = powr(fast::max(mix(float3(dot(_11718, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11718, float3(_357._m14)) * _11597, float3(0.0)), float3(2.2000000476837158203125));
                                float _19758;
                                do
                                {
                                    if (_3156._m1[_1424._m0[_11291]]._m2.x < 0.0)
                                    {
                                        _19758 = 1.0;
                                        break;
                                    }
                                    float2 _11794 = float2(int2(_2233.get_width(), _2233.get_height()));
                                    float2 _11801 = _3156._m1[_1424._m0[_11291]]._m2 / _11794;
                                    float3 _11811 = _4061._m0 - _3156._m1[_1424._m0[_11291]]._m0.xyz;
                                    float _11823 = ((_3156._m1[_1424._m0[_11291]]._m0.w * 3.0) * (length(_11811) / _3156._m1[_1424._m0[_11291]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11845 = (_4061._m0 + ((_4061._m1 * _11823) * (1.0 - fast::max(dot(_4061._m1, fast::normalize(-_11811)), 0.0)))) - _3156._m1[_1424._m0[_11291]]._m0.xyz;
                                    float _11851 = length(_11845) / _3156._m1[_1424._m0[_11291]]._m0.w;
                                    float3 _11982 = abs(_11845);
                                    float _11984 = _11982.x;
                                    float _11986 = _11982.y;
                                    bool _11987 = _11984 >= _11986;
                                    bool _11995;
                                    if (_11987)
                                    {
                                        _11995 = _11984 >= _11982.z;
                                    }
                                    else
                                    {
                                        _11995 = _11987;
                                    }
                                    int _19703;
                                    if (_11995)
                                    {
                                        _19703 = (_11845.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12021 = _11986 >= _11984;
                                        bool _12029;
                                        if (_12021)
                                        {
                                            _12029 = _11986 >= _11982.z;
                                        }
                                        else
                                        {
                                            _12029 = _12021;
                                        }
                                        int _19705;
                                        if (_12029)
                                        {
                                            _19705 = (_11845.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19705 = (_11845.z > 0.0) ? 4 : 5;
                                        }
                                        _19703 = _19705;
                                    }
                                    float3 _19708;
                                    float3 _19713;
                                    if (_19703 == 0)
                                    {
                                        _19713 = float3(0.0, -1.0, 0.0);
                                        _19708 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19709;
                                        float3 _19714;
                                        if (_19703 == 1)
                                        {
                                            _19714 = float3(0.0, -1.0, 0.0);
                                            _19709 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19710;
                                            float3 _19715;
                                            if (_19703 == 2)
                                            {
                                                _19715 = float3(0.0, 0.0, 1.0);
                                                _19710 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12093 = _19703 == 3;
                                                float3 _19711;
                                                if (_12093)
                                                {
                                                    _19711 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19711 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19703 == 4));
                                                }
                                                _19715 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12093));
                                                _19710 = _19711;
                                            }
                                            _19714 = _19715;
                                            _19709 = _19710;
                                        }
                                        _19713 = _19714;
                                        _19708 = _19709;
                                    }
                                    float2 _11863 = float2(0.5) / _11794;
                                    float2 _11866 = _11801 + _11863;
                                    float2 _11872 = (_11801 + float2(0.03125)) - _11863;
                                    float _11879 = _11597 * fast::clamp(1.0 - (_4071 * 0.00048828125), 0.0, 1.0);
                                    int _19718;
                                    if (_11879 > 0.300000011920928955078125)
                                    {
                                        _19718 = 1;
                                    }
                                    else
                                    {
                                        _19718 = (_11879 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11892 = max(1, (_357._m18 / _19718));
                                    float _19720;
                                    _19720 = 0.0;
                                    float _11966;
                                    for (int _19719 = 0; _19719 < _11892; _19720 = _11966, _19719++)
                                    {
                                        float3 _11938 = _11845 + (((_19708 * ((_10923 * _2500[_19719].x) - (_10921 * _2500[_19719].y))) - (_19713 * ((_10921 * _2500[_19719].x) + (_10923 * _2500[_19719].y)))) * _11823);
                                        float3 _12110 = abs(_11938);
                                        float _12112 = _12110.x;
                                        float _12114 = _12110.y;
                                        bool _12115 = _12112 >= _12114;
                                        bool _12123;
                                        if (_12115)
                                        {
                                            _12123 = _12112 >= _12110.z;
                                        }
                                        else
                                        {
                                            _12123 = _12115;
                                        }
                                        float _19721;
                                        float _19726;
                                        float _19731;
                                        int _19736;
                                        if (_12123)
                                        {
                                            bool _12129 = _11938.x > 0.0;
                                            float _19722;
                                            if (_12129)
                                            {
                                                _19722 = -_11938.z;
                                            }
                                            else
                                            {
                                                _19722 = _11938.z;
                                            }
                                            _19736 = _12129 ? 0 : 1;
                                            _19731 = _12112;
                                            _19726 = -_11938.y;
                                            _19721 = _19722;
                                        }
                                        else
                                        {
                                            bool _12149 = _12114 >= _12112;
                                            bool _12157;
                                            if (_12149)
                                            {
                                                _12157 = _12114 >= _12110.z;
                                            }
                                            else
                                            {
                                                _12157 = _12149;
                                            }
                                            float _19723;
                                            float _19728;
                                            float _19733;
                                            int _19738;
                                            if (_12157)
                                            {
                                                bool _12163 = _11938.y > 0.0;
                                                float _19729;
                                                if (_12163)
                                                {
                                                    _19729 = _11938.z;
                                                }
                                                else
                                                {
                                                    _19729 = -_11938.z;
                                                }
                                                _19738 = _12163 ? 2 : 3;
                                                _19733 = _12114;
                                                _19728 = _19729;
                                                _19723 = _11938.x;
                                            }
                                            else
                                            {
                                                bool _12181 = _11938.z > 0.0;
                                                float _19725;
                                                if (_12181)
                                                {
                                                    _19725 = _11938.x;
                                                }
                                                else
                                                {
                                                    _19725 = -_11938.x;
                                                }
                                                _19738 = _12181 ? 4 : 5;
                                                _19733 = _12110.z;
                                                _19728 = -_11938.y;
                                                _19723 = _19725;
                                            }
                                            _19736 = _19738;
                                            _19731 = _19733;
                                            _19726 = _19728;
                                            _19721 = _19723;
                                        }
                                        float2 _12206 = (float2(_19721, _19726) / float2(2.0 * _19731)) + float2(0.5);
                                        _12206.y = 1.0 - _12206.y;
                                        float3 _11962 = float3(fast::clamp(_11801 + (_12206 * float2(0.03125)), _11866, _11872), _11851);
                                        float _19741;
                                        do
                                        {
                                            if (_19736 == 0)
                                            {
                                                _19741 = _2233.sample_compare(_2233Smplr, _11962.xy, _11851);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19736 == 1)
                                                {
                                                    _19741 = _2244.sample_compare(_2244Smplr, _11962.xy, _11851);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19736 == 2)
                                                    {
                                                        _19741 = _2255.sample_compare(_2255Smplr, _11962.xy, _11851);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19736 == 3)
                                                        {
                                                            _19741 = _2266.sample_compare(_2266Smplr, _11962.xy, _11851);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19736 == 4)
                                                            {
                                                                _19741 = _2277.sample_compare(_2277Smplr, _11962.xy, _11851);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19741 = _2284.sample_compare(_2284Smplr, _11962.xy, _11851);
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
                                        _11966 = _19720 + _19741;
                                    }
                                    _19758 = _19720 / float(_11892);
                                    break;
                                } while(false);
                                if (_19758 <= 0.0)
                                {
                                    _19885 = _19142;
                                    _19884 = _19139;
                                    break;
                                }
                                bool _11659 = !_11622;
                                bool _11665;
                                if (_11659)
                                {
                                    _11665 = _357._m19 != 0;
                                }
                                else
                                {
                                    _11665 = _11659;
                                }
                                float _19871;
                                if (_11665)
                                {
                                    float _19838;
                                    do
                                    {
                                        float3 _12300 = fast::normalize(float3(dot(_11611, _4061._m4), dot(_11611, _4061._m5), dot(_11611, _4061._m3)));
                                        float2 _12313 = ((_12300.xy / float2(fast::max(_12300.z, 0.100000001490116119384765625))) * _4732) * _4732;
                                        float _12319 = length(_12313) / exp2(_4078.y);
                                        float _12421 = fast::clamp((_12319 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12421 <= 0.0)
                                        {
                                            _19838 = 1.0;
                                            break;
                                        }
                                        float3 _12428 = float3(_18816, 1.0);
                                        float4 _12430 = _1054.sample(_1054Smplr, _12428.xy, uint(rint(_12428.z)), level(_4078.y));
                                        float _12431 = _12430.w;
                                        float _12332 = 1.0 - _12431;
                                        float _12335 = _12421 * _12332;
                                        float _12352 = fast::clamp(ceil(((_12319 * _12335) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                                        float3 _12369 = float3((_12313 * _12335) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _12332) / float3(_12352);
                                        float _19833;
                                        float3 _19836;
                                        _19836 = float3(_18816, _12431);
                                        _19833 = 0.0;
                                        int _19832 = 0;
                                        for (;;)
                                        {
                                            bool _12381 = _19832 < int(_12352);
                                            bool _12387;
                                            if (_12381)
                                            {
                                                _12387 = (_19833 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12387 = _12381;
                                            }
                                            if (_12387)
                                            {
                                                float3 _12391 = _19836 + _12369;
                                                float3 _12438 = float3(_12391.xy, 1.0);
                                                _19836 = _12391;
                                                _19833 = fast::max(_19833, _1054.sample(_1054Smplr, _12438.xy, uint(rint(_12438.z)), level(_4078.y)).w - _12391.z);
                                                _19832++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19838 = fast::clamp(1.0 - (_19833 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11672 = _19758 * _19838;
                                    if (_11672 <= 0.0)
                                    {
                                        _19885 = _19142;
                                        _19884 = _19139;
                                        break;
                                    }
                                    _19871 = _11672;
                                }
                                else
                                {
                                    _19871 = _19758;
                                }
                                float _12460 = fast::max(0.0, _11626);
                                float3 _12465 = fast::normalize(_11611 + _4066);
                                float _12478 = fast::max(0.0, dot(_4066, _19124));
                                float _12480 = _19123.w + 2.0;
                                float _12481 = 2.0 / _12480;
                                float _12487 = 1.0 - _12481;
                                float _12540 = 1.0 - fast::clamp(fast::max(0.0, dot(_12465, _4066)), 0.0, 1.0);
                                float _12543 = _12540 * _12540;
                                _19885 = _19142 + ((_11731 * _19700) * _19871);
                                _19884 = _19139 + (((_11731 * _19871) * (_18463.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11035, fast::max(_11037, _11039)), 0.0, 1.0)) - _18463.xyz) * ((_12543 * _12543) * _12540)))) * ((((_12480 * 0.5) * powr(fast::max(0.0, dot(_12465, _19124)), _19123.w)) * (0.5 / fast::max((_12478 * sqrt(((_12460 * _12460) * _12487) + _12481)) + (_12460 * sqrt(((_12478 * _12478) * _12487) + _12481)), 9.9999997473787516355514526367188e-05))) * _12460));
                                break;
                            } while(false);
                        }
                        _19141 = _19142;
                        _19138 = _19139;
                    }
                    else
                    {
                        _19141 = float3(0.0);
                        _19138 = float3(0.0);
                    }
                    float3 _19137;
                    float3 _19140;
                    _19140 = _19141;
                    _19137 = _19138;
                    spvUnsafeArray<uint4, 4> _11259;
                    float3 _20742;
                    float3 _20743;
                    for (int _19128 = 0; _19128 < _3186._m0; _19140 = _20743, _19137 = _20742, _19128++)
                    {
                        _11259[0] = _3193._m1[0u];
                        _11259[1] = _3193._m1[1u];
                        _11259[2] = _3193._m1[2u];
                        _11259[3] = _3193._m1[3u];
                        if ((_11259[_19128 >> 7][(_19128 >> 5) & 3] & (1u << uint(_19128 & 31))) != 0u)
                        {
                            float3 _19667;
                            float3 _19668;
                            do
                            {
                                float3 _12612 = _3186._m1[_19128]._m0.xyz - _4061._m0;
                                float _12621 = fast::clamp(1.0 - (length(_12612) / _3186._m1[_19128]._m0.w), 0.0, 1.0);
                                if (_12621 <= 0.0)
                                {
                                    _19668 = _19140;
                                    _19667 = _19137;
                                    break;
                                }
                                float3 _12635 = fast::normalize(_357._m2 * float4(_12612, 0.0)).xyz;
                                bool _12646 = _1078._m13 != 0;
                                float _12650 = dot(_12635, _19124);
                                float _19483;
                                if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _12646)
                                {
                                    _19483 = abs(_12650);
                                }
                                else
                                {
                                    _19483 = fast::max(0.0, _12650);
                                }
                                if ((_12621 * _19483) <= 0.0)
                                {
                                    _19668 = _19140;
                                    _19667 = _19137;
                                    break;
                                }
                                float3 _12742 = (_3186._m1[_19128]._m1.xyz * _3186._m1[_19128]._m1.w) * _357._m13;
                                float3 _12755 = powr(fast::max(mix(float3(dot(_12742, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12742, float3(_357._m14)) * _12621, float3(0.0)), float3(2.2000000476837158203125));
                                float _19541;
                                do
                                {
                                    if (_3186._m1[_19128]._m2.x < 0.0)
                                    {
                                        _19541 = 1.0;
                                        break;
                                    }
                                    float2 _12818 = float2(int2(_2233.get_width(), _2233.get_height()));
                                    float2 _12825 = _3186._m1[_19128]._m2 / _12818;
                                    float3 _12835 = _4061._m0 - _3186._m1[_19128]._m0.xyz;
                                    float _12847 = ((_3186._m1[_19128]._m0.w * 3.0) * (length(_12835) / _3186._m1[_19128]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12869 = (_4061._m0 + ((_4061._m1 * _12847) * (1.0 - fast::max(dot(_4061._m1, fast::normalize(-_12835)), 0.0)))) - _3186._m1[_19128]._m0.xyz;
                                    float _12875 = length(_12869) / _3186._m1[_19128]._m0.w;
                                    float3 _13006 = abs(_12869);
                                    float _13008 = _13006.x;
                                    float _13010 = _13006.y;
                                    bool _13011 = _13008 >= _13010;
                                    bool _13019;
                                    if (_13011)
                                    {
                                        _13019 = _13008 >= _13006.z;
                                    }
                                    else
                                    {
                                        _13019 = _13011;
                                    }
                                    int _19486;
                                    if (_13019)
                                    {
                                        _19486 = (_12869.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _13045 = _13010 >= _13008;
                                        bool _13053;
                                        if (_13045)
                                        {
                                            _13053 = _13010 >= _13006.z;
                                        }
                                        else
                                        {
                                            _13053 = _13045;
                                        }
                                        int _19488;
                                        if (_13053)
                                        {
                                            _19488 = (_12869.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19488 = (_12869.z > 0.0) ? 4 : 5;
                                        }
                                        _19486 = _19488;
                                    }
                                    float3 _19491;
                                    float3 _19496;
                                    if (_19486 == 0)
                                    {
                                        _19496 = float3(0.0, -1.0, 0.0);
                                        _19491 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19492;
                                        float3 _19497;
                                        if (_19486 == 1)
                                        {
                                            _19497 = float3(0.0, -1.0, 0.0);
                                            _19492 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19493;
                                            float3 _19498;
                                            if (_19486 == 2)
                                            {
                                                _19498 = float3(0.0, 0.0, 1.0);
                                                _19493 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _13117 = _19486 == 3;
                                                float3 _19494;
                                                if (_13117)
                                                {
                                                    _19494 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19494 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19486 == 4));
                                                }
                                                _19498 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_13117));
                                                _19493 = _19494;
                                            }
                                            _19497 = _19498;
                                            _19492 = _19493;
                                        }
                                        _19496 = _19497;
                                        _19491 = _19492;
                                    }
                                    float2 _12887 = float2(0.5) / _12818;
                                    float2 _12890 = _12825 + _12887;
                                    float2 _12896 = (_12825 + float2(0.03125)) - _12887;
                                    float _12903 = _12621 * fast::clamp(1.0 - (_4071 * 0.00048828125), 0.0, 1.0);
                                    int _19501;
                                    if (_12903 > 0.300000011920928955078125)
                                    {
                                        _19501 = 1;
                                    }
                                    else
                                    {
                                        _19501 = (_12903 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12916 = max(1, (_357._m18 / _19501));
                                    float _19503;
                                    _19503 = 0.0;
                                    float _12990;
                                    for (int _19502 = 0; _19502 < _12916; _19503 = _12990, _19502++)
                                    {
                                        float3 _12962 = _12869 + (((_19491 * ((_10923 * _2500[_19502].x) - (_10921 * _2500[_19502].y))) - (_19496 * ((_10921 * _2500[_19502].x) + (_10923 * _2500[_19502].y)))) * _12847);
                                        float3 _13134 = abs(_12962);
                                        float _13136 = _13134.x;
                                        float _13138 = _13134.y;
                                        bool _13139 = _13136 >= _13138;
                                        bool _13147;
                                        if (_13139)
                                        {
                                            _13147 = _13136 >= _13134.z;
                                        }
                                        else
                                        {
                                            _13147 = _13139;
                                        }
                                        float _19504;
                                        float _19509;
                                        float _19514;
                                        int _19519;
                                        if (_13147)
                                        {
                                            bool _13153 = _12962.x > 0.0;
                                            float _19505;
                                            if (_13153)
                                            {
                                                _19505 = -_12962.z;
                                            }
                                            else
                                            {
                                                _19505 = _12962.z;
                                            }
                                            _19519 = _13153 ? 0 : 1;
                                            _19514 = _13136;
                                            _19509 = -_12962.y;
                                            _19504 = _19505;
                                        }
                                        else
                                        {
                                            bool _13173 = _13138 >= _13136;
                                            bool _13181;
                                            if (_13173)
                                            {
                                                _13181 = _13138 >= _13134.z;
                                            }
                                            else
                                            {
                                                _13181 = _13173;
                                            }
                                            float _19506;
                                            float _19511;
                                            float _19516;
                                            int _19521;
                                            if (_13181)
                                            {
                                                bool _13187 = _12962.y > 0.0;
                                                float _19512;
                                                if (_13187)
                                                {
                                                    _19512 = _12962.z;
                                                }
                                                else
                                                {
                                                    _19512 = -_12962.z;
                                                }
                                                _19521 = _13187 ? 2 : 3;
                                                _19516 = _13138;
                                                _19511 = _19512;
                                                _19506 = _12962.x;
                                            }
                                            else
                                            {
                                                bool _13205 = _12962.z > 0.0;
                                                float _19508;
                                                if (_13205)
                                                {
                                                    _19508 = _12962.x;
                                                }
                                                else
                                                {
                                                    _19508 = -_12962.x;
                                                }
                                                _19521 = _13205 ? 4 : 5;
                                                _19516 = _13134.z;
                                                _19511 = -_12962.y;
                                                _19506 = _19508;
                                            }
                                            _19519 = _19521;
                                            _19514 = _19516;
                                            _19509 = _19511;
                                            _19504 = _19506;
                                        }
                                        float2 _13230 = (float2(_19504, _19509) / float2(2.0 * _19514)) + float2(0.5);
                                        _13230.y = 1.0 - _13230.y;
                                        float3 _12986 = float3(fast::clamp(_12825 + (_13230 * float2(0.03125)), _12890, _12896), _12875);
                                        float _19524;
                                        do
                                        {
                                            if (_19519 == 0)
                                            {
                                                _19524 = _2233.sample_compare(_2233Smplr, _12986.xy, _12875);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19519 == 1)
                                                {
                                                    _19524 = _2244.sample_compare(_2244Smplr, _12986.xy, _12875);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19519 == 2)
                                                    {
                                                        _19524 = _2255.sample_compare(_2255Smplr, _12986.xy, _12875);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19519 == 3)
                                                        {
                                                            _19524 = _2266.sample_compare(_2266Smplr, _12986.xy, _12875);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19519 == 4)
                                                            {
                                                                _19524 = _2277.sample_compare(_2277Smplr, _12986.xy, _12875);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19524 = _2284.sample_compare(_2284Smplr, _12986.xy, _12875);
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
                                        _12990 = _19503 + _19524;
                                    }
                                    _19541 = _19503 / float(_12916);
                                    break;
                                } while(false);
                                if (_19541 <= 0.0)
                                {
                                    _19668 = _19140;
                                    _19667 = _19137;
                                    break;
                                }
                                bool _12683 = !_12646;
                                bool _12689;
                                if (_12683)
                                {
                                    _12689 = _357._m19 != 0;
                                }
                                else
                                {
                                    _12689 = _12683;
                                }
                                float _19654;
                                if (_12689)
                                {
                                    float _19621;
                                    do
                                    {
                                        float3 _13324 = fast::normalize(float3(dot(_12635, _4061._m4), dot(_12635, _4061._m5), dot(_12635, _4061._m3)));
                                        float2 _13337 = ((_13324.xy / float2(fast::max(_13324.z, 0.100000001490116119384765625))) * _4732) * _4732;
                                        float _13343 = length(_13337) / exp2(_4078.y);
                                        float _13445 = fast::clamp((_13343 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_13445 <= 0.0)
                                        {
                                            _19621 = 1.0;
                                            break;
                                        }
                                        float3 _13452 = float3(_18816, 1.0);
                                        float4 _13454 = _1054.sample(_1054Smplr, _13452.xy, uint(rint(_13452.z)), level(_4078.y));
                                        float _13455 = _13454.w;
                                        float _13356 = 1.0 - _13455;
                                        float _13359 = _13445 * _13356;
                                        float _13376 = fast::clamp(ceil(((_13343 * _13359) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                                        float3 _13393 = float3((_13337 * _13359) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _13356) / float3(_13376);
                                        float _19616;
                                        float3 _19619;
                                        _19619 = float3(_18816, _13455);
                                        _19616 = 0.0;
                                        int _19615 = 0;
                                        for (;;)
                                        {
                                            bool _13405 = _19615 < int(_13376);
                                            bool _13411;
                                            if (_13405)
                                            {
                                                _13411 = (_19616 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _13411 = _13405;
                                            }
                                            if (_13411)
                                            {
                                                float3 _13415 = _19619 + _13393;
                                                float3 _13462 = float3(_13415.xy, 1.0);
                                                _19619 = _13415;
                                                _19616 = fast::max(_19616, _1054.sample(_1054Smplr, _13462.xy, uint(rint(_13462.z)), level(_4078.y)).w - _13415.z);
                                                _19615++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19621 = fast::clamp(1.0 - (_19616 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12696 = _19541 * _19621;
                                    if (_12696 <= 0.0)
                                    {
                                        _19668 = _19140;
                                        _19667 = _19137;
                                        break;
                                    }
                                    _19654 = _12696;
                                }
                                else
                                {
                                    _19654 = _19541;
                                }
                                float _13484 = fast::max(0.0, _12650);
                                float3 _13489 = fast::normalize(_12635 + _4066);
                                float _13502 = fast::max(0.0, dot(_4066, _19124));
                                float _13504 = _19123.w + 2.0;
                                float _13505 = 2.0 / _13504;
                                float _13511 = 1.0 - _13505;
                                float _13564 = 1.0 - fast::clamp(fast::max(0.0, dot(_13489, _4066)), 0.0, 1.0);
                                float _13567 = _13564 * _13564;
                                _19668 = _19140 + ((_12755 * _19483) * _19654);
                                _19667 = _19137 + (((_12755 * _19654) * (_18463.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11035, fast::max(_11037, _11039)), 0.0, 1.0)) - _18463.xyz) * ((_13567 * _13567) * _13564)))) * ((((_13504 * 0.5) * powr(fast::max(0.0, dot(_13489, _19124)), _19123.w)) * (0.5 / fast::max((_13502 * sqrt(((_13484 * _13484) * _13511) + _13505)) + (_13484 * sqrt(((_13502 * _13502) * _13511) + _13505)), 9.9999997473787516355514526367188e-05))) * _13484));
                                break;
                            } while(false);
                            _20743 = _19668;
                            _20742 = _19667;
                        }
                        else
                        {
                            _20743 = _19140;
                            _20742 = _19137;
                        }
                    }
                    float3 _19191;
                    do
                    {
                        float4 _13683 = _1481.sample(_1481Smplr, _4061._m7);
                        float3 _13691 = ((_13683.xyz * 2.0) - float3(1.0)) * _357._m15;
                        float _13609 = length(_13691);
                        if (_13609 == 0.0)
                        {
                            _19191 = _19140;
                            break;
                        }
                        float _13635 = _13609 * ((dot(_4061._m3, fast::normalize(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz) * _13691)) < (-0.25)) ? 0.25 : 1.0);
                        if (_13635 == 0.0)
                        {
                            _19191 = _19140;
                            break;
                        }
                        float3 _13651 = (_4061._m0 * 0.0500000007450580596923828125) + float3(float(_357._m11) * 0.0005000000237487256526947021484375);
                        float3 _13706 = floor(_13651);
                        float3 _13709 = _13651 - _13706;
                        float3 _13717 = (_13709 * _13709) * (float3(3.0) - (_13709 * 2.0));
                        float3 _13791 = fract(_13706 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13800 = _13791 + float3(dot(_13791, _13791.yxz + float3(19.1900005340576171875)));
                        float _13802 = _13800.x;
                        float _13804 = _13800.y;
                        float _13807 = _13800.z;
                        float3 _13834 = fract((_13706 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13843 = _13834 + float3(dot(_13834, _13834.yxz + float3(19.1900005340576171875)));
                        float _13845 = _13843.x;
                        float _13847 = _13843.y;
                        float _13850 = _13843.z;
                        float _13731 = _13717.x;
                        float3 _13877 = fract((_13706 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13886 = _13877 + float3(dot(_13877, _13877.yxz + float3(19.1900005340576171875)));
                        float _13888 = _13886.x;
                        float _13890 = _13886.y;
                        float _13893 = _13886.z;
                        float3 _13920 = fract((_13706 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13929 = _13920 + float3(dot(_13920, _13920.yxz + float3(19.1900005340576171875)));
                        float _13931 = _13929.x;
                        float _13933 = _13929.y;
                        float _13936 = _13929.z;
                        float _13749 = _13717.z;
                        float3 _13963 = fract((_13706 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13972 = _13963 + float3(dot(_13963, _13963.yxz + float3(19.1900005340576171875)));
                        float _13974 = _13972.x;
                        float _13976 = _13972.y;
                        float _13979 = _13972.z;
                        float3 _14006 = fract((_13706 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14015 = _14006 + float3(dot(_14006, _14006.yxz + float3(19.1900005340576171875)));
                        float _14017 = _14015.x;
                        float _14019 = _14015.y;
                        float _14022 = _14015.z;
                        float3 _14049 = fract((_13706 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14058 = _14049 + float3(dot(_14049, _14049.yxz + float3(19.1900005340576171875)));
                        float _14060 = _14058.x;
                        float _14062 = _14058.y;
                        float _14065 = _14058.z;
                        float3 _14092 = fract((_13706 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14101 = _14092 + float3(dot(_14092, _14092.yxz + float3(19.1900005340576171875)));
                        float _14103 = _14101.x;
                        float _14105 = _14101.y;
                        float _14108 = _14101.z;
                        float _13786 = mix(mix(mix(dot(_13709, float3(-1.0) + (fract(float3((_13802 + _13804) * _13807, (_13802 + _13807) * _13804, (_13804 + _13807) * _13802)) * 2.0)), dot(_13709 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13845 + _13847) * _13850, (_13845 + _13850) * _13847, (_13847 + _13850) * _13845)) * 2.0)), _13731), mix(dot(_13709 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13888 + _13890) * _13893, (_13888 + _13893) * _13890, (_13890 + _13893) * _13888)) * 2.0)), dot(_13709 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13931 + _13933) * _13936, (_13931 + _13936) * _13933, (_13933 + _13936) * _13931)) * 2.0)), _13731), _13749), mix(mix(dot(_13709 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13974 + _13976) * _13979, (_13974 + _13979) * _13976, (_13976 + _13979) * _13974)) * 2.0)), dot(_13709 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_14017 + _14019) * _14022, (_14017 + _14022) * _14019, (_14019 + _14022) * _14017)) * 2.0)), _13731), mix(dot(_13709 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_14060 + _14062) * _14065, (_14060 + _14065) * _14062, (_14062 + _14065) * _14060)) * 2.0)), dot(_13709 - float3(1.0), float3(-1.0) + (fract(float3((_14103 + _14105) * _14108, (_14103 + _14108) * _14105, (_14105 + _14108) * _14103)) * 2.0)), _13731), _13749), _13717.y);
                        _19191 = _19140 + fast::max(float3(0.0), ((_11415 + _19140) * _13635) * fast::clamp(powr(1.019999980926513671875 - abs(_13786), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _14158 = (_1078._m7 & 112) != int(0u);
                    bool _14162 = (_1078._m7 & 8) != int(0u);
                    bool _14165 = _1078._m13 != 0;
                    float _14303 = 1.0 - fast::clamp(_10907 * 0.001953125, 0.0, 1.0);
                    float3 _19193;
                    float3 _19194;
                    _19194 = _19191;
                    _19193 = _19137;
                    float3 _20756;
                    float3 _20757;
                    float _20912;
                    float _19341;
                    for (int _19192 = 0; _19192 < _357._m27; _19341 = _20912, _19194 = _20757, _19193 = _20756, _19192++)
                    {
                        float3 _14187 = fast::normalize(_357._m2 * float4(_357._m29[_19192]._m0.xyz, 0.0)).xyz;
                        float _14191 = dot(_14187, _19124);
                        float _19309;
                        if ((_14158 || _14162) || _14165)
                        {
                            _19309 = abs(_14191);
                        }
                        else
                        {
                            _19309 = fast::max(0.0, _14191);
                        }
                        if (_19309 <= 0.0)
                        {
                            _20912 = _19341;
                            _20757 = _19194;
                            _20756 = _19193;
                            continue;
                        }
                        float _19375;
                        if (_357._m29[_19192]._m5 > 0.0)
                        {
                            float _14347 = mix(1.0, _1675.sample(_1675Smplr, (((_4061._m0.xy + (_357._m41.xy * (_357._m41.z - _4061._m0.z))) - _357._m40.xy) * _357._m40.zw), level(0.0)).x, _357._m29[_19192]._m5 * fast::clamp(1.0 - ((_4061._m0.z - _357._m41.z) * _357._m41.w), 0.0, 1.0));
                            if (_14347 <= 0.0)
                            {
                                _20912 = _19341;
                                _20757 = _19194;
                                _20756 = _19193;
                                continue;
                            }
                            _19375 = _14347;
                        }
                        else
                        {
                            _19375 = 1.0;
                        }
                        float _19336;
                        do
                        {
                            if (_357._m29[_19192]._m3 == 0)
                            {
                                _19336 = 1.0;
                                break;
                            }
                            float2 _14399 = float2(1.0) / float2(int3(_1791.get_width(), _1791.get_height(), _1791.get_array_size()).xy);
                            bool _19328;
                            float _19337;
                            int _19312 = 0;
                            for (;;)
                            {
                                if (_19312 < _357._m29[_19192]._m3)
                                {
                                    int _14482 = _19312 / 4;
                                    int _14484 = spvSMod(_19312, 4);
                                    float4 _14500 = _357._m29[_19192]._m7[_19312] * float4(_4061._m0 + (_11361 * _357._m29[_19192]._m2[_14482][_14484]), 1.0);
                                    float _14503 = _14500.x * 0.5;
                                    float _14504 = _14503 + 0.5;
                                    float _14507 = _14500.y * 0.5;
                                    float _14508 = 0.5 - _14507;
                                    float _14510 = _14500.z;
                                    float3 _14511 = float3(_14504, _14508, _14510);
                                    float _14527 = _14399.x * 2.0;
                                    float _14528 = fast::min(fast::min(_14504, _14508), fast::min(0.5 - _14503, _14507 + 0.5)) - _14527;
                                    if ((isunordered(_14528, 0.0) || _14528 < 0.0))
                                    {
                                        _19312++;
                                        continue;
                                    }
                                    float _14576 = float(_357._m29[_19192]._m4 + _19312);
                                    int _19313;
                                    float _19314;
                                    _19314 = 0.0;
                                    _19313 = -1;
                                    float _19335;
                                    for (; _19313 <= 1; _19314 = _19335, _19313++)
                                    {
                                        _19335 = _19314;
                                        for (int _19333 = -1; _19333 <= 1; )
                                        {
                                            float4 _14603 = float4(_14511.xy + (float2(float(_19313), float(_19333)) * _14399), _14576, _14510);
                                            _19335 += _1791.sample_compare(_1791Smplr, _14603.xy, uint(rint(_14603.z)), _14510);
                                            _19333++;
                                            continue;
                                        }
                                    }
                                    float _14617 = _19314 * 0.111111111938953399658203125;
                                    int _14548 = _19312 + 1;
                                    bool _14554 = _357._m29[_19192]._m6 > 0.0;
                                    float _19315;
                                    if ((_14548 == _357._m29[_19192]._m3) && _14554)
                                    {
                                        _19315 = mix(1.0, _14617, fast::clamp(_14528 / _357._m29[_19192]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _19315 = _14617;
                                    }
                                    float _14424 = _14528 * 10.0;
                                    bool _14426 = _14424 < 1.0;
                                    bool _14433;
                                    if (_14426)
                                    {
                                        _14433 = _14548 < _357._m29[_19192]._m3;
                                    }
                                    else
                                    {
                                        _14433 = _14426;
                                    }
                                    float _19325;
                                    if (_14433)
                                    {
                                        float4 _14642 = _357._m29[_19192]._m7[_14548] * float4(_4061._m0 + (_11361 * _357._m29[_19192]._m2[_14548 / 4][spvSMod(_14548, 4)]), 1.0);
                                        float _14645 = _14642.x * 0.5;
                                        float _14646 = _14645 + 0.5;
                                        float _14649 = _14642.y * 0.5;
                                        float _14650 = 0.5 - _14649;
                                        float _14652 = _14642.z;
                                        float3 _14653 = float3(_14646, _14650, _14652);
                                        float _14670 = fast::min(fast::min(_14646, _14650), fast::min(0.5 - _14645, _14649 + 0.5)) - _14527;
                                        float _19326;
                                        if (_14670 >= 0.0)
                                        {
                                            float _14718 = float(_357._m29[_19192]._m4 + _14548);
                                            int _19320;
                                            float _19321;
                                            _19321 = 0.0;
                                            _19320 = -1;
                                            float _19332;
                                            for (; _19320 <= 1; _19321 = _19332, _19320++)
                                            {
                                                _19332 = _19321;
                                                for (int _19330 = -1; _19330 <= 1; )
                                                {
                                                    float4 _14745 = float4(_14653.xy + (float2(float(_19320), float(_19330)) * _14399), _14718, _14652);
                                                    _19332 += _1791.sample_compare(_1791Smplr, _14745.xy, uint(rint(_14745.z)), _14652);
                                                    _19330++;
                                                    continue;
                                                }
                                            }
                                            float _14759 = _19321 * 0.111111111938953399658203125;
                                            float _19322;
                                            if (((_19312 + 2) == _357._m29[_19192]._m3) && _14554)
                                            {
                                                _19322 = mix(1.0, _14759, fast::clamp(_14670 / _357._m29[_19192]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _19322 = _14759;
                                            }
                                            _19326 = mix(_19322, _19315, _14424);
                                        }
                                        else
                                        {
                                            float _19327;
                                            if (_14554)
                                            {
                                                _19327 = mix(1.0, _19315, _14424);
                                            }
                                            else
                                            {
                                                _19327 = _19315;
                                            }
                                            _19326 = _19327;
                                        }
                                        _19325 = _19326;
                                    }
                                    else
                                    {
                                        _19325 = _19315;
                                    }
                                    _19337 = _19325;
                                    _19328 = true;
                                    break;
                                }
                                else
                                {
                                    _19337 = _19341;
                                    _19328 = false;
                                    break;
                                }
                            }
                            if (_19328)
                            {
                                _19336 = _19337;
                                break;
                            }
                            _19336 = 1.0;
                            break;
                        } while(false);
                        float _14233 = _19375 * _19336;
                        if (_14233 <= 0.0)
                        {
                            _20912 = _19336;
                            _20757 = _19194;
                            _20756 = _19193;
                            continue;
                        }
                        bool _14239 = !_14165;
                        bool _14245;
                        if (_14239)
                        {
                            _14245 = _357._m19 != 0;
                        }
                        else
                        {
                            _14245 = _14239;
                        }
                        bool _14251;
                        if (_14245)
                        {
                            _14251 = _4732 != 0.0;
                        }
                        else
                        {
                            _14251 = _14245;
                        }
                        float _19473;
                        if (_14251 && (_14303 > 0.0))
                        {
                            float _19428;
                            do
                            {
                                float3 _14797 = fast::normalize(float3(dot(_14187, _4061._m4), dot(_14187, _4061._m5), dot(_14187, _4061._m3)));
                                float2 _14810 = ((_14797.xy / float2(fast::max(_14797.z, 0.100000001490116119384765625))) * _4732) * _4732;
                                float _14816 = length(_14810) / exp2(_4078.y);
                                float _14918 = fast::clamp((_14816 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14918 <= 0.0)
                                {
                                    _19428 = 1.0;
                                    break;
                                }
                                float3 _14925 = float3(_18816, 1.0);
                                float4 _14927 = _1054.sample(_1054Smplr, _14925.xy, uint(rint(_14925.z)), level(_4078.y));
                                float _14928 = _14927.w;
                                float _14829 = 1.0 - _14928;
                                float _14832 = _14918 * _14829;
                                float _14849 = fast::clamp(ceil(((_14816 * _14832) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                                float3 _14866 = float3((_14810 * _14832) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _14829) / float3(_14849);
                                float _19423;
                                float3 _19426;
                                _19426 = float3(_18816, _14928);
                                _19423 = 0.0;
                                int _19422 = 0;
                                for (;;)
                                {
                                    bool _14878 = _19422 < int(_14849);
                                    bool _14884;
                                    if (_14878)
                                    {
                                        _14884 = (_19423 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14884 = _14878;
                                    }
                                    if (_14884)
                                    {
                                        float3 _14888 = _19426 + _14866;
                                        float3 _14935 = float3(_14888.xy, 1.0);
                                        _19426 = _14888;
                                        _19423 = fast::max(_19423, _1054.sample(_1054Smplr, _14935.xy, uint(rint(_14935.z)), level(_4078.y)).w - _14888.z);
                                        _19422++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _19428 = fast::clamp(1.0 - (_19423 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _14263 = _14233 * mix(1.0, _19428, _14303);
                            if (_14263 <= 0.0)
                            {
                                _20912 = _19336;
                                _20757 = _19194;
                                _20756 = _19193;
                                continue;
                            }
                            _19473 = _14263;
                        }
                        else
                        {
                            _19473 = _14233;
                        }
                        float3 _14958 = (_357._m29[_19192]._m1.xyz * _357._m29[_19192]._m1.w) * _357._m13;
                        float3 _14971 = powr(fast::max(mix(float3(dot(_14958, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14958, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _14990 = fast::max(0.0, _14191);
                        float3 _14995 = fast::normalize(_14187 + _4066);
                        float _15008 = fast::max(0.0, dot(_4066, _19124));
                        float _15010 = _19123.w + 2.0;
                        float _15011 = 2.0 / _15010;
                        float _15017 = 1.0 - _15011;
                        float _15070 = 1.0 - fast::clamp(fast::max(0.0, dot(_14995, _4066)), 0.0, 1.0);
                        float _15073 = _15070 * _15070;
                        _20912 = _19336;
                        _20757 = _19194 + ((_14971 * _19309) * _19473);
                        _20756 = _19193 + (((_14971 * _19473) * (_18463.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11035, fast::max(_11037, _11039)), 0.0, 1.0)) - _18463.xyz) * ((_15073 * _15073) * _15070)))) * ((((_15010 * 0.5) * powr(fast::max(0.0, dot(_14995, _19124)), _19123.w)) * (0.5 / fast::max((_15008 * sqrt(((_14990 * _14990) * _15017) + _15011)) + (_14990 * sqrt(((_15008 * _15008) * _15017) + _15011)), 9.9999997473787516355514526367188e-05))) * _14990));
                    }
                    _19201 = _19193;
                    _19196 = _19194;
                    _19195 = _11415;
                }
                else
                {
                    _19201 = float3(0.0);
                    _19196 = float3(0.0);
                    _19195 = float3(0.0);
                }
                float3 _19210;
                float3 _19211;
                float3 _19212;
                if (_10909 > 0.0)
                {
                    float3 _10947 = float3(_10909);
                    bool _15121;
                    if (_4000)
                    {
                        _15121 = (_1078._m7 & 120) == 0;
                    }
                    else
                    {
                        _15121 = _4000;
                    }
                    float3 _15124 = fast::normalize(_4061._m1);
                    float3 _19198;
                    _19198 = float3(0.0);
                    float3 _20758;
                    for (int _19197 = 0; _19197 < _357._m27; _19198 = _20758, _19197++)
                    {
                        float _15137 = dot(_357._m29[_19197]._m0.xyz, _15124);
                        float _19287;
                        if (_15121)
                        {
                            _19287 = fast::max(0.0, _15137);
                        }
                        else
                        {
                            _19287 = abs(_15137);
                        }
                        if (_19287 <= 0.0)
                        {
                            _20758 = _19198;
                            continue;
                        }
                        float _19289;
                        if (_357._m29[_19197]._m5 > 0.0)
                        {
                            _19289 = mix(1.0, _1675.sample(_1675Smplr, (((_4061._m0.xy + (_357._m41.xy * (_357._m41.z - _4061._m0.z))) - _357._m40.xy) * _357._m40.zw), level(0.0)).x, _357._m29[_19197]._m5 * fast::clamp(1.0 - ((_4061._m0.z - _357._m41.z) * _357._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _19289 = 1.0;
                        }
                        float _19302;
                        if (_19289 > 0.0)
                        {
                            float _19292;
                            do
                            {
                                int _15253 = _357._m29[_19197]._m3 - 1;
                                if (_15253 < 0)
                                {
                                    _19292 = 1.0;
                                    break;
                                }
                                float4 _15334 = _357._m29[_19197]._m7[_15253] * float4(_4061._m0 + (_15124 * _357._m29[_19197]._m2[_15253 / 4][spvSMod(_15253, 4)]), 1.0);
                                float _15337 = _15334.x * 0.5;
                                float _15338 = _15337 + 0.5;
                                float _15341 = _15334.y * 0.5;
                                float _15342 = 0.5 - _15341;
                                float _15344 = _15334.z;
                                float _15362 = fast::min(fast::min(_15338, _15342), fast::min(0.5 - _15337, _15341 + 0.5)) - ((float2(1.0) / float2(int3(_1791.get_width(), _1791.get_height(), _1791.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_15362, 0.0) || _15362 < 0.0))
                                {
                                    _19292 = 1.0;
                                    break;
                                }
                                float4 _15289 = float4(_15338, _15342, float(_357._m29[_19197]._m4 + _15253), _15344);
                                float _15291 = _1791.sample_compare(_1791Smplr, _15289.xy, uint(rint(_15289.z)), _15344);
                                float _19291;
                                if (_357._m29[_19197]._m6 > 0.0)
                                {
                                    _19291 = mix(1.0, _15291, fast::clamp(_15362 / _357._m29[_19197]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19291 = _15291;
                                }
                                _19292 = _19291;
                                break;
                            } while(false);
                            _19302 = _19289 * _19292;
                        }
                        else
                        {
                            _19302 = _19289;
                        }
                        float3 _15384 = (_357._m29[_19197]._m1.xyz * _357._m29[_19197]._m1.w) * _357._m13;
                        _20758 = _19198 + ((powr(fast::max(mix(float3(dot(_15384, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _15384, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19287) * _19302);
                    }
                    _19212 = mix(_19195, _4061._m9, _10947);
                    _19211 = mix(_19196, _4061._m10 + _19198, _10947);
                    _19210 = _19201 * (1.0 - _10909);
                }
                else
                {
                    _19212 = _19195;
                    _19211 = _19196;
                    _19210 = _19201;
                }
                float4 _4546 = out.m_3995;
                float3 _15418 = powr(fast::max((powr(fast::max(_4546.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _19212 + _19211, float3(_1078._m18))) + (_19210 * _1078._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3995.x = _15418.x;
                out.m_3995.y = _15418.y;
                out.m_3995.z = _15418.z;
            }
            if ((_1078._m13 & 262144) == 262144)
            {
                float4 _4571 = out.m_3995;
                float3 _4573 = _4571.xyz + (_18842.xyz * _1078._m19);
                out.m_3995.x = _4573.x;
                out.m_3995.y = _4573.y;
                out.m_3995.z = _4573.z;
            }
            float4 _4581 = out.m_3995;
            float4 _19285;
            do
            {
                float _15551 = _357._m6.w * _357._m34;
                float3 _15625 = transpose(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz)) * _357._m2[3].xyz;
                float3 _15626 = -_15625;
                float _15578 = _15626.z;
                float _15582 = fast::min(_15578, _4061._m0.z);
                float _15586 = fast::max(_15578, _4061._m0.z);
                float _15589 = _15586 - _15582;
                float _19262;
                if (_15589 > 1.0)
                {
                    _19262 = ((fast::min(_15586, _357._m35) - fast::min(_15582, _357._m35)) + (_357._m37 * (exp((-fast::max(fast::max(_15582, _357._m35) - _357._m35, 0.0)) / _357._m37) - exp((-fast::max(fast::max(_15586, _357._m35) - _357._m35, 0.0)) / _357._m37)))) / _15589;
                }
                else
                {
                    _19262 = exp((-fast::max((0.5 * (_15582 + _15586)) - _357._m35, 0.0)) / _357._m37);
                }
                float _15565 = _15551 * smoothstep(_357._m7.x, fast::max(_357._m7.y, _357._m7.x + 1.0), _4071 * mix(_19262, 1.0, _357._m36));
                float _19267;
                do
                {
                    if (_357._m6.w <= 0.0)
                    {
                        _19267 = 0.0;
                        break;
                    }
                    float _19263;
                    do
                    {
                        if (_357._m28.y <= 0.0)
                        {
                            _19263 = 0.0;
                            break;
                        }
                        _19263 = smoothstep(_357._m28.x, fast::max(_357._m28.y, _357._m28.x + 1.0), distance(_15626, _4061._m0));
                        break;
                    } while(false);
                    float _19266;
                    do
                    {
                        if (_357._m7.w <= 0.0)
                        {
                            _19266 = 0.0;
                            break;
                        }
                        float _19265;
                        _19265 = 0.0;
                        for (int _19264 = 0; _19264 < 16; )
                        {
                            float2 _15793 = mix(_15626.xy, _4061._m0.xy, float2((float(_19264) + 0.5) * 0.0625));
                            float2 _15804 = fast::min(_15793 - _357._m8.xy, _357._m8.zw - _15793);
                            _19265 += (1.0 - smoothstep(0.0, _357._m7.w, fast::min(_15804.x, _15804.y)));
                            _19264++;
                            continue;
                        }
                        _19266 = 1.0 - exp(-(((_19265 * 0.375) * distance(_15626.xy, _4061._m0.xy)) / _357._m7.w));
                        break;
                    } while(false);
                    _19267 = _357._m6.w * fast::max(_19263, _19266);
                    break;
                } while(false);
                float _19274;
                if ((_1078._m13 & 16777216) == 16777216)
                {
                    _19274 = 1.0 - smoothstep(_1078._m23, _1078._m24, _4071);
                }
                else
                {
                    _19274 = 1.0;
                }
                if ((_1078._m13 & 67108864) == 67108864)
                {
                    float3 _15460 = mix(_4581.xyz, _357._m6.xyz, float3(_15565));
                    float4 _18714;
                    _18714.x = _15460.x;
                    _18714.y = _15460.y;
                    _18714.z = _15460.z;
                    float3 _15844 = fast::normalize(_4061._m0 + _15625);
                    float4 _15878 = _949.sample(_949Smplr, float3(-_15844.x, _15844.yz));
                    float _15901 = fast::max(dot(_15844, _357._m31.xyz), 0.0);
                    float _15905 = 1.0 - abs(_15844.z);
                    float _19280;
                    do
                    {
                        if (_357._m7.z <= 0.0)
                        {
                            _19280 = 0.0;
                            break;
                        }
                        float3 _15960 = fast::normalize(_15844);
                        float _15962 = _15960.z;
                        float _19279;
                        if (_15962 > 0.0)
                        {
                            _19279 = fast::clamp((fast::max(_357._m35 - _15578, 0.0) + (_357._m37 * exp((-fast::max(fast::max(_15578, _357._m35) - _357._m35, 0.0)) / _357._m37))) / (_15962 * _357._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19279 = 1.0;
                        }
                        _19280 = (_15551 * (1.0 - smoothstep(0.0, _357._m7.z, _15962))) * mix(_19279, 1.0, _357._m36);
                        break;
                    } while(false);
                    _19285 = float4(mix(_18714.xyz, mix((_15878.xyz * _357._m30.xyz) + (_357._m33.xyz * ((((((_15901 * _15901) * _15901) * _15901) * _15905) * _15905) + (0.5 * powr(_15901, 64.0)))), _357._m6.xyz, float3(fast::max(_19280, _357._m6.w * _357._m30.w))), float3(_19267)), _4581.w * _19274);
                    break;
                }
                float4 _19286;
                if (_1078._m25 < 0.0)
                {
                    if (_19274 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _15501 = mix(_4581.xyz, _357._m6.xyz, float3(_15565));
                    float4 _18736 = _4581;
                    _18736.x = _15501.x;
                    _18736.y = _15501.y;
                    _18736.z = _15501.z;
                    float3 _16045 = fast::normalize(_4061._m0 + _15625);
                    float4 _16079 = _949.sample(_949Smplr, float3(-_16045.x, _16045.yz));
                    float _16102 = fast::max(dot(_16045, _357._m31.xyz), 0.0);
                    float _16106 = 1.0 - abs(_16045.z);
                    float _19276;
                    do
                    {
                        if (_357._m7.z <= 0.0)
                        {
                            _19276 = 0.0;
                            break;
                        }
                        float3 _16161 = fast::normalize(_16045);
                        float _16163 = _16161.z;
                        float _19275;
                        if (_16163 > 0.0)
                        {
                            _19275 = fast::clamp((fast::max(_357._m35 - _15578, 0.0) + (_357._m37 * exp((-fast::max(fast::max(_15578, _357._m35) - _357._m35, 0.0)) / _357._m37))) / (_16163 * _357._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19275 = 1.0;
                        }
                        _19276 = (_15551 * (1.0 - smoothstep(0.0, _357._m7.z, _16163))) * mix(_19275, 1.0, _357._m36);
                        break;
                    } while(false);
                    float3 _15514 = mix(_18736.xyz, mix((_16079.xyz * _357._m30.xyz) + (_357._m33.xyz * ((((((_16102 * _16102) * _16102) * _16102) * _16106) * _16106) + (0.5 * powr(_16102, 64.0)))), _357._m6.xyz, float3(fast::max(_19276, _357._m6.w * _357._m30.w))), float3(_19267));
                    float4 _18749 = _18736;
                    _18749.x = _15514.x;
                    _18749.y = _15514.y;
                    _18749.z = _15514.z;
                    _19286 = _18749;
                }
                else
                {
                    _19286 = mix(float4(_1078._m25, _1078._m25, _1078._m25, _1078._m26), _4581, float4(((1.0 - _15565) * (1.0 - _19267)) * _19274));
                }
                _19285 = _19286;
                break;
            } while(false);
            out.m_3995 = _19285;
        }
        if (_357._m26 == 1)
        {
            float3 _20119;
            do
            {
                int3 _16290 = clamp(int3(floor(((_4061._m0 - _357._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_357._m5._m3.xyz) - int3(1));
                int _16317 = (((((_16290.z * int(_357._m5._m3.y)) + _16290.y) * int(_357._m5._m3.x)) + _16290.x) * 2) + 1;
                if (_1407._m0[_16317] < 3)
                {
                    _20119 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1407._m0[_16317] < 6)
                    {
                        _20119 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1407._m0[_16317] < 9)
                        {
                            _20119 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _20119 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3995.x = _20119.x;
            out.m_3995.y = _20119.y;
            out.m_3995.z = _20119.z;
        }
        break;
    } while(false);
    return out;
}


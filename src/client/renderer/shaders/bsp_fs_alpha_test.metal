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

struct _3118
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3120
{
    int _m0;
    _3118 _m1[1];
};

struct _3150
{
    int _m0;
    _3118 _m1[1];
};

struct _3157
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18618 = {};
constant float3 _18622 = {};
constant float4 _18632 = {};
constant float4 _21059 = {};

constant spvUnsafeArray<float2, 16> _2466 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3961 [[color(0)]];
    float m_3949 [[color(1)]];
};

struct main0_in
{
    float3 m_4027_m0 [[user(locn0)]];
    float3 m_4027_m1 [[user(locn1)]];
    float3 m_4027_m2 [[user(locn2)]];
    float3 m_4027_m3 [[user(locn3)]];
    float3 m_4027_m4 [[user(locn4)]];
    float3 m_4027_m5 [[user(locn5)]];
    float2 m_4027_m6 [[user(locn6)]];
    float3 m_4027_m7 [[user(locn7)]];
    float4 m_4027_m8 [[user(locn8)]];
    float3 m_4027_m9 [[user(locn9)]];
    float3 m_4027_m10 [[user(locn10)]];
    float m_4027_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _351& _353 [[buffer(0)]], constant _3157& _3159 [[buffer(1)]], constant _1052& _1054 [[buffer(2)]], const device _3120& _3122 [[buffer(3)]], const device _3150& _3152 [[buffer(4)]], const device _1371& _1373 [[buffer(5)]], const device _1388& _1390 [[buffer(6)]], texture2d_array<float> _1030 [[texture(0)]], depth2d<float> _2199 [[texture(1)]], depth2d<float> _2210 [[texture(2)]], depth2d<float> _2221 [[texture(3)]], depth2d<float> _2232 [[texture(4)]], depth2d<float> _2243 [[texture(5)]], depth2d<float> _2250 [[texture(6)]], texture3d<float> _1447 [[texture(7)]], texture3d<float> _1462 [[texture(8)]], texturecube<float> _925 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], texture2d<float> _4323 [[texture(12)]], texture2d_array<float> _4008 [[texture(13)]], depth2d_array<float> _1757 [[texture(14)]], texture2d<float> _1641 [[texture(15)]], sampler _1030Smplr [[sampler(0)]], sampler _2199Smplr [[sampler(1)]], sampler _2210Smplr [[sampler(2)]], sampler _2221Smplr [[sampler(3)]], sampler _2232Smplr [[sampler(4)]], sampler _2243Smplr [[sampler(5)]], sampler _2250Smplr [[sampler(6)]], sampler _1447Smplr [[sampler(7)]], sampler _1462Smplr [[sampler(8)]], sampler _925Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _4323Smplr [[sampler(12)]], sampler _4008Smplr [[sampler(13)]], sampler _1757Smplr [[sampler(14)]], sampler _1641Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _4027 = {};
    _4027._m0 = in.m_4027_m0;
    _4027._m1 = in.m_4027_m1;
    _4027._m2 = in.m_4027_m2;
    _4027._m3 = in.m_4027_m3;
    _4027._m4 = in.m_4027_m4;
    _4027._m5 = in.m_4027_m5;
    _4027._m6 = in.m_4027_m6;
    _4027._m7 = in.m_4027_m7;
    _4027._m8 = in.m_4027_m8;
    _4027._m9 = in.m_4027_m9;
    _4027._m10 = in.m_4027_m10;
    _4027._m11 = in.m_4027_m11;
    do
    {
        out.m_3949 = gl_FragCoord.z;
        if (_353._m25 != 0)
        {
            out.m_3961 = float4(1.0);
            break;
        }
        bool _3966 = _1054._m13 == 0;
        bool _3974;
        if (_3966)
        {
            _3974 = (_1054._m7 & 24576) != 0;
        }
        else
        {
            _3974 = _3966;
        }
        bool _3981;
        if (_3974)
        {
            _3981 = (_1054._m7 & 112) == 0;
        }
        else
        {
            _3981 = _3974;
        }
        bool _3987;
        if (_3981)
        {
            _3987 = _3159._m2 >= 0;
        }
        else
        {
            _3987 = _3981;
        }
        if (_3987)
        {
            float2 _3998 = gl_FragCoord.xy / float2(_353._m0.zw);
            float2 _20587;
            if (_3159._m3 != 0)
            {
                float2 _17991 = _3998;
                _17991.x = 1.0 - _3998.x;
                _20587 = _17991;
            }
            else
            {
                _20587 = _3998;
            }
            float3 _4016 = float3(_20587, float(_3159._m2));
            out.m_3961 = float4(_4008.sample(_4008Smplr, _4016.xy, uint(rint(_4016.z))).xyz, 1.0);
            break;
        }
        float _4698;
        float3 _4032 = fast::normalize(-_4027._m2);
        float _4037 = length(_4027._m2);
        float2 _4044;
        _4044.x = _1030.calculate_clamped_lod(_1030Smplr, _4027._m6);
        _4044.y = _1030.calculate_unclamped_lod(_1030Smplr, _4027._m6);
        float2 _18670;
        do
        {
            _4698 = _1054._m11;
            if (_4698 == 0.0)
            {
                _18670 = _4027._m6;
                break;
            }
            float _4897 = 1.0 - fast::clamp((_4037 - _353._m17) * 0.001953125, 0.0, 1.0);
            if (_4897 <= 0.0)
            {
                _18670 = _4027._m6;
                break;
            }
            float3 _4730 = fast::normalize(_4032 * float3x3(_4027._m4, _4027._m5, _4027._m3));
            float2 _4743 = ((_4730.xy / float2(fast::max(_4730.z, 0.100000001490116119384765625))) * _4698) * _4698;
            float _4749 = length(_4743) / exp2(_4044.y);
            float _4753 = fast::clamp((_4749 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4897;
            if (_4753 <= 0.0)
            {
                _18670 = _4027._m6;
                break;
            }
            float _4773 = fast::clamp(ceil(((_4749 * _4753) * 2.0) * _353._m20), 1.0, 64.0 * _353._m20);
            float2 _4783 = (_4743 * _4753) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy));
            float2 _4786 = _4783 / float2(_4773);
            float _4788 = 1.0 / _4773;
            float2 _4798 = _4027._m6 + (_4783 * (1.0 - _1054._m12));
            float3 _4922 = float3(_4798, 1.0);
            float _4915 = 1.0 - _1030.sample(_1030Smplr, _4922.xy, uint(rint(_4922.z)), level(_4044.y)).w;
            float _18656;
            float _18657;
            float _18660;
            float _18662;
            float2 _18666;
            float2 _18668;
            float2 _18668_copy;
            _18668 = _4798;
            _18666 = _4798;
            _18662 = 0.0;
            _18660 = _4915;
            _18657 = _4915;
            _18656 = 0.0;
            for (int _18655 = 0; (_18655 < int(_4773)) && (_18656 < _18657); )
            {
                float2 _4822 = _18668 - _4786;
                float3 _4940 = float3(_4822, 1.0);
                _18668_copy = _18668;
                _18668 = _4822;
                _18666 = _18668_copy;
                _18662 = _18656;
                _18660 = _18657;
                _18657 = 1.0 - _1030.sample(_1030Smplr, _4940.xy, uint(rint(_4940.z)), level(_4044.y)).w;
                _18656 += _4788;
                _18655++;
                continue;
            }
            float _18659;
            float _18661;
            float _18663;
            float _18664;
            float2 _18665;
            float2 _18667;
            _18667 = _18668;
            _18665 = _18666;
            _18664 = _18656;
            _18663 = _18657;
            _18661 = _18662;
            _18659 = _18660;
            for (int _18658 = 0; _18658 < _353._m22; )
            {
                float2 _4843 = _18665 + _18667;
                float2 _4844 = _4843 * 0.5;
                float _4847 = _18661 + _18664;
                float _4848 = _4847 * 0.5;
                float3 _4958 = float3(_4844, 1.0);
                float _4951 = 1.0 - _1030.sample(_1030Smplr, _4958.xy, uint(rint(_4958.z)), level(_4044.y)).w;
                bool _4855 = _4848 < _4951;
                bool2 _21061 = bool2(_4855);
                _18667 = select(_4844, _18667, _21061);
                _18665 = select(_18665, _4844, _21061);
                _18664 = _4855 ? _18664 : _4848;
                _18663 = _4855 ? _18663 : _4951;
                _18661 = _4855 ? _4848 : _18661;
                _18659 = _4855 ? _4951 : _18659;
                _18658++;
                continue;
            }
            float _4871 = _18659 - _18661;
            _18670 = mix(_18665, _18667, float2(fast::clamp(_4871 / fast::max(_4871 - (_18663 - _18664), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3966)
        {
            float3 _4968 = float3(_18670, 0.0);
            float4 _4969 = _1030.sample(_1030Smplr, _4968.xy, uint(rint(_4968.z)));
            if ((_1054._m7 & 1024) == 1024)
            {
                if (_4969.w < _1054._m8)
                {
                    discard_fragment();
                }
            }
            float4 _19773;
            if (_353._m26 == 2)
            {
                float3 _19771;
                do
                {
                    int3 _5029 = clamp(int3(floor(((_4027._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _5056 = (((((_5029.z * int(_353._m5._m3.y)) + _5029.y) * int(_353._m5._m3.x)) + _5029.x) * 2) + 1;
                    if (_1373._m0[_5056] < 3)
                    {
                        _19771 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1373._m0[_5056] < 6)
                        {
                            _19771 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1373._m0[_5056] < 9)
                            {
                                _19771 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19771 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4978 = _19771 * (0.5 + dot(_4969.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17998 = _4969;
                _17998.x = _4978.x;
                _17998.y = _4978.y;
                _17998.z = _4978.z;
                _19773 = _17998;
            }
            else
            {
                _19773 = _4969;
            }
            out.m_3961 = _19773;
            out.m_3961 *= _4027._m8;
            float _5075 = _4037 - _353._m17;
            float _5077 = fast::clamp(_5075 * 0.0078125, 0.0, 1.0);
            float3 _19891;
            float3 _19892;
            float3 _19897;
            float4 _19912;
            float3 _19916;
            if (_5077 < 1.0)
            {
                float4 _19819;
                float3 _19820;
                if ((_1054._m13 & 131072) == 131072)
                {
                    float _5154 = powr(1.0 + _1054._m10, 4.0);
                    _19820 = fast::normalize(_4027._m3);
                    _19819 = float4(_19773.xyz * powr(8.0 / (_5154 + 2.0), 0.4545454680919647216796875), _5154);
                }
                else
                {
                    float3 _5216 = float3(_18670, 1.0);
                    float3 _5227 = float3(_1054._m9, _1054._m9, 1.0);
                    float3 _5250 = float3(_18670, 2.0);
                    float4 _5251 = _1030.sample(_1030Smplr, _5250.xy, uint(rint(_5250.z)));
                    float2 _5272;
                    _5272.x = _1030.calculate_clamped_lod(_1030Smplr, _18670);
                    _5272.y = _1030.calculate_unclamped_lod(_1030Smplr, _18670);
                    float _5294 = powr(1.0 + (_1054._m10 * _5251.w), 4.0);
                    _19820 = fast::normalize(float3x3(_4027._m4, _4027._m5, _4027._m3) * (((_1030.sample(_1030Smplr, _5216.xy, uint(rint(_5216.z))).xyz * 2.0) - float3(1.0)) * _5227));
                    _19819 = float4(_5251.xyz, _5294 * fast::min(1.0 / (1.0 + (_5294 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _5216.xy, uint(rint(_5216.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5227), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5294 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _5216.xy, uint(rint(_5216.z)), level(fast::max(1.0, _5272.x))).xyz * 2.0) - float3(1.0)) * _5227), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5350 = powr(fast::max(_19819.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _5203 = _5350.x;
                float4 _18005 = _19819;
                _18005.x = _5203;
                float _5205 = _5350.y;
                _18005.y = _5205;
                float _5207 = _5350.z;
                _18005.z = _5207;
                float _5358 = fract(sin(dot(_4027._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5089 = sin(_5358);
                float _5091 = cos(_5358);
                float3 _5473 = fast::normalize(_4027._m1);
                float _5494 = 0.5 * _5473.z;
                float4 _5532 = _1462.sample(_1462Smplr, _4027._m7);
                float4 _5539 = _1462.sample(_1462Smplr, _4027._m7);
                float _5504 = fast::max(0.25, _5532.y) * (1.0 - (_5539.x * _353._m16));
                float3 _19822;
                _19822 = float3(0.0);
                for (int _19821 = 0; _19821 < _353._m27; )
                {
                    float3 _5592 = (_353._m29[_19821]._m1.xyz * _353._m29[_19821]._m1.w) * _353._m13;
                    _19822 += (powr(fast::max(mix(float3(dot(_5592, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5592, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_19821]._m0.z, 0.0));
                    _19821++;
                    continue;
                }
                float3 _5527 = (powr(fast::max((powr(float3(2.0) + _925.sample(_925Smplr, _5473, level(6.0)).xyz, float3(2.0)) * float3(_353._m12)) * _5504, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5494)) + (((_19822 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5504), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5494));
                float3 _19834;
                float3 _19837;
                if (_353._m23 == 0)
                {
                    int3 _5633 = clamp(int3(floor(((_4027._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _5654 = ((((_5633.z * int(_353._m5._m3.y)) + _5633.y) * int(_353._m5._m3.x)) + _5633.x) * 2;
                    int _5660 = _5654 + 1;
                    float3 _19835;
                    float3 _19838;
                    _19838 = float3(0.0);
                    _19835 = float3(0.0);
                    float3 _20555;
                    float3 _20556;
                    for (int _19823 = 0; _19823 < _1373._m0[_5660]; _19838 = _20556, _19835 = _20555, _19823++)
                    {
                        int _5403 = _1373._m0[_5654] + _19823;
                        do
                        {
                            float3 _5700 = _3122._m1[_1390._m0[_5403]]._m0.xyz - _4027._m0;
                            float _5709 = fast::clamp(1.0 - (length(_5700) / _3122._m1[_1390._m0[_5403]]._m0.w), 0.0, 1.0);
                            if (_5709 <= 0.0)
                            {
                                _20556 = _19838;
                                _20555 = _19835;
                                break;
                            }
                            float3 _5723 = fast::normalize(_353._m2 * float4(_5700, 0.0)).xyz;
                            bool _5734 = _1054._m13 != 0;
                            float _5738 = dot(_5723, _19820);
                            float _20371;
                            if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _5734)
                            {
                                _20371 = abs(_5738);
                            }
                            else
                            {
                                _20371 = fast::max(0.0, _5738);
                            }
                            if ((_5709 * _20371) <= 0.0)
                            {
                                _20556 = _19838;
                                _20555 = _19835;
                                break;
                            }
                            float3 _5830 = (_3122._m1[_1390._m0[_5403]]._m1.xyz * _3122._m1[_1390._m0[_5403]]._m1.w) * _353._m13;
                            float3 _5843 = powr(fast::max(mix(float3(dot(_5830, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5830, float3(_353._m14)) * _5709, float3(0.0)), float3(2.2000000476837158203125));
                            float _20429;
                            do
                            {
                                if (_3122._m1[_1390._m0[_5403]]._m2.x < 0.0)
                                {
                                    _20429 = 1.0;
                                    break;
                                }
                                float2 _5906 = float2(int2(_2199.get_width(), _2199.get_height()));
                                float2 _5913 = _3122._m1[_1390._m0[_5403]]._m2 / _5906;
                                float3 _5923 = _4027._m0 - _3122._m1[_1390._m0[_5403]]._m0.xyz;
                                float _5935 = ((_3122._m1[_1390._m0[_5403]]._m0.w * 3.0) * (length(_5923) / _3122._m1[_1390._m0[_5403]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5957 = (_4027._m0 + ((_4027._m1 * _5935) * (1.0 - fast::max(dot(_4027._m1, fast::normalize(-_5923)), 0.0)))) - _3122._m1[_1390._m0[_5403]]._m0.xyz;
                                float _5963 = length(_5957) / _3122._m1[_1390._m0[_5403]]._m0.w;
                                float3 _6094 = abs(_5957);
                                float _6096 = _6094.x;
                                float _6098 = _6094.y;
                                bool _6099 = _6096 >= _6098;
                                bool _6107;
                                if (_6099)
                                {
                                    _6107 = _6096 >= _6094.z;
                                }
                                else
                                {
                                    _6107 = _6099;
                                }
                                int _20374;
                                if (_6107)
                                {
                                    _20374 = (_5957.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6133 = _6098 >= _6096;
                                    bool _6141;
                                    if (_6133)
                                    {
                                        _6141 = _6098 >= _6094.z;
                                    }
                                    else
                                    {
                                        _6141 = _6133;
                                    }
                                    int _20376;
                                    if (_6141)
                                    {
                                        _20376 = (_5957.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20376 = (_5957.z > 0.0) ? 4 : 5;
                                    }
                                    _20374 = _20376;
                                }
                                float3 _20379;
                                float3 _20384;
                                if (_20374 == 0)
                                {
                                    _20384 = float3(0.0, -1.0, 0.0);
                                    _20379 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20380;
                                    float3 _20385;
                                    if (_20374 == 1)
                                    {
                                        _20385 = float3(0.0, -1.0, 0.0);
                                        _20380 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20381;
                                        float3 _20386;
                                        if (_20374 == 2)
                                        {
                                            _20386 = float3(0.0, 0.0, 1.0);
                                            _20381 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6205 = _20374 == 3;
                                            float3 _20382;
                                            if (_6205)
                                            {
                                                _20382 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20382 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20374 == 4));
                                            }
                                            _20386 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6205));
                                            _20381 = _20382;
                                        }
                                        _20385 = _20386;
                                        _20380 = _20381;
                                    }
                                    _20384 = _20385;
                                    _20379 = _20380;
                                }
                                float2 _5975 = float2(0.5) / _5906;
                                float2 _5978 = _5913 + _5975;
                                float2 _5984 = (_5913 + float2(0.03125)) - _5975;
                                float _5991 = _5709 * fast::clamp(1.0 - (_4037 * 0.00048828125), 0.0, 1.0);
                                int _20389;
                                if (_5991 > 0.300000011920928955078125)
                                {
                                    _20389 = 1;
                                }
                                else
                                {
                                    _20389 = (_5991 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6004 = max(1, (_353._m18 / _20389));
                                float _20391;
                                _20391 = 0.0;
                                float _6078;
                                for (int _20390 = 0; _20390 < _6004; _20391 = _6078, _20390++)
                                {
                                    float3 _6050 = _5957 + (((_20379 * ((_5091 * _2466[_20390].x) - (_5089 * _2466[_20390].y))) - (_20384 * ((_5089 * _2466[_20390].x) + (_5091 * _2466[_20390].y)))) * _5935);
                                    float3 _6222 = abs(_6050);
                                    float _6224 = _6222.x;
                                    float _6226 = _6222.y;
                                    bool _6227 = _6224 >= _6226;
                                    bool _6235;
                                    if (_6227)
                                    {
                                        _6235 = _6224 >= _6222.z;
                                    }
                                    else
                                    {
                                        _6235 = _6227;
                                    }
                                    float _20392;
                                    float _20397;
                                    float _20402;
                                    int _20407;
                                    if (_6235)
                                    {
                                        bool _6241 = _6050.x > 0.0;
                                        float _20393;
                                        if (_6241)
                                        {
                                            _20393 = -_6050.z;
                                        }
                                        else
                                        {
                                            _20393 = _6050.z;
                                        }
                                        _20407 = _6241 ? 0 : 1;
                                        _20402 = _6224;
                                        _20397 = -_6050.y;
                                        _20392 = _20393;
                                    }
                                    else
                                    {
                                        bool _6261 = _6226 >= _6224;
                                        bool _6269;
                                        if (_6261)
                                        {
                                            _6269 = _6226 >= _6222.z;
                                        }
                                        else
                                        {
                                            _6269 = _6261;
                                        }
                                        float _20394;
                                        float _20399;
                                        float _20404;
                                        int _20409;
                                        if (_6269)
                                        {
                                            bool _6275 = _6050.y > 0.0;
                                            float _20400;
                                            if (_6275)
                                            {
                                                _20400 = _6050.z;
                                            }
                                            else
                                            {
                                                _20400 = -_6050.z;
                                            }
                                            _20409 = _6275 ? 2 : 3;
                                            _20404 = _6226;
                                            _20399 = _20400;
                                            _20394 = _6050.x;
                                        }
                                        else
                                        {
                                            bool _6293 = _6050.z > 0.0;
                                            float _20396;
                                            if (_6293)
                                            {
                                                _20396 = _6050.x;
                                            }
                                            else
                                            {
                                                _20396 = -_6050.x;
                                            }
                                            _20409 = _6293 ? 4 : 5;
                                            _20404 = _6222.z;
                                            _20399 = -_6050.y;
                                            _20394 = _20396;
                                        }
                                        _20407 = _20409;
                                        _20402 = _20404;
                                        _20397 = _20399;
                                        _20392 = _20394;
                                    }
                                    float2 _6318 = (float2(_20392, _20397) / float2(2.0 * _20402)) + float2(0.5);
                                    _6318.y = 1.0 - _6318.y;
                                    float3 _6074 = float3(fast::clamp(_5913 + (_6318 * float2(0.03125)), _5978, _5984), _5963);
                                    float _20412;
                                    do
                                    {
                                        if (_20407 == 0)
                                        {
                                            _20412 = _2199.sample_compare(_2199Smplr, _6074.xy, _5963);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20407 == 1)
                                            {
                                                _20412 = _2210.sample_compare(_2210Smplr, _6074.xy, _5963);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20407 == 2)
                                                {
                                                    _20412 = _2221.sample_compare(_2221Smplr, _6074.xy, _5963);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20407 == 3)
                                                    {
                                                        _20412 = _2232.sample_compare(_2232Smplr, _6074.xy, _5963);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20407 == 4)
                                                        {
                                                            _20412 = _2243.sample_compare(_2243Smplr, _6074.xy, _5963);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20412 = _2250.sample_compare(_2250Smplr, _6074.xy, _5963);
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
                                    _6078 = _20391 + _20412;
                                }
                                _20429 = _20391 / float(_6004);
                                break;
                            } while(false);
                            if (_20429 <= 0.0)
                            {
                                _20556 = _19838;
                                _20555 = _19835;
                                break;
                            }
                            bool _5771 = !_5734;
                            bool _5777;
                            if (_5771)
                            {
                                _5777 = _353._m19 != 0;
                            }
                            else
                            {
                                _5777 = _5771;
                            }
                            float _20542;
                            if (_5777)
                            {
                                float _20509;
                                do
                                {
                                    float3 _6412 = fast::normalize(float3(dot(_5723, _4027._m4), dot(_5723, _4027._m5), dot(_5723, _4027._m3)));
                                    float2 _6425 = ((_6412.xy / float2(fast::max(_6412.z, 0.100000001490116119384765625))) * _4698) * _4698;
                                    float _6431 = length(_6425) / exp2(_4044.y);
                                    float _6533 = fast::clamp((_6431 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6533 <= 0.0)
                                    {
                                        _20509 = 1.0;
                                        break;
                                    }
                                    float3 _6540 = float3(_18670, 1.0);
                                    float4 _6542 = _1030.sample(_1030Smplr, _6540.xy, uint(rint(_6540.z)), level(_4044.y));
                                    float _6543 = _6542.w;
                                    float _6444 = 1.0 - _6543;
                                    float _6447 = _6533 * _6444;
                                    float _6464 = fast::clamp(ceil(((_6431 * _6447) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                    float3 _6481 = float3((_6425 * _6447) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _6444) / float3(_6464);
                                    float _20504;
                                    float3 _20507;
                                    _20507 = float3(_18670, _6543);
                                    _20504 = 0.0;
                                    int _20503 = 0;
                                    for (;;)
                                    {
                                        bool _6493 = _20503 < int(_6464);
                                        bool _6499;
                                        if (_6493)
                                        {
                                            _6499 = (_20504 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6499 = _6493;
                                        }
                                        if (_6499)
                                        {
                                            float3 _6503 = _20507 + _6481;
                                            float3 _6550 = float3(_6503.xy, 1.0);
                                            _20507 = _6503;
                                            _20504 = fast::max(_20504, _1030.sample(_1030Smplr, _6550.xy, uint(rint(_6550.z)), level(_4044.y)).w - _6503.z);
                                            _20503++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20509 = fast::clamp(1.0 - (_20504 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5784 = _20429 * _20509;
                                if (_5784 <= 0.0)
                                {
                                    _20556 = _19838;
                                    _20555 = _19835;
                                    break;
                                }
                                _20542 = _5784;
                            }
                            else
                            {
                                _20542 = _20429;
                            }
                            float _6572 = fast::max(0.0, _5738);
                            float3 _6577 = fast::normalize(_5723 + _4032);
                            float _6590 = fast::max(0.0, dot(_4032, _19820));
                            float _6592 = _19819.w + 2.0;
                            float _6593 = 2.0 / _6592;
                            float _6599 = 1.0 - _6593;
                            float _6652 = 1.0 - fast::clamp(fast::max(0.0, dot(_6577, _4032)), 0.0, 1.0);
                            float _6655 = _6652 * _6652;
                            _20556 = _19838 + ((_5843 * _20371) * _20542);
                            _20555 = _19835 + (((_5843 * _20542) * (_18005.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5203, fast::max(_5205, _5207)), 0.0, 1.0)) - _18005.xyz) * ((_6655 * _6655) * _6652)))) * ((((_6592 * 0.5) * powr(fast::max(0.0, dot(_6577, _19820)), _19819.w)) * (0.5 / fast::max((_6590 * sqrt(((_6572 * _6572) * _6599) + _6593)) + (_6572 * sqrt(((_6590 * _6590) * _6599) + _6593)), 9.9999997473787516355514526367188e-05))) * _6572));
                            break;
                        } while(false);
                    }
                    _19837 = _19838;
                    _19834 = _19835;
                }
                else
                {
                    _19837 = float3(0.0);
                    _19834 = float3(0.0);
                }
                float3 _19833;
                float3 _19836;
                _19836 = _19837;
                _19833 = _19834;
                spvUnsafeArray<uint4, 4> _5371;
                float3 _20776;
                float3 _20777;
                for (int _19824 = 0; _19824 < _3152._m0; _19836 = _20777, _19833 = _20776, _19824++)
                {
                    _5371[0] = _3159._m1[0u];
                    _5371[1] = _3159._m1[1u];
                    _5371[2] = _3159._m1[2u];
                    _5371[3] = _3159._m1[3u];
                    if ((_5371[_19824 >> 7][(_19824 >> 5) & 3] & (1u << uint(_19824 & 31))) != 0u)
                    {
                        float3 _20338;
                        float3 _20339;
                        do
                        {
                            float3 _6724 = _3152._m1[_19824]._m0.xyz - _4027._m0;
                            float _6733 = fast::clamp(1.0 - (length(_6724) / _3152._m1[_19824]._m0.w), 0.0, 1.0);
                            if (_6733 <= 0.0)
                            {
                                _20339 = _19836;
                                _20338 = _19833;
                                break;
                            }
                            float3 _6747 = fast::normalize(_353._m2 * float4(_6724, 0.0)).xyz;
                            bool _6758 = _1054._m13 != 0;
                            float _6762 = dot(_6747, _19820);
                            float _20154;
                            if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _6758)
                            {
                                _20154 = abs(_6762);
                            }
                            else
                            {
                                _20154 = fast::max(0.0, _6762);
                            }
                            if ((_6733 * _20154) <= 0.0)
                            {
                                _20339 = _19836;
                                _20338 = _19833;
                                break;
                            }
                            float3 _6854 = (_3152._m1[_19824]._m1.xyz * _3152._m1[_19824]._m1.w) * _353._m13;
                            float3 _6867 = powr(fast::max(mix(float3(dot(_6854, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6854, float3(_353._m14)) * _6733, float3(0.0)), float3(2.2000000476837158203125));
                            float _20212;
                            do
                            {
                                if (_3152._m1[_19824]._m2.x < 0.0)
                                {
                                    _20212 = 1.0;
                                    break;
                                }
                                float2 _6930 = float2(int2(_2199.get_width(), _2199.get_height()));
                                float2 _6937 = _3152._m1[_19824]._m2 / _6930;
                                float3 _6947 = _4027._m0 - _3152._m1[_19824]._m0.xyz;
                                float _6959 = ((_3152._m1[_19824]._m0.w * 3.0) * (length(_6947) / _3152._m1[_19824]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6981 = (_4027._m0 + ((_4027._m1 * _6959) * (1.0 - fast::max(dot(_4027._m1, fast::normalize(-_6947)), 0.0)))) - _3152._m1[_19824]._m0.xyz;
                                float _6987 = length(_6981) / _3152._m1[_19824]._m0.w;
                                float3 _7118 = abs(_6981);
                                float _7120 = _7118.x;
                                float _7122 = _7118.y;
                                bool _7123 = _7120 >= _7122;
                                bool _7131;
                                if (_7123)
                                {
                                    _7131 = _7120 >= _7118.z;
                                }
                                else
                                {
                                    _7131 = _7123;
                                }
                                int _20157;
                                if (_7131)
                                {
                                    _20157 = (_6981.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7157 = _7122 >= _7120;
                                    bool _7165;
                                    if (_7157)
                                    {
                                        _7165 = _7122 >= _7118.z;
                                    }
                                    else
                                    {
                                        _7165 = _7157;
                                    }
                                    int _20159;
                                    if (_7165)
                                    {
                                        _20159 = (_6981.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20159 = (_6981.z > 0.0) ? 4 : 5;
                                    }
                                    _20157 = _20159;
                                }
                                float3 _20162;
                                float3 _20167;
                                if (_20157 == 0)
                                {
                                    _20167 = float3(0.0, -1.0, 0.0);
                                    _20162 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20163;
                                    float3 _20168;
                                    if (_20157 == 1)
                                    {
                                        _20168 = float3(0.0, -1.0, 0.0);
                                        _20163 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20164;
                                        float3 _20169;
                                        if (_20157 == 2)
                                        {
                                            _20169 = float3(0.0, 0.0, 1.0);
                                            _20164 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7229 = _20157 == 3;
                                            float3 _20165;
                                            if (_7229)
                                            {
                                                _20165 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20165 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20157 == 4));
                                            }
                                            _20169 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7229));
                                            _20164 = _20165;
                                        }
                                        _20168 = _20169;
                                        _20163 = _20164;
                                    }
                                    _20167 = _20168;
                                    _20162 = _20163;
                                }
                                float2 _6999 = float2(0.5) / _6930;
                                float2 _7002 = _6937 + _6999;
                                float2 _7008 = (_6937 + float2(0.03125)) - _6999;
                                float _7015 = _6733 * fast::clamp(1.0 - (_4037 * 0.00048828125), 0.0, 1.0);
                                int _20172;
                                if (_7015 > 0.300000011920928955078125)
                                {
                                    _20172 = 1;
                                }
                                else
                                {
                                    _20172 = (_7015 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7028 = max(1, (_353._m18 / _20172));
                                float _20174;
                                _20174 = 0.0;
                                float _7102;
                                for (int _20173 = 0; _20173 < _7028; _20174 = _7102, _20173++)
                                {
                                    float3 _7074 = _6981 + (((_20162 * ((_5091 * _2466[_20173].x) - (_5089 * _2466[_20173].y))) - (_20167 * ((_5089 * _2466[_20173].x) + (_5091 * _2466[_20173].y)))) * _6959);
                                    float3 _7246 = abs(_7074);
                                    float _7248 = _7246.x;
                                    float _7250 = _7246.y;
                                    bool _7251 = _7248 >= _7250;
                                    bool _7259;
                                    if (_7251)
                                    {
                                        _7259 = _7248 >= _7246.z;
                                    }
                                    else
                                    {
                                        _7259 = _7251;
                                    }
                                    float _20175;
                                    float _20180;
                                    float _20185;
                                    int _20190;
                                    if (_7259)
                                    {
                                        bool _7265 = _7074.x > 0.0;
                                        float _20176;
                                        if (_7265)
                                        {
                                            _20176 = -_7074.z;
                                        }
                                        else
                                        {
                                            _20176 = _7074.z;
                                        }
                                        _20190 = _7265 ? 0 : 1;
                                        _20185 = _7248;
                                        _20180 = -_7074.y;
                                        _20175 = _20176;
                                    }
                                    else
                                    {
                                        bool _7285 = _7250 >= _7248;
                                        bool _7293;
                                        if (_7285)
                                        {
                                            _7293 = _7250 >= _7246.z;
                                        }
                                        else
                                        {
                                            _7293 = _7285;
                                        }
                                        float _20177;
                                        float _20182;
                                        float _20187;
                                        int _20192;
                                        if (_7293)
                                        {
                                            bool _7299 = _7074.y > 0.0;
                                            float _20183;
                                            if (_7299)
                                            {
                                                _20183 = _7074.z;
                                            }
                                            else
                                            {
                                                _20183 = -_7074.z;
                                            }
                                            _20192 = _7299 ? 2 : 3;
                                            _20187 = _7250;
                                            _20182 = _20183;
                                            _20177 = _7074.x;
                                        }
                                        else
                                        {
                                            bool _7317 = _7074.z > 0.0;
                                            float _20179;
                                            if (_7317)
                                            {
                                                _20179 = _7074.x;
                                            }
                                            else
                                            {
                                                _20179 = -_7074.x;
                                            }
                                            _20192 = _7317 ? 4 : 5;
                                            _20187 = _7246.z;
                                            _20182 = -_7074.y;
                                            _20177 = _20179;
                                        }
                                        _20190 = _20192;
                                        _20185 = _20187;
                                        _20180 = _20182;
                                        _20175 = _20177;
                                    }
                                    float2 _7342 = (float2(_20175, _20180) / float2(2.0 * _20185)) + float2(0.5);
                                    _7342.y = 1.0 - _7342.y;
                                    float3 _7098 = float3(fast::clamp(_6937 + (_7342 * float2(0.03125)), _7002, _7008), _6987);
                                    float _20195;
                                    do
                                    {
                                        if (_20190 == 0)
                                        {
                                            _20195 = _2199.sample_compare(_2199Smplr, _7098.xy, _6987);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20190 == 1)
                                            {
                                                _20195 = _2210.sample_compare(_2210Smplr, _7098.xy, _6987);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20190 == 2)
                                                {
                                                    _20195 = _2221.sample_compare(_2221Smplr, _7098.xy, _6987);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20190 == 3)
                                                    {
                                                        _20195 = _2232.sample_compare(_2232Smplr, _7098.xy, _6987);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20190 == 4)
                                                        {
                                                            _20195 = _2243.sample_compare(_2243Smplr, _7098.xy, _6987);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20195 = _2250.sample_compare(_2250Smplr, _7098.xy, _6987);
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
                                    _7102 = _20174 + _20195;
                                }
                                _20212 = _20174 / float(_7028);
                                break;
                            } while(false);
                            if (_20212 <= 0.0)
                            {
                                _20339 = _19836;
                                _20338 = _19833;
                                break;
                            }
                            bool _6795 = !_6758;
                            bool _6801;
                            if (_6795)
                            {
                                _6801 = _353._m19 != 0;
                            }
                            else
                            {
                                _6801 = _6795;
                            }
                            float _20325;
                            if (_6801)
                            {
                                float _20292;
                                do
                                {
                                    float3 _7436 = fast::normalize(float3(dot(_6747, _4027._m4), dot(_6747, _4027._m5), dot(_6747, _4027._m3)));
                                    float2 _7449 = ((_7436.xy / float2(fast::max(_7436.z, 0.100000001490116119384765625))) * _4698) * _4698;
                                    float _7455 = length(_7449) / exp2(_4044.y);
                                    float _7557 = fast::clamp((_7455 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7557 <= 0.0)
                                    {
                                        _20292 = 1.0;
                                        break;
                                    }
                                    float3 _7564 = float3(_18670, 1.0);
                                    float4 _7566 = _1030.sample(_1030Smplr, _7564.xy, uint(rint(_7564.z)), level(_4044.y));
                                    float _7567 = _7566.w;
                                    float _7468 = 1.0 - _7567;
                                    float _7471 = _7557 * _7468;
                                    float _7488 = fast::clamp(ceil(((_7455 * _7471) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                    float3 _7505 = float3((_7449 * _7471) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _7468) / float3(_7488);
                                    float _20287;
                                    float3 _20290;
                                    _20290 = float3(_18670, _7567);
                                    _20287 = 0.0;
                                    int _20286 = 0;
                                    for (;;)
                                    {
                                        bool _7517 = _20286 < int(_7488);
                                        bool _7523;
                                        if (_7517)
                                        {
                                            _7523 = (_20287 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7523 = _7517;
                                        }
                                        if (_7523)
                                        {
                                            float3 _7527 = _20290 + _7505;
                                            float3 _7574 = float3(_7527.xy, 1.0);
                                            _20290 = _7527;
                                            _20287 = fast::max(_20287, _1030.sample(_1030Smplr, _7574.xy, uint(rint(_7574.z)), level(_4044.y)).w - _7527.z);
                                            _20286++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20292 = fast::clamp(1.0 - (_20287 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6808 = _20212 * _20292;
                                if (_6808 <= 0.0)
                                {
                                    _20339 = _19836;
                                    _20338 = _19833;
                                    break;
                                }
                                _20325 = _6808;
                            }
                            else
                            {
                                _20325 = _20212;
                            }
                            float _7596 = fast::max(0.0, _6762);
                            float3 _7601 = fast::normalize(_6747 + _4032);
                            float _7614 = fast::max(0.0, dot(_4032, _19820));
                            float _7616 = _19819.w + 2.0;
                            float _7617 = 2.0 / _7616;
                            float _7623 = 1.0 - _7617;
                            float _7676 = 1.0 - fast::clamp(fast::max(0.0, dot(_7601, _4032)), 0.0, 1.0);
                            float _7679 = _7676 * _7676;
                            _20339 = _19836 + ((_6867 * _20154) * _20325);
                            _20338 = _19833 + (((_6867 * _20325) * (_18005.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5203, fast::max(_5205, _5207)), 0.0, 1.0)) - _18005.xyz) * ((_7679 * _7679) * _7676)))) * ((((_7616 * 0.5) * powr(fast::max(0.0, dot(_7601, _19820)), _19819.w)) * (0.5 / fast::max((_7614 * sqrt(((_7596 * _7596) * _7623) + _7617)) + (_7596 * sqrt(((_7614 * _7614) * _7623) + _7617)), 9.9999997473787516355514526367188e-05))) * _7596));
                            break;
                        } while(false);
                        _20777 = _20339;
                        _20776 = _20338;
                    }
                    else
                    {
                        _20777 = _19836;
                        _20776 = _19833;
                    }
                }
                float3 _19887;
                do
                {
                    float4 _7795 = _1447.sample(_1447Smplr, _4027._m7);
                    float3 _7803 = ((_7795.xyz * 2.0) - float3(1.0)) * _353._m15;
                    float _7721 = length(_7803);
                    if (_7721 == 0.0)
                    {
                        _19887 = _19836;
                        break;
                    }
                    float _7747 = _7721 * ((dot(_4027._m3, fast::normalize(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz) * _7803)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7747 == 0.0)
                    {
                        _19887 = _19836;
                        break;
                    }
                    float3 _7763 = (_4027._m0 * 0.0500000007450580596923828125) + float3(float(_353._m11) * 0.0005000000237487256526947021484375);
                    float3 _7818 = floor(_7763);
                    float3 _7821 = _7763 - _7818;
                    float3 _7829 = (_7821 * _7821) * (float3(3.0) - (_7821 * 2.0));
                    float3 _7903 = fract(_7818 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7912 = _7903 + float3(dot(_7903, _7903.yxz + float3(19.1900005340576171875)));
                    float _7914 = _7912.x;
                    float _7916 = _7912.y;
                    float _7919 = _7912.z;
                    float3 _7946 = fract((_7818 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7955 = _7946 + float3(dot(_7946, _7946.yxz + float3(19.1900005340576171875)));
                    float _7957 = _7955.x;
                    float _7959 = _7955.y;
                    float _7962 = _7955.z;
                    float _7843 = _7829.x;
                    float3 _7989 = fract((_7818 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7998 = _7989 + float3(dot(_7989, _7989.yxz + float3(19.1900005340576171875)));
                    float _8000 = _7998.x;
                    float _8002 = _7998.y;
                    float _8005 = _7998.z;
                    float3 _8032 = fract((_7818 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8041 = _8032 + float3(dot(_8032, _8032.yxz + float3(19.1900005340576171875)));
                    float _8043 = _8041.x;
                    float _8045 = _8041.y;
                    float _8048 = _8041.z;
                    float _7861 = _7829.z;
                    float3 _8075 = fract((_7818 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8084 = _8075 + float3(dot(_8075, _8075.yxz + float3(19.1900005340576171875)));
                    float _8086 = _8084.x;
                    float _8088 = _8084.y;
                    float _8091 = _8084.z;
                    float3 _8118 = fract((_7818 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8127 = _8118 + float3(dot(_8118, _8118.yxz + float3(19.1900005340576171875)));
                    float _8129 = _8127.x;
                    float _8131 = _8127.y;
                    float _8134 = _8127.z;
                    float3 _8161 = fract((_7818 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8170 = _8161 + float3(dot(_8161, _8161.yxz + float3(19.1900005340576171875)));
                    float _8172 = _8170.x;
                    float _8174 = _8170.y;
                    float _8177 = _8170.z;
                    float3 _8204 = fract((_7818 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8213 = _8204 + float3(dot(_8204, _8204.yxz + float3(19.1900005340576171875)));
                    float _8215 = _8213.x;
                    float _8217 = _8213.y;
                    float _8220 = _8213.z;
                    float _7898 = mix(mix(mix(dot(_7821, float3(-1.0) + (fract(float3((_7914 + _7916) * _7919, (_7914 + _7919) * _7916, (_7916 + _7919) * _7914)) * 2.0)), dot(_7821 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7957 + _7959) * _7962, (_7957 + _7962) * _7959, (_7959 + _7962) * _7957)) * 2.0)), _7843), mix(dot(_7821 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8000 + _8002) * _8005, (_8000 + _8005) * _8002, (_8002 + _8005) * _8000)) * 2.0)), dot(_7821 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8043 + _8045) * _8048, (_8043 + _8048) * _8045, (_8045 + _8048) * _8043)) * 2.0)), _7843), _7861), mix(mix(dot(_7821 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8086 + _8088) * _8091, (_8086 + _8091) * _8088, (_8088 + _8091) * _8086)) * 2.0)), dot(_7821 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8129 + _8131) * _8134, (_8129 + _8134) * _8131, (_8131 + _8134) * _8129)) * 2.0)), _7843), mix(dot(_7821 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8172 + _8174) * _8177, (_8172 + _8177) * _8174, (_8174 + _8177) * _8172)) * 2.0)), dot(_7821 - float3(1.0), float3(-1.0) + (fract(float3((_8215 + _8217) * _8220, (_8215 + _8220) * _8217, (_8217 + _8220) * _8215)) * 2.0)), _7843), _7861), _7829.y);
                    _19887 = _19836 + fast::max(float3(0.0), ((_5527 + _19836) * _7747) * fast::clamp(powr(1.019999980926513671875 - abs(_7898), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8270 = (_1054._m7 & 112) != int(0u);
                bool _8274 = (_1054._m7 & 8) != int(0u);
                bool _8277 = _1054._m13 != 0;
                float _8415 = 1.0 - fast::clamp(_5075 * 0.001953125, 0.0, 1.0);
                float3 _19889;
                float3 _19890;
                _19890 = _19887;
                _19889 = _19833;
                float3 _20790;
                float3 _20791;
                float _20946;
                float _20028;
                for (int _19888 = 0; _19888 < _353._m27; _20028 = _20946, _19890 = _20791, _19889 = _20790, _19888++)
                {
                    float3 _8299 = fast::normalize(_353._m2 * float4(_353._m29[_19888]._m0.xyz, 0.0)).xyz;
                    float _8303 = dot(_8299, _19820);
                    float _19996;
                    if ((_8270 || _8274) || _8277)
                    {
                        _19996 = abs(_8303);
                    }
                    else
                    {
                        _19996 = fast::max(0.0, _8303);
                    }
                    if (_19996 <= 0.0)
                    {
                        _20946 = _20028;
                        _20791 = _19890;
                        _20790 = _19889;
                        continue;
                    }
                    float _20046;
                    if (_353._m29[_19888]._m5 > 0.0)
                    {
                        float _8459 = mix(1.0, _1641.sample(_1641Smplr, (((_4027._m0.xy + (_353._m41.xy * (_353._m41.z - _4027._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19888]._m5 * fast::clamp(1.0 - ((_4027._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                        if (_8459 <= 0.0)
                        {
                            _20946 = _20028;
                            _20791 = _19890;
                            _20790 = _19889;
                            continue;
                        }
                        _20046 = _8459;
                    }
                    else
                    {
                        _20046 = 1.0;
                    }
                    float _20023;
                    do
                    {
                        if (_353._m29[_19888]._m3 == 0)
                        {
                            _20023 = 1.0;
                            break;
                        }
                        float2 _8511 = float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy);
                        bool _20015;
                        float _20024;
                        int _19999 = 0;
                        for (;;)
                        {
                            if (_19999 < _353._m29[_19888]._m3)
                            {
                                int _8594 = _19999 / 4;
                                int _8596 = spvSMod(_19999, 4);
                                float4 _8612 = _353._m29[_19888]._m7[_19999] * float4(_4027._m0 + (_5473 * _353._m29[_19888]._m2[_8594][_8596]), 1.0);
                                float _8615 = _8612.x * 0.5;
                                float _8616 = _8615 + 0.5;
                                float _8619 = _8612.y * 0.5;
                                float _8620 = 0.5 - _8619;
                                float _8622 = _8612.z;
                                float3 _8623 = float3(_8616, _8620, _8622);
                                float _8639 = _8511.x * 2.0;
                                float _8640 = fast::min(fast::min(_8616, _8620), fast::min(0.5 - _8615, _8619 + 0.5)) - _8639;
                                if ((isunordered(_8640, 0.0) || _8640 < 0.0))
                                {
                                    _19999++;
                                    continue;
                                }
                                float _8688 = float(_353._m29[_19888]._m4 + _19999);
                                int _20000;
                                float _20001;
                                _20001 = 0.0;
                                _20000 = -1;
                                float _20022;
                                for (; _20000 <= 1; _20001 = _20022, _20000++)
                                {
                                    _20022 = _20001;
                                    for (int _20020 = -1; _20020 <= 1; )
                                    {
                                        float4 _8715 = float4(_8623.xy + (float2(float(_20000), float(_20020)) * _8511), _8688, _8622);
                                        _20022 += _1757.sample_compare(_1757Smplr, _8715.xy, uint(rint(_8715.z)), _8622);
                                        _20020++;
                                        continue;
                                    }
                                }
                                float _8729 = _20001 * 0.111111111938953399658203125;
                                int _8660 = _19999 + 1;
                                bool _8666 = _353._m29[_19888]._m6 > 0.0;
                                float _20002;
                                if ((_8660 == _353._m29[_19888]._m3) && _8666)
                                {
                                    _20002 = mix(1.0, _8729, fast::clamp(_8640 / _353._m29[_19888]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _20002 = _8729;
                                }
                                float _8536 = _8640 * 10.0;
                                bool _8538 = _8536 < 1.0;
                                bool _8545;
                                if (_8538)
                                {
                                    _8545 = _8660 < _353._m29[_19888]._m3;
                                }
                                else
                                {
                                    _8545 = _8538;
                                }
                                float _20012;
                                if (_8545)
                                {
                                    float4 _8754 = _353._m29[_19888]._m7[_8660] * float4(_4027._m0 + (_5473 * _353._m29[_19888]._m2[_8660 / 4][spvSMod(_8660, 4)]), 1.0);
                                    float _8757 = _8754.x * 0.5;
                                    float _8758 = _8757 + 0.5;
                                    float _8761 = _8754.y * 0.5;
                                    float _8762 = 0.5 - _8761;
                                    float _8764 = _8754.z;
                                    float3 _8765 = float3(_8758, _8762, _8764);
                                    float _8782 = fast::min(fast::min(_8758, _8762), fast::min(0.5 - _8757, _8761 + 0.5)) - _8639;
                                    float _20013;
                                    if (_8782 >= 0.0)
                                    {
                                        float _8830 = float(_353._m29[_19888]._m4 + _8660);
                                        int _20007;
                                        float _20008;
                                        _20008 = 0.0;
                                        _20007 = -1;
                                        float _20019;
                                        for (; _20007 <= 1; _20008 = _20019, _20007++)
                                        {
                                            _20019 = _20008;
                                            for (int _20017 = -1; _20017 <= 1; )
                                            {
                                                float4 _8857 = float4(_8765.xy + (float2(float(_20007), float(_20017)) * _8511), _8830, _8764);
                                                _20019 += _1757.sample_compare(_1757Smplr, _8857.xy, uint(rint(_8857.z)), _8764);
                                                _20017++;
                                                continue;
                                            }
                                        }
                                        float _8871 = _20008 * 0.111111111938953399658203125;
                                        float _20009;
                                        if (((_19999 + 2) == _353._m29[_19888]._m3) && _8666)
                                        {
                                            _20009 = mix(1.0, _8871, fast::clamp(_8782 / _353._m29[_19888]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _20009 = _8871;
                                        }
                                        _20013 = mix(_20009, _20002, _8536);
                                    }
                                    else
                                    {
                                        float _20014;
                                        if (_8666)
                                        {
                                            _20014 = mix(1.0, _20002, _8536);
                                        }
                                        else
                                        {
                                            _20014 = _20002;
                                        }
                                        _20013 = _20014;
                                    }
                                    _20012 = _20013;
                                }
                                else
                                {
                                    _20012 = _20002;
                                }
                                _20024 = _20012;
                                _20015 = true;
                                break;
                            }
                            else
                            {
                                _20024 = _20028;
                                _20015 = false;
                                break;
                            }
                        }
                        if (_20015)
                        {
                            _20023 = _20024;
                            break;
                        }
                        _20023 = 1.0;
                        break;
                    } while(false);
                    float _8345 = _20046 * _20023;
                    if (_8345 <= 0.0)
                    {
                        _20946 = _20023;
                        _20791 = _19890;
                        _20790 = _19889;
                        continue;
                    }
                    bool _8351 = !_8277;
                    bool _8357;
                    if (_8351)
                    {
                        _8357 = _353._m19 != 0;
                    }
                    else
                    {
                        _8357 = _8351;
                    }
                    bool _8363;
                    if (_8357)
                    {
                        _8363 = _4698 != 0.0;
                    }
                    else
                    {
                        _8363 = _8357;
                    }
                    float _20144;
                    if (_8363 && (_8415 > 0.0))
                    {
                        float _20099;
                        do
                        {
                            float3 _8909 = fast::normalize(float3(dot(_8299, _4027._m4), dot(_8299, _4027._m5), dot(_8299, _4027._m3)));
                            float2 _8922 = ((_8909.xy / float2(fast::max(_8909.z, 0.100000001490116119384765625))) * _4698) * _4698;
                            float _8928 = length(_8922) / exp2(_4044.y);
                            float _9030 = fast::clamp((_8928 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9030 <= 0.0)
                            {
                                _20099 = 1.0;
                                break;
                            }
                            float3 _9037 = float3(_18670, 1.0);
                            float4 _9039 = _1030.sample(_1030Smplr, _9037.xy, uint(rint(_9037.z)), level(_4044.y));
                            float _9040 = _9039.w;
                            float _8941 = 1.0 - _9040;
                            float _8944 = _9030 * _8941;
                            float _8961 = fast::clamp(ceil(((_8928 * _8944) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                            float3 _8978 = float3((_8922 * _8944) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _8941) / float3(_8961);
                            float _20094;
                            float3 _20097;
                            _20097 = float3(_18670, _9040);
                            _20094 = 0.0;
                            int _20093 = 0;
                            for (;;)
                            {
                                bool _8990 = _20093 < int(_8961);
                                bool _8996;
                                if (_8990)
                                {
                                    _8996 = (_20094 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8996 = _8990;
                                }
                                if (_8996)
                                {
                                    float3 _9000 = _20097 + _8978;
                                    float3 _9047 = float3(_9000.xy, 1.0);
                                    _20097 = _9000;
                                    _20094 = fast::max(_20094, _1030.sample(_1030Smplr, _9047.xy, uint(rint(_9047.z)), level(_4044.y)).w - _9000.z);
                                    _20093++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _20099 = fast::clamp(1.0 - (_20094 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8375 = _8345 * mix(1.0, _20099, _8415);
                        if (_8375 <= 0.0)
                        {
                            _20946 = _20023;
                            _20791 = _19890;
                            _20790 = _19889;
                            continue;
                        }
                        _20144 = _8375;
                    }
                    else
                    {
                        _20144 = _8345;
                    }
                    float3 _9070 = (_353._m29[_19888]._m1.xyz * _353._m29[_19888]._m1.w) * _353._m13;
                    float3 _9083 = powr(fast::max(mix(float3(dot(_9070, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9070, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _9102 = fast::max(0.0, _8303);
                    float3 _9107 = fast::normalize(_8299 + _4032);
                    float _9120 = fast::max(0.0, dot(_4032, _19820));
                    float _9122 = _19819.w + 2.0;
                    float _9123 = 2.0 / _9122;
                    float _9129 = 1.0 - _9123;
                    float _9182 = 1.0 - fast::clamp(fast::max(0.0, dot(_9107, _4032)), 0.0, 1.0);
                    float _9185 = _9182 * _9182;
                    _20946 = _20023;
                    _20791 = _19890 + ((_9083 * _19996) * _20144);
                    _20790 = _19889 + (((_9083 * _20144) * (_18005.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5203, fast::max(_5205, _5207)), 0.0, 1.0)) - _18005.xyz) * ((_9185 * _9185) * _9182)))) * ((((_9122 * 0.5) * powr(fast::max(0.0, dot(_9107, _19820)), _19819.w)) * (0.5 / fast::max((_9120 * sqrt(((_9102 * _9102) * _9129) + _9123)) + (_9102 * sqrt(((_9120 * _9120) * _9129) + _9123)), 9.9999997473787516355514526367188e-05))) * _9102));
                }
                _19916 = _19820;
                _19912 = _18005;
                _19897 = _19889;
                _19892 = _19890;
                _19891 = _5527;
            }
            else
            {
                _19916 = _18622;
                _19912 = _18632;
                _19897 = float3(0.0);
                _19892 = float3(0.0);
                _19891 = float3(0.0);
            }
            float3 _19906;
            float3 _19907;
            float3 _19908;
            if (_5077 > 0.0)
            {
                float3 _5115 = float3(_5077);
                bool _9233;
                if (_3966)
                {
                    _9233 = (_1054._m7 & 120) == 0;
                }
                else
                {
                    _9233 = _3966;
                }
                float3 _9236 = fast::normalize(_4027._m1);
                float3 _19894;
                _19894 = float3(0.0);
                float3 _20792;
                for (int _19893 = 0; _19893 < _353._m27; _19894 = _20792, _19893++)
                {
                    float _9249 = dot(_353._m29[_19893]._m0.xyz, _9236);
                    float _19974;
                    if (_9233)
                    {
                        _19974 = fast::max(0.0, _9249);
                    }
                    else
                    {
                        _19974 = abs(_9249);
                    }
                    if (_19974 <= 0.0)
                    {
                        _20792 = _19894;
                        continue;
                    }
                    float _19976;
                    if (_353._m29[_19893]._m5 > 0.0)
                    {
                        _19976 = mix(1.0, _1641.sample(_1641Smplr, (((_4027._m0.xy + (_353._m41.xy * (_353._m41.z - _4027._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19893]._m5 * fast::clamp(1.0 - ((_4027._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19976 = 1.0;
                    }
                    float _19989;
                    if (_19976 > 0.0)
                    {
                        float _19979;
                        do
                        {
                            int _9365 = _353._m29[_19893]._m3 - 1;
                            if (_9365 < 0)
                            {
                                _19979 = 1.0;
                                break;
                            }
                            float4 _9446 = _353._m29[_19893]._m7[_9365] * float4(_4027._m0 + (_9236 * _353._m29[_19893]._m2[_9365 / 4][spvSMod(_9365, 4)]), 1.0);
                            float _9449 = _9446.x * 0.5;
                            float _9450 = _9449 + 0.5;
                            float _9453 = _9446.y * 0.5;
                            float _9454 = 0.5 - _9453;
                            float _9456 = _9446.z;
                            float _9474 = fast::min(fast::min(_9450, _9454), fast::min(0.5 - _9449, _9453 + 0.5)) - ((float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9474, 0.0) || _9474 < 0.0))
                            {
                                _19979 = 1.0;
                                break;
                            }
                            float4 _9401 = float4(_9450, _9454, float(_353._m29[_19893]._m4 + _9365), _9456);
                            float _9403 = _1757.sample_compare(_1757Smplr, _9401.xy, uint(rint(_9401.z)), _9456);
                            float _19978;
                            if (_353._m29[_19893]._m6 > 0.0)
                            {
                                _19978 = mix(1.0, _9403, fast::clamp(_9474 / _353._m29[_19893]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19978 = _9403;
                            }
                            _19979 = _19978;
                            break;
                        } while(false);
                        _19989 = _19976 * _19979;
                    }
                    else
                    {
                        _19989 = _19976;
                    }
                    float3 _9496 = (_353._m29[_19893]._m1.xyz * _353._m29[_19893]._m1.w) * _353._m13;
                    _20792 = _19894 + ((powr(fast::max(mix(float3(dot(_9496, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9496, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19974) * _19989);
                }
                _19908 = mix(_19891, _4027._m9, _5115);
                _19907 = mix(_19892, _4027._m10 + _19894, _5115);
                _19906 = _19897 * (1.0 - _5077);
            }
            else
            {
                _19908 = _19891;
                _19907 = _19892;
                _19906 = _19897;
            }
            float4 _4117 = out.m_3961;
            float3 _9530 = powr(fast::max((powr(fast::max(_4117.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19908 + _19907)) + _19906, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3961.x = _9530.x;
            out.m_3961.y = _9530.y;
            out.m_3961.z = _9530.z;
            if ((_1054._m7 & 65536) != int(0u))
            {
                float4 _9535 = _1462.sample(_1462Smplr, _4027._m7);
                float3 _19959;
                do
                {
                    float _9564 = 1.0 - _5077;
                    if (_9564 <= 0.0)
                    {
                        _19959 = out.m_3961.xyz;
                        break;
                    }
                    float3 _9575 = float3(_18670, 2.0);
                    float4 _9576 = _1030.sample(_1030Smplr, _9575.xy, uint(rint(_9575.z)));
                    float3x3 _9588 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz));
                    float3 _9595 = _9588 * reflect(-_4032, _19916);
                    float _9661 = _9595.z;
                    float _9687 = fast::max(dot(_9595, _353._m31.xyz), 0.0);
                    float _9691 = 1.0 - abs(_9661);
                    float _19956;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _19956 = 0.0;
                            break;
                        }
                        float3 _9746 = fast::normalize(_9595);
                        float _9748 = _9746.z;
                        float _19955;
                        if (_9748 > 0.0)
                        {
                            float3 _9812 = -(_9588 * _353._m2[3].xyz);
                            float _9752 = _9812.z;
                            _19955 = fast::clamp((fast::max(_353._m35 - _9752, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_9752, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_9748 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19955 = 1.0;
                        }
                        _19956 = ((_353._m6.w * _353._m34) * (1.0 - smoothstep(0.0, _353._m7.z, _9748))) * mix(_19955, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _19958;
                    _19958 = float3(0.0);
                    for (int _19957 = 0; _19957 < _353._m27; )
                    {
                        float3 _9876 = (_353._m29[_19957]._m1.xyz * _353._m29[_19957]._m1.w) * _353._m13;
                        _19958 += (powr(fast::max(mix(float3(dot(_9876, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9876, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_19957]._m0.z, 0.0));
                        _19957++;
                        continue;
                    }
                    float3 _9612 = mix(_19958 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_925.sample(_925Smplr, float3(-_9595.x, _9595.y, _9661), level(fast::clamp(7.0 - log2(_19912.w + 1.0), 0.0, 6.0))).xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_9687 * _9687) * _9687) * _9687) * _9691) * _9691) + (0.5 * powr(_9687, 64.0)))), _353._m6.xyz, float3(fast::max(_19956, _353._m6.w * _353._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9661)));
                    float _9897 = 1.0 - fast::clamp(dot(_19916, _4032), 0.0, 1.0);
                    float _9900 = _9897 * _9897;
                    _19959 = powr(fast::max(powr(fast::max(out.m_3961.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_19912.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_19912.x, fast::max(_19912.y, _19912.z)), 0.0, 1.0)) - _19912.xyz) * ((_9900 * _9900) * _9897))) * mix(float3(dot(_9612, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9612, float3(0.1500000059604644775390625))) * powr(_9576.w, 4.0)) * (1.0 - (_9535.x * _353._m16))) * _9564), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3961.x = _19959.x;
                out.m_3961.y = _19959.y;
                out.m_3961.z = _19959.z;
            }
            float _9941 = _353._m6.w * _353._m34;
            float3 _10015 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
            float3 _10016 = -_10015;
            float _9968 = _10016.z;
            float _9972 = fast::min(_9968, _4027._m0.z);
            float _9976 = fast::max(_9968, _4027._m0.z);
            float _9979 = _9976 - _9972;
            float _19965;
            if (_9979 > 1.0)
            {
                _19965 = ((fast::min(_9976, _353._m35) - fast::min(_9972, _353._m35)) + (_353._m37 * (exp((-fast::max(fast::max(_9972, _353._m35) - _353._m35, 0.0)) / _353._m37) - exp((-fast::max(fast::max(_9976, _353._m35) - _353._m35, 0.0)) / _353._m37)))) / _9979;
            }
            else
            {
                _19965 = exp((-fast::max((0.5 * (_9972 + _9976)) - _353._m35, 0.0)) / _353._m37);
            }
            float4 _4162 = out.m_3961;
            float3 _4169 = mix(_4162.xyz, _353._m6.xyz, float3(_9941 * smoothstep(_353._m7.x, fast::max(_353._m7.y, _353._m7.x + 1.0), _4037 * mix(_19965, 1.0, _353._m36))));
            out.m_3961.x = _4169.x;
            out.m_3961.y = _4169.y;
            out.m_3961.z = _4169.z;
            float _19970;
            do
            {
                if (_353._m6.w <= 0.0)
                {
                    _19970 = 0.0;
                    break;
                }
                float _19966;
                do
                {
                    if (_353._m28.y <= 0.0)
                    {
                        _19966 = 0.0;
                        break;
                    }
                    _19966 = smoothstep(_353._m28.x, fast::max(_353._m28.y, _353._m28.x + 1.0), distance(_10016, _4027._m0));
                    break;
                } while(false);
                float _19969;
                do
                {
                    if (_353._m7.w <= 0.0)
                    {
                        _19969 = 0.0;
                        break;
                    }
                    float _19968;
                    _19968 = 0.0;
                    for (int _19967 = 0; _19967 < 16; )
                    {
                        float2 _10183 = mix(_10016.xy, _4027._m0.xy, float2((float(_19967) + 0.5) * 0.0625));
                        float2 _10194 = fast::min(_10183 - _353._m8.xy, _353._m8.zw - _10183);
                        _19968 += (1.0 - smoothstep(0.0, _353._m7.w, fast::min(_10194.x, _10194.y)));
                        _19967++;
                        continue;
                    }
                    _19969 = 1.0 - exp(-(((_19968 * 0.375) * distance(_10016.xy, _4027._m0.xy)) / _353._m7.w));
                    break;
                } while(false);
                _19970 = _353._m6.w * fast::max(_19966, _19969);
                break;
            } while(false);
            if (_19970 > 0.0)
            {
                float4 _4185 = out.m_3961;
                float3 _10234 = fast::normalize(_4027._m0 + _10015);
                float4 _10268 = _925.sample(_925Smplr, float3(-_10234.x, _10234.yz));
                float _10291 = fast::max(dot(_10234, _353._m31.xyz), 0.0);
                float _10295 = 1.0 - abs(_10234.z);
                float _19972;
                do
                {
                    if (_353._m7.z <= 0.0)
                    {
                        _19972 = 0.0;
                        break;
                    }
                    float3 _10350 = fast::normalize(_10234);
                    float _10352 = _10350.z;
                    float _19971;
                    if (_10352 > 0.0)
                    {
                        _19971 = fast::clamp((fast::max(_353._m35 - _9968, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_9968, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_10352 * _353._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19971 = 1.0;
                    }
                    _19972 = (_9941 * (1.0 - smoothstep(0.0, _353._m7.z, _10352))) * mix(_19971, 1.0, _353._m36);
                    break;
                } while(false);
                float3 _4193 = mix(_4185.xyz, mix((_10268.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_10291 * _10291) * _10291) * _10291) * _10295) * _10295) + (0.5 * powr(_10291, 64.0)))), _353._m6.xyz, float3(fast::max(_19972, _353._m6.w * _353._m30.w))), float3(_19970));
                out.m_3961.x = _4193.x;
                out.m_3961.y = _4193.y;
                out.m_3961.z = _4193.z;
            }
        }
        else
        {
            bool _4206 = (_1054._m13 & 6291456) != 0;
            bool _4212;
            if (_4206)
            {
                _4212 = _3159._m2 >= 0;
            }
            else
            {
                _4212 = _4206;
            }
            bool _4220;
            if (_4212)
            {
                _4220 = _3159._m3 != 0;
            }
            else
            {
                _4220 = _4212;
            }
            float2 _18673;
            if (_4212)
            {
                _18673 = gl_FragCoord.xy / float2(_353._m0.zw);
            }
            else
            {
                _18673 = _18670;
            }
            float2 _18680;
            if (_4220)
            {
                float2 _18277 = _18673;
                _18277.x = 1.0 - _18673.x;
                _18680 = _18277;
            }
            else
            {
                _18680 = _18673;
            }
            bool _4252;
            if (_4212)
            {
                _4252 = (_1054._m13 & 16384) == 16384;
            }
            else
            {
                _4252 = _4212;
            }
            float2 _18681;
            if (_4252)
            {
                float3 _4258 = fast::normalize(_4027._m3);
                float3 _10437 = float3(_18670, 1.0);
                float4 _10438 = _1030.sample(_1030Smplr, _10437.xy, uint(rint(_10437.z)));
                float2 _4290 = (fast::normalize(float3x3(_4027._m4, _4027._m5, _4258) * (((_10438.xyz * 2.0) - float3(1.0)) * float3(_1054._m9, _1054._m9, 1.0))) - _4258).xy * _1054._m22;
                float _4293 = -_4290.y;
                float2 _18280 = _4290;
                _18280.y = _4293;
                float2 _18677;
                if (_4220)
                {
                    _18677 = float2(-_4290.x, _4293);
                }
                else
                {
                    _18677 = _18280;
                }
                _18681 = _18680 + _18677;
            }
            else
            {
                _18681 = _18680;
            }
            float2 _18686;
            if ((_1054._m13 & 32768) == 32768)
            {
                float4 _4336 = _4323.sample(_4323Smplr, (select(_18681, _4027._m6, bool2(_4212)) + float2((float(_353._m11) * _1054._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4342 = (_4336.xy - float2(0.5)) * _1054._m6.y;
                float2 _18687;
                if (_4212)
                {
                    float2 _4349 = dfdx(_4027._m6);
                    float2 _4353 = dfdy(_4027._m6);
                    float _4356 = _4349.x;
                    float _4358 = _4353.y;
                    float _4361 = _4353.x;
                    float _4363 = _4349.y;
                    float _4365 = (_4356 * _4358) - (_4361 * _4363);
                    float2 _18688;
                    if (abs(_4365) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4376 = _4342.x;
                        float _4381 = _4342.y;
                        float2 _4398 = float2((_4358 * _4376) - (_4361 * _4381), (_4356 * _4381) - (_4363 * _4376)) / float2(_4365);
                        float2 _18684;
                        if (_4220)
                        {
                            float2 _18298 = _4398;
                            _18298.x = -_4398.x;
                            _18684 = _18298;
                        }
                        else
                        {
                            _18684 = _4398;
                        }
                        _18688 = _18681 + (_18684 / float2(_353._m0.zw));
                    }
                    else
                    {
                        _18688 = _18681;
                    }
                    _18687 = _18688;
                }
                else
                {
                    _18687 = _18681 + _4342;
                }
                _18686 = _18687;
            }
            else
            {
                _18686 = _18681;
            }
            float4 _18692;
            if (_4212)
            {
                float3 _4428 = float3(_18686, float(_3159._m2));
                _18692 = float4(_4008.sample(_4008Smplr, _4428.xy, uint(rint(_4428.z))).xyz, 1.0);
            }
            else
            {
                float4 _18693;
                if ((_1054._m13 & 33554432) == 33554432)
                {
                    float3 _10508 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
                    float3 _10509 = -_10508;
                    float3 _10464 = fast::normalize(_4027._m0 + _10508);
                    float3 _10469 = faceforward(fast::normalize(_4027._m1), _10464, _4027._m1);
                    float _10474 = fast::clamp(1.0 + dot(_10469, _10464), 0.0, 1.0);
                    float3 _10477 = reflect(_10464, _10469);
                    float4 _10525 = _925.sample(_925Smplr, float3(-_10477.x, _10477.yz));
                    float _10548 = fast::max(dot(_10477, _353._m31.xyz), 0.0);
                    float _10552 = 1.0 - abs(_10477.z);
                    float _18691;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _18691 = 0.0;
                            break;
                        }
                        float3 _10607 = fast::normalize(_10477);
                        float _10609 = _10607.z;
                        float _18690;
                        if (_10609 > 0.0)
                        {
                            float _10613 = _10509.z;
                            _18690 = fast::clamp((fast::max(_353._m35 - _10613, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_10613, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_10609 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18690 = 1.0;
                        }
                        _18691 = ((_353._m6.w * _353._m34) * (1.0 - smoothstep(0.0, _353._m7.z, _10609))) * mix(_18690, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _10536 = mix((_10525.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_10548 * _10548) * _10548) * _10548) * _10552) * _10552) + (0.5 * powr(_10548, 64.0)))), _353._m6.xyz, float3(fast::max(_18691, _353._m6.w * _353._m30.w)));
                    _18693 = float4(_10536, mix(0.07999999821186065673828125, 1.0, (((_10474 * _10474) * _10474) * _10474) * _10474));
                }
                else
                {
                    float4 _18689;
                    do
                    {
                        if ((_1054._m13 & 2048) == 2048)
                        {
                            _18689 = mix(_1178.sample(_1178Smplr, _18686), _1182.sample(_1182Smplr, _18686), float4(_1054._m20));
                            break;
                        }
                        _18689 = _1178.sample(_1178Smplr, _18686);
                        break;
                    } while(false);
                    _18693 = _18689;
                }
                _18692 = _18693;
            }
            float4 _4461 = _18692 * _4027._m8;
            float4 _18696;
            if (_353._m26 == 2)
            {
                float3 _18694;
                do
                {
                    int3 _10771 = clamp(int3(floor(((_4027._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _10798 = (((((_10771.z * int(_353._m5._m3.y)) + _10771.y) * int(_353._m5._m3.x)) + _10771.x) * 2) + 1;
                    if (_1373._m0[_10798] < 3)
                    {
                        _18694 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1373._m0[_10798] < 6)
                        {
                            _18694 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1373._m0[_10798] < 9)
                            {
                                _18694 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18694 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10720 = _18694 * (0.5 + dot(_4461.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18310 = _4461;
                _18310.x = _10720.x;
                _18310.y = _10720.y;
                _18310.z = _10720.z;
                _18696 = _18310;
            }
            else
            {
                _18696 = _4461;
            }
            out.m_3961 = _18696;
            if ((_1054._m13 & 65536) == 65536)
            {
                float _10817 = _4037 - _353._m17;
                float _10819 = fast::clamp(_10817 * 0.0078125, 0.0, 1.0);
                float3 _19049;
                float3 _19050;
                float3 _19055;
                if (_10819 < 1.0)
                {
                    float4 _18977;
                    float3 _18978;
                    if ((_1054._m13 & 131072) == 131072)
                    {
                        float _10896 = powr(1.0 + _1054._m10, 4.0);
                        _18978 = fast::normalize(_4027._m3);
                        _18977 = float4(_18696.xyz * powr(8.0 / (_10896 + 2.0), 0.4545454680919647216796875), _10896);
                    }
                    else
                    {
                        float3 _10958 = float3(_18670, 1.0);
                        float3 _10969 = float3(_1054._m9, _1054._m9, 1.0);
                        float3 _10992 = float3(_18670, 2.0);
                        float4 _10993 = _1030.sample(_1030Smplr, _10992.xy, uint(rint(_10992.z)));
                        float2 _11014;
                        _11014.x = _1030.calculate_clamped_lod(_1030Smplr, _18670);
                        _11014.y = _1030.calculate_unclamped_lod(_1030Smplr, _18670);
                        float _11036 = powr(1.0 + (_1054._m10 * _10993.w), 4.0);
                        _18978 = fast::normalize(float3x3(_4027._m4, _4027._m5, _4027._m3) * (((_1030.sample(_1030Smplr, _10958.xy, uint(rint(_10958.z))).xyz * 2.0) - float3(1.0)) * _10969));
                        _18977 = float4(_10993.xyz, _11036 * fast::min(1.0 / (1.0 + (_11036 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _10958.xy, uint(rint(_10958.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10969), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_11036 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _10958.xy, uint(rint(_10958.z)), level(fast::max(1.0, _11014.x))).xyz * 2.0) - float3(1.0)) * _10969), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _11092 = powr(fast::max(_18977.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _10945 = _11092.x;
                    float4 _18317;
                    _18317.x = _10945;
                    float _10947 = _11092.y;
                    _18317.y = _10947;
                    float _10949 = _11092.z;
                    _18317.z = _10949;
                    float _11100 = fract(sin(dot(_4027._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10831 = sin(_11100);
                    float _10833 = cos(_11100);
                    float3 _11215 = fast::normalize(_4027._m1);
                    float _11236 = 0.5 * _11215.z;
                    float4 _11274 = _1462.sample(_1462Smplr, _4027._m7);
                    float4 _11281 = _1462.sample(_1462Smplr, _4027._m7);
                    float _11246 = fast::max(0.25, _11274.y) * (1.0 - (_11281.x * _353._m16));
                    float3 _18980;
                    _18980 = float3(0.0);
                    for (int _18979 = 0; _18979 < _353._m27; )
                    {
                        float3 _11334 = (_353._m29[_18979]._m1.xyz * _353._m29[_18979]._m1.w) * _353._m13;
                        _18980 += (powr(fast::max(mix(float3(dot(_11334, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11334, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_18979]._m0.z, 0.0));
                        _18979++;
                        continue;
                    }
                    float3 _11269 = (powr(fast::max((powr(float3(2.0) + _925.sample(_925Smplr, _11215, level(6.0)).xyz, float3(2.0)) * float3(_353._m12)) * _11246, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _11236)) + (((_18980 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_11246), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _11236));
                    float3 _18992;
                    float3 _18995;
                    if (_353._m23 == 0)
                    {
                        int3 _11375 = clamp(int3(floor(((_4027._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                        int _11396 = ((((_11375.z * int(_353._m5._m3.y)) + _11375.y) * int(_353._m5._m3.x)) + _11375.x) * 2;
                        int _11402 = _11396 + 1;
                        float3 _18993;
                        float3 _18996;
                        _18996 = float3(0.0);
                        _18993 = float3(0.0);
                        float3 _19738;
                        float3 _19739;
                        for (int _18981 = 0; _18981 < _1373._m0[_11402]; _18996 = _19739, _18993 = _19738, _18981++)
                        {
                            int _11145 = _1373._m0[_11396] + _18981;
                            do
                            {
                                float3 _11442 = _3122._m1[_1390._m0[_11145]]._m0.xyz - _4027._m0;
                                float _11451 = fast::clamp(1.0 - (length(_11442) / _3122._m1[_1390._m0[_11145]]._m0.w), 0.0, 1.0);
                                if (_11451 <= 0.0)
                                {
                                    _19739 = _18996;
                                    _19738 = _18993;
                                    break;
                                }
                                float3 _11465 = fast::normalize(_353._m2 * float4(_11442, 0.0)).xyz;
                                bool _11476 = _1054._m13 != 0;
                                float _11480 = dot(_11465, _18978);
                                float _19554;
                                if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _11476)
                                {
                                    _19554 = abs(_11480);
                                }
                                else
                                {
                                    _19554 = fast::max(0.0, _11480);
                                }
                                if ((_11451 * _19554) <= 0.0)
                                {
                                    _19739 = _18996;
                                    _19738 = _18993;
                                    break;
                                }
                                float3 _11572 = (_3122._m1[_1390._m0[_11145]]._m1.xyz * _3122._m1[_1390._m0[_11145]]._m1.w) * _353._m13;
                                float3 _11585 = powr(fast::max(mix(float3(dot(_11572, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11572, float3(_353._m14)) * _11451, float3(0.0)), float3(2.2000000476837158203125));
                                float _19612;
                                do
                                {
                                    if (_3122._m1[_1390._m0[_11145]]._m2.x < 0.0)
                                    {
                                        _19612 = 1.0;
                                        break;
                                    }
                                    float2 _11648 = float2(int2(_2199.get_width(), _2199.get_height()));
                                    float2 _11655 = _3122._m1[_1390._m0[_11145]]._m2 / _11648;
                                    float3 _11665 = _4027._m0 - _3122._m1[_1390._m0[_11145]]._m0.xyz;
                                    float _11677 = ((_3122._m1[_1390._m0[_11145]]._m0.w * 3.0) * (length(_11665) / _3122._m1[_1390._m0[_11145]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11699 = (_4027._m0 + ((_4027._m1 * _11677) * (1.0 - fast::max(dot(_4027._m1, fast::normalize(-_11665)), 0.0)))) - _3122._m1[_1390._m0[_11145]]._m0.xyz;
                                    float _11705 = length(_11699) / _3122._m1[_1390._m0[_11145]]._m0.w;
                                    float3 _11836 = abs(_11699);
                                    float _11838 = _11836.x;
                                    float _11840 = _11836.y;
                                    bool _11841 = _11838 >= _11840;
                                    bool _11849;
                                    if (_11841)
                                    {
                                        _11849 = _11838 >= _11836.z;
                                    }
                                    else
                                    {
                                        _11849 = _11841;
                                    }
                                    int _19557;
                                    if (_11849)
                                    {
                                        _19557 = (_11699.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11875 = _11840 >= _11838;
                                        bool _11883;
                                        if (_11875)
                                        {
                                            _11883 = _11840 >= _11836.z;
                                        }
                                        else
                                        {
                                            _11883 = _11875;
                                        }
                                        int _19559;
                                        if (_11883)
                                        {
                                            _19559 = (_11699.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19559 = (_11699.z > 0.0) ? 4 : 5;
                                        }
                                        _19557 = _19559;
                                    }
                                    float3 _19562;
                                    float3 _19567;
                                    if (_19557 == 0)
                                    {
                                        _19567 = float3(0.0, -1.0, 0.0);
                                        _19562 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19563;
                                        float3 _19568;
                                        if (_19557 == 1)
                                        {
                                            _19568 = float3(0.0, -1.0, 0.0);
                                            _19563 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19564;
                                            float3 _19569;
                                            if (_19557 == 2)
                                            {
                                                _19569 = float3(0.0, 0.0, 1.0);
                                                _19564 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11947 = _19557 == 3;
                                                float3 _19565;
                                                if (_11947)
                                                {
                                                    _19565 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19565 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19557 == 4));
                                                }
                                                _19569 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11947));
                                                _19564 = _19565;
                                            }
                                            _19568 = _19569;
                                            _19563 = _19564;
                                        }
                                        _19567 = _19568;
                                        _19562 = _19563;
                                    }
                                    float2 _11717 = float2(0.5) / _11648;
                                    float2 _11720 = _11655 + _11717;
                                    float2 _11726 = (_11655 + float2(0.03125)) - _11717;
                                    float _11733 = _11451 * fast::clamp(1.0 - (_4037 * 0.00048828125), 0.0, 1.0);
                                    int _19572;
                                    if (_11733 > 0.300000011920928955078125)
                                    {
                                        _19572 = 1;
                                    }
                                    else
                                    {
                                        _19572 = (_11733 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11746 = max(1, (_353._m18 / _19572));
                                    float _19574;
                                    _19574 = 0.0;
                                    float _11820;
                                    for (int _19573 = 0; _19573 < _11746; _19574 = _11820, _19573++)
                                    {
                                        float3 _11792 = _11699 + (((_19562 * ((_10833 * _2466[_19573].x) - (_10831 * _2466[_19573].y))) - (_19567 * ((_10831 * _2466[_19573].x) + (_10833 * _2466[_19573].y)))) * _11677);
                                        float3 _11964 = abs(_11792);
                                        float _11966 = _11964.x;
                                        float _11968 = _11964.y;
                                        bool _11969 = _11966 >= _11968;
                                        bool _11977;
                                        if (_11969)
                                        {
                                            _11977 = _11966 >= _11964.z;
                                        }
                                        else
                                        {
                                            _11977 = _11969;
                                        }
                                        float _19575;
                                        float _19580;
                                        float _19585;
                                        int _19590;
                                        if (_11977)
                                        {
                                            bool _11983 = _11792.x > 0.0;
                                            float _19576;
                                            if (_11983)
                                            {
                                                _19576 = -_11792.z;
                                            }
                                            else
                                            {
                                                _19576 = _11792.z;
                                            }
                                            _19590 = _11983 ? 0 : 1;
                                            _19585 = _11966;
                                            _19580 = -_11792.y;
                                            _19575 = _19576;
                                        }
                                        else
                                        {
                                            bool _12003 = _11968 >= _11966;
                                            bool _12011;
                                            if (_12003)
                                            {
                                                _12011 = _11968 >= _11964.z;
                                            }
                                            else
                                            {
                                                _12011 = _12003;
                                            }
                                            float _19577;
                                            float _19582;
                                            float _19587;
                                            int _19592;
                                            if (_12011)
                                            {
                                                bool _12017 = _11792.y > 0.0;
                                                float _19583;
                                                if (_12017)
                                                {
                                                    _19583 = _11792.z;
                                                }
                                                else
                                                {
                                                    _19583 = -_11792.z;
                                                }
                                                _19592 = _12017 ? 2 : 3;
                                                _19587 = _11968;
                                                _19582 = _19583;
                                                _19577 = _11792.x;
                                            }
                                            else
                                            {
                                                bool _12035 = _11792.z > 0.0;
                                                float _19579;
                                                if (_12035)
                                                {
                                                    _19579 = _11792.x;
                                                }
                                                else
                                                {
                                                    _19579 = -_11792.x;
                                                }
                                                _19592 = _12035 ? 4 : 5;
                                                _19587 = _11964.z;
                                                _19582 = -_11792.y;
                                                _19577 = _19579;
                                            }
                                            _19590 = _19592;
                                            _19585 = _19587;
                                            _19580 = _19582;
                                            _19575 = _19577;
                                        }
                                        float2 _12060 = (float2(_19575, _19580) / float2(2.0 * _19585)) + float2(0.5);
                                        _12060.y = 1.0 - _12060.y;
                                        float3 _11816 = float3(fast::clamp(_11655 + (_12060 * float2(0.03125)), _11720, _11726), _11705);
                                        float _19595;
                                        do
                                        {
                                            if (_19590 == 0)
                                            {
                                                _19595 = _2199.sample_compare(_2199Smplr, _11816.xy, _11705);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19590 == 1)
                                                {
                                                    _19595 = _2210.sample_compare(_2210Smplr, _11816.xy, _11705);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19590 == 2)
                                                    {
                                                        _19595 = _2221.sample_compare(_2221Smplr, _11816.xy, _11705);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19590 == 3)
                                                        {
                                                            _19595 = _2232.sample_compare(_2232Smplr, _11816.xy, _11705);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19590 == 4)
                                                            {
                                                                _19595 = _2243.sample_compare(_2243Smplr, _11816.xy, _11705);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19595 = _2250.sample_compare(_2250Smplr, _11816.xy, _11705);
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
                                        _11820 = _19574 + _19595;
                                    }
                                    _19612 = _19574 / float(_11746);
                                    break;
                                } while(false);
                                if (_19612 <= 0.0)
                                {
                                    _19739 = _18996;
                                    _19738 = _18993;
                                    break;
                                }
                                bool _11513 = !_11476;
                                bool _11519;
                                if (_11513)
                                {
                                    _11519 = _353._m19 != 0;
                                }
                                else
                                {
                                    _11519 = _11513;
                                }
                                float _19725;
                                if (_11519)
                                {
                                    float _19692;
                                    do
                                    {
                                        float3 _12154 = fast::normalize(float3(dot(_11465, _4027._m4), dot(_11465, _4027._m5), dot(_11465, _4027._m3)));
                                        float2 _12167 = ((_12154.xy / float2(fast::max(_12154.z, 0.100000001490116119384765625))) * _4698) * _4698;
                                        float _12173 = length(_12167) / exp2(_4044.y);
                                        float _12275 = fast::clamp((_12173 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12275 <= 0.0)
                                        {
                                            _19692 = 1.0;
                                            break;
                                        }
                                        float3 _12282 = float3(_18670, 1.0);
                                        float4 _12284 = _1030.sample(_1030Smplr, _12282.xy, uint(rint(_12282.z)), level(_4044.y));
                                        float _12285 = _12284.w;
                                        float _12186 = 1.0 - _12285;
                                        float _12189 = _12275 * _12186;
                                        float _12206 = fast::clamp(ceil(((_12173 * _12189) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                        float3 _12223 = float3((_12167 * _12189) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _12186) / float3(_12206);
                                        float _19687;
                                        float3 _19690;
                                        _19690 = float3(_18670, _12285);
                                        _19687 = 0.0;
                                        int _19686 = 0;
                                        for (;;)
                                        {
                                            bool _12235 = _19686 < int(_12206);
                                            bool _12241;
                                            if (_12235)
                                            {
                                                _12241 = (_19687 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12241 = _12235;
                                            }
                                            if (_12241)
                                            {
                                                float3 _12245 = _19690 + _12223;
                                                float3 _12292 = float3(_12245.xy, 1.0);
                                                _19690 = _12245;
                                                _19687 = fast::max(_19687, _1030.sample(_1030Smplr, _12292.xy, uint(rint(_12292.z)), level(_4044.y)).w - _12245.z);
                                                _19686++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19692 = fast::clamp(1.0 - (_19687 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11526 = _19612 * _19692;
                                    if (_11526 <= 0.0)
                                    {
                                        _19739 = _18996;
                                        _19738 = _18993;
                                        break;
                                    }
                                    _19725 = _11526;
                                }
                                else
                                {
                                    _19725 = _19612;
                                }
                                float _12314 = fast::max(0.0, _11480);
                                float3 _12319 = fast::normalize(_11465 + _4032);
                                float _12332 = fast::max(0.0, dot(_4032, _18978));
                                float _12334 = _18977.w + 2.0;
                                float _12335 = 2.0 / _12334;
                                float _12341 = 1.0 - _12335;
                                float _12394 = 1.0 - fast::clamp(fast::max(0.0, dot(_12319, _4032)), 0.0, 1.0);
                                float _12397 = _12394 * _12394;
                                _19739 = _18996 + ((_11585 * _19554) * _19725);
                                _19738 = _18993 + (((_11585 * _19725) * (_18317.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10945, fast::max(_10947, _10949)), 0.0, 1.0)) - _18317.xyz) * ((_12397 * _12397) * _12394)))) * ((((_12334 * 0.5) * powr(fast::max(0.0, dot(_12319, _18978)), _18977.w)) * (0.5 / fast::max((_12332 * sqrt(((_12314 * _12314) * _12341) + _12335)) + (_12314 * sqrt(((_12332 * _12332) * _12341) + _12335)), 9.9999997473787516355514526367188e-05))) * _12314));
                                break;
                            } while(false);
                        }
                        _18995 = _18996;
                        _18992 = _18993;
                    }
                    else
                    {
                        _18995 = float3(0.0);
                        _18992 = float3(0.0);
                    }
                    float3 _18991;
                    float3 _18994;
                    _18994 = _18995;
                    _18991 = _18992;
                    spvUnsafeArray<uint4, 4> _11113;
                    float3 _20596;
                    float3 _20597;
                    for (int _18982 = 0; _18982 < _3152._m0; _18994 = _20597, _18991 = _20596, _18982++)
                    {
                        _11113[0] = _3159._m1[0u];
                        _11113[1] = _3159._m1[1u];
                        _11113[2] = _3159._m1[2u];
                        _11113[3] = _3159._m1[3u];
                        if ((_11113[_18982 >> 7][(_18982 >> 5) & 3] & (1u << uint(_18982 & 31))) != 0u)
                        {
                            float3 _19521;
                            float3 _19522;
                            do
                            {
                                float3 _12466 = _3152._m1[_18982]._m0.xyz - _4027._m0;
                                float _12475 = fast::clamp(1.0 - (length(_12466) / _3152._m1[_18982]._m0.w), 0.0, 1.0);
                                if (_12475 <= 0.0)
                                {
                                    _19522 = _18994;
                                    _19521 = _18991;
                                    break;
                                }
                                float3 _12489 = fast::normalize(_353._m2 * float4(_12466, 0.0)).xyz;
                                bool _12500 = _1054._m13 != 0;
                                float _12504 = dot(_12489, _18978);
                                float _19337;
                                if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _12500)
                                {
                                    _19337 = abs(_12504);
                                }
                                else
                                {
                                    _19337 = fast::max(0.0, _12504);
                                }
                                if ((_12475 * _19337) <= 0.0)
                                {
                                    _19522 = _18994;
                                    _19521 = _18991;
                                    break;
                                }
                                float3 _12596 = (_3152._m1[_18982]._m1.xyz * _3152._m1[_18982]._m1.w) * _353._m13;
                                float3 _12609 = powr(fast::max(mix(float3(dot(_12596, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12596, float3(_353._m14)) * _12475, float3(0.0)), float3(2.2000000476837158203125));
                                float _19395;
                                do
                                {
                                    if (_3152._m1[_18982]._m2.x < 0.0)
                                    {
                                        _19395 = 1.0;
                                        break;
                                    }
                                    float2 _12672 = float2(int2(_2199.get_width(), _2199.get_height()));
                                    float2 _12679 = _3152._m1[_18982]._m2 / _12672;
                                    float3 _12689 = _4027._m0 - _3152._m1[_18982]._m0.xyz;
                                    float _12701 = ((_3152._m1[_18982]._m0.w * 3.0) * (length(_12689) / _3152._m1[_18982]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12723 = (_4027._m0 + ((_4027._m1 * _12701) * (1.0 - fast::max(dot(_4027._m1, fast::normalize(-_12689)), 0.0)))) - _3152._m1[_18982]._m0.xyz;
                                    float _12729 = length(_12723) / _3152._m1[_18982]._m0.w;
                                    float3 _12860 = abs(_12723);
                                    float _12862 = _12860.x;
                                    float _12864 = _12860.y;
                                    bool _12865 = _12862 >= _12864;
                                    bool _12873;
                                    if (_12865)
                                    {
                                        _12873 = _12862 >= _12860.z;
                                    }
                                    else
                                    {
                                        _12873 = _12865;
                                    }
                                    int _19340;
                                    if (_12873)
                                    {
                                        _19340 = (_12723.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12899 = _12864 >= _12862;
                                        bool _12907;
                                        if (_12899)
                                        {
                                            _12907 = _12864 >= _12860.z;
                                        }
                                        else
                                        {
                                            _12907 = _12899;
                                        }
                                        int _19342;
                                        if (_12907)
                                        {
                                            _19342 = (_12723.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19342 = (_12723.z > 0.0) ? 4 : 5;
                                        }
                                        _19340 = _19342;
                                    }
                                    float3 _19345;
                                    float3 _19350;
                                    if (_19340 == 0)
                                    {
                                        _19350 = float3(0.0, -1.0, 0.0);
                                        _19345 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19346;
                                        float3 _19351;
                                        if (_19340 == 1)
                                        {
                                            _19351 = float3(0.0, -1.0, 0.0);
                                            _19346 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19347;
                                            float3 _19352;
                                            if (_19340 == 2)
                                            {
                                                _19352 = float3(0.0, 0.0, 1.0);
                                                _19347 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12971 = _19340 == 3;
                                                float3 _19348;
                                                if (_12971)
                                                {
                                                    _19348 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19348 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19340 == 4));
                                                }
                                                _19352 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12971));
                                                _19347 = _19348;
                                            }
                                            _19351 = _19352;
                                            _19346 = _19347;
                                        }
                                        _19350 = _19351;
                                        _19345 = _19346;
                                    }
                                    float2 _12741 = float2(0.5) / _12672;
                                    float2 _12744 = _12679 + _12741;
                                    float2 _12750 = (_12679 + float2(0.03125)) - _12741;
                                    float _12757 = _12475 * fast::clamp(1.0 - (_4037 * 0.00048828125), 0.0, 1.0);
                                    int _19355;
                                    if (_12757 > 0.300000011920928955078125)
                                    {
                                        _19355 = 1;
                                    }
                                    else
                                    {
                                        _19355 = (_12757 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12770 = max(1, (_353._m18 / _19355));
                                    float _19357;
                                    _19357 = 0.0;
                                    float _12844;
                                    for (int _19356 = 0; _19356 < _12770; _19357 = _12844, _19356++)
                                    {
                                        float3 _12816 = _12723 + (((_19345 * ((_10833 * _2466[_19356].x) - (_10831 * _2466[_19356].y))) - (_19350 * ((_10831 * _2466[_19356].x) + (_10833 * _2466[_19356].y)))) * _12701);
                                        float3 _12988 = abs(_12816);
                                        float _12990 = _12988.x;
                                        float _12992 = _12988.y;
                                        bool _12993 = _12990 >= _12992;
                                        bool _13001;
                                        if (_12993)
                                        {
                                            _13001 = _12990 >= _12988.z;
                                        }
                                        else
                                        {
                                            _13001 = _12993;
                                        }
                                        float _19358;
                                        float _19363;
                                        float _19368;
                                        int _19373;
                                        if (_13001)
                                        {
                                            bool _13007 = _12816.x > 0.0;
                                            float _19359;
                                            if (_13007)
                                            {
                                                _19359 = -_12816.z;
                                            }
                                            else
                                            {
                                                _19359 = _12816.z;
                                            }
                                            _19373 = _13007 ? 0 : 1;
                                            _19368 = _12990;
                                            _19363 = -_12816.y;
                                            _19358 = _19359;
                                        }
                                        else
                                        {
                                            bool _13027 = _12992 >= _12990;
                                            bool _13035;
                                            if (_13027)
                                            {
                                                _13035 = _12992 >= _12988.z;
                                            }
                                            else
                                            {
                                                _13035 = _13027;
                                            }
                                            float _19360;
                                            float _19365;
                                            float _19370;
                                            int _19375;
                                            if (_13035)
                                            {
                                                bool _13041 = _12816.y > 0.0;
                                                float _19366;
                                                if (_13041)
                                                {
                                                    _19366 = _12816.z;
                                                }
                                                else
                                                {
                                                    _19366 = -_12816.z;
                                                }
                                                _19375 = _13041 ? 2 : 3;
                                                _19370 = _12992;
                                                _19365 = _19366;
                                                _19360 = _12816.x;
                                            }
                                            else
                                            {
                                                bool _13059 = _12816.z > 0.0;
                                                float _19362;
                                                if (_13059)
                                                {
                                                    _19362 = _12816.x;
                                                }
                                                else
                                                {
                                                    _19362 = -_12816.x;
                                                }
                                                _19375 = _13059 ? 4 : 5;
                                                _19370 = _12988.z;
                                                _19365 = -_12816.y;
                                                _19360 = _19362;
                                            }
                                            _19373 = _19375;
                                            _19368 = _19370;
                                            _19363 = _19365;
                                            _19358 = _19360;
                                        }
                                        float2 _13084 = (float2(_19358, _19363) / float2(2.0 * _19368)) + float2(0.5);
                                        _13084.y = 1.0 - _13084.y;
                                        float3 _12840 = float3(fast::clamp(_12679 + (_13084 * float2(0.03125)), _12744, _12750), _12729);
                                        float _19378;
                                        do
                                        {
                                            if (_19373 == 0)
                                            {
                                                _19378 = _2199.sample_compare(_2199Smplr, _12840.xy, _12729);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19373 == 1)
                                                {
                                                    _19378 = _2210.sample_compare(_2210Smplr, _12840.xy, _12729);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19373 == 2)
                                                    {
                                                        _19378 = _2221.sample_compare(_2221Smplr, _12840.xy, _12729);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19373 == 3)
                                                        {
                                                            _19378 = _2232.sample_compare(_2232Smplr, _12840.xy, _12729);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19373 == 4)
                                                            {
                                                                _19378 = _2243.sample_compare(_2243Smplr, _12840.xy, _12729);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19378 = _2250.sample_compare(_2250Smplr, _12840.xy, _12729);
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
                                        _12844 = _19357 + _19378;
                                    }
                                    _19395 = _19357 / float(_12770);
                                    break;
                                } while(false);
                                if (_19395 <= 0.0)
                                {
                                    _19522 = _18994;
                                    _19521 = _18991;
                                    break;
                                }
                                bool _12537 = !_12500;
                                bool _12543;
                                if (_12537)
                                {
                                    _12543 = _353._m19 != 0;
                                }
                                else
                                {
                                    _12543 = _12537;
                                }
                                float _19508;
                                if (_12543)
                                {
                                    float _19475;
                                    do
                                    {
                                        float3 _13178 = fast::normalize(float3(dot(_12489, _4027._m4), dot(_12489, _4027._m5), dot(_12489, _4027._m3)));
                                        float2 _13191 = ((_13178.xy / float2(fast::max(_13178.z, 0.100000001490116119384765625))) * _4698) * _4698;
                                        float _13197 = length(_13191) / exp2(_4044.y);
                                        float _13299 = fast::clamp((_13197 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_13299 <= 0.0)
                                        {
                                            _19475 = 1.0;
                                            break;
                                        }
                                        float3 _13306 = float3(_18670, 1.0);
                                        float4 _13308 = _1030.sample(_1030Smplr, _13306.xy, uint(rint(_13306.z)), level(_4044.y));
                                        float _13309 = _13308.w;
                                        float _13210 = 1.0 - _13309;
                                        float _13213 = _13299 * _13210;
                                        float _13230 = fast::clamp(ceil(((_13197 * _13213) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                        float3 _13247 = float3((_13191 * _13213) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _13210) / float3(_13230);
                                        float _19470;
                                        float3 _19473;
                                        _19473 = float3(_18670, _13309);
                                        _19470 = 0.0;
                                        int _19469 = 0;
                                        for (;;)
                                        {
                                            bool _13259 = _19469 < int(_13230);
                                            bool _13265;
                                            if (_13259)
                                            {
                                                _13265 = (_19470 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _13265 = _13259;
                                            }
                                            if (_13265)
                                            {
                                                float3 _13269 = _19473 + _13247;
                                                float3 _13316 = float3(_13269.xy, 1.0);
                                                _19473 = _13269;
                                                _19470 = fast::max(_19470, _1030.sample(_1030Smplr, _13316.xy, uint(rint(_13316.z)), level(_4044.y)).w - _13269.z);
                                                _19469++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19475 = fast::clamp(1.0 - (_19470 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12550 = _19395 * _19475;
                                    if (_12550 <= 0.0)
                                    {
                                        _19522 = _18994;
                                        _19521 = _18991;
                                        break;
                                    }
                                    _19508 = _12550;
                                }
                                else
                                {
                                    _19508 = _19395;
                                }
                                float _13338 = fast::max(0.0, _12504);
                                float3 _13343 = fast::normalize(_12489 + _4032);
                                float _13356 = fast::max(0.0, dot(_4032, _18978));
                                float _13358 = _18977.w + 2.0;
                                float _13359 = 2.0 / _13358;
                                float _13365 = 1.0 - _13359;
                                float _13418 = 1.0 - fast::clamp(fast::max(0.0, dot(_13343, _4032)), 0.0, 1.0);
                                float _13421 = _13418 * _13418;
                                _19522 = _18994 + ((_12609 * _19337) * _19508);
                                _19521 = _18991 + (((_12609 * _19508) * (_18317.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10945, fast::max(_10947, _10949)), 0.0, 1.0)) - _18317.xyz) * ((_13421 * _13421) * _13418)))) * ((((_13358 * 0.5) * powr(fast::max(0.0, dot(_13343, _18978)), _18977.w)) * (0.5 / fast::max((_13356 * sqrt(((_13338 * _13338) * _13365) + _13359)) + (_13338 * sqrt(((_13356 * _13356) * _13365) + _13359)), 9.9999997473787516355514526367188e-05))) * _13338));
                                break;
                            } while(false);
                            _20597 = _19522;
                            _20596 = _19521;
                        }
                        else
                        {
                            _20597 = _18994;
                            _20596 = _18991;
                        }
                    }
                    float3 _19045;
                    do
                    {
                        float4 _13537 = _1447.sample(_1447Smplr, _4027._m7);
                        float3 _13545 = ((_13537.xyz * 2.0) - float3(1.0)) * _353._m15;
                        float _13463 = length(_13545);
                        if (_13463 == 0.0)
                        {
                            _19045 = _18994;
                            break;
                        }
                        float _13489 = _13463 * ((dot(_4027._m3, fast::normalize(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz) * _13545)) < (-0.25)) ? 0.25 : 1.0);
                        if (_13489 == 0.0)
                        {
                            _19045 = _18994;
                            break;
                        }
                        float3 _13505 = (_4027._m0 * 0.0500000007450580596923828125) + float3(float(_353._m11) * 0.0005000000237487256526947021484375);
                        float3 _13560 = floor(_13505);
                        float3 _13563 = _13505 - _13560;
                        float3 _13571 = (_13563 * _13563) * (float3(3.0) - (_13563 * 2.0));
                        float3 _13645 = fract(_13560 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13654 = _13645 + float3(dot(_13645, _13645.yxz + float3(19.1900005340576171875)));
                        float _13656 = _13654.x;
                        float _13658 = _13654.y;
                        float _13661 = _13654.z;
                        float3 _13688 = fract((_13560 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13697 = _13688 + float3(dot(_13688, _13688.yxz + float3(19.1900005340576171875)));
                        float _13699 = _13697.x;
                        float _13701 = _13697.y;
                        float _13704 = _13697.z;
                        float _13585 = _13571.x;
                        float3 _13731 = fract((_13560 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13740 = _13731 + float3(dot(_13731, _13731.yxz + float3(19.1900005340576171875)));
                        float _13742 = _13740.x;
                        float _13744 = _13740.y;
                        float _13747 = _13740.z;
                        float3 _13774 = fract((_13560 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13783 = _13774 + float3(dot(_13774, _13774.yxz + float3(19.1900005340576171875)));
                        float _13785 = _13783.x;
                        float _13787 = _13783.y;
                        float _13790 = _13783.z;
                        float _13603 = _13571.z;
                        float3 _13817 = fract((_13560 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13826 = _13817 + float3(dot(_13817, _13817.yxz + float3(19.1900005340576171875)));
                        float _13828 = _13826.x;
                        float _13830 = _13826.y;
                        float _13833 = _13826.z;
                        float3 _13860 = fract((_13560 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13869 = _13860 + float3(dot(_13860, _13860.yxz + float3(19.1900005340576171875)));
                        float _13871 = _13869.x;
                        float _13873 = _13869.y;
                        float _13876 = _13869.z;
                        float3 _13903 = fract((_13560 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13912 = _13903 + float3(dot(_13903, _13903.yxz + float3(19.1900005340576171875)));
                        float _13914 = _13912.x;
                        float _13916 = _13912.y;
                        float _13919 = _13912.z;
                        float3 _13946 = fract((_13560 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13955 = _13946 + float3(dot(_13946, _13946.yxz + float3(19.1900005340576171875)));
                        float _13957 = _13955.x;
                        float _13959 = _13955.y;
                        float _13962 = _13955.z;
                        float _13640 = mix(mix(mix(dot(_13563, float3(-1.0) + (fract(float3((_13656 + _13658) * _13661, (_13656 + _13661) * _13658, (_13658 + _13661) * _13656)) * 2.0)), dot(_13563 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13699 + _13701) * _13704, (_13699 + _13704) * _13701, (_13701 + _13704) * _13699)) * 2.0)), _13585), mix(dot(_13563 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13742 + _13744) * _13747, (_13742 + _13747) * _13744, (_13744 + _13747) * _13742)) * 2.0)), dot(_13563 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13785 + _13787) * _13790, (_13785 + _13790) * _13787, (_13787 + _13790) * _13785)) * 2.0)), _13585), _13603), mix(mix(dot(_13563 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13828 + _13830) * _13833, (_13828 + _13833) * _13830, (_13830 + _13833) * _13828)) * 2.0)), dot(_13563 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13871 + _13873) * _13876, (_13871 + _13876) * _13873, (_13873 + _13876) * _13871)) * 2.0)), _13585), mix(dot(_13563 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13914 + _13916) * _13919, (_13914 + _13919) * _13916, (_13916 + _13919) * _13914)) * 2.0)), dot(_13563 - float3(1.0), float3(-1.0) + (fract(float3((_13957 + _13959) * _13962, (_13957 + _13962) * _13959, (_13959 + _13962) * _13957)) * 2.0)), _13585), _13603), _13571.y);
                        _19045 = _18994 + fast::max(float3(0.0), ((_11269 + _18994) * _13489) * fast::clamp(powr(1.019999980926513671875 - abs(_13640), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _14012 = (_1054._m7 & 112) != int(0u);
                    bool _14016 = (_1054._m7 & 8) != int(0u);
                    bool _14019 = _1054._m13 != 0;
                    float _14157 = 1.0 - fast::clamp(_10817 * 0.001953125, 0.0, 1.0);
                    float3 _19047;
                    float3 _19048;
                    _19048 = _19045;
                    _19047 = _18991;
                    float3 _20610;
                    float3 _20611;
                    float _20766;
                    float _19195;
                    for (int _19046 = 0; _19046 < _353._m27; _19195 = _20766, _19048 = _20611, _19047 = _20610, _19046++)
                    {
                        float3 _14041 = fast::normalize(_353._m2 * float4(_353._m29[_19046]._m0.xyz, 0.0)).xyz;
                        float _14045 = dot(_14041, _18978);
                        float _19163;
                        if ((_14012 || _14016) || _14019)
                        {
                            _19163 = abs(_14045);
                        }
                        else
                        {
                            _19163 = fast::max(0.0, _14045);
                        }
                        if (_19163 <= 0.0)
                        {
                            _20766 = _19195;
                            _20611 = _19048;
                            _20610 = _19047;
                            continue;
                        }
                        float _19229;
                        if (_353._m29[_19046]._m5 > 0.0)
                        {
                            float _14201 = mix(1.0, _1641.sample(_1641Smplr, (((_4027._m0.xy + (_353._m41.xy * (_353._m41.z - _4027._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19046]._m5 * fast::clamp(1.0 - ((_4027._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                            if (_14201 <= 0.0)
                            {
                                _20766 = _19195;
                                _20611 = _19048;
                                _20610 = _19047;
                                continue;
                            }
                            _19229 = _14201;
                        }
                        else
                        {
                            _19229 = 1.0;
                        }
                        float _19190;
                        do
                        {
                            if (_353._m29[_19046]._m3 == 0)
                            {
                                _19190 = 1.0;
                                break;
                            }
                            float2 _14253 = float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy);
                            bool _19182;
                            float _19191;
                            int _19166 = 0;
                            for (;;)
                            {
                                if (_19166 < _353._m29[_19046]._m3)
                                {
                                    int _14336 = _19166 / 4;
                                    int _14338 = spvSMod(_19166, 4);
                                    float4 _14354 = _353._m29[_19046]._m7[_19166] * float4(_4027._m0 + (_11215 * _353._m29[_19046]._m2[_14336][_14338]), 1.0);
                                    float _14357 = _14354.x * 0.5;
                                    float _14358 = _14357 + 0.5;
                                    float _14361 = _14354.y * 0.5;
                                    float _14362 = 0.5 - _14361;
                                    float _14364 = _14354.z;
                                    float3 _14365 = float3(_14358, _14362, _14364);
                                    float _14381 = _14253.x * 2.0;
                                    float _14382 = fast::min(fast::min(_14358, _14362), fast::min(0.5 - _14357, _14361 + 0.5)) - _14381;
                                    if ((isunordered(_14382, 0.0) || _14382 < 0.0))
                                    {
                                        _19166++;
                                        continue;
                                    }
                                    float _14430 = float(_353._m29[_19046]._m4 + _19166);
                                    int _19167;
                                    float _19168;
                                    _19168 = 0.0;
                                    _19167 = -1;
                                    float _19189;
                                    for (; _19167 <= 1; _19168 = _19189, _19167++)
                                    {
                                        _19189 = _19168;
                                        for (int _19187 = -1; _19187 <= 1; )
                                        {
                                            float4 _14457 = float4(_14365.xy + (float2(float(_19167), float(_19187)) * _14253), _14430, _14364);
                                            _19189 += _1757.sample_compare(_1757Smplr, _14457.xy, uint(rint(_14457.z)), _14364);
                                            _19187++;
                                            continue;
                                        }
                                    }
                                    float _14471 = _19168 * 0.111111111938953399658203125;
                                    int _14402 = _19166 + 1;
                                    bool _14408 = _353._m29[_19046]._m6 > 0.0;
                                    float _19169;
                                    if ((_14402 == _353._m29[_19046]._m3) && _14408)
                                    {
                                        _19169 = mix(1.0, _14471, fast::clamp(_14382 / _353._m29[_19046]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _19169 = _14471;
                                    }
                                    float _14278 = _14382 * 10.0;
                                    bool _14280 = _14278 < 1.0;
                                    bool _14287;
                                    if (_14280)
                                    {
                                        _14287 = _14402 < _353._m29[_19046]._m3;
                                    }
                                    else
                                    {
                                        _14287 = _14280;
                                    }
                                    float _19179;
                                    if (_14287)
                                    {
                                        float4 _14496 = _353._m29[_19046]._m7[_14402] * float4(_4027._m0 + (_11215 * _353._m29[_19046]._m2[_14402 / 4][spvSMod(_14402, 4)]), 1.0);
                                        float _14499 = _14496.x * 0.5;
                                        float _14500 = _14499 + 0.5;
                                        float _14503 = _14496.y * 0.5;
                                        float _14504 = 0.5 - _14503;
                                        float _14506 = _14496.z;
                                        float3 _14507 = float3(_14500, _14504, _14506);
                                        float _14524 = fast::min(fast::min(_14500, _14504), fast::min(0.5 - _14499, _14503 + 0.5)) - _14381;
                                        float _19180;
                                        if (_14524 >= 0.0)
                                        {
                                            float _14572 = float(_353._m29[_19046]._m4 + _14402);
                                            int _19174;
                                            float _19175;
                                            _19175 = 0.0;
                                            _19174 = -1;
                                            float _19186;
                                            for (; _19174 <= 1; _19175 = _19186, _19174++)
                                            {
                                                _19186 = _19175;
                                                for (int _19184 = -1; _19184 <= 1; )
                                                {
                                                    float4 _14599 = float4(_14507.xy + (float2(float(_19174), float(_19184)) * _14253), _14572, _14506);
                                                    _19186 += _1757.sample_compare(_1757Smplr, _14599.xy, uint(rint(_14599.z)), _14506);
                                                    _19184++;
                                                    continue;
                                                }
                                            }
                                            float _14613 = _19175 * 0.111111111938953399658203125;
                                            float _19176;
                                            if (((_19166 + 2) == _353._m29[_19046]._m3) && _14408)
                                            {
                                                _19176 = mix(1.0, _14613, fast::clamp(_14524 / _353._m29[_19046]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _19176 = _14613;
                                            }
                                            _19180 = mix(_19176, _19169, _14278);
                                        }
                                        else
                                        {
                                            float _19181;
                                            if (_14408)
                                            {
                                                _19181 = mix(1.0, _19169, _14278);
                                            }
                                            else
                                            {
                                                _19181 = _19169;
                                            }
                                            _19180 = _19181;
                                        }
                                        _19179 = _19180;
                                    }
                                    else
                                    {
                                        _19179 = _19169;
                                    }
                                    _19191 = _19179;
                                    _19182 = true;
                                    break;
                                }
                                else
                                {
                                    _19191 = _19195;
                                    _19182 = false;
                                    break;
                                }
                            }
                            if (_19182)
                            {
                                _19190 = _19191;
                                break;
                            }
                            _19190 = 1.0;
                            break;
                        } while(false);
                        float _14087 = _19229 * _19190;
                        if (_14087 <= 0.0)
                        {
                            _20766 = _19190;
                            _20611 = _19048;
                            _20610 = _19047;
                            continue;
                        }
                        bool _14093 = !_14019;
                        bool _14099;
                        if (_14093)
                        {
                            _14099 = _353._m19 != 0;
                        }
                        else
                        {
                            _14099 = _14093;
                        }
                        bool _14105;
                        if (_14099)
                        {
                            _14105 = _4698 != 0.0;
                        }
                        else
                        {
                            _14105 = _14099;
                        }
                        float _19327;
                        if (_14105 && (_14157 > 0.0))
                        {
                            float _19282;
                            do
                            {
                                float3 _14651 = fast::normalize(float3(dot(_14041, _4027._m4), dot(_14041, _4027._m5), dot(_14041, _4027._m3)));
                                float2 _14664 = ((_14651.xy / float2(fast::max(_14651.z, 0.100000001490116119384765625))) * _4698) * _4698;
                                float _14670 = length(_14664) / exp2(_4044.y);
                                float _14772 = fast::clamp((_14670 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14772 <= 0.0)
                                {
                                    _19282 = 1.0;
                                    break;
                                }
                                float3 _14779 = float3(_18670, 1.0);
                                float4 _14781 = _1030.sample(_1030Smplr, _14779.xy, uint(rint(_14779.z)), level(_4044.y));
                                float _14782 = _14781.w;
                                float _14683 = 1.0 - _14782;
                                float _14686 = _14772 * _14683;
                                float _14703 = fast::clamp(ceil(((_14670 * _14686) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                float3 _14720 = float3((_14664 * _14686) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _14683) / float3(_14703);
                                float _19277;
                                float3 _19280;
                                _19280 = float3(_18670, _14782);
                                _19277 = 0.0;
                                int _19276 = 0;
                                for (;;)
                                {
                                    bool _14732 = _19276 < int(_14703);
                                    bool _14738;
                                    if (_14732)
                                    {
                                        _14738 = (_19277 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14738 = _14732;
                                    }
                                    if (_14738)
                                    {
                                        float3 _14742 = _19280 + _14720;
                                        float3 _14789 = float3(_14742.xy, 1.0);
                                        _19280 = _14742;
                                        _19277 = fast::max(_19277, _1030.sample(_1030Smplr, _14789.xy, uint(rint(_14789.z)), level(_4044.y)).w - _14742.z);
                                        _19276++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _19282 = fast::clamp(1.0 - (_19277 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _14117 = _14087 * mix(1.0, _19282, _14157);
                            if (_14117 <= 0.0)
                            {
                                _20766 = _19190;
                                _20611 = _19048;
                                _20610 = _19047;
                                continue;
                            }
                            _19327 = _14117;
                        }
                        else
                        {
                            _19327 = _14087;
                        }
                        float3 _14812 = (_353._m29[_19046]._m1.xyz * _353._m29[_19046]._m1.w) * _353._m13;
                        float3 _14825 = powr(fast::max(mix(float3(dot(_14812, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14812, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _14844 = fast::max(0.0, _14045);
                        float3 _14849 = fast::normalize(_14041 + _4032);
                        float _14862 = fast::max(0.0, dot(_4032, _18978));
                        float _14864 = _18977.w + 2.0;
                        float _14865 = 2.0 / _14864;
                        float _14871 = 1.0 - _14865;
                        float _14924 = 1.0 - fast::clamp(fast::max(0.0, dot(_14849, _4032)), 0.0, 1.0);
                        float _14927 = _14924 * _14924;
                        _20766 = _19190;
                        _20611 = _19048 + ((_14825 * _19163) * _19327);
                        _20610 = _19047 + (((_14825 * _19327) * (_18317.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10945, fast::max(_10947, _10949)), 0.0, 1.0)) - _18317.xyz) * ((_14927 * _14927) * _14924)))) * ((((_14864 * 0.5) * powr(fast::max(0.0, dot(_14849, _18978)), _18977.w)) * (0.5 / fast::max((_14862 * sqrt(((_14844 * _14844) * _14871) + _14865)) + (_14844 * sqrt(((_14862 * _14862) * _14871) + _14865)), 9.9999997473787516355514526367188e-05))) * _14844));
                    }
                    _19055 = _19047;
                    _19050 = _19048;
                    _19049 = _11269;
                }
                else
                {
                    _19055 = float3(0.0);
                    _19050 = float3(0.0);
                    _19049 = float3(0.0);
                }
                float3 _19064;
                float3 _19065;
                float3 _19066;
                if (_10819 > 0.0)
                {
                    float3 _10857 = float3(_10819);
                    bool _14975;
                    if (_3966)
                    {
                        _14975 = (_1054._m7 & 120) == 0;
                    }
                    else
                    {
                        _14975 = _3966;
                    }
                    float3 _14978 = fast::normalize(_4027._m1);
                    float3 _19052;
                    _19052 = float3(0.0);
                    float3 _20612;
                    for (int _19051 = 0; _19051 < _353._m27; _19052 = _20612, _19051++)
                    {
                        float _14991 = dot(_353._m29[_19051]._m0.xyz, _14978);
                        float _19141;
                        if (_14975)
                        {
                            _19141 = fast::max(0.0, _14991);
                        }
                        else
                        {
                            _19141 = abs(_14991);
                        }
                        if (_19141 <= 0.0)
                        {
                            _20612 = _19052;
                            continue;
                        }
                        float _19143;
                        if (_353._m29[_19051]._m5 > 0.0)
                        {
                            _19143 = mix(1.0, _1641.sample(_1641Smplr, (((_4027._m0.xy + (_353._m41.xy * (_353._m41.z - _4027._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19051]._m5 * fast::clamp(1.0 - ((_4027._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _19143 = 1.0;
                        }
                        float _19156;
                        if (_19143 > 0.0)
                        {
                            float _19146;
                            do
                            {
                                int _15107 = _353._m29[_19051]._m3 - 1;
                                if (_15107 < 0)
                                {
                                    _19146 = 1.0;
                                    break;
                                }
                                float4 _15188 = _353._m29[_19051]._m7[_15107] * float4(_4027._m0 + (_14978 * _353._m29[_19051]._m2[_15107 / 4][spvSMod(_15107, 4)]), 1.0);
                                float _15191 = _15188.x * 0.5;
                                float _15192 = _15191 + 0.5;
                                float _15195 = _15188.y * 0.5;
                                float _15196 = 0.5 - _15195;
                                float _15198 = _15188.z;
                                float _15216 = fast::min(fast::min(_15192, _15196), fast::min(0.5 - _15191, _15195 + 0.5)) - ((float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_15216, 0.0) || _15216 < 0.0))
                                {
                                    _19146 = 1.0;
                                    break;
                                }
                                float4 _15143 = float4(_15192, _15196, float(_353._m29[_19051]._m4 + _15107), _15198);
                                float _15145 = _1757.sample_compare(_1757Smplr, _15143.xy, uint(rint(_15143.z)), _15198);
                                float _19145;
                                if (_353._m29[_19051]._m6 > 0.0)
                                {
                                    _19145 = mix(1.0, _15145, fast::clamp(_15216 / _353._m29[_19051]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19145 = _15145;
                                }
                                _19146 = _19145;
                                break;
                            } while(false);
                            _19156 = _19143 * _19146;
                        }
                        else
                        {
                            _19156 = _19143;
                        }
                        float3 _15238 = (_353._m29[_19051]._m1.xyz * _353._m29[_19051]._m1.w) * _353._m13;
                        _20612 = _19052 + ((powr(fast::max(mix(float3(dot(_15238, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _15238, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19141) * _19156);
                    }
                    _19066 = mix(_19049, _4027._m9, _10857);
                    _19065 = mix(_19050, _4027._m10 + _19052, _10857);
                    _19064 = _19055 * (1.0 - _10819);
                }
                else
                {
                    _19066 = _19049;
                    _19065 = _19050;
                    _19064 = _19055;
                }
                float4 _4512 = out.m_3961;
                float3 _15272 = powr(fast::max((powr(fast::max(_4512.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _19066 + _19065, float3(_1054._m18))) + (_19064 * _1054._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3961.x = _15272.x;
                out.m_3961.y = _15272.y;
                out.m_3961.z = _15272.z;
            }
            if ((_1054._m13 & 262144) == 262144)
            {
                float4 _4537 = out.m_3961;
                float3 _4539 = _4537.xyz + (_18696.xyz * _1054._m19);
                out.m_3961.x = _4539.x;
                out.m_3961.y = _4539.y;
                out.m_3961.z = _4539.z;
            }
            float4 _4547 = out.m_3961;
            float4 _19139;
            do
            {
                float _15405 = _353._m6.w * _353._m34;
                float3 _15479 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
                float3 _15480 = -_15479;
                float _15432 = _15480.z;
                float _15436 = fast::min(_15432, _4027._m0.z);
                float _15440 = fast::max(_15432, _4027._m0.z);
                float _15443 = _15440 - _15436;
                float _19116;
                if (_15443 > 1.0)
                {
                    _19116 = ((fast::min(_15440, _353._m35) - fast::min(_15436, _353._m35)) + (_353._m37 * (exp((-fast::max(fast::max(_15436, _353._m35) - _353._m35, 0.0)) / _353._m37) - exp((-fast::max(fast::max(_15440, _353._m35) - _353._m35, 0.0)) / _353._m37)))) / _15443;
                }
                else
                {
                    _19116 = exp((-fast::max((0.5 * (_15436 + _15440)) - _353._m35, 0.0)) / _353._m37);
                }
                float _15419 = _15405 * smoothstep(_353._m7.x, fast::max(_353._m7.y, _353._m7.x + 1.0), _4037 * mix(_19116, 1.0, _353._m36));
                float _19121;
                do
                {
                    if (_353._m6.w <= 0.0)
                    {
                        _19121 = 0.0;
                        break;
                    }
                    float _19117;
                    do
                    {
                        if (_353._m28.y <= 0.0)
                        {
                            _19117 = 0.0;
                            break;
                        }
                        _19117 = smoothstep(_353._m28.x, fast::max(_353._m28.y, _353._m28.x + 1.0), distance(_15480, _4027._m0));
                        break;
                    } while(false);
                    float _19120;
                    do
                    {
                        if (_353._m7.w <= 0.0)
                        {
                            _19120 = 0.0;
                            break;
                        }
                        float _19119;
                        _19119 = 0.0;
                        for (int _19118 = 0; _19118 < 16; )
                        {
                            float2 _15647 = mix(_15480.xy, _4027._m0.xy, float2((float(_19118) + 0.5) * 0.0625));
                            float2 _15658 = fast::min(_15647 - _353._m8.xy, _353._m8.zw - _15647);
                            _19119 += (1.0 - smoothstep(0.0, _353._m7.w, fast::min(_15658.x, _15658.y)));
                            _19118++;
                            continue;
                        }
                        _19120 = 1.0 - exp(-(((_19119 * 0.375) * distance(_15480.xy, _4027._m0.xy)) / _353._m7.w));
                        break;
                    } while(false);
                    _19121 = _353._m6.w * fast::max(_19117, _19120);
                    break;
                } while(false);
                float _19128;
                if ((_1054._m13 & 16777216) == 16777216)
                {
                    _19128 = 1.0 - smoothstep(_1054._m23, _1054._m24, _4037);
                }
                else
                {
                    _19128 = 1.0;
                }
                if ((_1054._m13 & 67108864) == 67108864)
                {
                    float3 _15314 = mix(_4547.xyz, _353._m6.xyz, float3(_15419));
                    float4 _18568;
                    _18568.x = _15314.x;
                    _18568.y = _15314.y;
                    _18568.z = _15314.z;
                    float3 _15698 = fast::normalize(_4027._m0 + _15479);
                    float4 _15732 = _925.sample(_925Smplr, float3(-_15698.x, _15698.yz));
                    float _15755 = fast::max(dot(_15698, _353._m31.xyz), 0.0);
                    float _15759 = 1.0 - abs(_15698.z);
                    float _19134;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _19134 = 0.0;
                            break;
                        }
                        float3 _15814 = fast::normalize(_15698);
                        float _15816 = _15814.z;
                        float _19133;
                        if (_15816 > 0.0)
                        {
                            _19133 = fast::clamp((fast::max(_353._m35 - _15432, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_15432, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_15816 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19133 = 1.0;
                        }
                        _19134 = (_15405 * (1.0 - smoothstep(0.0, _353._m7.z, _15816))) * mix(_19133, 1.0, _353._m36);
                        break;
                    } while(false);
                    _19139 = float4(mix(_18568.xyz, mix((_15732.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_15755 * _15755) * _15755) * _15755) * _15759) * _15759) + (0.5 * powr(_15755, 64.0)))), _353._m6.xyz, float3(fast::max(_19134, _353._m6.w * _353._m30.w))), float3(_19121)), _4547.w * _19128);
                    break;
                }
                float4 _19140;
                if (_1054._m25 < 0.0)
                {
                    if (_19128 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _15355 = mix(_4547.xyz, _353._m6.xyz, float3(_15419));
                    float4 _18590 = _4547;
                    _18590.x = _15355.x;
                    _18590.y = _15355.y;
                    _18590.z = _15355.z;
                    float3 _15899 = fast::normalize(_4027._m0 + _15479);
                    float4 _15933 = _925.sample(_925Smplr, float3(-_15899.x, _15899.yz));
                    float _15956 = fast::max(dot(_15899, _353._m31.xyz), 0.0);
                    float _15960 = 1.0 - abs(_15899.z);
                    float _19130;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _19130 = 0.0;
                            break;
                        }
                        float3 _16015 = fast::normalize(_15899);
                        float _16017 = _16015.z;
                        float _19129;
                        if (_16017 > 0.0)
                        {
                            _19129 = fast::clamp((fast::max(_353._m35 - _15432, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_15432, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_16017 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19129 = 1.0;
                        }
                        _19130 = (_15405 * (1.0 - smoothstep(0.0, _353._m7.z, _16017))) * mix(_19129, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _15368 = mix(_18590.xyz, mix((_15933.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_15956 * _15956) * _15956) * _15956) * _15960) * _15960) + (0.5 * powr(_15956, 64.0)))), _353._m6.xyz, float3(fast::max(_19130, _353._m6.w * _353._m30.w))), float3(_19121));
                    float4 _18603 = _18590;
                    _18603.x = _15368.x;
                    _18603.y = _15368.y;
                    _18603.z = _15368.z;
                    _19140 = _18603;
                }
                else
                {
                    _19140 = mix(float4(_1054._m25, _1054._m25, _1054._m25, _1054._m26), _4547, float4(((1.0 - _15419) * (1.0 - _19121)) * _19128));
                }
                _19139 = _19140;
                break;
            } while(false);
            out.m_3961 = _19139;
        }
        if (_353._m26 == 1)
        {
            float3 _19973;
            do
            {
                int3 _16144 = clamp(int3(floor(((_4027._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                int _16171 = (((((_16144.z * int(_353._m5._m3.y)) + _16144.y) * int(_353._m5._m3.x)) + _16144.x) * 2) + 1;
                if (_1373._m0[_16171] < 3)
                {
                    _19973 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1373._m0[_16171] < 6)
                    {
                        _19973 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1373._m0[_16171] < 9)
                        {
                            _19973 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19973 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3961.x = _19973.x;
            out.m_3961.y = _19973.y;
            out.m_3961.z = _19973.z;
        }
        break;
    } while(false);
    return out;
}


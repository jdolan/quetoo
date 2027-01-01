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

struct _1366
{
    int _m0[1];
};

struct _1383
{
    int _m0[1];
};

struct _3075
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3077
{
    int _m0;
    _3075 _m1[1];
};

struct _3107
{
    int _m0;
    _3075 _m1[1];
};

struct _3114
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18324 = {};
constant float3 _18328 = {};
constant float4 _18338 = {};
constant float4 _20749 = {};

constant spvUnsafeArray<float2, 16> _2461 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3917 [[color(0)]];
    float m_3905 [[color(1)]];
};

struct main0_in
{
    float3 m_3983_m0 [[user(locn0)]];
    float3 m_3983_m1 [[user(locn1)]];
    float3 m_3983_m2 [[user(locn2)]];
    float3 m_3983_m3 [[user(locn3)]];
    float3 m_3983_m4 [[user(locn4)]];
    float3 m_3983_m5 [[user(locn5)]];
    float2 m_3983_m6 [[user(locn6)]];
    float3 m_3983_m7 [[user(locn7)]];
    float4 m_3983_m8 [[user(locn8)]];
    float3 m_3983_m9 [[user(locn9)]];
    float3 m_3983_m10 [[user(locn10)]];
    float m_3983_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _351& _353 [[buffer(0)]], constant _3114& _3116 [[buffer(1)]], constant _1052& _1054 [[buffer(2)]], const device _3077& _3079 [[buffer(3)]], const device _3107& _3109 [[buffer(4)]], const device _1366& _1368 [[buffer(5)]], const device _1383& _1385 [[buffer(6)]], texture2d_array<float> _1030 [[texture(0)]], depth2d<float> _2194 [[texture(1)]], depth2d<float> _2205 [[texture(2)]], depth2d<float> _2216 [[texture(3)]], depth2d<float> _2227 [[texture(4)]], depth2d<float> _2238 [[texture(5)]], depth2d<float> _2245 [[texture(6)]], texture3d<float> _1442 [[texture(7)]], texture3d<float> _1457 [[texture(8)]], texturecube<float> _925 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], texture2d<float> _4264 [[texture(12)]], texture2d_array<float> _3964 [[texture(13)]], depth2d_array<float> _1752 [[texture(14)]], texture2d<float> _1636 [[texture(15)]], sampler _1030Smplr [[sampler(0)]], sampler _2194Smplr [[sampler(1)]], sampler _2205Smplr [[sampler(2)]], sampler _2216Smplr [[sampler(3)]], sampler _2227Smplr [[sampler(4)]], sampler _2238Smplr [[sampler(5)]], sampler _2245Smplr [[sampler(6)]], sampler _1442Smplr [[sampler(7)]], sampler _1457Smplr [[sampler(8)]], sampler _925Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _4264Smplr [[sampler(12)]], sampler _3964Smplr [[sampler(13)]], sampler _1752Smplr [[sampler(14)]], sampler _1636Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _3983 = {};
    _3983._m0 = in.m_3983_m0;
    _3983._m1 = in.m_3983_m1;
    _3983._m2 = in.m_3983_m2;
    _3983._m3 = in.m_3983_m3;
    _3983._m4 = in.m_3983_m4;
    _3983._m5 = in.m_3983_m5;
    _3983._m6 = in.m_3983_m6;
    _3983._m7 = in.m_3983_m7;
    _3983._m8 = in.m_3983_m8;
    _3983._m9 = in.m_3983_m9;
    _3983._m10 = in.m_3983_m10;
    _3983._m11 = in.m_3983_m11;
    do
    {
        out.m_3905 = gl_FragCoord.z;
        if (_353._m25 != 0)
        {
            out.m_3917 = float4(1.0);
            break;
        }
        bool _3922 = _1054._m13 == 0;
        bool _3930;
        if (_3922)
        {
            _3930 = (_1054._m7 & 24576) != 0;
        }
        else
        {
            _3930 = _3922;
        }
        bool _3937;
        if (_3930)
        {
            _3937 = (_1054._m7 & 112) == 0;
        }
        else
        {
            _3937 = _3930;
        }
        bool _3943;
        if (_3937)
        {
            _3943 = _3116._m2 >= 0;
        }
        else
        {
            _3943 = _3937;
        }
        if (_3943)
        {
            float2 _3954 = gl_FragCoord.xy / float2(_353._m0.zw);
            float2 _20276;
            if (_3116._m3 != 0)
            {
                float2 _17698 = _3954;
                _17698.x = 1.0 - _3954.x;
                _20276 = _17698;
            }
            else
            {
                _20276 = _3954;
            }
            float3 _3972 = float3(_20276, float(_3116._m2));
            out.m_3917 = float4(_3964.sample(_3964Smplr, _3972.xy, uint(rint(_3972.z))).xyz, 1.0);
            break;
        }
        float _4639;
        float3 _3988 = fast::normalize(-_3983._m2);
        float _3993 = length(_3983._m2);
        float2 _4000;
        _4000.x = _1030.calculate_clamped_lod(_1030Smplr, _3983._m6);
        _4000.y = _1030.calculate_unclamped_lod(_1030Smplr, _3983._m6);
        float2 _18376;
        do
        {
            _4639 = _1054._m11;
            if (_4639 == 0.0)
            {
                _18376 = _3983._m6;
                break;
            }
            float _4838 = 1.0 - fast::clamp((_3993 - _353._m17) * 0.001953125, 0.0, 1.0);
            if (_4838 <= 0.0)
            {
                _18376 = _3983._m6;
                break;
            }
            float3 _4671 = fast::normalize(_3988 * float3x3(_3983._m4, _3983._m5, _3983._m3));
            float2 _4684 = ((_4671.xy / float2(fast::max(_4671.z, 0.100000001490116119384765625))) * _4639) * _4639;
            float _4690 = length(_4684) / exp2(_4000.y);
            float _4694 = fast::clamp((_4690 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4838;
            if (_4694 <= 0.0)
            {
                _18376 = _3983._m6;
                break;
            }
            float _4714 = fast::clamp(ceil(((_4690 * _4694) * 2.0) * _353._m20), 1.0, 64.0 * _353._m20);
            float2 _4724 = (_4684 * _4694) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy));
            float2 _4727 = _4724 / float2(_4714);
            float _4729 = 1.0 / _4714;
            float2 _4739 = _3983._m6 + (_4724 * (1.0 - _1054._m12));
            float3 _4863 = float3(_4739, 1.0);
            float _4856 = 1.0 - _1030.sample(_1030Smplr, _4863.xy, uint(rint(_4863.z)), level(_4000.y)).w;
            float _18362;
            float _18363;
            float _18366;
            float _18368;
            float2 _18372;
            float2 _18374;
            float2 _18374_copy;
            _18374 = _4739;
            _18372 = _4739;
            _18368 = 0.0;
            _18366 = _4856;
            _18363 = _4856;
            _18362 = 0.0;
            for (int _18361 = 0; (_18361 < int(_4714)) && (_18362 < _18363); )
            {
                float2 _4763 = _18374 - _4727;
                float3 _4881 = float3(_4763, 1.0);
                _18374_copy = _18374;
                _18374 = _4763;
                _18372 = _18374_copy;
                _18368 = _18362;
                _18366 = _18363;
                _18363 = 1.0 - _1030.sample(_1030Smplr, _4881.xy, uint(rint(_4881.z)), level(_4000.y)).w;
                _18362 += _4729;
                _18361++;
                continue;
            }
            float _18365;
            float _18367;
            float _18369;
            float _18370;
            float2 _18371;
            float2 _18373;
            _18373 = _18374;
            _18371 = _18372;
            _18370 = _18362;
            _18369 = _18363;
            _18367 = _18368;
            _18365 = _18366;
            for (int _18364 = 0; _18364 < _353._m22; )
            {
                float2 _4784 = _18371 + _18373;
                float2 _4785 = _4784 * 0.5;
                float _4788 = _18367 + _18370;
                float _4789 = _4788 * 0.5;
                float3 _4899 = float3(_4785, 1.0);
                float _4892 = 1.0 - _1030.sample(_1030Smplr, _4899.xy, uint(rint(_4899.z)), level(_4000.y)).w;
                bool _4796 = _4789 < _4892;
                bool2 _20751 = bool2(_4796);
                _18373 = select(_4785, _18373, _20751);
                _18371 = select(_18371, _4785, _20751);
                _18370 = _4796 ? _18370 : _4789;
                _18369 = _4796 ? _18369 : _4892;
                _18367 = _4796 ? _4789 : _18367;
                _18365 = _4796 ? _4892 : _18365;
                _18364++;
                continue;
            }
            float _4812 = _18365 - _18367;
            _18376 = mix(_18371, _18373, float2(fast::clamp(_4812 / fast::max(_4812 - (_18369 - _18370), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3922)
        {
            float3 _4909 = float3(_18376, 0.0);
            float4 _4910 = _1030.sample(_1030Smplr, _4909.xy, uint(rint(_4909.z)));
            float4 _19478;
            if (_353._m26 == 2)
            {
                float3 _19476;
                do
                {
                    int3 _4970 = clamp(int3(floor(((_3983._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _4997 = (((((_4970.z * int(_353._m5._m3.y)) + _4970.y) * int(_353._m5._m3.x)) + _4970.x) * 2) + 1;
                    if (_1368._m0[_4997] < 3)
                    {
                        _19476 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1368._m0[_4997] < 6)
                        {
                            _19476 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1368._m0[_4997] < 9)
                            {
                                _19476 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19476 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4919 = _19476 * (0.5 + dot(_4910.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17704 = _4910;
                _17704.x = _4919.x;
                _17704.y = _4919.y;
                _17704.z = _4919.z;
                _19478 = _17704;
            }
            else
            {
                _19478 = _4910;
            }
            out.m_3917 = _19478;
            out.m_3917 *= _3983._m8;
            float _5016 = _3993 - _353._m17;
            float _5018 = fast::clamp(_5016 * 0.0078125, 0.0, 1.0);
            float3 _19581;
            float3 _19582;
            float3 _19587;
            float4 _19602;
            float3 _19606;
            if (_5018 < 1.0)
            {
                float4 _19509;
                float3 _19510;
                if ((_1054._m13 & 131072) == 131072)
                {
                    float _5095 = powr(1.0 + _1054._m10, 4.0);
                    _19510 = fast::normalize(_3983._m3);
                    _19509 = float4(_19478.xyz * powr(8.0 / (_5095 + 2.0), 0.4545454680919647216796875), _5095);
                }
                else
                {
                    float3 _5157 = float3(_18376, 1.0);
                    float3 _5168 = float3(_1054._m9, _1054._m9, 1.0);
                    float3 _5191 = float3(_18376, 2.0);
                    float4 _5192 = _1030.sample(_1030Smplr, _5191.xy, uint(rint(_5191.z)));
                    float2 _5213;
                    _5213.x = _1030.calculate_clamped_lod(_1030Smplr, _18376);
                    _5213.y = _1030.calculate_unclamped_lod(_1030Smplr, _18376);
                    float _5235 = powr(1.0 + (_1054._m10 * _5192.w), 4.0);
                    _19510 = fast::normalize(float3x3(_3983._m4, _3983._m5, _3983._m3) * (((_1030.sample(_1030Smplr, _5157.xy, uint(rint(_5157.z))).xyz * 2.0) - float3(1.0)) * _5168));
                    _19509 = float4(_5192.xyz, _5235 * fast::min(1.0 / (1.0 + (_5235 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _5157.xy, uint(rint(_5157.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5168), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5235 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _5157.xy, uint(rint(_5157.z)), level(fast::max(1.0, _5213.x))).xyz * 2.0) - float3(1.0)) * _5168), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5291 = powr(fast::max(_19509.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _5144 = _5291.x;
                float4 _17711 = _19509;
                _17711.x = _5144;
                float _5146 = _5291.y;
                _17711.y = _5146;
                float _5148 = _5291.z;
                _17711.z = _5148;
                float _5299 = fract(sin(dot(_3983._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5030 = sin(_5299);
                float _5032 = cos(_5299);
                float3 _5414 = fast::normalize(_3983._m1);
                float _5435 = 0.5 * _5414.z;
                float4 _5473 = _1457.sample(_1457Smplr, _3983._m7);
                float4 _5480 = _1457.sample(_1457Smplr, _3983._m7);
                float _5445 = fast::max(0.25, _5473.y) * (1.0 - (_5480.x * _353._m16));
                float3 _19512;
                _19512 = float3(0.0);
                for (int _19511 = 0; _19511 < _353._m27; )
                {
                    float3 _5533 = (_353._m29[_19511]._m1.xyz * _353._m29[_19511]._m1.w) * _353._m13;
                    _19512 += (powr(fast::max(mix(float3(dot(_5533, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5533, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_19511]._m0.z, 0.0));
                    _19511++;
                    continue;
                }
                float3 _5468 = (powr(fast::max((powr(float3(2.0) + _925.sample(_925Smplr, _5414, level(6.0)).xyz, float3(2.0)) * float3(_353._m12)) * _5445, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5435)) + (((_19512 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5445), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5435));
                float3 _19524;
                float3 _19527;
                if (_353._m23 == 0)
                {
                    int3 _5574 = clamp(int3(floor(((_3983._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _5595 = ((((_5574.z * int(_353._m5._m3.y)) + _5574.y) * int(_353._m5._m3.x)) + _5574.x) * 2;
                    int _5601 = _5595 + 1;
                    float3 _19525;
                    float3 _19528;
                    _19528 = float3(0.0);
                    _19525 = float3(0.0);
                    float3 _20244;
                    float3 _20245;
                    for (int _19513 = 0; _19513 < _1368._m0[_5601]; _19528 = _20245, _19525 = _20244, _19513++)
                    {
                        int _5344 = _1368._m0[_5595] + _19513;
                        do
                        {
                            float3 _5641 = _3079._m1[_1385._m0[_5344]]._m0.xyz - _3983._m0;
                            float _5650 = fast::clamp(1.0 - (length(_5641) / _3079._m1[_1385._m0[_5344]]._m0.w), 0.0, 1.0);
                            if (_5650 <= 0.0)
                            {
                                _20245 = _19528;
                                _20244 = _19525;
                                break;
                            }
                            float3 _5664 = fast::normalize(_353._m2 * float4(_5641, 0.0)).xyz;
                            bool _5675 = _1054._m13 != 0;
                            float _5679 = dot(_5664, _19510);
                            float _20060;
                            if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _5675)
                            {
                                _20060 = abs(_5679);
                            }
                            else
                            {
                                _20060 = fast::max(0.0, _5679);
                            }
                            if ((_5650 * _20060) <= 0.0)
                            {
                                _20245 = _19528;
                                _20244 = _19525;
                                break;
                            }
                            float3 _5771 = (_3079._m1[_1385._m0[_5344]]._m1.xyz * _3079._m1[_1385._m0[_5344]]._m1.w) * _353._m13;
                            float3 _5784 = powr(fast::max(mix(float3(dot(_5771, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5771, float3(_353._m14)) * _5650, float3(0.0)), float3(2.2000000476837158203125));
                            float _20118;
                            do
                            {
                                if (_3079._m1[_1385._m0[_5344]]._m2.x < 0.0)
                                {
                                    _20118 = 1.0;
                                    break;
                                }
                                float2 _5847 = float2(int2(_2194.get_width(), _2194.get_height()));
                                float2 _5854 = _3079._m1[_1385._m0[_5344]]._m2 / _5847;
                                float3 _5864 = _3983._m0 - _3079._m1[_1385._m0[_5344]]._m0.xyz;
                                float _5876 = ((_3079._m1[_1385._m0[_5344]]._m0.w * 3.0) * (length(_5864) / _3079._m1[_1385._m0[_5344]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5898 = (_3983._m0 + ((_3983._m1 * _5876) * (1.0 - fast::max(dot(_3983._m1, fast::normalize(-_5864)), 0.0)))) - _3079._m1[_1385._m0[_5344]]._m0.xyz;
                                float _5904 = length(_5898) / _3079._m1[_1385._m0[_5344]]._m0.w;
                                float3 _6035 = abs(_5898);
                                float _6037 = _6035.x;
                                float _6039 = _6035.y;
                                bool _6040 = _6037 >= _6039;
                                bool _6048;
                                if (_6040)
                                {
                                    _6048 = _6037 >= _6035.z;
                                }
                                else
                                {
                                    _6048 = _6040;
                                }
                                int _20063;
                                if (_6048)
                                {
                                    _20063 = (_5898.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6074 = _6039 >= _6037;
                                    bool _6082;
                                    if (_6074)
                                    {
                                        _6082 = _6039 >= _6035.z;
                                    }
                                    else
                                    {
                                        _6082 = _6074;
                                    }
                                    int _20065;
                                    if (_6082)
                                    {
                                        _20065 = (_5898.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20065 = (_5898.z > 0.0) ? 4 : 5;
                                    }
                                    _20063 = _20065;
                                }
                                float3 _20068;
                                float3 _20073;
                                if (_20063 == 0)
                                {
                                    _20073 = float3(0.0, -1.0, 0.0);
                                    _20068 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20069;
                                    float3 _20074;
                                    if (_20063 == 1)
                                    {
                                        _20074 = float3(0.0, -1.0, 0.0);
                                        _20069 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20070;
                                        float3 _20075;
                                        if (_20063 == 2)
                                        {
                                            _20075 = float3(0.0, 0.0, 1.0);
                                            _20070 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6146 = _20063 == 3;
                                            float3 _20071;
                                            if (_6146)
                                            {
                                                _20071 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20071 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20063 == 4));
                                            }
                                            _20075 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6146));
                                            _20070 = _20071;
                                        }
                                        _20074 = _20075;
                                        _20069 = _20070;
                                    }
                                    _20073 = _20074;
                                    _20068 = _20069;
                                }
                                float2 _5916 = float2(0.5) / _5847;
                                float2 _5919 = _5854 + _5916;
                                float2 _5925 = (_5854 + float2(0.03125)) - _5916;
                                float _5932 = _5650 * fast::clamp(1.0 - (_3993 * 0.00048828125), 0.0, 1.0);
                                int _20078;
                                if (_5932 > 0.300000011920928955078125)
                                {
                                    _20078 = 1;
                                }
                                else
                                {
                                    _20078 = (_5932 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5945 = max(1, (_353._m18 / _20078));
                                float _20080;
                                _20080 = 0.0;
                                float _6019;
                                for (int _20079 = 0; _20079 < _5945; _20080 = _6019, _20079++)
                                {
                                    float3 _5991 = _5898 + (((_20068 * ((_5032 * _2461[_20079].x) - (_5030 * _2461[_20079].y))) - (_20073 * ((_5030 * _2461[_20079].x) + (_5032 * _2461[_20079].y)))) * _5876);
                                    float3 _6163 = abs(_5991);
                                    float _6165 = _6163.x;
                                    float _6167 = _6163.y;
                                    bool _6168 = _6165 >= _6167;
                                    bool _6176;
                                    if (_6168)
                                    {
                                        _6176 = _6165 >= _6163.z;
                                    }
                                    else
                                    {
                                        _6176 = _6168;
                                    }
                                    float _20081;
                                    float _20086;
                                    float _20091;
                                    int _20096;
                                    if (_6176)
                                    {
                                        bool _6182 = _5991.x > 0.0;
                                        float _20082;
                                        if (_6182)
                                        {
                                            _20082 = -_5991.z;
                                        }
                                        else
                                        {
                                            _20082 = _5991.z;
                                        }
                                        _20096 = _6182 ? 0 : 1;
                                        _20091 = _6165;
                                        _20086 = -_5991.y;
                                        _20081 = _20082;
                                    }
                                    else
                                    {
                                        bool _6202 = _6167 >= _6165;
                                        bool _6210;
                                        if (_6202)
                                        {
                                            _6210 = _6167 >= _6163.z;
                                        }
                                        else
                                        {
                                            _6210 = _6202;
                                        }
                                        float _20083;
                                        float _20088;
                                        float _20093;
                                        int _20098;
                                        if (_6210)
                                        {
                                            bool _6216 = _5991.y > 0.0;
                                            float _20089;
                                            if (_6216)
                                            {
                                                _20089 = _5991.z;
                                            }
                                            else
                                            {
                                                _20089 = -_5991.z;
                                            }
                                            _20098 = _6216 ? 2 : 3;
                                            _20093 = _6167;
                                            _20088 = _20089;
                                            _20083 = _5991.x;
                                        }
                                        else
                                        {
                                            bool _6234 = _5991.z > 0.0;
                                            float _20085;
                                            if (_6234)
                                            {
                                                _20085 = _5991.x;
                                            }
                                            else
                                            {
                                                _20085 = -_5991.x;
                                            }
                                            _20098 = _6234 ? 4 : 5;
                                            _20093 = _6163.z;
                                            _20088 = -_5991.y;
                                            _20083 = _20085;
                                        }
                                        _20096 = _20098;
                                        _20091 = _20093;
                                        _20086 = _20088;
                                        _20081 = _20083;
                                    }
                                    float2 _6259 = (float2(_20081, _20086) / float2(2.0 * _20091)) + float2(0.5);
                                    _6259.y = 1.0 - _6259.y;
                                    float3 _6015 = float3(fast::clamp(_5854 + (_6259 * float2(0.03125)), _5919, _5925), _5904);
                                    float _20101;
                                    do
                                    {
                                        if (_20096 == 0)
                                        {
                                            _20101 = _2194.sample_compare(_2194Smplr, _6015.xy, _5904);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20096 == 1)
                                            {
                                                _20101 = _2205.sample_compare(_2205Smplr, _6015.xy, _5904);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20096 == 2)
                                                {
                                                    _20101 = _2216.sample_compare(_2216Smplr, _6015.xy, _5904);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20096 == 3)
                                                    {
                                                        _20101 = _2227.sample_compare(_2227Smplr, _6015.xy, _5904);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20096 == 4)
                                                        {
                                                            _20101 = _2238.sample_compare(_2238Smplr, _6015.xy, _5904);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20101 = _2245.sample_compare(_2245Smplr, _6015.xy, _5904);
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
                                    _6019 = _20080 + _20101;
                                }
                                _20118 = _20080 / float(_5945);
                                break;
                            } while(false);
                            if (_20118 <= 0.0)
                            {
                                _20245 = _19528;
                                _20244 = _19525;
                                break;
                            }
                            bool _5712 = !_5675;
                            bool _5718;
                            if (_5712)
                            {
                                _5718 = _353._m19 != 0;
                            }
                            else
                            {
                                _5718 = _5712;
                            }
                            float _20231;
                            if (_5718)
                            {
                                float _20198;
                                do
                                {
                                    float3 _6353 = fast::normalize(float3(dot(_5664, _3983._m4), dot(_5664, _3983._m5), dot(_5664, _3983._m3)));
                                    float2 _6366 = ((_6353.xy / float2(fast::max(_6353.z, 0.100000001490116119384765625))) * _4639) * _4639;
                                    float _6372 = length(_6366) / exp2(_4000.y);
                                    float _6474 = fast::clamp((_6372 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6474 <= 0.0)
                                    {
                                        _20198 = 1.0;
                                        break;
                                    }
                                    float3 _6481 = float3(_18376, 1.0);
                                    float4 _6483 = _1030.sample(_1030Smplr, _6481.xy, uint(rint(_6481.z)), level(_4000.y));
                                    float _6484 = _6483.w;
                                    float _6385 = 1.0 - _6484;
                                    float _6388 = _6474 * _6385;
                                    float _6405 = fast::clamp(ceil(((_6372 * _6388) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                    float3 _6422 = float3((_6366 * _6388) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _6385) / float3(_6405);
                                    float _20193;
                                    float3 _20196;
                                    _20196 = float3(_18376, _6484);
                                    _20193 = 0.0;
                                    int _20192 = 0;
                                    for (;;)
                                    {
                                        bool _6434 = _20192 < int(_6405);
                                        bool _6440;
                                        if (_6434)
                                        {
                                            _6440 = (_20193 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6440 = _6434;
                                        }
                                        if (_6440)
                                        {
                                            float3 _6444 = _20196 + _6422;
                                            float3 _6491 = float3(_6444.xy, 1.0);
                                            _20196 = _6444;
                                            _20193 = fast::max(_20193, _1030.sample(_1030Smplr, _6491.xy, uint(rint(_6491.z)), level(_4000.y)).w - _6444.z);
                                            _20192++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20198 = fast::clamp(1.0 - (_20193 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5725 = _20118 * _20198;
                                if (_5725 <= 0.0)
                                {
                                    _20245 = _19528;
                                    _20244 = _19525;
                                    break;
                                }
                                _20231 = _5725;
                            }
                            else
                            {
                                _20231 = _20118;
                            }
                            float3 _6513 = fast::normalize(_5664 + _3988);
                            float _6518 = fast::max(0.0, dot(_6513, _3988));
                            float _6555 = 1.0 - fast::clamp(_6518, 0.0, 1.0);
                            float _6558 = _6555 * _6555;
                            _20245 = _19528 + ((_5784 * _20060) * _20231);
                            _20244 = _19525 + (((_5784 * _20231) * (_17711.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5144, fast::max(_5146, _5148)), 0.0, 1.0)) - _17711.xyz) * ((_6558 * _6558) * _6555)))) * (((((_19509.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_6513, _19510)), _19509.w)) / fast::max(_6518 * _6518, 0.0199999995529651641845703125)) * fast::max(0.0, _5679)));
                            break;
                        } while(false);
                    }
                    _19527 = _19528;
                    _19524 = _19525;
                }
                else
                {
                    _19527 = float3(0.0);
                    _19524 = float3(0.0);
                }
                float3 _19523;
                float3 _19526;
                _19526 = _19527;
                _19523 = _19524;
                spvUnsafeArray<uint4, 4> _5312;
                float3 _20465;
                float3 _20466;
                for (int _19514 = 0; _19514 < _3109._m0; _19526 = _20466, _19523 = _20465, _19514++)
                {
                    _5312[0] = _3116._m1[0u];
                    _5312[1] = _3116._m1[1u];
                    _5312[2] = _3116._m1[2u];
                    _5312[3] = _3116._m1[3u];
                    if ((_5312[_19514 >> 7][(_19514 >> 5) & 3] & (1u << uint(_19514 & 31))) != 0u)
                    {
                        float3 _20027;
                        float3 _20028;
                        do
                        {
                            float3 _6627 = _3109._m1[_19514]._m0.xyz - _3983._m0;
                            float _6636 = fast::clamp(1.0 - (length(_6627) / _3109._m1[_19514]._m0.w), 0.0, 1.0);
                            if (_6636 <= 0.0)
                            {
                                _20028 = _19526;
                                _20027 = _19523;
                                break;
                            }
                            float3 _6650 = fast::normalize(_353._m2 * float4(_6627, 0.0)).xyz;
                            bool _6661 = _1054._m13 != 0;
                            float _6665 = dot(_6650, _19510);
                            float _19843;
                            if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _6661)
                            {
                                _19843 = abs(_6665);
                            }
                            else
                            {
                                _19843 = fast::max(0.0, _6665);
                            }
                            if ((_6636 * _19843) <= 0.0)
                            {
                                _20028 = _19526;
                                _20027 = _19523;
                                break;
                            }
                            float3 _6757 = (_3109._m1[_19514]._m1.xyz * _3109._m1[_19514]._m1.w) * _353._m13;
                            float3 _6770 = powr(fast::max(mix(float3(dot(_6757, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6757, float3(_353._m14)) * _6636, float3(0.0)), float3(2.2000000476837158203125));
                            float _19901;
                            do
                            {
                                if (_3109._m1[_19514]._m2.x < 0.0)
                                {
                                    _19901 = 1.0;
                                    break;
                                }
                                float2 _6833 = float2(int2(_2194.get_width(), _2194.get_height()));
                                float2 _6840 = _3109._m1[_19514]._m2 / _6833;
                                float3 _6850 = _3983._m0 - _3109._m1[_19514]._m0.xyz;
                                float _6862 = ((_3109._m1[_19514]._m0.w * 3.0) * (length(_6850) / _3109._m1[_19514]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6884 = (_3983._m0 + ((_3983._m1 * _6862) * (1.0 - fast::max(dot(_3983._m1, fast::normalize(-_6850)), 0.0)))) - _3109._m1[_19514]._m0.xyz;
                                float _6890 = length(_6884) / _3109._m1[_19514]._m0.w;
                                float3 _7021 = abs(_6884);
                                float _7023 = _7021.x;
                                float _7025 = _7021.y;
                                bool _7026 = _7023 >= _7025;
                                bool _7034;
                                if (_7026)
                                {
                                    _7034 = _7023 >= _7021.z;
                                }
                                else
                                {
                                    _7034 = _7026;
                                }
                                int _19846;
                                if (_7034)
                                {
                                    _19846 = (_6884.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7060 = _7025 >= _7023;
                                    bool _7068;
                                    if (_7060)
                                    {
                                        _7068 = _7025 >= _7021.z;
                                    }
                                    else
                                    {
                                        _7068 = _7060;
                                    }
                                    int _19848;
                                    if (_7068)
                                    {
                                        _19848 = (_6884.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19848 = (_6884.z > 0.0) ? 4 : 5;
                                    }
                                    _19846 = _19848;
                                }
                                float3 _19851;
                                float3 _19856;
                                if (_19846 == 0)
                                {
                                    _19856 = float3(0.0, -1.0, 0.0);
                                    _19851 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19852;
                                    float3 _19857;
                                    if (_19846 == 1)
                                    {
                                        _19857 = float3(0.0, -1.0, 0.0);
                                        _19852 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19853;
                                        float3 _19858;
                                        if (_19846 == 2)
                                        {
                                            _19858 = float3(0.0, 0.0, 1.0);
                                            _19853 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7132 = _19846 == 3;
                                            float3 _19854;
                                            if (_7132)
                                            {
                                                _19854 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19854 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19846 == 4));
                                            }
                                            _19858 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7132));
                                            _19853 = _19854;
                                        }
                                        _19857 = _19858;
                                        _19852 = _19853;
                                    }
                                    _19856 = _19857;
                                    _19851 = _19852;
                                }
                                float2 _6902 = float2(0.5) / _6833;
                                float2 _6905 = _6840 + _6902;
                                float2 _6911 = (_6840 + float2(0.03125)) - _6902;
                                float _6918 = _6636 * fast::clamp(1.0 - (_3993 * 0.00048828125), 0.0, 1.0);
                                int _19861;
                                if (_6918 > 0.300000011920928955078125)
                                {
                                    _19861 = 1;
                                }
                                else
                                {
                                    _19861 = (_6918 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6931 = max(1, (_353._m18 / _19861));
                                float _19863;
                                _19863 = 0.0;
                                float _7005;
                                for (int _19862 = 0; _19862 < _6931; _19863 = _7005, _19862++)
                                {
                                    float3 _6977 = _6884 + (((_19851 * ((_5032 * _2461[_19862].x) - (_5030 * _2461[_19862].y))) - (_19856 * ((_5030 * _2461[_19862].x) + (_5032 * _2461[_19862].y)))) * _6862);
                                    float3 _7149 = abs(_6977);
                                    float _7151 = _7149.x;
                                    float _7153 = _7149.y;
                                    bool _7154 = _7151 >= _7153;
                                    bool _7162;
                                    if (_7154)
                                    {
                                        _7162 = _7151 >= _7149.z;
                                    }
                                    else
                                    {
                                        _7162 = _7154;
                                    }
                                    float _19864;
                                    float _19869;
                                    float _19874;
                                    int _19879;
                                    if (_7162)
                                    {
                                        bool _7168 = _6977.x > 0.0;
                                        float _19865;
                                        if (_7168)
                                        {
                                            _19865 = -_6977.z;
                                        }
                                        else
                                        {
                                            _19865 = _6977.z;
                                        }
                                        _19879 = _7168 ? 0 : 1;
                                        _19874 = _7151;
                                        _19869 = -_6977.y;
                                        _19864 = _19865;
                                    }
                                    else
                                    {
                                        bool _7188 = _7153 >= _7151;
                                        bool _7196;
                                        if (_7188)
                                        {
                                            _7196 = _7153 >= _7149.z;
                                        }
                                        else
                                        {
                                            _7196 = _7188;
                                        }
                                        float _19866;
                                        float _19871;
                                        float _19876;
                                        int _19881;
                                        if (_7196)
                                        {
                                            bool _7202 = _6977.y > 0.0;
                                            float _19872;
                                            if (_7202)
                                            {
                                                _19872 = _6977.z;
                                            }
                                            else
                                            {
                                                _19872 = -_6977.z;
                                            }
                                            _19881 = _7202 ? 2 : 3;
                                            _19876 = _7153;
                                            _19871 = _19872;
                                            _19866 = _6977.x;
                                        }
                                        else
                                        {
                                            bool _7220 = _6977.z > 0.0;
                                            float _19868;
                                            if (_7220)
                                            {
                                                _19868 = _6977.x;
                                            }
                                            else
                                            {
                                                _19868 = -_6977.x;
                                            }
                                            _19881 = _7220 ? 4 : 5;
                                            _19876 = _7149.z;
                                            _19871 = -_6977.y;
                                            _19866 = _19868;
                                        }
                                        _19879 = _19881;
                                        _19874 = _19876;
                                        _19869 = _19871;
                                        _19864 = _19866;
                                    }
                                    float2 _7245 = (float2(_19864, _19869) / float2(2.0 * _19874)) + float2(0.5);
                                    _7245.y = 1.0 - _7245.y;
                                    float3 _7001 = float3(fast::clamp(_6840 + (_7245 * float2(0.03125)), _6905, _6911), _6890);
                                    float _19884;
                                    do
                                    {
                                        if (_19879 == 0)
                                        {
                                            _19884 = _2194.sample_compare(_2194Smplr, _7001.xy, _6890);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19879 == 1)
                                            {
                                                _19884 = _2205.sample_compare(_2205Smplr, _7001.xy, _6890);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19879 == 2)
                                                {
                                                    _19884 = _2216.sample_compare(_2216Smplr, _7001.xy, _6890);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19879 == 3)
                                                    {
                                                        _19884 = _2227.sample_compare(_2227Smplr, _7001.xy, _6890);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19879 == 4)
                                                        {
                                                            _19884 = _2238.sample_compare(_2238Smplr, _7001.xy, _6890);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19884 = _2245.sample_compare(_2245Smplr, _7001.xy, _6890);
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
                                    _7005 = _19863 + _19884;
                                }
                                _19901 = _19863 / float(_6931);
                                break;
                            } while(false);
                            if (_19901 <= 0.0)
                            {
                                _20028 = _19526;
                                _20027 = _19523;
                                break;
                            }
                            bool _6698 = !_6661;
                            bool _6704;
                            if (_6698)
                            {
                                _6704 = _353._m19 != 0;
                            }
                            else
                            {
                                _6704 = _6698;
                            }
                            float _20014;
                            if (_6704)
                            {
                                float _19981;
                                do
                                {
                                    float3 _7339 = fast::normalize(float3(dot(_6650, _3983._m4), dot(_6650, _3983._m5), dot(_6650, _3983._m3)));
                                    float2 _7352 = ((_7339.xy / float2(fast::max(_7339.z, 0.100000001490116119384765625))) * _4639) * _4639;
                                    float _7358 = length(_7352) / exp2(_4000.y);
                                    float _7460 = fast::clamp((_7358 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7460 <= 0.0)
                                    {
                                        _19981 = 1.0;
                                        break;
                                    }
                                    float3 _7467 = float3(_18376, 1.0);
                                    float4 _7469 = _1030.sample(_1030Smplr, _7467.xy, uint(rint(_7467.z)), level(_4000.y));
                                    float _7470 = _7469.w;
                                    float _7371 = 1.0 - _7470;
                                    float _7374 = _7460 * _7371;
                                    float _7391 = fast::clamp(ceil(((_7358 * _7374) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                    float3 _7408 = float3((_7352 * _7374) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _7371) / float3(_7391);
                                    float _19976;
                                    float3 _19979;
                                    _19979 = float3(_18376, _7470);
                                    _19976 = 0.0;
                                    int _19975 = 0;
                                    for (;;)
                                    {
                                        bool _7420 = _19975 < int(_7391);
                                        bool _7426;
                                        if (_7420)
                                        {
                                            _7426 = (_19976 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7426 = _7420;
                                        }
                                        if (_7426)
                                        {
                                            float3 _7430 = _19979 + _7408;
                                            float3 _7477 = float3(_7430.xy, 1.0);
                                            _19979 = _7430;
                                            _19976 = fast::max(_19976, _1030.sample(_1030Smplr, _7477.xy, uint(rint(_7477.z)), level(_4000.y)).w - _7430.z);
                                            _19975++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19981 = fast::clamp(1.0 - (_19976 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6711 = _19901 * _19981;
                                if (_6711 <= 0.0)
                                {
                                    _20028 = _19526;
                                    _20027 = _19523;
                                    break;
                                }
                                _20014 = _6711;
                            }
                            else
                            {
                                _20014 = _19901;
                            }
                            float3 _7499 = fast::normalize(_6650 + _3988);
                            float _7504 = fast::max(0.0, dot(_7499, _3988));
                            float _7541 = 1.0 - fast::clamp(_7504, 0.0, 1.0);
                            float _7544 = _7541 * _7541;
                            _20028 = _19526 + ((_6770 * _19843) * _20014);
                            _20027 = _19523 + (((_6770 * _20014) * (_17711.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5144, fast::max(_5146, _5148)), 0.0, 1.0)) - _17711.xyz) * ((_7544 * _7544) * _7541)))) * (((((_19509.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_7499, _19510)), _19509.w)) / fast::max(_7504 * _7504, 0.0199999995529651641845703125)) * fast::max(0.0, _6665)));
                            break;
                        } while(false);
                        _20466 = _20028;
                        _20465 = _20027;
                    }
                    else
                    {
                        _20466 = _19526;
                        _20465 = _19523;
                    }
                }
                float3 _19577;
                do
                {
                    float4 _7660 = _1442.sample(_1442Smplr, _3983._m7);
                    float3 _7668 = ((_7660.xyz * 2.0) - float3(1.0)) * _353._m15;
                    float _7586 = length(_7668);
                    if (_7586 == 0.0)
                    {
                        _19577 = _19526;
                        break;
                    }
                    float _7612 = _7586 * ((dot(_3983._m3, fast::normalize(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz) * _7668)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7612 == 0.0)
                    {
                        _19577 = _19526;
                        break;
                    }
                    float3 _7628 = (_3983._m0 * 0.0500000007450580596923828125) + float3(float(_353._m11) * 0.0005000000237487256526947021484375);
                    float3 _7683 = floor(_7628);
                    float3 _7686 = _7628 - _7683;
                    float3 _7694 = (_7686 * _7686) * (float3(3.0) - (_7686 * 2.0));
                    float3 _7768 = fract(_7683 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7777 = _7768 + float3(dot(_7768, _7768.yxz + float3(19.1900005340576171875)));
                    float _7779 = _7777.x;
                    float _7781 = _7777.y;
                    float _7784 = _7777.z;
                    float3 _7811 = fract((_7683 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7820 = _7811 + float3(dot(_7811, _7811.yxz + float3(19.1900005340576171875)));
                    float _7822 = _7820.x;
                    float _7824 = _7820.y;
                    float _7827 = _7820.z;
                    float _7708 = _7694.x;
                    float3 _7854 = fract((_7683 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7863 = _7854 + float3(dot(_7854, _7854.yxz + float3(19.1900005340576171875)));
                    float _7865 = _7863.x;
                    float _7867 = _7863.y;
                    float _7870 = _7863.z;
                    float3 _7897 = fract((_7683 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7906 = _7897 + float3(dot(_7897, _7897.yxz + float3(19.1900005340576171875)));
                    float _7908 = _7906.x;
                    float _7910 = _7906.y;
                    float _7913 = _7906.z;
                    float _7726 = _7694.z;
                    float3 _7940 = fract((_7683 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7949 = _7940 + float3(dot(_7940, _7940.yxz + float3(19.1900005340576171875)));
                    float _7951 = _7949.x;
                    float _7953 = _7949.y;
                    float _7956 = _7949.z;
                    float3 _7983 = fract((_7683 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7992 = _7983 + float3(dot(_7983, _7983.yxz + float3(19.1900005340576171875)));
                    float _7994 = _7992.x;
                    float _7996 = _7992.y;
                    float _7999 = _7992.z;
                    float3 _8026 = fract((_7683 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8035 = _8026 + float3(dot(_8026, _8026.yxz + float3(19.1900005340576171875)));
                    float _8037 = _8035.x;
                    float _8039 = _8035.y;
                    float _8042 = _8035.z;
                    float3 _8069 = fract((_7683 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8078 = _8069 + float3(dot(_8069, _8069.yxz + float3(19.1900005340576171875)));
                    float _8080 = _8078.x;
                    float _8082 = _8078.y;
                    float _8085 = _8078.z;
                    float _7763 = mix(mix(mix(dot(_7686, float3(-1.0) + (fract(float3((_7779 + _7781) * _7784, (_7779 + _7784) * _7781, (_7781 + _7784) * _7779)) * 2.0)), dot(_7686 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7822 + _7824) * _7827, (_7822 + _7827) * _7824, (_7824 + _7827) * _7822)) * 2.0)), _7708), mix(dot(_7686 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7865 + _7867) * _7870, (_7865 + _7870) * _7867, (_7867 + _7870) * _7865)) * 2.0)), dot(_7686 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7908 + _7910) * _7913, (_7908 + _7913) * _7910, (_7910 + _7913) * _7908)) * 2.0)), _7708), _7726), mix(mix(dot(_7686 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7951 + _7953) * _7956, (_7951 + _7956) * _7953, (_7953 + _7956) * _7951)) * 2.0)), dot(_7686 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7994 + _7996) * _7999, (_7994 + _7999) * _7996, (_7996 + _7999) * _7994)) * 2.0)), _7708), mix(dot(_7686 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8037 + _8039) * _8042, (_8037 + _8042) * _8039, (_8039 + _8042) * _8037)) * 2.0)), dot(_7686 - float3(1.0), float3(-1.0) + (fract(float3((_8080 + _8082) * _8085, (_8080 + _8085) * _8082, (_8082 + _8085) * _8080)) * 2.0)), _7708), _7726), _7694.y);
                    _19577 = _19526 + fast::max(float3(0.0), ((_5468 + _19526) * _7612) * fast::clamp(powr(1.019999980926513671875 - abs(_7763), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8135 = (_1054._m7 & 112) != int(0u);
                bool _8139 = (_1054._m7 & 8) != int(0u);
                bool _8142 = _1054._m13 != 0;
                float _8280 = 1.0 - fast::clamp(_5016 * 0.001953125, 0.0, 1.0);
                float3 _19579;
                float3 _19580;
                _19580 = _19577;
                _19579 = _19523;
                float3 _20479;
                float3 _20480;
                float _20635;
                float _19718;
                for (int _19578 = 0; _19578 < _353._m27; _19718 = _20635, _19580 = _20480, _19579 = _20479, _19578++)
                {
                    float3 _8164 = fast::normalize(_353._m2 * float4(_353._m29[_19578]._m0.xyz, 0.0)).xyz;
                    float _8168 = dot(_8164, _19510);
                    float _19686;
                    if ((_8135 || _8139) || _8142)
                    {
                        _19686 = abs(_8168);
                    }
                    else
                    {
                        _19686 = fast::max(0.0, _8168);
                    }
                    if (_19686 <= 0.0)
                    {
                        _20635 = _19718;
                        _20480 = _19580;
                        _20479 = _19579;
                        continue;
                    }
                    float _19735;
                    if (_353._m29[_19578]._m5 > 0.0)
                    {
                        float _8324 = mix(1.0, _1636.sample(_1636Smplr, (((_3983._m0.xy + (_353._m41.xy * (_353._m41.z - _3983._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19578]._m5 * fast::clamp(1.0 - ((_3983._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                        if (_8324 <= 0.0)
                        {
                            _20635 = _19718;
                            _20480 = _19580;
                            _20479 = _19579;
                            continue;
                        }
                        _19735 = _8324;
                    }
                    else
                    {
                        _19735 = 1.0;
                    }
                    float _19713;
                    do
                    {
                        if (_353._m29[_19578]._m3 == 0)
                        {
                            _19713 = 1.0;
                            break;
                        }
                        float2 _8376 = float2(1.0) / float2(int3(_1752.get_width(), _1752.get_height(), _1752.get_array_size()).xy);
                        bool _19705;
                        float _19714;
                        int _19689 = 0;
                        for (;;)
                        {
                            if (_19689 < _353._m29[_19578]._m3)
                            {
                                int _8459 = _19689 / 4;
                                int _8461 = spvSMod(_19689, 4);
                                float4 _8477 = _353._m29[_19578]._m7[_19689] * float4(_3983._m0 + (_5414 * _353._m29[_19578]._m2[_8459][_8461]), 1.0);
                                float _8480 = _8477.x * 0.5;
                                float _8481 = _8480 + 0.5;
                                float _8484 = _8477.y * 0.5;
                                float _8485 = 0.5 - _8484;
                                float _8487 = _8477.z;
                                float3 _8488 = float3(_8481, _8485, _8487);
                                float _8504 = _8376.x * 2.0;
                                float _8505 = fast::min(fast::min(_8481, _8485), fast::min(0.5 - _8480, _8484 + 0.5)) - _8504;
                                if ((isunordered(_8505, 0.0) || _8505 < 0.0))
                                {
                                    _19689++;
                                    continue;
                                }
                                float _8553 = float(_353._m29[_19578]._m4 + _19689);
                                int _19690;
                                float _19691;
                                _19691 = 0.0;
                                _19690 = -1;
                                float _19712;
                                for (; _19690 <= 1; _19691 = _19712, _19690++)
                                {
                                    _19712 = _19691;
                                    for (int _19710 = -1; _19710 <= 1; )
                                    {
                                        float4 _8580 = float4(_8488.xy + (float2(float(_19690), float(_19710)) * _8376), _8553, _8487);
                                        _19712 += _1752.sample_compare(_1752Smplr, _8580.xy, uint(rint(_8580.z)), _8487);
                                        _19710++;
                                        continue;
                                    }
                                }
                                float _8594 = _19691 * 0.111111111938953399658203125;
                                int _8525 = _19689 + 1;
                                bool _8531 = _353._m29[_19578]._m6 > 0.0;
                                float _19692;
                                if ((_8525 == _353._m29[_19578]._m3) && _8531)
                                {
                                    _19692 = mix(1.0, _8594, fast::clamp(_8505 / _353._m29[_19578]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19692 = _8594;
                                }
                                float _8401 = _8505 * 10.0;
                                bool _8403 = _8401 < 1.0;
                                bool _8410;
                                if (_8403)
                                {
                                    _8410 = _8525 < _353._m29[_19578]._m3;
                                }
                                else
                                {
                                    _8410 = _8403;
                                }
                                float _19702;
                                if (_8410)
                                {
                                    float4 _8619 = _353._m29[_19578]._m7[_8525] * float4(_3983._m0 + (_5414 * _353._m29[_19578]._m2[_8525 / 4][spvSMod(_8525, 4)]), 1.0);
                                    float _8622 = _8619.x * 0.5;
                                    float _8623 = _8622 + 0.5;
                                    float _8626 = _8619.y * 0.5;
                                    float _8627 = 0.5 - _8626;
                                    float _8629 = _8619.z;
                                    float3 _8630 = float3(_8623, _8627, _8629);
                                    float _8647 = fast::min(fast::min(_8623, _8627), fast::min(0.5 - _8622, _8626 + 0.5)) - _8504;
                                    float _19703;
                                    if (_8647 >= 0.0)
                                    {
                                        float _8695 = float(_353._m29[_19578]._m4 + _8525);
                                        int _19697;
                                        float _19698;
                                        _19698 = 0.0;
                                        _19697 = -1;
                                        float _19709;
                                        for (; _19697 <= 1; _19698 = _19709, _19697++)
                                        {
                                            _19709 = _19698;
                                            for (int _19707 = -1; _19707 <= 1; )
                                            {
                                                float4 _8722 = float4(_8630.xy + (float2(float(_19697), float(_19707)) * _8376), _8695, _8629);
                                                _19709 += _1752.sample_compare(_1752Smplr, _8722.xy, uint(rint(_8722.z)), _8629);
                                                _19707++;
                                                continue;
                                            }
                                        }
                                        float _8736 = _19698 * 0.111111111938953399658203125;
                                        float _19699;
                                        if (((_19689 + 2) == _353._m29[_19578]._m3) && _8531)
                                        {
                                            _19699 = mix(1.0, _8736, fast::clamp(_8647 / _353._m29[_19578]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19699 = _8736;
                                        }
                                        _19703 = mix(_19699, _19692, _8401);
                                    }
                                    else
                                    {
                                        float _19704;
                                        if (_8531)
                                        {
                                            _19704 = mix(1.0, _19692, _8401);
                                        }
                                        else
                                        {
                                            _19704 = _19692;
                                        }
                                        _19703 = _19704;
                                    }
                                    _19702 = _19703;
                                }
                                else
                                {
                                    _19702 = _19692;
                                }
                                _19714 = _19702;
                                _19705 = true;
                                break;
                            }
                            else
                            {
                                _19714 = _19718;
                                _19705 = false;
                                break;
                            }
                        }
                        if (_19705)
                        {
                            _19713 = _19714;
                            break;
                        }
                        _19713 = 1.0;
                        break;
                    } while(false);
                    float _8210 = _19735 * _19713;
                    if (_8210 <= 0.0)
                    {
                        _20635 = _19713;
                        _20480 = _19580;
                        _20479 = _19579;
                        continue;
                    }
                    bool _8216 = !_8142;
                    bool _8222;
                    if (_8216)
                    {
                        _8222 = _353._m19 != 0;
                    }
                    else
                    {
                        _8222 = _8216;
                    }
                    bool _8228;
                    if (_8222)
                    {
                        _8228 = _4639 != 0.0;
                    }
                    else
                    {
                        _8228 = _8222;
                    }
                    float _19833;
                    if (_8228 && (_8280 > 0.0))
                    {
                        float _19788;
                        do
                        {
                            float3 _8774 = fast::normalize(float3(dot(_8164, _3983._m4), dot(_8164, _3983._m5), dot(_8164, _3983._m3)));
                            float2 _8787 = ((_8774.xy / float2(fast::max(_8774.z, 0.100000001490116119384765625))) * _4639) * _4639;
                            float _8793 = length(_8787) / exp2(_4000.y);
                            float _8895 = fast::clamp((_8793 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8895 <= 0.0)
                            {
                                _19788 = 1.0;
                                break;
                            }
                            float3 _8902 = float3(_18376, 1.0);
                            float4 _8904 = _1030.sample(_1030Smplr, _8902.xy, uint(rint(_8902.z)), level(_4000.y));
                            float _8905 = _8904.w;
                            float _8806 = 1.0 - _8905;
                            float _8809 = _8895 * _8806;
                            float _8826 = fast::clamp(ceil(((_8793 * _8809) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                            float3 _8843 = float3((_8787 * _8809) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _8806) / float3(_8826);
                            float _19783;
                            float3 _19786;
                            _19786 = float3(_18376, _8905);
                            _19783 = 0.0;
                            int _19782 = 0;
                            for (;;)
                            {
                                bool _8855 = _19782 < int(_8826);
                                bool _8861;
                                if (_8855)
                                {
                                    _8861 = (_19783 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8861 = _8855;
                                }
                                if (_8861)
                                {
                                    float3 _8865 = _19786 + _8843;
                                    float3 _8912 = float3(_8865.xy, 1.0);
                                    _19786 = _8865;
                                    _19783 = fast::max(_19783, _1030.sample(_1030Smplr, _8912.xy, uint(rint(_8912.z)), level(_4000.y)).w - _8865.z);
                                    _19782++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _19788 = fast::clamp(1.0 - (_19783 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8240 = _8210 * mix(1.0, _19788, _8280);
                        if (_8240 <= 0.0)
                        {
                            _20635 = _19713;
                            _20480 = _19580;
                            _20479 = _19579;
                            continue;
                        }
                        _19833 = _8240;
                    }
                    else
                    {
                        _19833 = _8210;
                    }
                    float3 _8935 = (_353._m29[_19578]._m1.xyz * _353._m29[_19578]._m1.w) * _353._m13;
                    float3 _8948 = powr(fast::max(mix(float3(dot(_8935, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8935, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _8967 = fast::normalize(_8164 + _3988);
                    float _8972 = fast::max(0.0, dot(_8967, _3988));
                    float _9009 = 1.0 - fast::clamp(_8972, 0.0, 1.0);
                    float _9012 = _9009 * _9009;
                    _20635 = _19713;
                    _20480 = _19580 + ((_8948 * _19686) * _19833);
                    _20479 = _19579 + (((_8948 * _19833) * (_17711.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5144, fast::max(_5146, _5148)), 0.0, 1.0)) - _17711.xyz) * ((_9012 * _9012) * _9009)))) * (((((_19509.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_8967, _19510)), _19509.w)) / fast::max(_8972 * _8972, 0.0199999995529651641845703125)) * fast::max(0.0, _8168)));
                }
                _19606 = _19510;
                _19602 = _17711;
                _19587 = _19579;
                _19582 = _19580;
                _19581 = _5468;
            }
            else
            {
                _19606 = _18328;
                _19602 = _18338;
                _19587 = float3(0.0);
                _19582 = float3(0.0);
                _19581 = float3(0.0);
            }
            float3 _19596;
            float3 _19597;
            float3 _19598;
            if (_5018 > 0.0)
            {
                float3 _5056 = float3(_5018);
                bool _9060;
                if (_3922)
                {
                    _9060 = (_1054._m7 & 120) == 0;
                }
                else
                {
                    _9060 = _3922;
                }
                float3 _9063 = fast::normalize(_3983._m1);
                float3 _19584;
                _19584 = float3(0.0);
                float3 _20481;
                for (int _19583 = 0; _19583 < _353._m27; _19584 = _20481, _19583++)
                {
                    float _9076 = dot(_353._m29[_19583]._m0.xyz, _9063);
                    float _19664;
                    if (_9060)
                    {
                        _19664 = fast::max(0.0, _9076);
                    }
                    else
                    {
                        _19664 = abs(_9076);
                    }
                    if (_19664 <= 0.0)
                    {
                        _20481 = _19584;
                        continue;
                    }
                    float _19666;
                    if (_353._m29[_19583]._m5 > 0.0)
                    {
                        _19666 = mix(1.0, _1636.sample(_1636Smplr, (((_3983._m0.xy + (_353._m41.xy * (_353._m41.z - _3983._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19583]._m5 * fast::clamp(1.0 - ((_3983._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19666 = 1.0;
                    }
                    float _19679;
                    if (_19666 > 0.0)
                    {
                        float _19669;
                        do
                        {
                            int _9192 = _353._m29[_19583]._m3 - 1;
                            if (_9192 < 0)
                            {
                                _19669 = 1.0;
                                break;
                            }
                            float4 _9273 = _353._m29[_19583]._m7[_9192] * float4(_3983._m0 + (_9063 * _353._m29[_19583]._m2[_9192 / 4][spvSMod(_9192, 4)]), 1.0);
                            float _9276 = _9273.x * 0.5;
                            float _9277 = _9276 + 0.5;
                            float _9280 = _9273.y * 0.5;
                            float _9281 = 0.5 - _9280;
                            float _9283 = _9273.z;
                            float _9301 = fast::min(fast::min(_9277, _9281), fast::min(0.5 - _9276, _9280 + 0.5)) - ((float2(1.0) / float2(int3(_1752.get_width(), _1752.get_height(), _1752.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9301, 0.0) || _9301 < 0.0))
                            {
                                _19669 = 1.0;
                                break;
                            }
                            float4 _9228 = float4(_9277, _9281, float(_353._m29[_19583]._m4 + _9192), _9283);
                            float _9230 = _1752.sample_compare(_1752Smplr, _9228.xy, uint(rint(_9228.z)), _9283);
                            float _19668;
                            if (_353._m29[_19583]._m6 > 0.0)
                            {
                                _19668 = mix(1.0, _9230, fast::clamp(_9301 / _353._m29[_19583]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19668 = _9230;
                            }
                            _19669 = _19668;
                            break;
                        } while(false);
                        _19679 = _19666 * _19669;
                    }
                    else
                    {
                        _19679 = _19666;
                    }
                    float3 _9323 = (_353._m29[_19583]._m1.xyz * _353._m29[_19583]._m1.w) * _353._m13;
                    _20481 = _19584 + ((powr(fast::max(mix(float3(dot(_9323, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9323, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19664) * _19679);
                }
                _19598 = mix(_19581, _3983._m9, _5056);
                _19597 = mix(_19582, _3983._m10 + _19584, _5056);
                _19596 = _19587 * (1.0 - _5018);
            }
            else
            {
                _19598 = _19581;
                _19597 = _19582;
                _19596 = _19587;
            }
            float4 _4058 = out.m_3917;
            float3 _9357 = powr(fast::max((powr(fast::max(_4058.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19598 + _19597)) + _19596, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3917.x = _9357.x;
            out.m_3917.y = _9357.y;
            out.m_3917.z = _9357.z;
            if ((_1054._m7 & 65536) != int(0u))
            {
                float4 _9362 = _1457.sample(_1457Smplr, _3983._m7);
                float3 _19649;
                do
                {
                    float _9391 = 1.0 - _5018;
                    if (_9391 <= 0.0)
                    {
                        _19649 = out.m_3917.xyz;
                        break;
                    }
                    float3 _9402 = float3(_18376, 2.0);
                    float4 _9403 = _1030.sample(_1030Smplr, _9402.xy, uint(rint(_9402.z)));
                    float3x3 _9415 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz));
                    float3 _9422 = _9415 * reflect(-_3988, _19606);
                    float _9488 = _9422.z;
                    float _9514 = fast::max(dot(_9422, _353._m31.xyz), 0.0);
                    float _9518 = 1.0 - abs(_9488);
                    float _19646;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _19646 = 0.0;
                            break;
                        }
                        float3 _9573 = fast::normalize(_9422);
                        float _9575 = _9573.z;
                        float _19645;
                        if (_9575 > 0.0)
                        {
                            float3 _9639 = -(_9415 * _353._m2[3].xyz);
                            float _9579 = _9639.z;
                            _19645 = fast::clamp((fast::max(_353._m35 - _9579, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_9579, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_9575 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19645 = 1.0;
                        }
                        _19646 = ((_353._m6.w * _353._m34) * (1.0 - smoothstep(0.0, _353._m7.z, _9575))) * mix(_19645, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _19648;
                    _19648 = float3(0.0);
                    for (int _19647 = 0; _19647 < _353._m27; )
                    {
                        float3 _9703 = (_353._m29[_19647]._m1.xyz * _353._m29[_19647]._m1.w) * _353._m13;
                        _19648 += (powr(fast::max(mix(float3(dot(_9703, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9703, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_19647]._m0.z, 0.0));
                        _19647++;
                        continue;
                    }
                    float3 _9439 = mix(_19648 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_925.sample(_925Smplr, float3(-_9422.x, _9422.y, _9488), level(fast::clamp(7.0 - log2(_19602.w + 1.0), 0.0, 6.0))).xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_9514 * _9514) * _9514) * _9514) * _9518) * _9518) + (0.5 * powr(_9514, 64.0)))), _353._m6.xyz, float3(fast::max(_19646, _353._m6.w * _353._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9488)));
                    float _9724 = 1.0 - fast::clamp(dot(_19606, _3988), 0.0, 1.0);
                    float _9727 = _9724 * _9724;
                    _19649 = powr(fast::max(powr(fast::max(out.m_3917.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_19602.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_19602.x, fast::max(_19602.y, _19602.z)), 0.0, 1.0)) - _19602.xyz) * ((_9727 * _9727) * _9724))) * mix(float3(dot(_9439, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9439, float3(0.1500000059604644775390625))) * powr(_9403.w, 4.0)) * (1.0 - (_9362.x * _353._m16))) * _9391), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3917.x = _19649.x;
                out.m_3917.y = _19649.y;
                out.m_3917.z = _19649.z;
            }
            float _9768 = _353._m6.w * _353._m34;
            float3 _9842 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
            float3 _9843 = -_9842;
            float _9795 = _9843.z;
            float _9799 = fast::min(_9795, _3983._m0.z);
            float _9803 = fast::max(_9795, _3983._m0.z);
            float _9806 = _9803 - _9799;
            float _19655;
            if (_9806 > 1.0)
            {
                _19655 = ((fast::min(_9803, _353._m35) - fast::min(_9799, _353._m35)) + (_353._m37 * (exp((-fast::max(fast::max(_9799, _353._m35) - _353._m35, 0.0)) / _353._m37) - exp((-fast::max(fast::max(_9803, _353._m35) - _353._m35, 0.0)) / _353._m37)))) / _9806;
            }
            else
            {
                _19655 = exp((-fast::max((0.5 * (_9799 + _9803)) - _353._m35, 0.0)) / _353._m37);
            }
            float4 _4103 = out.m_3917;
            float3 _4110 = mix(_4103.xyz, _353._m6.xyz, float3(_9768 * smoothstep(_353._m7.x, fast::max(_353._m7.y, _353._m7.x + 1.0), _3993 * mix(_19655, 1.0, _353._m36))));
            out.m_3917.x = _4110.x;
            out.m_3917.y = _4110.y;
            out.m_3917.z = _4110.z;
            float _19660;
            do
            {
                if (_353._m6.w <= 0.0)
                {
                    _19660 = 0.0;
                    break;
                }
                float _19656;
                do
                {
                    if (_353._m28.y <= 0.0)
                    {
                        _19656 = 0.0;
                        break;
                    }
                    _19656 = smoothstep(_353._m28.x, fast::max(_353._m28.y, _353._m28.x + 1.0), distance(_9843, _3983._m0));
                    break;
                } while(false);
                float _19659;
                do
                {
                    if (_353._m7.w <= 0.0)
                    {
                        _19659 = 0.0;
                        break;
                    }
                    float _19658;
                    _19658 = 0.0;
                    for (int _19657 = 0; _19657 < 16; )
                    {
                        float2 _10010 = mix(_9843.xy, _3983._m0.xy, float2((float(_19657) + 0.5) * 0.0625));
                        float2 _10021 = fast::min(_10010 - _353._m8.xy, _353._m8.zw - _10010);
                        _19658 += (1.0 - smoothstep(0.0, _353._m7.w, fast::min(_10021.x, _10021.y)));
                        _19657++;
                        continue;
                    }
                    _19659 = 1.0 - exp(-(((_19658 * 0.375) * distance(_9843.xy, _3983._m0.xy)) / _353._m7.w));
                    break;
                } while(false);
                _19660 = _353._m6.w * fast::max(_19656, _19659);
                break;
            } while(false);
            if (_19660 > 0.0)
            {
                float4 _4126 = out.m_3917;
                float3 _10061 = fast::normalize(_3983._m0 + _9842);
                float4 _10095 = _925.sample(_925Smplr, float3(-_10061.x, _10061.yz));
                float _10118 = fast::max(dot(_10061, _353._m31.xyz), 0.0);
                float _10122 = 1.0 - abs(_10061.z);
                float _19662;
                do
                {
                    if (_353._m7.z <= 0.0)
                    {
                        _19662 = 0.0;
                        break;
                    }
                    float3 _10177 = fast::normalize(_10061);
                    float _10179 = _10177.z;
                    float _19661;
                    if (_10179 > 0.0)
                    {
                        _19661 = fast::clamp((fast::max(_353._m35 - _9795, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_9795, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_10179 * _353._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19661 = 1.0;
                    }
                    _19662 = (_9768 * (1.0 - smoothstep(0.0, _353._m7.z, _10179))) * mix(_19661, 1.0, _353._m36);
                    break;
                } while(false);
                float3 _4134 = mix(_4126.xyz, mix((_10095.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_10118 * _10118) * _10118) * _10118) * _10122) * _10122) + (0.5 * powr(_10118, 64.0)))), _353._m6.xyz, float3(fast::max(_19662, _353._m6.w * _353._m30.w))), float3(_19660));
                out.m_3917.x = _4134.x;
                out.m_3917.y = _4134.y;
                out.m_3917.z = _4134.z;
            }
        }
        else
        {
            bool _4147 = (_1054._m13 & 6291456) != 0;
            bool _4153;
            if (_4147)
            {
                _4153 = _3116._m2 >= 0;
            }
            else
            {
                _4153 = _4147;
            }
            bool _4161;
            if (_4153)
            {
                _4161 = _3116._m3 != 0;
            }
            else
            {
                _4161 = _4153;
            }
            float2 _18379;
            if (_4153)
            {
                _18379 = gl_FragCoord.xy / float2(_353._m0.zw);
            }
            else
            {
                _18379 = _18376;
            }
            float2 _18386;
            if (_4161)
            {
                float2 _17983 = _18379;
                _17983.x = 1.0 - _18379.x;
                _18386 = _17983;
            }
            else
            {
                _18386 = _18379;
            }
            bool _4193;
            if (_4153)
            {
                _4193 = (_1054._m13 & 16384) == 16384;
            }
            else
            {
                _4193 = _4153;
            }
            float2 _18387;
            if (_4193)
            {
                float3 _4199 = fast::normalize(_3983._m3);
                float3 _10264 = float3(_18376, 1.0);
                float4 _10265 = _1030.sample(_1030Smplr, _10264.xy, uint(rint(_10264.z)));
                float2 _4231 = (fast::normalize(float3x3(_3983._m4, _3983._m5, _4199) * (((_10265.xyz * 2.0) - float3(1.0)) * float3(_1054._m9, _1054._m9, 1.0))) - _4199).xy * _1054._m22;
                float _4234 = -_4231.y;
                float2 _17986 = _4231;
                _17986.y = _4234;
                float2 _18383;
                if (_4161)
                {
                    _18383 = float2(-_4231.x, _4234);
                }
                else
                {
                    _18383 = _17986;
                }
                _18387 = _18386 + _18383;
            }
            else
            {
                _18387 = _18386;
            }
            float2 _18392;
            if ((_1054._m13 & 32768) == 32768)
            {
                float4 _4277 = _4264.sample(_4264Smplr, (select(_18387, _3983._m6, bool2(_4153)) + float2((float(_353._m11) * _1054._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4283 = (_4277.xy - float2(0.5)) * _1054._m6.y;
                float2 _18393;
                if (_4153)
                {
                    float2 _4290 = dfdx(_3983._m6);
                    float2 _4294 = dfdy(_3983._m6);
                    float _4297 = _4290.x;
                    float _4299 = _4294.y;
                    float _4302 = _4294.x;
                    float _4304 = _4290.y;
                    float _4306 = (_4297 * _4299) - (_4302 * _4304);
                    float2 _18394;
                    if (abs(_4306) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4317 = _4283.x;
                        float _4322 = _4283.y;
                        float2 _4339 = float2((_4299 * _4317) - (_4302 * _4322), (_4297 * _4322) - (_4304 * _4317)) / float2(_4306);
                        float2 _18390;
                        if (_4161)
                        {
                            float2 _18004 = _4339;
                            _18004.x = -_4339.x;
                            _18390 = _18004;
                        }
                        else
                        {
                            _18390 = _4339;
                        }
                        _18394 = _18387 + (_18390 / float2(_353._m0.zw));
                    }
                    else
                    {
                        _18394 = _18387;
                    }
                    _18393 = _18394;
                }
                else
                {
                    _18393 = _18387 + _4283;
                }
                _18392 = _18393;
            }
            else
            {
                _18392 = _18387;
            }
            float4 _18398;
            if (_4153)
            {
                float3 _4369 = float3(_18392, float(_3116._m2));
                _18398 = float4(_3964.sample(_3964Smplr, _4369.xy, uint(rint(_4369.z))).xyz, 1.0);
            }
            else
            {
                float4 _18399;
                if ((_1054._m13 & 33554432) == 33554432)
                {
                    float3 _10335 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
                    float3 _10336 = -_10335;
                    float3 _10291 = fast::normalize(_3983._m0 + _10335);
                    float3 _10296 = faceforward(fast::normalize(_3983._m1), _10291, _3983._m1);
                    float _10301 = fast::clamp(1.0 + dot(_10296, _10291), 0.0, 1.0);
                    float3 _10304 = reflect(_10291, _10296);
                    float4 _10352 = _925.sample(_925Smplr, float3(-_10304.x, _10304.yz));
                    float _10375 = fast::max(dot(_10304, _353._m31.xyz), 0.0);
                    float _10379 = 1.0 - abs(_10304.z);
                    float _18397;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _18397 = 0.0;
                            break;
                        }
                        float3 _10434 = fast::normalize(_10304);
                        float _10436 = _10434.z;
                        float _18396;
                        if (_10436 > 0.0)
                        {
                            float _10440 = _10336.z;
                            _18396 = fast::clamp((fast::max(_353._m35 - _10440, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_10440, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_10436 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18396 = 1.0;
                        }
                        _18397 = ((_353._m6.w * _353._m34) * (1.0 - smoothstep(0.0, _353._m7.z, _10436))) * mix(_18396, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _10363 = mix((_10352.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_10375 * _10375) * _10375) * _10375) * _10379) * _10379) + (0.5 * powr(_10375, 64.0)))), _353._m6.xyz, float3(fast::max(_18397, _353._m6.w * _353._m30.w)));
                    _18399 = float4(_10363, mix(0.07999999821186065673828125, 1.0, (((_10301 * _10301) * _10301) * _10301) * _10301));
                }
                else
                {
                    float4 _18395;
                    do
                    {
                        if ((_1054._m13 & 2048) == 2048)
                        {
                            _18395 = mix(_1178.sample(_1178Smplr, _18392), _1182.sample(_1182Smplr, _18392), float4(_1054._m20));
                            break;
                        }
                        _18395 = _1178.sample(_1178Smplr, _18392);
                        break;
                    } while(false);
                    _18399 = _18395;
                }
                _18398 = _18399;
            }
            float4 _4402 = _18398 * _3983._m8;
            float4 _18402;
            if (_353._m26 == 2)
            {
                float3 _18400;
                do
                {
                    int3 _10598 = clamp(int3(floor(((_3983._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _10625 = (((((_10598.z * int(_353._m5._m3.y)) + _10598.y) * int(_353._m5._m3.x)) + _10598.x) * 2) + 1;
                    if (_1368._m0[_10625] < 3)
                    {
                        _18400 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1368._m0[_10625] < 6)
                        {
                            _18400 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1368._m0[_10625] < 9)
                            {
                                _18400 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18400 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10547 = _18400 * (0.5 + dot(_4402.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18016 = _4402;
                _18016.x = _10547.x;
                _18016.y = _10547.y;
                _18016.z = _10547.z;
                _18402 = _18016;
            }
            else
            {
                _18402 = _4402;
            }
            out.m_3917 = _18402;
            if ((_1054._m13 & 65536) == 65536)
            {
                float _10644 = _3993 - _353._m17;
                float _10646 = fast::clamp(_10644 * 0.0078125, 0.0, 1.0);
                float3 _18755;
                float3 _18756;
                float3 _18761;
                if (_10646 < 1.0)
                {
                    float4 _18683;
                    float3 _18684;
                    if ((_1054._m13 & 131072) == 131072)
                    {
                        float _10723 = powr(1.0 + _1054._m10, 4.0);
                        _18684 = fast::normalize(_3983._m3);
                        _18683 = float4(_18402.xyz * powr(8.0 / (_10723 + 2.0), 0.4545454680919647216796875), _10723);
                    }
                    else
                    {
                        float3 _10785 = float3(_18376, 1.0);
                        float3 _10796 = float3(_1054._m9, _1054._m9, 1.0);
                        float3 _10819 = float3(_18376, 2.0);
                        float4 _10820 = _1030.sample(_1030Smplr, _10819.xy, uint(rint(_10819.z)));
                        float2 _10841;
                        _10841.x = _1030.calculate_clamped_lod(_1030Smplr, _18376);
                        _10841.y = _1030.calculate_unclamped_lod(_1030Smplr, _18376);
                        float _10863 = powr(1.0 + (_1054._m10 * _10820.w), 4.0);
                        _18684 = fast::normalize(float3x3(_3983._m4, _3983._m5, _3983._m3) * (((_1030.sample(_1030Smplr, _10785.xy, uint(rint(_10785.z))).xyz * 2.0) - float3(1.0)) * _10796));
                        _18683 = float4(_10820.xyz, _10863 * fast::min(1.0 / (1.0 + (_10863 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _10785.xy, uint(rint(_10785.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10796), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10863 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _10785.xy, uint(rint(_10785.z)), level(fast::max(1.0, _10841.x))).xyz * 2.0) - float3(1.0)) * _10796), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10919 = powr(fast::max(_18683.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _10772 = _10919.x;
                    float4 _18023;
                    _18023.x = _10772;
                    float _10774 = _10919.y;
                    _18023.y = _10774;
                    float _10776 = _10919.z;
                    _18023.z = _10776;
                    float _10927 = fract(sin(dot(_3983._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10658 = sin(_10927);
                    float _10660 = cos(_10927);
                    float3 _11042 = fast::normalize(_3983._m1);
                    float _11063 = 0.5 * _11042.z;
                    float4 _11101 = _1457.sample(_1457Smplr, _3983._m7);
                    float4 _11108 = _1457.sample(_1457Smplr, _3983._m7);
                    float _11073 = fast::max(0.25, _11101.y) * (1.0 - (_11108.x * _353._m16));
                    float3 _18686;
                    _18686 = float3(0.0);
                    for (int _18685 = 0; _18685 < _353._m27; )
                    {
                        float3 _11161 = (_353._m29[_18685]._m1.xyz * _353._m29[_18685]._m1.w) * _353._m13;
                        _18686 += (powr(fast::max(mix(float3(dot(_11161, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11161, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_18685]._m0.z, 0.0));
                        _18685++;
                        continue;
                    }
                    float3 _11096 = (powr(fast::max((powr(float3(2.0) + _925.sample(_925Smplr, _11042, level(6.0)).xyz, float3(2.0)) * float3(_353._m12)) * _11073, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _11063)) + (((_18686 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_11073), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _11063));
                    float3 _18698;
                    float3 _18701;
                    if (_353._m23 == 0)
                    {
                        int3 _11202 = clamp(int3(floor(((_3983._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                        int _11223 = ((((_11202.z * int(_353._m5._m3.y)) + _11202.y) * int(_353._m5._m3.x)) + _11202.x) * 2;
                        int _11229 = _11223 + 1;
                        float3 _18699;
                        float3 _18702;
                        _18702 = float3(0.0);
                        _18699 = float3(0.0);
                        float3 _19444;
                        float3 _19445;
                        for (int _18687 = 0; _18687 < _1368._m0[_11229]; _18702 = _19445, _18699 = _19444, _18687++)
                        {
                            int _10972 = _1368._m0[_11223] + _18687;
                            do
                            {
                                float3 _11269 = _3079._m1[_1385._m0[_10972]]._m0.xyz - _3983._m0;
                                float _11278 = fast::clamp(1.0 - (length(_11269) / _3079._m1[_1385._m0[_10972]]._m0.w), 0.0, 1.0);
                                if (_11278 <= 0.0)
                                {
                                    _19445 = _18702;
                                    _19444 = _18699;
                                    break;
                                }
                                float3 _11292 = fast::normalize(_353._m2 * float4(_11269, 0.0)).xyz;
                                bool _11303 = _1054._m13 != 0;
                                float _11307 = dot(_11292, _18684);
                                float _19260;
                                if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _11303)
                                {
                                    _19260 = abs(_11307);
                                }
                                else
                                {
                                    _19260 = fast::max(0.0, _11307);
                                }
                                if ((_11278 * _19260) <= 0.0)
                                {
                                    _19445 = _18702;
                                    _19444 = _18699;
                                    break;
                                }
                                float3 _11399 = (_3079._m1[_1385._m0[_10972]]._m1.xyz * _3079._m1[_1385._m0[_10972]]._m1.w) * _353._m13;
                                float3 _11412 = powr(fast::max(mix(float3(dot(_11399, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11399, float3(_353._m14)) * _11278, float3(0.0)), float3(2.2000000476837158203125));
                                float _19318;
                                do
                                {
                                    if (_3079._m1[_1385._m0[_10972]]._m2.x < 0.0)
                                    {
                                        _19318 = 1.0;
                                        break;
                                    }
                                    float2 _11475 = float2(int2(_2194.get_width(), _2194.get_height()));
                                    float2 _11482 = _3079._m1[_1385._m0[_10972]]._m2 / _11475;
                                    float3 _11492 = _3983._m0 - _3079._m1[_1385._m0[_10972]]._m0.xyz;
                                    float _11504 = ((_3079._m1[_1385._m0[_10972]]._m0.w * 3.0) * (length(_11492) / _3079._m1[_1385._m0[_10972]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11526 = (_3983._m0 + ((_3983._m1 * _11504) * (1.0 - fast::max(dot(_3983._m1, fast::normalize(-_11492)), 0.0)))) - _3079._m1[_1385._m0[_10972]]._m0.xyz;
                                    float _11532 = length(_11526) / _3079._m1[_1385._m0[_10972]]._m0.w;
                                    float3 _11663 = abs(_11526);
                                    float _11665 = _11663.x;
                                    float _11667 = _11663.y;
                                    bool _11668 = _11665 >= _11667;
                                    bool _11676;
                                    if (_11668)
                                    {
                                        _11676 = _11665 >= _11663.z;
                                    }
                                    else
                                    {
                                        _11676 = _11668;
                                    }
                                    int _19263;
                                    if (_11676)
                                    {
                                        _19263 = (_11526.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11702 = _11667 >= _11665;
                                        bool _11710;
                                        if (_11702)
                                        {
                                            _11710 = _11667 >= _11663.z;
                                        }
                                        else
                                        {
                                            _11710 = _11702;
                                        }
                                        int _19265;
                                        if (_11710)
                                        {
                                            _19265 = (_11526.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19265 = (_11526.z > 0.0) ? 4 : 5;
                                        }
                                        _19263 = _19265;
                                    }
                                    float3 _19268;
                                    float3 _19273;
                                    if (_19263 == 0)
                                    {
                                        _19273 = float3(0.0, -1.0, 0.0);
                                        _19268 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19269;
                                        float3 _19274;
                                        if (_19263 == 1)
                                        {
                                            _19274 = float3(0.0, -1.0, 0.0);
                                            _19269 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19270;
                                            float3 _19275;
                                            if (_19263 == 2)
                                            {
                                                _19275 = float3(0.0, 0.0, 1.0);
                                                _19270 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11774 = _19263 == 3;
                                                float3 _19271;
                                                if (_11774)
                                                {
                                                    _19271 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19271 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19263 == 4));
                                                }
                                                _19275 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11774));
                                                _19270 = _19271;
                                            }
                                            _19274 = _19275;
                                            _19269 = _19270;
                                        }
                                        _19273 = _19274;
                                        _19268 = _19269;
                                    }
                                    float2 _11544 = float2(0.5) / _11475;
                                    float2 _11547 = _11482 + _11544;
                                    float2 _11553 = (_11482 + float2(0.03125)) - _11544;
                                    float _11560 = _11278 * fast::clamp(1.0 - (_3993 * 0.00048828125), 0.0, 1.0);
                                    int _19278;
                                    if (_11560 > 0.300000011920928955078125)
                                    {
                                        _19278 = 1;
                                    }
                                    else
                                    {
                                        _19278 = (_11560 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11573 = max(1, (_353._m18 / _19278));
                                    float _19280;
                                    _19280 = 0.0;
                                    float _11647;
                                    for (int _19279 = 0; _19279 < _11573; _19280 = _11647, _19279++)
                                    {
                                        float3 _11619 = _11526 + (((_19268 * ((_10660 * _2461[_19279].x) - (_10658 * _2461[_19279].y))) - (_19273 * ((_10658 * _2461[_19279].x) + (_10660 * _2461[_19279].y)))) * _11504);
                                        float3 _11791 = abs(_11619);
                                        float _11793 = _11791.x;
                                        float _11795 = _11791.y;
                                        bool _11796 = _11793 >= _11795;
                                        bool _11804;
                                        if (_11796)
                                        {
                                            _11804 = _11793 >= _11791.z;
                                        }
                                        else
                                        {
                                            _11804 = _11796;
                                        }
                                        float _19281;
                                        float _19286;
                                        float _19291;
                                        int _19296;
                                        if (_11804)
                                        {
                                            bool _11810 = _11619.x > 0.0;
                                            float _19282;
                                            if (_11810)
                                            {
                                                _19282 = -_11619.z;
                                            }
                                            else
                                            {
                                                _19282 = _11619.z;
                                            }
                                            _19296 = _11810 ? 0 : 1;
                                            _19291 = _11793;
                                            _19286 = -_11619.y;
                                            _19281 = _19282;
                                        }
                                        else
                                        {
                                            bool _11830 = _11795 >= _11793;
                                            bool _11838;
                                            if (_11830)
                                            {
                                                _11838 = _11795 >= _11791.z;
                                            }
                                            else
                                            {
                                                _11838 = _11830;
                                            }
                                            float _19283;
                                            float _19288;
                                            float _19293;
                                            int _19298;
                                            if (_11838)
                                            {
                                                bool _11844 = _11619.y > 0.0;
                                                float _19289;
                                                if (_11844)
                                                {
                                                    _19289 = _11619.z;
                                                }
                                                else
                                                {
                                                    _19289 = -_11619.z;
                                                }
                                                _19298 = _11844 ? 2 : 3;
                                                _19293 = _11795;
                                                _19288 = _19289;
                                                _19283 = _11619.x;
                                            }
                                            else
                                            {
                                                bool _11862 = _11619.z > 0.0;
                                                float _19285;
                                                if (_11862)
                                                {
                                                    _19285 = _11619.x;
                                                }
                                                else
                                                {
                                                    _19285 = -_11619.x;
                                                }
                                                _19298 = _11862 ? 4 : 5;
                                                _19293 = _11791.z;
                                                _19288 = -_11619.y;
                                                _19283 = _19285;
                                            }
                                            _19296 = _19298;
                                            _19291 = _19293;
                                            _19286 = _19288;
                                            _19281 = _19283;
                                        }
                                        float2 _11887 = (float2(_19281, _19286) / float2(2.0 * _19291)) + float2(0.5);
                                        _11887.y = 1.0 - _11887.y;
                                        float3 _11643 = float3(fast::clamp(_11482 + (_11887 * float2(0.03125)), _11547, _11553), _11532);
                                        float _19301;
                                        do
                                        {
                                            if (_19296 == 0)
                                            {
                                                _19301 = _2194.sample_compare(_2194Smplr, _11643.xy, _11532);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19296 == 1)
                                                {
                                                    _19301 = _2205.sample_compare(_2205Smplr, _11643.xy, _11532);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19296 == 2)
                                                    {
                                                        _19301 = _2216.sample_compare(_2216Smplr, _11643.xy, _11532);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19296 == 3)
                                                        {
                                                            _19301 = _2227.sample_compare(_2227Smplr, _11643.xy, _11532);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19296 == 4)
                                                            {
                                                                _19301 = _2238.sample_compare(_2238Smplr, _11643.xy, _11532);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19301 = _2245.sample_compare(_2245Smplr, _11643.xy, _11532);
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
                                        _11647 = _19280 + _19301;
                                    }
                                    _19318 = _19280 / float(_11573);
                                    break;
                                } while(false);
                                if (_19318 <= 0.0)
                                {
                                    _19445 = _18702;
                                    _19444 = _18699;
                                    break;
                                }
                                bool _11340 = !_11303;
                                bool _11346;
                                if (_11340)
                                {
                                    _11346 = _353._m19 != 0;
                                }
                                else
                                {
                                    _11346 = _11340;
                                }
                                float _19431;
                                if (_11346)
                                {
                                    float _19398;
                                    do
                                    {
                                        float3 _11981 = fast::normalize(float3(dot(_11292, _3983._m4), dot(_11292, _3983._m5), dot(_11292, _3983._m3)));
                                        float2 _11994 = ((_11981.xy / float2(fast::max(_11981.z, 0.100000001490116119384765625))) * _4639) * _4639;
                                        float _12000 = length(_11994) / exp2(_4000.y);
                                        float _12102 = fast::clamp((_12000 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12102 <= 0.0)
                                        {
                                            _19398 = 1.0;
                                            break;
                                        }
                                        float3 _12109 = float3(_18376, 1.0);
                                        float4 _12111 = _1030.sample(_1030Smplr, _12109.xy, uint(rint(_12109.z)), level(_4000.y));
                                        float _12112 = _12111.w;
                                        float _12013 = 1.0 - _12112;
                                        float _12016 = _12102 * _12013;
                                        float _12033 = fast::clamp(ceil(((_12000 * _12016) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                        float3 _12050 = float3((_11994 * _12016) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _12013) / float3(_12033);
                                        float _19393;
                                        float3 _19396;
                                        _19396 = float3(_18376, _12112);
                                        _19393 = 0.0;
                                        int _19392 = 0;
                                        for (;;)
                                        {
                                            bool _12062 = _19392 < int(_12033);
                                            bool _12068;
                                            if (_12062)
                                            {
                                                _12068 = (_19393 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12068 = _12062;
                                            }
                                            if (_12068)
                                            {
                                                float3 _12072 = _19396 + _12050;
                                                float3 _12119 = float3(_12072.xy, 1.0);
                                                _19396 = _12072;
                                                _19393 = fast::max(_19393, _1030.sample(_1030Smplr, _12119.xy, uint(rint(_12119.z)), level(_4000.y)).w - _12072.z);
                                                _19392++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19398 = fast::clamp(1.0 - (_19393 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11353 = _19318 * _19398;
                                    if (_11353 <= 0.0)
                                    {
                                        _19445 = _18702;
                                        _19444 = _18699;
                                        break;
                                    }
                                    _19431 = _11353;
                                }
                                else
                                {
                                    _19431 = _19318;
                                }
                                float3 _12141 = fast::normalize(_11292 + _3988);
                                float _12146 = fast::max(0.0, dot(_12141, _3988));
                                float _12183 = 1.0 - fast::clamp(_12146, 0.0, 1.0);
                                float _12186 = _12183 * _12183;
                                _19445 = _18702 + ((_11412 * _19260) * _19431);
                                _19444 = _18699 + (((_11412 * _19431) * (_18023.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10772, fast::max(_10774, _10776)), 0.0, 1.0)) - _18023.xyz) * ((_12186 * _12186) * _12183)))) * (((((_18683.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_12141, _18684)), _18683.w)) / fast::max(_12146 * _12146, 0.0199999995529651641845703125)) * fast::max(0.0, _11307)));
                                break;
                            } while(false);
                        }
                        _18701 = _18702;
                        _18698 = _18699;
                    }
                    else
                    {
                        _18701 = float3(0.0);
                        _18698 = float3(0.0);
                    }
                    float3 _18697;
                    float3 _18700;
                    _18700 = _18701;
                    _18697 = _18698;
                    spvUnsafeArray<uint4, 4> _10940;
                    float3 _20285;
                    float3 _20286;
                    for (int _18688 = 0; _18688 < _3109._m0; _18700 = _20286, _18697 = _20285, _18688++)
                    {
                        _10940[0] = _3116._m1[0u];
                        _10940[1] = _3116._m1[1u];
                        _10940[2] = _3116._m1[2u];
                        _10940[3] = _3116._m1[3u];
                        if ((_10940[_18688 >> 7][(_18688 >> 5) & 3] & (1u << uint(_18688 & 31))) != 0u)
                        {
                            float3 _19227;
                            float3 _19228;
                            do
                            {
                                float3 _12255 = _3109._m1[_18688]._m0.xyz - _3983._m0;
                                float _12264 = fast::clamp(1.0 - (length(_12255) / _3109._m1[_18688]._m0.w), 0.0, 1.0);
                                if (_12264 <= 0.0)
                                {
                                    _19228 = _18700;
                                    _19227 = _18697;
                                    break;
                                }
                                float3 _12278 = fast::normalize(_353._m2 * float4(_12255, 0.0)).xyz;
                                bool _12289 = _1054._m13 != 0;
                                float _12293 = dot(_12278, _18684);
                                float _19043;
                                if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _12289)
                                {
                                    _19043 = abs(_12293);
                                }
                                else
                                {
                                    _19043 = fast::max(0.0, _12293);
                                }
                                if ((_12264 * _19043) <= 0.0)
                                {
                                    _19228 = _18700;
                                    _19227 = _18697;
                                    break;
                                }
                                float3 _12385 = (_3109._m1[_18688]._m1.xyz * _3109._m1[_18688]._m1.w) * _353._m13;
                                float3 _12398 = powr(fast::max(mix(float3(dot(_12385, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12385, float3(_353._m14)) * _12264, float3(0.0)), float3(2.2000000476837158203125));
                                float _19101;
                                do
                                {
                                    if (_3109._m1[_18688]._m2.x < 0.0)
                                    {
                                        _19101 = 1.0;
                                        break;
                                    }
                                    float2 _12461 = float2(int2(_2194.get_width(), _2194.get_height()));
                                    float2 _12468 = _3109._m1[_18688]._m2 / _12461;
                                    float3 _12478 = _3983._m0 - _3109._m1[_18688]._m0.xyz;
                                    float _12490 = ((_3109._m1[_18688]._m0.w * 3.0) * (length(_12478) / _3109._m1[_18688]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12512 = (_3983._m0 + ((_3983._m1 * _12490) * (1.0 - fast::max(dot(_3983._m1, fast::normalize(-_12478)), 0.0)))) - _3109._m1[_18688]._m0.xyz;
                                    float _12518 = length(_12512) / _3109._m1[_18688]._m0.w;
                                    float3 _12649 = abs(_12512);
                                    float _12651 = _12649.x;
                                    float _12653 = _12649.y;
                                    bool _12654 = _12651 >= _12653;
                                    bool _12662;
                                    if (_12654)
                                    {
                                        _12662 = _12651 >= _12649.z;
                                    }
                                    else
                                    {
                                        _12662 = _12654;
                                    }
                                    int _19046;
                                    if (_12662)
                                    {
                                        _19046 = (_12512.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12688 = _12653 >= _12651;
                                        bool _12696;
                                        if (_12688)
                                        {
                                            _12696 = _12653 >= _12649.z;
                                        }
                                        else
                                        {
                                            _12696 = _12688;
                                        }
                                        int _19048;
                                        if (_12696)
                                        {
                                            _19048 = (_12512.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19048 = (_12512.z > 0.0) ? 4 : 5;
                                        }
                                        _19046 = _19048;
                                    }
                                    float3 _19051;
                                    float3 _19056;
                                    if (_19046 == 0)
                                    {
                                        _19056 = float3(0.0, -1.0, 0.0);
                                        _19051 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19052;
                                        float3 _19057;
                                        if (_19046 == 1)
                                        {
                                            _19057 = float3(0.0, -1.0, 0.0);
                                            _19052 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19053;
                                            float3 _19058;
                                            if (_19046 == 2)
                                            {
                                                _19058 = float3(0.0, 0.0, 1.0);
                                                _19053 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12760 = _19046 == 3;
                                                float3 _19054;
                                                if (_12760)
                                                {
                                                    _19054 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19054 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19046 == 4));
                                                }
                                                _19058 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12760));
                                                _19053 = _19054;
                                            }
                                            _19057 = _19058;
                                            _19052 = _19053;
                                        }
                                        _19056 = _19057;
                                        _19051 = _19052;
                                    }
                                    float2 _12530 = float2(0.5) / _12461;
                                    float2 _12533 = _12468 + _12530;
                                    float2 _12539 = (_12468 + float2(0.03125)) - _12530;
                                    float _12546 = _12264 * fast::clamp(1.0 - (_3993 * 0.00048828125), 0.0, 1.0);
                                    int _19061;
                                    if (_12546 > 0.300000011920928955078125)
                                    {
                                        _19061 = 1;
                                    }
                                    else
                                    {
                                        _19061 = (_12546 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12559 = max(1, (_353._m18 / _19061));
                                    float _19063;
                                    _19063 = 0.0;
                                    float _12633;
                                    for (int _19062 = 0; _19062 < _12559; _19063 = _12633, _19062++)
                                    {
                                        float3 _12605 = _12512 + (((_19051 * ((_10660 * _2461[_19062].x) - (_10658 * _2461[_19062].y))) - (_19056 * ((_10658 * _2461[_19062].x) + (_10660 * _2461[_19062].y)))) * _12490);
                                        float3 _12777 = abs(_12605);
                                        float _12779 = _12777.x;
                                        float _12781 = _12777.y;
                                        bool _12782 = _12779 >= _12781;
                                        bool _12790;
                                        if (_12782)
                                        {
                                            _12790 = _12779 >= _12777.z;
                                        }
                                        else
                                        {
                                            _12790 = _12782;
                                        }
                                        float _19064;
                                        float _19069;
                                        float _19074;
                                        int _19079;
                                        if (_12790)
                                        {
                                            bool _12796 = _12605.x > 0.0;
                                            float _19065;
                                            if (_12796)
                                            {
                                                _19065 = -_12605.z;
                                            }
                                            else
                                            {
                                                _19065 = _12605.z;
                                            }
                                            _19079 = _12796 ? 0 : 1;
                                            _19074 = _12779;
                                            _19069 = -_12605.y;
                                            _19064 = _19065;
                                        }
                                        else
                                        {
                                            bool _12816 = _12781 >= _12779;
                                            bool _12824;
                                            if (_12816)
                                            {
                                                _12824 = _12781 >= _12777.z;
                                            }
                                            else
                                            {
                                                _12824 = _12816;
                                            }
                                            float _19066;
                                            float _19071;
                                            float _19076;
                                            int _19081;
                                            if (_12824)
                                            {
                                                bool _12830 = _12605.y > 0.0;
                                                float _19072;
                                                if (_12830)
                                                {
                                                    _19072 = _12605.z;
                                                }
                                                else
                                                {
                                                    _19072 = -_12605.z;
                                                }
                                                _19081 = _12830 ? 2 : 3;
                                                _19076 = _12781;
                                                _19071 = _19072;
                                                _19066 = _12605.x;
                                            }
                                            else
                                            {
                                                bool _12848 = _12605.z > 0.0;
                                                float _19068;
                                                if (_12848)
                                                {
                                                    _19068 = _12605.x;
                                                }
                                                else
                                                {
                                                    _19068 = -_12605.x;
                                                }
                                                _19081 = _12848 ? 4 : 5;
                                                _19076 = _12777.z;
                                                _19071 = -_12605.y;
                                                _19066 = _19068;
                                            }
                                            _19079 = _19081;
                                            _19074 = _19076;
                                            _19069 = _19071;
                                            _19064 = _19066;
                                        }
                                        float2 _12873 = (float2(_19064, _19069) / float2(2.0 * _19074)) + float2(0.5);
                                        _12873.y = 1.0 - _12873.y;
                                        float3 _12629 = float3(fast::clamp(_12468 + (_12873 * float2(0.03125)), _12533, _12539), _12518);
                                        float _19084;
                                        do
                                        {
                                            if (_19079 == 0)
                                            {
                                                _19084 = _2194.sample_compare(_2194Smplr, _12629.xy, _12518);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19079 == 1)
                                                {
                                                    _19084 = _2205.sample_compare(_2205Smplr, _12629.xy, _12518);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19079 == 2)
                                                    {
                                                        _19084 = _2216.sample_compare(_2216Smplr, _12629.xy, _12518);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19079 == 3)
                                                        {
                                                            _19084 = _2227.sample_compare(_2227Smplr, _12629.xy, _12518);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19079 == 4)
                                                            {
                                                                _19084 = _2238.sample_compare(_2238Smplr, _12629.xy, _12518);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19084 = _2245.sample_compare(_2245Smplr, _12629.xy, _12518);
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
                                        _12633 = _19063 + _19084;
                                    }
                                    _19101 = _19063 / float(_12559);
                                    break;
                                } while(false);
                                if (_19101 <= 0.0)
                                {
                                    _19228 = _18700;
                                    _19227 = _18697;
                                    break;
                                }
                                bool _12326 = !_12289;
                                bool _12332;
                                if (_12326)
                                {
                                    _12332 = _353._m19 != 0;
                                }
                                else
                                {
                                    _12332 = _12326;
                                }
                                float _19214;
                                if (_12332)
                                {
                                    float _19181;
                                    do
                                    {
                                        float3 _12967 = fast::normalize(float3(dot(_12278, _3983._m4), dot(_12278, _3983._m5), dot(_12278, _3983._m3)));
                                        float2 _12980 = ((_12967.xy / float2(fast::max(_12967.z, 0.100000001490116119384765625))) * _4639) * _4639;
                                        float _12986 = length(_12980) / exp2(_4000.y);
                                        float _13088 = fast::clamp((_12986 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_13088 <= 0.0)
                                        {
                                            _19181 = 1.0;
                                            break;
                                        }
                                        float3 _13095 = float3(_18376, 1.0);
                                        float4 _13097 = _1030.sample(_1030Smplr, _13095.xy, uint(rint(_13095.z)), level(_4000.y));
                                        float _13098 = _13097.w;
                                        float _12999 = 1.0 - _13098;
                                        float _13002 = _13088 * _12999;
                                        float _13019 = fast::clamp(ceil(((_12986 * _13002) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                        float3 _13036 = float3((_12980 * _13002) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _12999) / float3(_13019);
                                        float _19176;
                                        float3 _19179;
                                        _19179 = float3(_18376, _13098);
                                        _19176 = 0.0;
                                        int _19175 = 0;
                                        for (;;)
                                        {
                                            bool _13048 = _19175 < int(_13019);
                                            bool _13054;
                                            if (_13048)
                                            {
                                                _13054 = (_19176 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _13054 = _13048;
                                            }
                                            if (_13054)
                                            {
                                                float3 _13058 = _19179 + _13036;
                                                float3 _13105 = float3(_13058.xy, 1.0);
                                                _19179 = _13058;
                                                _19176 = fast::max(_19176, _1030.sample(_1030Smplr, _13105.xy, uint(rint(_13105.z)), level(_4000.y)).w - _13058.z);
                                                _19175++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19181 = fast::clamp(1.0 - (_19176 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12339 = _19101 * _19181;
                                    if (_12339 <= 0.0)
                                    {
                                        _19228 = _18700;
                                        _19227 = _18697;
                                        break;
                                    }
                                    _19214 = _12339;
                                }
                                else
                                {
                                    _19214 = _19101;
                                }
                                float3 _13127 = fast::normalize(_12278 + _3988);
                                float _13132 = fast::max(0.0, dot(_13127, _3988));
                                float _13169 = 1.0 - fast::clamp(_13132, 0.0, 1.0);
                                float _13172 = _13169 * _13169;
                                _19228 = _18700 + ((_12398 * _19043) * _19214);
                                _19227 = _18697 + (((_12398 * _19214) * (_18023.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10772, fast::max(_10774, _10776)), 0.0, 1.0)) - _18023.xyz) * ((_13172 * _13172) * _13169)))) * (((((_18683.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_13127, _18684)), _18683.w)) / fast::max(_13132 * _13132, 0.0199999995529651641845703125)) * fast::max(0.0, _12293)));
                                break;
                            } while(false);
                            _20286 = _19228;
                            _20285 = _19227;
                        }
                        else
                        {
                            _20286 = _18700;
                            _20285 = _18697;
                        }
                    }
                    float3 _18751;
                    do
                    {
                        float4 _13288 = _1442.sample(_1442Smplr, _3983._m7);
                        float3 _13296 = ((_13288.xyz * 2.0) - float3(1.0)) * _353._m15;
                        float _13214 = length(_13296);
                        if (_13214 == 0.0)
                        {
                            _18751 = _18700;
                            break;
                        }
                        float _13240 = _13214 * ((dot(_3983._m3, fast::normalize(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz) * _13296)) < (-0.25)) ? 0.25 : 1.0);
                        if (_13240 == 0.0)
                        {
                            _18751 = _18700;
                            break;
                        }
                        float3 _13256 = (_3983._m0 * 0.0500000007450580596923828125) + float3(float(_353._m11) * 0.0005000000237487256526947021484375);
                        float3 _13311 = floor(_13256);
                        float3 _13314 = _13256 - _13311;
                        float3 _13322 = (_13314 * _13314) * (float3(3.0) - (_13314 * 2.0));
                        float3 _13396 = fract(_13311 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13405 = _13396 + float3(dot(_13396, _13396.yxz + float3(19.1900005340576171875)));
                        float _13407 = _13405.x;
                        float _13409 = _13405.y;
                        float _13412 = _13405.z;
                        float3 _13439 = fract((_13311 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13448 = _13439 + float3(dot(_13439, _13439.yxz + float3(19.1900005340576171875)));
                        float _13450 = _13448.x;
                        float _13452 = _13448.y;
                        float _13455 = _13448.z;
                        float _13336 = _13322.x;
                        float3 _13482 = fract((_13311 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13491 = _13482 + float3(dot(_13482, _13482.yxz + float3(19.1900005340576171875)));
                        float _13493 = _13491.x;
                        float _13495 = _13491.y;
                        float _13498 = _13491.z;
                        float3 _13525 = fract((_13311 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13534 = _13525 + float3(dot(_13525, _13525.yxz + float3(19.1900005340576171875)));
                        float _13536 = _13534.x;
                        float _13538 = _13534.y;
                        float _13541 = _13534.z;
                        float _13354 = _13322.z;
                        float3 _13568 = fract((_13311 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13577 = _13568 + float3(dot(_13568, _13568.yxz + float3(19.1900005340576171875)));
                        float _13579 = _13577.x;
                        float _13581 = _13577.y;
                        float _13584 = _13577.z;
                        float3 _13611 = fract((_13311 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13620 = _13611 + float3(dot(_13611, _13611.yxz + float3(19.1900005340576171875)));
                        float _13622 = _13620.x;
                        float _13624 = _13620.y;
                        float _13627 = _13620.z;
                        float3 _13654 = fract((_13311 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13663 = _13654 + float3(dot(_13654, _13654.yxz + float3(19.1900005340576171875)));
                        float _13665 = _13663.x;
                        float _13667 = _13663.y;
                        float _13670 = _13663.z;
                        float3 _13697 = fract((_13311 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13706 = _13697 + float3(dot(_13697, _13697.yxz + float3(19.1900005340576171875)));
                        float _13708 = _13706.x;
                        float _13710 = _13706.y;
                        float _13713 = _13706.z;
                        float _13391 = mix(mix(mix(dot(_13314, float3(-1.0) + (fract(float3((_13407 + _13409) * _13412, (_13407 + _13412) * _13409, (_13409 + _13412) * _13407)) * 2.0)), dot(_13314 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13450 + _13452) * _13455, (_13450 + _13455) * _13452, (_13452 + _13455) * _13450)) * 2.0)), _13336), mix(dot(_13314 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13493 + _13495) * _13498, (_13493 + _13498) * _13495, (_13495 + _13498) * _13493)) * 2.0)), dot(_13314 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13536 + _13538) * _13541, (_13536 + _13541) * _13538, (_13538 + _13541) * _13536)) * 2.0)), _13336), _13354), mix(mix(dot(_13314 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13579 + _13581) * _13584, (_13579 + _13584) * _13581, (_13581 + _13584) * _13579)) * 2.0)), dot(_13314 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13622 + _13624) * _13627, (_13622 + _13627) * _13624, (_13624 + _13627) * _13622)) * 2.0)), _13336), mix(dot(_13314 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13665 + _13667) * _13670, (_13665 + _13670) * _13667, (_13667 + _13670) * _13665)) * 2.0)), dot(_13314 - float3(1.0), float3(-1.0) + (fract(float3((_13708 + _13710) * _13713, (_13708 + _13713) * _13710, (_13710 + _13713) * _13708)) * 2.0)), _13336), _13354), _13322.y);
                        _18751 = _18700 + fast::max(float3(0.0), ((_11096 + _18700) * _13240) * fast::clamp(powr(1.019999980926513671875 - abs(_13391), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13763 = (_1054._m7 & 112) != int(0u);
                    bool _13767 = (_1054._m7 & 8) != int(0u);
                    bool _13770 = _1054._m13 != 0;
                    float _13908 = 1.0 - fast::clamp(_10644 * 0.001953125, 0.0, 1.0);
                    float3 _18753;
                    float3 _18754;
                    _18754 = _18751;
                    _18753 = _18697;
                    float3 _20299;
                    float3 _20300;
                    float _20455;
                    float _18901;
                    for (int _18752 = 0; _18752 < _353._m27; _18901 = _20455, _18754 = _20300, _18753 = _20299, _18752++)
                    {
                        float3 _13792 = fast::normalize(_353._m2 * float4(_353._m29[_18752]._m0.xyz, 0.0)).xyz;
                        float _13796 = dot(_13792, _18684);
                        float _18869;
                        if ((_13763 || _13767) || _13770)
                        {
                            _18869 = abs(_13796);
                        }
                        else
                        {
                            _18869 = fast::max(0.0, _13796);
                        }
                        if (_18869 <= 0.0)
                        {
                            _20455 = _18901;
                            _20300 = _18754;
                            _20299 = _18753;
                            continue;
                        }
                        float _18935;
                        if (_353._m29[_18752]._m5 > 0.0)
                        {
                            float _13952 = mix(1.0, _1636.sample(_1636Smplr, (((_3983._m0.xy + (_353._m41.xy * (_353._m41.z - _3983._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_18752]._m5 * fast::clamp(1.0 - ((_3983._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                            if (_13952 <= 0.0)
                            {
                                _20455 = _18901;
                                _20300 = _18754;
                                _20299 = _18753;
                                continue;
                            }
                            _18935 = _13952;
                        }
                        else
                        {
                            _18935 = 1.0;
                        }
                        float _18896;
                        do
                        {
                            if (_353._m29[_18752]._m3 == 0)
                            {
                                _18896 = 1.0;
                                break;
                            }
                            float2 _14004 = float2(1.0) / float2(int3(_1752.get_width(), _1752.get_height(), _1752.get_array_size()).xy);
                            bool _18888;
                            float _18897;
                            int _18872 = 0;
                            for (;;)
                            {
                                if (_18872 < _353._m29[_18752]._m3)
                                {
                                    int _14087 = _18872 / 4;
                                    int _14089 = spvSMod(_18872, 4);
                                    float4 _14105 = _353._m29[_18752]._m7[_18872] * float4(_3983._m0 + (_11042 * _353._m29[_18752]._m2[_14087][_14089]), 1.0);
                                    float _14108 = _14105.x * 0.5;
                                    float _14109 = _14108 + 0.5;
                                    float _14112 = _14105.y * 0.5;
                                    float _14113 = 0.5 - _14112;
                                    float _14115 = _14105.z;
                                    float3 _14116 = float3(_14109, _14113, _14115);
                                    float _14132 = _14004.x * 2.0;
                                    float _14133 = fast::min(fast::min(_14109, _14113), fast::min(0.5 - _14108, _14112 + 0.5)) - _14132;
                                    if ((isunordered(_14133, 0.0) || _14133 < 0.0))
                                    {
                                        _18872++;
                                        continue;
                                    }
                                    float _14181 = float(_353._m29[_18752]._m4 + _18872);
                                    int _18873;
                                    float _18874;
                                    _18874 = 0.0;
                                    _18873 = -1;
                                    float _18895;
                                    for (; _18873 <= 1; _18874 = _18895, _18873++)
                                    {
                                        _18895 = _18874;
                                        for (int _18893 = -1; _18893 <= 1; )
                                        {
                                            float4 _14208 = float4(_14116.xy + (float2(float(_18873), float(_18893)) * _14004), _14181, _14115);
                                            _18895 += _1752.sample_compare(_1752Smplr, _14208.xy, uint(rint(_14208.z)), _14115);
                                            _18893++;
                                            continue;
                                        }
                                    }
                                    float _14222 = _18874 * 0.111111111938953399658203125;
                                    int _14153 = _18872 + 1;
                                    bool _14159 = _353._m29[_18752]._m6 > 0.0;
                                    float _18875;
                                    if ((_14153 == _353._m29[_18752]._m3) && _14159)
                                    {
                                        _18875 = mix(1.0, _14222, fast::clamp(_14133 / _353._m29[_18752]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _18875 = _14222;
                                    }
                                    float _14029 = _14133 * 10.0;
                                    bool _14031 = _14029 < 1.0;
                                    bool _14038;
                                    if (_14031)
                                    {
                                        _14038 = _14153 < _353._m29[_18752]._m3;
                                    }
                                    else
                                    {
                                        _14038 = _14031;
                                    }
                                    float _18885;
                                    if (_14038)
                                    {
                                        float4 _14247 = _353._m29[_18752]._m7[_14153] * float4(_3983._m0 + (_11042 * _353._m29[_18752]._m2[_14153 / 4][spvSMod(_14153, 4)]), 1.0);
                                        float _14250 = _14247.x * 0.5;
                                        float _14251 = _14250 + 0.5;
                                        float _14254 = _14247.y * 0.5;
                                        float _14255 = 0.5 - _14254;
                                        float _14257 = _14247.z;
                                        float3 _14258 = float3(_14251, _14255, _14257);
                                        float _14275 = fast::min(fast::min(_14251, _14255), fast::min(0.5 - _14250, _14254 + 0.5)) - _14132;
                                        float _18886;
                                        if (_14275 >= 0.0)
                                        {
                                            float _14323 = float(_353._m29[_18752]._m4 + _14153);
                                            int _18880;
                                            float _18881;
                                            _18881 = 0.0;
                                            _18880 = -1;
                                            float _18892;
                                            for (; _18880 <= 1; _18881 = _18892, _18880++)
                                            {
                                                _18892 = _18881;
                                                for (int _18890 = -1; _18890 <= 1; )
                                                {
                                                    float4 _14350 = float4(_14258.xy + (float2(float(_18880), float(_18890)) * _14004), _14323, _14257);
                                                    _18892 += _1752.sample_compare(_1752Smplr, _14350.xy, uint(rint(_14350.z)), _14257);
                                                    _18890++;
                                                    continue;
                                                }
                                            }
                                            float _14364 = _18881 * 0.111111111938953399658203125;
                                            float _18882;
                                            if (((_18872 + 2) == _353._m29[_18752]._m3) && _14159)
                                            {
                                                _18882 = mix(1.0, _14364, fast::clamp(_14275 / _353._m29[_18752]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _18882 = _14364;
                                            }
                                            _18886 = mix(_18882, _18875, _14029);
                                        }
                                        else
                                        {
                                            float _18887;
                                            if (_14159)
                                            {
                                                _18887 = mix(1.0, _18875, _14029);
                                            }
                                            else
                                            {
                                                _18887 = _18875;
                                            }
                                            _18886 = _18887;
                                        }
                                        _18885 = _18886;
                                    }
                                    else
                                    {
                                        _18885 = _18875;
                                    }
                                    _18897 = _18885;
                                    _18888 = true;
                                    break;
                                }
                                else
                                {
                                    _18897 = _18901;
                                    _18888 = false;
                                    break;
                                }
                            }
                            if (_18888)
                            {
                                _18896 = _18897;
                                break;
                            }
                            _18896 = 1.0;
                            break;
                        } while(false);
                        float _13838 = _18935 * _18896;
                        if (_13838 <= 0.0)
                        {
                            _20455 = _18896;
                            _20300 = _18754;
                            _20299 = _18753;
                            continue;
                        }
                        bool _13844 = !_13770;
                        bool _13850;
                        if (_13844)
                        {
                            _13850 = _353._m19 != 0;
                        }
                        else
                        {
                            _13850 = _13844;
                        }
                        bool _13856;
                        if (_13850)
                        {
                            _13856 = _4639 != 0.0;
                        }
                        else
                        {
                            _13856 = _13850;
                        }
                        float _19033;
                        if (_13856 && (_13908 > 0.0))
                        {
                            float _18988;
                            do
                            {
                                float3 _14402 = fast::normalize(float3(dot(_13792, _3983._m4), dot(_13792, _3983._m5), dot(_13792, _3983._m3)));
                                float2 _14415 = ((_14402.xy / float2(fast::max(_14402.z, 0.100000001490116119384765625))) * _4639) * _4639;
                                float _14421 = length(_14415) / exp2(_4000.y);
                                float _14523 = fast::clamp((_14421 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14523 <= 0.0)
                                {
                                    _18988 = 1.0;
                                    break;
                                }
                                float3 _14530 = float3(_18376, 1.0);
                                float4 _14532 = _1030.sample(_1030Smplr, _14530.xy, uint(rint(_14530.z)), level(_4000.y));
                                float _14533 = _14532.w;
                                float _14434 = 1.0 - _14533;
                                float _14437 = _14523 * _14434;
                                float _14454 = fast::clamp(ceil(((_14421 * _14437) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                float3 _14471 = float3((_14415 * _14437) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _14434) / float3(_14454);
                                float _18983;
                                float3 _18986;
                                _18986 = float3(_18376, _14533);
                                _18983 = 0.0;
                                int _18982 = 0;
                                for (;;)
                                {
                                    bool _14483 = _18982 < int(_14454);
                                    bool _14489;
                                    if (_14483)
                                    {
                                        _14489 = (_18983 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14489 = _14483;
                                    }
                                    if (_14489)
                                    {
                                        float3 _14493 = _18986 + _14471;
                                        float3 _14540 = float3(_14493.xy, 1.0);
                                        _18986 = _14493;
                                        _18983 = fast::max(_18983, _1030.sample(_1030Smplr, _14540.xy, uint(rint(_14540.z)), level(_4000.y)).w - _14493.z);
                                        _18982++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18988 = fast::clamp(1.0 - (_18983 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13868 = _13838 * mix(1.0, _18988, _13908);
                            if (_13868 <= 0.0)
                            {
                                _20455 = _18896;
                                _20300 = _18754;
                                _20299 = _18753;
                                continue;
                            }
                            _19033 = _13868;
                        }
                        else
                        {
                            _19033 = _13838;
                        }
                        float3 _14563 = (_353._m29[_18752]._m1.xyz * _353._m29[_18752]._m1.w) * _353._m13;
                        float3 _14576 = powr(fast::max(mix(float3(dot(_14563, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14563, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _14595 = fast::normalize(_13792 + _3988);
                        float _14600 = fast::max(0.0, dot(_14595, _3988));
                        float _14637 = 1.0 - fast::clamp(_14600, 0.0, 1.0);
                        float _14640 = _14637 * _14637;
                        _20455 = _18896;
                        _20300 = _18754 + ((_14576 * _18869) * _19033);
                        _20299 = _18753 + (((_14576 * _19033) * (_18023.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10772, fast::max(_10774, _10776)), 0.0, 1.0)) - _18023.xyz) * ((_14640 * _14640) * _14637)))) * (((((_18683.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_14595, _18684)), _18683.w)) / fast::max(_14600 * _14600, 0.0199999995529651641845703125)) * fast::max(0.0, _13796)));
                    }
                    _18761 = _18753;
                    _18756 = _18754;
                    _18755 = _11096;
                }
                else
                {
                    _18761 = float3(0.0);
                    _18756 = float3(0.0);
                    _18755 = float3(0.0);
                }
                float3 _18770;
                float3 _18771;
                float3 _18772;
                if (_10646 > 0.0)
                {
                    float3 _10684 = float3(_10646);
                    bool _14688;
                    if (_3922)
                    {
                        _14688 = (_1054._m7 & 120) == 0;
                    }
                    else
                    {
                        _14688 = _3922;
                    }
                    float3 _14691 = fast::normalize(_3983._m1);
                    float3 _18758;
                    _18758 = float3(0.0);
                    float3 _20301;
                    for (int _18757 = 0; _18757 < _353._m27; _18758 = _20301, _18757++)
                    {
                        float _14704 = dot(_353._m29[_18757]._m0.xyz, _14691);
                        float _18847;
                        if (_14688)
                        {
                            _18847 = fast::max(0.0, _14704);
                        }
                        else
                        {
                            _18847 = abs(_14704);
                        }
                        if (_18847 <= 0.0)
                        {
                            _20301 = _18758;
                            continue;
                        }
                        float _18849;
                        if (_353._m29[_18757]._m5 > 0.0)
                        {
                            _18849 = mix(1.0, _1636.sample(_1636Smplr, (((_3983._m0.xy + (_353._m41.xy * (_353._m41.z - _3983._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_18757]._m5 * fast::clamp(1.0 - ((_3983._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _18849 = 1.0;
                        }
                        float _18862;
                        if (_18849 > 0.0)
                        {
                            float _18852;
                            do
                            {
                                int _14820 = _353._m29[_18757]._m3 - 1;
                                if (_14820 < 0)
                                {
                                    _18852 = 1.0;
                                    break;
                                }
                                float4 _14901 = _353._m29[_18757]._m7[_14820] * float4(_3983._m0 + (_14691 * _353._m29[_18757]._m2[_14820 / 4][spvSMod(_14820, 4)]), 1.0);
                                float _14904 = _14901.x * 0.5;
                                float _14905 = _14904 + 0.5;
                                float _14908 = _14901.y * 0.5;
                                float _14909 = 0.5 - _14908;
                                float _14911 = _14901.z;
                                float _14929 = fast::min(fast::min(_14905, _14909), fast::min(0.5 - _14904, _14908 + 0.5)) - ((float2(1.0) / float2(int3(_1752.get_width(), _1752.get_height(), _1752.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14929, 0.0) || _14929 < 0.0))
                                {
                                    _18852 = 1.0;
                                    break;
                                }
                                float4 _14856 = float4(_14905, _14909, float(_353._m29[_18757]._m4 + _14820), _14911);
                                float _14858 = _1752.sample_compare(_1752Smplr, _14856.xy, uint(rint(_14856.z)), _14911);
                                float _18851;
                                if (_353._m29[_18757]._m6 > 0.0)
                                {
                                    _18851 = mix(1.0, _14858, fast::clamp(_14929 / _353._m29[_18757]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18851 = _14858;
                                }
                                _18852 = _18851;
                                break;
                            } while(false);
                            _18862 = _18849 * _18852;
                        }
                        else
                        {
                            _18862 = _18849;
                        }
                        float3 _14951 = (_353._m29[_18757]._m1.xyz * _353._m29[_18757]._m1.w) * _353._m13;
                        _20301 = _18758 + ((powr(fast::max(mix(float3(dot(_14951, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14951, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18847) * _18862);
                    }
                    _18772 = mix(_18755, _3983._m9, _10684);
                    _18771 = mix(_18756, _3983._m10 + _18758, _10684);
                    _18770 = _18761 * (1.0 - _10646);
                }
                else
                {
                    _18772 = _18755;
                    _18771 = _18756;
                    _18770 = _18761;
                }
                float4 _4453 = out.m_3917;
                float3 _14985 = powr(fast::max((powr(fast::max(_4453.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _18772 + _18771, float3(_1054._m18))) + (_18770 * _1054._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3917.x = _14985.x;
                out.m_3917.y = _14985.y;
                out.m_3917.z = _14985.z;
            }
            if ((_1054._m13 & 262144) == 262144)
            {
                float4 _4478 = out.m_3917;
                float3 _4480 = _4478.xyz + (_18402.xyz * _1054._m19);
                out.m_3917.x = _4480.x;
                out.m_3917.y = _4480.y;
                out.m_3917.z = _4480.z;
            }
            float4 _4488 = out.m_3917;
            float4 _18845;
            do
            {
                float _15113 = _353._m6.w * _353._m34;
                float3 _15187 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
                float3 _15188 = -_15187;
                float _15140 = _15188.z;
                float _15144 = fast::min(_15140, _3983._m0.z);
                float _15148 = fast::max(_15140, _3983._m0.z);
                float _15151 = _15148 - _15144;
                float _18822;
                if (_15151 > 1.0)
                {
                    _18822 = ((fast::min(_15148, _353._m35) - fast::min(_15144, _353._m35)) + (_353._m37 * (exp((-fast::max(fast::max(_15144, _353._m35) - _353._m35, 0.0)) / _353._m37) - exp((-fast::max(fast::max(_15148, _353._m35) - _353._m35, 0.0)) / _353._m37)))) / _15151;
                }
                else
                {
                    _18822 = exp((-fast::max((0.5 * (_15144 + _15148)) - _353._m35, 0.0)) / _353._m37);
                }
                float _15127 = _15113 * smoothstep(_353._m7.x, fast::max(_353._m7.y, _353._m7.x + 1.0), _3993 * mix(_18822, 1.0, _353._m36));
                float _18827;
                do
                {
                    if (_353._m6.w <= 0.0)
                    {
                        _18827 = 0.0;
                        break;
                    }
                    float _18823;
                    do
                    {
                        if (_353._m28.y <= 0.0)
                        {
                            _18823 = 0.0;
                            break;
                        }
                        _18823 = smoothstep(_353._m28.x, fast::max(_353._m28.y, _353._m28.x + 1.0), distance(_15188, _3983._m0));
                        break;
                    } while(false);
                    float _18826;
                    do
                    {
                        if (_353._m7.w <= 0.0)
                        {
                            _18826 = 0.0;
                            break;
                        }
                        float _18825;
                        _18825 = 0.0;
                        for (int _18824 = 0; _18824 < 16; )
                        {
                            float2 _15355 = mix(_15188.xy, _3983._m0.xy, float2((float(_18824) + 0.5) * 0.0625));
                            float2 _15366 = fast::min(_15355 - _353._m8.xy, _353._m8.zw - _15355);
                            _18825 += (1.0 - smoothstep(0.0, _353._m7.w, fast::min(_15366.x, _15366.y)));
                            _18824++;
                            continue;
                        }
                        _18826 = 1.0 - exp(-(((_18825 * 0.375) * distance(_15188.xy, _3983._m0.xy)) / _353._m7.w));
                        break;
                    } while(false);
                    _18827 = _353._m6.w * fast::max(_18823, _18826);
                    break;
                } while(false);
                float _18834;
                if ((_1054._m13 & 16777216) == 16777216)
                {
                    _18834 = 1.0 - smoothstep(_1054._m23, _1054._m24, _3993);
                }
                else
                {
                    _18834 = 1.0;
                }
                if ((_1054._m13 & 67108864) == 67108864)
                {
                    float3 _15027 = mix(_4488.xyz, _353._m6.xyz, float3(_15127));
                    float4 _18274;
                    _18274.x = _15027.x;
                    _18274.y = _15027.y;
                    _18274.z = _15027.z;
                    float3 _15406 = fast::normalize(_3983._m0 + _15187);
                    float4 _15440 = _925.sample(_925Smplr, float3(-_15406.x, _15406.yz));
                    float _15463 = fast::max(dot(_15406, _353._m31.xyz), 0.0);
                    float _15467 = 1.0 - abs(_15406.z);
                    float _18840;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _18840 = 0.0;
                            break;
                        }
                        float3 _15522 = fast::normalize(_15406);
                        float _15524 = _15522.z;
                        float _18839;
                        if (_15524 > 0.0)
                        {
                            _18839 = fast::clamp((fast::max(_353._m35 - _15140, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_15140, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_15524 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18839 = 1.0;
                        }
                        _18840 = (_15113 * (1.0 - smoothstep(0.0, _353._m7.z, _15524))) * mix(_18839, 1.0, _353._m36);
                        break;
                    } while(false);
                    _18845 = float4(mix(_18274.xyz, mix((_15440.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_15463 * _15463) * _15463) * _15463) * _15467) * _15467) + (0.5 * powr(_15463, 64.0)))), _353._m6.xyz, float3(fast::max(_18840, _353._m6.w * _353._m30.w))), float3(_18827)), _4488.w * _18834);
                    break;
                }
                float4 _18846;
                if (_1054._m25 < 0.0)
                {
                    float3 _15064 = mix(_4488.xyz, _353._m6.xyz, float3(_15127));
                    float4 _18296 = _4488;
                    _18296.x = _15064.x;
                    _18296.y = _15064.y;
                    _18296.z = _15064.z;
                    float3 _15607 = fast::normalize(_3983._m0 + _15187);
                    float4 _15641 = _925.sample(_925Smplr, float3(-_15607.x, _15607.yz));
                    float _15664 = fast::max(dot(_15607, _353._m31.xyz), 0.0);
                    float _15668 = 1.0 - abs(_15607.z);
                    float _18836;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _18836 = 0.0;
                            break;
                        }
                        float3 _15723 = fast::normalize(_15607);
                        float _15725 = _15723.z;
                        float _18835;
                        if (_15725 > 0.0)
                        {
                            _18835 = fast::clamp((fast::max(_353._m35 - _15140, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_15140, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_15725 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18835 = 1.0;
                        }
                        _18836 = (_15113 * (1.0 - smoothstep(0.0, _353._m7.z, _15725))) * mix(_18835, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _15077 = mix(_18296.xyz, mix((_15641.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_15664 * _15664) * _15664) * _15664) * _15668) * _15668) + (0.5 * powr(_15664, 64.0)))), _353._m6.xyz, float3(fast::max(_18836, _353._m6.w * _353._m30.w))), float3(_18827));
                    float4 _18309 = _18296;
                    _18309.x = _15077.x;
                    _18309.y = _15077.y;
                    _18309.z = _15077.z;
                    _18846 = _18309;
                }
                else
                {
                    _18846 = mix(float4(_1054._m25, _1054._m25, _1054._m25, _1054._m26), _4488, float4(((1.0 - _15127) * (1.0 - _18827)) * _18834));
                }
                _18845 = _18846;
                break;
            } while(false);
            out.m_3917 = _18845;
        }
        if (_353._m26 == 1)
        {
            float3 _19663;
            do
            {
                int3 _15852 = clamp(int3(floor(((_3983._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                int _15879 = (((((_15852.z * int(_353._m5._m3.y)) + _15852.y) * int(_353._m5._m3.x)) + _15852.x) * 2) + 1;
                if (_1368._m0[_15879] < 3)
                {
                    _19663 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1368._m0[_15879] < 6)
                    {
                        _19663 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1368._m0[_15879] < 9)
                        {
                            _19663 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19663 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3917.x = _19663.x;
            out.m_3917.y = _19663.y;
            out.m_3917.z = _19663.z;
        }
        break;
    } while(false);
    return out;
}


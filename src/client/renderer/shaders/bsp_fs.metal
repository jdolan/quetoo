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

struct _345
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _350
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

struct _352
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _345 _m5;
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
    _350 _m29[2];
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

struct _1053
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
};

struct _1398
{
    int _m0[1];
};

struct _1415
{
    int _m0[1];
};

struct _3042
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3044
{
    int _m0;
    _3042 _m1[1];
};

struct _3074
{
    int _m0;
    _3042 _m1[1];
};

struct _3081
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _17998 = {};
constant float3 _18002 = {};
constant float4 _18012 = {};
constant float4 _20459 = {};

constant spvUnsafeArray<float2, 16> _2491 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3898 [[color(0)]];
    float m_3886 [[color(1)]];
};

struct main0_in
{
    float3 m_3964_m0 [[user(locn0)]];
    float3 m_3964_m1 [[user(locn1)]];
    float3 m_3964_m2 [[user(locn2)]];
    float3 m_3964_m3 [[user(locn3)]];
    float3 m_3964_m4 [[user(locn4)]];
    float3 m_3964_m5 [[user(locn5)]];
    float2 m_3964_m6 [[user(locn6)]];
    float3 m_3964_m7 [[user(locn7)]];
    float4 m_3964_m8 [[user(locn8)]];
    float3 m_3964_m9 [[user(locn9)]];
    float3 m_3964_m10 [[user(locn10)]];
    float m_3964_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _352& _354 [[buffer(0)]], constant _3081& _3083 [[buffer(1)]], constant _1053& _1055 [[buffer(2)]], const device _3044& _3046 [[buffer(3)]], const device _3074& _3076 [[buffer(4)]], const device _1398& _1400 [[buffer(5)]], const device _1415& _1417 [[buffer(6)]], texture2d_array<float> _1031 [[texture(0)]], depth2d<float> _2224 [[texture(1)]], depth2d<float> _2235 [[texture(2)]], depth2d<float> _2246 [[texture(3)]], depth2d<float> _2257 [[texture(4)]], depth2d<float> _2268 [[texture(5)]], depth2d<float> _2275 [[texture(6)]], texture3d<float> _1474 [[texture(7)]], texture3d<float> _1489 [[texture(8)]], texturecube<float> _926 [[texture(9)]], texture2d<float> _1210 [[texture(10)]], texture2d<float> _1214 [[texture(11)]], texture2d<float> _4245 [[texture(12)]], texture2d_array<float> _3945 [[texture(13)]], depth2d_array<float> _1782 [[texture(14)]], texture2d<float> _1666 [[texture(15)]], sampler _1031Smplr [[sampler(0)]], sampler _2224Smplr [[sampler(1)]], sampler _2235Smplr [[sampler(2)]], sampler _2246Smplr [[sampler(3)]], sampler _2257Smplr [[sampler(4)]], sampler _2268Smplr [[sampler(5)]], sampler _2275Smplr [[sampler(6)]], sampler _1474Smplr [[sampler(7)]], sampler _1489Smplr [[sampler(8)]], sampler _926Smplr [[sampler(9)]], sampler _1210Smplr [[sampler(10)]], sampler _1214Smplr [[sampler(11)]], sampler _4245Smplr [[sampler(12)]], sampler _3945Smplr [[sampler(13)]], sampler _1782Smplr [[sampler(14)]], sampler _1666Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _3964 = {};
    _3964._m0 = in.m_3964_m0;
    _3964._m1 = in.m_3964_m1;
    _3964._m2 = in.m_3964_m2;
    _3964._m3 = in.m_3964_m3;
    _3964._m4 = in.m_3964_m4;
    _3964._m5 = in.m_3964_m5;
    _3964._m6 = in.m_3964_m6;
    _3964._m7 = in.m_3964_m7;
    _3964._m8 = in.m_3964_m8;
    _3964._m9 = in.m_3964_m9;
    _3964._m10 = in.m_3964_m10;
    _3964._m11 = in.m_3964_m11;
    do
    {
        out.m_3886 = gl_FragCoord.z;
        if (_354._m25 != 0)
        {
            out.m_3898 = float4(1.0);
            break;
        }
        bool _3903 = _1055._m14 == 0;
        bool _3911;
        if (_3903)
        {
            _3911 = (_1055._m7 & 24576) != 0;
        }
        else
        {
            _3911 = _3903;
        }
        bool _3918;
        if (_3911)
        {
            _3918 = (_1055._m7 & 112) == 0;
        }
        else
        {
            _3918 = _3911;
        }
        bool _3924;
        if (_3918)
        {
            _3924 = _3083._m2 >= 0;
        }
        else
        {
            _3924 = _3918;
        }
        if (_3924)
        {
            float2 _3935 = gl_FragCoord.xy / float2(_354._m0.zw);
            float2 _19985;
            if (_3083._m3 != 0)
            {
                float2 _17364 = _3935;
                _17364.x = 1.0 - _3935.x;
                _19985 = _17364;
            }
            else
            {
                _19985 = _3935;
            }
            float3 _3953 = float3(_19985, float(_3083._m2));
            out.m_3898 = float4(_3945.sample(_3945Smplr, _3953.xy, uint(rint(_3953.z))).xyz, 1.0);
            break;
        }
        float _4620;
        float3 _3969 = fast::normalize(-_3964._m2);
        float _3974 = length(_3964._m2);
        float2 _3981;
        _3981.x = _1031.calculate_clamped_lod(_1031Smplr, _3964._m6);
        _3981.y = _1031.calculate_unclamped_lod(_1031Smplr, _3964._m6);
        float2 _18050;
        do
        {
            _4620 = _1055._m12;
            if (_4620 == 0.0)
            {
                _18050 = _3964._m6;
                break;
            }
            float _4819 = 1.0 - fast::clamp((_3974 - _354._m17) * 0.001953125, 0.0, 1.0);
            if (_4819 <= 0.0)
            {
                _18050 = _3964._m6;
                break;
            }
            float3 _4652 = fast::normalize(_3969 * float3x3(_3964._m4, _3964._m5, _3964._m3));
            float2 _4665 = ((_4652.xy / float2(fast::max(_4652.z, 0.100000001490116119384765625))) * _4620) * _4620;
            float _4671 = length(_4665) / exp2(_3981.y);
            float _4675 = fast::clamp((_4671 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4819;
            if (_4675 <= 0.0)
            {
                _18050 = _3964._m6;
                break;
            }
            float _4695 = fast::clamp(ceil(((_4671 * _4675) * 2.0) * _354._m20), 1.0, 64.0 * _354._m20);
            float2 _4705 = (_4665 * _4675) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy));
            float2 _4708 = _4705 / float2(_4695);
            float _4710 = 1.0 / _4695;
            float2 _4720 = _3964._m6 + (_4705 * (1.0 - _1055._m13));
            float3 _4844 = float3(_4720, 1.0);
            float _4837 = 1.0 - _1031.sample(_1031Smplr, _4844.xy, uint(rint(_4844.z)), level(_3981.y)).w;
            float _18036;
            float _18037;
            float _18040;
            float _18042;
            float2 _18046;
            float2 _18048;
            float2 _18048_copy;
            _18048 = _4720;
            _18046 = _4720;
            _18042 = 0.0;
            _18040 = _4837;
            _18037 = _4837;
            _18036 = 0.0;
            for (int _18035 = 0; (_18035 < int(_4695)) && (_18036 < _18037); )
            {
                float2 _4744 = _18048 - _4708;
                float3 _4862 = float3(_4744, 1.0);
                _18048_copy = _18048;
                _18048 = _4744;
                _18046 = _18048_copy;
                _18042 = _18036;
                _18040 = _18037;
                _18037 = 1.0 - _1031.sample(_1031Smplr, _4862.xy, uint(rint(_4862.z)), level(_3981.y)).w;
                _18036 += _4710;
                _18035++;
                continue;
            }
            float _18039;
            float _18041;
            float _18043;
            float _18044;
            float2 _18045;
            float2 _18047;
            _18047 = _18048;
            _18045 = _18046;
            _18044 = _18036;
            _18043 = _18037;
            _18041 = _18042;
            _18039 = _18040;
            for (int _18038 = 0; _18038 < _354._m22; )
            {
                float2 _4765 = _18045 + _18047;
                float2 _4766 = _4765 * 0.5;
                float _4769 = _18041 + _18044;
                float _4770 = _4769 * 0.5;
                float3 _4880 = float3(_4766, 1.0);
                float _4873 = 1.0 - _1031.sample(_1031Smplr, _4880.xy, uint(rint(_4880.z)), level(_3981.y)).w;
                bool _4777 = _4770 < _4873;
                bool2 _20461 = bool2(_4777);
                _18047 = select(_4766, _18047, _20461);
                _18045 = select(_18045, _4766, _20461);
                _18044 = _4777 ? _18044 : _4770;
                _18043 = _4777 ? _18043 : _4873;
                _18041 = _4777 ? _4770 : _18041;
                _18039 = _4777 ? _4873 : _18039;
                _18038++;
                continue;
            }
            float _4793 = _18039 - _18041;
            _18050 = mix(_18045, _18047, float2(fast::clamp(_4793 / fast::max(_4793 - (_18043 - _18044), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3903)
        {
            float3 _4890 = float3(_18050, 0.0);
            float4 _4891 = _1031.sample(_1031Smplr, _4890.xy, uint(rint(_4890.z)));
            float4 _19178;
            if (_354._m26 == 2)
            {
                float3 _19176;
                do
                {
                    int3 _4951 = clamp(int3(floor(((_3964._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _4978 = (((((_4951.z * int(_354._m5._m3.y)) + _4951.y) * int(_354._m5._m3.x)) + _4951.x) * 2) + 1;
                    if (_1400._m0[_4978] < 3)
                    {
                        _19176 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1400._m0[_4978] < 6)
                        {
                            _19176 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1400._m0[_4978] < 9)
                            {
                                _19176 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19176 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4900 = _19176 * (0.5 + dot(_4891.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17370 = _4891;
                _17370.x = _4900.x;
                _17370.y = _4900.y;
                _17370.z = _4900.z;
                _19178 = _17370;
            }
            else
            {
                _19178 = _4891;
            }
            out.m_3898 = _19178;
            out.m_3898 *= _3964._m8;
            float _4997 = _3974 - _354._m17;
            float _4999 = fast::clamp(_4997 * 0.0078125, 0.0, 1.0);
            float3 _19290;
            float3 _19291;
            float3 _19296;
            float4 _19311;
            float3 _19315;
            if (_4999 < 1.0)
            {
                float4 _19218;
                float3 _19219;
                if ((_1055._m14 & 131072) == 131072)
                {
                    _19219 = fast::normalize(_3964._m3);
                    _19218 = float4(_19178.xyz, powr(1.0 + _1055._m11, 4.0));
                }
                else
                {
                    float3 _5131 = float3(_18050, 1.0);
                    float3 _5142 = float3(_1055._m9, _1055._m9, 1.0);
                    float3 _5167 = float3(_18050, 2.0);
                    float4 _5168 = _1031.sample(_1031Smplr, _5167.xy, uint(rint(_5167.z)));
                    float3 _5173 = _5168.xyz * _1055._m10;
                    float4 _17376;
                    _17376.x = _5173.x;
                    _17376.y = _5173.y;
                    _17376.z = _5173.z;
                    float2 _5200;
                    _5200.x = _1031.calculate_clamped_lod(_1031Smplr, _18050);
                    _5200.y = _1031.calculate_unclamped_lod(_1031Smplr, _18050);
                    float _5222 = powr(1.0 + (_1055._m11 * _5168.w), 4.0);
                    _19219 = fast::normalize(float3x3(_3964._m4, _3964._m5, _3964._m3) * (((_1031.sample(_1031Smplr, _5131.xy, uint(rint(_5131.z))).xyz * 2.0) - float3(1.0)) * _5142));
                    _19218 = float4(_17376.xyz * powr((_5222 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875), _5222 * fast::min(1.0 / (1.0 + (_5222 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5131.xy, uint(rint(_5131.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5142), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5222 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5131.xy, uint(rint(_5131.z)), level(fast::max(1.0, _5200.x))).xyz * 2.0) - float3(1.0)) * _5142), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5293 = powr(fast::max(_19218.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _17391 = _19218;
                _17391.x = _5293.x;
                _17391.y = _5293.y;
                _17391.z = _5293.z;
                float _5301 = fract(sin(dot(_3964._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5011 = sin(_5301);
                float _5013 = cos(_5301);
                float3 _5416 = fast::normalize(_3964._m1);
                float _5437 = 0.5 * _5416.z;
                float4 _5475 = _1489.sample(_1489Smplr, _3964._m7);
                float4 _5482 = _1489.sample(_1489Smplr, _3964._m7);
                float _5447 = fast::max(0.25, _5475.y) * (1.0 - (_5482.x * _354._m16));
                float3 _19221;
                _19221 = float3(0.0);
                for (int _19220 = 0; _19220 < _354._m27; )
                {
                    float3 _5535 = (_354._m29[_19220]._m1.xyz * _354._m29[_19220]._m1.w) * _354._m13;
                    _19221 += (powr(fast::max(mix(float3(dot(_5535, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5535, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19220]._m0.z, 0.0));
                    _19220++;
                    continue;
                }
                float3 _5470 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _5416, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _5447, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5437)) + (((_19221 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5447), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5437));
                float3 _19233;
                float3 _19236;
                if (_354._m23 == 0)
                {
                    int3 _5576 = clamp(int3(floor(((_3964._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _5597 = ((((_5576.z * int(_354._m5._m3.y)) + _5576.y) * int(_354._m5._m3.x)) + _5576.x) * 2;
                    int _5603 = _5597 + 1;
                    float3 _19234;
                    float3 _19237;
                    _19237 = float3(0.0);
                    _19234 = float3(0.0);
                    float3 _19953;
                    float3 _19954;
                    for (int _19222 = 0; _19222 < _1400._m0[_5603]; _19237 = _19954, _19234 = _19953, _19222++)
                    {
                        int _5346 = _1400._m0[_5597] + _19222;
                        do
                        {
                            float3 _5643 = _3046._m1[_1417._m0[_5346]]._m0.xyz - _3964._m0;
                            float _5652 = fast::clamp(1.0 - (length(_5643) / _3046._m1[_1417._m0[_5346]]._m0.w), 0.0, 1.0);
                            if (_5652 <= 0.0)
                            {
                                _19954 = _19237;
                                _19953 = _19234;
                                break;
                            }
                            float3 _5666 = fast::normalize(_354._m2 * float4(_5643, 0.0)).xyz;
                            bool _5677 = _1055._m14 != 0;
                            float _5681 = dot(_5666, _19219);
                            float _19769;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _5677)
                            {
                                _19769 = abs(_5681);
                            }
                            else
                            {
                                _19769 = fast::max(0.0, _5681);
                            }
                            if ((_5652 * _19769) <= 0.0)
                            {
                                _19954 = _19237;
                                _19953 = _19234;
                                break;
                            }
                            float3 _5773 = (_3046._m1[_1417._m0[_5346]]._m1.xyz * _3046._m1[_1417._m0[_5346]]._m1.w) * _354._m13;
                            float3 _5786 = powr(fast::max(mix(float3(dot(_5773, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5773, float3(_354._m14)) * _5652, float3(0.0)), float3(2.2000000476837158203125));
                            float _19827;
                            do
                            {
                                if (_3046._m1[_1417._m0[_5346]]._m2.x < 0.0)
                                {
                                    _19827 = 1.0;
                                    break;
                                }
                                float2 _5849 = float2(int2(_2224.get_width(), _2224.get_height()));
                                float2 _5856 = _3046._m1[_1417._m0[_5346]]._m2 / _5849;
                                float3 _5866 = _3964._m0 - _3046._m1[_1417._m0[_5346]]._m0.xyz;
                                float _5878 = ((_3046._m1[_1417._m0[_5346]]._m0.w * 3.0) * (length(_5866) / _3046._m1[_1417._m0[_5346]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5900 = (_3964._m0 + ((_3964._m1 * _5878) * (1.0 - fast::max(dot(_3964._m1, fast::normalize(-_5866)), 0.0)))) - _3046._m1[_1417._m0[_5346]]._m0.xyz;
                                float _5906 = length(_5900) / _3046._m1[_1417._m0[_5346]]._m0.w;
                                float3 _6037 = abs(_5900);
                                float _6039 = _6037.x;
                                float _6041 = _6037.y;
                                bool _6042 = _6039 >= _6041;
                                bool _6050;
                                if (_6042)
                                {
                                    _6050 = _6039 >= _6037.z;
                                }
                                else
                                {
                                    _6050 = _6042;
                                }
                                int _19772;
                                if (_6050)
                                {
                                    _19772 = (_5900.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6076 = _6041 >= _6039;
                                    bool _6084;
                                    if (_6076)
                                    {
                                        _6084 = _6041 >= _6037.z;
                                    }
                                    else
                                    {
                                        _6084 = _6076;
                                    }
                                    int _19774;
                                    if (_6084)
                                    {
                                        _19774 = (_5900.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19774 = (_5900.z > 0.0) ? 4 : 5;
                                    }
                                    _19772 = _19774;
                                }
                                float3 _19777;
                                float3 _19782;
                                if (_19772 == 0)
                                {
                                    _19782 = float3(0.0, -1.0, 0.0);
                                    _19777 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19778;
                                    float3 _19783;
                                    if (_19772 == 1)
                                    {
                                        _19783 = float3(0.0, -1.0, 0.0);
                                        _19778 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19779;
                                        float3 _19784;
                                        if (_19772 == 2)
                                        {
                                            _19784 = float3(0.0, 0.0, 1.0);
                                            _19779 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6148 = _19772 == 3;
                                            float3 _19780;
                                            if (_6148)
                                            {
                                                _19780 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19780 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19772 == 4));
                                            }
                                            _19784 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6148));
                                            _19779 = _19780;
                                        }
                                        _19783 = _19784;
                                        _19778 = _19779;
                                    }
                                    _19782 = _19783;
                                    _19777 = _19778;
                                }
                                float2 _5918 = float2(0.5) / _5849;
                                float2 _5921 = _5856 + _5918;
                                float2 _5927 = (_5856 + float2(0.03125)) - _5918;
                                float _5934 = _5652 * fast::clamp(1.0 - (_3974 * 0.00048828125), 0.0, 1.0);
                                int _19787;
                                if (_5934 > 0.300000011920928955078125)
                                {
                                    _19787 = 1;
                                }
                                else
                                {
                                    _19787 = (_5934 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5947 = max(1, (_354._m18 / _19787));
                                float _19789;
                                _19789 = 0.0;
                                float _6021;
                                for (int _19788 = 0; _19788 < _5947; _19789 = _6021, _19788++)
                                {
                                    float3 _5993 = _5900 + (((_19777 * ((_5013 * _2491[_19788].x) - (_5011 * _2491[_19788].y))) - (_19782 * ((_5011 * _2491[_19788].x) + (_5013 * _2491[_19788].y)))) * _5878);
                                    float3 _6165 = abs(_5993);
                                    float _6167 = _6165.x;
                                    float _6169 = _6165.y;
                                    bool _6170 = _6167 >= _6169;
                                    bool _6178;
                                    if (_6170)
                                    {
                                        _6178 = _6167 >= _6165.z;
                                    }
                                    else
                                    {
                                        _6178 = _6170;
                                    }
                                    float _19790;
                                    float _19795;
                                    float _19800;
                                    int _19805;
                                    if (_6178)
                                    {
                                        bool _6184 = _5993.x > 0.0;
                                        float _19791;
                                        if (_6184)
                                        {
                                            _19791 = -_5993.z;
                                        }
                                        else
                                        {
                                            _19791 = _5993.z;
                                        }
                                        _19805 = _6184 ? 0 : 1;
                                        _19800 = _6167;
                                        _19795 = -_5993.y;
                                        _19790 = _19791;
                                    }
                                    else
                                    {
                                        bool _6204 = _6169 >= _6167;
                                        bool _6212;
                                        if (_6204)
                                        {
                                            _6212 = _6169 >= _6165.z;
                                        }
                                        else
                                        {
                                            _6212 = _6204;
                                        }
                                        float _19792;
                                        float _19797;
                                        float _19802;
                                        int _19807;
                                        if (_6212)
                                        {
                                            bool _6218 = _5993.y > 0.0;
                                            float _19798;
                                            if (_6218)
                                            {
                                                _19798 = _5993.z;
                                            }
                                            else
                                            {
                                                _19798 = -_5993.z;
                                            }
                                            _19807 = _6218 ? 2 : 3;
                                            _19802 = _6169;
                                            _19797 = _19798;
                                            _19792 = _5993.x;
                                        }
                                        else
                                        {
                                            bool _6236 = _5993.z > 0.0;
                                            float _19794;
                                            if (_6236)
                                            {
                                                _19794 = _5993.x;
                                            }
                                            else
                                            {
                                                _19794 = -_5993.x;
                                            }
                                            _19807 = _6236 ? 4 : 5;
                                            _19802 = _6165.z;
                                            _19797 = -_5993.y;
                                            _19792 = _19794;
                                        }
                                        _19805 = _19807;
                                        _19800 = _19802;
                                        _19795 = _19797;
                                        _19790 = _19792;
                                    }
                                    float2 _6261 = (float2(_19790, _19795) / float2(2.0 * _19800)) + float2(0.5);
                                    _6261.y = 1.0 - _6261.y;
                                    float3 _6017 = float3(fast::clamp(_5856 + (_6261 * float2(0.03125)), _5921, _5927), _5906);
                                    float _19810;
                                    do
                                    {
                                        if (_19805 == 0)
                                        {
                                            _19810 = _2224.sample_compare(_2224Smplr, _6017.xy, _5906);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19805 == 1)
                                            {
                                                _19810 = _2235.sample_compare(_2235Smplr, _6017.xy, _5906);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19805 == 2)
                                                {
                                                    _19810 = _2246.sample_compare(_2246Smplr, _6017.xy, _5906);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19805 == 3)
                                                    {
                                                        _19810 = _2257.sample_compare(_2257Smplr, _6017.xy, _5906);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19805 == 4)
                                                        {
                                                            _19810 = _2268.sample_compare(_2268Smplr, _6017.xy, _5906);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19810 = _2275.sample_compare(_2275Smplr, _6017.xy, _5906);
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
                                    _6021 = _19789 + _19810;
                                }
                                _19827 = _19789 / float(_5947);
                                break;
                            } while(false);
                            if (_19827 <= 0.0)
                            {
                                _19954 = _19237;
                                _19953 = _19234;
                                break;
                            }
                            bool _5714 = !_5677;
                            bool _5720;
                            if (_5714)
                            {
                                _5720 = _354._m19 != 0;
                            }
                            else
                            {
                                _5720 = _5714;
                            }
                            float _19940;
                            if (_5720)
                            {
                                float _19907;
                                do
                                {
                                    float3 _6355 = fast::normalize(float3(dot(_5666, _3964._m4), dot(_5666, _3964._m5), dot(_5666, _3964._m3)));
                                    float2 _6368 = ((_6355.xy / float2(fast::max(_6355.z, 0.100000001490116119384765625))) * _4620) * _4620;
                                    float _6374 = length(_6368) / exp2(_3981.y);
                                    float _6476 = fast::clamp((_6374 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6476 <= 0.0)
                                    {
                                        _19907 = 1.0;
                                        break;
                                    }
                                    float3 _6483 = float3(_18050, 1.0);
                                    float4 _6485 = _1031.sample(_1031Smplr, _6483.xy, uint(rint(_6483.z)), level(_3981.y));
                                    float _6486 = _6485.w;
                                    float _6387 = 1.0 - _6486;
                                    float _6390 = _6476 * _6387;
                                    float _6407 = fast::clamp(ceil(((_6374 * _6390) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _6424 = float3((_6368 * _6390) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _6387) / float3(_6407);
                                    float _19902;
                                    float3 _19905;
                                    _19905 = float3(_18050, _6486);
                                    _19902 = 0.0;
                                    int _19901 = 0;
                                    for (;;)
                                    {
                                        bool _6436 = _19901 < int(_6407);
                                        bool _6442;
                                        if (_6436)
                                        {
                                            _6442 = (_19902 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6442 = _6436;
                                        }
                                        if (_6442)
                                        {
                                            float3 _6446 = _19905 + _6424;
                                            float3 _6493 = float3(_6446.xy, 1.0);
                                            _19905 = _6446;
                                            _19902 = fast::max(_19902, _1031.sample(_1031Smplr, _6493.xy, uint(rint(_6493.z)), level(_3981.y)).w - _6446.z);
                                            _19901++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19907 = fast::clamp(1.0 - (_19902 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5727 = _19827 * _19907;
                                if (_5727 <= 0.0)
                                {
                                    _19954 = _19237;
                                    _19953 = _19234;
                                    break;
                                }
                                _19940 = _5727;
                            }
                            else
                            {
                                _19940 = _19827;
                            }
                            _19954 = _19237 + ((_5786 * _19769) * _19940);
                            _19953 = _19234 + (((_5786 * _19940) * _17391.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5666 + _3969), _19219)), _19218.w));
                            break;
                        } while(false);
                    }
                    _19236 = _19237;
                    _19233 = _19234;
                }
                else
                {
                    _19236 = float3(0.0);
                    _19233 = float3(0.0);
                }
                float3 _19232;
                float3 _19235;
                _19235 = _19236;
                _19232 = _19233;
                spvUnsafeArray<uint4, 4> _5314;
                float3 _20174;
                float3 _20175;
                for (int _19223 = 0; _19223 < _3076._m0; _19235 = _20175, _19232 = _20174, _19223++)
                {
                    _5314[0] = _3083._m1[0u];
                    _5314[1] = _3083._m1[1u];
                    _5314[2] = _3083._m1[2u];
                    _5314[3] = _3083._m1[3u];
                    if ((_5314[_19223 >> 7][(_19223 >> 5) & 3] & (1u << uint(_19223 & 31))) != 0u)
                    {
                        float3 _19736;
                        float3 _19737;
                        do
                        {
                            float3 _6569 = _3076._m1[_19223]._m0.xyz - _3964._m0;
                            float _6578 = fast::clamp(1.0 - (length(_6569) / _3076._m1[_19223]._m0.w), 0.0, 1.0);
                            if (_6578 <= 0.0)
                            {
                                _19737 = _19235;
                                _19736 = _19232;
                                break;
                            }
                            float3 _6592 = fast::normalize(_354._m2 * float4(_6569, 0.0)).xyz;
                            bool _6603 = _1055._m14 != 0;
                            float _6607 = dot(_6592, _19219);
                            float _19552;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _6603)
                            {
                                _19552 = abs(_6607);
                            }
                            else
                            {
                                _19552 = fast::max(0.0, _6607);
                            }
                            if ((_6578 * _19552) <= 0.0)
                            {
                                _19737 = _19235;
                                _19736 = _19232;
                                break;
                            }
                            float3 _6699 = (_3076._m1[_19223]._m1.xyz * _3076._m1[_19223]._m1.w) * _354._m13;
                            float3 _6712 = powr(fast::max(mix(float3(dot(_6699, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6699, float3(_354._m14)) * _6578, float3(0.0)), float3(2.2000000476837158203125));
                            float _19610;
                            do
                            {
                                if (_3076._m1[_19223]._m2.x < 0.0)
                                {
                                    _19610 = 1.0;
                                    break;
                                }
                                float2 _6775 = float2(int2(_2224.get_width(), _2224.get_height()));
                                float2 _6782 = _3076._m1[_19223]._m2 / _6775;
                                float3 _6792 = _3964._m0 - _3076._m1[_19223]._m0.xyz;
                                float _6804 = ((_3076._m1[_19223]._m0.w * 3.0) * (length(_6792) / _3076._m1[_19223]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6826 = (_3964._m0 + ((_3964._m1 * _6804) * (1.0 - fast::max(dot(_3964._m1, fast::normalize(-_6792)), 0.0)))) - _3076._m1[_19223]._m0.xyz;
                                float _6832 = length(_6826) / _3076._m1[_19223]._m0.w;
                                float3 _6963 = abs(_6826);
                                float _6965 = _6963.x;
                                float _6967 = _6963.y;
                                bool _6968 = _6965 >= _6967;
                                bool _6976;
                                if (_6968)
                                {
                                    _6976 = _6965 >= _6963.z;
                                }
                                else
                                {
                                    _6976 = _6968;
                                }
                                int _19555;
                                if (_6976)
                                {
                                    _19555 = (_6826.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7002 = _6967 >= _6965;
                                    bool _7010;
                                    if (_7002)
                                    {
                                        _7010 = _6967 >= _6963.z;
                                    }
                                    else
                                    {
                                        _7010 = _7002;
                                    }
                                    int _19557;
                                    if (_7010)
                                    {
                                        _19557 = (_6826.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19557 = (_6826.z > 0.0) ? 4 : 5;
                                    }
                                    _19555 = _19557;
                                }
                                float3 _19560;
                                float3 _19565;
                                if (_19555 == 0)
                                {
                                    _19565 = float3(0.0, -1.0, 0.0);
                                    _19560 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19561;
                                    float3 _19566;
                                    if (_19555 == 1)
                                    {
                                        _19566 = float3(0.0, -1.0, 0.0);
                                        _19561 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19562;
                                        float3 _19567;
                                        if (_19555 == 2)
                                        {
                                            _19567 = float3(0.0, 0.0, 1.0);
                                            _19562 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7074 = _19555 == 3;
                                            float3 _19563;
                                            if (_7074)
                                            {
                                                _19563 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19563 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19555 == 4));
                                            }
                                            _19567 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7074));
                                            _19562 = _19563;
                                        }
                                        _19566 = _19567;
                                        _19561 = _19562;
                                    }
                                    _19565 = _19566;
                                    _19560 = _19561;
                                }
                                float2 _6844 = float2(0.5) / _6775;
                                float2 _6847 = _6782 + _6844;
                                float2 _6853 = (_6782 + float2(0.03125)) - _6844;
                                float _6860 = _6578 * fast::clamp(1.0 - (_3974 * 0.00048828125), 0.0, 1.0);
                                int _19570;
                                if (_6860 > 0.300000011920928955078125)
                                {
                                    _19570 = 1;
                                }
                                else
                                {
                                    _19570 = (_6860 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6873 = max(1, (_354._m18 / _19570));
                                float _19572;
                                _19572 = 0.0;
                                float _6947;
                                for (int _19571 = 0; _19571 < _6873; _19572 = _6947, _19571++)
                                {
                                    float3 _6919 = _6826 + (((_19560 * ((_5013 * _2491[_19571].x) - (_5011 * _2491[_19571].y))) - (_19565 * ((_5011 * _2491[_19571].x) + (_5013 * _2491[_19571].y)))) * _6804);
                                    float3 _7091 = abs(_6919);
                                    float _7093 = _7091.x;
                                    float _7095 = _7091.y;
                                    bool _7096 = _7093 >= _7095;
                                    bool _7104;
                                    if (_7096)
                                    {
                                        _7104 = _7093 >= _7091.z;
                                    }
                                    else
                                    {
                                        _7104 = _7096;
                                    }
                                    float _19573;
                                    float _19578;
                                    float _19583;
                                    int _19588;
                                    if (_7104)
                                    {
                                        bool _7110 = _6919.x > 0.0;
                                        float _19574;
                                        if (_7110)
                                        {
                                            _19574 = -_6919.z;
                                        }
                                        else
                                        {
                                            _19574 = _6919.z;
                                        }
                                        _19588 = _7110 ? 0 : 1;
                                        _19583 = _7093;
                                        _19578 = -_6919.y;
                                        _19573 = _19574;
                                    }
                                    else
                                    {
                                        bool _7130 = _7095 >= _7093;
                                        bool _7138;
                                        if (_7130)
                                        {
                                            _7138 = _7095 >= _7091.z;
                                        }
                                        else
                                        {
                                            _7138 = _7130;
                                        }
                                        float _19575;
                                        float _19580;
                                        float _19585;
                                        int _19590;
                                        if (_7138)
                                        {
                                            bool _7144 = _6919.y > 0.0;
                                            float _19581;
                                            if (_7144)
                                            {
                                                _19581 = _6919.z;
                                            }
                                            else
                                            {
                                                _19581 = -_6919.z;
                                            }
                                            _19590 = _7144 ? 2 : 3;
                                            _19585 = _7095;
                                            _19580 = _19581;
                                            _19575 = _6919.x;
                                        }
                                        else
                                        {
                                            bool _7162 = _6919.z > 0.0;
                                            float _19577;
                                            if (_7162)
                                            {
                                                _19577 = _6919.x;
                                            }
                                            else
                                            {
                                                _19577 = -_6919.x;
                                            }
                                            _19590 = _7162 ? 4 : 5;
                                            _19585 = _7091.z;
                                            _19580 = -_6919.y;
                                            _19575 = _19577;
                                        }
                                        _19588 = _19590;
                                        _19583 = _19585;
                                        _19578 = _19580;
                                        _19573 = _19575;
                                    }
                                    float2 _7187 = (float2(_19573, _19578) / float2(2.0 * _19583)) + float2(0.5);
                                    _7187.y = 1.0 - _7187.y;
                                    float3 _6943 = float3(fast::clamp(_6782 + (_7187 * float2(0.03125)), _6847, _6853), _6832);
                                    float _19593;
                                    do
                                    {
                                        if (_19588 == 0)
                                        {
                                            _19593 = _2224.sample_compare(_2224Smplr, _6943.xy, _6832);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19588 == 1)
                                            {
                                                _19593 = _2235.sample_compare(_2235Smplr, _6943.xy, _6832);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19588 == 2)
                                                {
                                                    _19593 = _2246.sample_compare(_2246Smplr, _6943.xy, _6832);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19588 == 3)
                                                    {
                                                        _19593 = _2257.sample_compare(_2257Smplr, _6943.xy, _6832);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19588 == 4)
                                                        {
                                                            _19593 = _2268.sample_compare(_2268Smplr, _6943.xy, _6832);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19593 = _2275.sample_compare(_2275Smplr, _6943.xy, _6832);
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
                                    _6947 = _19572 + _19593;
                                }
                                _19610 = _19572 / float(_6873);
                                break;
                            } while(false);
                            if (_19610 <= 0.0)
                            {
                                _19737 = _19235;
                                _19736 = _19232;
                                break;
                            }
                            bool _6640 = !_6603;
                            bool _6646;
                            if (_6640)
                            {
                                _6646 = _354._m19 != 0;
                            }
                            else
                            {
                                _6646 = _6640;
                            }
                            float _19723;
                            if (_6646)
                            {
                                float _19690;
                                do
                                {
                                    float3 _7281 = fast::normalize(float3(dot(_6592, _3964._m4), dot(_6592, _3964._m5), dot(_6592, _3964._m3)));
                                    float2 _7294 = ((_7281.xy / float2(fast::max(_7281.z, 0.100000001490116119384765625))) * _4620) * _4620;
                                    float _7300 = length(_7294) / exp2(_3981.y);
                                    float _7402 = fast::clamp((_7300 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7402 <= 0.0)
                                    {
                                        _19690 = 1.0;
                                        break;
                                    }
                                    float3 _7409 = float3(_18050, 1.0);
                                    float4 _7411 = _1031.sample(_1031Smplr, _7409.xy, uint(rint(_7409.z)), level(_3981.y));
                                    float _7412 = _7411.w;
                                    float _7313 = 1.0 - _7412;
                                    float _7316 = _7402 * _7313;
                                    float _7333 = fast::clamp(ceil(((_7300 * _7316) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _7350 = float3((_7294 * _7316) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _7313) / float3(_7333);
                                    float _19685;
                                    float3 _19688;
                                    _19688 = float3(_18050, _7412);
                                    _19685 = 0.0;
                                    int _19684 = 0;
                                    for (;;)
                                    {
                                        bool _7362 = _19684 < int(_7333);
                                        bool _7368;
                                        if (_7362)
                                        {
                                            _7368 = (_19685 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7368 = _7362;
                                        }
                                        if (_7368)
                                        {
                                            float3 _7372 = _19688 + _7350;
                                            float3 _7419 = float3(_7372.xy, 1.0);
                                            _19688 = _7372;
                                            _19685 = fast::max(_19685, _1031.sample(_1031Smplr, _7419.xy, uint(rint(_7419.z)), level(_3981.y)).w - _7372.z);
                                            _19684++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19690 = fast::clamp(1.0 - (_19685 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6653 = _19610 * _19690;
                                if (_6653 <= 0.0)
                                {
                                    _19737 = _19235;
                                    _19736 = _19232;
                                    break;
                                }
                                _19723 = _6653;
                            }
                            else
                            {
                                _19723 = _19610;
                            }
                            _19737 = _19235 + ((_6712 * _19552) * _19723);
                            _19736 = _19232 + (((_6712 * _19723) * _17391.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6592 + _3969), _19219)), _19218.w));
                            break;
                        } while(false);
                        _20175 = _19737;
                        _20174 = _19736;
                    }
                    else
                    {
                        _20175 = _19235;
                        _20174 = _19232;
                    }
                }
                float3 _19286;
                do
                {
                    float4 _7542 = _1474.sample(_1474Smplr, _3964._m7);
                    float3 _7550 = ((_7542.xyz * 2.0) - float3(1.0)) * _354._m15;
                    float _7468 = length(_7550);
                    if (_7468 == 0.0)
                    {
                        _19286 = _19235;
                        break;
                    }
                    float _7494 = _7468 * ((dot(_3964._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _7550)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7494 == 0.0)
                    {
                        _19286 = _19235;
                        break;
                    }
                    float3 _7510 = (_3964._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                    float3 _7565 = floor(_7510);
                    float3 _7568 = _7510 - _7565;
                    float3 _7576 = (_7568 * _7568) * (float3(3.0) - (_7568 * 2.0));
                    float3 _7650 = fract(_7565 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7659 = _7650 + float3(dot(_7650, _7650.yxz + float3(19.1900005340576171875)));
                    float _7661 = _7659.x;
                    float _7663 = _7659.y;
                    float _7666 = _7659.z;
                    float3 _7693 = fract((_7565 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7702 = _7693 + float3(dot(_7693, _7693.yxz + float3(19.1900005340576171875)));
                    float _7704 = _7702.x;
                    float _7706 = _7702.y;
                    float _7709 = _7702.z;
                    float _7590 = _7576.x;
                    float3 _7736 = fract((_7565 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7745 = _7736 + float3(dot(_7736, _7736.yxz + float3(19.1900005340576171875)));
                    float _7747 = _7745.x;
                    float _7749 = _7745.y;
                    float _7752 = _7745.z;
                    float3 _7779 = fract((_7565 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7788 = _7779 + float3(dot(_7779, _7779.yxz + float3(19.1900005340576171875)));
                    float _7790 = _7788.x;
                    float _7792 = _7788.y;
                    float _7795 = _7788.z;
                    float _7608 = _7576.z;
                    float3 _7822 = fract((_7565 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7831 = _7822 + float3(dot(_7822, _7822.yxz + float3(19.1900005340576171875)));
                    float _7833 = _7831.x;
                    float _7835 = _7831.y;
                    float _7838 = _7831.z;
                    float3 _7865 = fract((_7565 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7874 = _7865 + float3(dot(_7865, _7865.yxz + float3(19.1900005340576171875)));
                    float _7876 = _7874.x;
                    float _7878 = _7874.y;
                    float _7881 = _7874.z;
                    float3 _7908 = fract((_7565 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7917 = _7908 + float3(dot(_7908, _7908.yxz + float3(19.1900005340576171875)));
                    float _7919 = _7917.x;
                    float _7921 = _7917.y;
                    float _7924 = _7917.z;
                    float3 _7951 = fract((_7565 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7960 = _7951 + float3(dot(_7951, _7951.yxz + float3(19.1900005340576171875)));
                    float _7962 = _7960.x;
                    float _7964 = _7960.y;
                    float _7967 = _7960.z;
                    float _7645 = mix(mix(mix(dot(_7568, float3(-1.0) + (fract(float3((_7661 + _7663) * _7666, (_7661 + _7666) * _7663, (_7663 + _7666) * _7661)) * 2.0)), dot(_7568 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7704 + _7706) * _7709, (_7704 + _7709) * _7706, (_7706 + _7709) * _7704)) * 2.0)), _7590), mix(dot(_7568 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7747 + _7749) * _7752, (_7747 + _7752) * _7749, (_7749 + _7752) * _7747)) * 2.0)), dot(_7568 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7790 + _7792) * _7795, (_7790 + _7795) * _7792, (_7792 + _7795) * _7790)) * 2.0)), _7590), _7608), mix(mix(dot(_7568 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7833 + _7835) * _7838, (_7833 + _7838) * _7835, (_7835 + _7838) * _7833)) * 2.0)), dot(_7568 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7876 + _7878) * _7881, (_7876 + _7881) * _7878, (_7878 + _7881) * _7876)) * 2.0)), _7590), mix(dot(_7568 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7919 + _7921) * _7924, (_7919 + _7924) * _7921, (_7921 + _7924) * _7919)) * 2.0)), dot(_7568 - float3(1.0), float3(-1.0) + (fract(float3((_7962 + _7964) * _7967, (_7962 + _7967) * _7964, (_7964 + _7967) * _7962)) * 2.0)), _7590), _7608), _7576.y);
                    _19286 = _19235 + fast::max(float3(0.0), ((_5470 + _19235) * _7494) * fast::clamp(powr(1.019999980926513671875 - abs(_7645), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8017 = (_1055._m7 & 112) != int(0u);
                bool _8021 = (_1055._m7 & 8) != int(0u);
                bool _8024 = _1055._m14 != 0;
                float _8162 = 1.0 - fast::clamp(_4997 * 0.001953125, 0.0, 1.0);
                float3 _19288;
                float3 _19289;
                _19289 = _19286;
                _19288 = _19232;
                float3 _20188;
                float3 _20189;
                float _20344;
                float _19427;
                for (int _19287 = 0; _19287 < _354._m27; _19427 = _20344, _19289 = _20189, _19288 = _20188, _19287++)
                {
                    float3 _8046 = fast::normalize(_354._m2 * float4(_354._m29[_19287]._m0.xyz, 0.0)).xyz;
                    float _8050 = dot(_8046, _19219);
                    float _19395;
                    if ((_8017 || _8021) || _8024)
                    {
                        _19395 = abs(_8050);
                    }
                    else
                    {
                        _19395 = fast::max(0.0, _8050);
                    }
                    if (_19395 <= 0.0)
                    {
                        _20344 = _19427;
                        _20189 = _19289;
                        _20188 = _19288;
                        continue;
                    }
                    float _19444;
                    if (_354._m29[_19287]._m5 > 0.0)
                    {
                        float _8206 = mix(1.0, _1666.sample(_1666Smplr, (((_3964._m0.xy + (_354._m41.xy * (_354._m41.z - _3964._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19287]._m5 * fast::clamp(1.0 - ((_3964._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        if (_8206 <= 0.0)
                        {
                            _20344 = _19427;
                            _20189 = _19289;
                            _20188 = _19288;
                            continue;
                        }
                        _19444 = _8206;
                    }
                    else
                    {
                        _19444 = 1.0;
                    }
                    float _19422;
                    do
                    {
                        if (_354._m29[_19287]._m3 == 0)
                        {
                            _19422 = 1.0;
                            break;
                        }
                        float2 _8258 = float2(1.0) / float2(int3(_1782.get_width(), _1782.get_height(), _1782.get_array_size()).xy);
                        bool _19414;
                        float _19423;
                        int _19398 = 0;
                        for (;;)
                        {
                            if (_19398 < _354._m29[_19287]._m3)
                            {
                                int _8341 = _19398 / 4;
                                int _8343 = spvSMod(_19398, 4);
                                float4 _8359 = _354._m29[_19287]._m7[_19398] * float4(_3964._m0 + (_5416 * _354._m29[_19287]._m2[_8341][_8343]), 1.0);
                                float _8362 = _8359.x * 0.5;
                                float _8363 = _8362 + 0.5;
                                float _8366 = _8359.y * 0.5;
                                float _8367 = 0.5 - _8366;
                                float _8369 = _8359.z;
                                float3 _8370 = float3(_8363, _8367, _8369);
                                float _8386 = _8258.x * 2.0;
                                float _8387 = fast::min(fast::min(_8363, _8367), fast::min(0.5 - _8362, _8366 + 0.5)) - _8386;
                                if ((isunordered(_8387, 0.0) || _8387 < 0.0))
                                {
                                    _19398++;
                                    continue;
                                }
                                float _8435 = float(_354._m29[_19287]._m4 + _19398);
                                int _19399;
                                float _19400;
                                _19400 = 0.0;
                                _19399 = -1;
                                float _19421;
                                for (; _19399 <= 1; _19400 = _19421, _19399++)
                                {
                                    _19421 = _19400;
                                    for (int _19419 = -1; _19419 <= 1; )
                                    {
                                        float4 _8462 = float4(_8370.xy + (float2(float(_19399), float(_19419)) * _8258), _8435, _8369);
                                        _19421 += _1782.sample_compare(_1782Smplr, _8462.xy, uint(rint(_8462.z)), _8369);
                                        _19419++;
                                        continue;
                                    }
                                }
                                float _8476 = _19400 * 0.111111111938953399658203125;
                                int _8407 = _19398 + 1;
                                bool _8413 = _354._m29[_19287]._m6 > 0.0;
                                float _19401;
                                if ((_8407 == _354._m29[_19287]._m3) && _8413)
                                {
                                    _19401 = mix(1.0, _8476, fast::clamp(_8387 / _354._m29[_19287]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19401 = _8476;
                                }
                                float _8283 = _8387 * 10.0;
                                bool _8285 = _8283 < 1.0;
                                bool _8292;
                                if (_8285)
                                {
                                    _8292 = _8407 < _354._m29[_19287]._m3;
                                }
                                else
                                {
                                    _8292 = _8285;
                                }
                                float _19411;
                                if (_8292)
                                {
                                    float4 _8501 = _354._m29[_19287]._m7[_8407] * float4(_3964._m0 + (_5416 * _354._m29[_19287]._m2[_8407 / 4][spvSMod(_8407, 4)]), 1.0);
                                    float _8504 = _8501.x * 0.5;
                                    float _8505 = _8504 + 0.5;
                                    float _8508 = _8501.y * 0.5;
                                    float _8509 = 0.5 - _8508;
                                    float _8511 = _8501.z;
                                    float3 _8512 = float3(_8505, _8509, _8511);
                                    float _8529 = fast::min(fast::min(_8505, _8509), fast::min(0.5 - _8504, _8508 + 0.5)) - _8386;
                                    float _19412;
                                    if (_8529 >= 0.0)
                                    {
                                        float _8577 = float(_354._m29[_19287]._m4 + _8407);
                                        int _19406;
                                        float _19407;
                                        _19407 = 0.0;
                                        _19406 = -1;
                                        float _19418;
                                        for (; _19406 <= 1; _19407 = _19418, _19406++)
                                        {
                                            _19418 = _19407;
                                            for (int _19416 = -1; _19416 <= 1; )
                                            {
                                                float4 _8604 = float4(_8512.xy + (float2(float(_19406), float(_19416)) * _8258), _8577, _8511);
                                                _19418 += _1782.sample_compare(_1782Smplr, _8604.xy, uint(rint(_8604.z)), _8511);
                                                _19416++;
                                                continue;
                                            }
                                        }
                                        float _8618 = _19407 * 0.111111111938953399658203125;
                                        float _19408;
                                        if (((_19398 + 2) == _354._m29[_19287]._m3) && _8413)
                                        {
                                            _19408 = mix(1.0, _8618, fast::clamp(_8529 / _354._m29[_19287]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19408 = _8618;
                                        }
                                        _19412 = mix(_19408, _19401, _8283);
                                    }
                                    else
                                    {
                                        float _19413;
                                        if (_8413)
                                        {
                                            _19413 = mix(1.0, _19401, _8283);
                                        }
                                        else
                                        {
                                            _19413 = _19401;
                                        }
                                        _19412 = _19413;
                                    }
                                    _19411 = _19412;
                                }
                                else
                                {
                                    _19411 = _19401;
                                }
                                _19423 = _19411;
                                _19414 = true;
                                break;
                            }
                            else
                            {
                                _19423 = _19427;
                                _19414 = false;
                                break;
                            }
                        }
                        if (_19414)
                        {
                            _19422 = _19423;
                            break;
                        }
                        _19422 = 1.0;
                        break;
                    } while(false);
                    float _8092 = _19444 * _19422;
                    if (_8092 <= 0.0)
                    {
                        _20344 = _19422;
                        _20189 = _19289;
                        _20188 = _19288;
                        continue;
                    }
                    bool _8098 = !_8024;
                    bool _8104;
                    if (_8098)
                    {
                        _8104 = _354._m19 != 0;
                    }
                    else
                    {
                        _8104 = _8098;
                    }
                    bool _8110;
                    if (_8104)
                    {
                        _8110 = _4620 != 0.0;
                    }
                    else
                    {
                        _8110 = _8104;
                    }
                    float _19542;
                    if (_8110 && (_8162 > 0.0))
                    {
                        float _19497;
                        do
                        {
                            float3 _8656 = fast::normalize(float3(dot(_8046, _3964._m4), dot(_8046, _3964._m5), dot(_8046, _3964._m3)));
                            float2 _8669 = ((_8656.xy / float2(fast::max(_8656.z, 0.100000001490116119384765625))) * _4620) * _4620;
                            float _8675 = length(_8669) / exp2(_3981.y);
                            float _8777 = fast::clamp((_8675 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8777 <= 0.0)
                            {
                                _19497 = 1.0;
                                break;
                            }
                            float3 _8784 = float3(_18050, 1.0);
                            float4 _8786 = _1031.sample(_1031Smplr, _8784.xy, uint(rint(_8784.z)), level(_3981.y));
                            float _8787 = _8786.w;
                            float _8688 = 1.0 - _8787;
                            float _8691 = _8777 * _8688;
                            float _8708 = fast::clamp(ceil(((_8675 * _8691) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                            float3 _8725 = float3((_8669 * _8691) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _8688) / float3(_8708);
                            float _19492;
                            float3 _19495;
                            _19495 = float3(_18050, _8787);
                            _19492 = 0.0;
                            int _19491 = 0;
                            for (;;)
                            {
                                bool _8737 = _19491 < int(_8708);
                                bool _8743;
                                if (_8737)
                                {
                                    _8743 = (_19492 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8743 = _8737;
                                }
                                if (_8743)
                                {
                                    float3 _8747 = _19495 + _8725;
                                    float3 _8794 = float3(_8747.xy, 1.0);
                                    _19495 = _8747;
                                    _19492 = fast::max(_19492, _1031.sample(_1031Smplr, _8794.xy, uint(rint(_8794.z)), level(_3981.y)).w - _8747.z);
                                    _19491++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _19497 = fast::clamp(1.0 - (_19492 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8122 = _8092 * mix(1.0, _19497, _8162);
                        if (_8122 <= 0.0)
                        {
                            _20344 = _19422;
                            _20189 = _19289;
                            _20188 = _19288;
                            continue;
                        }
                        _19542 = _8122;
                    }
                    else
                    {
                        _19542 = _8092;
                    }
                    float3 _8817 = (_354._m29[_19287]._m1.xyz * _354._m29[_19287]._m1.w) * _354._m13;
                    float3 _8830 = powr(fast::max(mix(float3(dot(_8817, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8817, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _20344 = _19422;
                    _20189 = _19289 + ((_8830 * _19395) * _19542);
                    _20188 = _19288 + (((_8830 * _19542) * _17391.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8046 + _3969), _19219)), _19218.w));
                }
                _19315 = _19219;
                _19311 = _17391;
                _19296 = _19288;
                _19291 = _19289;
                _19290 = _5470;
            }
            else
            {
                _19315 = _18002;
                _19311 = _18012;
                _19296 = float3(0.0);
                _19291 = float3(0.0);
                _19290 = float3(0.0);
            }
            float3 _19305;
            float3 _19306;
            float3 _19307;
            if (_4999 > 0.0)
            {
                float3 _5037 = float3(_4999);
                bool _8882;
                if (_3903)
                {
                    _8882 = (_1055._m7 & 120) == 0;
                }
                else
                {
                    _8882 = _3903;
                }
                float3 _8885 = fast::normalize(_3964._m1);
                float3 _19293;
                _19293 = float3(0.0);
                float3 _20190;
                for (int _19292 = 0; _19292 < _354._m27; _19293 = _20190, _19292++)
                {
                    float _8898 = dot(_354._m29[_19292]._m0.xyz, _8885);
                    float _19373;
                    if (_8882)
                    {
                        _19373 = fast::max(0.0, _8898);
                    }
                    else
                    {
                        _19373 = abs(_8898);
                    }
                    if (_19373 <= 0.0)
                    {
                        _20190 = _19293;
                        continue;
                    }
                    float _19375;
                    if (_354._m29[_19292]._m5 > 0.0)
                    {
                        _19375 = mix(1.0, _1666.sample(_1666Smplr, (((_3964._m0.xy + (_354._m41.xy * (_354._m41.z - _3964._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19292]._m5 * fast::clamp(1.0 - ((_3964._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19375 = 1.0;
                    }
                    float _19388;
                    if (_19375 > 0.0)
                    {
                        float _19378;
                        do
                        {
                            int _9014 = _354._m29[_19292]._m3 - 1;
                            if (_9014 < 0)
                            {
                                _19378 = 1.0;
                                break;
                            }
                            float4 _9095 = _354._m29[_19292]._m7[_9014] * float4(_3964._m0 + (_8885 * _354._m29[_19292]._m2[_9014 / 4][spvSMod(_9014, 4)]), 1.0);
                            float _9098 = _9095.x * 0.5;
                            float _9099 = _9098 + 0.5;
                            float _9102 = _9095.y * 0.5;
                            float _9103 = 0.5 - _9102;
                            float _9105 = _9095.z;
                            float _9123 = fast::min(fast::min(_9099, _9103), fast::min(0.5 - _9098, _9102 + 0.5)) - ((float2(1.0) / float2(int3(_1782.get_width(), _1782.get_height(), _1782.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9123, 0.0) || _9123 < 0.0))
                            {
                                _19378 = 1.0;
                                break;
                            }
                            float4 _9050 = float4(_9099, _9103, float(_354._m29[_19292]._m4 + _9014), _9105);
                            float _9052 = _1782.sample_compare(_1782Smplr, _9050.xy, uint(rint(_9050.z)), _9105);
                            float _19377;
                            if (_354._m29[_19292]._m6 > 0.0)
                            {
                                _19377 = mix(1.0, _9052, fast::clamp(_9123 / _354._m29[_19292]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19377 = _9052;
                            }
                            _19378 = _19377;
                            break;
                        } while(false);
                        _19388 = _19375 * _19378;
                    }
                    else
                    {
                        _19388 = _19375;
                    }
                    float3 _9145 = (_354._m29[_19292]._m1.xyz * _354._m29[_19292]._m1.w) * _354._m13;
                    _20190 = _19293 + ((powr(fast::max(mix(float3(dot(_9145, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9145, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19373) * _19388);
                }
                _19307 = mix(_19290, _3964._m9, _5037);
                _19306 = mix(_19291, _3964._m10 + _19293, _5037);
                _19305 = _19296 * (1.0 - _4999);
            }
            else
            {
                _19307 = _19290;
                _19306 = _19291;
                _19305 = _19296;
            }
            float4 _4039 = out.m_3898;
            float3 _9179 = powr(fast::max((powr(fast::max(_4039.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19307 + _19306)) + _19305, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3898.x = _9179.x;
            out.m_3898.y = _9179.y;
            out.m_3898.z = _9179.z;
            if ((_1055._m7 & 65536) != int(0u))
            {
                float4 _9184 = _1489.sample(_1489Smplr, _3964._m7);
                float3 _19358;
                do
                {
                    float _9216 = 1.0 - _4999;
                    if (_9216 <= 0.0)
                    {
                        _19358 = out.m_3898.xyz;
                        break;
                    }
                    float3 _9227 = float3(_18050, 2.0);
                    float4 _9228 = _1031.sample(_1031Smplr, _9227.xy, uint(rint(_9227.z)));
                    float3x3 _9241 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz));
                    float3 _9248 = _9241 * reflect(-_3969, _19315);
                    float _9330 = _9248.z;
                    float _9356 = fast::max(dot(_9248, _354._m31.xyz), 0.0);
                    float _9360 = 1.0 - abs(_9330);
                    float _19355;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _19355 = 0.0;
                            break;
                        }
                        float3 _9415 = fast::normalize(_9248);
                        float _9417 = _9415.z;
                        float _19354;
                        if (_9417 > 0.0)
                        {
                            float3 _9481 = -(_9241 * _354._m2[3].xyz);
                            float _9421 = _9481.z;
                            _19354 = fast::clamp((fast::max(_354._m35 - _9421, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9421, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_9417 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19354 = 1.0;
                        }
                        _19355 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _9417))) * mix(_19354, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _19357;
                    _19357 = float3(0.0);
                    for (int _19356 = 0; _19356 < _354._m27; )
                    {
                        float3 _9545 = (_354._m29[_19356]._m1.xyz * _354._m29[_19356]._m1.w) * _354._m13;
                        _19357 += (powr(fast::max(mix(float3(dot(_9545, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9545, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19356]._m0.z, 0.0));
                        _19356++;
                        continue;
                    }
                    float3 _9265 = mix(_19357 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_926.sample(_926Smplr, float3(-_9248.x, _9248.y, _9330), level(fast::clamp(7.0 - log2(_19311.w + 1.0), 0.0, 6.0))).xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9356 * _9356) * _9356) * _9356) * _9360) * _9360) + (0.5 * powr(_9356, 64.0)))), _354._m6.xyz, float3(fast::max(_19355, _354._m6.w * _354._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9330)));
                    float _9278 = 1.0 - fast::clamp(dot(_19315, _3969), 0.0, 1.0);
                    float _9281 = _9278 * _9278;
                    float3 _9286 = fast::clamp(powr(fast::max(_9228.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _19358 = powr(fast::max(powr(fast::max(out.m_3898.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_9286 + ((float3(1.0) - _9286) * ((_9281 * _9281) * _9278))) * mix(float3(dot(_9265, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9265, float3(0.1500000059604644775390625))) * powr(_9228.w, 4.0)) * (1.0 - (_9184.x * _354._m16))) * _9216), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3898.x = _19358.x;
                out.m_3898.y = _19358.y;
                out.m_3898.z = _19358.z;
            }
            float _9581 = _354._m6.w * _354._m34;
            float3 _9655 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
            float3 _9656 = -_9655;
            float _9608 = _9656.z;
            float _9612 = fast::min(_9608, _3964._m0.z);
            float _9616 = fast::max(_9608, _3964._m0.z);
            float _9619 = _9616 - _9612;
            float _19364;
            if (_9619 > 1.0)
            {
                _19364 = ((fast::min(_9616, _354._m35) - fast::min(_9612, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_9612, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_9616, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _9619;
            }
            else
            {
                _19364 = exp((-fast::max((0.5 * (_9612 + _9616)) - _354._m35, 0.0)) / _354._m37);
            }
            float4 _4084 = out.m_3898;
            float3 _4091 = mix(_4084.xyz, _354._m6.xyz, float3(_9581 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3974 * mix(_19364, 1.0, _354._m36))));
            out.m_3898.x = _4091.x;
            out.m_3898.y = _4091.y;
            out.m_3898.z = _4091.z;
            float _19369;
            do
            {
                if (_354._m6.w <= 0.0)
                {
                    _19369 = 0.0;
                    break;
                }
                float _19365;
                do
                {
                    if (_354._m28.y <= 0.0)
                    {
                        _19365 = 0.0;
                        break;
                    }
                    _19365 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_9656, _3964._m0));
                    break;
                } while(false);
                float _19368;
                do
                {
                    if (_354._m7.w <= 0.0)
                    {
                        _19368 = 0.0;
                        break;
                    }
                    float _19367;
                    _19367 = 0.0;
                    for (int _19366 = 0; _19366 < 16; )
                    {
                        float2 _9823 = mix(_9656.xy, _3964._m0.xy, float2((float(_19366) + 0.5) * 0.0625));
                        float2 _9834 = fast::min(_9823 - _354._m8.xy, _354._m8.zw - _9823);
                        _19367 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_9834.x, _9834.y)));
                        _19366++;
                        continue;
                    }
                    _19368 = 1.0 - exp(-(((_19367 * 0.375) * distance(_9656.xy, _3964._m0.xy)) / _354._m7.w));
                    break;
                } while(false);
                _19369 = _354._m6.w * fast::max(_19365, _19368);
                break;
            } while(false);
            if (_19369 > 0.0)
            {
                float4 _4107 = out.m_3898;
                float3 _9874 = fast::normalize(_3964._m0 + _9655);
                float4 _9908 = _926.sample(_926Smplr, float3(-_9874.x, _9874.yz));
                float _9931 = fast::max(dot(_9874, _354._m31.xyz), 0.0);
                float _9935 = 1.0 - abs(_9874.z);
                float _19371;
                do
                {
                    if (_354._m7.z <= 0.0)
                    {
                        _19371 = 0.0;
                        break;
                    }
                    float3 _9990 = fast::normalize(_9874);
                    float _9992 = _9990.z;
                    float _19370;
                    if (_9992 > 0.0)
                    {
                        _19370 = fast::clamp((fast::max(_354._m35 - _9608, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9608, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_9992 * _354._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19370 = 1.0;
                    }
                    _19371 = (_9581 * (1.0 - smoothstep(0.0, _354._m7.z, _9992))) * mix(_19370, 1.0, _354._m36);
                    break;
                } while(false);
                float3 _4115 = mix(_4107.xyz, mix((_9908.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9931 * _9931) * _9931) * _9931) * _9935) * _9935) + (0.5 * powr(_9931, 64.0)))), _354._m6.xyz, float3(fast::max(_19371, _354._m6.w * _354._m30.w))), float3(_19369));
                out.m_3898.x = _4115.x;
                out.m_3898.y = _4115.y;
                out.m_3898.z = _4115.z;
            }
        }
        else
        {
            bool _4128 = (_1055._m14 & 6291456) != 0;
            bool _4134;
            if (_4128)
            {
                _4134 = _3083._m2 >= 0;
            }
            else
            {
                _4134 = _4128;
            }
            bool _4142;
            if (_4134)
            {
                _4142 = _3083._m3 != 0;
            }
            else
            {
                _4142 = _4134;
            }
            float2 _18053;
            if (_4134)
            {
                _18053 = gl_FragCoord.xy / float2(_354._m0.zw);
            }
            else
            {
                _18053 = _18050;
            }
            float2 _18060;
            if (_4142)
            {
                float2 _17652 = _18053;
                _17652.x = 1.0 - _18053.x;
                _18060 = _17652;
            }
            else
            {
                _18060 = _18053;
            }
            bool _4174;
            if (_4134)
            {
                _4174 = (_1055._m14 & 16384) == 16384;
            }
            else
            {
                _4174 = _4134;
            }
            float2 _18061;
            if (_4174)
            {
                float3 _4180 = fast::normalize(_3964._m3);
                float3 _10077 = float3(_18050, 1.0);
                float4 _10078 = _1031.sample(_1031Smplr, _10077.xy, uint(rint(_10077.z)));
                float2 _4212 = (fast::normalize(float3x3(_3964._m4, _3964._m5, _4180) * (((_10078.xyz * 2.0) - float3(1.0)) * float3(_1055._m9, _1055._m9, 1.0))) - _4180).xy * _1055._m23;
                float _4215 = -_4212.y;
                float2 _17655 = _4212;
                _17655.y = _4215;
                float2 _18057;
                if (_4142)
                {
                    _18057 = float2(-_4212.x, _4215);
                }
                else
                {
                    _18057 = _17655;
                }
                _18061 = _18060 + _18057;
            }
            else
            {
                _18061 = _18060;
            }
            float2 _18066;
            if ((_1055._m14 & 32768) == 32768)
            {
                float4 _4258 = _4245.sample(_4245Smplr, (select(_18061, _3964._m6, bool2(_4134)) + float2((float(_354._m11) * _1055._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4264 = (_4258.xy - float2(0.5)) * _1055._m6.y;
                float2 _18067;
                if (_4134)
                {
                    float2 _4271 = dfdx(_3964._m6);
                    float2 _4275 = dfdy(_3964._m6);
                    float _4278 = _4271.x;
                    float _4280 = _4275.y;
                    float _4283 = _4275.x;
                    float _4285 = _4271.y;
                    float _4287 = (_4278 * _4280) - (_4283 * _4285);
                    float2 _18068;
                    if (abs(_4287) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4298 = _4264.x;
                        float _4303 = _4264.y;
                        float2 _4320 = float2((_4280 * _4298) - (_4283 * _4303), (_4278 * _4303) - (_4285 * _4298)) / float2(_4287);
                        float2 _18064;
                        if (_4142)
                        {
                            float2 _17673 = _4320;
                            _17673.x = -_4320.x;
                            _18064 = _17673;
                        }
                        else
                        {
                            _18064 = _4320;
                        }
                        _18068 = _18061 + (_18064 / float2(_354._m0.zw));
                    }
                    else
                    {
                        _18068 = _18061;
                    }
                    _18067 = _18068;
                }
                else
                {
                    _18067 = _18061 + _4264;
                }
                _18066 = _18067;
            }
            else
            {
                _18066 = _18061;
            }
            float4 _18072;
            if (_4134)
            {
                float3 _4350 = float3(_18066, float(_3083._m2));
                _18072 = float4(_3945.sample(_3945Smplr, _4350.xy, uint(rint(_4350.z))).xyz, 1.0);
            }
            else
            {
                float4 _18073;
                if ((_1055._m14 & 33554432) == 33554432)
                {
                    float3 _10148 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                    float3 _10149 = -_10148;
                    float3 _10104 = fast::normalize(_3964._m0 + _10148);
                    float3 _10109 = faceforward(fast::normalize(_3964._m1), _10104, _3964._m1);
                    float _10114 = fast::clamp(1.0 + dot(_10109, _10104), 0.0, 1.0);
                    float3 _10117 = reflect(_10104, _10109);
                    float4 _10165 = _926.sample(_926Smplr, float3(-_10117.x, _10117.yz));
                    float _10188 = fast::max(dot(_10117, _354._m31.xyz), 0.0);
                    float _10192 = 1.0 - abs(_10117.z);
                    float _18071;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18071 = 0.0;
                            break;
                        }
                        float3 _10247 = fast::normalize(_10117);
                        float _10249 = _10247.z;
                        float _18070;
                        if (_10249 > 0.0)
                        {
                            float _10253 = _10149.z;
                            _18070 = fast::clamp((fast::max(_354._m35 - _10253, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_10253, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_10249 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18070 = 1.0;
                        }
                        _18071 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _10249))) * mix(_18070, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _10176 = mix((_10165.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_10188 * _10188) * _10188) * _10188) * _10192) * _10192) + (0.5 * powr(_10188, 64.0)))), _354._m6.xyz, float3(fast::max(_18071, _354._m6.w * _354._m30.w)));
                    _18073 = float4(_10176, mix(0.07999999821186065673828125, 1.0, (((_10114 * _10114) * _10114) * _10114) * _10114));
                }
                else
                {
                    float4 _18069;
                    do
                    {
                        if ((_1055._m14 & 2048) == 2048)
                        {
                            _18069 = mix(_1210.sample(_1210Smplr, _18066), _1214.sample(_1214Smplr, _18066), float4(_1055._m21));
                            break;
                        }
                        _18069 = _1210.sample(_1210Smplr, _18066);
                        break;
                    } while(false);
                    _18073 = _18069;
                }
                _18072 = _18073;
            }
            float4 _4383 = _18072 * _3964._m8;
            float4 _18076;
            if (_354._m26 == 2)
            {
                float3 _18074;
                do
                {
                    int3 _10411 = clamp(int3(floor(((_3964._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _10438 = (((((_10411.z * int(_354._m5._m3.y)) + _10411.y) * int(_354._m5._m3.x)) + _10411.x) * 2) + 1;
                    if (_1400._m0[_10438] < 3)
                    {
                        _18074 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1400._m0[_10438] < 6)
                        {
                            _18074 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1400._m0[_10438] < 9)
                            {
                                _18074 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18074 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10360 = _18074 * (0.5 + dot(_4383.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17685 = _4383;
                _17685.x = _10360.x;
                _17685.y = _10360.y;
                _17685.z = _10360.z;
                _18076 = _17685;
            }
            else
            {
                _18076 = _4383;
            }
            out.m_3898 = _18076;
            if ((_1055._m14 & 65536) == 65536)
            {
                float _10457 = _3974 - _354._m17;
                float _10459 = fast::clamp(_10457 * 0.0078125, 0.0, 1.0);
                float3 _18455;
                float3 _18456;
                float3 _18461;
                if (_10459 < 1.0)
                {
                    float4 _18383;
                    float3 _18384;
                    if ((_1055._m14 & 131072) == 131072)
                    {
                        _18384 = fast::normalize(_3964._m3);
                        _18383 = float4(_18076.xyz, powr(1.0 + _1055._m11, 4.0));
                    }
                    else
                    {
                        float3 _10591 = float3(_18050, 1.0);
                        float3 _10602 = float3(_1055._m9, _1055._m9, 1.0);
                        float3 _10627 = float3(_18050, 2.0);
                        float4 _10628 = _1031.sample(_1031Smplr, _10627.xy, uint(rint(_10627.z)));
                        float3 _10633 = _10628.xyz * _1055._m10;
                        float4 _17691;
                        _17691.x = _10633.x;
                        _17691.y = _10633.y;
                        _17691.z = _10633.z;
                        float2 _10660;
                        _10660.x = _1031.calculate_clamped_lod(_1031Smplr, _18050);
                        _10660.y = _1031.calculate_unclamped_lod(_1031Smplr, _18050);
                        float _10682 = powr(1.0 + (_1055._m11 * _10628.w), 4.0);
                        _18384 = fast::normalize(float3x3(_3964._m4, _3964._m5, _3964._m3) * (((_1031.sample(_1031Smplr, _10591.xy, uint(rint(_10591.z))).xyz * 2.0) - float3(1.0)) * _10602));
                        _18383 = float4(_17691.xyz * powr((_10682 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875), _10682 * fast::min(1.0 / (1.0 + (_10682 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10591.xy, uint(rint(_10591.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10602), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10682 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10591.xy, uint(rint(_10591.z)), level(fast::max(1.0, _10660.x))).xyz * 2.0) - float3(1.0)) * _10602), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10753 = powr(fast::max(_18383.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17706;
                    _17706.x = _10753.x;
                    _17706.y = _10753.y;
                    _17706.z = _10753.z;
                    float _10761 = fract(sin(dot(_3964._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10471 = sin(_10761);
                    float _10473 = cos(_10761);
                    float3 _10876 = fast::normalize(_3964._m1);
                    float _10897 = 0.5 * _10876.z;
                    float4 _10935 = _1489.sample(_1489Smplr, _3964._m7);
                    float4 _10942 = _1489.sample(_1489Smplr, _3964._m7);
                    float _10907 = fast::max(0.25, _10935.y) * (1.0 - (_10942.x * _354._m16));
                    float3 _18386;
                    _18386 = float3(0.0);
                    for (int _18385 = 0; _18385 < _354._m27; )
                    {
                        float3 _10995 = (_354._m29[_18385]._m1.xyz * _354._m29[_18385]._m1.w) * _354._m13;
                        _18386 += (powr(fast::max(mix(float3(dot(_10995, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10995, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_18385]._m0.z, 0.0));
                        _18385++;
                        continue;
                    }
                    float3 _10930 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _10876, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _10907, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10897)) + (((_18386 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10907), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10897));
                    float3 _18398;
                    float3 _18401;
                    if (_354._m23 == 0)
                    {
                        int3 _11036 = clamp(int3(floor(((_3964._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                        int _11057 = ((((_11036.z * int(_354._m5._m3.y)) + _11036.y) * int(_354._m5._m3.x)) + _11036.x) * 2;
                        int _11063 = _11057 + 1;
                        float3 _18399;
                        float3 _18402;
                        _18402 = float3(0.0);
                        _18399 = float3(0.0);
                        float3 _19144;
                        float3 _19145;
                        for (int _18387 = 0; _18387 < _1400._m0[_11063]; _18402 = _19145, _18399 = _19144, _18387++)
                        {
                            int _10806 = _1400._m0[_11057] + _18387;
                            do
                            {
                                float3 _11103 = _3046._m1[_1417._m0[_10806]]._m0.xyz - _3964._m0;
                                float _11112 = fast::clamp(1.0 - (length(_11103) / _3046._m1[_1417._m0[_10806]]._m0.w), 0.0, 1.0);
                                if (_11112 <= 0.0)
                                {
                                    _19145 = _18402;
                                    _19144 = _18399;
                                    break;
                                }
                                float3 _11126 = fast::normalize(_354._m2 * float4(_11103, 0.0)).xyz;
                                bool _11137 = _1055._m14 != 0;
                                float _11141 = dot(_11126, _18384);
                                float _18960;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _11137)
                                {
                                    _18960 = abs(_11141);
                                }
                                else
                                {
                                    _18960 = fast::max(0.0, _11141);
                                }
                                if ((_11112 * _18960) <= 0.0)
                                {
                                    _19145 = _18402;
                                    _19144 = _18399;
                                    break;
                                }
                                float3 _11233 = (_3046._m1[_1417._m0[_10806]]._m1.xyz * _3046._m1[_1417._m0[_10806]]._m1.w) * _354._m13;
                                float3 _11246 = powr(fast::max(mix(float3(dot(_11233, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11233, float3(_354._m14)) * _11112, float3(0.0)), float3(2.2000000476837158203125));
                                float _19018;
                                do
                                {
                                    if (_3046._m1[_1417._m0[_10806]]._m2.x < 0.0)
                                    {
                                        _19018 = 1.0;
                                        break;
                                    }
                                    float2 _11309 = float2(int2(_2224.get_width(), _2224.get_height()));
                                    float2 _11316 = _3046._m1[_1417._m0[_10806]]._m2 / _11309;
                                    float3 _11326 = _3964._m0 - _3046._m1[_1417._m0[_10806]]._m0.xyz;
                                    float _11338 = ((_3046._m1[_1417._m0[_10806]]._m0.w * 3.0) * (length(_11326) / _3046._m1[_1417._m0[_10806]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11360 = (_3964._m0 + ((_3964._m1 * _11338) * (1.0 - fast::max(dot(_3964._m1, fast::normalize(-_11326)), 0.0)))) - _3046._m1[_1417._m0[_10806]]._m0.xyz;
                                    float _11366 = length(_11360) / _3046._m1[_1417._m0[_10806]]._m0.w;
                                    float3 _11497 = abs(_11360);
                                    float _11499 = _11497.x;
                                    float _11501 = _11497.y;
                                    bool _11502 = _11499 >= _11501;
                                    bool _11510;
                                    if (_11502)
                                    {
                                        _11510 = _11499 >= _11497.z;
                                    }
                                    else
                                    {
                                        _11510 = _11502;
                                    }
                                    int _18963;
                                    if (_11510)
                                    {
                                        _18963 = (_11360.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11536 = _11501 >= _11499;
                                        bool _11544;
                                        if (_11536)
                                        {
                                            _11544 = _11501 >= _11497.z;
                                        }
                                        else
                                        {
                                            _11544 = _11536;
                                        }
                                        int _18965;
                                        if (_11544)
                                        {
                                            _18965 = (_11360.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18965 = (_11360.z > 0.0) ? 4 : 5;
                                        }
                                        _18963 = _18965;
                                    }
                                    float3 _18968;
                                    float3 _18973;
                                    if (_18963 == 0)
                                    {
                                        _18973 = float3(0.0, -1.0, 0.0);
                                        _18968 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18969;
                                        float3 _18974;
                                        if (_18963 == 1)
                                        {
                                            _18974 = float3(0.0, -1.0, 0.0);
                                            _18969 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18970;
                                            float3 _18975;
                                            if (_18963 == 2)
                                            {
                                                _18975 = float3(0.0, 0.0, 1.0);
                                                _18970 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11608 = _18963 == 3;
                                                float3 _18971;
                                                if (_11608)
                                                {
                                                    _18971 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18971 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18963 == 4));
                                                }
                                                _18975 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11608));
                                                _18970 = _18971;
                                            }
                                            _18974 = _18975;
                                            _18969 = _18970;
                                        }
                                        _18973 = _18974;
                                        _18968 = _18969;
                                    }
                                    float2 _11378 = float2(0.5) / _11309;
                                    float2 _11381 = _11316 + _11378;
                                    float2 _11387 = (_11316 + float2(0.03125)) - _11378;
                                    float _11394 = _11112 * fast::clamp(1.0 - (_3974 * 0.00048828125), 0.0, 1.0);
                                    int _18978;
                                    if (_11394 > 0.300000011920928955078125)
                                    {
                                        _18978 = 1;
                                    }
                                    else
                                    {
                                        _18978 = (_11394 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11407 = max(1, (_354._m18 / _18978));
                                    float _18980;
                                    _18980 = 0.0;
                                    float _11481;
                                    for (int _18979 = 0; _18979 < _11407; _18980 = _11481, _18979++)
                                    {
                                        float3 _11453 = _11360 + (((_18968 * ((_10473 * _2491[_18979].x) - (_10471 * _2491[_18979].y))) - (_18973 * ((_10471 * _2491[_18979].x) + (_10473 * _2491[_18979].y)))) * _11338);
                                        float3 _11625 = abs(_11453);
                                        float _11627 = _11625.x;
                                        float _11629 = _11625.y;
                                        bool _11630 = _11627 >= _11629;
                                        bool _11638;
                                        if (_11630)
                                        {
                                            _11638 = _11627 >= _11625.z;
                                        }
                                        else
                                        {
                                            _11638 = _11630;
                                        }
                                        float _18981;
                                        float _18986;
                                        float _18991;
                                        int _18996;
                                        if (_11638)
                                        {
                                            bool _11644 = _11453.x > 0.0;
                                            float _18982;
                                            if (_11644)
                                            {
                                                _18982 = -_11453.z;
                                            }
                                            else
                                            {
                                                _18982 = _11453.z;
                                            }
                                            _18996 = _11644 ? 0 : 1;
                                            _18991 = _11627;
                                            _18986 = -_11453.y;
                                            _18981 = _18982;
                                        }
                                        else
                                        {
                                            bool _11664 = _11629 >= _11627;
                                            bool _11672;
                                            if (_11664)
                                            {
                                                _11672 = _11629 >= _11625.z;
                                            }
                                            else
                                            {
                                                _11672 = _11664;
                                            }
                                            float _18983;
                                            float _18988;
                                            float _18993;
                                            int _18998;
                                            if (_11672)
                                            {
                                                bool _11678 = _11453.y > 0.0;
                                                float _18989;
                                                if (_11678)
                                                {
                                                    _18989 = _11453.z;
                                                }
                                                else
                                                {
                                                    _18989 = -_11453.z;
                                                }
                                                _18998 = _11678 ? 2 : 3;
                                                _18993 = _11629;
                                                _18988 = _18989;
                                                _18983 = _11453.x;
                                            }
                                            else
                                            {
                                                bool _11696 = _11453.z > 0.0;
                                                float _18985;
                                                if (_11696)
                                                {
                                                    _18985 = _11453.x;
                                                }
                                                else
                                                {
                                                    _18985 = -_11453.x;
                                                }
                                                _18998 = _11696 ? 4 : 5;
                                                _18993 = _11625.z;
                                                _18988 = -_11453.y;
                                                _18983 = _18985;
                                            }
                                            _18996 = _18998;
                                            _18991 = _18993;
                                            _18986 = _18988;
                                            _18981 = _18983;
                                        }
                                        float2 _11721 = (float2(_18981, _18986) / float2(2.0 * _18991)) + float2(0.5);
                                        _11721.y = 1.0 - _11721.y;
                                        float3 _11477 = float3(fast::clamp(_11316 + (_11721 * float2(0.03125)), _11381, _11387), _11366);
                                        float _19001;
                                        do
                                        {
                                            if (_18996 == 0)
                                            {
                                                _19001 = _2224.sample_compare(_2224Smplr, _11477.xy, _11366);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18996 == 1)
                                                {
                                                    _19001 = _2235.sample_compare(_2235Smplr, _11477.xy, _11366);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18996 == 2)
                                                    {
                                                        _19001 = _2246.sample_compare(_2246Smplr, _11477.xy, _11366);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18996 == 3)
                                                        {
                                                            _19001 = _2257.sample_compare(_2257Smplr, _11477.xy, _11366);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18996 == 4)
                                                            {
                                                                _19001 = _2268.sample_compare(_2268Smplr, _11477.xy, _11366);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19001 = _2275.sample_compare(_2275Smplr, _11477.xy, _11366);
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
                                        _11481 = _18980 + _19001;
                                    }
                                    _19018 = _18980 / float(_11407);
                                    break;
                                } while(false);
                                if (_19018 <= 0.0)
                                {
                                    _19145 = _18402;
                                    _19144 = _18399;
                                    break;
                                }
                                bool _11174 = !_11137;
                                bool _11180;
                                if (_11174)
                                {
                                    _11180 = _354._m19 != 0;
                                }
                                else
                                {
                                    _11180 = _11174;
                                }
                                float _19131;
                                if (_11180)
                                {
                                    float _19098;
                                    do
                                    {
                                        float3 _11815 = fast::normalize(float3(dot(_11126, _3964._m4), dot(_11126, _3964._m5), dot(_11126, _3964._m3)));
                                        float2 _11828 = ((_11815.xy / float2(fast::max(_11815.z, 0.100000001490116119384765625))) * _4620) * _4620;
                                        float _11834 = length(_11828) / exp2(_3981.y);
                                        float _11936 = fast::clamp((_11834 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11936 <= 0.0)
                                        {
                                            _19098 = 1.0;
                                            break;
                                        }
                                        float3 _11943 = float3(_18050, 1.0);
                                        float4 _11945 = _1031.sample(_1031Smplr, _11943.xy, uint(rint(_11943.z)), level(_3981.y));
                                        float _11946 = _11945.w;
                                        float _11847 = 1.0 - _11946;
                                        float _11850 = _11936 * _11847;
                                        float _11867 = fast::clamp(ceil(((_11834 * _11850) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _11884 = float3((_11828 * _11850) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _11847) / float3(_11867);
                                        float _19093;
                                        float3 _19096;
                                        _19096 = float3(_18050, _11946);
                                        _19093 = 0.0;
                                        int _19092 = 0;
                                        for (;;)
                                        {
                                            bool _11896 = _19092 < int(_11867);
                                            bool _11902;
                                            if (_11896)
                                            {
                                                _11902 = (_19093 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11902 = _11896;
                                            }
                                            if (_11902)
                                            {
                                                float3 _11906 = _19096 + _11884;
                                                float3 _11953 = float3(_11906.xy, 1.0);
                                                _19096 = _11906;
                                                _19093 = fast::max(_19093, _1031.sample(_1031Smplr, _11953.xy, uint(rint(_11953.z)), level(_3981.y)).w - _11906.z);
                                                _19092++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19098 = fast::clamp(1.0 - (_19093 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11187 = _19018 * _19098;
                                    if (_11187 <= 0.0)
                                    {
                                        _19145 = _18402;
                                        _19144 = _18399;
                                        break;
                                    }
                                    _19131 = _11187;
                                }
                                else
                                {
                                    _19131 = _19018;
                                }
                                _19145 = _18402 + ((_11246 * _18960) * _19131);
                                _19144 = _18399 + (((_11246 * _19131) * _17706.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11126 + _3969), _18384)), _18383.w));
                                break;
                            } while(false);
                        }
                        _18401 = _18402;
                        _18398 = _18399;
                    }
                    else
                    {
                        _18401 = float3(0.0);
                        _18398 = float3(0.0);
                    }
                    float3 _18397;
                    float3 _18400;
                    _18400 = _18401;
                    _18397 = _18398;
                    spvUnsafeArray<uint4, 4> _10774;
                    float3 _19994;
                    float3 _19995;
                    for (int _18388 = 0; _18388 < _3076._m0; _18400 = _19995, _18397 = _19994, _18388++)
                    {
                        _10774[0] = _3083._m1[0u];
                        _10774[1] = _3083._m1[1u];
                        _10774[2] = _3083._m1[2u];
                        _10774[3] = _3083._m1[3u];
                        if ((_10774[_18388 >> 7][(_18388 >> 5) & 3] & (1u << uint(_18388 & 31))) != 0u)
                        {
                            float3 _18927;
                            float3 _18928;
                            do
                            {
                                float3 _12029 = _3076._m1[_18388]._m0.xyz - _3964._m0;
                                float _12038 = fast::clamp(1.0 - (length(_12029) / _3076._m1[_18388]._m0.w), 0.0, 1.0);
                                if (_12038 <= 0.0)
                                {
                                    _18928 = _18400;
                                    _18927 = _18397;
                                    break;
                                }
                                float3 _12052 = fast::normalize(_354._m2 * float4(_12029, 0.0)).xyz;
                                bool _12063 = _1055._m14 != 0;
                                float _12067 = dot(_12052, _18384);
                                float _18743;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _12063)
                                {
                                    _18743 = abs(_12067);
                                }
                                else
                                {
                                    _18743 = fast::max(0.0, _12067);
                                }
                                if ((_12038 * _18743) <= 0.0)
                                {
                                    _18928 = _18400;
                                    _18927 = _18397;
                                    break;
                                }
                                float3 _12159 = (_3076._m1[_18388]._m1.xyz * _3076._m1[_18388]._m1.w) * _354._m13;
                                float3 _12172 = powr(fast::max(mix(float3(dot(_12159, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12159, float3(_354._m14)) * _12038, float3(0.0)), float3(2.2000000476837158203125));
                                float _18801;
                                do
                                {
                                    if (_3076._m1[_18388]._m2.x < 0.0)
                                    {
                                        _18801 = 1.0;
                                        break;
                                    }
                                    float2 _12235 = float2(int2(_2224.get_width(), _2224.get_height()));
                                    float2 _12242 = _3076._m1[_18388]._m2 / _12235;
                                    float3 _12252 = _3964._m0 - _3076._m1[_18388]._m0.xyz;
                                    float _12264 = ((_3076._m1[_18388]._m0.w * 3.0) * (length(_12252) / _3076._m1[_18388]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12286 = (_3964._m0 + ((_3964._m1 * _12264) * (1.0 - fast::max(dot(_3964._m1, fast::normalize(-_12252)), 0.0)))) - _3076._m1[_18388]._m0.xyz;
                                    float _12292 = length(_12286) / _3076._m1[_18388]._m0.w;
                                    float3 _12423 = abs(_12286);
                                    float _12425 = _12423.x;
                                    float _12427 = _12423.y;
                                    bool _12428 = _12425 >= _12427;
                                    bool _12436;
                                    if (_12428)
                                    {
                                        _12436 = _12425 >= _12423.z;
                                    }
                                    else
                                    {
                                        _12436 = _12428;
                                    }
                                    int _18746;
                                    if (_12436)
                                    {
                                        _18746 = (_12286.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12462 = _12427 >= _12425;
                                        bool _12470;
                                        if (_12462)
                                        {
                                            _12470 = _12427 >= _12423.z;
                                        }
                                        else
                                        {
                                            _12470 = _12462;
                                        }
                                        int _18748;
                                        if (_12470)
                                        {
                                            _18748 = (_12286.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18748 = (_12286.z > 0.0) ? 4 : 5;
                                        }
                                        _18746 = _18748;
                                    }
                                    float3 _18751;
                                    float3 _18756;
                                    if (_18746 == 0)
                                    {
                                        _18756 = float3(0.0, -1.0, 0.0);
                                        _18751 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18752;
                                        float3 _18757;
                                        if (_18746 == 1)
                                        {
                                            _18757 = float3(0.0, -1.0, 0.0);
                                            _18752 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18753;
                                            float3 _18758;
                                            if (_18746 == 2)
                                            {
                                                _18758 = float3(0.0, 0.0, 1.0);
                                                _18753 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12534 = _18746 == 3;
                                                float3 _18754;
                                                if (_12534)
                                                {
                                                    _18754 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18754 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18746 == 4));
                                                }
                                                _18758 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12534));
                                                _18753 = _18754;
                                            }
                                            _18757 = _18758;
                                            _18752 = _18753;
                                        }
                                        _18756 = _18757;
                                        _18751 = _18752;
                                    }
                                    float2 _12304 = float2(0.5) / _12235;
                                    float2 _12307 = _12242 + _12304;
                                    float2 _12313 = (_12242 + float2(0.03125)) - _12304;
                                    float _12320 = _12038 * fast::clamp(1.0 - (_3974 * 0.00048828125), 0.0, 1.0);
                                    int _18761;
                                    if (_12320 > 0.300000011920928955078125)
                                    {
                                        _18761 = 1;
                                    }
                                    else
                                    {
                                        _18761 = (_12320 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12333 = max(1, (_354._m18 / _18761));
                                    float _18763;
                                    _18763 = 0.0;
                                    float _12407;
                                    for (int _18762 = 0; _18762 < _12333; _18763 = _12407, _18762++)
                                    {
                                        float3 _12379 = _12286 + (((_18751 * ((_10473 * _2491[_18762].x) - (_10471 * _2491[_18762].y))) - (_18756 * ((_10471 * _2491[_18762].x) + (_10473 * _2491[_18762].y)))) * _12264);
                                        float3 _12551 = abs(_12379);
                                        float _12553 = _12551.x;
                                        float _12555 = _12551.y;
                                        bool _12556 = _12553 >= _12555;
                                        bool _12564;
                                        if (_12556)
                                        {
                                            _12564 = _12553 >= _12551.z;
                                        }
                                        else
                                        {
                                            _12564 = _12556;
                                        }
                                        float _18764;
                                        float _18769;
                                        float _18774;
                                        int _18779;
                                        if (_12564)
                                        {
                                            bool _12570 = _12379.x > 0.0;
                                            float _18765;
                                            if (_12570)
                                            {
                                                _18765 = -_12379.z;
                                            }
                                            else
                                            {
                                                _18765 = _12379.z;
                                            }
                                            _18779 = _12570 ? 0 : 1;
                                            _18774 = _12553;
                                            _18769 = -_12379.y;
                                            _18764 = _18765;
                                        }
                                        else
                                        {
                                            bool _12590 = _12555 >= _12553;
                                            bool _12598;
                                            if (_12590)
                                            {
                                                _12598 = _12555 >= _12551.z;
                                            }
                                            else
                                            {
                                                _12598 = _12590;
                                            }
                                            float _18766;
                                            float _18771;
                                            float _18776;
                                            int _18781;
                                            if (_12598)
                                            {
                                                bool _12604 = _12379.y > 0.0;
                                                float _18772;
                                                if (_12604)
                                                {
                                                    _18772 = _12379.z;
                                                }
                                                else
                                                {
                                                    _18772 = -_12379.z;
                                                }
                                                _18781 = _12604 ? 2 : 3;
                                                _18776 = _12555;
                                                _18771 = _18772;
                                                _18766 = _12379.x;
                                            }
                                            else
                                            {
                                                bool _12622 = _12379.z > 0.0;
                                                float _18768;
                                                if (_12622)
                                                {
                                                    _18768 = _12379.x;
                                                }
                                                else
                                                {
                                                    _18768 = -_12379.x;
                                                }
                                                _18781 = _12622 ? 4 : 5;
                                                _18776 = _12551.z;
                                                _18771 = -_12379.y;
                                                _18766 = _18768;
                                            }
                                            _18779 = _18781;
                                            _18774 = _18776;
                                            _18769 = _18771;
                                            _18764 = _18766;
                                        }
                                        float2 _12647 = (float2(_18764, _18769) / float2(2.0 * _18774)) + float2(0.5);
                                        _12647.y = 1.0 - _12647.y;
                                        float3 _12403 = float3(fast::clamp(_12242 + (_12647 * float2(0.03125)), _12307, _12313), _12292);
                                        float _18784;
                                        do
                                        {
                                            if (_18779 == 0)
                                            {
                                                _18784 = _2224.sample_compare(_2224Smplr, _12403.xy, _12292);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18779 == 1)
                                                {
                                                    _18784 = _2235.sample_compare(_2235Smplr, _12403.xy, _12292);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18779 == 2)
                                                    {
                                                        _18784 = _2246.sample_compare(_2246Smplr, _12403.xy, _12292);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18779 == 3)
                                                        {
                                                            _18784 = _2257.sample_compare(_2257Smplr, _12403.xy, _12292);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18779 == 4)
                                                            {
                                                                _18784 = _2268.sample_compare(_2268Smplr, _12403.xy, _12292);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18784 = _2275.sample_compare(_2275Smplr, _12403.xy, _12292);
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
                                        _12407 = _18763 + _18784;
                                    }
                                    _18801 = _18763 / float(_12333);
                                    break;
                                } while(false);
                                if (_18801 <= 0.0)
                                {
                                    _18928 = _18400;
                                    _18927 = _18397;
                                    break;
                                }
                                bool _12100 = !_12063;
                                bool _12106;
                                if (_12100)
                                {
                                    _12106 = _354._m19 != 0;
                                }
                                else
                                {
                                    _12106 = _12100;
                                }
                                float _18914;
                                if (_12106)
                                {
                                    float _18881;
                                    do
                                    {
                                        float3 _12741 = fast::normalize(float3(dot(_12052, _3964._m4), dot(_12052, _3964._m5), dot(_12052, _3964._m3)));
                                        float2 _12754 = ((_12741.xy / float2(fast::max(_12741.z, 0.100000001490116119384765625))) * _4620) * _4620;
                                        float _12760 = length(_12754) / exp2(_3981.y);
                                        float _12862 = fast::clamp((_12760 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12862 <= 0.0)
                                        {
                                            _18881 = 1.0;
                                            break;
                                        }
                                        float3 _12869 = float3(_18050, 1.0);
                                        float4 _12871 = _1031.sample(_1031Smplr, _12869.xy, uint(rint(_12869.z)), level(_3981.y));
                                        float _12872 = _12871.w;
                                        float _12773 = 1.0 - _12872;
                                        float _12776 = _12862 * _12773;
                                        float _12793 = fast::clamp(ceil(((_12760 * _12776) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _12810 = float3((_12754 * _12776) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _12773) / float3(_12793);
                                        float _18876;
                                        float3 _18879;
                                        _18879 = float3(_18050, _12872);
                                        _18876 = 0.0;
                                        int _18875 = 0;
                                        for (;;)
                                        {
                                            bool _12822 = _18875 < int(_12793);
                                            bool _12828;
                                            if (_12822)
                                            {
                                                _12828 = (_18876 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12828 = _12822;
                                            }
                                            if (_12828)
                                            {
                                                float3 _12832 = _18879 + _12810;
                                                float3 _12879 = float3(_12832.xy, 1.0);
                                                _18879 = _12832;
                                                _18876 = fast::max(_18876, _1031.sample(_1031Smplr, _12879.xy, uint(rint(_12879.z)), level(_3981.y)).w - _12832.z);
                                                _18875++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18881 = fast::clamp(1.0 - (_18876 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12113 = _18801 * _18881;
                                    if (_12113 <= 0.0)
                                    {
                                        _18928 = _18400;
                                        _18927 = _18397;
                                        break;
                                    }
                                    _18914 = _12113;
                                }
                                else
                                {
                                    _18914 = _18801;
                                }
                                _18928 = _18400 + ((_12172 * _18743) * _18914);
                                _18927 = _18397 + (((_12172 * _18914) * _17706.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12052 + _3969), _18384)), _18383.w));
                                break;
                            } while(false);
                            _19995 = _18928;
                            _19994 = _18927;
                        }
                        else
                        {
                            _19995 = _18400;
                            _19994 = _18397;
                        }
                    }
                    float3 _18451;
                    do
                    {
                        float4 _13002 = _1474.sample(_1474Smplr, _3964._m7);
                        float3 _13010 = ((_13002.xyz * 2.0) - float3(1.0)) * _354._m15;
                        float _12928 = length(_13010);
                        if (_12928 == 0.0)
                        {
                            _18451 = _18400;
                            break;
                        }
                        float _12954 = _12928 * ((dot(_3964._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _13010)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12954 == 0.0)
                        {
                            _18451 = _18400;
                            break;
                        }
                        float3 _12970 = (_3964._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                        float3 _13025 = floor(_12970);
                        float3 _13028 = _12970 - _13025;
                        float3 _13036 = (_13028 * _13028) * (float3(3.0) - (_13028 * 2.0));
                        float3 _13110 = fract(_13025 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13119 = _13110 + float3(dot(_13110, _13110.yxz + float3(19.1900005340576171875)));
                        float _13121 = _13119.x;
                        float _13123 = _13119.y;
                        float _13126 = _13119.z;
                        float3 _13153 = fract((_13025 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13162 = _13153 + float3(dot(_13153, _13153.yxz + float3(19.1900005340576171875)));
                        float _13164 = _13162.x;
                        float _13166 = _13162.y;
                        float _13169 = _13162.z;
                        float _13050 = _13036.x;
                        float3 _13196 = fract((_13025 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13205 = _13196 + float3(dot(_13196, _13196.yxz + float3(19.1900005340576171875)));
                        float _13207 = _13205.x;
                        float _13209 = _13205.y;
                        float _13212 = _13205.z;
                        float3 _13239 = fract((_13025 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13248 = _13239 + float3(dot(_13239, _13239.yxz + float3(19.1900005340576171875)));
                        float _13250 = _13248.x;
                        float _13252 = _13248.y;
                        float _13255 = _13248.z;
                        float _13068 = _13036.z;
                        float3 _13282 = fract((_13025 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13291 = _13282 + float3(dot(_13282, _13282.yxz + float3(19.1900005340576171875)));
                        float _13293 = _13291.x;
                        float _13295 = _13291.y;
                        float _13298 = _13291.z;
                        float3 _13325 = fract((_13025 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13334 = _13325 + float3(dot(_13325, _13325.yxz + float3(19.1900005340576171875)));
                        float _13336 = _13334.x;
                        float _13338 = _13334.y;
                        float _13341 = _13334.z;
                        float3 _13368 = fract((_13025 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13377 = _13368 + float3(dot(_13368, _13368.yxz + float3(19.1900005340576171875)));
                        float _13379 = _13377.x;
                        float _13381 = _13377.y;
                        float _13384 = _13377.z;
                        float3 _13411 = fract((_13025 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13420 = _13411 + float3(dot(_13411, _13411.yxz + float3(19.1900005340576171875)));
                        float _13422 = _13420.x;
                        float _13424 = _13420.y;
                        float _13427 = _13420.z;
                        float _13105 = mix(mix(mix(dot(_13028, float3(-1.0) + (fract(float3((_13121 + _13123) * _13126, (_13121 + _13126) * _13123, (_13123 + _13126) * _13121)) * 2.0)), dot(_13028 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13164 + _13166) * _13169, (_13164 + _13169) * _13166, (_13166 + _13169) * _13164)) * 2.0)), _13050), mix(dot(_13028 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13207 + _13209) * _13212, (_13207 + _13212) * _13209, (_13209 + _13212) * _13207)) * 2.0)), dot(_13028 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13250 + _13252) * _13255, (_13250 + _13255) * _13252, (_13252 + _13255) * _13250)) * 2.0)), _13050), _13068), mix(mix(dot(_13028 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13293 + _13295) * _13298, (_13293 + _13298) * _13295, (_13295 + _13298) * _13293)) * 2.0)), dot(_13028 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13336 + _13338) * _13341, (_13336 + _13341) * _13338, (_13338 + _13341) * _13336)) * 2.0)), _13050), mix(dot(_13028 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13379 + _13381) * _13384, (_13379 + _13384) * _13381, (_13381 + _13384) * _13379)) * 2.0)), dot(_13028 - float3(1.0), float3(-1.0) + (fract(float3((_13422 + _13424) * _13427, (_13422 + _13427) * _13424, (_13424 + _13427) * _13422)) * 2.0)), _13050), _13068), _13036.y);
                        _18451 = _18400 + fast::max(float3(0.0), ((_10930 + _18400) * _12954) * fast::clamp(powr(1.019999980926513671875 - abs(_13105), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13477 = (_1055._m7 & 112) != int(0u);
                    bool _13481 = (_1055._m7 & 8) != int(0u);
                    bool _13484 = _1055._m14 != 0;
                    float _13622 = 1.0 - fast::clamp(_10457 * 0.001953125, 0.0, 1.0);
                    float3 _18453;
                    float3 _18454;
                    _18454 = _18451;
                    _18453 = _18397;
                    float3 _20008;
                    float3 _20009;
                    float _20164;
                    float _18601;
                    for (int _18452 = 0; _18452 < _354._m27; _18601 = _20164, _18454 = _20009, _18453 = _20008, _18452++)
                    {
                        float3 _13506 = fast::normalize(_354._m2 * float4(_354._m29[_18452]._m0.xyz, 0.0)).xyz;
                        float _13510 = dot(_13506, _18384);
                        float _18569;
                        if ((_13477 || _13481) || _13484)
                        {
                            _18569 = abs(_13510);
                        }
                        else
                        {
                            _18569 = fast::max(0.0, _13510);
                        }
                        if (_18569 <= 0.0)
                        {
                            _20164 = _18601;
                            _20009 = _18454;
                            _20008 = _18453;
                            continue;
                        }
                        float _18635;
                        if (_354._m29[_18452]._m5 > 0.0)
                        {
                            float _13666 = mix(1.0, _1666.sample(_1666Smplr, (((_3964._m0.xy + (_354._m41.xy * (_354._m41.z - _3964._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18452]._m5 * fast::clamp(1.0 - ((_3964._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                            if (_13666 <= 0.0)
                            {
                                _20164 = _18601;
                                _20009 = _18454;
                                _20008 = _18453;
                                continue;
                            }
                            _18635 = _13666;
                        }
                        else
                        {
                            _18635 = 1.0;
                        }
                        float _18596;
                        do
                        {
                            if (_354._m29[_18452]._m3 == 0)
                            {
                                _18596 = 1.0;
                                break;
                            }
                            float2 _13718 = float2(1.0) / float2(int3(_1782.get_width(), _1782.get_height(), _1782.get_array_size()).xy);
                            bool _18588;
                            float _18597;
                            int _18572 = 0;
                            for (;;)
                            {
                                if (_18572 < _354._m29[_18452]._m3)
                                {
                                    int _13801 = _18572 / 4;
                                    int _13803 = spvSMod(_18572, 4);
                                    float4 _13819 = _354._m29[_18452]._m7[_18572] * float4(_3964._m0 + (_10876 * _354._m29[_18452]._m2[_13801][_13803]), 1.0);
                                    float _13822 = _13819.x * 0.5;
                                    float _13823 = _13822 + 0.5;
                                    float _13826 = _13819.y * 0.5;
                                    float _13827 = 0.5 - _13826;
                                    float _13829 = _13819.z;
                                    float3 _13830 = float3(_13823, _13827, _13829);
                                    float _13846 = _13718.x * 2.0;
                                    float _13847 = fast::min(fast::min(_13823, _13827), fast::min(0.5 - _13822, _13826 + 0.5)) - _13846;
                                    if ((isunordered(_13847, 0.0) || _13847 < 0.0))
                                    {
                                        _18572++;
                                        continue;
                                    }
                                    float _13895 = float(_354._m29[_18452]._m4 + _18572);
                                    int _18573;
                                    float _18574;
                                    _18574 = 0.0;
                                    _18573 = -1;
                                    float _18595;
                                    for (; _18573 <= 1; _18574 = _18595, _18573++)
                                    {
                                        _18595 = _18574;
                                        for (int _18593 = -1; _18593 <= 1; )
                                        {
                                            float4 _13922 = float4(_13830.xy + (float2(float(_18573), float(_18593)) * _13718), _13895, _13829);
                                            _18595 += _1782.sample_compare(_1782Smplr, _13922.xy, uint(rint(_13922.z)), _13829);
                                            _18593++;
                                            continue;
                                        }
                                    }
                                    float _13936 = _18574 * 0.111111111938953399658203125;
                                    int _13867 = _18572 + 1;
                                    bool _13873 = _354._m29[_18452]._m6 > 0.0;
                                    float _18575;
                                    if ((_13867 == _354._m29[_18452]._m3) && _13873)
                                    {
                                        _18575 = mix(1.0, _13936, fast::clamp(_13847 / _354._m29[_18452]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _18575 = _13936;
                                    }
                                    float _13743 = _13847 * 10.0;
                                    bool _13745 = _13743 < 1.0;
                                    bool _13752;
                                    if (_13745)
                                    {
                                        _13752 = _13867 < _354._m29[_18452]._m3;
                                    }
                                    else
                                    {
                                        _13752 = _13745;
                                    }
                                    float _18585;
                                    if (_13752)
                                    {
                                        float4 _13961 = _354._m29[_18452]._m7[_13867] * float4(_3964._m0 + (_10876 * _354._m29[_18452]._m2[_13867 / 4][spvSMod(_13867, 4)]), 1.0);
                                        float _13964 = _13961.x * 0.5;
                                        float _13965 = _13964 + 0.5;
                                        float _13968 = _13961.y * 0.5;
                                        float _13969 = 0.5 - _13968;
                                        float _13971 = _13961.z;
                                        float3 _13972 = float3(_13965, _13969, _13971);
                                        float _13989 = fast::min(fast::min(_13965, _13969), fast::min(0.5 - _13964, _13968 + 0.5)) - _13846;
                                        float _18586;
                                        if (_13989 >= 0.0)
                                        {
                                            float _14037 = float(_354._m29[_18452]._m4 + _13867);
                                            int _18580;
                                            float _18581;
                                            _18581 = 0.0;
                                            _18580 = -1;
                                            float _18592;
                                            for (; _18580 <= 1; _18581 = _18592, _18580++)
                                            {
                                                _18592 = _18581;
                                                for (int _18590 = -1; _18590 <= 1; )
                                                {
                                                    float4 _14064 = float4(_13972.xy + (float2(float(_18580), float(_18590)) * _13718), _14037, _13971);
                                                    _18592 += _1782.sample_compare(_1782Smplr, _14064.xy, uint(rint(_14064.z)), _13971);
                                                    _18590++;
                                                    continue;
                                                }
                                            }
                                            float _14078 = _18581 * 0.111111111938953399658203125;
                                            float _18582;
                                            if (((_18572 + 2) == _354._m29[_18452]._m3) && _13873)
                                            {
                                                _18582 = mix(1.0, _14078, fast::clamp(_13989 / _354._m29[_18452]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _18582 = _14078;
                                            }
                                            _18586 = mix(_18582, _18575, _13743);
                                        }
                                        else
                                        {
                                            float _18587;
                                            if (_13873)
                                            {
                                                _18587 = mix(1.0, _18575, _13743);
                                            }
                                            else
                                            {
                                                _18587 = _18575;
                                            }
                                            _18586 = _18587;
                                        }
                                        _18585 = _18586;
                                    }
                                    else
                                    {
                                        _18585 = _18575;
                                    }
                                    _18597 = _18585;
                                    _18588 = true;
                                    break;
                                }
                                else
                                {
                                    _18597 = _18601;
                                    _18588 = false;
                                    break;
                                }
                            }
                            if (_18588)
                            {
                                _18596 = _18597;
                                break;
                            }
                            _18596 = 1.0;
                            break;
                        } while(false);
                        float _13552 = _18635 * _18596;
                        if (_13552 <= 0.0)
                        {
                            _20164 = _18596;
                            _20009 = _18454;
                            _20008 = _18453;
                            continue;
                        }
                        bool _13558 = !_13484;
                        bool _13564;
                        if (_13558)
                        {
                            _13564 = _354._m19 != 0;
                        }
                        else
                        {
                            _13564 = _13558;
                        }
                        bool _13570;
                        if (_13564)
                        {
                            _13570 = _4620 != 0.0;
                        }
                        else
                        {
                            _13570 = _13564;
                        }
                        float _18733;
                        if (_13570 && (_13622 > 0.0))
                        {
                            float _18688;
                            do
                            {
                                float3 _14116 = fast::normalize(float3(dot(_13506, _3964._m4), dot(_13506, _3964._m5), dot(_13506, _3964._m3)));
                                float2 _14129 = ((_14116.xy / float2(fast::max(_14116.z, 0.100000001490116119384765625))) * _4620) * _4620;
                                float _14135 = length(_14129) / exp2(_3981.y);
                                float _14237 = fast::clamp((_14135 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14237 <= 0.0)
                                {
                                    _18688 = 1.0;
                                    break;
                                }
                                float3 _14244 = float3(_18050, 1.0);
                                float4 _14246 = _1031.sample(_1031Smplr, _14244.xy, uint(rint(_14244.z)), level(_3981.y));
                                float _14247 = _14246.w;
                                float _14148 = 1.0 - _14247;
                                float _14151 = _14237 * _14148;
                                float _14168 = fast::clamp(ceil(((_14135 * _14151) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                float3 _14185 = float3((_14129 * _14151) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _14148) / float3(_14168);
                                float _18683;
                                float3 _18686;
                                _18686 = float3(_18050, _14247);
                                _18683 = 0.0;
                                int _18682 = 0;
                                for (;;)
                                {
                                    bool _14197 = _18682 < int(_14168);
                                    bool _14203;
                                    if (_14197)
                                    {
                                        _14203 = (_18683 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14203 = _14197;
                                    }
                                    if (_14203)
                                    {
                                        float3 _14207 = _18686 + _14185;
                                        float3 _14254 = float3(_14207.xy, 1.0);
                                        _18686 = _14207;
                                        _18683 = fast::max(_18683, _1031.sample(_1031Smplr, _14254.xy, uint(rint(_14254.z)), level(_3981.y)).w - _14207.z);
                                        _18682++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18688 = fast::clamp(1.0 - (_18683 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13582 = _13552 * mix(1.0, _18688, _13622);
                            if (_13582 <= 0.0)
                            {
                                _20164 = _18596;
                                _20009 = _18454;
                                _20008 = _18453;
                                continue;
                            }
                            _18733 = _13582;
                        }
                        else
                        {
                            _18733 = _13552;
                        }
                        float3 _14277 = (_354._m29[_18452]._m1.xyz * _354._m29[_18452]._m1.w) * _354._m13;
                        float3 _14290 = powr(fast::max(mix(float3(dot(_14277, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14277, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _20164 = _18596;
                        _20009 = _18454 + ((_14290 * _18569) * _18733);
                        _20008 = _18453 + (((_14290 * _18733) * _17706.xyz) * powr(fast::max(0.0, dot(fast::normalize(_13506 + _3969), _18384)), _18383.w));
                    }
                    _18461 = _18453;
                    _18456 = _18454;
                    _18455 = _10930;
                }
                else
                {
                    _18461 = float3(0.0);
                    _18456 = float3(0.0);
                    _18455 = float3(0.0);
                }
                float3 _18470;
                float3 _18471;
                float3 _18472;
                if (_10459 > 0.0)
                {
                    float3 _10497 = float3(_10459);
                    bool _14342;
                    if (_3903)
                    {
                        _14342 = (_1055._m7 & 120) == 0;
                    }
                    else
                    {
                        _14342 = _3903;
                    }
                    float3 _14345 = fast::normalize(_3964._m1);
                    float3 _18458;
                    _18458 = float3(0.0);
                    float3 _20010;
                    for (int _18457 = 0; _18457 < _354._m27; _18458 = _20010, _18457++)
                    {
                        float _14358 = dot(_354._m29[_18457]._m0.xyz, _14345);
                        float _18547;
                        if (_14342)
                        {
                            _18547 = fast::max(0.0, _14358);
                        }
                        else
                        {
                            _18547 = abs(_14358);
                        }
                        if (_18547 <= 0.0)
                        {
                            _20010 = _18458;
                            continue;
                        }
                        float _18549;
                        if (_354._m29[_18457]._m5 > 0.0)
                        {
                            _18549 = mix(1.0, _1666.sample(_1666Smplr, (((_3964._m0.xy + (_354._m41.xy * (_354._m41.z - _3964._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18457]._m5 * fast::clamp(1.0 - ((_3964._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _18549 = 1.0;
                        }
                        float _18562;
                        if (_18549 > 0.0)
                        {
                            float _18552;
                            do
                            {
                                int _14474 = _354._m29[_18457]._m3 - 1;
                                if (_14474 < 0)
                                {
                                    _18552 = 1.0;
                                    break;
                                }
                                float4 _14555 = _354._m29[_18457]._m7[_14474] * float4(_3964._m0 + (_14345 * _354._m29[_18457]._m2[_14474 / 4][spvSMod(_14474, 4)]), 1.0);
                                float _14558 = _14555.x * 0.5;
                                float _14559 = _14558 + 0.5;
                                float _14562 = _14555.y * 0.5;
                                float _14563 = 0.5 - _14562;
                                float _14565 = _14555.z;
                                float _14583 = fast::min(fast::min(_14559, _14563), fast::min(0.5 - _14558, _14562 + 0.5)) - ((float2(1.0) / float2(int3(_1782.get_width(), _1782.get_height(), _1782.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14583, 0.0) || _14583 < 0.0))
                                {
                                    _18552 = 1.0;
                                    break;
                                }
                                float4 _14510 = float4(_14559, _14563, float(_354._m29[_18457]._m4 + _14474), _14565);
                                float _14512 = _1782.sample_compare(_1782Smplr, _14510.xy, uint(rint(_14510.z)), _14565);
                                float _18551;
                                if (_354._m29[_18457]._m6 > 0.0)
                                {
                                    _18551 = mix(1.0, _14512, fast::clamp(_14583 / _354._m29[_18457]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18551 = _14512;
                                }
                                _18552 = _18551;
                                break;
                            } while(false);
                            _18562 = _18549 * _18552;
                        }
                        else
                        {
                            _18562 = _18549;
                        }
                        float3 _14605 = (_354._m29[_18457]._m1.xyz * _354._m29[_18457]._m1.w) * _354._m13;
                        _20010 = _18458 + ((powr(fast::max(mix(float3(dot(_14605, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14605, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18547) * _18562);
                    }
                    _18472 = mix(_18455, _3964._m9, _10497);
                    _18471 = mix(_18456, _3964._m10 + _18458, _10497);
                    _18470 = _18461 * (1.0 - _10459);
                }
                else
                {
                    _18472 = _18455;
                    _18471 = _18456;
                    _18470 = _18461;
                }
                float4 _4434 = out.m_3898;
                float3 _14639 = powr(fast::max((powr(fast::max(_4434.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _18472 + _18471, float3(_1055._m19))) + (_18470 * _1055._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3898.x = _14639.x;
                out.m_3898.y = _14639.y;
                out.m_3898.z = _14639.z;
            }
            if ((_1055._m14 & 262144) == 262144)
            {
                float4 _4459 = out.m_3898;
                float3 _4461 = _4459.xyz + (_18076.xyz * _1055._m20);
                out.m_3898.x = _4461.x;
                out.m_3898.y = _4461.y;
                out.m_3898.z = _4461.z;
            }
            float4 _4469 = out.m_3898;
            float4 _18545;
            do
            {
                float _14767 = _354._m6.w * _354._m34;
                float3 _14841 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                float3 _14842 = -_14841;
                float _14794 = _14842.z;
                float _14798 = fast::min(_14794, _3964._m0.z);
                float _14802 = fast::max(_14794, _3964._m0.z);
                float _14805 = _14802 - _14798;
                float _18522;
                if (_14805 > 1.0)
                {
                    _18522 = ((fast::min(_14802, _354._m35) - fast::min(_14798, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_14798, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_14802, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _14805;
                }
                else
                {
                    _18522 = exp((-fast::max((0.5 * (_14798 + _14802)) - _354._m35, 0.0)) / _354._m37);
                }
                float _14781 = _14767 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3974 * mix(_18522, 1.0, _354._m36));
                float _18527;
                do
                {
                    if (_354._m6.w <= 0.0)
                    {
                        _18527 = 0.0;
                        break;
                    }
                    float _18523;
                    do
                    {
                        if (_354._m28.y <= 0.0)
                        {
                            _18523 = 0.0;
                            break;
                        }
                        _18523 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_14842, _3964._m0));
                        break;
                    } while(false);
                    float _18526;
                    do
                    {
                        if (_354._m7.w <= 0.0)
                        {
                            _18526 = 0.0;
                            break;
                        }
                        float _18525;
                        _18525 = 0.0;
                        for (int _18524 = 0; _18524 < 16; )
                        {
                            float2 _15009 = mix(_14842.xy, _3964._m0.xy, float2((float(_18524) + 0.5) * 0.0625));
                            float2 _15020 = fast::min(_15009 - _354._m8.xy, _354._m8.zw - _15009);
                            _18525 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_15020.x, _15020.y)));
                            _18524++;
                            continue;
                        }
                        _18526 = 1.0 - exp(-(((_18525 * 0.375) * distance(_14842.xy, _3964._m0.xy)) / _354._m7.w));
                        break;
                    } while(false);
                    _18527 = _354._m6.w * fast::max(_18523, _18526);
                    break;
                } while(false);
                float _18534;
                if ((_1055._m14 & 16777216) == 16777216)
                {
                    _18534 = 1.0 - smoothstep(_1055._m24, _1055._m25, _3974);
                }
                else
                {
                    _18534 = 1.0;
                }
                if ((_1055._m14 & 67108864) == 67108864)
                {
                    float3 _14681 = mix(_4469.xyz, _354._m6.xyz, float3(_14781));
                    float4 _17948;
                    _17948.x = _14681.x;
                    _17948.y = _14681.y;
                    _17948.z = _14681.z;
                    float3 _15060 = fast::normalize(_3964._m0 + _14841);
                    float4 _15094 = _926.sample(_926Smplr, float3(-_15060.x, _15060.yz));
                    float _15117 = fast::max(dot(_15060, _354._m31.xyz), 0.0);
                    float _15121 = 1.0 - abs(_15060.z);
                    float _18540;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18540 = 0.0;
                            break;
                        }
                        float3 _15176 = fast::normalize(_15060);
                        float _15178 = _15176.z;
                        float _18539;
                        if (_15178 > 0.0)
                        {
                            _18539 = fast::clamp((fast::max(_354._m35 - _14794, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14794, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15178 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18539 = 1.0;
                        }
                        _18540 = (_14767 * (1.0 - smoothstep(0.0, _354._m7.z, _15178))) * mix(_18539, 1.0, _354._m36);
                        break;
                    } while(false);
                    _18545 = float4(mix(_17948.xyz, mix((_15094.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15117 * _15117) * _15117) * _15117) * _15121) * _15121) + (0.5 * powr(_15117, 64.0)))), _354._m6.xyz, float3(fast::max(_18540, _354._m6.w * _354._m30.w))), float3(_18527)), _4469.w * _18534);
                    break;
                }
                float4 _18546;
                if (_1055._m26 < 0.0)
                {
                    float3 _14718 = mix(_4469.xyz, _354._m6.xyz, float3(_14781));
                    float4 _17970 = _4469;
                    _17970.x = _14718.x;
                    _17970.y = _14718.y;
                    _17970.z = _14718.z;
                    float3 _15261 = fast::normalize(_3964._m0 + _14841);
                    float4 _15295 = _926.sample(_926Smplr, float3(-_15261.x, _15261.yz));
                    float _15318 = fast::max(dot(_15261, _354._m31.xyz), 0.0);
                    float _15322 = 1.0 - abs(_15261.z);
                    float _18536;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18536 = 0.0;
                            break;
                        }
                        float3 _15377 = fast::normalize(_15261);
                        float _15379 = _15377.z;
                        float _18535;
                        if (_15379 > 0.0)
                        {
                            _18535 = fast::clamp((fast::max(_354._m35 - _14794, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14794, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15379 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18535 = 1.0;
                        }
                        _18536 = (_14767 * (1.0 - smoothstep(0.0, _354._m7.z, _15379))) * mix(_18535, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _14731 = mix(_17970.xyz, mix((_15295.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15318 * _15318) * _15318) * _15318) * _15322) * _15322) + (0.5 * powr(_15318, 64.0)))), _354._m6.xyz, float3(fast::max(_18536, _354._m6.w * _354._m30.w))), float3(_18527));
                    float4 _17983 = _17970;
                    _17983.x = _14731.x;
                    _17983.y = _14731.y;
                    _17983.z = _14731.z;
                    _18546 = _17983;
                }
                else
                {
                    _18546 = mix(float4(_1055._m26, _1055._m26, _1055._m26, _1055._m27), _4469, float4(((1.0 - _14781) * (1.0 - _18527)) * _18534));
                }
                _18545 = _18546;
                break;
            } while(false);
            out.m_3898 = _18545;
        }
        if (_354._m26 == 1)
        {
            float3 _19372;
            do
            {
                int3 _15506 = clamp(int3(floor(((_3964._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                int _15533 = (((((_15506.z * int(_354._m5._m3.y)) + _15506.y) * int(_354._m5._m3.x)) + _15506.x) * 2) + 1;
                if (_1400._m0[_15533] < 3)
                {
                    _19372 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1400._m0[_15533] < 6)
                    {
                        _19372 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1400._m0[_15533] < 9)
                        {
                            _19372 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19372 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3898.x = _19372.x;
            out.m_3898.y = _19372.y;
            out.m_3898.z = _19372.z;
        }
        break;
    } while(false);
    return out;
}


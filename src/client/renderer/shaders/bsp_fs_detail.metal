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

struct _368
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _373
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

struct _375
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _368 _m5;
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
    _373 _m29[2];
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
};

struct _1421
{
    int _m0[1];
};

struct _1438
{
    int _m0[1];
};

struct _3954
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3956
{
    int _m0;
    _3954 _m1[1];
};

struct _3986
{
    int _m0;
    _3954 _m1[1];
};

struct _3993
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _34858 = {};
constant float3 _34862 = {};
constant float4 _34872 = {};
constant float4 _37668 = {};

constant spvUnsafeArray<float2, 16> _3407 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_4862 [[color(0)]];
    float m_5008 [[color(1)]];
};

struct main0_in
{
    float3 m_4830_m0 [[user(locn0)]];
    float3 m_4830_m1 [[user(locn1)]];
    float3 m_4830_m2 [[user(locn2)]];
    float3 m_4830_m3 [[user(locn3)]];
    float3 m_4830_m4 [[user(locn4)]];
    float3 m_4830_m5 [[user(locn5)]];
    float2 m_4830_m6 [[user(locn6)]];
    float3 m_4830_m7 [[user(locn7)]];
    float4 m_4830_m8 [[user(locn8)]];
    float3 m_4830_m9 [[user(locn9)]];
    float3 m_4830_m10 [[user(locn10)]];
    float m_4830_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _375& _377 [[buffer(0)]], constant _3993& _3995 [[buffer(1)]], constant _1076& _1078 [[buffer(2)]], const device _3956& _3958 [[buffer(3)]], const device _3986& _3988 [[buffer(4)]], const device _1421& _1423 [[buffer(5)]], const device _1438& _1440 [[buffer(6)]], texture2d_array<float> _1054 [[texture(0)]], depth2d<float> _3142 [[texture(1)]], depth2d<float> _3153 [[texture(2)]], depth2d<float> _3164 [[texture(3)]], depth2d<float> _3175 [[texture(4)]], depth2d<float> _3186 [[texture(5)]], depth2d<float> _3193 [[texture(6)]], texture3d<float> _1497 [[texture(7)]], texture3d<float> _1512 [[texture(8)]], texturecube<float> _949 [[texture(9)]], texture2d<float> _1233 [[texture(10)]], texture2d<float> _1237 [[texture(11)]], texture2d<float> _4827 [[texture(12)]], texture2d_array<float> _5064 [[texture(13)]], depth2d_array<float> _2702 [[texture(14)]], texture2d<float> _2586 [[texture(15)]], sampler _1054Smplr [[sampler(0)]], sampler _3142Smplr [[sampler(1)]], sampler _3153Smplr [[sampler(2)]], sampler _3164Smplr [[sampler(3)]], sampler _3175Smplr [[sampler(4)]], sampler _3186Smplr [[sampler(5)]], sampler _3193Smplr [[sampler(6)]], sampler _1497Smplr [[sampler(7)]], sampler _1512Smplr [[sampler(8)]], sampler _949Smplr [[sampler(9)]], sampler _1233Smplr [[sampler(10)]], sampler _1237Smplr [[sampler(11)]], sampler _4827Smplr [[sampler(12)]], sampler _5064Smplr [[sampler(13)]], sampler _2702Smplr [[sampler(14)]], sampler _2586Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _291 _4830 = {};
    _4830._m0 = in.m_4830_m0;
    _4830._m1 = in.m_4830_m1;
    _4830._m2 = in.m_4830_m2;
    _4830._m3 = in.m_4830_m3;
    _4830._m4 = in.m_4830_m4;
    _4830._m5 = in.m_4830_m5;
    _4830._m6 = in.m_4830_m6;
    _4830._m7 = in.m_4830_m7;
    _4830._m8 = in.m_4830_m8;
    _4830._m9 = in.m_4830_m9;
    _4830._m10 = in.m_4830_m10;
    _4830._m11 = in.m_4830_m11;
    do
    {
        out.m_5008 = gl_FragCoord.z;
        if (_377._m25 != 0)
        {
            out.m_4862 = float4(1.0);
            break;
        }
        bool _5022 = _1078._m14 == 0;
        bool _5030;
        if (_5022)
        {
            _5030 = (_1078._m7 & 24576) != 0;
        }
        else
        {
            _5030 = _5022;
        }
        bool _5037;
        if (_5030)
        {
            _5037 = (_1078._m7 & 112) == 0;
        }
        else
        {
            _5037 = _5030;
        }
        bool _5043;
        if (_5037)
        {
            _5043 = _3995._m2 >= 0;
        }
        else
        {
            _5043 = _5037;
        }
        if (_5043)
        {
            float2 _5054 = gl_FragCoord.xy / float2(_377._m0.zw);
            float2 _36863;
            if (_3995._m3 != 0)
            {
                float2 _31245 = _5054;
                _31245.x = 1.0 - _5054.x;
                _36863 = _31245;
            }
            else
            {
                _36863 = _5054;
            }
            float3 _5072 = float3(_36863, float(_3995._m2));
            out.m_4862 = float4(_5064.sample(_5064Smplr, _5072.xy, uint(rint(_5072.z))).xyz, 1.0);
            break;
        }
        float _5669;
        float3 _5083 = fast::normalize(-_4830._m2);
        float _5087 = length(_4830._m2);
        float2 _5092;
        _5092.x = _1054.calculate_clamped_lod(_1054Smplr, _4830._m6);
        _5092.y = _1054.calculate_unclamped_lod(_1054Smplr, _4830._m6);
        float2 _34910;
        do
        {
            _5669 = _1078._m12;
            if (_5669 == 0.0)
            {
                _34910 = _4830._m6;
                break;
            }
            float _5868 = 1.0 - fast::clamp((_5087 - _377._m17) * 0.001953125, 0.0, 1.0);
            if (_5868 <= 0.0)
            {
                _34910 = _4830._m6;
                break;
            }
            float3 _5701 = fast::normalize(_5083 * float3x3(_4830._m4, _4830._m5, _4830._m3));
            float2 _5714 = ((_5701.xy / float2(fast::max(_5701.z, 0.100000001490116119384765625))) * _5669) * _5669;
            float _5720 = length(_5714) / exp2(_5092.y);
            float _5724 = fast::clamp((_5720 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _5868;
            if (_5724 <= 0.0)
            {
                _34910 = _4830._m6;
                break;
            }
            float _5744 = fast::clamp(ceil(((_5720 * _5724) * 2.0) * _377._m20), 1.0, 64.0 * _377._m20);
            float2 _5754 = (_5714 * _5724) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy));
            float2 _5757 = _5754 / float2(_5744);
            float _5759 = 1.0 / _5744;
            float2 _5769 = _4830._m6 + (_5754 * (1.0 - _1078._m13));
            float3 _5893 = float3(_5769, 1.0);
            float _5886 = 1.0 - _1054.sample(_1054Smplr, _5893.xy, uint(rint(_5893.z)), level(_5092.y)).w;
            float _34896;
            float _34897;
            float _34900;
            float _34902;
            float2 _34906;
            float2 _34908;
            float2 _34908_copy;
            _34908 = _5769;
            _34906 = _5769;
            _34902 = 0.0;
            _34900 = _5886;
            _34897 = _5886;
            _34896 = 0.0;
            for (int _34895 = 0; (_34895 < int(_5744)) && (_34896 < _34897); )
            {
                float2 _5793 = _34908 - _5757;
                float3 _5911 = float3(_5793, 1.0);
                _34908_copy = _34908;
                _34908 = _5793;
                _34906 = _34908_copy;
                _34902 = _34896;
                _34900 = _34897;
                _34897 = 1.0 - _1054.sample(_1054Smplr, _5911.xy, uint(rint(_5911.z)), level(_5092.y)).w;
                _34896 += _5759;
                _34895++;
                continue;
            }
            float _34899;
            float _34901;
            float _34903;
            float _34904;
            float2 _34905;
            float2 _34907;
            _34907 = _34908;
            _34905 = _34906;
            _34904 = _34896;
            _34903 = _34897;
            _34901 = _34902;
            _34899 = _34900;
            for (int _34898 = 0; _34898 < _377._m22; )
            {
                float2 _5814 = _34905 + _34907;
                float2 _5815 = _5814 * 0.5;
                float _5818 = _34901 + _34904;
                float _5819 = _5818 * 0.5;
                float3 _5929 = float3(_5815, 1.0);
                float _5922 = 1.0 - _1054.sample(_1054Smplr, _5929.xy, uint(rint(_5929.z)), level(_5092.y)).w;
                bool _5826 = _5819 < _5922;
                bool2 _37670 = bool2(_5826);
                _34907 = select(_5815, _34907, _37670);
                _34905 = select(_34905, _5815, _37670);
                _34904 = _5826 ? _34904 : _5819;
                _34903 = _5826 ? _34903 : _5922;
                _34901 = _5826 ? _5819 : _34901;
                _34899 = _5826 ? _5922 : _34899;
                _34898++;
                continue;
            }
            float _5842 = _34899 - _34901;
            _34910 = mix(_34905, _34907, float2(fast::clamp(_5842 / fast::max(_5842 - (_34903 - _34904), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5022)
        {
            float3 _5939 = float3(_34910, 0.0);
            float4 _5940 = _1054.sample(_1054Smplr, _5939.xy, uint(rint(_5939.z)));
            float4 _35981;
            if (_377._m26 == 2)
            {
                float3 _35979;
                do
                {
                    int3 _6000 = clamp(int3(floor(((_4830._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                    int _6027 = (((((_6000.z * int(_377._m5._m3.y)) + _6000.y) * int(_377._m5._m3.x)) + _6000.x) * 2) + 1;
                    if (_1423._m0[_6027] < 3)
                    {
                        _35979 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1423._m0[_6027] < 6)
                        {
                            _35979 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1423._m0[_6027] < 9)
                            {
                                _35979 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _35979 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5949 = _35979 * (0.5 + dot(_5940.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _31251 = _5940;
                _31251.x = _5949.x;
                _31251.y = _5949.y;
                _31251.z = _5949.z;
                _35981 = _31251;
            }
            else
            {
                _35981 = _5940;
            }
            out.m_4862 = _35981;
            out.m_4862 *= _4830._m8;
            float _6046 = _5087 - _377._m17;
            float _6048 = fast::clamp(_6046 * 0.0078125, 0.0, 1.0);
            float3 _36093;
            float3 _36094;
            float3 _36099;
            float4 _36114;
            float3 _36118;
            if (_6048 < 1.0)
            {
                float4 _36021;
                float3 _36022;
                if ((_1078._m14 & 131072) == 131072)
                {
                    _36022 = fast::normalize(_4830._m3);
                    _36021 = float4(_35981.xyz, powr(1.0 + _1078._m11, 4.0));
                }
                else
                {
                    float3 _6180 = float3(_34910, 1.0);
                    float3 _6191 = float3(_1078._m9, _1078._m9, 1.0);
                    float3 _6216 = float3(_34910, 2.0);
                    float4 _6217 = _1054.sample(_1054Smplr, _6216.xy, uint(rint(_6216.z)));
                    float3 _6222 = _6217.xyz * _1078._m10;
                    float4 _31257;
                    _31257.x = _6222.x;
                    _31257.y = _6222.y;
                    _31257.z = _6222.z;
                    float2 _6249;
                    _6249.x = _1054.calculate_clamped_lod(_1054Smplr, _34910);
                    _6249.y = _1054.calculate_unclamped_lod(_1054Smplr, _34910);
                    float _6271 = powr(1.0 + (_1078._m11 * _6217.w), 4.0);
                    _36022 = fast::normalize(float3x3(_4830._m4, _4830._m5, _4830._m3) * (((_1054.sample(_1054Smplr, _6180.xy, uint(rint(_6180.z))).xyz * 2.0) - float3(1.0)) * _6191));
                    _36021 = float4(_31257.xyz * powr((_6271 + 8.0) / (powr(1.0 + _1078._m11, 4.0) + 8.0), 0.4545454680919647216796875), _6271 * fast::min(1.0 / (1.0 + (_6271 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _6180.xy, uint(rint(_6180.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _6191), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6271 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _6180.xy, uint(rint(_6180.z)), level(fast::max(1.0, _6249.x))).xyz * 2.0) - float3(1.0)) * _6191), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6342 = powr(fast::max(_36021.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _31272 = _36021;
                _31272.x = _6342.x;
                _31272.y = _6342.y;
                _31272.z = _6342.z;
                float _6350 = fract(sin(dot(_4830._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6060 = sin(_6350);
                float _6062 = cos(_6350);
                float3 _6465 = fast::normalize(_4830._m1);
                float _6486 = 0.5 * _6465.z;
                float4 _6524 = _1512.sample(_1512Smplr, _4830._m7);
                float4 _6531 = _1512.sample(_1512Smplr, _4830._m7);
                float _6496 = fast::max(0.25, _6524.y) * (1.0 - (_6531.x * _377._m16));
                float3 _36024;
                _36024 = float3(0.0);
                for (int _36023 = 0; _36023 < _377._m27; )
                {
                    float3 _6584 = (_377._m29[_36023]._m1.xyz * _377._m29[_36023]._m1.w) * _377._m13;
                    _36024 += (powr(fast::max(mix(float3(dot(_6584, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6584, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_377._m29[_36023]._m0.z, 0.0));
                    _36023++;
                    continue;
                }
                float3 _6519 = (powr(fast::max((powr(float3(2.0) + _949.sample(_949Smplr, _6465, level(6.0)).xyz, float3(2.0)) * float3(_377._m12)) * _6496, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6486)) + (((_36024 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6496), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6486));
                float3 _36036;
                float3 _36039;
                if (_377._m23 == 0)
                {
                    int3 _6625 = clamp(int3(floor(((_4830._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                    int _6646 = ((((_6625.z * int(_377._m5._m3.y)) + _6625.y) * int(_377._m5._m3.x)) + _6625.x) * 2;
                    int _6652 = _6646 + 1;
                    float3 _36037;
                    float3 _36040;
                    _36040 = float3(0.0);
                    _36037 = float3(0.0);
                    float3 _36831;
                    float3 _36832;
                    for (int _36025 = 0; _36025 < _1423._m0[_6652]; _36040 = _36832, _36037 = _36831, _36025++)
                    {
                        int _6395 = _1423._m0[_6646] + _36025;
                        do
                        {
                            float3 _6692 = _3958._m1[_1440._m0[_6395]]._m0.xyz - _4830._m0;
                            float _6701 = fast::clamp(1.0 - (length(_6692) / _3958._m1[_1440._m0[_6395]]._m0.w), 0.0, 1.0);
                            if (_6701 <= 0.0)
                            {
                                _36832 = _36040;
                                _36831 = _36037;
                                break;
                            }
                            float3 _6715 = fast::normalize(_377._m2 * float4(_6692, 0.0)).xyz;
                            bool _6726 = _1078._m14 != 0;
                            float _6730 = dot(_6715, _36022);
                            float _36647;
                            if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _6726)
                            {
                                _36647 = abs(_6730);
                            }
                            else
                            {
                                _36647 = fast::max(0.0, _6730);
                            }
                            if ((_6701 * _36647) <= 0.0)
                            {
                                _36832 = _36040;
                                _36831 = _36037;
                                break;
                            }
                            float3 _6822 = (_3958._m1[_1440._m0[_6395]]._m1.xyz * _3958._m1[_1440._m0[_6395]]._m1.w) * _377._m13;
                            float3 _6835 = powr(fast::max(mix(float3(dot(_6822, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6822, float3(_377._m14)) * _6701, float3(0.0)), float3(2.2000000476837158203125));
                            float _36705;
                            do
                            {
                                if (_3958._m1[_1440._m0[_6395]]._m2.x < 0.0)
                                {
                                    _36705 = 1.0;
                                    break;
                                }
                                float2 _6898 = float2(int2(_3142.get_width(), _3142.get_height()));
                                float2 _6905 = _3958._m1[_1440._m0[_6395]]._m2 / _6898;
                                float3 _6915 = _4830._m0 - _3958._m1[_1440._m0[_6395]]._m0.xyz;
                                float _6927 = ((_3958._m1[_1440._m0[_6395]]._m0.w * 3.0) * (length(_6915) / _3958._m1[_1440._m0[_6395]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6949 = (_4830._m0 + ((_4830._m1 * _6927) * (1.0 - fast::max(dot(_4830._m1, fast::normalize(-_6915)), 0.0)))) - _3958._m1[_1440._m0[_6395]]._m0.xyz;
                                float _6955 = length(_6949) / _3958._m1[_1440._m0[_6395]]._m0.w;
                                float3 _7086 = abs(_6949);
                                float _7088 = _7086.x;
                                float _7090 = _7086.y;
                                bool _7091 = _7088 >= _7090;
                                bool _7099;
                                if (_7091)
                                {
                                    _7099 = _7088 >= _7086.z;
                                }
                                else
                                {
                                    _7099 = _7091;
                                }
                                int _36650;
                                if (_7099)
                                {
                                    _36650 = (_6949.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7125 = _7090 >= _7088;
                                    bool _7133;
                                    if (_7125)
                                    {
                                        _7133 = _7090 >= _7086.z;
                                    }
                                    else
                                    {
                                        _7133 = _7125;
                                    }
                                    int _36652;
                                    if (_7133)
                                    {
                                        _36652 = (_6949.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _36652 = (_6949.z > 0.0) ? 4 : 5;
                                    }
                                    _36650 = _36652;
                                }
                                float3 _36655;
                                float3 _36660;
                                if (_36650 == 0)
                                {
                                    _36660 = float3(0.0, -1.0, 0.0);
                                    _36655 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _36656;
                                    float3 _36661;
                                    if (_36650 == 1)
                                    {
                                        _36661 = float3(0.0, -1.0, 0.0);
                                        _36656 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _36657;
                                        float3 _36662;
                                        if (_36650 == 2)
                                        {
                                            _36662 = float3(0.0, 0.0, 1.0);
                                            _36657 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7197 = _36650 == 3;
                                            float3 _36658;
                                            if (_7197)
                                            {
                                                _36658 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _36658 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_36650 == 4));
                                            }
                                            _36662 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7197));
                                            _36657 = _36658;
                                        }
                                        _36661 = _36662;
                                        _36656 = _36657;
                                    }
                                    _36660 = _36661;
                                    _36655 = _36656;
                                }
                                float2 _6967 = float2(0.5) / _6898;
                                float2 _6970 = _6905 + _6967;
                                float2 _6976 = (_6905 + float2(0.03125)) - _6967;
                                float _6983 = _6701 * fast::clamp(1.0 - (_5087 * 0.00048828125), 0.0, 1.0);
                                int _36665;
                                if (_6983 > 0.300000011920928955078125)
                                {
                                    _36665 = 1;
                                }
                                else
                                {
                                    _36665 = (_6983 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6996 = max(1, (_377._m18 / _36665));
                                float _36667;
                                _36667 = 0.0;
                                float _7070;
                                for (int _36666 = 0; _36666 < _6996; _36667 = _7070, _36666++)
                                {
                                    float3 _7042 = _6949 + (((_36655 * ((_6062 * _3407[_36666].x) - (_6060 * _3407[_36666].y))) - (_36660 * ((_6060 * _3407[_36666].x) + (_6062 * _3407[_36666].y)))) * _6927);
                                    float3 _7214 = abs(_7042);
                                    float _7216 = _7214.x;
                                    float _7218 = _7214.y;
                                    bool _7219 = _7216 >= _7218;
                                    bool _7227;
                                    if (_7219)
                                    {
                                        _7227 = _7216 >= _7214.z;
                                    }
                                    else
                                    {
                                        _7227 = _7219;
                                    }
                                    float _36668;
                                    float _36673;
                                    float _36678;
                                    int _36683;
                                    if (_7227)
                                    {
                                        bool _7233 = _7042.x > 0.0;
                                        float _36669;
                                        if (_7233)
                                        {
                                            _36669 = -_7042.z;
                                        }
                                        else
                                        {
                                            _36669 = _7042.z;
                                        }
                                        _36683 = _7233 ? 0 : 1;
                                        _36678 = _7216;
                                        _36673 = -_7042.y;
                                        _36668 = _36669;
                                    }
                                    else
                                    {
                                        bool _7253 = _7218 >= _7216;
                                        bool _7261;
                                        if (_7253)
                                        {
                                            _7261 = _7218 >= _7214.z;
                                        }
                                        else
                                        {
                                            _7261 = _7253;
                                        }
                                        float _36670;
                                        float _36675;
                                        float _36680;
                                        int _36685;
                                        if (_7261)
                                        {
                                            bool _7267 = _7042.y > 0.0;
                                            float _36676;
                                            if (_7267)
                                            {
                                                _36676 = _7042.z;
                                            }
                                            else
                                            {
                                                _36676 = -_7042.z;
                                            }
                                            _36685 = _7267 ? 2 : 3;
                                            _36680 = _7218;
                                            _36675 = _36676;
                                            _36670 = _7042.x;
                                        }
                                        else
                                        {
                                            bool _7285 = _7042.z > 0.0;
                                            float _36672;
                                            if (_7285)
                                            {
                                                _36672 = _7042.x;
                                            }
                                            else
                                            {
                                                _36672 = -_7042.x;
                                            }
                                            _36685 = _7285 ? 4 : 5;
                                            _36680 = _7214.z;
                                            _36675 = -_7042.y;
                                            _36670 = _36672;
                                        }
                                        _36683 = _36685;
                                        _36678 = _36680;
                                        _36673 = _36675;
                                        _36668 = _36670;
                                    }
                                    float2 _7310 = (float2(_36668, _36673) / float2(2.0 * _36678)) + float2(0.5);
                                    _7310.y = 1.0 - _7310.y;
                                    float3 _7066 = float3(fast::clamp(_6905 + (_7310 * float2(0.03125)), _6970, _6976), _6955);
                                    float _36688;
                                    do
                                    {
                                        if (_36683 == 0)
                                        {
                                            _36688 = _3142.sample_compare(_3142Smplr, _7066.xy, _6955);
                                            break;
                                        }
                                        else
                                        {
                                            if (_36683 == 1)
                                            {
                                                _36688 = _3153.sample_compare(_3153Smplr, _7066.xy, _6955);
                                                break;
                                            }
                                            else
                                            {
                                                if (_36683 == 2)
                                                {
                                                    _36688 = _3164.sample_compare(_3164Smplr, _7066.xy, _6955);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_36683 == 3)
                                                    {
                                                        _36688 = _3175.sample_compare(_3175Smplr, _7066.xy, _6955);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_36683 == 4)
                                                        {
                                                            _36688 = _3186.sample_compare(_3186Smplr, _7066.xy, _6955);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _36688 = _3193.sample_compare(_3193Smplr, _7066.xy, _6955);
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
                                    _7070 = _36667 + _36688;
                                }
                                _36705 = _36667 / float(_6996);
                                break;
                            } while(false);
                            if (_36705 <= 0.0)
                            {
                                _36832 = _36040;
                                _36831 = _36037;
                                break;
                            }
                            bool _6763 = !_6726;
                            bool _6769;
                            if (_6763)
                            {
                                _6769 = _377._m19 != 0;
                            }
                            else
                            {
                                _6769 = _6763;
                            }
                            float _36818;
                            if (_6769)
                            {
                                float _36785;
                                do
                                {
                                    float3 _7404 = fast::normalize(float3(dot(_6715, _4830._m4), dot(_6715, _4830._m5), dot(_6715, _4830._m3)));
                                    float2 _7417 = ((_7404.xy / float2(fast::max(_7404.z, 0.100000001490116119384765625))) * _5669) * _5669;
                                    float _7423 = length(_7417) / exp2(_5092.y);
                                    float _7525 = fast::clamp((_7423 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7525 <= 0.0)
                                    {
                                        _36785 = 1.0;
                                        break;
                                    }
                                    float3 _7532 = float3(_34910, 1.0);
                                    float4 _7534 = _1054.sample(_1054Smplr, _7532.xy, uint(rint(_7532.z)), level(_5092.y));
                                    float _7535 = _7534.w;
                                    float _7436 = 1.0 - _7535;
                                    float _7439 = _7525 * _7436;
                                    float _7456 = fast::clamp(ceil(((_7423 * _7439) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                    float3 _7473 = float3((_7417 * _7439) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _7436) / float3(_7456);
                                    float _36780;
                                    float3 _36783;
                                    _36783 = float3(_34910, _7535);
                                    _36780 = 0.0;
                                    int _36779 = 0;
                                    for (;;)
                                    {
                                        bool _7485 = _36779 < int(_7456);
                                        bool _7491;
                                        if (_7485)
                                        {
                                            _7491 = (_36780 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7491 = _7485;
                                        }
                                        if (_7491)
                                        {
                                            float3 _7495 = _36783 + _7473;
                                            float3 _7542 = float3(_7495.xy, 1.0);
                                            _36783 = _7495;
                                            _36780 = fast::max(_36780, _1054.sample(_1054Smplr, _7542.xy, uint(rint(_7542.z)), level(_5092.y)).w - _7495.z);
                                            _36779++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36785 = fast::clamp(1.0 - (_36780 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6776 = _36705 * _36785;
                                if (_6776 <= 0.0)
                                {
                                    _36832 = _36040;
                                    _36831 = _36037;
                                    break;
                                }
                                _36818 = _6776;
                            }
                            else
                            {
                                _36818 = _36705;
                            }
                            _36832 = _36040 + ((_6835 * _36647) * _36818);
                            _36831 = _36037 + (((_6835 * _36818) * _31272.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6715 + _5083), _36022)), _36021.w));
                            break;
                        } while(false);
                    }
                    _36039 = _36040;
                    _36036 = _36037;
                }
                else
                {
                    _36039 = float3(0.0);
                    _36036 = float3(0.0);
                }
                float3 _36035;
                float3 _36038;
                _36038 = _36039;
                _36035 = _36036;
                spvUnsafeArray<uint4, 4> _6363;
                float3 _37052;
                float3 _37053;
                for (int _36026 = 0; _36026 < _3988._m0; _36038 = _37053, _36035 = _37052, _36026++)
                {
                    _6363[0] = _3995._m1[0u];
                    _6363[1] = _3995._m1[1u];
                    _6363[2] = _3995._m1[2u];
                    _6363[3] = _3995._m1[3u];
                    if ((_6363[_36026 >> 7][(_36026 >> 5) & 3] & (1u << uint(_36026 & 31))) != 0u)
                    {
                        float3 _36614;
                        float3 _36615;
                        do
                        {
                            float3 _7618 = _3988._m1[_36026]._m0.xyz - _4830._m0;
                            float _7627 = fast::clamp(1.0 - (length(_7618) / _3988._m1[_36026]._m0.w), 0.0, 1.0);
                            if (_7627 <= 0.0)
                            {
                                _36615 = _36038;
                                _36614 = _36035;
                                break;
                            }
                            float3 _7641 = fast::normalize(_377._m2 * float4(_7618, 0.0)).xyz;
                            bool _7652 = _1078._m14 != 0;
                            float _7656 = dot(_7641, _36022);
                            float _36430;
                            if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _7652)
                            {
                                _36430 = abs(_7656);
                            }
                            else
                            {
                                _36430 = fast::max(0.0, _7656);
                            }
                            if ((_7627 * _36430) <= 0.0)
                            {
                                _36615 = _36038;
                                _36614 = _36035;
                                break;
                            }
                            float3 _7748 = (_3988._m1[_36026]._m1.xyz * _3988._m1[_36026]._m1.w) * _377._m13;
                            float3 _7761 = powr(fast::max(mix(float3(dot(_7748, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7748, float3(_377._m14)) * _7627, float3(0.0)), float3(2.2000000476837158203125));
                            float _36488;
                            do
                            {
                                if (_3988._m1[_36026]._m2.x < 0.0)
                                {
                                    _36488 = 1.0;
                                    break;
                                }
                                float2 _7824 = float2(int2(_3142.get_width(), _3142.get_height()));
                                float2 _7831 = _3988._m1[_36026]._m2 / _7824;
                                float3 _7841 = _4830._m0 - _3988._m1[_36026]._m0.xyz;
                                float _7853 = ((_3988._m1[_36026]._m0.w * 3.0) * (length(_7841) / _3988._m1[_36026]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7875 = (_4830._m0 + ((_4830._m1 * _7853) * (1.0 - fast::max(dot(_4830._m1, fast::normalize(-_7841)), 0.0)))) - _3988._m1[_36026]._m0.xyz;
                                float _7881 = length(_7875) / _3988._m1[_36026]._m0.w;
                                float3 _8012 = abs(_7875);
                                float _8014 = _8012.x;
                                float _8016 = _8012.y;
                                bool _8017 = _8014 >= _8016;
                                bool _8025;
                                if (_8017)
                                {
                                    _8025 = _8014 >= _8012.z;
                                }
                                else
                                {
                                    _8025 = _8017;
                                }
                                int _36433;
                                if (_8025)
                                {
                                    _36433 = (_7875.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8051 = _8016 >= _8014;
                                    bool _8059;
                                    if (_8051)
                                    {
                                        _8059 = _8016 >= _8012.z;
                                    }
                                    else
                                    {
                                        _8059 = _8051;
                                    }
                                    int _36435;
                                    if (_8059)
                                    {
                                        _36435 = (_7875.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _36435 = (_7875.z > 0.0) ? 4 : 5;
                                    }
                                    _36433 = _36435;
                                }
                                float3 _36438;
                                float3 _36443;
                                if (_36433 == 0)
                                {
                                    _36443 = float3(0.0, -1.0, 0.0);
                                    _36438 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _36439;
                                    float3 _36444;
                                    if (_36433 == 1)
                                    {
                                        _36444 = float3(0.0, -1.0, 0.0);
                                        _36439 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _36440;
                                        float3 _36445;
                                        if (_36433 == 2)
                                        {
                                            _36445 = float3(0.0, 0.0, 1.0);
                                            _36440 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8123 = _36433 == 3;
                                            float3 _36441;
                                            if (_8123)
                                            {
                                                _36441 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _36441 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_36433 == 4));
                                            }
                                            _36445 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8123));
                                            _36440 = _36441;
                                        }
                                        _36444 = _36445;
                                        _36439 = _36440;
                                    }
                                    _36443 = _36444;
                                    _36438 = _36439;
                                }
                                float2 _7893 = float2(0.5) / _7824;
                                float2 _7896 = _7831 + _7893;
                                float2 _7902 = (_7831 + float2(0.03125)) - _7893;
                                float _7909 = _7627 * fast::clamp(1.0 - (_5087 * 0.00048828125), 0.0, 1.0);
                                int _36448;
                                if (_7909 > 0.300000011920928955078125)
                                {
                                    _36448 = 1;
                                }
                                else
                                {
                                    _36448 = (_7909 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7922 = max(1, (_377._m18 / _36448));
                                float _36450;
                                _36450 = 0.0;
                                float _7996;
                                for (int _36449 = 0; _36449 < _7922; _36450 = _7996, _36449++)
                                {
                                    float3 _7968 = _7875 + (((_36438 * ((_6062 * _3407[_36449].x) - (_6060 * _3407[_36449].y))) - (_36443 * ((_6060 * _3407[_36449].x) + (_6062 * _3407[_36449].y)))) * _7853);
                                    float3 _8140 = abs(_7968);
                                    float _8142 = _8140.x;
                                    float _8144 = _8140.y;
                                    bool _8145 = _8142 >= _8144;
                                    bool _8153;
                                    if (_8145)
                                    {
                                        _8153 = _8142 >= _8140.z;
                                    }
                                    else
                                    {
                                        _8153 = _8145;
                                    }
                                    float _36451;
                                    float _36456;
                                    float _36461;
                                    int _36466;
                                    if (_8153)
                                    {
                                        bool _8159 = _7968.x > 0.0;
                                        float _36452;
                                        if (_8159)
                                        {
                                            _36452 = -_7968.z;
                                        }
                                        else
                                        {
                                            _36452 = _7968.z;
                                        }
                                        _36466 = _8159 ? 0 : 1;
                                        _36461 = _8142;
                                        _36456 = -_7968.y;
                                        _36451 = _36452;
                                    }
                                    else
                                    {
                                        bool _8179 = _8144 >= _8142;
                                        bool _8187;
                                        if (_8179)
                                        {
                                            _8187 = _8144 >= _8140.z;
                                        }
                                        else
                                        {
                                            _8187 = _8179;
                                        }
                                        float _36453;
                                        float _36458;
                                        float _36463;
                                        int _36468;
                                        if (_8187)
                                        {
                                            bool _8193 = _7968.y > 0.0;
                                            float _36459;
                                            if (_8193)
                                            {
                                                _36459 = _7968.z;
                                            }
                                            else
                                            {
                                                _36459 = -_7968.z;
                                            }
                                            _36468 = _8193 ? 2 : 3;
                                            _36463 = _8144;
                                            _36458 = _36459;
                                            _36453 = _7968.x;
                                        }
                                        else
                                        {
                                            bool _8211 = _7968.z > 0.0;
                                            float _36455;
                                            if (_8211)
                                            {
                                                _36455 = _7968.x;
                                            }
                                            else
                                            {
                                                _36455 = -_7968.x;
                                            }
                                            _36468 = _8211 ? 4 : 5;
                                            _36463 = _8140.z;
                                            _36458 = -_7968.y;
                                            _36453 = _36455;
                                        }
                                        _36466 = _36468;
                                        _36461 = _36463;
                                        _36456 = _36458;
                                        _36451 = _36453;
                                    }
                                    float2 _8236 = (float2(_36451, _36456) / float2(2.0 * _36461)) + float2(0.5);
                                    _8236.y = 1.0 - _8236.y;
                                    float3 _7992 = float3(fast::clamp(_7831 + (_8236 * float2(0.03125)), _7896, _7902), _7881);
                                    float _36471;
                                    do
                                    {
                                        if (_36466 == 0)
                                        {
                                            _36471 = _3142.sample_compare(_3142Smplr, _7992.xy, _7881);
                                            break;
                                        }
                                        else
                                        {
                                            if (_36466 == 1)
                                            {
                                                _36471 = _3153.sample_compare(_3153Smplr, _7992.xy, _7881);
                                                break;
                                            }
                                            else
                                            {
                                                if (_36466 == 2)
                                                {
                                                    _36471 = _3164.sample_compare(_3164Smplr, _7992.xy, _7881);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_36466 == 3)
                                                    {
                                                        _36471 = _3175.sample_compare(_3175Smplr, _7992.xy, _7881);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_36466 == 4)
                                                        {
                                                            _36471 = _3186.sample_compare(_3186Smplr, _7992.xy, _7881);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _36471 = _3193.sample_compare(_3193Smplr, _7992.xy, _7881);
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
                                    _7996 = _36450 + _36471;
                                }
                                _36488 = _36450 / float(_7922);
                                break;
                            } while(false);
                            if (_36488 <= 0.0)
                            {
                                _36615 = _36038;
                                _36614 = _36035;
                                break;
                            }
                            bool _7689 = !_7652;
                            bool _7695;
                            if (_7689)
                            {
                                _7695 = _377._m19 != 0;
                            }
                            else
                            {
                                _7695 = _7689;
                            }
                            float _36601;
                            if (_7695)
                            {
                                float _36568;
                                do
                                {
                                    float3 _8330 = fast::normalize(float3(dot(_7641, _4830._m4), dot(_7641, _4830._m5), dot(_7641, _4830._m3)));
                                    float2 _8343 = ((_8330.xy / float2(fast::max(_8330.z, 0.100000001490116119384765625))) * _5669) * _5669;
                                    float _8349 = length(_8343) / exp2(_5092.y);
                                    float _8451 = fast::clamp((_8349 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8451 <= 0.0)
                                    {
                                        _36568 = 1.0;
                                        break;
                                    }
                                    float3 _8458 = float3(_34910, 1.0);
                                    float4 _8460 = _1054.sample(_1054Smplr, _8458.xy, uint(rint(_8458.z)), level(_5092.y));
                                    float _8461 = _8460.w;
                                    float _8362 = 1.0 - _8461;
                                    float _8365 = _8451 * _8362;
                                    float _8382 = fast::clamp(ceil(((_8349 * _8365) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                    float3 _8399 = float3((_8343 * _8365) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _8362) / float3(_8382);
                                    float _36563;
                                    float3 _36566;
                                    _36566 = float3(_34910, _8461);
                                    _36563 = 0.0;
                                    int _36562 = 0;
                                    for (;;)
                                    {
                                        bool _8411 = _36562 < int(_8382);
                                        bool _8417;
                                        if (_8411)
                                        {
                                            _8417 = (_36563 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8417 = _8411;
                                        }
                                        if (_8417)
                                        {
                                            float3 _8421 = _36566 + _8399;
                                            float3 _8468 = float3(_8421.xy, 1.0);
                                            _36566 = _8421;
                                            _36563 = fast::max(_36563, _1054.sample(_1054Smplr, _8468.xy, uint(rint(_8468.z)), level(_5092.y)).w - _8421.z);
                                            _36562++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36568 = fast::clamp(1.0 - (_36563 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7702 = _36488 * _36568;
                                if (_7702 <= 0.0)
                                {
                                    _36615 = _36038;
                                    _36614 = _36035;
                                    break;
                                }
                                _36601 = _7702;
                            }
                            else
                            {
                                _36601 = _36488;
                            }
                            _36615 = _36038 + ((_7761 * _36430) * _36601);
                            _36614 = _36035 + (((_7761 * _36601) * _31272.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7641 + _5083), _36022)), _36021.w));
                            break;
                        } while(false);
                        _37053 = _36615;
                        _37052 = _36614;
                    }
                    else
                    {
                        _37053 = _36038;
                        _37052 = _36035;
                    }
                }
                float3 _36089;
                do
                {
                    float4 _8591 = _1497.sample(_1497Smplr, _4830._m7);
                    float3 _8599 = ((_8591.xyz * 2.0) - float3(1.0)) * _377._m15;
                    float _8517 = length(_8599);
                    if (_8517 == 0.0)
                    {
                        _36089 = _36038;
                        break;
                    }
                    float _8543 = _8517 * ((dot(_4830._m3, fast::normalize(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz) * _8599)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8543 == 0.0)
                    {
                        _36089 = _36038;
                        break;
                    }
                    float3 _8559 = (_4830._m0 * 0.0500000007450580596923828125) + float3(float(_377._m11) * 0.0005000000237487256526947021484375);
                    float3 _8614 = floor(_8559);
                    float3 _8617 = _8559 - _8614;
                    float3 _8625 = (_8617 * _8617) * (float3(3.0) - (_8617 * 2.0));
                    float3 _8699 = fract(_8614 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8708 = _8699 + float3(dot(_8699, _8699.yxz + float3(19.1900005340576171875)));
                    float _8710 = _8708.x;
                    float _8712 = _8708.y;
                    float _8715 = _8708.z;
                    float3 _8742 = fract((_8614 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8751 = _8742 + float3(dot(_8742, _8742.yxz + float3(19.1900005340576171875)));
                    float _8753 = _8751.x;
                    float _8755 = _8751.y;
                    float _8758 = _8751.z;
                    float _8639 = _8625.x;
                    float3 _8785 = fract((_8614 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8794 = _8785 + float3(dot(_8785, _8785.yxz + float3(19.1900005340576171875)));
                    float _8796 = _8794.x;
                    float _8798 = _8794.y;
                    float _8801 = _8794.z;
                    float3 _8828 = fract((_8614 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8837 = _8828 + float3(dot(_8828, _8828.yxz + float3(19.1900005340576171875)));
                    float _8839 = _8837.x;
                    float _8841 = _8837.y;
                    float _8844 = _8837.z;
                    float _8657 = _8625.z;
                    float3 _8871 = fract((_8614 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8880 = _8871 + float3(dot(_8871, _8871.yxz + float3(19.1900005340576171875)));
                    float _8882 = _8880.x;
                    float _8884 = _8880.y;
                    float _8887 = _8880.z;
                    float3 _8914 = fract((_8614 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8923 = _8914 + float3(dot(_8914, _8914.yxz + float3(19.1900005340576171875)));
                    float _8925 = _8923.x;
                    float _8927 = _8923.y;
                    float _8930 = _8923.z;
                    float3 _8957 = fract((_8614 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8966 = _8957 + float3(dot(_8957, _8957.yxz + float3(19.1900005340576171875)));
                    float _8968 = _8966.x;
                    float _8970 = _8966.y;
                    float _8973 = _8966.z;
                    float3 _9000 = fract((_8614 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9009 = _9000 + float3(dot(_9000, _9000.yxz + float3(19.1900005340576171875)));
                    float _9011 = _9009.x;
                    float _9013 = _9009.y;
                    float _9016 = _9009.z;
                    float _8694 = mix(mix(mix(dot(_8617, float3(-1.0) + (fract(float3((_8710 + _8712) * _8715, (_8710 + _8715) * _8712, (_8712 + _8715) * _8710)) * 2.0)), dot(_8617 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8753 + _8755) * _8758, (_8753 + _8758) * _8755, (_8755 + _8758) * _8753)) * 2.0)), _8639), mix(dot(_8617 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8796 + _8798) * _8801, (_8796 + _8801) * _8798, (_8798 + _8801) * _8796)) * 2.0)), dot(_8617 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8839 + _8841) * _8844, (_8839 + _8844) * _8841, (_8841 + _8844) * _8839)) * 2.0)), _8639), _8657), mix(mix(dot(_8617 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8882 + _8884) * _8887, (_8882 + _8887) * _8884, (_8884 + _8887) * _8882)) * 2.0)), dot(_8617 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8925 + _8927) * _8930, (_8925 + _8930) * _8927, (_8927 + _8930) * _8925)) * 2.0)), _8639), mix(dot(_8617 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8968 + _8970) * _8973, (_8968 + _8973) * _8970, (_8970 + _8973) * _8968)) * 2.0)), dot(_8617 - float3(1.0), float3(-1.0) + (fract(float3((_9011 + _9013) * _9016, (_9011 + _9016) * _9013, (_9013 + _9016) * _9011)) * 2.0)), _8639), _8657), _8625.y);
                    _36089 = _36038 + fast::max(float3(0.0), ((_6519 + _36038) * _8543) * fast::clamp(powr(1.019999980926513671875 - abs(_8694), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9066 = (_1078._m7 & 112) != int(0u);
                bool _9070 = (_1078._m7 & 8) != int(0u);
                bool _9073 = _1078._m14 != 0;
                float _9211 = 1.0 - fast::clamp(_6046 * 0.001953125, 0.0, 1.0);
                float3 _36091;
                float3 _36092;
                _36092 = _36089;
                _36091 = _36035;
                float3 _37066;
                float3 _37067;
                float _37230;
                float _36305;
                for (int _36090 = 0; _36090 < _377._m27; _36305 = _37230, _36092 = _37067, _36091 = _37066, _36090++)
                {
                    float3 _9095 = fast::normalize(_377._m2 * float4(_377._m29[_36090]._m0.xyz, 0.0)).xyz;
                    float _9099 = dot(_9095, _36022);
                    float _36273;
                    if ((_9066 || _9070) || _9073)
                    {
                        _36273 = abs(_9099);
                    }
                    else
                    {
                        _36273 = fast::max(0.0, _9099);
                    }
                    if (_36273 <= 0.0)
                    {
                        _37230 = _36305;
                        _37067 = _36092;
                        _37066 = _36091;
                        continue;
                    }
                    float _36322;
                    if (_377._m29[_36090]._m5 > 0.0)
                    {
                        float _9255 = mix(1.0, _2586.sample(_2586Smplr, (((_4830._m0.xy + (_377._m41.xy * (_377._m41.z - _4830._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_36090]._m5 * fast::clamp(1.0 - ((_4830._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                        if (_9255 <= 0.0)
                        {
                            _37230 = _36305;
                            _37067 = _36092;
                            _37066 = _36091;
                            continue;
                        }
                        _36322 = _9255;
                    }
                    else
                    {
                        _36322 = 1.0;
                    }
                    float _36300;
                    do
                    {
                        if (_377._m29[_36090]._m3 == 0)
                        {
                            _36300 = 1.0;
                            break;
                        }
                        float2 _9307 = float2(1.0) / float2(int3(_2702.get_width(), _2702.get_height(), _2702.get_array_size()).xy);
                        bool _36292;
                        float _36301;
                        int _36276 = 0;
                        for (;;)
                        {
                            if (_36276 < _377._m29[_36090]._m3)
                            {
                                int _9390 = _36276 / 4;
                                int _9392 = spvSMod(_36276, 4);
                                float4 _9408 = _377._m29[_36090]._m7[_36276] * float4(_4830._m0 + (_6465 * _377._m29[_36090]._m2[_9390][_9392]), 1.0);
                                float _9411 = _9408.x * 0.5;
                                float _9412 = _9411 + 0.5;
                                float _9415 = _9408.y * 0.5;
                                float _9416 = 0.5 - _9415;
                                float _9418 = _9408.z;
                                float3 _9419 = float3(_9412, _9416, _9418);
                                float _9435 = _9307.x * 2.0;
                                float _9436 = fast::min(fast::min(_9412, _9416), fast::min(0.5 - _9411, _9415 + 0.5)) - _9435;
                                if ((isunordered(_9436, 0.0) || _9436 < 0.0))
                                {
                                    _36276++;
                                    continue;
                                }
                                float _9484 = float(_377._m29[_36090]._m4 + _36276);
                                int _36277;
                                float _36278;
                                _36278 = 0.0;
                                _36277 = -1;
                                float _36299;
                                for (; _36277 <= 1; _36278 = _36299, _36277++)
                                {
                                    _36299 = _36278;
                                    for (int _36297 = -1; _36297 <= 1; )
                                    {
                                        float4 _9511 = float4(_9419.xy + (float2(float(_36277), float(_36297)) * _9307), _9484, _9418);
                                        _36299 += _2702.sample_compare(_2702Smplr, _9511.xy, uint(rint(_9511.z)), _9418);
                                        _36297++;
                                        continue;
                                    }
                                }
                                float _9525 = _36278 * 0.111111111938953399658203125;
                                int _9456 = _36276 + 1;
                                bool _9462 = _377._m29[_36090]._m6 > 0.0;
                                float _36279;
                                if ((_9456 == _377._m29[_36090]._m3) && _9462)
                                {
                                    _36279 = mix(1.0, _9525, fast::clamp(_9436 / _377._m29[_36090]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _36279 = _9525;
                                }
                                float _9332 = _9436 * 10.0;
                                bool _9334 = _9332 < 1.0;
                                bool _9341;
                                if (_9334)
                                {
                                    _9341 = _9456 < _377._m29[_36090]._m3;
                                }
                                else
                                {
                                    _9341 = _9334;
                                }
                                float _36289;
                                if (_9341)
                                {
                                    float4 _9550 = _377._m29[_36090]._m7[_9456] * float4(_4830._m0 + (_6465 * _377._m29[_36090]._m2[_9456 / 4][spvSMod(_9456, 4)]), 1.0);
                                    float _9553 = _9550.x * 0.5;
                                    float _9554 = _9553 + 0.5;
                                    float _9557 = _9550.y * 0.5;
                                    float _9558 = 0.5 - _9557;
                                    float _9560 = _9550.z;
                                    float3 _9561 = float3(_9554, _9558, _9560);
                                    float _9578 = fast::min(fast::min(_9554, _9558), fast::min(0.5 - _9553, _9557 + 0.5)) - _9435;
                                    float _36290;
                                    if (_9578 >= 0.0)
                                    {
                                        float _9626 = float(_377._m29[_36090]._m4 + _9456);
                                        int _36284;
                                        float _36285;
                                        _36285 = 0.0;
                                        _36284 = -1;
                                        float _36296;
                                        for (; _36284 <= 1; _36285 = _36296, _36284++)
                                        {
                                            _36296 = _36285;
                                            for (int _36294 = -1; _36294 <= 1; )
                                            {
                                                float4 _9653 = float4(_9561.xy + (float2(float(_36284), float(_36294)) * _9307), _9626, _9560);
                                                _36296 += _2702.sample_compare(_2702Smplr, _9653.xy, uint(rint(_9653.z)), _9560);
                                                _36294++;
                                                continue;
                                            }
                                        }
                                        float _9667 = _36285 * 0.111111111938953399658203125;
                                        float _36286;
                                        if (((_36276 + 2) == _377._m29[_36090]._m3) && _9462)
                                        {
                                            _36286 = mix(1.0, _9667, fast::clamp(_9578 / _377._m29[_36090]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _36286 = _9667;
                                        }
                                        _36290 = mix(_36286, _36279, _9332);
                                    }
                                    else
                                    {
                                        float _36291;
                                        if (_9462)
                                        {
                                            _36291 = mix(1.0, _36279, _9332);
                                        }
                                        else
                                        {
                                            _36291 = _36279;
                                        }
                                        _36290 = _36291;
                                    }
                                    _36289 = _36290;
                                }
                                else
                                {
                                    _36289 = _36279;
                                }
                                _36301 = _36289;
                                _36292 = true;
                                break;
                            }
                            else
                            {
                                _36301 = _36305;
                                _36292 = false;
                                break;
                            }
                        }
                        if (_36292)
                        {
                            _36300 = _36301;
                            break;
                        }
                        _36300 = 1.0;
                        break;
                    } while(false);
                    float _9141 = _36322 * _36300;
                    if (_9141 <= 0.0)
                    {
                        _37230 = _36300;
                        _37067 = _36092;
                        _37066 = _36091;
                        continue;
                    }
                    bool _9147 = !_9073;
                    bool _9153;
                    if (_9147)
                    {
                        _9153 = _377._m19 != 0;
                    }
                    else
                    {
                        _9153 = _9147;
                    }
                    bool _9159;
                    if (_9153)
                    {
                        _9159 = _5669 != 0.0;
                    }
                    else
                    {
                        _9159 = _9153;
                    }
                    float _36420;
                    if (_9159 && (_9211 > 0.0))
                    {
                        float _36375;
                        do
                        {
                            float3 _9705 = fast::normalize(float3(dot(_9095, _4830._m4), dot(_9095, _4830._m5), dot(_9095, _4830._m3)));
                            float2 _9718 = ((_9705.xy / float2(fast::max(_9705.z, 0.100000001490116119384765625))) * _5669) * _5669;
                            float _9724 = length(_9718) / exp2(_5092.y);
                            float _9826 = fast::clamp((_9724 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9826 <= 0.0)
                            {
                                _36375 = 1.0;
                                break;
                            }
                            float3 _9833 = float3(_34910, 1.0);
                            float4 _9835 = _1054.sample(_1054Smplr, _9833.xy, uint(rint(_9833.z)), level(_5092.y));
                            float _9836 = _9835.w;
                            float _9737 = 1.0 - _9836;
                            float _9740 = _9826 * _9737;
                            float _9757 = fast::clamp(ceil(((_9724 * _9740) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                            float3 _9774 = float3((_9718 * _9740) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _9737) / float3(_9757);
                            float _36370;
                            float3 _36373;
                            _36373 = float3(_34910, _9836);
                            _36370 = 0.0;
                            int _36369 = 0;
                            for (;;)
                            {
                                bool _9786 = _36369 < int(_9757);
                                bool _9792;
                                if (_9786)
                                {
                                    _9792 = (_36370 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9792 = _9786;
                                }
                                if (_9792)
                                {
                                    float3 _9796 = _36373 + _9774;
                                    float3 _9843 = float3(_9796.xy, 1.0);
                                    _36373 = _9796;
                                    _36370 = fast::max(_36370, _1054.sample(_1054Smplr, _9843.xy, uint(rint(_9843.z)), level(_5092.y)).w - _9796.z);
                                    _36369++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _36375 = fast::clamp(1.0 - (_36370 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9171 = _9141 * mix(1.0, _36375, _9211);
                        if (_9171 <= 0.0)
                        {
                            _37230 = _36300;
                            _37067 = _36092;
                            _37066 = _36091;
                            continue;
                        }
                        _36420 = _9171;
                    }
                    else
                    {
                        _36420 = _9141;
                    }
                    float3 _9866 = (_377._m29[_36090]._m1.xyz * _377._m29[_36090]._m1.w) * _377._m13;
                    float3 _9879 = powr(fast::max(mix(float3(dot(_9866, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9866, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _37230 = _36300;
                    _37067 = _36092 + ((_9879 * _36273) * _36420);
                    _37066 = _36091 + (((_9879 * _36420) * _31272.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9095 + _5083), _36022)), _36021.w));
                }
                _36118 = _36022;
                _36114 = _31272;
                _36099 = _36091;
                _36094 = _36092;
                _36093 = _6519;
            }
            else
            {
                _36118 = _34862;
                _36114 = _34872;
                _36099 = float3(0.0);
                _36094 = float3(0.0);
                _36093 = float3(0.0);
            }
            float3 _36108;
            float3 _36109;
            float3 _36110;
            if (_6048 > 0.0)
            {
                float3 _6086 = float3(_6048);
                bool _9931;
                if (_5022)
                {
                    _9931 = (_1078._m7 & 120) == 0;
                }
                else
                {
                    _9931 = _5022;
                }
                float3 _9934 = fast::normalize(_4830._m1);
                float3 _36096;
                _36096 = float3(0.0);
                float3 _37068;
                for (int _36095 = 0; _36095 < _377._m27; _36096 = _37068, _36095++)
                {
                    float _9947 = dot(_377._m29[_36095]._m0.xyz, _9934);
                    float _36251;
                    if (_9931)
                    {
                        _36251 = fast::max(0.0, _9947);
                    }
                    else
                    {
                        _36251 = abs(_9947);
                    }
                    if (_36251 <= 0.0)
                    {
                        _37068 = _36096;
                        continue;
                    }
                    float _36253;
                    if (_377._m29[_36095]._m5 > 0.0)
                    {
                        _36253 = mix(1.0, _2586.sample(_2586Smplr, (((_4830._m0.xy + (_377._m41.xy * (_377._m41.z - _4830._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_36095]._m5 * fast::clamp(1.0 - ((_4830._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _36253 = 1.0;
                    }
                    float _36266;
                    if (_36253 > 0.0)
                    {
                        float _36256;
                        do
                        {
                            int _10063 = _377._m29[_36095]._m3 - 1;
                            if (_10063 < 0)
                            {
                                _36256 = 1.0;
                                break;
                            }
                            float4 _10144 = _377._m29[_36095]._m7[_10063] * float4(_4830._m0 + (_9934 * _377._m29[_36095]._m2[_10063 / 4][spvSMod(_10063, 4)]), 1.0);
                            float _10147 = _10144.x * 0.5;
                            float _10148 = _10147 + 0.5;
                            float _10151 = _10144.y * 0.5;
                            float _10152 = 0.5 - _10151;
                            float _10154 = _10144.z;
                            float _10172 = fast::min(fast::min(_10148, _10152), fast::min(0.5 - _10147, _10151 + 0.5)) - ((float2(1.0) / float2(int3(_2702.get_width(), _2702.get_height(), _2702.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10172, 0.0) || _10172 < 0.0))
                            {
                                _36256 = 1.0;
                                break;
                            }
                            float4 _10099 = float4(_10148, _10152, float(_377._m29[_36095]._m4 + _10063), _10154);
                            float _10101 = _2702.sample_compare(_2702Smplr, _10099.xy, uint(rint(_10099.z)), _10154);
                            float _36255;
                            if (_377._m29[_36095]._m6 > 0.0)
                            {
                                _36255 = mix(1.0, _10101, fast::clamp(_10172 / _377._m29[_36095]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _36255 = _10101;
                            }
                            _36256 = _36255;
                            break;
                        } while(false);
                        _36266 = _36253 * _36256;
                    }
                    else
                    {
                        _36266 = _36253;
                    }
                    float3 _10194 = (_377._m29[_36095]._m1.xyz * _377._m29[_36095]._m1.w) * _377._m13;
                    _37068 = _36096 + ((powr(fast::max(mix(float3(dot(_10194, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10194, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _36251) * _36266);
                }
                _36110 = mix(_36093, _4830._m9, _6086);
                _36109 = mix(_36094, _4830._m10 + _36096, _6086);
                _36108 = _36099 * (1.0 - _6048);
            }
            else
            {
                _36110 = _36093;
                _36109 = _36094;
                _36108 = _36099;
            }
            float3 _5148 = _36110 + _36109;
            float4 _5150 = out.m_4862;
            float3 _10228 = powr(fast::max((powr(fast::max(_5150.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5148) + _36108, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_4862.x = _10228.x;
            out.m_4862.y = _10228.y;
            out.m_4862.z = _10228.z;
            if (_1078._m31 > 0.0)
            {
                float4 _10233 = _1512.sample(_1512Smplr, _4830._m7);
                float3 _36161;
                do
                {
                    float _10265 = 1.0 - _6048;
                    if (_10265 <= 0.0)
                    {
                        _36161 = out.m_4862.xyz;
                        break;
                    }
                    float3 _10276 = float3(_34910, 2.0);
                    float4 _10277 = _1054.sample(_1054Smplr, _10276.xy, uint(rint(_10276.z)));
                    float3x3 _10290 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz));
                    float3 _10297 = _10290 * reflect(-_5083, _36118);
                    float _10381 = _10297.z;
                    float _10407 = fast::max(dot(_10297, _377._m31.xyz), 0.0);
                    float _10411 = 1.0 - abs(_10381);
                    float _36158;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _36158 = 0.0;
                            break;
                        }
                        float3 _10466 = fast::normalize(_10297);
                        float _10468 = _10466.z;
                        float _36157;
                        if (_10468 > 0.0)
                        {
                            float3 _10532 = -(_10290 * _377._m2[3].xyz);
                            float _10472 = _10532.z;
                            _36157 = fast::clamp((fast::max(_377._m35 - _10472, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_10472, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_10468 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _36157 = 1.0;
                        }
                        _36158 = ((_377._m6.w * _377._m34) * (1.0 - smoothstep(0.0, _377._m7.z, _10468))) * mix(_36157, 1.0, _377._m36);
                        break;
                    } while(false);
                    float3 _36160;
                    _36160 = float3(0.0);
                    for (int _36159 = 0; _36159 < _377._m27; )
                    {
                        float3 _10596 = (_377._m29[_36159]._m1.xyz * _377._m29[_36159]._m1.w) * _377._m13;
                        _36160 += (powr(fast::max(mix(float3(dot(_10596, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10596, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_377._m29[_36159]._m0.z, 0.0));
                        _36159++;
                        continue;
                    }
                    float3 _10314 = mix(_36160 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_949.sample(_949Smplr, float3(-_10297.x, _10297.y, _10381), level(fast::clamp(7.0 - log2(_36114.w + 1.0), 0.0, 6.0))).xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_10407 * _10407) * _10407) * _10407) * _10411) * _10411) + (0.5 * powr(_10407, 64.0)))), _377._m6.xyz, float3(fast::max(_36158, _377._m6.w * _377._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _10381)));
                    float _10327 = 1.0 - fast::clamp(dot(_36118, _5083), 0.0, 1.0);
                    float _10330 = _10327 * _10327;
                    float3 _10337 = fast::clamp(powr(fast::max(_10277.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _1078._m31, float3(0.0), float3(1.0));
                    _36161 = powr(fast::max(powr(fast::max(out.m_4862.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_10337 + ((float3(1.0) - _10337) * ((_10330 * _10330) * _10327))) * mix(float3(dot(_10314, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10314, float3(0.1500000059604644775390625))) * powr(_10277.w, 4.0)) * (1.0 - (_10233.x * _377._m16))) * _10265), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_4862.x = _36161.x;
                out.m_4862.y = _36161.y;
                out.m_4862.z = _36161.z;
            }
            float _10632 = _377._m6.w * _377._m34;
            float3 _10706 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz)) * _377._m2[3].xyz;
            float3 _10707 = -_10706;
            float _10659 = _10707.z;
            float _10663 = fast::min(_10659, _4830._m0.z);
            float _10667 = fast::max(_10659, _4830._m0.z);
            float _10670 = _10667 - _10663;
            float _36167;
            if (_10670 > 1.0)
            {
                _36167 = ((fast::min(_10667, _377._m35) - fast::min(_10663, _377._m35)) + (_377._m37 * (exp((-fast::max(fast::max(_10663, _377._m35) - _377._m35, 0.0)) / _377._m37) - exp((-fast::max(fast::max(_10667, _377._m35) - _377._m35, 0.0)) / _377._m37)))) / _10670;
            }
            else
            {
                _36167 = exp((-fast::max((0.5 * (_10663 + _10667)) - _377._m35, 0.0)) / _377._m37);
            }
            float _10646 = _10632 * smoothstep(_377._m7.x, fast::max(_377._m7.y, _377._m7.x + 1.0), _5087 * mix(_36167, 1.0, _377._m36));
            float4 _5193 = out.m_4862;
            float3 _5199 = float3(_10646);
            float3 _5200 = mix(_5193.xyz, _377._m6.xyz, _5199);
            out.m_4862.x = _5200.x;
            out.m_4862.y = _5200.y;
            out.m_4862.z = _5200.z;
            float _36172;
            do
            {
                if (_377._m6.w <= 0.0)
                {
                    _36172 = 0.0;
                    break;
                }
                float _36168;
                do
                {
                    if (_377._m28.y <= 0.0)
                    {
                        _36168 = 0.0;
                        break;
                    }
                    _36168 = smoothstep(_377._m28.x, fast::max(_377._m28.y, _377._m28.x + 1.0), distance(_10707, _4830._m0));
                    break;
                } while(false);
                float _36171;
                do
                {
                    if (_377._m7.w <= 0.0)
                    {
                        _36171 = 0.0;
                        break;
                    }
                    float _36170;
                    _36170 = 0.0;
                    for (int _36169 = 0; _36169 < 16; )
                    {
                        float2 _10874 = mix(_10707.xy, _4830._m0.xy, float2((float(_36169) + 0.5) * 0.0625));
                        float2 _10885 = fast::min(_10874 - _377._m8.xy, _377._m8.zw - _10874);
                        _36170 += (1.0 - smoothstep(0.0, _377._m7.w, fast::min(_10885.x, _10885.y)));
                        _36169++;
                        continue;
                    }
                    _36171 = 1.0 - exp(-(((_36170 * 0.375) * distance(_10707.xy, _4830._m0.xy)) / _377._m7.w));
                    break;
                } while(false);
                _36172 = _377._m6.w * fast::max(_36168, _36171);
                break;
            } while(false);
            bool _5213 = _36172 > 0.0;
            if (_5213)
            {
                float4 _5216 = out.m_4862;
                float3 _10925 = fast::normalize(_4830._m0 + _10706);
                float4 _10959 = _949.sample(_949Smplr, float3(-_10925.x, _10925.yz));
                float _10982 = fast::max(dot(_10925, _377._m31.xyz), 0.0);
                float _10986 = 1.0 - abs(_10925.z);
                float _36174;
                do
                {
                    if (_377._m7.z <= 0.0)
                    {
                        _36174 = 0.0;
                        break;
                    }
                    float3 _11041 = fast::normalize(_10925);
                    float _11043 = _11041.z;
                    float _36173;
                    if (_11043 > 0.0)
                    {
                        _36173 = fast::clamp((fast::max(_377._m35 - _10659, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_10659, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_11043 * _377._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _36173 = 1.0;
                    }
                    _36174 = (_10632 * (1.0 - smoothstep(0.0, _377._m7.z, _11043))) * mix(_36173, 1.0, _377._m36);
                    break;
                } while(false);
                float3 _5224 = mix(_5216.xyz, mix((_10959.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_10982 * _10982) * _10982) * _10982) * _10986) * _10986) + (0.5 * powr(_10982, 64.0)))), _377._m6.xyz, float3(fast::max(_36174, _377._m6.w * _377._m30.w))), float3(_36172));
                out.m_4862.x = _5224.x;
                out.m_4862.y = _5224.y;
                out.m_4862.z = _5224.z;
            }
            if (_1078._m32 != 0)
            {
                do
                {
                    float _11142 = (1.0 - _10646) * (1.0 - _36172);
                    for (int _36175 = 0; _36175 < 2; _36175++)
                    {
                        if ((_1078._m32 & (1 << _36175)) == 0)
                        {
                            continue;
                        }
                        float4 _11165 = _4827.sample(_4827Smplr, (_4830._m6 * _1078._m33[_36175].xy));
                        float _36248;
                        if (_1078._m33[_36175].w > 0.0)
                        {
                            _36248 = 1.0 - smoothstep(_1078._m33[_36175].z, _1078._m33[_36175].w, _5087);
                        }
                        else
                        {
                            _36248 = 1.0;
                        }
                        float4 _11191 = out.m_4862;
                        float3 _11193 = _11191.xyz * (float3(1.0) - ((_11165.xyz * _4830._m8.xyz) * (_11142 * _36248)));
                        out.m_4862.x = _11193.x;
                        out.m_4862.y = _11193.y;
                        out.m_4862.z = _11193.z;
                    }
                    if ((_1078._m32 & 4) == 0)
                    {
                        break;
                    }
                    bool _11212 = _1078._m25 > 0.0;
                    bool _11220;
                    if (_11212)
                    {
                        _11220 = _5087 >= _1078._m25;
                    }
                    else
                    {
                        _11220 = _11212;
                    }
                    if (_11220)
                    {
                        break;
                    }
                    float2 _11415 = float2(_4830._m0.x - _1078._m28, _1078._m29 - _4830._m0.y) * _1078._m30;
                    float2 _11419 = fast::clamp(_11415, float2(0.0), float2(1.0));
                    float4 _11422 = _1237.sample(_1237Smplr, _11419);
                    float2 _11424 = _4830._m0.xy * 1.7000000476837158203125;
                    float2 _11973 = fract(_11424);
                    int2 _11976 = int2(floor(_11424));
                    float2 _11984 = (_11973 * _11973) * (float2(3.0) - (_11973 * 2.0));
                    uint2 _12029 = (uint2(_11976) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12031 = _12029.y;
                    uint _12035 = _12029.x + (_12031 * 1664525u);
                    uint2 _37496 = uint2(_12035, _12031 + (_12035 * 1664525u));
                    uint2 _12048 = _37496 ^ (_37496 >> uint2(16u));
                    uint _12050 = _12048.y;
                    uint _12054 = _12048.x + (_12050 * 1664525u);
                    uint2 _37497 = uint2(_12054, _12050 + (_12054 * 1664525u));
                    uint2 _12067 = _37497 ^ (_37497 >> uint2(16u));
                    uint2 _12081 = (uint2(_11976 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12083 = _12081.y;
                    uint _12087 = _12081.x + (_12083 * 1664525u);
                    uint2 _37498 = uint2(_12087, _12083 + (_12087 * 1664525u));
                    uint2 _12100 = _37498 ^ (_37498 >> uint2(16u));
                    uint _12102 = _12100.y;
                    uint _12106 = _12100.x + (_12102 * 1664525u);
                    uint2 _37499 = uint2(_12106, _12102 + (_12106 * 1664525u));
                    uint2 _12119 = _37499 ^ (_37499 >> uint2(16u));
                    uint2 _12133 = (uint2(_11976 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12135 = _12133.y;
                    uint _12139 = _12133.x + (_12135 * 1664525u);
                    uint2 _37500 = uint2(_12139, _12135 + (_12139 * 1664525u));
                    uint2 _12152 = _37500 ^ (_37500 >> uint2(16u));
                    uint _12154 = _12152.y;
                    uint _12158 = _12152.x + (_12154 * 1664525u);
                    uint2 _37501 = uint2(_12158, _12154 + (_12158 * 1664525u));
                    uint2 _12171 = _37501 ^ (_37501 >> uint2(16u));
                    uint2 _12185 = (uint2(_11976 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12187 = _12185.y;
                    uint _12191 = _12185.x + (_12187 * 1664525u);
                    uint2 _37502 = uint2(_12191, _12187 + (_12191 * 1664525u));
                    uint2 _12204 = _37502 ^ (_37502 >> uint2(16u));
                    uint _12206 = _12204.y;
                    uint _12210 = _12204.x + (_12206 * 1664525u);
                    uint2 _37503 = uint2(_12210, _12206 + (_12210 * 1664525u));
                    uint2 _12223 = _37503 ^ (_37503 >> uint2(16u));
                    float _12011 = _11984.x;
                    float2 _11431 = (_4830._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _12243 = fract(_11431);
                    int2 _12246 = int2(floor(_11431));
                    float2 _12254 = (_12243 * _12243) * (float2(3.0) - (_12243 * 2.0));
                    uint2 _12299 = (uint2(_12246) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12301 = _12299.y;
                    uint _12305 = _12299.x + (_12301 * 1664525u);
                    uint2 _37504 = uint2(_12305, _12301 + (_12305 * 1664525u));
                    uint2 _12318 = _37504 ^ (_37504 >> uint2(16u));
                    uint _12320 = _12318.y;
                    uint _12324 = _12318.x + (_12320 * 1664525u);
                    uint2 _37505 = uint2(_12324, _12320 + (_12324 * 1664525u));
                    uint2 _12337 = _37505 ^ (_37505 >> uint2(16u));
                    uint2 _12351 = (uint2(_12246 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12353 = _12351.y;
                    uint _12357 = _12351.x + (_12353 * 1664525u);
                    uint2 _37506 = uint2(_12357, _12353 + (_12357 * 1664525u));
                    uint2 _12370 = _37506 ^ (_37506 >> uint2(16u));
                    uint _12372 = _12370.y;
                    uint _12376 = _12370.x + (_12372 * 1664525u);
                    uint2 _37507 = uint2(_12376, _12372 + (_12376 * 1664525u));
                    uint2 _12389 = _37507 ^ (_37507 >> uint2(16u));
                    uint2 _12403 = (uint2(_12246 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12405 = _12403.y;
                    uint _12409 = _12403.x + (_12405 * 1664525u);
                    uint2 _37508 = uint2(_12409, _12405 + (_12409 * 1664525u));
                    uint2 _12422 = _37508 ^ (_37508 >> uint2(16u));
                    uint _12424 = _12422.y;
                    uint _12428 = _12422.x + (_12424 * 1664525u);
                    uint2 _37509 = uint2(_12428, _12424 + (_12428 * 1664525u));
                    uint2 _12441 = _37509 ^ (_37509 >> uint2(16u));
                    uint2 _12455 = (uint2(_12246 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12457 = _12455.y;
                    uint _12461 = _12455.x + (_12457 * 1664525u);
                    uint2 _37510 = uint2(_12461, _12457 + (_12461 * 1664525u));
                    uint2 _12474 = _37510 ^ (_37510 >> uint2(16u));
                    uint _12476 = _12474.y;
                    uint _12480 = _12474.x + (_12476 * 1664525u);
                    uint2 _37511 = uint2(_12480, _12476 + (_12480 * 1664525u));
                    uint2 _12493 = _37511 ^ (_37511 >> uint2(16u));
                    float _12281 = _12254.x;
                    float _11440 = ((_11422.z * 255.0) - 128.0) * 0.25;
                    float _11443 = _11440 + (((mix(mix(float((_12067.x ^ _12067.y) >> 8u) * 5.9604644775390625e-08, float((_12119.x ^ _12119.y) >> 8u) * 5.9604644775390625e-08, _12011), mix(float((_12171.x ^ _12171.y) >> 8u) * 5.9604644775390625e-08, float((_12223.x ^ _12223.y) >> 8u) * 5.9604644775390625e-08, _12011), _11984.y) - 0.5) * 0.5) + ((mix(mix(float((_12337.x ^ _12337.y) >> 8u) * 5.9604644775390625e-08, float((_12389.x ^ _12389.y) >> 8u) * 5.9604644775390625e-08, _12281), mix(float((_12441.x ^ _12441.y) >> 8u) * 5.9604644775390625e-08, float((_12493.x ^ _12493.y) >> 8u) * 5.9604644775390625e-08, _12281), _12254.y) - 0.5) * 0.89999997615814208984375));
                    float _11446 = fast::max(fwidth(_11443), 0.0199999995529651641845703125);
                    float _11450 = _11422.x * 15.9375;
                    float _11455 = smoothstep(-_11446, _11446, _11443);
                    float2 _11459 = (_4830._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _12513 = fract(_11459);
                    int2 _12516 = int2(floor(_11459));
                    float2 _12524 = (_12513 * _12513) * (float2(3.0) - (_12513 * 2.0));
                    uint2 _12569 = (uint2(_12516) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12571 = _12569.y;
                    uint _12575 = _12569.x + (_12571 * 1664525u);
                    uint2 _37512 = uint2(_12575, _12571 + (_12575 * 1664525u));
                    uint2 _12588 = _37512 ^ (_37512 >> uint2(16u));
                    uint _12590 = _12588.y;
                    uint _12594 = _12588.x + (_12590 * 1664525u);
                    uint2 _37513 = uint2(_12594, _12590 + (_12594 * 1664525u));
                    uint2 _12607 = _37513 ^ (_37513 >> uint2(16u));
                    uint2 _12621 = (uint2(_12516 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12623 = _12621.y;
                    uint _12627 = _12621.x + (_12623 * 1664525u);
                    uint2 _37514 = uint2(_12627, _12623 + (_12627 * 1664525u));
                    uint2 _12640 = _37514 ^ (_37514 >> uint2(16u));
                    uint _12642 = _12640.y;
                    uint _12646 = _12640.x + (_12642 * 1664525u);
                    uint2 _37515 = uint2(_12646, _12642 + (_12646 * 1664525u));
                    uint2 _12659 = _37515 ^ (_37515 >> uint2(16u));
                    uint2 _12673 = (uint2(_12516 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12675 = _12673.y;
                    uint _12679 = _12673.x + (_12675 * 1664525u);
                    uint2 _37516 = uint2(_12679, _12675 + (_12679 * 1664525u));
                    uint2 _12692 = _37516 ^ (_37516 >> uint2(16u));
                    uint _12694 = _12692.y;
                    uint _12698 = _12692.x + (_12694 * 1664525u);
                    uint2 _37517 = uint2(_12698, _12694 + (_12698 * 1664525u));
                    uint2 _12711 = _37517 ^ (_37517 >> uint2(16u));
                    uint2 _12725 = (uint2(_12516 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12727 = _12725.y;
                    uint _12731 = _12725.x + (_12727 * 1664525u);
                    uint2 _37518 = uint2(_12731, _12727 + (_12731 * 1664525u));
                    uint2 _12744 = _37518 ^ (_37518 >> uint2(16u));
                    uint _12746 = _12744.y;
                    uint _12750 = _12744.x + (_12746 * 1664525u);
                    uint2 _37519 = uint2(_12750, _12746 + (_12750 * 1664525u));
                    uint2 _12763 = _37519 ^ (_37519 >> uint2(16u));
                    float _12551 = _12524.x;
                    float _12560 = mix(mix(float((_12607.x ^ _12607.y) >> 8u) * 5.9604644775390625e-08, float((_12659.x ^ _12659.y) >> 8u) * 5.9604644775390625e-08, _12551), mix(float((_12711.x ^ _12711.y) >> 8u) * 5.9604644775390625e-08, float((_12763.x ^ _12763.y) >> 8u) * 5.9604644775390625e-08, _12551), _12524.y);
                    float2 _11475 = (_4830._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _12783 = fract(_11475);
                    int2 _12786 = int2(floor(_11475));
                    float2 _12794 = (_12783 * _12783) * (float2(3.0) - (_12783 * 2.0));
                    uint2 _12839 = (uint2(_12786) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12841 = _12839.y;
                    uint _12845 = _12839.x + (_12841 * 1664525u);
                    uint2 _37520 = uint2(_12845, _12841 + (_12845 * 1664525u));
                    uint2 _12858 = _37520 ^ (_37520 >> uint2(16u));
                    uint _12860 = _12858.y;
                    uint _12864 = _12858.x + (_12860 * 1664525u);
                    uint2 _37521 = uint2(_12864, _12860 + (_12864 * 1664525u));
                    uint2 _12877 = _37521 ^ (_37521 >> uint2(16u));
                    uint2 _12891 = (uint2(_12786 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12893 = _12891.y;
                    uint _12897 = _12891.x + (_12893 * 1664525u);
                    uint2 _37522 = uint2(_12897, _12893 + (_12897 * 1664525u));
                    uint2 _12910 = _37522 ^ (_37522 >> uint2(16u));
                    uint _12912 = _12910.y;
                    uint _12916 = _12910.x + (_12912 * 1664525u);
                    uint2 _37523 = uint2(_12916, _12912 + (_12916 * 1664525u));
                    uint2 _12929 = _37523 ^ (_37523 >> uint2(16u));
                    uint2 _12943 = (uint2(_12786 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12945 = _12943.y;
                    uint _12949 = _12943.x + (_12945 * 1664525u);
                    uint2 _37524 = uint2(_12949, _12945 + (_12949 * 1664525u));
                    uint2 _12962 = _37524 ^ (_37524 >> uint2(16u));
                    uint _12964 = _12962.y;
                    uint _12968 = _12962.x + (_12964 * 1664525u);
                    uint2 _37525 = uint2(_12968, _12964 + (_12968 * 1664525u));
                    uint2 _12981 = _37525 ^ (_37525 >> uint2(16u));
                    uint2 _12995 = (uint2(_12786 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12997 = _12995.y;
                    uint _13001 = _12995.x + (_12997 * 1664525u);
                    uint2 _37526 = uint2(_13001, _12997 + (_13001 * 1664525u));
                    uint2 _13014 = _37526 ^ (_37526 >> uint2(16u));
                    uint _13016 = _13014.y;
                    uint _13020 = _13014.x + (_13016 * 1664525u);
                    uint2 _37527 = uint2(_13020, _13016 + (_13020 * 1664525u));
                    uint2 _13033 = _37527 ^ (_37527 >> uint2(16u));
                    float _12821 = _12794.x;
                    float _11479 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _12560), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _12560), _11443) * (1.0 - _11455)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_12877.x ^ _12877.y) >> 8u) * 5.9604644775390625e-08, float((_12929.x ^ _12929.y) >> 8u) * 5.9604644775390625e-08, _12821), mix(float((_12981.x ^ _12981.y) >> 8u) * 5.9604644775390625e-08, float((_13033.x ^ _13033.y) >> 8u) * 5.9604644775390625e-08, _12821), _12794.y)));
                    float2 _11481 = _4830._m0.xy * 0.23299999535083770751953125;
                    float2 _13048 = dfdx(_11481);
                    float2 _13050 = dfdy(_11481);
                    float _13055 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _13069 = (0.5 * exp2(log2(fast::max(fast::max(length(_13048), length(_13050)) * _13055, 1.0)))) / _13055;
                    float2 _13077 = fast::clamp(fract(_11481), float2(_13069), float2(1.0 - _13069));
                    float3 _13092 = _1233.sample(_1233Smplr, float2(_13077.x, _13077.y * 0.5), gradient2d(_13048 * float2(1.0, 0.5), _13050 * float2(1.0, 0.5))).xyz;
                    float2 _11491 = (float2(_4830._m0.y, -_4830._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _13102 = dfdx(_11491);
                    float2 _13104 = dfdy(_11491);
                    float _13109 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _13123 = (0.5 * exp2(log2(fast::max(fast::max(length(_13102), length(_13104)) * _13109, 1.0)))) / _13109;
                    float2 _13131 = fast::clamp(fract(_11491), float2(_13123), float2(1.0 - _13123));
                    float2 _11505 = float2(1.0) / float2(int2(_1237.get_width(), _1237.get_height()));
                    float2 _11510 = float2(_11505.x, 0.0);
                    float2 _11527 = float2(0.0, _11505.y);
                    float _11545 = floor((_11422.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _11566 = (_4830._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _13161 = fract(_11566);
                    int2 _13164 = int2(floor(_11566));
                    float2 _13172 = (_13161 * _13161) * (float2(3.0) - (_13161 * 2.0));
                    uint2 _13217 = (uint2(_13164) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13219 = _13217.y;
                    uint _13223 = _13217.x + (_13219 * 1664525u);
                    uint2 _37528 = uint2(_13223, _13219 + (_13223 * 1664525u));
                    uint2 _13236 = _37528 ^ (_37528 >> uint2(16u));
                    uint _13238 = _13236.y;
                    uint _13242 = _13236.x + (_13238 * 1664525u);
                    uint2 _37529 = uint2(_13242, _13238 + (_13242 * 1664525u));
                    uint2 _13255 = _37529 ^ (_37529 >> uint2(16u));
                    uint2 _13269 = (uint2(_13164 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13271 = _13269.y;
                    uint _13275 = _13269.x + (_13271 * 1664525u);
                    uint2 _37530 = uint2(_13275, _13271 + (_13275 * 1664525u));
                    uint2 _13288 = _37530 ^ (_37530 >> uint2(16u));
                    uint _13290 = _13288.y;
                    uint _13294 = _13288.x + (_13290 * 1664525u);
                    uint2 _37531 = uint2(_13294, _13290 + (_13294 * 1664525u));
                    uint2 _13307 = _37531 ^ (_37531 >> uint2(16u));
                    uint2 _13321 = (uint2(_13164 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13323 = _13321.y;
                    uint _13327 = _13321.x + (_13323 * 1664525u);
                    uint2 _37532 = uint2(_13327, _13323 + (_13327 * 1664525u));
                    uint2 _13340 = _37532 ^ (_37532 >> uint2(16u));
                    uint _13342 = _13340.y;
                    uint _13346 = _13340.x + (_13342 * 1664525u);
                    uint2 _37533 = uint2(_13346, _13342 + (_13346 * 1664525u));
                    uint2 _13359 = _37533 ^ (_37533 >> uint2(16u));
                    uint2 _13373 = (uint2(_13164 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13375 = _13373.y;
                    uint _13379 = _13373.x + (_13375 * 1664525u);
                    uint2 _37534 = uint2(_13379, _13375 + (_13379 * 1664525u));
                    uint2 _13392 = _37534 ^ (_37534 >> uint2(16u));
                    uint _13394 = _13392.y;
                    uint _13398 = _13392.x + (_13394 * 1664525u);
                    uint2 _37535 = uint2(_13398, _13394 + (_13398 * 1664525u));
                    uint2 _13411 = _37535 ^ (_37535 >> uint2(16u));
                    float _13199 = _13172.x;
                    float _11570 = ((_11450 - _11440) * ((dot(float2(_1237.sample(_1237Smplr, (_11419 + _11510)).z - _1237.sample(_1237Smplr, (_11419 - _11510)).z, _1237.sample(_1237Smplr, (_11419 - _11527)).z - _1237.sample(_1237Smplr, (_11419 + _11527)).z), float2(-sin(_11545), cos(_11545))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_13255.x ^ _13255.y) >> 8u) * 5.9604644775390625e-08, float((_13307.x ^ _13307.y) >> 8u) * 5.9604644775390625e-08, _13199), mix(float((_13359.x ^ _13359.y) >> 8u) * 5.9604644775390625e-08, float((_13411.x ^ _13411.y) >> 8u) * 5.9604644775390625e-08, _13199), _13172.y) - 0.5));
                    float _11573 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _11450);
                    float2 _11587 = (_4830._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _13431 = fract(_11587);
                    int2 _13434 = int2(floor(_11587));
                    float2 _13442 = (_13431 * _13431) * (float2(3.0) - (_13431 * 2.0));
                    uint2 _13487 = (uint2(_13434) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13489 = _13487.y;
                    uint _13493 = _13487.x + (_13489 * 1664525u);
                    uint2 _37536 = uint2(_13493, _13489 + (_13493 * 1664525u));
                    uint2 _13506 = _37536 ^ (_37536 >> uint2(16u));
                    uint _13508 = _13506.y;
                    uint _13512 = _13506.x + (_13508 * 1664525u);
                    uint2 _37537 = uint2(_13512, _13508 + (_13512 * 1664525u));
                    uint2 _13525 = _37537 ^ (_37537 >> uint2(16u));
                    uint2 _13539 = (uint2(_13434 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13541 = _13539.y;
                    uint _13545 = _13539.x + (_13541 * 1664525u);
                    uint2 _37538 = uint2(_13545, _13541 + (_13545 * 1664525u));
                    uint2 _13558 = _37538 ^ (_37538 >> uint2(16u));
                    uint _13560 = _13558.y;
                    uint _13564 = _13558.x + (_13560 * 1664525u);
                    uint2 _37539 = uint2(_13564, _13560 + (_13564 * 1664525u));
                    uint2 _13577 = _37539 ^ (_37539 >> uint2(16u));
                    uint2 _13591 = (uint2(_13434 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13593 = _13591.y;
                    uint _13597 = _13591.x + (_13593 * 1664525u);
                    uint2 _37540 = uint2(_13597, _13593 + (_13597 * 1664525u));
                    uint2 _13610 = _37540 ^ (_37540 >> uint2(16u));
                    uint _13612 = _13610.y;
                    uint _13616 = _13610.x + (_13612 * 1664525u);
                    uint2 _37541 = uint2(_13616, _13612 + (_13616 * 1664525u));
                    uint2 _13629 = _37541 ^ (_37541 >> uint2(16u));
                    uint2 _13643 = (uint2(_13434 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13645 = _13643.y;
                    uint _13649 = _13643.x + (_13645 * 1664525u);
                    uint2 _37542 = uint2(_13649, _13645 + (_13649 * 1664525u));
                    uint2 _13662 = _37542 ^ (_37542 >> uint2(16u));
                    uint _13664 = _13662.y;
                    uint _13668 = _13662.x + (_13664 * 1664525u);
                    uint2 _37543 = uint2(_13668, _13664 + (_13668 * 1664525u));
                    uint2 _13681 = _37543 ^ (_37543 >> uint2(16u));
                    float _13469 = _13442.x;
                    float2 _11602 = (_4830._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _13701 = fract(_11602);
                    int2 _13704 = int2(floor(_11602));
                    float2 _13712 = (_13701 * _13701) * (float2(3.0) - (_13701 * 2.0));
                    uint2 _13757 = (uint2(_13704) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13759 = _13757.y;
                    uint _13763 = _13757.x + (_13759 * 1664525u);
                    uint2 _37544 = uint2(_13763, _13759 + (_13763 * 1664525u));
                    uint2 _13776 = _37544 ^ (_37544 >> uint2(16u));
                    uint _13778 = _13776.y;
                    uint _13782 = _13776.x + (_13778 * 1664525u);
                    uint2 _37545 = uint2(_13782, _13778 + (_13782 * 1664525u));
                    uint2 _13795 = _37545 ^ (_37545 >> uint2(16u));
                    uint2 _13809 = (uint2(_13704 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13811 = _13809.y;
                    uint _13815 = _13809.x + (_13811 * 1664525u);
                    uint2 _37546 = uint2(_13815, _13811 + (_13815 * 1664525u));
                    uint2 _13828 = _37546 ^ (_37546 >> uint2(16u));
                    uint _13830 = _13828.y;
                    uint _13834 = _13828.x + (_13830 * 1664525u);
                    uint2 _37547 = uint2(_13834, _13830 + (_13834 * 1664525u));
                    uint2 _13847 = _37547 ^ (_37547 >> uint2(16u));
                    uint2 _13861 = (uint2(_13704 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13863 = _13861.y;
                    uint _13867 = _13861.x + (_13863 * 1664525u);
                    uint2 _37548 = uint2(_13867, _13863 + (_13867 * 1664525u));
                    uint2 _13880 = _37548 ^ (_37548 >> uint2(16u));
                    uint _13882 = _13880.y;
                    uint _13886 = _13880.x + (_13882 * 1664525u);
                    uint2 _37549 = uint2(_13886, _13882 + (_13886 * 1664525u));
                    uint2 _13899 = _37549 ^ (_37549 >> uint2(16u));
                    uint2 _13913 = (uint2(_13704 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13915 = _13913.y;
                    uint _13919 = _13913.x + (_13915 * 1664525u);
                    uint2 _37550 = uint2(_13919, _13915 + (_13919 * 1664525u));
                    uint2 _13932 = _37550 ^ (_37550 >> uint2(16u));
                    uint _13934 = _13932.y;
                    uint _13938 = _13932.x + (_13934 * 1664525u);
                    uint2 _37551 = uint2(_13938, _13934 + (_13938 * 1664525u));
                    uint2 _13951 = _37551 ^ (_37551 >> uint2(16u));
                    float _13739 = _13712.x;
                    float2 _11608 = (_4830._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _13971 = fract(_11608);
                    int2 _13974 = int2(floor(_11608));
                    float2 _13982 = (_13971 * _13971) * (float2(3.0) - (_13971 * 2.0));
                    uint2 _14027 = (uint2(_13974) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14029 = _14027.y;
                    uint _14033 = _14027.x + (_14029 * 1664525u);
                    uint2 _37552 = uint2(_14033, _14029 + (_14033 * 1664525u));
                    uint2 _14046 = _37552 ^ (_37552 >> uint2(16u));
                    uint _14048 = _14046.y;
                    uint _14052 = _14046.x + (_14048 * 1664525u);
                    uint2 _37553 = uint2(_14052, _14048 + (_14052 * 1664525u));
                    uint2 _14065 = _37553 ^ (_37553 >> uint2(16u));
                    uint2 _14079 = (uint2(_13974 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14081 = _14079.y;
                    uint _14085 = _14079.x + (_14081 * 1664525u);
                    uint2 _37554 = uint2(_14085, _14081 + (_14085 * 1664525u));
                    uint2 _14098 = _37554 ^ (_37554 >> uint2(16u));
                    uint _14100 = _14098.y;
                    uint _14104 = _14098.x + (_14100 * 1664525u);
                    uint2 _37555 = uint2(_14104, _14100 + (_14104 * 1664525u));
                    uint2 _14117 = _37555 ^ (_37555 >> uint2(16u));
                    uint2 _14131 = (uint2(_13974 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14133 = _14131.y;
                    uint _14137 = _14131.x + (_14133 * 1664525u);
                    uint2 _37556 = uint2(_14137, _14133 + (_14137 * 1664525u));
                    uint2 _14150 = _37556 ^ (_37556 >> uint2(16u));
                    uint _14152 = _14150.y;
                    uint _14156 = _14150.x + (_14152 * 1664525u);
                    uint2 _37557 = uint2(_14156, _14152 + (_14156 * 1664525u));
                    uint2 _14169 = _37557 ^ (_37557 >> uint2(16u));
                    uint2 _14183 = (uint2(_13974 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14185 = _14183.y;
                    uint _14189 = _14183.x + (_14185 * 1664525u);
                    uint2 _37558 = uint2(_14189, _14185 + (_14189 * 1664525u));
                    uint2 _14202 = _37558 ^ (_37558 >> uint2(16u));
                    uint _14204 = _14202.y;
                    uint _14208 = _14202.x + (_14204 * 1664525u);
                    uint2 _37559 = uint2(_14208, _14204 + (_14208 * 1664525u));
                    uint2 _14221 = _37559 ^ (_37559 >> uint2(16u));
                    float _14009 = _13982.x;
                    float _11625 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_11570))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _11450))) * _11573) * _11455) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_13795.x ^ _13795.y) >> 8u) * 5.9604644775390625e-08, float((_13847.x ^ _13847.y) >> 8u) * 5.9604644775390625e-08, _13739), mix(float((_13899.x ^ _13899.y) >> 8u) * 5.9604644775390625e-08, float((_13951.x ^ _13951.y) >> 8u) * 5.9604644775390625e-08, _13739), _13712.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_14065.x ^ _14065.y) >> 8u) * 5.9604644775390625e-08, float((_14117.x ^ _14117.y) >> 8u) * 5.9604644775390625e-08, _14009), mix(float((_14169.x ^ _14169.y) >> 8u) * 5.9604644775390625e-08, float((_14221.x ^ _14221.y) >> 8u) * 5.9604644775390625e-08, _14009), _13982.y)));
                    float3 _11630 = (_13092 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1233.sample(_1233Smplr, float2(_13131.x, _13131.y * 0.5), gradient2d(_13102 * float2(1.0, 0.5), _13104 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11570 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11570 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_13525.x ^ _13525.y) >> 8u) * 5.9604644775390625e-08, float((_13577.x ^ _13577.y) >> 8u) * 5.9604644775390625e-08, _13469), mix(float((_13629.x ^ _13629.y) >> 8u) * 5.9604644775390625e-08, float((_13681.x ^ _13681.y) >> 8u) * 5.9604644775390625e-08, _13469), _13442.y))) * _11573) * _11455)));
                    float3 _11637 = mix(_11630, _11630 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _11625));
                    float _11651 = _11415.x;
                    float _11658 = _11415.y;
                    float _11670 = _11422.w * 63.75;
                    float2 _11674 = (_4830._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _14241 = fract(_11674);
                    int2 _14244 = int2(floor(_11674));
                    float2 _14252 = (_14241 * _14241) * (float2(3.0) - (_14241 * 2.0));
                    uint2 _14297 = (uint2(_14244) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14299 = _14297.y;
                    uint _14303 = _14297.x + (_14299 * 1664525u);
                    uint2 _37560 = uint2(_14303, _14299 + (_14303 * 1664525u));
                    uint2 _14316 = _37560 ^ (_37560 >> uint2(16u));
                    uint _14318 = _14316.y;
                    uint _14322 = _14316.x + (_14318 * 1664525u);
                    uint2 _37561 = uint2(_14322, _14318 + (_14322 * 1664525u));
                    uint2 _14335 = _37561 ^ (_37561 >> uint2(16u));
                    uint2 _14349 = (uint2(_14244 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14351 = _14349.y;
                    uint _14355 = _14349.x + (_14351 * 1664525u);
                    uint2 _37562 = uint2(_14355, _14351 + (_14355 * 1664525u));
                    uint2 _14368 = _37562 ^ (_37562 >> uint2(16u));
                    uint _14370 = _14368.y;
                    uint _14374 = _14368.x + (_14370 * 1664525u);
                    uint2 _37563 = uint2(_14374, _14370 + (_14374 * 1664525u));
                    uint2 _14387 = _37563 ^ (_37563 >> uint2(16u));
                    uint2 _14401 = (uint2(_14244 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14403 = _14401.y;
                    uint _14407 = _14401.x + (_14403 * 1664525u);
                    uint2 _37564 = uint2(_14407, _14403 + (_14407 * 1664525u));
                    uint2 _14420 = _37564 ^ (_37564 >> uint2(16u));
                    uint _14422 = _14420.y;
                    uint _14426 = _14420.x + (_14422 * 1664525u);
                    uint2 _37565 = uint2(_14426, _14422 + (_14426 * 1664525u));
                    uint2 _14439 = _37565 ^ (_37565 >> uint2(16u));
                    uint2 _14453 = (uint2(_14244 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14455 = _14453.y;
                    uint _14459 = _14453.x + (_14455 * 1664525u);
                    uint2 _37566 = uint2(_14459, _14455 + (_14459 * 1664525u));
                    uint2 _14472 = _37566 ^ (_37566 >> uint2(16u));
                    uint _14474 = _14472.y;
                    uint _14478 = _14472.x + (_14474 * 1664525u);
                    uint2 _37567 = uint2(_14478, _14474 + (_14478 * 1664525u));
                    uint2 _14491 = _37567 ^ (_37567 >> uint2(16u));
                    float _14279 = _14252.x;
                    float _11677 = (mix(mix(float((_14335.x ^ _14335.y) >> 8u) * 5.9604644775390625e-08, float((_14387.x ^ _14387.y) >> 8u) * 5.9604644775390625e-08, _14279), mix(float((_14439.x ^ _14439.y) >> 8u) * 5.9604644775390625e-08, float((_14491.x ^ _14491.y) >> 8u) * 5.9604644775390625e-08, _14279), _14252.y) - 0.5) * 1.60000002384185791015625;
                    float _11688 = (1.0 - smoothstep(1.0 + _11677, 3.0 + _11677, _11670)) * (1.0 - step(60.0, _11670));
                    float3 _11700 = fast::normalize(_4830._m1);
                    float2 _11704 = (_4830._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _14511 = fract(_11704);
                    int2 _14514 = int2(floor(_11704));
                    float2 _14522 = (_14511 * _14511) * (float2(3.0) - (_14511 * 2.0));
                    uint2 _14567 = (uint2(_14514) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14569 = _14567.y;
                    uint _14573 = _14567.x + (_14569 * 1664525u);
                    uint2 _37568 = uint2(_14573, _14569 + (_14573 * 1664525u));
                    uint2 _14586 = _37568 ^ (_37568 >> uint2(16u));
                    uint _14588 = _14586.y;
                    uint _14592 = _14586.x + (_14588 * 1664525u);
                    uint2 _37569 = uint2(_14592, _14588 + (_14592 * 1664525u));
                    uint2 _14605 = _37569 ^ (_37569 >> uint2(16u));
                    uint2 _14619 = (uint2(_14514 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14621 = _14619.y;
                    uint _14625 = _14619.x + (_14621 * 1664525u);
                    uint2 _37570 = uint2(_14625, _14621 + (_14625 * 1664525u));
                    uint2 _14638 = _37570 ^ (_37570 >> uint2(16u));
                    uint _14640 = _14638.y;
                    uint _14644 = _14638.x + (_14640 * 1664525u);
                    uint2 _37571 = uint2(_14644, _14640 + (_14644 * 1664525u));
                    uint2 _14657 = _37571 ^ (_37571 >> uint2(16u));
                    uint2 _14671 = (uint2(_14514 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14673 = _14671.y;
                    uint _14677 = _14671.x + (_14673 * 1664525u);
                    uint2 _37572 = uint2(_14677, _14673 + (_14677 * 1664525u));
                    uint2 _14690 = _37572 ^ (_37572 >> uint2(16u));
                    uint _14692 = _14690.y;
                    uint _14696 = _14690.x + (_14692 * 1664525u);
                    uint2 _37573 = uint2(_14696, _14692 + (_14696 * 1664525u));
                    uint2 _14709 = _37573 ^ (_37573 >> uint2(16u));
                    uint2 _14723 = (uint2(_14514 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14725 = _14723.y;
                    uint _14729 = _14723.x + (_14725 * 1664525u);
                    uint2 _37574 = uint2(_14729, _14725 + (_14729 * 1664525u));
                    uint2 _14742 = _37574 ^ (_37574 >> uint2(16u));
                    uint _14744 = _14742.y;
                    uint _14748 = _14742.x + (_14744 * 1664525u);
                    uint2 _37575 = uint2(_14748, _14744 + (_14748 * 1664525u));
                    uint2 _14761 = _37575 ^ (_37575 >> uint2(16u));
                    float _14549 = _14522.x;
                    float2 _11711 = (_4830._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _14781 = fract(_11711);
                    int2 _14784 = int2(floor(_11711));
                    float2 _14792 = (_14781 * _14781) * (float2(3.0) - (_14781 * 2.0));
                    uint2 _14837 = (uint2(_14784) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14839 = _14837.y;
                    uint _14843 = _14837.x + (_14839 * 1664525u);
                    uint2 _37576 = uint2(_14843, _14839 + (_14843 * 1664525u));
                    uint2 _14856 = _37576 ^ (_37576 >> uint2(16u));
                    uint _14858 = _14856.y;
                    uint _14862 = _14856.x + (_14858 * 1664525u);
                    uint2 _37577 = uint2(_14862, _14858 + (_14862 * 1664525u));
                    uint2 _14875 = _37577 ^ (_37577 >> uint2(16u));
                    uint2 _14889 = (uint2(_14784 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14891 = _14889.y;
                    uint _14895 = _14889.x + (_14891 * 1664525u);
                    uint2 _37578 = uint2(_14895, _14891 + (_14895 * 1664525u));
                    uint2 _14908 = _37578 ^ (_37578 >> uint2(16u));
                    uint _14910 = _14908.y;
                    uint _14914 = _14908.x + (_14910 * 1664525u);
                    uint2 _37579 = uint2(_14914, _14910 + (_14914 * 1664525u));
                    uint2 _14927 = _37579 ^ (_37579 >> uint2(16u));
                    uint2 _14941 = (uint2(_14784 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14943 = _14941.y;
                    uint _14947 = _14941.x + (_14943 * 1664525u);
                    uint2 _37580 = uint2(_14947, _14943 + (_14947 * 1664525u));
                    uint2 _14960 = _37580 ^ (_37580 >> uint2(16u));
                    uint _14962 = _14960.y;
                    uint _14966 = _14960.x + (_14962 * 1664525u);
                    uint2 _37581 = uint2(_14966, _14962 + (_14966 * 1664525u));
                    uint2 _14979 = _37581 ^ (_37581 >> uint2(16u));
                    uint2 _14993 = (uint2(_14784 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14995 = _14993.y;
                    uint _14999 = _14993.x + (_14995 * 1664525u);
                    uint2 _37582 = uint2(_14999, _14995 + (_14999 * 1664525u));
                    uint2 _15012 = _37582 ^ (_37582 >> uint2(16u));
                    uint _15014 = _15012.y;
                    uint _15018 = _15012.x + (_15014 * 1664525u);
                    uint2 _37583 = uint2(_15018, _15014 + (_15018 * 1664525u));
                    uint2 _15031 = _37583 ^ (_37583 >> uint2(16u));
                    float _14819 = _14792.x;
                    float2 _11719 = (_4830._m0.xy * 9.0) + float2(71.0);
                    float2 _15051 = fract(_11719);
                    int2 _15054 = int2(floor(_11719));
                    float2 _15062 = (_15051 * _15051) * (float2(3.0) - (_15051 * 2.0));
                    uint2 _15107 = (uint2(_15054) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15109 = _15107.y;
                    uint _15113 = _15107.x + (_15109 * 1664525u);
                    uint2 _37584 = uint2(_15113, _15109 + (_15113 * 1664525u));
                    uint2 _15126 = _37584 ^ (_37584 >> uint2(16u));
                    uint _15128 = _15126.y;
                    uint _15132 = _15126.x + (_15128 * 1664525u);
                    uint2 _37585 = uint2(_15132, _15128 + (_15132 * 1664525u));
                    uint2 _15145 = _37585 ^ (_37585 >> uint2(16u));
                    uint2 _15159 = (uint2(_15054 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15161 = _15159.y;
                    uint _15165 = _15159.x + (_15161 * 1664525u);
                    uint2 _37586 = uint2(_15165, _15161 + (_15165 * 1664525u));
                    uint2 _15178 = _37586 ^ (_37586 >> uint2(16u));
                    uint _15180 = _15178.y;
                    uint _15184 = _15178.x + (_15180 * 1664525u);
                    uint2 _37587 = uint2(_15184, _15180 + (_15184 * 1664525u));
                    uint2 _15197 = _37587 ^ (_37587 >> uint2(16u));
                    uint2 _15211 = (uint2(_15054 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15213 = _15211.y;
                    uint _15217 = _15211.x + (_15213 * 1664525u);
                    uint2 _37588 = uint2(_15217, _15213 + (_15217 * 1664525u));
                    uint2 _15230 = _37588 ^ (_37588 >> uint2(16u));
                    uint _15232 = _15230.y;
                    uint _15236 = _15230.x + (_15232 * 1664525u);
                    uint2 _37589 = uint2(_15236, _15232 + (_15236 * 1664525u));
                    uint2 _15249 = _37589 ^ (_37589 >> uint2(16u));
                    uint2 _15263 = (uint2(_15054 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15265 = _15263.y;
                    uint _15269 = _15263.x + (_15265 * 1664525u);
                    uint2 _37590 = uint2(_15269, _15265 + (_15269 * 1664525u));
                    uint2 _15282 = _37590 ^ (_37590 >> uint2(16u));
                    uint _15284 = _15282.y;
                    uint _15288 = _15282.x + (_15284 * 1664525u);
                    uint2 _37591 = uint2(_15288, _15284 + (_15288 * 1664525u));
                    uint2 _15301 = _37591 ^ (_37591 >> uint2(16u));
                    float _15089 = _15062.x;
                    float _11723 = (((mix(mix(float((_14605.x ^ _14605.y) >> 8u) * 5.9604644775390625e-08, float((_14657.x ^ _14657.y) >> 8u) * 5.9604644775390625e-08, _14549), mix(float((_14709.x ^ _14709.y) >> 8u) * 5.9604644775390625e-08, float((_14761.x ^ _14761.y) >> 8u) * 5.9604644775390625e-08, _14549), _14522.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_14875.x ^ _14875.y) >> 8u) * 5.9604644775390625e-08, float((_14927.x ^ _14927.y) >> 8u) * 5.9604644775390625e-08, _14819), mix(float((_14979.x ^ _14979.y) >> 8u) * 5.9604644775390625e-08, float((_15031.x ^ _15031.y) >> 8u) * 5.9604644775390625e-08, _14819), _14792.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_15145.x ^ _15145.y) >> 8u) * 5.9604644775390625e-08, float((_15197.x ^ _15197.y) >> 8u) * 5.9604644775390625e-08, _15089), mix(float((_15249.x ^ _15249.y) >> 8u) * 5.9604644775390625e-08, float((_15301.x ^ _15301.y) >> 8u) * 5.9604644775390625e-08, _15089), _15062.y) - 0.5) * 0.02999999932944774627685546875);
                    float _11726 = _11700.z;
                    float _11729 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _11726 + fast::clamp(_11723, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _11733 = powr(abs(_11700.xy), float2(4.0));
                    float2 _11742 = _11733 / float2((_11733.x + _11733.y) + 9.9999997473787516355514526367188e-05);
                    float _11748 = _11742.x;
                    float _11749 = mix(_4830._m0.y, _4830._m0.x, _11748);
                    float2 _11760 = float2(_4830._m0.xz);
                    float2 _11761 = _11760 * 0.20000000298023223876953125;
                    float2 _15316 = dfdx(_11761);
                    float2 _15318 = dfdy(_11761);
                    float _15323 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15337 = (0.5 * exp2(log2(fast::max(fast::max(length(_15316), length(_15318)) * _15323, 1.0)))) / _15323;
                    float2 _15345 = fast::clamp(fract(_11761), float2(_15337), float2(1.0 - _15337));
                    float2 _11767 = float2(_4830._m0.yz);
                    float2 _11768 = _11767 * 0.20000000298023223876953125;
                    float2 _15370 = dfdx(_11768);
                    float2 _15372 = dfdy(_11768);
                    float _15377 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15391 = (0.5 * exp2(log2(fast::max(fast::max(length(_15370), length(_15372)) * _15377, 1.0)))) / _15377;
                    float2 _15399 = fast::clamp(fract(_11768), float2(_15391), float2(1.0 - _15391));
                    float3 _11772 = float3(_11748);
                    float2 _11775 = _4830._m0.xy * 0.20000000298023223876953125;
                    float2 _15424 = dfdx(_11775);
                    float2 _15426 = dfdy(_11775);
                    float _15431 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15445 = (0.5 * exp2(log2(fast::max(fast::max(length(_15424), length(_15426)) * _15431, 1.0)))) / _15431;
                    float2 _15453 = fast::clamp(fract(_11775), float2(_15445), float2(1.0 - _15445));
                    float3 _11778 = float3(smoothstep(0.5, 0.800000011920928955078125, _11726));
                    float2 _11787 = (_11760 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15478 = dfdx(_11787);
                    float2 _15480 = dfdy(_11787);
                    float _15485 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15499 = (0.5 * exp2(log2(fast::max(fast::max(length(_15478), length(_15480)) * _15485, 1.0)))) / _15485;
                    float2 _15507 = fast::clamp(fract(_11787), float2(_15499), float2(1.0 - _15499));
                    float2 _11796 = (_11767 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15532 = dfdx(_11796);
                    float2 _15534 = dfdy(_11796);
                    float _15539 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15553 = (0.5 * exp2(log2(fast::max(fast::max(length(_15532), length(_15534)) * _15539, 1.0)))) / _15539;
                    float2 _15561 = fast::clamp(fract(_11796), float2(_15553), float2(1.0 - _15553));
                    float2 _11805 = (_4830._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15586 = dfdx(_11805);
                    float2 _15588 = dfdy(_11805);
                    float _15593 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15607 = (0.5 * exp2(log2(fast::max(fast::max(length(_15586), length(_15588)) * _15593, 1.0)))) / _15593;
                    float2 _15615 = fast::clamp(fract(_11805), float2(_15607), float2(1.0 - _15607));
                    float2 _11813 = (_4830._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _15645 = fract(_11813);
                    int2 _15648 = int2(floor(_11813));
                    float2 _15656 = (_15645 * _15645) * (float2(3.0) - (_15645 * 2.0));
                    uint2 _15701 = (uint2(_15648) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15703 = _15701.y;
                    uint _15707 = _15701.x + (_15703 * 1664525u);
                    uint2 _37592 = uint2(_15707, _15703 + (_15707 * 1664525u));
                    uint2 _15720 = _37592 ^ (_37592 >> uint2(16u));
                    uint _15722 = _15720.y;
                    uint _15726 = _15720.x + (_15722 * 1664525u);
                    uint2 _37593 = uint2(_15726, _15722 + (_15726 * 1664525u));
                    uint2 _15739 = _37593 ^ (_37593 >> uint2(16u));
                    uint2 _15753 = (uint2(_15648 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15755 = _15753.y;
                    uint _15759 = _15753.x + (_15755 * 1664525u);
                    uint2 _37594 = uint2(_15759, _15755 + (_15759 * 1664525u));
                    uint2 _15772 = _37594 ^ (_37594 >> uint2(16u));
                    uint _15774 = _15772.y;
                    uint _15778 = _15772.x + (_15774 * 1664525u);
                    uint2 _37595 = uint2(_15778, _15774 + (_15778 * 1664525u));
                    uint2 _15791 = _37595 ^ (_37595 >> uint2(16u));
                    uint2 _15805 = (uint2(_15648 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15807 = _15805.y;
                    uint _15811 = _15805.x + (_15807 * 1664525u);
                    uint2 _37596 = uint2(_15811, _15807 + (_15811 * 1664525u));
                    uint2 _15824 = _37596 ^ (_37596 >> uint2(16u));
                    uint _15826 = _15824.y;
                    uint _15830 = _15824.x + (_15826 * 1664525u);
                    uint2 _37597 = uint2(_15830, _15826 + (_15830 * 1664525u));
                    uint2 _15843 = _37597 ^ (_37597 >> uint2(16u));
                    uint2 _15857 = (uint2(_15648 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15859 = _15857.y;
                    uint _15863 = _15857.x + (_15859 * 1664525u);
                    uint2 _37598 = uint2(_15863, _15859 + (_15863 * 1664525u));
                    uint2 _15876 = _37598 ^ (_37598 >> uint2(16u));
                    uint _15878 = _15876.y;
                    uint _15882 = _15876.x + (_15878 * 1664525u);
                    uint2 _37599 = uint2(_15882, _15878 + (_15882 * 1664525u));
                    uint2 _15895 = _37599 ^ (_37599 >> uint2(16u));
                    float _15683 = _15656.x;
                    float2 _11826 = (float2(_4830._m0.x + _4830._m0.y, _4830._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _15915 = fract(_11826);
                    int2 _15918 = int2(floor(_11826));
                    float2 _15926 = (_15915 * _15915) * (float2(3.0) - (_15915 * 2.0));
                    uint2 _15971 = (uint2(_15918) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15973 = _15971.y;
                    uint _15977 = _15971.x + (_15973 * 1664525u);
                    uint2 _37600 = uint2(_15977, _15973 + (_15977 * 1664525u));
                    uint2 _15990 = _37600 ^ (_37600 >> uint2(16u));
                    uint _15992 = _15990.y;
                    uint _15996 = _15990.x + (_15992 * 1664525u);
                    uint2 _37601 = uint2(_15996, _15992 + (_15996 * 1664525u));
                    uint2 _16009 = _37601 ^ (_37601 >> uint2(16u));
                    uint2 _16023 = (uint2(_15918 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16025 = _16023.y;
                    uint _16029 = _16023.x + (_16025 * 1664525u);
                    uint2 _37602 = uint2(_16029, _16025 + (_16029 * 1664525u));
                    uint2 _16042 = _37602 ^ (_37602 >> uint2(16u));
                    uint _16044 = _16042.y;
                    uint _16048 = _16042.x + (_16044 * 1664525u);
                    uint2 _37603 = uint2(_16048, _16044 + (_16048 * 1664525u));
                    uint2 _16061 = _37603 ^ (_37603 >> uint2(16u));
                    uint2 _16075 = (uint2(_15918 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16077 = _16075.y;
                    uint _16081 = _16075.x + (_16077 * 1664525u);
                    uint2 _37604 = uint2(_16081, _16077 + (_16081 * 1664525u));
                    uint2 _16094 = _37604 ^ (_37604 >> uint2(16u));
                    uint _16096 = _16094.y;
                    uint _16100 = _16094.x + (_16096 * 1664525u);
                    uint2 _37605 = uint2(_16100, _16096 + (_16100 * 1664525u));
                    uint2 _16113 = _37605 ^ (_37605 >> uint2(16u));
                    uint2 _16127 = (uint2(_15918 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16129 = _16127.y;
                    uint _16133 = _16127.x + (_16129 * 1664525u);
                    uint2 _37606 = uint2(_16133, _16129 + (_16133 * 1664525u));
                    uint2 _16146 = _37606 ^ (_37606 >> uint2(16u));
                    uint _16148 = _16146.y;
                    uint _16152 = _16146.x + (_16148 * 1664525u);
                    uint2 _37607 = uint2(_16152, _16148 + (_16152 * 1664525u));
                    uint2 _16165 = _37607 ^ (_37607 >> uint2(16u));
                    float _15953 = _15926.x;
                    float2 _11849 = float2(_11749 * 0.17000000178813934326171875, _4830._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _16185 = fract(_11849);
                    int2 _16188 = int2(floor(_11849));
                    float2 _16196 = (_16185 * _16185) * (float2(3.0) - (_16185 * 2.0));
                    uint2 _16241 = (uint2(_16188) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16243 = _16241.y;
                    uint _16247 = _16241.x + (_16243 * 1664525u);
                    uint2 _37608 = uint2(_16247, _16243 + (_16247 * 1664525u));
                    uint2 _16260 = _37608 ^ (_37608 >> uint2(16u));
                    uint _16262 = _16260.y;
                    uint _16266 = _16260.x + (_16262 * 1664525u);
                    uint2 _37609 = uint2(_16266, _16262 + (_16266 * 1664525u));
                    uint2 _16279 = _37609 ^ (_37609 >> uint2(16u));
                    uint2 _16293 = (uint2(_16188 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16295 = _16293.y;
                    uint _16299 = _16293.x + (_16295 * 1664525u);
                    uint2 _37610 = uint2(_16299, _16295 + (_16299 * 1664525u));
                    uint2 _16312 = _37610 ^ (_37610 >> uint2(16u));
                    uint _16314 = _16312.y;
                    uint _16318 = _16312.x + (_16314 * 1664525u);
                    uint2 _37611 = uint2(_16318, _16314 + (_16318 * 1664525u));
                    uint2 _16331 = _37611 ^ (_37611 >> uint2(16u));
                    uint2 _16345 = (uint2(_16188 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16347 = _16345.y;
                    uint _16351 = _16345.x + (_16347 * 1664525u);
                    uint2 _37612 = uint2(_16351, _16347 + (_16351 * 1664525u));
                    uint2 _16364 = _37612 ^ (_37612 >> uint2(16u));
                    uint _16366 = _16364.y;
                    uint _16370 = _16364.x + (_16366 * 1664525u);
                    uint2 _37613 = uint2(_16370, _16366 + (_16370 * 1664525u));
                    uint2 _16383 = _37613 ^ (_37613 >> uint2(16u));
                    uint2 _16397 = (uint2(_16188 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16399 = _16397.y;
                    uint _16403 = _16397.x + (_16399 * 1664525u);
                    uint2 _37614 = uint2(_16403, _16399 + (_16403 * 1664525u));
                    uint2 _16416 = _37614 ^ (_37614 >> uint2(16u));
                    uint _16418 = _16416.y;
                    uint _16422 = _16416.x + (_16418 * 1664525u);
                    uint2 _37615 = uint2(_16422, _16418 + (_16422 * 1664525u));
                    uint2 _16435 = _37615 ^ (_37615 >> uint2(16u));
                    float _16223 = _16196.x;
                    float2 _11860 = float2(_11749 * 0.300000011920928955078125, 3.0);
                    float2 _16455 = fract(_11860);
                    int2 _16458 = int2(floor(_11860));
                    float2 _16466 = (_16455 * _16455) * (float2(3.0) - (_16455 * 2.0));
                    uint2 _16511 = (uint2(_16458) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16513 = _16511.y;
                    uint _16517 = _16511.x + (_16513 * 1664525u);
                    uint2 _37616 = uint2(_16517, _16513 + (_16517 * 1664525u));
                    uint2 _16530 = _37616 ^ (_37616 >> uint2(16u));
                    uint _16532 = _16530.y;
                    uint _16536 = _16530.x + (_16532 * 1664525u);
                    uint2 _37617 = uint2(_16536, _16532 + (_16536 * 1664525u));
                    uint2 _16549 = _37617 ^ (_37617 >> uint2(16u));
                    uint2 _16563 = (uint2(_16458 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16565 = _16563.y;
                    uint _16569 = _16563.x + (_16565 * 1664525u);
                    uint2 _37618 = uint2(_16569, _16565 + (_16569 * 1664525u));
                    uint2 _16582 = _37618 ^ (_37618 >> uint2(16u));
                    uint _16584 = _16582.y;
                    uint _16588 = _16582.x + (_16584 * 1664525u);
                    uint2 _37619 = uint2(_16588, _16584 + (_16588 * 1664525u));
                    uint2 _16601 = _37619 ^ (_37619 >> uint2(16u));
                    uint2 _16615 = (uint2(_16458 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16617 = _16615.y;
                    uint _16621 = _16615.x + (_16617 * 1664525u);
                    uint2 _37620 = uint2(_16621, _16617 + (_16621 * 1664525u));
                    uint2 _16634 = _37620 ^ (_37620 >> uint2(16u));
                    uint _16636 = _16634.y;
                    uint _16640 = _16634.x + (_16636 * 1664525u);
                    uint2 _37621 = uint2(_16640, _16636 + (_16640 * 1664525u));
                    uint2 _16653 = _37621 ^ (_37621 >> uint2(16u));
                    uint2 _16667 = (uint2(_16458 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16669 = _16667.y;
                    uint _16673 = _16667.x + (_16669 * 1664525u);
                    uint2 _37622 = uint2(_16673, _16669 + (_16673 * 1664525u));
                    uint2 _16686 = _37622 ^ (_37622 >> uint2(16u));
                    uint _16688 = _16686.y;
                    uint _16692 = _16686.x + (_16688 * 1664525u);
                    uint2 _37623 = uint2(_16692, _16688 + (_16692 * 1664525u));
                    uint2 _16705 = _37623 ^ (_37623 >> uint2(16u));
                    float _16493 = _16466.x;
                    float _11864 = fract(((_4830._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_16279.x ^ _16279.y) >> 8u) * 5.9604644775390625e-08, float((_16331.x ^ _16331.y) >> 8u) * 5.9604644775390625e-08, _16223), mix(float((_16383.x ^ _16383.y) >> 8u) * 5.9604644775390625e-08, float((_16435.x ^ _16435.y) >> 8u) * 5.9604644775390625e-08, _16223), _16196.y))) + (0.5 * mix(mix(float((_16549.x ^ _16549.y) >> 8u) * 5.9604644775390625e-08, float((_16601.x ^ _16601.y) >> 8u) * 5.9604644775390625e-08, _16493), mix(float((_16653.x ^ _16653.y) >> 8u) * 5.9604644775390625e-08, float((_16705.x ^ _16705.y) >> 8u) * 5.9604644775390625e-08, _16493), _16466.y)));
                    float2 _11873 = float2(_11749 * 0.3300000131130218505859375, _4830._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _16725 = fract(_11873);
                    int2 _16728 = int2(floor(_11873));
                    float2 _16736 = (_16725 * _16725) * (float2(3.0) - (_16725 * 2.0));
                    uint2 _16781 = (uint2(_16728) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16783 = _16781.y;
                    uint _16787 = _16781.x + (_16783 * 1664525u);
                    uint2 _37624 = uint2(_16787, _16783 + (_16787 * 1664525u));
                    uint2 _16800 = _37624 ^ (_37624 >> uint2(16u));
                    uint _16802 = _16800.y;
                    uint _16806 = _16800.x + (_16802 * 1664525u);
                    uint2 _37625 = uint2(_16806, _16802 + (_16806 * 1664525u));
                    uint2 _16819 = _37625 ^ (_37625 >> uint2(16u));
                    uint2 _16833 = (uint2(_16728 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16835 = _16833.y;
                    uint _16839 = _16833.x + (_16835 * 1664525u);
                    uint2 _37626 = uint2(_16839, _16835 + (_16839 * 1664525u));
                    uint2 _16852 = _37626 ^ (_37626 >> uint2(16u));
                    uint _16854 = _16852.y;
                    uint _16858 = _16852.x + (_16854 * 1664525u);
                    uint2 _37627 = uint2(_16858, _16854 + (_16858 * 1664525u));
                    uint2 _16871 = _37627 ^ (_37627 >> uint2(16u));
                    uint2 _16885 = (uint2(_16728 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16887 = _16885.y;
                    uint _16891 = _16885.x + (_16887 * 1664525u);
                    uint2 _37628 = uint2(_16891, _16887 + (_16891 * 1664525u));
                    uint2 _16904 = _37628 ^ (_37628 >> uint2(16u));
                    uint _16906 = _16904.y;
                    uint _16910 = _16904.x + (_16906 * 1664525u);
                    uint2 _37629 = uint2(_16910, _16906 + (_16910 * 1664525u));
                    uint2 _16923 = _37629 ^ (_37629 >> uint2(16u));
                    uint2 _16937 = (uint2(_16728 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16939 = _16937.y;
                    uint _16943 = _16937.x + (_16939 * 1664525u);
                    uint2 _37630 = uint2(_16943, _16939 + (_16943 * 1664525u));
                    uint2 _16956 = _37630 ^ (_37630 >> uint2(16u));
                    uint _16958 = _16956.y;
                    uint _16962 = _16956.x + (_16958 * 1664525u);
                    uint2 _37631 = uint2(_16962, _16958 + (_16962 * 1664525u));
                    uint2 _16975 = _37631 ^ (_37631 >> uint2(16u));
                    float _16763 = _16736.x;
                    float2 _11901 = float2((_11749 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4830._m0.z), _4830._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _16995 = fract(_11901);
                    int2 _16998 = int2(floor(_11901));
                    float2 _17006 = (_16995 * _16995) * (float2(3.0) - (_16995 * 2.0));
                    uint2 _17051 = (uint2(_16998) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17053 = _17051.y;
                    uint _17057 = _17051.x + (_17053 * 1664525u);
                    uint2 _37632 = uint2(_17057, _17053 + (_17057 * 1664525u));
                    uint2 _17070 = _37632 ^ (_37632 >> uint2(16u));
                    uint _17072 = _17070.y;
                    uint _17076 = _17070.x + (_17072 * 1664525u);
                    uint2 _37633 = uint2(_17076, _17072 + (_17076 * 1664525u));
                    uint2 _17089 = _37633 ^ (_37633 >> uint2(16u));
                    uint2 _17103 = (uint2(_16998 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17105 = _17103.y;
                    uint _17109 = _17103.x + (_17105 * 1664525u);
                    uint2 _37634 = uint2(_17109, _17105 + (_17109 * 1664525u));
                    uint2 _17122 = _37634 ^ (_37634 >> uint2(16u));
                    uint _17124 = _17122.y;
                    uint _17128 = _17122.x + (_17124 * 1664525u);
                    uint2 _37635 = uint2(_17128, _17124 + (_17128 * 1664525u));
                    uint2 _17141 = _37635 ^ (_37635 >> uint2(16u));
                    uint2 _17155 = (uint2(_16998 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17157 = _17155.y;
                    uint _17161 = _17155.x + (_17157 * 1664525u);
                    uint2 _37636 = uint2(_17161, _17157 + (_17161 * 1664525u));
                    uint2 _17174 = _37636 ^ (_37636 >> uint2(16u));
                    uint _17176 = _17174.y;
                    uint _17180 = _17174.x + (_17176 * 1664525u);
                    uint2 _37637 = uint2(_17180, _17176 + (_17180 * 1664525u));
                    uint2 _17193 = _37637 ^ (_37637 >> uint2(16u));
                    uint2 _17207 = (uint2(_16998 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17209 = _17207.y;
                    uint _17213 = _17207.x + (_17209 * 1664525u);
                    uint2 _37638 = uint2(_17213, _17209 + (_17213 * 1664525u));
                    uint2 _17226 = _37638 ^ (_37638 >> uint2(16u));
                    uint _17228 = _17226.y;
                    uint _17232 = _17226.x + (_17228 * 1664525u);
                    uint2 _37639 = uint2(_17232, _17228 + (_17232 * 1664525u));
                    uint2 _17245 = _37639 ^ (_37639 >> uint2(16u));
                    float _17033 = _17006.x;
                    float2 _11915 = float2(_11749 * 2.099999904632568359375, _4830._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _17265 = fract(_11915);
                    int2 _17268 = int2(floor(_11915));
                    float2 _17276 = (_17265 * _17265) * (float2(3.0) - (_17265 * 2.0));
                    uint2 _17321 = (uint2(_17268) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17323 = _17321.y;
                    uint _17327 = _17321.x + (_17323 * 1664525u);
                    uint2 _37640 = uint2(_17327, _17323 + (_17327 * 1664525u));
                    uint2 _17340 = _37640 ^ (_37640 >> uint2(16u));
                    uint _17342 = _17340.y;
                    uint _17346 = _17340.x + (_17342 * 1664525u);
                    uint2 _37641 = uint2(_17346, _17342 + (_17346 * 1664525u));
                    uint2 _17359 = _37641 ^ (_37641 >> uint2(16u));
                    uint2 _17373 = (uint2(_17268 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17375 = _17373.y;
                    uint _17379 = _17373.x + (_17375 * 1664525u);
                    uint2 _37642 = uint2(_17379, _17375 + (_17379 * 1664525u));
                    uint2 _17392 = _37642 ^ (_37642 >> uint2(16u));
                    uint _17394 = _17392.y;
                    uint _17398 = _17392.x + (_17394 * 1664525u);
                    uint2 _37643 = uint2(_17398, _17394 + (_17398 * 1664525u));
                    uint2 _17411 = _37643 ^ (_37643 >> uint2(16u));
                    uint2 _17425 = (uint2(_17268 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17427 = _17425.y;
                    uint _17431 = _17425.x + (_17427 * 1664525u);
                    uint2 _37644 = uint2(_17431, _17427 + (_17431 * 1664525u));
                    uint2 _17444 = _37644 ^ (_37644 >> uint2(16u));
                    uint _17446 = _17444.y;
                    uint _17450 = _17444.x + (_17446 * 1664525u);
                    uint2 _37645 = uint2(_17450, _17446 + (_17450 * 1664525u));
                    uint2 _17463 = _37645 ^ (_37645 >> uint2(16u));
                    uint2 _17477 = (uint2(_17268 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17479 = _17477.y;
                    uint _17483 = _17477.x + (_17479 * 1664525u);
                    uint2 _37646 = uint2(_17483, _17479 + (_17483 * 1664525u));
                    uint2 _17496 = _37646 ^ (_37646 >> uint2(16u));
                    uint _17498 = _17496.y;
                    uint _17502 = _17496.x + (_17498 * 1664525u);
                    uint2 _37647 = uint2(_17502, _17498 + (_17502 * 1664525u));
                    uint2 _17515 = _37647 ^ (_37647 >> uint2(16u));
                    float _17303 = _17276.x;
                    float3 _11925 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1233.sample(_1233Smplr, float2(_15345.x, (_15345.y + 1.0) * 0.5), gradient2d(_15316 * float2(1.0, 0.5), _15318 * float2(1.0, 0.5))).xyz, _1233.sample(_1233Smplr, float2(_15399.x, (_15399.y + 1.0) * 0.5), gradient2d(_15370 * float2(1.0, 0.5), _15372 * float2(1.0, 0.5))).xyz, _11772), _1233.sample(_1233Smplr, float2(_15453.x, (_15453.y + 1.0) * 0.5), gradient2d(_15424 * float2(1.0, 0.5), _15426 * float2(1.0, 0.5))).xyz, _11778), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1233.sample(_1233Smplr, float2(_15507.x, (_15507.y + 1.0) * 0.5), gradient2d(_15478 * float2(1.0, 0.5), _15480 * float2(1.0, 0.5))).xyz, _1233.sample(_1233Smplr, float2(_15561.x, (_15561.y + 1.0) * 0.5), gradient2d(_15532 * float2(1.0, 0.5), _15534 * float2(1.0, 0.5))).xyz, _11772), _1233.sample(_1233Smplr, float2(_15615.x, (_15615.y + 1.0) * 0.5), gradient2d(_15586 * float2(1.0, 0.5), _15588 * float2(1.0, 0.5))).xyz, _11778), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _11864) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _11864))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _11864) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_16819.x ^ _16819.y) >> 8u) * 5.9604644775390625e-08, float((_16871.x ^ _16871.y) >> 8u) * 5.9604644775390625e-08, _16763), mix(float((_16923.x ^ _16923.y) >> 8u) * 5.9604644775390625e-08, float((_16975.x ^ _16975.y) >> 8u) * 5.9604644775390625e-08, _16763), _16736.y)))));
                    float _11930 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_17089.x ^ _17089.y) >> 8u) * 5.9604644775390625e-08, float((_17141.x ^ _17141.y) >> 8u) * 5.9604644775390625e-08, _17033), mix(float((_17193.x ^ _17193.y) >> 8u) * 5.9604644775390625e-08, float((_17245.x ^ _17245.y) >> 8u) * 5.9604644775390625e-08, _17033), _17006.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_17359.x ^ _17359.y) >> 8u) * 5.9604644775390625e-08, float((_17411.x ^ _17411.y) >> 8u) * 5.9604644775390625e-08, _17303), mix(float((_17463.x ^ _17463.y) >> 8u) * 5.9604644775390625e-08, float((_17515.x ^ _17515.y) >> 8u) * 5.9604644775390625e-08, _17303), _17276.y) - 0.5))));
                    float _11935 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_15739.x ^ _15739.y) >> 8u) * 5.9604644775390625e-08, float((_15791.x ^ _15791.y) >> 8u) * 5.9604644775390625e-08, _15683), mix(float((_15843.x ^ _15843.y) >> 8u) * 5.9604644775390625e-08, float((_15895.x ^ _15895.y) >> 8u) * 5.9604644775390625e-08, _15683), _15656.y)) + (0.4000000059604644775390625 * mix(mix(float((_16009.x ^ _16009.y) >> 8u) * 5.9604644775390625e-08, float((_16061.x ^ _16061.y) >> 8u) * 5.9604644775390625e-08, _15953), mix(float((_16113.x ^ _16113.y) >> 8u) * 5.9604644775390625e-08, float((_16165.x ^ _16165.y) >> 8u) * 5.9604644775390625e-08, _15953), _15926.y)));
                    float3 _11948 = mix(mix(mix(_11637, _11637 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_11479 * 0.89999997615814208984375)), _13092 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_11688)), ((_11925 * (1.0 - _11930)) * (0.800000011920928955078125 + _11935)) / fast::max(_1078._m0.xyz, float3(0.0500000007450580596923828125)), float3(_11729));
                    float4 _11241 = float4(_11948, fast::max(fast::max(fast::max(_11455 * 0.949999988079071044921875, _11479 * 0.550000011920928955078125) * (((step(0.0, _11651) * step(_11651, 1.0)) * step(0.0, _11658)) * step(_11658, 1.0)), _11688 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _11729))) * select(_4830._m8, _1078._m0, bool4((_1078._m32 & 8) != 0));
                    float4 _36189;
                    if (_11212)
                    {
                        float4 _33025 = _11241;
                        _33025.w = _11241.w * (1.0 - smoothstep(_1078._m24, _1078._m25, _5087));
                        _36189 = _33025;
                    }
                    else
                    {
                        _36189 = _11241;
                    }
                    if ((isunordered(_36189.w, 0.0040000001899898052215576171875) || _36189.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11289 = mix(powr(fast::max((powr(fast::max(_36189.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5148, float3(_1078._m19))) + (_36108 * _1078._m19), float3(0.0)), float3(0.4545454680919647216796875)), _377._m6.xyz, _5199);
                    float3 _36243;
                    if (_5213)
                    {
                        float3 _17548 = fast::normalize(_4830._m0 + _10706);
                        float4 _17582 = _949.sample(_949Smplr, float3(-_17548.x, _17548.yz));
                        float _17605 = fast::max(dot(_17548, _377._m31.xyz), 0.0);
                        float _17609 = 1.0 - abs(_17548.z);
                        float _36242;
                        do
                        {
                            if (_377._m7.z <= 0.0)
                            {
                                _36242 = 0.0;
                                break;
                            }
                            float3 _17664 = fast::normalize(_17548);
                            float _17666 = _17664.z;
                            float _36241;
                            if (_17666 > 0.0)
                            {
                                _36241 = fast::clamp((fast::max(_377._m35 - _10659, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_10659, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_17666 * _377._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _36241 = 1.0;
                            }
                            _36242 = (_10632 * (1.0 - smoothstep(0.0, _377._m7.z, _17666))) * mix(_36241, 1.0, _377._m36);
                            break;
                        } while(false);
                        _36243 = mix(_11289, mix((_17582.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_17605 * _17605) * _17605) * _17605) * _17609) * _17609) + (0.5 * powr(_17605, 64.0)))), _377._m6.xyz, float3(fast::max(_36242, _377._m6.w * _377._m30.w))), float3(_36172));
                    }
                    else
                    {
                        _36243 = _11289;
                    }
                    float4 _11301 = out.m_4862;
                    float3 _11307 = mix(_11301.xyz, _36243, float3(_36189.w));
                    out.m_4862.x = _11307.x;
                    out.m_4862.y = _11307.y;
                    out.m_4862.z = _11307.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5247 = (_1078._m14 & 6291456) != 0;
            bool _5253;
            if (_5247)
            {
                _5253 = _3995._m2 >= 0;
            }
            else
            {
                _5253 = _5247;
            }
            bool _5261;
            if (_5253)
            {
                _5261 = _3995._m3 != 0;
            }
            else
            {
                _5261 = _5253;
            }
            float2 _34913;
            if (_5253)
            {
                _34913 = gl_FragCoord.xy / float2(_377._m0.zw);
            }
            else
            {
                _34913 = _34910;
            }
            float2 _34920;
            if (_5261)
            {
                float2 _33037 = _34913;
                _33037.x = 1.0 - _34913.x;
                _34920 = _33037;
            }
            else
            {
                _34920 = _34913;
            }
            bool _5293;
            if (_5253)
            {
                _5293 = (_1078._m14 & 16384) == 16384;
            }
            else
            {
                _5293 = _5253;
            }
            float2 _34921;
            if (_5293)
            {
                float3 _5299 = fast::normalize(_4830._m3);
                float3 _17751 = float3(_34910, 1.0);
                float4 _17752 = _1054.sample(_1054Smplr, _17751.xy, uint(rint(_17751.z)));
                float2 _5331 = (fast::normalize(float3x3(_4830._m4, _4830._m5, _5299) * (((_17752.xyz * 2.0) - float3(1.0)) * float3(_1078._m9, _1078._m9, 1.0))) - _5299).xy * _1078._m23;
                float _5334 = -_5331.y;
                float2 _33040 = _5331;
                _33040.y = _5334;
                float2 _34917;
                if (_5261)
                {
                    _34917 = float2(-_5331.x, _5334);
                }
                else
                {
                    _34917 = _33040;
                }
                _34921 = _34920 + _34917;
            }
            else
            {
                _34921 = _34920;
            }
            float4 _34932;
            if (_5253)
            {
                float3 _5356 = float3(_34921, float(_3995._m2));
                _34932 = float4(_5064.sample(_5064Smplr, _5356.xy, uint(rint(_5356.z))).xyz, 1.0);
            }
            else
            {
                float4 _34933;
                if ((_1078._m14 & 33554432) == 33554432)
                {
                    float3 _17822 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz)) * _377._m2[3].xyz;
                    float3 _17823 = -_17822;
                    float3 _17778 = fast::normalize(_4830._m0 + _17822);
                    float3 _17783 = faceforward(fast::normalize(_4830._m1), _17778, _4830._m1);
                    float _17788 = fast::clamp(1.0 + dot(_17783, _17778), 0.0, 1.0);
                    float3 _17791 = reflect(_17778, _17783);
                    float4 _17839 = _949.sample(_949Smplr, float3(-_17791.x, _17791.yz));
                    float _17862 = fast::max(dot(_17791, _377._m31.xyz), 0.0);
                    float _17866 = 1.0 - abs(_17791.z);
                    float _34931;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _34931 = 0.0;
                            break;
                        }
                        float3 _17921 = fast::normalize(_17791);
                        float _17923 = _17921.z;
                        float _34930;
                        if (_17923 > 0.0)
                        {
                            float _17927 = _17823.z;
                            _34930 = fast::clamp((fast::max(_377._m35 - _17927, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_17927, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_17923 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34930 = 1.0;
                        }
                        _34931 = ((_377._m6.w * _377._m34) * (1.0 - smoothstep(0.0, _377._m7.z, _17923))) * mix(_34930, 1.0, _377._m36);
                        break;
                    } while(false);
                    float3 _17850 = mix((_17839.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_17862 * _17862) * _17862) * _17862) * _17866) * _17866) + (0.5 * powr(_17862, 64.0)))), _377._m6.xyz, float3(fast::max(_34931, _377._m6.w * _377._m30.w)));
                    _34933 = float4(_17850, mix(0.07999999821186065673828125, 1.0, (((_17788 * _17788) * _17788) * _17788) * _17788));
                }
                else
                {
                    float4 _34934;
                    if ((_1078._m14 & 67108864) == 67108864)
                    {
                        bool _5390 = (_1078._m14 & 16777216) == 16777216;
                        bool _5398;
                        if (_5390)
                        {
                            _5398 = _5087 >= _1078._m25;
                        }
                        else
                        {
                            _5398 = _5390;
                        }
                        if (_5398)
                        {
                            out.m_4862 = float4(0.0);
                            break;
                        }
                        float2 _18100 = float2(_4830._m0.x - _1078._m28, _1078._m29 - _4830._m0.y) * _1078._m30;
                        float2 _18104 = fast::clamp(_18100, float2(0.0), float2(1.0));
                        float4 _18107 = _1237.sample(_1237Smplr, _18104);
                        float2 _18109 = _4830._m0.xy * 1.7000000476837158203125;
                        float2 _18658 = fract(_18109);
                        int2 _18661 = int2(floor(_18109));
                        float2 _18669 = (_18658 * _18658) * (float2(3.0) - (_18658 * 2.0));
                        uint2 _18714 = (uint2(_18661) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18716 = _18714.y;
                        uint _18720 = _18714.x + (_18716 * 1664525u);
                        uint2 _37279 = uint2(_18720, _18716 + (_18720 * 1664525u));
                        uint2 _18733 = _37279 ^ (_37279 >> uint2(16u));
                        uint _18735 = _18733.y;
                        uint _18739 = _18733.x + (_18735 * 1664525u);
                        uint2 _37280 = uint2(_18739, _18735 + (_18739 * 1664525u));
                        uint2 _18752 = _37280 ^ (_37280 >> uint2(16u));
                        uint2 _18766 = (uint2(_18661 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18768 = _18766.y;
                        uint _18772 = _18766.x + (_18768 * 1664525u);
                        uint2 _37281 = uint2(_18772, _18768 + (_18772 * 1664525u));
                        uint2 _18785 = _37281 ^ (_37281 >> uint2(16u));
                        uint _18787 = _18785.y;
                        uint _18791 = _18785.x + (_18787 * 1664525u);
                        uint2 _37282 = uint2(_18791, _18787 + (_18791 * 1664525u));
                        uint2 _18804 = _37282 ^ (_37282 >> uint2(16u));
                        uint2 _18818 = (uint2(_18661 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18820 = _18818.y;
                        uint _18824 = _18818.x + (_18820 * 1664525u);
                        uint2 _37283 = uint2(_18824, _18820 + (_18824 * 1664525u));
                        uint2 _18837 = _37283 ^ (_37283 >> uint2(16u));
                        uint _18839 = _18837.y;
                        uint _18843 = _18837.x + (_18839 * 1664525u);
                        uint2 _37284 = uint2(_18843, _18839 + (_18843 * 1664525u));
                        uint2 _18856 = _37284 ^ (_37284 >> uint2(16u));
                        uint2 _18870 = (uint2(_18661 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18872 = _18870.y;
                        uint _18876 = _18870.x + (_18872 * 1664525u);
                        uint2 _37285 = uint2(_18876, _18872 + (_18876 * 1664525u));
                        uint2 _18889 = _37285 ^ (_37285 >> uint2(16u));
                        uint _18891 = _18889.y;
                        uint _18895 = _18889.x + (_18891 * 1664525u);
                        uint2 _37286 = uint2(_18895, _18891 + (_18895 * 1664525u));
                        uint2 _18908 = _37286 ^ (_37286 >> uint2(16u));
                        float _18696 = _18669.x;
                        float2 _18116 = (_4830._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _18928 = fract(_18116);
                        int2 _18931 = int2(floor(_18116));
                        float2 _18939 = (_18928 * _18928) * (float2(3.0) - (_18928 * 2.0));
                        uint2 _18984 = (uint2(_18931) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18986 = _18984.y;
                        uint _18990 = _18984.x + (_18986 * 1664525u);
                        uint2 _37287 = uint2(_18990, _18986 + (_18990 * 1664525u));
                        uint2 _19003 = _37287 ^ (_37287 >> uint2(16u));
                        uint _19005 = _19003.y;
                        uint _19009 = _19003.x + (_19005 * 1664525u);
                        uint2 _37288 = uint2(_19009, _19005 + (_19009 * 1664525u));
                        uint2 _19022 = _37288 ^ (_37288 >> uint2(16u));
                        uint2 _19036 = (uint2(_18931 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19038 = _19036.y;
                        uint _19042 = _19036.x + (_19038 * 1664525u);
                        uint2 _37289 = uint2(_19042, _19038 + (_19042 * 1664525u));
                        uint2 _19055 = _37289 ^ (_37289 >> uint2(16u));
                        uint _19057 = _19055.y;
                        uint _19061 = _19055.x + (_19057 * 1664525u);
                        uint2 _37290 = uint2(_19061, _19057 + (_19061 * 1664525u));
                        uint2 _19074 = _37290 ^ (_37290 >> uint2(16u));
                        uint2 _19088 = (uint2(_18931 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19090 = _19088.y;
                        uint _19094 = _19088.x + (_19090 * 1664525u);
                        uint2 _37291 = uint2(_19094, _19090 + (_19094 * 1664525u));
                        uint2 _19107 = _37291 ^ (_37291 >> uint2(16u));
                        uint _19109 = _19107.y;
                        uint _19113 = _19107.x + (_19109 * 1664525u);
                        uint2 _37292 = uint2(_19113, _19109 + (_19113 * 1664525u));
                        uint2 _19126 = _37292 ^ (_37292 >> uint2(16u));
                        uint2 _19140 = (uint2(_18931 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19142 = _19140.y;
                        uint _19146 = _19140.x + (_19142 * 1664525u);
                        uint2 _37293 = uint2(_19146, _19142 + (_19146 * 1664525u));
                        uint2 _19159 = _37293 ^ (_37293 >> uint2(16u));
                        uint _19161 = _19159.y;
                        uint _19165 = _19159.x + (_19161 * 1664525u);
                        uint2 _37294 = uint2(_19165, _19161 + (_19165 * 1664525u));
                        uint2 _19178 = _37294 ^ (_37294 >> uint2(16u));
                        float _18966 = _18939.x;
                        float _18125 = ((_18107.z * 255.0) - 128.0) * 0.25;
                        float _18128 = _18125 + (((mix(mix(float((_18752.x ^ _18752.y) >> 8u) * 5.9604644775390625e-08, float((_18804.x ^ _18804.y) >> 8u) * 5.9604644775390625e-08, _18696), mix(float((_18856.x ^ _18856.y) >> 8u) * 5.9604644775390625e-08, float((_18908.x ^ _18908.y) >> 8u) * 5.9604644775390625e-08, _18696), _18669.y) - 0.5) * 0.5) + ((mix(mix(float((_19022.x ^ _19022.y) >> 8u) * 5.9604644775390625e-08, float((_19074.x ^ _19074.y) >> 8u) * 5.9604644775390625e-08, _18966), mix(float((_19126.x ^ _19126.y) >> 8u) * 5.9604644775390625e-08, float((_19178.x ^ _19178.y) >> 8u) * 5.9604644775390625e-08, _18966), _18939.y) - 0.5) * 0.89999997615814208984375));
                        float _18131 = fast::max(fwidth(_18128), 0.0199999995529651641845703125);
                        float _18135 = _18107.x * 15.9375;
                        float _18140 = smoothstep(-_18131, _18131, _18128);
                        float2 _18144 = (_4830._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _19198 = fract(_18144);
                        int2 _19201 = int2(floor(_18144));
                        float2 _19209 = (_19198 * _19198) * (float2(3.0) - (_19198 * 2.0));
                        uint2 _19254 = (uint2(_19201) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19256 = _19254.y;
                        uint _19260 = _19254.x + (_19256 * 1664525u);
                        uint2 _37297 = uint2(_19260, _19256 + (_19260 * 1664525u));
                        uint2 _19273 = _37297 ^ (_37297 >> uint2(16u));
                        uint _19275 = _19273.y;
                        uint _19279 = _19273.x + (_19275 * 1664525u);
                        uint2 _37298 = uint2(_19279, _19275 + (_19279 * 1664525u));
                        uint2 _19292 = _37298 ^ (_37298 >> uint2(16u));
                        uint2 _19306 = (uint2(_19201 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19308 = _19306.y;
                        uint _19312 = _19306.x + (_19308 * 1664525u);
                        uint2 _37299 = uint2(_19312, _19308 + (_19312 * 1664525u));
                        uint2 _19325 = _37299 ^ (_37299 >> uint2(16u));
                        uint _19327 = _19325.y;
                        uint _19331 = _19325.x + (_19327 * 1664525u);
                        uint2 _37300 = uint2(_19331, _19327 + (_19331 * 1664525u));
                        uint2 _19344 = _37300 ^ (_37300 >> uint2(16u));
                        uint2 _19358 = (uint2(_19201 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19360 = _19358.y;
                        uint _19364 = _19358.x + (_19360 * 1664525u);
                        uint2 _37301 = uint2(_19364, _19360 + (_19364 * 1664525u));
                        uint2 _19377 = _37301 ^ (_37301 >> uint2(16u));
                        uint _19379 = _19377.y;
                        uint _19383 = _19377.x + (_19379 * 1664525u);
                        uint2 _37302 = uint2(_19383, _19379 + (_19383 * 1664525u));
                        uint2 _19396 = _37302 ^ (_37302 >> uint2(16u));
                        uint2 _19410 = (uint2(_19201 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19412 = _19410.y;
                        uint _19416 = _19410.x + (_19412 * 1664525u);
                        uint2 _37303 = uint2(_19416, _19412 + (_19416 * 1664525u));
                        uint2 _19429 = _37303 ^ (_37303 >> uint2(16u));
                        uint _19431 = _19429.y;
                        uint _19435 = _19429.x + (_19431 * 1664525u);
                        uint2 _37304 = uint2(_19435, _19431 + (_19435 * 1664525u));
                        uint2 _19448 = _37304 ^ (_37304 >> uint2(16u));
                        float _19236 = _19209.x;
                        float _19245 = mix(mix(float((_19292.x ^ _19292.y) >> 8u) * 5.9604644775390625e-08, float((_19344.x ^ _19344.y) >> 8u) * 5.9604644775390625e-08, _19236), mix(float((_19396.x ^ _19396.y) >> 8u) * 5.9604644775390625e-08, float((_19448.x ^ _19448.y) >> 8u) * 5.9604644775390625e-08, _19236), _19209.y);
                        float2 _18160 = (_4830._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _19468 = fract(_18160);
                        int2 _19471 = int2(floor(_18160));
                        float2 _19479 = (_19468 * _19468) * (float2(3.0) - (_19468 * 2.0));
                        uint2 _19524 = (uint2(_19471) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19526 = _19524.y;
                        uint _19530 = _19524.x + (_19526 * 1664525u);
                        uint2 _37305 = uint2(_19530, _19526 + (_19530 * 1664525u));
                        uint2 _19543 = _37305 ^ (_37305 >> uint2(16u));
                        uint _19545 = _19543.y;
                        uint _19549 = _19543.x + (_19545 * 1664525u);
                        uint2 _37306 = uint2(_19549, _19545 + (_19549 * 1664525u));
                        uint2 _19562 = _37306 ^ (_37306 >> uint2(16u));
                        uint2 _19576 = (uint2(_19471 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19578 = _19576.y;
                        uint _19582 = _19576.x + (_19578 * 1664525u);
                        uint2 _37307 = uint2(_19582, _19578 + (_19582 * 1664525u));
                        uint2 _19595 = _37307 ^ (_37307 >> uint2(16u));
                        uint _19597 = _19595.y;
                        uint _19601 = _19595.x + (_19597 * 1664525u);
                        uint2 _37308 = uint2(_19601, _19597 + (_19601 * 1664525u));
                        uint2 _19614 = _37308 ^ (_37308 >> uint2(16u));
                        uint2 _19628 = (uint2(_19471 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19630 = _19628.y;
                        uint _19634 = _19628.x + (_19630 * 1664525u);
                        uint2 _37309 = uint2(_19634, _19630 + (_19634 * 1664525u));
                        uint2 _19647 = _37309 ^ (_37309 >> uint2(16u));
                        uint _19649 = _19647.y;
                        uint _19653 = _19647.x + (_19649 * 1664525u);
                        uint2 _37310 = uint2(_19653, _19649 + (_19653 * 1664525u));
                        uint2 _19666 = _37310 ^ (_37310 >> uint2(16u));
                        uint2 _19680 = (uint2(_19471 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19682 = _19680.y;
                        uint _19686 = _19680.x + (_19682 * 1664525u);
                        uint2 _37311 = uint2(_19686, _19682 + (_19686 * 1664525u));
                        uint2 _19699 = _37311 ^ (_37311 >> uint2(16u));
                        uint _19701 = _19699.y;
                        uint _19705 = _19699.x + (_19701 * 1664525u);
                        uint2 _37312 = uint2(_19705, _19701 + (_19705 * 1664525u));
                        uint2 _19718 = _37312 ^ (_37312 >> uint2(16u));
                        float _19506 = _19479.x;
                        float _18164 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _19245), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _19245), _18128) * (1.0 - _18140)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_19562.x ^ _19562.y) >> 8u) * 5.9604644775390625e-08, float((_19614.x ^ _19614.y) >> 8u) * 5.9604644775390625e-08, _19506), mix(float((_19666.x ^ _19666.y) >> 8u) * 5.9604644775390625e-08, float((_19718.x ^ _19718.y) >> 8u) * 5.9604644775390625e-08, _19506), _19479.y)));
                        float2 _18166 = _4830._m0.xy * 0.23299999535083770751953125;
                        float2 _19733 = dfdx(_18166);
                        float2 _19735 = dfdy(_18166);
                        float _19740 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _19754 = (0.5 * exp2(log2(fast::max(fast::max(length(_19733), length(_19735)) * _19740, 1.0)))) / _19740;
                        float2 _19762 = fast::clamp(fract(_18166), float2(_19754), float2(1.0 - _19754));
                        float3 _19777 = _1233.sample(_1233Smplr, float2(_19762.x, _19762.y * 0.5), gradient2d(_19733 * float2(1.0, 0.5), _19735 * float2(1.0, 0.5))).xyz;
                        float2 _18176 = (float2(_4830._m0.y, -_4830._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _19787 = dfdx(_18176);
                        float2 _19789 = dfdy(_18176);
                        float _19794 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _19808 = (0.5 * exp2(log2(fast::max(fast::max(length(_19787), length(_19789)) * _19794, 1.0)))) / _19794;
                        float2 _19816 = fast::clamp(fract(_18176), float2(_19808), float2(1.0 - _19808));
                        float2 _18190 = float2(1.0) / float2(int2(_1237.get_width(), _1237.get_height()));
                        float2 _18195 = float2(_18190.x, 0.0);
                        float2 _18212 = float2(0.0, _18190.y);
                        float _18230 = floor((_18107.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _18251 = (_4830._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _19846 = fract(_18251);
                        int2 _19849 = int2(floor(_18251));
                        float2 _19857 = (_19846 * _19846) * (float2(3.0) - (_19846 * 2.0));
                        uint2 _19902 = (uint2(_19849) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19904 = _19902.y;
                        uint _19908 = _19902.x + (_19904 * 1664525u);
                        uint2 _37313 = uint2(_19908, _19904 + (_19908 * 1664525u));
                        uint2 _19921 = _37313 ^ (_37313 >> uint2(16u));
                        uint _19923 = _19921.y;
                        uint _19927 = _19921.x + (_19923 * 1664525u);
                        uint2 _37314 = uint2(_19927, _19923 + (_19927 * 1664525u));
                        uint2 _19940 = _37314 ^ (_37314 >> uint2(16u));
                        uint2 _19954 = (uint2(_19849 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19956 = _19954.y;
                        uint _19960 = _19954.x + (_19956 * 1664525u);
                        uint2 _37315 = uint2(_19960, _19956 + (_19960 * 1664525u));
                        uint2 _19973 = _37315 ^ (_37315 >> uint2(16u));
                        uint _19975 = _19973.y;
                        uint _19979 = _19973.x + (_19975 * 1664525u);
                        uint2 _37316 = uint2(_19979, _19975 + (_19979 * 1664525u));
                        uint2 _19992 = _37316 ^ (_37316 >> uint2(16u));
                        uint2 _20006 = (uint2(_19849 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20008 = _20006.y;
                        uint _20012 = _20006.x + (_20008 * 1664525u);
                        uint2 _37317 = uint2(_20012, _20008 + (_20012 * 1664525u));
                        uint2 _20025 = _37317 ^ (_37317 >> uint2(16u));
                        uint _20027 = _20025.y;
                        uint _20031 = _20025.x + (_20027 * 1664525u);
                        uint2 _37318 = uint2(_20031, _20027 + (_20031 * 1664525u));
                        uint2 _20044 = _37318 ^ (_37318 >> uint2(16u));
                        uint2 _20058 = (uint2(_19849 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20060 = _20058.y;
                        uint _20064 = _20058.x + (_20060 * 1664525u);
                        uint2 _37319 = uint2(_20064, _20060 + (_20064 * 1664525u));
                        uint2 _20077 = _37319 ^ (_37319 >> uint2(16u));
                        uint _20079 = _20077.y;
                        uint _20083 = _20077.x + (_20079 * 1664525u);
                        uint2 _37320 = uint2(_20083, _20079 + (_20083 * 1664525u));
                        uint2 _20096 = _37320 ^ (_37320 >> uint2(16u));
                        float _19884 = _19857.x;
                        float _18255 = ((_18135 - _18125) * ((dot(float2(_1237.sample(_1237Smplr, (_18104 + _18195)).z - _1237.sample(_1237Smplr, (_18104 - _18195)).z, _1237.sample(_1237Smplr, (_18104 - _18212)).z - _1237.sample(_1237Smplr, (_18104 + _18212)).z), float2(-sin(_18230), cos(_18230))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_19940.x ^ _19940.y) >> 8u) * 5.9604644775390625e-08, float((_19992.x ^ _19992.y) >> 8u) * 5.9604644775390625e-08, _19884), mix(float((_20044.x ^ _20044.y) >> 8u) * 5.9604644775390625e-08, float((_20096.x ^ _20096.y) >> 8u) * 5.9604644775390625e-08, _19884), _19857.y) - 0.5));
                        float _18258 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _18135);
                        float2 _18272 = (_4830._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _20116 = fract(_18272);
                        int2 _20119 = int2(floor(_18272));
                        float2 _20127 = (_20116 * _20116) * (float2(3.0) - (_20116 * 2.0));
                        uint2 _20172 = (uint2(_20119) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20174 = _20172.y;
                        uint _20178 = _20172.x + (_20174 * 1664525u);
                        uint2 _37321 = uint2(_20178, _20174 + (_20178 * 1664525u));
                        uint2 _20191 = _37321 ^ (_37321 >> uint2(16u));
                        uint _20193 = _20191.y;
                        uint _20197 = _20191.x + (_20193 * 1664525u);
                        uint2 _37322 = uint2(_20197, _20193 + (_20197 * 1664525u));
                        uint2 _20210 = _37322 ^ (_37322 >> uint2(16u));
                        uint2 _20224 = (uint2(_20119 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20226 = _20224.y;
                        uint _20230 = _20224.x + (_20226 * 1664525u);
                        uint2 _37323 = uint2(_20230, _20226 + (_20230 * 1664525u));
                        uint2 _20243 = _37323 ^ (_37323 >> uint2(16u));
                        uint _20245 = _20243.y;
                        uint _20249 = _20243.x + (_20245 * 1664525u);
                        uint2 _37324 = uint2(_20249, _20245 + (_20249 * 1664525u));
                        uint2 _20262 = _37324 ^ (_37324 >> uint2(16u));
                        uint2 _20276 = (uint2(_20119 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20278 = _20276.y;
                        uint _20282 = _20276.x + (_20278 * 1664525u);
                        uint2 _37325 = uint2(_20282, _20278 + (_20282 * 1664525u));
                        uint2 _20295 = _37325 ^ (_37325 >> uint2(16u));
                        uint _20297 = _20295.y;
                        uint _20301 = _20295.x + (_20297 * 1664525u);
                        uint2 _37326 = uint2(_20301, _20297 + (_20301 * 1664525u));
                        uint2 _20314 = _37326 ^ (_37326 >> uint2(16u));
                        uint2 _20328 = (uint2(_20119 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20330 = _20328.y;
                        uint _20334 = _20328.x + (_20330 * 1664525u);
                        uint2 _37327 = uint2(_20334, _20330 + (_20334 * 1664525u));
                        uint2 _20347 = _37327 ^ (_37327 >> uint2(16u));
                        uint _20349 = _20347.y;
                        uint _20353 = _20347.x + (_20349 * 1664525u);
                        uint2 _37328 = uint2(_20353, _20349 + (_20353 * 1664525u));
                        uint2 _20366 = _37328 ^ (_37328 >> uint2(16u));
                        float _20154 = _20127.x;
                        float2 _18287 = (_4830._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _20386 = fract(_18287);
                        int2 _20389 = int2(floor(_18287));
                        float2 _20397 = (_20386 * _20386) * (float2(3.0) - (_20386 * 2.0));
                        uint2 _20442 = (uint2(_20389) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20444 = _20442.y;
                        uint _20448 = _20442.x + (_20444 * 1664525u);
                        uint2 _37329 = uint2(_20448, _20444 + (_20448 * 1664525u));
                        uint2 _20461 = _37329 ^ (_37329 >> uint2(16u));
                        uint _20463 = _20461.y;
                        uint _20467 = _20461.x + (_20463 * 1664525u);
                        uint2 _37330 = uint2(_20467, _20463 + (_20467 * 1664525u));
                        uint2 _20480 = _37330 ^ (_37330 >> uint2(16u));
                        uint2 _20494 = (uint2(_20389 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20496 = _20494.y;
                        uint _20500 = _20494.x + (_20496 * 1664525u);
                        uint2 _37331 = uint2(_20500, _20496 + (_20500 * 1664525u));
                        uint2 _20513 = _37331 ^ (_37331 >> uint2(16u));
                        uint _20515 = _20513.y;
                        uint _20519 = _20513.x + (_20515 * 1664525u);
                        uint2 _37332 = uint2(_20519, _20515 + (_20519 * 1664525u));
                        uint2 _20532 = _37332 ^ (_37332 >> uint2(16u));
                        uint2 _20546 = (uint2(_20389 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20548 = _20546.y;
                        uint _20552 = _20546.x + (_20548 * 1664525u);
                        uint2 _37333 = uint2(_20552, _20548 + (_20552 * 1664525u));
                        uint2 _20565 = _37333 ^ (_37333 >> uint2(16u));
                        uint _20567 = _20565.y;
                        uint _20571 = _20565.x + (_20567 * 1664525u);
                        uint2 _37334 = uint2(_20571, _20567 + (_20571 * 1664525u));
                        uint2 _20584 = _37334 ^ (_37334 >> uint2(16u));
                        uint2 _20598 = (uint2(_20389 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20600 = _20598.y;
                        uint _20604 = _20598.x + (_20600 * 1664525u);
                        uint2 _37335 = uint2(_20604, _20600 + (_20604 * 1664525u));
                        uint2 _20617 = _37335 ^ (_37335 >> uint2(16u));
                        uint _20619 = _20617.y;
                        uint _20623 = _20617.x + (_20619 * 1664525u);
                        uint2 _37336 = uint2(_20623, _20619 + (_20623 * 1664525u));
                        uint2 _20636 = _37336 ^ (_37336 >> uint2(16u));
                        float _20424 = _20397.x;
                        float2 _18293 = (_4830._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _20656 = fract(_18293);
                        int2 _20659 = int2(floor(_18293));
                        float2 _20667 = (_20656 * _20656) * (float2(3.0) - (_20656 * 2.0));
                        uint2 _20712 = (uint2(_20659) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20714 = _20712.y;
                        uint _20718 = _20712.x + (_20714 * 1664525u);
                        uint2 _37337 = uint2(_20718, _20714 + (_20718 * 1664525u));
                        uint2 _20731 = _37337 ^ (_37337 >> uint2(16u));
                        uint _20733 = _20731.y;
                        uint _20737 = _20731.x + (_20733 * 1664525u);
                        uint2 _37338 = uint2(_20737, _20733 + (_20737 * 1664525u));
                        uint2 _20750 = _37338 ^ (_37338 >> uint2(16u));
                        uint2 _20764 = (uint2(_20659 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20766 = _20764.y;
                        uint _20770 = _20764.x + (_20766 * 1664525u);
                        uint2 _37339 = uint2(_20770, _20766 + (_20770 * 1664525u));
                        uint2 _20783 = _37339 ^ (_37339 >> uint2(16u));
                        uint _20785 = _20783.y;
                        uint _20789 = _20783.x + (_20785 * 1664525u);
                        uint2 _37340 = uint2(_20789, _20785 + (_20789 * 1664525u));
                        uint2 _20802 = _37340 ^ (_37340 >> uint2(16u));
                        uint2 _20816 = (uint2(_20659 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20818 = _20816.y;
                        uint _20822 = _20816.x + (_20818 * 1664525u);
                        uint2 _37341 = uint2(_20822, _20818 + (_20822 * 1664525u));
                        uint2 _20835 = _37341 ^ (_37341 >> uint2(16u));
                        uint _20837 = _20835.y;
                        uint _20841 = _20835.x + (_20837 * 1664525u);
                        uint2 _37342 = uint2(_20841, _20837 + (_20841 * 1664525u));
                        uint2 _20854 = _37342 ^ (_37342 >> uint2(16u));
                        uint2 _20868 = (uint2(_20659 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20870 = _20868.y;
                        uint _20874 = _20868.x + (_20870 * 1664525u);
                        uint2 _37343 = uint2(_20874, _20870 + (_20874 * 1664525u));
                        uint2 _20887 = _37343 ^ (_37343 >> uint2(16u));
                        uint _20889 = _20887.y;
                        uint _20893 = _20887.x + (_20889 * 1664525u);
                        uint2 _37344 = uint2(_20893, _20889 + (_20893 * 1664525u));
                        uint2 _20906 = _37344 ^ (_37344 >> uint2(16u));
                        float _20694 = _20667.x;
                        float _18310 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_18255))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _18135))) * _18258) * _18140) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_20480.x ^ _20480.y) >> 8u) * 5.9604644775390625e-08, float((_20532.x ^ _20532.y) >> 8u) * 5.9604644775390625e-08, _20424), mix(float((_20584.x ^ _20584.y) >> 8u) * 5.9604644775390625e-08, float((_20636.x ^ _20636.y) >> 8u) * 5.9604644775390625e-08, _20424), _20397.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_20750.x ^ _20750.y) >> 8u) * 5.9604644775390625e-08, float((_20802.x ^ _20802.y) >> 8u) * 5.9604644775390625e-08, _20694), mix(float((_20854.x ^ _20854.y) >> 8u) * 5.9604644775390625e-08, float((_20906.x ^ _20906.y) >> 8u) * 5.9604644775390625e-08, _20694), _20667.y)));
                        float3 _18315 = (_19777 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1233.sample(_1233Smplr, float2(_19816.x, _19816.y * 0.5), gradient2d(_19787 * float2(1.0, 0.5), _19789 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_18255 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_18255 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_20210.x ^ _20210.y) >> 8u) * 5.9604644775390625e-08, float((_20262.x ^ _20262.y) >> 8u) * 5.9604644775390625e-08, _20154), mix(float((_20314.x ^ _20314.y) >> 8u) * 5.9604644775390625e-08, float((_20366.x ^ _20366.y) >> 8u) * 5.9604644775390625e-08, _20154), _20127.y))) * _18258) * _18140)));
                        float3 _18322 = mix(_18315, _18315 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _18310));
                        float _18336 = _18100.x;
                        float _18343 = _18100.y;
                        float _18355 = _18107.w * 63.75;
                        float2 _18359 = (_4830._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _20926 = fract(_18359);
                        int2 _20929 = int2(floor(_18359));
                        float2 _20937 = (_20926 * _20926) * (float2(3.0) - (_20926 * 2.0));
                        uint2 _20982 = (uint2(_20929) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20984 = _20982.y;
                        uint _20988 = _20982.x + (_20984 * 1664525u);
                        uint2 _37346 = uint2(_20988, _20984 + (_20988 * 1664525u));
                        uint2 _21001 = _37346 ^ (_37346 >> uint2(16u));
                        uint _21003 = _21001.y;
                        uint _21007 = _21001.x + (_21003 * 1664525u);
                        uint2 _37347 = uint2(_21007, _21003 + (_21007 * 1664525u));
                        uint2 _21020 = _37347 ^ (_37347 >> uint2(16u));
                        uint2 _21034 = (uint2(_20929 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21036 = _21034.y;
                        uint _21040 = _21034.x + (_21036 * 1664525u);
                        uint2 _37348 = uint2(_21040, _21036 + (_21040 * 1664525u));
                        uint2 _21053 = _37348 ^ (_37348 >> uint2(16u));
                        uint _21055 = _21053.y;
                        uint _21059 = _21053.x + (_21055 * 1664525u);
                        uint2 _37349 = uint2(_21059, _21055 + (_21059 * 1664525u));
                        uint2 _21072 = _37349 ^ (_37349 >> uint2(16u));
                        uint2 _21086 = (uint2(_20929 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21088 = _21086.y;
                        uint _21092 = _21086.x + (_21088 * 1664525u);
                        uint2 _37350 = uint2(_21092, _21088 + (_21092 * 1664525u));
                        uint2 _21105 = _37350 ^ (_37350 >> uint2(16u));
                        uint _21107 = _21105.y;
                        uint _21111 = _21105.x + (_21107 * 1664525u);
                        uint2 _37351 = uint2(_21111, _21107 + (_21111 * 1664525u));
                        uint2 _21124 = _37351 ^ (_37351 >> uint2(16u));
                        uint2 _21138 = (uint2(_20929 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21140 = _21138.y;
                        uint _21144 = _21138.x + (_21140 * 1664525u);
                        uint2 _37352 = uint2(_21144, _21140 + (_21144 * 1664525u));
                        uint2 _21157 = _37352 ^ (_37352 >> uint2(16u));
                        uint _21159 = _21157.y;
                        uint _21163 = _21157.x + (_21159 * 1664525u);
                        uint2 _37353 = uint2(_21163, _21159 + (_21163 * 1664525u));
                        uint2 _21176 = _37353 ^ (_37353 >> uint2(16u));
                        float _20964 = _20937.x;
                        float _18362 = (mix(mix(float((_21020.x ^ _21020.y) >> 8u) * 5.9604644775390625e-08, float((_21072.x ^ _21072.y) >> 8u) * 5.9604644775390625e-08, _20964), mix(float((_21124.x ^ _21124.y) >> 8u) * 5.9604644775390625e-08, float((_21176.x ^ _21176.y) >> 8u) * 5.9604644775390625e-08, _20964), _20937.y) - 0.5) * 1.60000002384185791015625;
                        float _18373 = (1.0 - smoothstep(1.0 + _18362, 3.0 + _18362, _18355)) * (1.0 - step(60.0, _18355));
                        float3 _18385 = fast::normalize(_4830._m1);
                        float2 _18389 = (_4830._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _21196 = fract(_18389);
                        int2 _21199 = int2(floor(_18389));
                        float2 _21207 = (_21196 * _21196) * (float2(3.0) - (_21196 * 2.0));
                        uint2 _21252 = (uint2(_21199) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21254 = _21252.y;
                        uint _21258 = _21252.x + (_21254 * 1664525u);
                        uint2 _37354 = uint2(_21258, _21254 + (_21258 * 1664525u));
                        uint2 _21271 = _37354 ^ (_37354 >> uint2(16u));
                        uint _21273 = _21271.y;
                        uint _21277 = _21271.x + (_21273 * 1664525u);
                        uint2 _37355 = uint2(_21277, _21273 + (_21277 * 1664525u));
                        uint2 _21290 = _37355 ^ (_37355 >> uint2(16u));
                        uint2 _21304 = (uint2(_21199 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21306 = _21304.y;
                        uint _21310 = _21304.x + (_21306 * 1664525u);
                        uint2 _37356 = uint2(_21310, _21306 + (_21310 * 1664525u));
                        uint2 _21323 = _37356 ^ (_37356 >> uint2(16u));
                        uint _21325 = _21323.y;
                        uint _21329 = _21323.x + (_21325 * 1664525u);
                        uint2 _37357 = uint2(_21329, _21325 + (_21329 * 1664525u));
                        uint2 _21342 = _37357 ^ (_37357 >> uint2(16u));
                        uint2 _21356 = (uint2(_21199 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21358 = _21356.y;
                        uint _21362 = _21356.x + (_21358 * 1664525u);
                        uint2 _37358 = uint2(_21362, _21358 + (_21362 * 1664525u));
                        uint2 _21375 = _37358 ^ (_37358 >> uint2(16u));
                        uint _21377 = _21375.y;
                        uint _21381 = _21375.x + (_21377 * 1664525u);
                        uint2 _37359 = uint2(_21381, _21377 + (_21381 * 1664525u));
                        uint2 _21394 = _37359 ^ (_37359 >> uint2(16u));
                        uint2 _21408 = (uint2(_21199 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21410 = _21408.y;
                        uint _21414 = _21408.x + (_21410 * 1664525u);
                        uint2 _37360 = uint2(_21414, _21410 + (_21414 * 1664525u));
                        uint2 _21427 = _37360 ^ (_37360 >> uint2(16u));
                        uint _21429 = _21427.y;
                        uint _21433 = _21427.x + (_21429 * 1664525u);
                        uint2 _37361 = uint2(_21433, _21429 + (_21433 * 1664525u));
                        uint2 _21446 = _37361 ^ (_37361 >> uint2(16u));
                        float _21234 = _21207.x;
                        float2 _18396 = (_4830._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _21466 = fract(_18396);
                        int2 _21469 = int2(floor(_18396));
                        float2 _21477 = (_21466 * _21466) * (float2(3.0) - (_21466 * 2.0));
                        uint2 _21522 = (uint2(_21469) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21524 = _21522.y;
                        uint _21528 = _21522.x + (_21524 * 1664525u);
                        uint2 _37362 = uint2(_21528, _21524 + (_21528 * 1664525u));
                        uint2 _21541 = _37362 ^ (_37362 >> uint2(16u));
                        uint _21543 = _21541.y;
                        uint _21547 = _21541.x + (_21543 * 1664525u);
                        uint2 _37363 = uint2(_21547, _21543 + (_21547 * 1664525u));
                        uint2 _21560 = _37363 ^ (_37363 >> uint2(16u));
                        uint2 _21574 = (uint2(_21469 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21576 = _21574.y;
                        uint _21580 = _21574.x + (_21576 * 1664525u);
                        uint2 _37364 = uint2(_21580, _21576 + (_21580 * 1664525u));
                        uint2 _21593 = _37364 ^ (_37364 >> uint2(16u));
                        uint _21595 = _21593.y;
                        uint _21599 = _21593.x + (_21595 * 1664525u);
                        uint2 _37365 = uint2(_21599, _21595 + (_21599 * 1664525u));
                        uint2 _21612 = _37365 ^ (_37365 >> uint2(16u));
                        uint2 _21626 = (uint2(_21469 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21628 = _21626.y;
                        uint _21632 = _21626.x + (_21628 * 1664525u);
                        uint2 _37366 = uint2(_21632, _21628 + (_21632 * 1664525u));
                        uint2 _21645 = _37366 ^ (_37366 >> uint2(16u));
                        uint _21647 = _21645.y;
                        uint _21651 = _21645.x + (_21647 * 1664525u);
                        uint2 _37367 = uint2(_21651, _21647 + (_21651 * 1664525u));
                        uint2 _21664 = _37367 ^ (_37367 >> uint2(16u));
                        uint2 _21678 = (uint2(_21469 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21680 = _21678.y;
                        uint _21684 = _21678.x + (_21680 * 1664525u);
                        uint2 _37368 = uint2(_21684, _21680 + (_21684 * 1664525u));
                        uint2 _21697 = _37368 ^ (_37368 >> uint2(16u));
                        uint _21699 = _21697.y;
                        uint _21703 = _21697.x + (_21699 * 1664525u);
                        uint2 _37369 = uint2(_21703, _21699 + (_21703 * 1664525u));
                        uint2 _21716 = _37369 ^ (_37369 >> uint2(16u));
                        float _21504 = _21477.x;
                        float2 _18404 = (_4830._m0.xy * 9.0) + float2(71.0);
                        float2 _21736 = fract(_18404);
                        int2 _21739 = int2(floor(_18404));
                        float2 _21747 = (_21736 * _21736) * (float2(3.0) - (_21736 * 2.0));
                        uint2 _21792 = (uint2(_21739) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21794 = _21792.y;
                        uint _21798 = _21792.x + (_21794 * 1664525u);
                        uint2 _37370 = uint2(_21798, _21794 + (_21798 * 1664525u));
                        uint2 _21811 = _37370 ^ (_37370 >> uint2(16u));
                        uint _21813 = _21811.y;
                        uint _21817 = _21811.x + (_21813 * 1664525u);
                        uint2 _37371 = uint2(_21817, _21813 + (_21817 * 1664525u));
                        uint2 _21830 = _37371 ^ (_37371 >> uint2(16u));
                        uint2 _21844 = (uint2(_21739 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21846 = _21844.y;
                        uint _21850 = _21844.x + (_21846 * 1664525u);
                        uint2 _37372 = uint2(_21850, _21846 + (_21850 * 1664525u));
                        uint2 _21863 = _37372 ^ (_37372 >> uint2(16u));
                        uint _21865 = _21863.y;
                        uint _21869 = _21863.x + (_21865 * 1664525u);
                        uint2 _37373 = uint2(_21869, _21865 + (_21869 * 1664525u));
                        uint2 _21882 = _37373 ^ (_37373 >> uint2(16u));
                        uint2 _21896 = (uint2(_21739 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21898 = _21896.y;
                        uint _21902 = _21896.x + (_21898 * 1664525u);
                        uint2 _37374 = uint2(_21902, _21898 + (_21902 * 1664525u));
                        uint2 _21915 = _37374 ^ (_37374 >> uint2(16u));
                        uint _21917 = _21915.y;
                        uint _21921 = _21915.x + (_21917 * 1664525u);
                        uint2 _37375 = uint2(_21921, _21917 + (_21921 * 1664525u));
                        uint2 _21934 = _37375 ^ (_37375 >> uint2(16u));
                        uint2 _21948 = (uint2(_21739 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21950 = _21948.y;
                        uint _21954 = _21948.x + (_21950 * 1664525u);
                        uint2 _37376 = uint2(_21954, _21950 + (_21954 * 1664525u));
                        uint2 _21967 = _37376 ^ (_37376 >> uint2(16u));
                        uint _21969 = _21967.y;
                        uint _21973 = _21967.x + (_21969 * 1664525u);
                        uint2 _37377 = uint2(_21973, _21969 + (_21973 * 1664525u));
                        uint2 _21986 = _37377 ^ (_37377 >> uint2(16u));
                        float _21774 = _21747.x;
                        float _18408 = (((mix(mix(float((_21290.x ^ _21290.y) >> 8u) * 5.9604644775390625e-08, float((_21342.x ^ _21342.y) >> 8u) * 5.9604644775390625e-08, _21234), mix(float((_21394.x ^ _21394.y) >> 8u) * 5.9604644775390625e-08, float((_21446.x ^ _21446.y) >> 8u) * 5.9604644775390625e-08, _21234), _21207.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_21560.x ^ _21560.y) >> 8u) * 5.9604644775390625e-08, float((_21612.x ^ _21612.y) >> 8u) * 5.9604644775390625e-08, _21504), mix(float((_21664.x ^ _21664.y) >> 8u) * 5.9604644775390625e-08, float((_21716.x ^ _21716.y) >> 8u) * 5.9604644775390625e-08, _21504), _21477.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_21830.x ^ _21830.y) >> 8u) * 5.9604644775390625e-08, float((_21882.x ^ _21882.y) >> 8u) * 5.9604644775390625e-08, _21774), mix(float((_21934.x ^ _21934.y) >> 8u) * 5.9604644775390625e-08, float((_21986.x ^ _21986.y) >> 8u) * 5.9604644775390625e-08, _21774), _21747.y) - 0.5) * 0.02999999932944774627685546875);
                        float _18411 = _18385.z;
                        float _18414 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _18411 + fast::clamp(_18408, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _18418 = powr(abs(_18385.xy), float2(4.0));
                        float2 _18427 = _18418 / float2((_18418.x + _18418.y) + 9.9999997473787516355514526367188e-05);
                        float _18433 = _18427.x;
                        float _18434 = mix(_4830._m0.y, _4830._m0.x, _18433);
                        float2 _18445 = float2(_4830._m0.xz);
                        float2 _18446 = _18445 * 0.20000000298023223876953125;
                        float2 _22001 = dfdx(_18446);
                        float2 _22003 = dfdy(_18446);
                        float _22008 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22022 = (0.5 * exp2(log2(fast::max(fast::max(length(_22001), length(_22003)) * _22008, 1.0)))) / _22008;
                        float2 _22030 = fast::clamp(fract(_18446), float2(_22022), float2(1.0 - _22022));
                        float2 _18452 = float2(_4830._m0.yz);
                        float2 _18453 = _18452 * 0.20000000298023223876953125;
                        float2 _22055 = dfdx(_18453);
                        float2 _22057 = dfdy(_18453);
                        float _22062 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22076 = (0.5 * exp2(log2(fast::max(fast::max(length(_22055), length(_22057)) * _22062, 1.0)))) / _22062;
                        float2 _22084 = fast::clamp(fract(_18453), float2(_22076), float2(1.0 - _22076));
                        float3 _18457 = float3(_18433);
                        float2 _18460 = _4830._m0.xy * 0.20000000298023223876953125;
                        float2 _22109 = dfdx(_18460);
                        float2 _22111 = dfdy(_18460);
                        float _22116 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22130 = (0.5 * exp2(log2(fast::max(fast::max(length(_22109), length(_22111)) * _22116, 1.0)))) / _22116;
                        float2 _22138 = fast::clamp(fract(_18460), float2(_22130), float2(1.0 - _22130));
                        float3 _18463 = float3(smoothstep(0.5, 0.800000011920928955078125, _18411));
                        float2 _18472 = (_18445 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22163 = dfdx(_18472);
                        float2 _22165 = dfdy(_18472);
                        float _22170 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22184 = (0.5 * exp2(log2(fast::max(fast::max(length(_22163), length(_22165)) * _22170, 1.0)))) / _22170;
                        float2 _22192 = fast::clamp(fract(_18472), float2(_22184), float2(1.0 - _22184));
                        float2 _18481 = (_18452 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22217 = dfdx(_18481);
                        float2 _22219 = dfdy(_18481);
                        float _22224 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22238 = (0.5 * exp2(log2(fast::max(fast::max(length(_22217), length(_22219)) * _22224, 1.0)))) / _22224;
                        float2 _22246 = fast::clamp(fract(_18481), float2(_22238), float2(1.0 - _22238));
                        float2 _18490 = (_4830._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22271 = dfdx(_18490);
                        float2 _22273 = dfdy(_18490);
                        float _22278 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22292 = (0.5 * exp2(log2(fast::max(fast::max(length(_22271), length(_22273)) * _22278, 1.0)))) / _22278;
                        float2 _22300 = fast::clamp(fract(_18490), float2(_22292), float2(1.0 - _22292));
                        float2 _18498 = (_4830._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _22330 = fract(_18498);
                        int2 _22333 = int2(floor(_18498));
                        float2 _22341 = (_22330 * _22330) * (float2(3.0) - (_22330 * 2.0));
                        uint2 _22386 = (uint2(_22333) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22388 = _22386.y;
                        uint _22392 = _22386.x + (_22388 * 1664525u);
                        uint2 _37378 = uint2(_22392, _22388 + (_22392 * 1664525u));
                        uint2 _22405 = _37378 ^ (_37378 >> uint2(16u));
                        uint _22407 = _22405.y;
                        uint _22411 = _22405.x + (_22407 * 1664525u);
                        uint2 _37379 = uint2(_22411, _22407 + (_22411 * 1664525u));
                        uint2 _22424 = _37379 ^ (_37379 >> uint2(16u));
                        uint2 _22438 = (uint2(_22333 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22440 = _22438.y;
                        uint _22444 = _22438.x + (_22440 * 1664525u);
                        uint2 _37380 = uint2(_22444, _22440 + (_22444 * 1664525u));
                        uint2 _22457 = _37380 ^ (_37380 >> uint2(16u));
                        uint _22459 = _22457.y;
                        uint _22463 = _22457.x + (_22459 * 1664525u);
                        uint2 _37381 = uint2(_22463, _22459 + (_22463 * 1664525u));
                        uint2 _22476 = _37381 ^ (_37381 >> uint2(16u));
                        uint2 _22490 = (uint2(_22333 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22492 = _22490.y;
                        uint _22496 = _22490.x + (_22492 * 1664525u);
                        uint2 _37382 = uint2(_22496, _22492 + (_22496 * 1664525u));
                        uint2 _22509 = _37382 ^ (_37382 >> uint2(16u));
                        uint _22511 = _22509.y;
                        uint _22515 = _22509.x + (_22511 * 1664525u);
                        uint2 _37383 = uint2(_22515, _22511 + (_22515 * 1664525u));
                        uint2 _22528 = _37383 ^ (_37383 >> uint2(16u));
                        uint2 _22542 = (uint2(_22333 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22544 = _22542.y;
                        uint _22548 = _22542.x + (_22544 * 1664525u);
                        uint2 _37384 = uint2(_22548, _22544 + (_22548 * 1664525u));
                        uint2 _22561 = _37384 ^ (_37384 >> uint2(16u));
                        uint _22563 = _22561.y;
                        uint _22567 = _22561.x + (_22563 * 1664525u);
                        uint2 _37385 = uint2(_22567, _22563 + (_22567 * 1664525u));
                        uint2 _22580 = _37385 ^ (_37385 >> uint2(16u));
                        float _22368 = _22341.x;
                        float2 _18511 = (float2(_4830._m0.x + _4830._m0.y, _4830._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _22600 = fract(_18511);
                        int2 _22603 = int2(floor(_18511));
                        float2 _22611 = (_22600 * _22600) * (float2(3.0) - (_22600 * 2.0));
                        uint2 _22656 = (uint2(_22603) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22658 = _22656.y;
                        uint _22662 = _22656.x + (_22658 * 1664525u);
                        uint2 _37386 = uint2(_22662, _22658 + (_22662 * 1664525u));
                        uint2 _22675 = _37386 ^ (_37386 >> uint2(16u));
                        uint _22677 = _22675.y;
                        uint _22681 = _22675.x + (_22677 * 1664525u);
                        uint2 _37387 = uint2(_22681, _22677 + (_22681 * 1664525u));
                        uint2 _22694 = _37387 ^ (_37387 >> uint2(16u));
                        uint2 _22708 = (uint2(_22603 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22710 = _22708.y;
                        uint _22714 = _22708.x + (_22710 * 1664525u);
                        uint2 _37388 = uint2(_22714, _22710 + (_22714 * 1664525u));
                        uint2 _22727 = _37388 ^ (_37388 >> uint2(16u));
                        uint _22729 = _22727.y;
                        uint _22733 = _22727.x + (_22729 * 1664525u);
                        uint2 _37389 = uint2(_22733, _22729 + (_22733 * 1664525u));
                        uint2 _22746 = _37389 ^ (_37389 >> uint2(16u));
                        uint2 _22760 = (uint2(_22603 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22762 = _22760.y;
                        uint _22766 = _22760.x + (_22762 * 1664525u);
                        uint2 _37390 = uint2(_22766, _22762 + (_22766 * 1664525u));
                        uint2 _22779 = _37390 ^ (_37390 >> uint2(16u));
                        uint _22781 = _22779.y;
                        uint _22785 = _22779.x + (_22781 * 1664525u);
                        uint2 _37391 = uint2(_22785, _22781 + (_22785 * 1664525u));
                        uint2 _22798 = _37391 ^ (_37391 >> uint2(16u));
                        uint2 _22812 = (uint2(_22603 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22814 = _22812.y;
                        uint _22818 = _22812.x + (_22814 * 1664525u);
                        uint2 _37392 = uint2(_22818, _22814 + (_22818 * 1664525u));
                        uint2 _22831 = _37392 ^ (_37392 >> uint2(16u));
                        uint _22833 = _22831.y;
                        uint _22837 = _22831.x + (_22833 * 1664525u);
                        uint2 _37393 = uint2(_22837, _22833 + (_22837 * 1664525u));
                        uint2 _22850 = _37393 ^ (_37393 >> uint2(16u));
                        float _22638 = _22611.x;
                        float2 _18534 = float2(_18434 * 0.17000000178813934326171875, _4830._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _22870 = fract(_18534);
                        int2 _22873 = int2(floor(_18534));
                        float2 _22881 = (_22870 * _22870) * (float2(3.0) - (_22870 * 2.0));
                        uint2 _22926 = (uint2(_22873) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22928 = _22926.y;
                        uint _22932 = _22926.x + (_22928 * 1664525u);
                        uint2 _37394 = uint2(_22932, _22928 + (_22932 * 1664525u));
                        uint2 _22945 = _37394 ^ (_37394 >> uint2(16u));
                        uint _22947 = _22945.y;
                        uint _22951 = _22945.x + (_22947 * 1664525u);
                        uint2 _37395 = uint2(_22951, _22947 + (_22951 * 1664525u));
                        uint2 _22964 = _37395 ^ (_37395 >> uint2(16u));
                        uint2 _22978 = (uint2(_22873 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22980 = _22978.y;
                        uint _22984 = _22978.x + (_22980 * 1664525u);
                        uint2 _37396 = uint2(_22984, _22980 + (_22984 * 1664525u));
                        uint2 _22997 = _37396 ^ (_37396 >> uint2(16u));
                        uint _22999 = _22997.y;
                        uint _23003 = _22997.x + (_22999 * 1664525u);
                        uint2 _37397 = uint2(_23003, _22999 + (_23003 * 1664525u));
                        uint2 _23016 = _37397 ^ (_37397 >> uint2(16u));
                        uint2 _23030 = (uint2(_22873 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23032 = _23030.y;
                        uint _23036 = _23030.x + (_23032 * 1664525u);
                        uint2 _37398 = uint2(_23036, _23032 + (_23036 * 1664525u));
                        uint2 _23049 = _37398 ^ (_37398 >> uint2(16u));
                        uint _23051 = _23049.y;
                        uint _23055 = _23049.x + (_23051 * 1664525u);
                        uint2 _37399 = uint2(_23055, _23051 + (_23055 * 1664525u));
                        uint2 _23068 = _37399 ^ (_37399 >> uint2(16u));
                        uint2 _23082 = (uint2(_22873 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23084 = _23082.y;
                        uint _23088 = _23082.x + (_23084 * 1664525u);
                        uint2 _37400 = uint2(_23088, _23084 + (_23088 * 1664525u));
                        uint2 _23101 = _37400 ^ (_37400 >> uint2(16u));
                        uint _23103 = _23101.y;
                        uint _23107 = _23101.x + (_23103 * 1664525u);
                        uint2 _37401 = uint2(_23107, _23103 + (_23107 * 1664525u));
                        uint2 _23120 = _37401 ^ (_37401 >> uint2(16u));
                        float _22908 = _22881.x;
                        float2 _18545 = float2(_18434 * 0.300000011920928955078125, 3.0);
                        float2 _23140 = fract(_18545);
                        int2 _23143 = int2(floor(_18545));
                        float2 _23151 = (_23140 * _23140) * (float2(3.0) - (_23140 * 2.0));
                        uint2 _23196 = (uint2(_23143) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23198 = _23196.y;
                        uint _23202 = _23196.x + (_23198 * 1664525u);
                        uint2 _37402 = uint2(_23202, _23198 + (_23202 * 1664525u));
                        uint2 _23215 = _37402 ^ (_37402 >> uint2(16u));
                        uint _23217 = _23215.y;
                        uint _23221 = _23215.x + (_23217 * 1664525u);
                        uint2 _37403 = uint2(_23221, _23217 + (_23221 * 1664525u));
                        uint2 _23234 = _37403 ^ (_37403 >> uint2(16u));
                        uint2 _23248 = (uint2(_23143 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23250 = _23248.y;
                        uint _23254 = _23248.x + (_23250 * 1664525u);
                        uint2 _37404 = uint2(_23254, _23250 + (_23254 * 1664525u));
                        uint2 _23267 = _37404 ^ (_37404 >> uint2(16u));
                        uint _23269 = _23267.y;
                        uint _23273 = _23267.x + (_23269 * 1664525u);
                        uint2 _37405 = uint2(_23273, _23269 + (_23273 * 1664525u));
                        uint2 _23286 = _37405 ^ (_37405 >> uint2(16u));
                        uint2 _23300 = (uint2(_23143 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23302 = _23300.y;
                        uint _23306 = _23300.x + (_23302 * 1664525u);
                        uint2 _37406 = uint2(_23306, _23302 + (_23306 * 1664525u));
                        uint2 _23319 = _37406 ^ (_37406 >> uint2(16u));
                        uint _23321 = _23319.y;
                        uint _23325 = _23319.x + (_23321 * 1664525u);
                        uint2 _37407 = uint2(_23325, _23321 + (_23325 * 1664525u));
                        uint2 _23338 = _37407 ^ (_37407 >> uint2(16u));
                        uint2 _23352 = (uint2(_23143 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23354 = _23352.y;
                        uint _23358 = _23352.x + (_23354 * 1664525u);
                        uint2 _37408 = uint2(_23358, _23354 + (_23358 * 1664525u));
                        uint2 _23371 = _37408 ^ (_37408 >> uint2(16u));
                        uint _23373 = _23371.y;
                        uint _23377 = _23371.x + (_23373 * 1664525u);
                        uint2 _37409 = uint2(_23377, _23373 + (_23377 * 1664525u));
                        uint2 _23390 = _37409 ^ (_37409 >> uint2(16u));
                        float _23178 = _23151.x;
                        float _18549 = fract(((_4830._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_22964.x ^ _22964.y) >> 8u) * 5.9604644775390625e-08, float((_23016.x ^ _23016.y) >> 8u) * 5.9604644775390625e-08, _22908), mix(float((_23068.x ^ _23068.y) >> 8u) * 5.9604644775390625e-08, float((_23120.x ^ _23120.y) >> 8u) * 5.9604644775390625e-08, _22908), _22881.y))) + (0.5 * mix(mix(float((_23234.x ^ _23234.y) >> 8u) * 5.9604644775390625e-08, float((_23286.x ^ _23286.y) >> 8u) * 5.9604644775390625e-08, _23178), mix(float((_23338.x ^ _23338.y) >> 8u) * 5.9604644775390625e-08, float((_23390.x ^ _23390.y) >> 8u) * 5.9604644775390625e-08, _23178), _23151.y)));
                        float2 _18558 = float2(_18434 * 0.3300000131130218505859375, _4830._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _23410 = fract(_18558);
                        int2 _23413 = int2(floor(_18558));
                        float2 _23421 = (_23410 * _23410) * (float2(3.0) - (_23410 * 2.0));
                        uint2 _23466 = (uint2(_23413) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23468 = _23466.y;
                        uint _23472 = _23466.x + (_23468 * 1664525u);
                        uint2 _37410 = uint2(_23472, _23468 + (_23472 * 1664525u));
                        uint2 _23485 = _37410 ^ (_37410 >> uint2(16u));
                        uint _23487 = _23485.y;
                        uint _23491 = _23485.x + (_23487 * 1664525u);
                        uint2 _37411 = uint2(_23491, _23487 + (_23491 * 1664525u));
                        uint2 _23504 = _37411 ^ (_37411 >> uint2(16u));
                        uint2 _23518 = (uint2(_23413 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23520 = _23518.y;
                        uint _23524 = _23518.x + (_23520 * 1664525u);
                        uint2 _37412 = uint2(_23524, _23520 + (_23524 * 1664525u));
                        uint2 _23537 = _37412 ^ (_37412 >> uint2(16u));
                        uint _23539 = _23537.y;
                        uint _23543 = _23537.x + (_23539 * 1664525u);
                        uint2 _37413 = uint2(_23543, _23539 + (_23543 * 1664525u));
                        uint2 _23556 = _37413 ^ (_37413 >> uint2(16u));
                        uint2 _23570 = (uint2(_23413 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23572 = _23570.y;
                        uint _23576 = _23570.x + (_23572 * 1664525u);
                        uint2 _37414 = uint2(_23576, _23572 + (_23576 * 1664525u));
                        uint2 _23589 = _37414 ^ (_37414 >> uint2(16u));
                        uint _23591 = _23589.y;
                        uint _23595 = _23589.x + (_23591 * 1664525u);
                        uint2 _37415 = uint2(_23595, _23591 + (_23595 * 1664525u));
                        uint2 _23608 = _37415 ^ (_37415 >> uint2(16u));
                        uint2 _23622 = (uint2(_23413 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23624 = _23622.y;
                        uint _23628 = _23622.x + (_23624 * 1664525u);
                        uint2 _37416 = uint2(_23628, _23624 + (_23628 * 1664525u));
                        uint2 _23641 = _37416 ^ (_37416 >> uint2(16u));
                        uint _23643 = _23641.y;
                        uint _23647 = _23641.x + (_23643 * 1664525u);
                        uint2 _37417 = uint2(_23647, _23643 + (_23647 * 1664525u));
                        uint2 _23660 = _37417 ^ (_37417 >> uint2(16u));
                        float _23448 = _23421.x;
                        float2 _18586 = float2((_18434 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4830._m0.z), _4830._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _23680 = fract(_18586);
                        int2 _23683 = int2(floor(_18586));
                        float2 _23691 = (_23680 * _23680) * (float2(3.0) - (_23680 * 2.0));
                        uint2 _23736 = (uint2(_23683) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23738 = _23736.y;
                        uint _23742 = _23736.x + (_23738 * 1664525u);
                        uint2 _37418 = uint2(_23742, _23738 + (_23742 * 1664525u));
                        uint2 _23755 = _37418 ^ (_37418 >> uint2(16u));
                        uint _23757 = _23755.y;
                        uint _23761 = _23755.x + (_23757 * 1664525u);
                        uint2 _37419 = uint2(_23761, _23757 + (_23761 * 1664525u));
                        uint2 _23774 = _37419 ^ (_37419 >> uint2(16u));
                        uint2 _23788 = (uint2(_23683 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23790 = _23788.y;
                        uint _23794 = _23788.x + (_23790 * 1664525u);
                        uint2 _37420 = uint2(_23794, _23790 + (_23794 * 1664525u));
                        uint2 _23807 = _37420 ^ (_37420 >> uint2(16u));
                        uint _23809 = _23807.y;
                        uint _23813 = _23807.x + (_23809 * 1664525u);
                        uint2 _37421 = uint2(_23813, _23809 + (_23813 * 1664525u));
                        uint2 _23826 = _37421 ^ (_37421 >> uint2(16u));
                        uint2 _23840 = (uint2(_23683 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23842 = _23840.y;
                        uint _23846 = _23840.x + (_23842 * 1664525u);
                        uint2 _37422 = uint2(_23846, _23842 + (_23846 * 1664525u));
                        uint2 _23859 = _37422 ^ (_37422 >> uint2(16u));
                        uint _23861 = _23859.y;
                        uint _23865 = _23859.x + (_23861 * 1664525u);
                        uint2 _37423 = uint2(_23865, _23861 + (_23865 * 1664525u));
                        uint2 _23878 = _37423 ^ (_37423 >> uint2(16u));
                        uint2 _23892 = (uint2(_23683 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23894 = _23892.y;
                        uint _23898 = _23892.x + (_23894 * 1664525u);
                        uint2 _37424 = uint2(_23898, _23894 + (_23898 * 1664525u));
                        uint2 _23911 = _37424 ^ (_37424 >> uint2(16u));
                        uint _23913 = _23911.y;
                        uint _23917 = _23911.x + (_23913 * 1664525u);
                        uint2 _37425 = uint2(_23917, _23913 + (_23917 * 1664525u));
                        uint2 _23930 = _37425 ^ (_37425 >> uint2(16u));
                        float _23718 = _23691.x;
                        float2 _18600 = float2(_18434 * 2.099999904632568359375, _4830._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _23950 = fract(_18600);
                        int2 _23953 = int2(floor(_18600));
                        float2 _23961 = (_23950 * _23950) * (float2(3.0) - (_23950 * 2.0));
                        uint2 _24006 = (uint2(_23953) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24008 = _24006.y;
                        uint _24012 = _24006.x + (_24008 * 1664525u);
                        uint2 _37426 = uint2(_24012, _24008 + (_24012 * 1664525u));
                        uint2 _24025 = _37426 ^ (_37426 >> uint2(16u));
                        uint _24027 = _24025.y;
                        uint _24031 = _24025.x + (_24027 * 1664525u);
                        uint2 _37427 = uint2(_24031, _24027 + (_24031 * 1664525u));
                        uint2 _24044 = _37427 ^ (_37427 >> uint2(16u));
                        uint2 _24058 = (uint2(_23953 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24060 = _24058.y;
                        uint _24064 = _24058.x + (_24060 * 1664525u);
                        uint2 _37428 = uint2(_24064, _24060 + (_24064 * 1664525u));
                        uint2 _24077 = _37428 ^ (_37428 >> uint2(16u));
                        uint _24079 = _24077.y;
                        uint _24083 = _24077.x + (_24079 * 1664525u);
                        uint2 _37429 = uint2(_24083, _24079 + (_24083 * 1664525u));
                        uint2 _24096 = _37429 ^ (_37429 >> uint2(16u));
                        uint2 _24110 = (uint2(_23953 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24112 = _24110.y;
                        uint _24116 = _24110.x + (_24112 * 1664525u);
                        uint2 _37430 = uint2(_24116, _24112 + (_24116 * 1664525u));
                        uint2 _24129 = _37430 ^ (_37430 >> uint2(16u));
                        uint _24131 = _24129.y;
                        uint _24135 = _24129.x + (_24131 * 1664525u);
                        uint2 _37431 = uint2(_24135, _24131 + (_24135 * 1664525u));
                        uint2 _24148 = _37431 ^ (_37431 >> uint2(16u));
                        uint2 _24162 = (uint2(_23953 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24164 = _24162.y;
                        uint _24168 = _24162.x + (_24164 * 1664525u);
                        uint2 _37432 = uint2(_24168, _24164 + (_24168 * 1664525u));
                        uint2 _24181 = _37432 ^ (_37432 >> uint2(16u));
                        uint _24183 = _24181.y;
                        uint _24187 = _24181.x + (_24183 * 1664525u);
                        uint2 _37433 = uint2(_24187, _24183 + (_24187 * 1664525u));
                        uint2 _24200 = _37433 ^ (_37433 >> uint2(16u));
                        float _23988 = _23961.x;
                        float3 _18610 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1233.sample(_1233Smplr, float2(_22030.x, (_22030.y + 1.0) * 0.5), gradient2d(_22001 * float2(1.0, 0.5), _22003 * float2(1.0, 0.5))).xyz, _1233.sample(_1233Smplr, float2(_22084.x, (_22084.y + 1.0) * 0.5), gradient2d(_22055 * float2(1.0, 0.5), _22057 * float2(1.0, 0.5))).xyz, _18457), _1233.sample(_1233Smplr, float2(_22138.x, (_22138.y + 1.0) * 0.5), gradient2d(_22109 * float2(1.0, 0.5), _22111 * float2(1.0, 0.5))).xyz, _18463), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1233.sample(_1233Smplr, float2(_22192.x, (_22192.y + 1.0) * 0.5), gradient2d(_22163 * float2(1.0, 0.5), _22165 * float2(1.0, 0.5))).xyz, _1233.sample(_1233Smplr, float2(_22246.x, (_22246.y + 1.0) * 0.5), gradient2d(_22217 * float2(1.0, 0.5), _22219 * float2(1.0, 0.5))).xyz, _18457), _1233.sample(_1233Smplr, float2(_22300.x, (_22300.y + 1.0) * 0.5), gradient2d(_22271 * float2(1.0, 0.5), _22273 * float2(1.0, 0.5))).xyz, _18463), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _18549) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _18549))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _18549) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_23504.x ^ _23504.y) >> 8u) * 5.9604644775390625e-08, float((_23556.x ^ _23556.y) >> 8u) * 5.9604644775390625e-08, _23448), mix(float((_23608.x ^ _23608.y) >> 8u) * 5.9604644775390625e-08, float((_23660.x ^ _23660.y) >> 8u) * 5.9604644775390625e-08, _23448), _23421.y)))));
                        float _18615 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_23774.x ^ _23774.y) >> 8u) * 5.9604644775390625e-08, float((_23826.x ^ _23826.y) >> 8u) * 5.9604644775390625e-08, _23718), mix(float((_23878.x ^ _23878.y) >> 8u) * 5.9604644775390625e-08, float((_23930.x ^ _23930.y) >> 8u) * 5.9604644775390625e-08, _23718), _23691.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_24044.x ^ _24044.y) >> 8u) * 5.9604644775390625e-08, float((_24096.x ^ _24096.y) >> 8u) * 5.9604644775390625e-08, _23988), mix(float((_24148.x ^ _24148.y) >> 8u) * 5.9604644775390625e-08, float((_24200.x ^ _24200.y) >> 8u) * 5.9604644775390625e-08, _23988), _23961.y) - 0.5))));
                        float _18620 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_22424.x ^ _22424.y) >> 8u) * 5.9604644775390625e-08, float((_22476.x ^ _22476.y) >> 8u) * 5.9604644775390625e-08, _22368), mix(float((_22528.x ^ _22528.y) >> 8u) * 5.9604644775390625e-08, float((_22580.x ^ _22580.y) >> 8u) * 5.9604644775390625e-08, _22368), _22341.y)) + (0.4000000059604644775390625 * mix(mix(float((_22694.x ^ _22694.y) >> 8u) * 5.9604644775390625e-08, float((_22746.x ^ _22746.y) >> 8u) * 5.9604644775390625e-08, _22638), mix(float((_22798.x ^ _22798.y) >> 8u) * 5.9604644775390625e-08, float((_22850.x ^ _22850.y) >> 8u) * 5.9604644775390625e-08, _22638), _22611.y)));
                        float3 _18633 = mix(mix(mix(_18322, _18322 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_18164 * 0.89999997615814208984375)), _19777 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_18373)), ((_18610 * (1.0 - _18615)) * (0.800000011920928955078125 + _18620)) / fast::max(_1078._m0.xyz, float3(0.0500000007450580596923828125)), float3(_18414));
                        float _18637 = fast::max(fast::max(fast::max(_18140 * 0.949999988079071044921875, _18164 * 0.550000011920928955078125) * (((step(0.0, _18336) * step(_18336, 1.0)) * step(0.0, _18343)) * step(_18343, 1.0)), _18373 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _18414));
                        if ((_18637 * _4830._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_4862 = float4(0.0);
                            break;
                        }
                        _34934 = float4(_18633, _18637);
                    }
                    else
                    {
                        float4 _34922;
                        do
                        {
                            if ((_1078._m14 & 2048) == 2048)
                            {
                                _34922 = mix(_1233.sample(_1233Smplr, _34921), _1237.sample(_1237Smplr, _34921), float4(_1078._m21));
                                break;
                            }
                            _34922 = _1233.sample(_1233Smplr, _34921);
                            break;
                        } while(false);
                        _34934 = _34922;
                    }
                    _34933 = _34934;
                }
                _34932 = _34933;
            }
            float4 _5429 = _34932 * _4830._m8;
            float4 _34937;
            if (_377._m26 == 2)
            {
                float3 _34935;
                do
                {
                    int3 _24291 = clamp(int3(floor(((_4830._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                    int _24318 = (((((_24291.z * int(_377._m5._m3.y)) + _24291.y) * int(_377._m5._m3.x)) + _24291.x) * 2) + 1;
                    if (_1423._m0[_24318] < 3)
                    {
                        _34935 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1423._m0[_24318] < 6)
                        {
                            _34935 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1423._m0[_24318] < 9)
                            {
                                _34935 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _34935 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _24240 = _34935 * (0.5 + dot(_5429.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _34545 = _5429;
                _34545.x = _24240.x;
                _34545.y = _24240.y;
                _34545.z = _24240.z;
                _34937 = _34545;
            }
            else
            {
                _34937 = _5429;
            }
            out.m_4862 = _34937;
            if ((_1078._m14 & 65536) == 65536)
            {
                float _24337 = _5087 - _377._m17;
                float _24339 = fast::clamp(_24337 * 0.0078125, 0.0, 1.0);
                float3 _35261;
                float3 _35262;
                float3 _35267;
                if (_24339 < 1.0)
                {
                    float4 _35189;
                    float3 _35190;
                    if ((_1078._m14 & 131072) == 131072)
                    {
                        _35190 = fast::normalize(_4830._m3);
                        _35189 = float4(_34937.xyz, powr(1.0 + _1078._m11, 4.0));
                    }
                    else
                    {
                        float3 _24471 = float3(_34910, 1.0);
                        float3 _24482 = float3(_1078._m9, _1078._m9, 1.0);
                        float3 _24507 = float3(_34910, 2.0);
                        float4 _24508 = _1054.sample(_1054Smplr, _24507.xy, uint(rint(_24507.z)));
                        float3 _24513 = _24508.xyz * _1078._m10;
                        float4 _34551;
                        _34551.x = _24513.x;
                        _34551.y = _24513.y;
                        _34551.z = _24513.z;
                        float2 _24540;
                        _24540.x = _1054.calculate_clamped_lod(_1054Smplr, _34910);
                        _24540.y = _1054.calculate_unclamped_lod(_1054Smplr, _34910);
                        float _24562 = powr(1.0 + (_1078._m11 * _24508.w), 4.0);
                        _35190 = fast::normalize(float3x3(_4830._m4, _4830._m5, _4830._m3) * (((_1054.sample(_1054Smplr, _24471.xy, uint(rint(_24471.z))).xyz * 2.0) - float3(1.0)) * _24482));
                        _35189 = float4(_34551.xyz * powr((_24562 + 8.0) / (powr(1.0 + _1078._m11, 4.0) + 8.0), 0.4545454680919647216796875), _24562 * fast::min(1.0 / (1.0 + (_24562 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _24471.xy, uint(rint(_24471.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _24482), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_24562 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _24471.xy, uint(rint(_24471.z)), level(fast::max(1.0, _24540.x))).xyz * 2.0) - float3(1.0)) * _24482), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _24633 = powr(fast::max(_35189.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _34566;
                    _34566.x = _24633.x;
                    _34566.y = _24633.y;
                    _34566.z = _24633.z;
                    float _24641 = fract(sin(dot(_4830._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _24351 = sin(_24641);
                    float _24353 = cos(_24641);
                    float3 _24756 = fast::normalize(_4830._m1);
                    float _24777 = 0.5 * _24756.z;
                    float4 _24815 = _1512.sample(_1512Smplr, _4830._m7);
                    float4 _24822 = _1512.sample(_1512Smplr, _4830._m7);
                    float _24787 = fast::max(0.25, _24815.y) * (1.0 - (_24822.x * _377._m16));
                    float3 _35192;
                    _35192 = float3(0.0);
                    for (int _35191 = 0; _35191 < _377._m27; )
                    {
                        float3 _24875 = (_377._m29[_35191]._m1.xyz * _377._m29[_35191]._m1.w) * _377._m13;
                        _35192 += (powr(fast::max(mix(float3(dot(_24875, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _24875, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_377._m29[_35191]._m0.z, 0.0));
                        _35191++;
                        continue;
                    }
                    float3 _24810 = (powr(fast::max((powr(float3(2.0) + _949.sample(_949Smplr, _24756, level(6.0)).xyz, float3(2.0)) * float3(_377._m12)) * _24787, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _24777)) + (((_35192 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_24787), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _24777));
                    float3 _35204;
                    float3 _35207;
                    if (_377._m23 == 0)
                    {
                        int3 _24916 = clamp(int3(floor(((_4830._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                        int _24937 = ((((_24916.z * int(_377._m5._m3.y)) + _24916.y) * int(_377._m5._m3.x)) + _24916.x) * 2;
                        int _24943 = _24937 + 1;
                        float3 _35205;
                        float3 _35208;
                        _35208 = float3(0.0);
                        _35205 = float3(0.0);
                        float3 _35947;
                        float3 _35948;
                        for (int _35193 = 0; _35193 < _1423._m0[_24943]; _35208 = _35948, _35205 = _35947, _35193++)
                        {
                            int _24686 = _1423._m0[_24937] + _35193;
                            do
                            {
                                float3 _24983 = _3958._m1[_1440._m0[_24686]]._m0.xyz - _4830._m0;
                                float _24992 = fast::clamp(1.0 - (length(_24983) / _3958._m1[_1440._m0[_24686]]._m0.w), 0.0, 1.0);
                                if (_24992 <= 0.0)
                                {
                                    _35948 = _35208;
                                    _35947 = _35205;
                                    break;
                                }
                                float3 _25006 = fast::normalize(_377._m2 * float4(_24983, 0.0)).xyz;
                                bool _25017 = _1078._m14 != 0;
                                float _25021 = dot(_25006, _35190);
                                float _35763;
                                if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _25017)
                                {
                                    _35763 = abs(_25021);
                                }
                                else
                                {
                                    _35763 = fast::max(0.0, _25021);
                                }
                                if ((_24992 * _35763) <= 0.0)
                                {
                                    _35948 = _35208;
                                    _35947 = _35205;
                                    break;
                                }
                                float3 _25113 = (_3958._m1[_1440._m0[_24686]]._m1.xyz * _3958._m1[_1440._m0[_24686]]._m1.w) * _377._m13;
                                float3 _25126 = powr(fast::max(mix(float3(dot(_25113, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _25113, float3(_377._m14)) * _24992, float3(0.0)), float3(2.2000000476837158203125));
                                float _35821;
                                do
                                {
                                    if (_3958._m1[_1440._m0[_24686]]._m2.x < 0.0)
                                    {
                                        _35821 = 1.0;
                                        break;
                                    }
                                    float2 _25189 = float2(int2(_3142.get_width(), _3142.get_height()));
                                    float2 _25196 = _3958._m1[_1440._m0[_24686]]._m2 / _25189;
                                    float3 _25206 = _4830._m0 - _3958._m1[_1440._m0[_24686]]._m0.xyz;
                                    float _25218 = ((_3958._m1[_1440._m0[_24686]]._m0.w * 3.0) * (length(_25206) / _3958._m1[_1440._m0[_24686]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _25240 = (_4830._m0 + ((_4830._m1 * _25218) * (1.0 - fast::max(dot(_4830._m1, fast::normalize(-_25206)), 0.0)))) - _3958._m1[_1440._m0[_24686]]._m0.xyz;
                                    float _25246 = length(_25240) / _3958._m1[_1440._m0[_24686]]._m0.w;
                                    float3 _25377 = abs(_25240);
                                    float _25379 = _25377.x;
                                    float _25381 = _25377.y;
                                    bool _25382 = _25379 >= _25381;
                                    bool _25390;
                                    if (_25382)
                                    {
                                        _25390 = _25379 >= _25377.z;
                                    }
                                    else
                                    {
                                        _25390 = _25382;
                                    }
                                    int _35766;
                                    if (_25390)
                                    {
                                        _35766 = (_25240.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _25416 = _25381 >= _25379;
                                        bool _25424;
                                        if (_25416)
                                        {
                                            _25424 = _25381 >= _25377.z;
                                        }
                                        else
                                        {
                                            _25424 = _25416;
                                        }
                                        int _35768;
                                        if (_25424)
                                        {
                                            _35768 = (_25240.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35768 = (_25240.z > 0.0) ? 4 : 5;
                                        }
                                        _35766 = _35768;
                                    }
                                    float3 _35771;
                                    float3 _35776;
                                    if (_35766 == 0)
                                    {
                                        _35776 = float3(0.0, -1.0, 0.0);
                                        _35771 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35772;
                                        float3 _35777;
                                        if (_35766 == 1)
                                        {
                                            _35777 = float3(0.0, -1.0, 0.0);
                                            _35772 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35773;
                                            float3 _35778;
                                            if (_35766 == 2)
                                            {
                                                _35778 = float3(0.0, 0.0, 1.0);
                                                _35773 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _25488 = _35766 == 3;
                                                float3 _35774;
                                                if (_25488)
                                                {
                                                    _35774 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35774 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35766 == 4));
                                                }
                                                _35778 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_25488));
                                                _35773 = _35774;
                                            }
                                            _35777 = _35778;
                                            _35772 = _35773;
                                        }
                                        _35776 = _35777;
                                        _35771 = _35772;
                                    }
                                    float2 _25258 = float2(0.5) / _25189;
                                    float2 _25261 = _25196 + _25258;
                                    float2 _25267 = (_25196 + float2(0.03125)) - _25258;
                                    float _25274 = _24992 * fast::clamp(1.0 - (_5087 * 0.00048828125), 0.0, 1.0);
                                    int _35781;
                                    if (_25274 > 0.300000011920928955078125)
                                    {
                                        _35781 = 1;
                                    }
                                    else
                                    {
                                        _35781 = (_25274 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _25287 = max(1, (_377._m18 / _35781));
                                    float _35783;
                                    _35783 = 0.0;
                                    float _25361;
                                    for (int _35782 = 0; _35782 < _25287; _35783 = _25361, _35782++)
                                    {
                                        float3 _25333 = _25240 + (((_35771 * ((_24353 * _3407[_35782].x) - (_24351 * _3407[_35782].y))) - (_35776 * ((_24351 * _3407[_35782].x) + (_24353 * _3407[_35782].y)))) * _25218);
                                        float3 _25505 = abs(_25333);
                                        float _25507 = _25505.x;
                                        float _25509 = _25505.y;
                                        bool _25510 = _25507 >= _25509;
                                        bool _25518;
                                        if (_25510)
                                        {
                                            _25518 = _25507 >= _25505.z;
                                        }
                                        else
                                        {
                                            _25518 = _25510;
                                        }
                                        float _35784;
                                        float _35789;
                                        float _35794;
                                        int _35799;
                                        if (_25518)
                                        {
                                            bool _25524 = _25333.x > 0.0;
                                            float _35785;
                                            if (_25524)
                                            {
                                                _35785 = -_25333.z;
                                            }
                                            else
                                            {
                                                _35785 = _25333.z;
                                            }
                                            _35799 = _25524 ? 0 : 1;
                                            _35794 = _25507;
                                            _35789 = -_25333.y;
                                            _35784 = _35785;
                                        }
                                        else
                                        {
                                            bool _25544 = _25509 >= _25507;
                                            bool _25552;
                                            if (_25544)
                                            {
                                                _25552 = _25509 >= _25505.z;
                                            }
                                            else
                                            {
                                                _25552 = _25544;
                                            }
                                            float _35786;
                                            float _35791;
                                            float _35796;
                                            int _35801;
                                            if (_25552)
                                            {
                                                bool _25558 = _25333.y > 0.0;
                                                float _35792;
                                                if (_25558)
                                                {
                                                    _35792 = _25333.z;
                                                }
                                                else
                                                {
                                                    _35792 = -_25333.z;
                                                }
                                                _35801 = _25558 ? 2 : 3;
                                                _35796 = _25509;
                                                _35791 = _35792;
                                                _35786 = _25333.x;
                                            }
                                            else
                                            {
                                                bool _25576 = _25333.z > 0.0;
                                                float _35788;
                                                if (_25576)
                                                {
                                                    _35788 = _25333.x;
                                                }
                                                else
                                                {
                                                    _35788 = -_25333.x;
                                                }
                                                _35801 = _25576 ? 4 : 5;
                                                _35796 = _25505.z;
                                                _35791 = -_25333.y;
                                                _35786 = _35788;
                                            }
                                            _35799 = _35801;
                                            _35794 = _35796;
                                            _35789 = _35791;
                                            _35784 = _35786;
                                        }
                                        float2 _25601 = (float2(_35784, _35789) / float2(2.0 * _35794)) + float2(0.5);
                                        _25601.y = 1.0 - _25601.y;
                                        float3 _25357 = float3(fast::clamp(_25196 + (_25601 * float2(0.03125)), _25261, _25267), _25246);
                                        float _35804;
                                        do
                                        {
                                            if (_35799 == 0)
                                            {
                                                _35804 = _3142.sample_compare(_3142Smplr, _25357.xy, _25246);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35799 == 1)
                                                {
                                                    _35804 = _3153.sample_compare(_3153Smplr, _25357.xy, _25246);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35799 == 2)
                                                    {
                                                        _35804 = _3164.sample_compare(_3164Smplr, _25357.xy, _25246);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35799 == 3)
                                                        {
                                                            _35804 = _3175.sample_compare(_3175Smplr, _25357.xy, _25246);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35799 == 4)
                                                            {
                                                                _35804 = _3186.sample_compare(_3186Smplr, _25357.xy, _25246);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35804 = _3193.sample_compare(_3193Smplr, _25357.xy, _25246);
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
                                        _25361 = _35783 + _35804;
                                    }
                                    _35821 = _35783 / float(_25287);
                                    break;
                                } while(false);
                                if (_35821 <= 0.0)
                                {
                                    _35948 = _35208;
                                    _35947 = _35205;
                                    break;
                                }
                                bool _25054 = !_25017;
                                bool _25060;
                                if (_25054)
                                {
                                    _25060 = _377._m19 != 0;
                                }
                                else
                                {
                                    _25060 = _25054;
                                }
                                float _35934;
                                if (_25060)
                                {
                                    float _35901;
                                    do
                                    {
                                        float3 _25695 = fast::normalize(float3(dot(_25006, _4830._m4), dot(_25006, _4830._m5), dot(_25006, _4830._m3)));
                                        float2 _25708 = ((_25695.xy / float2(fast::max(_25695.z, 0.100000001490116119384765625))) * _5669) * _5669;
                                        float _25714 = length(_25708) / exp2(_5092.y);
                                        float _25816 = fast::clamp((_25714 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_25816 <= 0.0)
                                        {
                                            _35901 = 1.0;
                                            break;
                                        }
                                        float3 _25823 = float3(_34910, 1.0);
                                        float4 _25825 = _1054.sample(_1054Smplr, _25823.xy, uint(rint(_25823.z)), level(_5092.y));
                                        float _25826 = _25825.w;
                                        float _25727 = 1.0 - _25826;
                                        float _25730 = _25816 * _25727;
                                        float _25747 = fast::clamp(ceil(((_25714 * _25730) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                        float3 _25764 = float3((_25708 * _25730) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _25727) / float3(_25747);
                                        float _35896;
                                        float3 _35899;
                                        _35899 = float3(_34910, _25826);
                                        _35896 = 0.0;
                                        int _35895 = 0;
                                        for (;;)
                                        {
                                            bool _25776 = _35895 < int(_25747);
                                            bool _25782;
                                            if (_25776)
                                            {
                                                _25782 = (_35896 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _25782 = _25776;
                                            }
                                            if (_25782)
                                            {
                                                float3 _25786 = _35899 + _25764;
                                                float3 _25833 = float3(_25786.xy, 1.0);
                                                _35899 = _25786;
                                                _35896 = fast::max(_35896, _1054.sample(_1054Smplr, _25833.xy, uint(rint(_25833.z)), level(_5092.y)).w - _25786.z);
                                                _35895++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35901 = fast::clamp(1.0 - (_35896 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _25067 = _35821 * _35901;
                                    if (_25067 <= 0.0)
                                    {
                                        _35948 = _35208;
                                        _35947 = _35205;
                                        break;
                                    }
                                    _35934 = _25067;
                                }
                                else
                                {
                                    _35934 = _35821;
                                }
                                _35948 = _35208 + ((_25126 * _35763) * _35934);
                                _35947 = _35205 + (((_25126 * _35934) * _34566.xyz) * powr(fast::max(0.0, dot(fast::normalize(_25006 + _5083), _35190)), _35189.w));
                                break;
                            } while(false);
                        }
                        _35207 = _35208;
                        _35204 = _35205;
                    }
                    else
                    {
                        _35207 = float3(0.0);
                        _35204 = float3(0.0);
                    }
                    float3 _35203;
                    float3 _35206;
                    _35206 = _35207;
                    _35203 = _35204;
                    spvUnsafeArray<uint4, 4> _24654;
                    float3 _36872;
                    float3 _36873;
                    for (int _35194 = 0; _35194 < _3988._m0; _35206 = _36873, _35203 = _36872, _35194++)
                    {
                        _24654[0] = _3995._m1[0u];
                        _24654[1] = _3995._m1[1u];
                        _24654[2] = _3995._m1[2u];
                        _24654[3] = _3995._m1[3u];
                        if ((_24654[_35194 >> 7][(_35194 >> 5) & 3] & (1u << uint(_35194 & 31))) != 0u)
                        {
                            float3 _35730;
                            float3 _35731;
                            do
                            {
                                float3 _25909 = _3988._m1[_35194]._m0.xyz - _4830._m0;
                                float _25918 = fast::clamp(1.0 - (length(_25909) / _3988._m1[_35194]._m0.w), 0.0, 1.0);
                                if (_25918 <= 0.0)
                                {
                                    _35731 = _35206;
                                    _35730 = _35203;
                                    break;
                                }
                                float3 _25932 = fast::normalize(_377._m2 * float4(_25909, 0.0)).xyz;
                                bool _25943 = _1078._m14 != 0;
                                float _25947 = dot(_25932, _35190);
                                float _35546;
                                if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _25943)
                                {
                                    _35546 = abs(_25947);
                                }
                                else
                                {
                                    _35546 = fast::max(0.0, _25947);
                                }
                                if ((_25918 * _35546) <= 0.0)
                                {
                                    _35731 = _35206;
                                    _35730 = _35203;
                                    break;
                                }
                                float3 _26039 = (_3988._m1[_35194]._m1.xyz * _3988._m1[_35194]._m1.w) * _377._m13;
                                float3 _26052 = powr(fast::max(mix(float3(dot(_26039, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26039, float3(_377._m14)) * _25918, float3(0.0)), float3(2.2000000476837158203125));
                                float _35604;
                                do
                                {
                                    if (_3988._m1[_35194]._m2.x < 0.0)
                                    {
                                        _35604 = 1.0;
                                        break;
                                    }
                                    float2 _26115 = float2(int2(_3142.get_width(), _3142.get_height()));
                                    float2 _26122 = _3988._m1[_35194]._m2 / _26115;
                                    float3 _26132 = _4830._m0 - _3988._m1[_35194]._m0.xyz;
                                    float _26144 = ((_3988._m1[_35194]._m0.w * 3.0) * (length(_26132) / _3988._m1[_35194]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _26166 = (_4830._m0 + ((_4830._m1 * _26144) * (1.0 - fast::max(dot(_4830._m1, fast::normalize(-_26132)), 0.0)))) - _3988._m1[_35194]._m0.xyz;
                                    float _26172 = length(_26166) / _3988._m1[_35194]._m0.w;
                                    float3 _26303 = abs(_26166);
                                    float _26305 = _26303.x;
                                    float _26307 = _26303.y;
                                    bool _26308 = _26305 >= _26307;
                                    bool _26316;
                                    if (_26308)
                                    {
                                        _26316 = _26305 >= _26303.z;
                                    }
                                    else
                                    {
                                        _26316 = _26308;
                                    }
                                    int _35549;
                                    if (_26316)
                                    {
                                        _35549 = (_26166.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _26342 = _26307 >= _26305;
                                        bool _26350;
                                        if (_26342)
                                        {
                                            _26350 = _26307 >= _26303.z;
                                        }
                                        else
                                        {
                                            _26350 = _26342;
                                        }
                                        int _35551;
                                        if (_26350)
                                        {
                                            _35551 = (_26166.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35551 = (_26166.z > 0.0) ? 4 : 5;
                                        }
                                        _35549 = _35551;
                                    }
                                    float3 _35554;
                                    float3 _35559;
                                    if (_35549 == 0)
                                    {
                                        _35559 = float3(0.0, -1.0, 0.0);
                                        _35554 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35555;
                                        float3 _35560;
                                        if (_35549 == 1)
                                        {
                                            _35560 = float3(0.0, -1.0, 0.0);
                                            _35555 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35556;
                                            float3 _35561;
                                            if (_35549 == 2)
                                            {
                                                _35561 = float3(0.0, 0.0, 1.0);
                                                _35556 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _26414 = _35549 == 3;
                                                float3 _35557;
                                                if (_26414)
                                                {
                                                    _35557 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35557 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35549 == 4));
                                                }
                                                _35561 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_26414));
                                                _35556 = _35557;
                                            }
                                            _35560 = _35561;
                                            _35555 = _35556;
                                        }
                                        _35559 = _35560;
                                        _35554 = _35555;
                                    }
                                    float2 _26184 = float2(0.5) / _26115;
                                    float2 _26187 = _26122 + _26184;
                                    float2 _26193 = (_26122 + float2(0.03125)) - _26184;
                                    float _26200 = _25918 * fast::clamp(1.0 - (_5087 * 0.00048828125), 0.0, 1.0);
                                    int _35564;
                                    if (_26200 > 0.300000011920928955078125)
                                    {
                                        _35564 = 1;
                                    }
                                    else
                                    {
                                        _35564 = (_26200 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _26213 = max(1, (_377._m18 / _35564));
                                    float _35566;
                                    _35566 = 0.0;
                                    float _26287;
                                    for (int _35565 = 0; _35565 < _26213; _35566 = _26287, _35565++)
                                    {
                                        float3 _26259 = _26166 + (((_35554 * ((_24353 * _3407[_35565].x) - (_24351 * _3407[_35565].y))) - (_35559 * ((_24351 * _3407[_35565].x) + (_24353 * _3407[_35565].y)))) * _26144);
                                        float3 _26431 = abs(_26259);
                                        float _26433 = _26431.x;
                                        float _26435 = _26431.y;
                                        bool _26436 = _26433 >= _26435;
                                        bool _26444;
                                        if (_26436)
                                        {
                                            _26444 = _26433 >= _26431.z;
                                        }
                                        else
                                        {
                                            _26444 = _26436;
                                        }
                                        float _35567;
                                        float _35572;
                                        float _35577;
                                        int _35582;
                                        if (_26444)
                                        {
                                            bool _26450 = _26259.x > 0.0;
                                            float _35568;
                                            if (_26450)
                                            {
                                                _35568 = -_26259.z;
                                            }
                                            else
                                            {
                                                _35568 = _26259.z;
                                            }
                                            _35582 = _26450 ? 0 : 1;
                                            _35577 = _26433;
                                            _35572 = -_26259.y;
                                            _35567 = _35568;
                                        }
                                        else
                                        {
                                            bool _26470 = _26435 >= _26433;
                                            bool _26478;
                                            if (_26470)
                                            {
                                                _26478 = _26435 >= _26431.z;
                                            }
                                            else
                                            {
                                                _26478 = _26470;
                                            }
                                            float _35569;
                                            float _35574;
                                            float _35579;
                                            int _35584;
                                            if (_26478)
                                            {
                                                bool _26484 = _26259.y > 0.0;
                                                float _35575;
                                                if (_26484)
                                                {
                                                    _35575 = _26259.z;
                                                }
                                                else
                                                {
                                                    _35575 = -_26259.z;
                                                }
                                                _35584 = _26484 ? 2 : 3;
                                                _35579 = _26435;
                                                _35574 = _35575;
                                                _35569 = _26259.x;
                                            }
                                            else
                                            {
                                                bool _26502 = _26259.z > 0.0;
                                                float _35571;
                                                if (_26502)
                                                {
                                                    _35571 = _26259.x;
                                                }
                                                else
                                                {
                                                    _35571 = -_26259.x;
                                                }
                                                _35584 = _26502 ? 4 : 5;
                                                _35579 = _26431.z;
                                                _35574 = -_26259.y;
                                                _35569 = _35571;
                                            }
                                            _35582 = _35584;
                                            _35577 = _35579;
                                            _35572 = _35574;
                                            _35567 = _35569;
                                        }
                                        float2 _26527 = (float2(_35567, _35572) / float2(2.0 * _35577)) + float2(0.5);
                                        _26527.y = 1.0 - _26527.y;
                                        float3 _26283 = float3(fast::clamp(_26122 + (_26527 * float2(0.03125)), _26187, _26193), _26172);
                                        float _35587;
                                        do
                                        {
                                            if (_35582 == 0)
                                            {
                                                _35587 = _3142.sample_compare(_3142Smplr, _26283.xy, _26172);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35582 == 1)
                                                {
                                                    _35587 = _3153.sample_compare(_3153Smplr, _26283.xy, _26172);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35582 == 2)
                                                    {
                                                        _35587 = _3164.sample_compare(_3164Smplr, _26283.xy, _26172);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35582 == 3)
                                                        {
                                                            _35587 = _3175.sample_compare(_3175Smplr, _26283.xy, _26172);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35582 == 4)
                                                            {
                                                                _35587 = _3186.sample_compare(_3186Smplr, _26283.xy, _26172);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35587 = _3193.sample_compare(_3193Smplr, _26283.xy, _26172);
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
                                        _26287 = _35566 + _35587;
                                    }
                                    _35604 = _35566 / float(_26213);
                                    break;
                                } while(false);
                                if (_35604 <= 0.0)
                                {
                                    _35731 = _35206;
                                    _35730 = _35203;
                                    break;
                                }
                                bool _25980 = !_25943;
                                bool _25986;
                                if (_25980)
                                {
                                    _25986 = _377._m19 != 0;
                                }
                                else
                                {
                                    _25986 = _25980;
                                }
                                float _35717;
                                if (_25986)
                                {
                                    float _35684;
                                    do
                                    {
                                        float3 _26621 = fast::normalize(float3(dot(_25932, _4830._m4), dot(_25932, _4830._m5), dot(_25932, _4830._m3)));
                                        float2 _26634 = ((_26621.xy / float2(fast::max(_26621.z, 0.100000001490116119384765625))) * _5669) * _5669;
                                        float _26640 = length(_26634) / exp2(_5092.y);
                                        float _26742 = fast::clamp((_26640 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_26742 <= 0.0)
                                        {
                                            _35684 = 1.0;
                                            break;
                                        }
                                        float3 _26749 = float3(_34910, 1.0);
                                        float4 _26751 = _1054.sample(_1054Smplr, _26749.xy, uint(rint(_26749.z)), level(_5092.y));
                                        float _26752 = _26751.w;
                                        float _26653 = 1.0 - _26752;
                                        float _26656 = _26742 * _26653;
                                        float _26673 = fast::clamp(ceil(((_26640 * _26656) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                        float3 _26690 = float3((_26634 * _26656) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _26653) / float3(_26673);
                                        float _35679;
                                        float3 _35682;
                                        _35682 = float3(_34910, _26752);
                                        _35679 = 0.0;
                                        int _35678 = 0;
                                        for (;;)
                                        {
                                            bool _26702 = _35678 < int(_26673);
                                            bool _26708;
                                            if (_26702)
                                            {
                                                _26708 = (_35679 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _26708 = _26702;
                                            }
                                            if (_26708)
                                            {
                                                float3 _26712 = _35682 + _26690;
                                                float3 _26759 = float3(_26712.xy, 1.0);
                                                _35682 = _26712;
                                                _35679 = fast::max(_35679, _1054.sample(_1054Smplr, _26759.xy, uint(rint(_26759.z)), level(_5092.y)).w - _26712.z);
                                                _35678++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35684 = fast::clamp(1.0 - (_35679 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _25993 = _35604 * _35684;
                                    if (_25993 <= 0.0)
                                    {
                                        _35731 = _35206;
                                        _35730 = _35203;
                                        break;
                                    }
                                    _35717 = _25993;
                                }
                                else
                                {
                                    _35717 = _35604;
                                }
                                _35731 = _35206 + ((_26052 * _35546) * _35717);
                                _35730 = _35203 + (((_26052 * _35717) * _34566.xyz) * powr(fast::max(0.0, dot(fast::normalize(_25932 + _5083), _35190)), _35189.w));
                                break;
                            } while(false);
                            _36873 = _35731;
                            _36872 = _35730;
                        }
                        else
                        {
                            _36873 = _35206;
                            _36872 = _35203;
                        }
                    }
                    float3 _35257;
                    do
                    {
                        float4 _26882 = _1497.sample(_1497Smplr, _4830._m7);
                        float3 _26890 = ((_26882.xyz * 2.0) - float3(1.0)) * _377._m15;
                        float _26808 = length(_26890);
                        if (_26808 == 0.0)
                        {
                            _35257 = _35206;
                            break;
                        }
                        float _26834 = _26808 * ((dot(_4830._m3, fast::normalize(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz) * _26890)) < (-0.25)) ? 0.25 : 1.0);
                        if (_26834 == 0.0)
                        {
                            _35257 = _35206;
                            break;
                        }
                        float3 _26850 = (_4830._m0 * 0.0500000007450580596923828125) + float3(float(_377._m11) * 0.0005000000237487256526947021484375);
                        float3 _26905 = floor(_26850);
                        float3 _26908 = _26850 - _26905;
                        float3 _26916 = (_26908 * _26908) * (float3(3.0) - (_26908 * 2.0));
                        float3 _26990 = fract(_26905 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26999 = _26990 + float3(dot(_26990, _26990.yxz + float3(19.1900005340576171875)));
                        float _27001 = _26999.x;
                        float _27003 = _26999.y;
                        float _27006 = _26999.z;
                        float3 _27033 = fract((_26905 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27042 = _27033 + float3(dot(_27033, _27033.yxz + float3(19.1900005340576171875)));
                        float _27044 = _27042.x;
                        float _27046 = _27042.y;
                        float _27049 = _27042.z;
                        float _26930 = _26916.x;
                        float3 _27076 = fract((_26905 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27085 = _27076 + float3(dot(_27076, _27076.yxz + float3(19.1900005340576171875)));
                        float _27087 = _27085.x;
                        float _27089 = _27085.y;
                        float _27092 = _27085.z;
                        float3 _27119 = fract((_26905 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27128 = _27119 + float3(dot(_27119, _27119.yxz + float3(19.1900005340576171875)));
                        float _27130 = _27128.x;
                        float _27132 = _27128.y;
                        float _27135 = _27128.z;
                        float _26948 = _26916.z;
                        float3 _27162 = fract((_26905 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27171 = _27162 + float3(dot(_27162, _27162.yxz + float3(19.1900005340576171875)));
                        float _27173 = _27171.x;
                        float _27175 = _27171.y;
                        float _27178 = _27171.z;
                        float3 _27205 = fract((_26905 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27214 = _27205 + float3(dot(_27205, _27205.yxz + float3(19.1900005340576171875)));
                        float _27216 = _27214.x;
                        float _27218 = _27214.y;
                        float _27221 = _27214.z;
                        float3 _27248 = fract((_26905 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27257 = _27248 + float3(dot(_27248, _27248.yxz + float3(19.1900005340576171875)));
                        float _27259 = _27257.x;
                        float _27261 = _27257.y;
                        float _27264 = _27257.z;
                        float3 _27291 = fract((_26905 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27300 = _27291 + float3(dot(_27291, _27291.yxz + float3(19.1900005340576171875)));
                        float _27302 = _27300.x;
                        float _27304 = _27300.y;
                        float _27307 = _27300.z;
                        float _26985 = mix(mix(mix(dot(_26908, float3(-1.0) + (fract(float3((_27001 + _27003) * _27006, (_27001 + _27006) * _27003, (_27003 + _27006) * _27001)) * 2.0)), dot(_26908 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_27044 + _27046) * _27049, (_27044 + _27049) * _27046, (_27046 + _27049) * _27044)) * 2.0)), _26930), mix(dot(_26908 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_27087 + _27089) * _27092, (_27087 + _27092) * _27089, (_27089 + _27092) * _27087)) * 2.0)), dot(_26908 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_27130 + _27132) * _27135, (_27130 + _27135) * _27132, (_27132 + _27135) * _27130)) * 2.0)), _26930), _26948), mix(mix(dot(_26908 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_27173 + _27175) * _27178, (_27173 + _27178) * _27175, (_27175 + _27178) * _27173)) * 2.0)), dot(_26908 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_27216 + _27218) * _27221, (_27216 + _27221) * _27218, (_27218 + _27221) * _27216)) * 2.0)), _26930), mix(dot(_26908 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_27259 + _27261) * _27264, (_27259 + _27264) * _27261, (_27261 + _27264) * _27259)) * 2.0)), dot(_26908 - float3(1.0), float3(-1.0) + (fract(float3((_27302 + _27304) * _27307, (_27302 + _27307) * _27304, (_27304 + _27307) * _27302)) * 2.0)), _26930), _26948), _26916.y);
                        _35257 = _35206 + fast::max(float3(0.0), ((_24810 + _35206) * _26834) * fast::clamp(powr(1.019999980926513671875 - abs(_26985), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _27357 = (_1078._m7 & 112) != int(0u);
                    bool _27361 = (_1078._m7 & 8) != int(0u);
                    bool _27364 = _1078._m14 != 0;
                    float _27502 = 1.0 - fast::clamp(_24337 * 0.001953125, 0.0, 1.0);
                    float3 _35259;
                    float3 _35260;
                    _35260 = _35257;
                    _35259 = _35203;
                    float3 _36886;
                    float3 _36887;
                    float _37042;
                    float _35407;
                    for (int _35258 = 0; _35258 < _377._m27; _35407 = _37042, _35260 = _36887, _35259 = _36886, _35258++)
                    {
                        float3 _27386 = fast::normalize(_377._m2 * float4(_377._m29[_35258]._m0.xyz, 0.0)).xyz;
                        float _27390 = dot(_27386, _35190);
                        float _35375;
                        if ((_27357 || _27361) || _27364)
                        {
                            _35375 = abs(_27390);
                        }
                        else
                        {
                            _35375 = fast::max(0.0, _27390);
                        }
                        if (_35375 <= 0.0)
                        {
                            _37042 = _35407;
                            _36887 = _35260;
                            _36886 = _35259;
                            continue;
                        }
                        float _35438;
                        if (_377._m29[_35258]._m5 > 0.0)
                        {
                            float _27546 = mix(1.0, _2586.sample(_2586Smplr, (((_4830._m0.xy + (_377._m41.xy * (_377._m41.z - _4830._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_35258]._m5 * fast::clamp(1.0 - ((_4830._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                            if (_27546 <= 0.0)
                            {
                                _37042 = _35407;
                                _36887 = _35260;
                                _36886 = _35259;
                                continue;
                            }
                            _35438 = _27546;
                        }
                        else
                        {
                            _35438 = 1.0;
                        }
                        float _35402;
                        do
                        {
                            if (_377._m29[_35258]._m3 == 0)
                            {
                                _35402 = 1.0;
                                break;
                            }
                            float2 _27598 = float2(1.0) / float2(int3(_2702.get_width(), _2702.get_height(), _2702.get_array_size()).xy);
                            bool _35394;
                            float _35403;
                            int _35378 = 0;
                            for (;;)
                            {
                                if (_35378 < _377._m29[_35258]._m3)
                                {
                                    int _27681 = _35378 / 4;
                                    int _27683 = spvSMod(_35378, 4);
                                    float4 _27699 = _377._m29[_35258]._m7[_35378] * float4(_4830._m0 + (_24756 * _377._m29[_35258]._m2[_27681][_27683]), 1.0);
                                    float _27702 = _27699.x * 0.5;
                                    float _27703 = _27702 + 0.5;
                                    float _27706 = _27699.y * 0.5;
                                    float _27707 = 0.5 - _27706;
                                    float _27709 = _27699.z;
                                    float3 _27710 = float3(_27703, _27707, _27709);
                                    float _27726 = _27598.x * 2.0;
                                    float _27727 = fast::min(fast::min(_27703, _27707), fast::min(0.5 - _27702, _27706 + 0.5)) - _27726;
                                    if ((isunordered(_27727, 0.0) || _27727 < 0.0))
                                    {
                                        _35378++;
                                        continue;
                                    }
                                    float _27775 = float(_377._m29[_35258]._m4 + _35378);
                                    int _35379;
                                    float _35380;
                                    _35380 = 0.0;
                                    _35379 = -1;
                                    float _35401;
                                    for (; _35379 <= 1; _35380 = _35401, _35379++)
                                    {
                                        _35401 = _35380;
                                        for (int _35399 = -1; _35399 <= 1; )
                                        {
                                            float4 _27802 = float4(_27710.xy + (float2(float(_35379), float(_35399)) * _27598), _27775, _27709);
                                            _35401 += _2702.sample_compare(_2702Smplr, _27802.xy, uint(rint(_27802.z)), _27709);
                                            _35399++;
                                            continue;
                                        }
                                    }
                                    float _27816 = _35380 * 0.111111111938953399658203125;
                                    int _27747 = _35378 + 1;
                                    bool _27753 = _377._m29[_35258]._m6 > 0.0;
                                    float _35381;
                                    if ((_27747 == _377._m29[_35258]._m3) && _27753)
                                    {
                                        _35381 = mix(1.0, _27816, fast::clamp(_27727 / _377._m29[_35258]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _35381 = _27816;
                                    }
                                    float _27623 = _27727 * 10.0;
                                    bool _27625 = _27623 < 1.0;
                                    bool _27632;
                                    if (_27625)
                                    {
                                        _27632 = _27747 < _377._m29[_35258]._m3;
                                    }
                                    else
                                    {
                                        _27632 = _27625;
                                    }
                                    float _35391;
                                    if (_27632)
                                    {
                                        float4 _27841 = _377._m29[_35258]._m7[_27747] * float4(_4830._m0 + (_24756 * _377._m29[_35258]._m2[_27747 / 4][spvSMod(_27747, 4)]), 1.0);
                                        float _27844 = _27841.x * 0.5;
                                        float _27845 = _27844 + 0.5;
                                        float _27848 = _27841.y * 0.5;
                                        float _27849 = 0.5 - _27848;
                                        float _27851 = _27841.z;
                                        float3 _27852 = float3(_27845, _27849, _27851);
                                        float _27869 = fast::min(fast::min(_27845, _27849), fast::min(0.5 - _27844, _27848 + 0.5)) - _27726;
                                        float _35392;
                                        if (_27869 >= 0.0)
                                        {
                                            float _27917 = float(_377._m29[_35258]._m4 + _27747);
                                            int _35386;
                                            float _35387;
                                            _35387 = 0.0;
                                            _35386 = -1;
                                            float _35398;
                                            for (; _35386 <= 1; _35387 = _35398, _35386++)
                                            {
                                                _35398 = _35387;
                                                for (int _35396 = -1; _35396 <= 1; )
                                                {
                                                    float4 _27944 = float4(_27852.xy + (float2(float(_35386), float(_35396)) * _27598), _27917, _27851);
                                                    _35398 += _2702.sample_compare(_2702Smplr, _27944.xy, uint(rint(_27944.z)), _27851);
                                                    _35396++;
                                                    continue;
                                                }
                                            }
                                            float _27958 = _35387 * 0.111111111938953399658203125;
                                            float _35388;
                                            if (((_35378 + 2) == _377._m29[_35258]._m3) && _27753)
                                            {
                                                _35388 = mix(1.0, _27958, fast::clamp(_27869 / _377._m29[_35258]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _35388 = _27958;
                                            }
                                            _35392 = mix(_35388, _35381, _27623);
                                        }
                                        else
                                        {
                                            float _35393;
                                            if (_27753)
                                            {
                                                _35393 = mix(1.0, _35381, _27623);
                                            }
                                            else
                                            {
                                                _35393 = _35381;
                                            }
                                            _35392 = _35393;
                                        }
                                        _35391 = _35392;
                                    }
                                    else
                                    {
                                        _35391 = _35381;
                                    }
                                    _35403 = _35391;
                                    _35394 = true;
                                    break;
                                }
                                else
                                {
                                    _35403 = _35407;
                                    _35394 = false;
                                    break;
                                }
                            }
                            if (_35394)
                            {
                                _35402 = _35403;
                                break;
                            }
                            _35402 = 1.0;
                            break;
                        } while(false);
                        float _27432 = _35438 * _35402;
                        if (_27432 <= 0.0)
                        {
                            _37042 = _35402;
                            _36887 = _35260;
                            _36886 = _35259;
                            continue;
                        }
                        bool _27438 = !_27364;
                        bool _27444;
                        if (_27438)
                        {
                            _27444 = _377._m19 != 0;
                        }
                        else
                        {
                            _27444 = _27438;
                        }
                        bool _27450;
                        if (_27444)
                        {
                            _27450 = _5669 != 0.0;
                        }
                        else
                        {
                            _27450 = _27444;
                        }
                        float _35536;
                        if (_27450 && (_27502 > 0.0))
                        {
                            float _35491;
                            do
                            {
                                float3 _27996 = fast::normalize(float3(dot(_27386, _4830._m4), dot(_27386, _4830._m5), dot(_27386, _4830._m3)));
                                float2 _28009 = ((_27996.xy / float2(fast::max(_27996.z, 0.100000001490116119384765625))) * _5669) * _5669;
                                float _28015 = length(_28009) / exp2(_5092.y);
                                float _28117 = fast::clamp((_28015 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_28117 <= 0.0)
                                {
                                    _35491 = 1.0;
                                    break;
                                }
                                float3 _28124 = float3(_34910, 1.0);
                                float4 _28126 = _1054.sample(_1054Smplr, _28124.xy, uint(rint(_28124.z)), level(_5092.y));
                                float _28127 = _28126.w;
                                float _28028 = 1.0 - _28127;
                                float _28031 = _28117 * _28028;
                                float _28048 = fast::clamp(ceil(((_28015 * _28031) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                float3 _28065 = float3((_28009 * _28031) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _28028) / float3(_28048);
                                float _35486;
                                float3 _35489;
                                _35489 = float3(_34910, _28127);
                                _35486 = 0.0;
                                int _35485 = 0;
                                for (;;)
                                {
                                    bool _28077 = _35485 < int(_28048);
                                    bool _28083;
                                    if (_28077)
                                    {
                                        _28083 = (_35486 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _28083 = _28077;
                                    }
                                    if (_28083)
                                    {
                                        float3 _28087 = _35489 + _28065;
                                        float3 _28134 = float3(_28087.xy, 1.0);
                                        _35489 = _28087;
                                        _35486 = fast::max(_35486, _1054.sample(_1054Smplr, _28134.xy, uint(rint(_28134.z)), level(_5092.y)).w - _28087.z);
                                        _35485++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _35491 = fast::clamp(1.0 - (_35486 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _27462 = _27432 * mix(1.0, _35491, _27502);
                            if (_27462 <= 0.0)
                            {
                                _37042 = _35402;
                                _36887 = _35260;
                                _36886 = _35259;
                                continue;
                            }
                            _35536 = _27462;
                        }
                        else
                        {
                            _35536 = _27432;
                        }
                        float3 _28157 = (_377._m29[_35258]._m1.xyz * _377._m29[_35258]._m1.w) * _377._m13;
                        float3 _28170 = powr(fast::max(mix(float3(dot(_28157, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28157, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _37042 = _35402;
                        _36887 = _35260 + ((_28170 * _35375) * _35536);
                        _36886 = _35259 + (((_28170 * _35536) * _34566.xyz) * powr(fast::max(0.0, dot(fast::normalize(_27386 + _5083), _35190)), _35189.w));
                    }
                    _35267 = _35259;
                    _35262 = _35260;
                    _35261 = _24810;
                }
                else
                {
                    _35267 = float3(0.0);
                    _35262 = float3(0.0);
                    _35261 = float3(0.0);
                }
                float3 _35276;
                float3 _35277;
                float3 _35278;
                if (_24339 > 0.0)
                {
                    float3 _24377 = float3(_24339);
                    bool _28222;
                    if (_5022)
                    {
                        _28222 = (_1078._m7 & 120) == 0;
                    }
                    else
                    {
                        _28222 = _5022;
                    }
                    float3 _28225 = fast::normalize(_4830._m1);
                    float3 _35264;
                    _35264 = float3(0.0);
                    float3 _36888;
                    for (int _35263 = 0; _35263 < _377._m27; _35264 = _36888, _35263++)
                    {
                        float _28238 = dot(_377._m29[_35263]._m0.xyz, _28225);
                        float _35353;
                        if (_28222)
                        {
                            _35353 = fast::max(0.0, _28238);
                        }
                        else
                        {
                            _35353 = abs(_28238);
                        }
                        if (_35353 <= 0.0)
                        {
                            _36888 = _35264;
                            continue;
                        }
                        float _35355;
                        if (_377._m29[_35263]._m5 > 0.0)
                        {
                            _35355 = mix(1.0, _2586.sample(_2586Smplr, (((_4830._m0.xy + (_377._m41.xy * (_377._m41.z - _4830._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_35263]._m5 * fast::clamp(1.0 - ((_4830._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _35355 = 1.0;
                        }
                        float _35368;
                        if (_35355 > 0.0)
                        {
                            float _35358;
                            do
                            {
                                int _28354 = _377._m29[_35263]._m3 - 1;
                                if (_28354 < 0)
                                {
                                    _35358 = 1.0;
                                    break;
                                }
                                float4 _28435 = _377._m29[_35263]._m7[_28354] * float4(_4830._m0 + (_28225 * _377._m29[_35263]._m2[_28354 / 4][spvSMod(_28354, 4)]), 1.0);
                                float _28438 = _28435.x * 0.5;
                                float _28439 = _28438 + 0.5;
                                float _28442 = _28435.y * 0.5;
                                float _28443 = 0.5 - _28442;
                                float _28445 = _28435.z;
                                float _28463 = fast::min(fast::min(_28439, _28443), fast::min(0.5 - _28438, _28442 + 0.5)) - ((float2(1.0) / float2(int3(_2702.get_width(), _2702.get_height(), _2702.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_28463, 0.0) || _28463 < 0.0))
                                {
                                    _35358 = 1.0;
                                    break;
                                }
                                float4 _28390 = float4(_28439, _28443, float(_377._m29[_35263]._m4 + _28354), _28445);
                                float _28392 = _2702.sample_compare(_2702Smplr, _28390.xy, uint(rint(_28390.z)), _28445);
                                float _35357;
                                if (_377._m29[_35263]._m6 > 0.0)
                                {
                                    _35357 = mix(1.0, _28392, fast::clamp(_28463 / _377._m29[_35263]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _35357 = _28392;
                                }
                                _35358 = _35357;
                                break;
                            } while(false);
                            _35368 = _35355 * _35358;
                        }
                        else
                        {
                            _35368 = _35355;
                        }
                        float3 _28485 = (_377._m29[_35263]._m1.xyz * _377._m29[_35263]._m1.w) * _377._m13;
                        _36888 = _35264 + ((powr(fast::max(mix(float3(dot(_28485, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28485, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _35353) * _35368);
                    }
                    _35278 = mix(_35261, _4830._m9, _24377);
                    _35277 = mix(_35262, _4830._m10 + _35264, _24377);
                    _35276 = _35267 * (1.0 - _24339);
                }
                else
                {
                    _35278 = _35261;
                    _35277 = _35262;
                    _35276 = _35267;
                }
                float4 _5481 = out.m_4862;
                float3 _28519 = powr(fast::max((powr(fast::max(_5481.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _35278 + _35277, float3(_1078._m19))) + (_35276 * _1078._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_4862.x = _28519.x;
                out.m_4862.y = _28519.y;
                out.m_4862.z = _28519.z;
            }
            if ((_1078._m14 & 262144) == 262144)
            {
                float4 _5506 = out.m_4862;
                float3 _5508 = _5506.xyz + (_34937.xyz * _1078._m20);
                out.m_4862.x = _5508.x;
                out.m_4862.y = _5508.y;
                out.m_4862.z = _5508.z;
            }
            float4 _5516 = out.m_4862;
            float4 _35351;
            do
            {
                float _28647 = _377._m6.w * _377._m34;
                float3 _28721 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz)) * _377._m2[3].xyz;
                float3 _28722 = -_28721;
                float _28674 = _28722.z;
                float _28678 = fast::min(_28674, _4830._m0.z);
                float _28682 = fast::max(_28674, _4830._m0.z);
                float _28685 = _28682 - _28678;
                float _35328;
                if (_28685 > 1.0)
                {
                    _35328 = ((fast::min(_28682, _377._m35) - fast::min(_28678, _377._m35)) + (_377._m37 * (exp((-fast::max(fast::max(_28678, _377._m35) - _377._m35, 0.0)) / _377._m37) - exp((-fast::max(fast::max(_28682, _377._m35) - _377._m35, 0.0)) / _377._m37)))) / _28685;
                }
                else
                {
                    _35328 = exp((-fast::max((0.5 * (_28678 + _28682)) - _377._m35, 0.0)) / _377._m37);
                }
                float _28661 = _28647 * smoothstep(_377._m7.x, fast::max(_377._m7.y, _377._m7.x + 1.0), _5087 * mix(_35328, 1.0, _377._m36));
                float _35333;
                do
                {
                    if (_377._m6.w <= 0.0)
                    {
                        _35333 = 0.0;
                        break;
                    }
                    float _35329;
                    do
                    {
                        if (_377._m28.y <= 0.0)
                        {
                            _35329 = 0.0;
                            break;
                        }
                        _35329 = smoothstep(_377._m28.x, fast::max(_377._m28.y, _377._m28.x + 1.0), distance(_28722, _4830._m0));
                        break;
                    } while(false);
                    float _35332;
                    do
                    {
                        if (_377._m7.w <= 0.0)
                        {
                            _35332 = 0.0;
                            break;
                        }
                        float _35331;
                        _35331 = 0.0;
                        for (int _35330 = 0; _35330 < 16; )
                        {
                            float2 _28889 = mix(_28722.xy, _4830._m0.xy, float2((float(_35330) + 0.5) * 0.0625));
                            float2 _28900 = fast::min(_28889 - _377._m8.xy, _377._m8.zw - _28889);
                            _35331 += (1.0 - smoothstep(0.0, _377._m7.w, fast::min(_28900.x, _28900.y)));
                            _35330++;
                            continue;
                        }
                        _35332 = 1.0 - exp(-(((_35331 * 0.375) * distance(_28722.xy, _4830._m0.xy)) / _377._m7.w));
                        break;
                    } while(false);
                    _35333 = _377._m6.w * fast::max(_35329, _35332);
                    break;
                } while(false);
                float _35340;
                if ((_1078._m14 & 16777216) == 16777216)
                {
                    _35340 = 1.0 - smoothstep(_1078._m24, _1078._m25, _5087);
                }
                else
                {
                    _35340 = 1.0;
                }
                if ((_1078._m14 & 67108864) == 67108864)
                {
                    float3 _28561 = mix(_5516.xyz, _377._m6.xyz, float3(_28661));
                    float4 _34808;
                    _34808.x = _28561.x;
                    _34808.y = _28561.y;
                    _34808.z = _28561.z;
                    float3 _28940 = fast::normalize(_4830._m0 + _28721);
                    float4 _28974 = _949.sample(_949Smplr, float3(-_28940.x, _28940.yz));
                    float _28997 = fast::max(dot(_28940, _377._m31.xyz), 0.0);
                    float _29001 = 1.0 - abs(_28940.z);
                    float _35346;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _35346 = 0.0;
                            break;
                        }
                        float3 _29056 = fast::normalize(_28940);
                        float _29058 = _29056.z;
                        float _35345;
                        if (_29058 > 0.0)
                        {
                            _35345 = fast::clamp((fast::max(_377._m35 - _28674, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_28674, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_29058 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _35345 = 1.0;
                        }
                        _35346 = (_28647 * (1.0 - smoothstep(0.0, _377._m7.z, _29058))) * mix(_35345, 1.0, _377._m36);
                        break;
                    } while(false);
                    _35351 = float4(mix(_34808.xyz, mix((_28974.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_28997 * _28997) * _28997) * _28997) * _29001) * _29001) + (0.5 * powr(_28997, 64.0)))), _377._m6.xyz, float3(fast::max(_35346, _377._m6.w * _377._m30.w))), float3(_35333)), _5516.w * _35340);
                    break;
                }
                float4 _35352;
                if (_1078._m26 < 0.0)
                {
                    float3 _28598 = mix(_5516.xyz, _377._m6.xyz, float3(_28661));
                    float4 _34830 = _5516;
                    _34830.x = _28598.x;
                    _34830.y = _28598.y;
                    _34830.z = _28598.z;
                    float3 _29141 = fast::normalize(_4830._m0 + _28721);
                    float4 _29175 = _949.sample(_949Smplr, float3(-_29141.x, _29141.yz));
                    float _29198 = fast::max(dot(_29141, _377._m31.xyz), 0.0);
                    float _29202 = 1.0 - abs(_29141.z);
                    float _35342;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _35342 = 0.0;
                            break;
                        }
                        float3 _29257 = fast::normalize(_29141);
                        float _29259 = _29257.z;
                        float _35341;
                        if (_29259 > 0.0)
                        {
                            _35341 = fast::clamp((fast::max(_377._m35 - _28674, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_28674, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_29259 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _35341 = 1.0;
                        }
                        _35342 = (_28647 * (1.0 - smoothstep(0.0, _377._m7.z, _29259))) * mix(_35341, 1.0, _377._m36);
                        break;
                    } while(false);
                    float3 _28611 = mix(_34830.xyz, mix((_29175.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_29198 * _29198) * _29198) * _29198) * _29202) * _29202) + (0.5 * powr(_29198, 64.0)))), _377._m6.xyz, float3(fast::max(_35342, _377._m6.w * _377._m30.w))), float3(_35333));
                    float4 _34843 = _34830;
                    _34843.x = _28611.x;
                    _34843.y = _28611.y;
                    _34843.z = _28611.z;
                    _35352 = _34843;
                }
                else
                {
                    _35352 = mix(float4(_1078._m26, _1078._m26, _1078._m26, _1078._m27), _5516, float4(((1.0 - _28661) * (1.0 - _35333)) * _35340));
                }
                _35351 = _35352;
                break;
            } while(false);
            out.m_4862 = _35351;
        }
        if (_377._m26 == 1)
        {
            float3 _36247;
            do
            {
                int3 _29386 = clamp(int3(floor(((_4830._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                int _29413 = (((((_29386.z * int(_377._m5._m3.y)) + _29386.y) * int(_377._m5._m3.x)) + _29386.x) * 2) + 1;
                if (_1423._m0[_29413] < 3)
                {
                    _36247 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1423._m0[_29413] < 6)
                    {
                        _36247 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1423._m0[_29413] < 9)
                        {
                            _36247 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _36247 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_4862.x = _36247.x;
            out.m_4862.y = _36247.y;
            out.m_4862.z = _36247.z;
        }
        break;
    } while(false);
    return out;
}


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

struct _297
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

struct _370
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _375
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

struct _377
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _370 _m5;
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
    _375 _m29[2];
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

struct _1078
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

struct _1392
{
    int _m0[1];
};

struct _1409
{
    int _m0[1];
};

struct _4253
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _4255
{
    int _m0;
    _4253 _m1[1];
};

struct _4285
{
    int _m0;
    _4253 _m1[1];
};

struct _4292
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _36840 = {};
constant float3 _36844 = {};
constant float4 _36854 = {};
constant float4 _39915 = {};

constant spvUnsafeArray<float2, 16> _3658 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_5154 [[color(0)]];
    float m_5300 [[color(1)]];
};

struct main0_in
{
    float3 m_5122_m0 [[user(locn0)]];
    float3 m_5122_m1 [[user(locn1)]];
    float3 m_5122_m2 [[user(locn2)]];
    float3 m_5122_m3 [[user(locn3)]];
    float3 m_5122_m4 [[user(locn4)]];
    float3 m_5122_m5 [[user(locn5)]];
    float2 m_5122_m6 [[user(locn6)]];
    float3 m_5122_m7 [[user(locn7)]];
    float4 m_5122_m8 [[user(locn8)]];
    float3 m_5122_m9 [[user(locn9)]];
    float3 m_5122_m10 [[user(locn10)]];
    float m_5122_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _377& _379 [[buffer(0)]], constant _4292& _4294 [[buffer(1)]], constant _1078& _1080 [[buffer(2)]], const device _4255& _4257 [[buffer(3)]], const device _4285& _4287 [[buffer(4)]], const device _1392& _1394 [[buffer(5)]], const device _1409& _1411 [[buffer(6)]], texture2d_array<float> _1056 [[texture(0)]], depth2d<float> _3393 [[texture(1)]], depth2d<float> _3404 [[texture(2)]], depth2d<float> _3415 [[texture(3)]], depth2d<float> _3426 [[texture(4)]], depth2d<float> _3437 [[texture(5)]], depth2d<float> _3444 [[texture(6)]], texture3d<float> _1468 [[texture(7)]], texture3d<float> _1483 [[texture(8)]], texturecube<float> _951 [[texture(9)]], texture2d<float> _1204 [[texture(10)]], texture2d<float> _1208 [[texture(11)]], texture2d<float> _5119 [[texture(12)]], texture2d_array<float> _5356 [[texture(13)]], depth2d_array<float> _2953 [[texture(14)]], texture2d<float> _2837 [[texture(15)]], sampler _1056Smplr [[sampler(0)]], sampler _3393Smplr [[sampler(1)]], sampler _3404Smplr [[sampler(2)]], sampler _3415Smplr [[sampler(3)]], sampler _3426Smplr [[sampler(4)]], sampler _3437Smplr [[sampler(5)]], sampler _3444Smplr [[sampler(6)]], sampler _1468Smplr [[sampler(7)]], sampler _1483Smplr [[sampler(8)]], sampler _951Smplr [[sampler(9)]], sampler _1204Smplr [[sampler(10)]], sampler _1208Smplr [[sampler(11)]], sampler _5119Smplr [[sampler(12)]], sampler _5356Smplr [[sampler(13)]], sampler _2953Smplr [[sampler(14)]], sampler _2837Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _297 _5122 = {};
    _5122._m0 = in.m_5122_m0;
    _5122._m1 = in.m_5122_m1;
    _5122._m2 = in.m_5122_m2;
    _5122._m3 = in.m_5122_m3;
    _5122._m4 = in.m_5122_m4;
    _5122._m5 = in.m_5122_m5;
    _5122._m6 = in.m_5122_m6;
    _5122._m7 = in.m_5122_m7;
    _5122._m8 = in.m_5122_m8;
    _5122._m9 = in.m_5122_m9;
    _5122._m10 = in.m_5122_m10;
    _5122._m11 = in.m_5122_m11;
    do
    {
        out.m_5300 = gl_FragCoord.z;
        if (_379._m25 != 0)
        {
            out.m_5154 = float4(1.0);
            break;
        }
        bool _5314 = _1080._m13 == 0;
        bool _5322;
        if (_5314)
        {
            _5322 = (_1080._m7 & 24576) != 0;
        }
        else
        {
            _5322 = _5314;
        }
        bool _5329;
        if (_5322)
        {
            _5329 = (_1080._m7 & 112) == 0;
        }
        else
        {
            _5329 = _5322;
        }
        bool _5335;
        if (_5329)
        {
            _5335 = _4294._m2 >= 0;
        }
        else
        {
            _5335 = _5329;
        }
        if (_5335)
        {
            float2 _5346 = gl_FragCoord.xy / float2(_379._m0.zw);
            float2 _39093;
            if (_4294._m3 != 0)
            {
                float2 _33080 = _5346;
                _33080.x = 1.0 - _5346.x;
                _39093 = _33080;
            }
            else
            {
                _39093 = _5346;
            }
            float3 _5364 = float3(_39093, float(_4294._m2));
            out.m_5154 = float4(_5356.sample(_5356Smplr, _5364.xy, uint(rint(_5364.z))).xyz, 1.0);
            break;
        }
        float _5962;
        float3 _5375 = fast::normalize(-_5122._m2);
        float _5379 = length(_5122._m2);
        float2 _5384;
        _5384.x = _1056.calculate_clamped_lod(_1056Smplr, _5122._m6);
        _5384.y = _1056.calculate_unclamped_lod(_1056Smplr, _5122._m6);
        float2 _36892;
        do
        {
            _5962 = _1080._m11;
            if (_5962 == 0.0)
            {
                _36892 = _5122._m6;
                break;
            }
            float _6161 = 1.0 - fast::clamp((_5379 - _379._m17) * 0.001953125, 0.0, 1.0);
            if (_6161 <= 0.0)
            {
                _36892 = _5122._m6;
                break;
            }
            float3 _5994 = fast::normalize(_5375 * float3x3(_5122._m4, _5122._m5, _5122._m3));
            float2 _6007 = ((_5994.xy / float2(fast::max(_5994.z, 0.100000001490116119384765625))) * _5962) * _5962;
            float _6013 = length(_6007) / exp2(_5384.y);
            float _6017 = fast::clamp((_6013 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _6161;
            if (_6017 <= 0.0)
            {
                _36892 = _5122._m6;
                break;
            }
            float _6037 = fast::clamp(ceil(((_6013 * _6017) * 2.0) * _379._m20), 1.0, 64.0 * _379._m20);
            float2 _6047 = (_6007 * _6017) * (float2(1.0) / float2(int3(_1056.get_width(), _1056.get_height(), _1056.get_array_size()).xy));
            float2 _6050 = _6047 / float2(_6037);
            float _6052 = 1.0 / _6037;
            float2 _6062 = _5122._m6 + (_6047 * (1.0 - _1080._m12));
            float3 _6186 = float3(_6062, 1.0);
            float _6179 = 1.0 - _1056.sample(_1056Smplr, _6186.xy, uint(rint(_6186.z)), level(_5384.y)).w;
            float _36878;
            float _36879;
            float _36882;
            float _36884;
            float2 _36888;
            float2 _36890;
            float2 _36890_copy;
            _36890 = _6062;
            _36888 = _6062;
            _36884 = 0.0;
            _36882 = _6179;
            _36879 = _6179;
            _36878 = 0.0;
            for (int _36877 = 0; (_36877 < int(_6037)) && (_36878 < _36879); )
            {
                float2 _6086 = _36890 - _6050;
                float3 _6204 = float3(_6086, 1.0);
                _36890_copy = _36890;
                _36890 = _6086;
                _36888 = _36890_copy;
                _36884 = _36878;
                _36882 = _36879;
                _36879 = 1.0 - _1056.sample(_1056Smplr, _6204.xy, uint(rint(_6204.z)), level(_5384.y)).w;
                _36878 += _6052;
                _36877++;
                continue;
            }
            float _36881;
            float _36883;
            float _36885;
            float _36886;
            float2 _36887;
            float2 _36889;
            _36889 = _36890;
            _36887 = _36888;
            _36886 = _36878;
            _36885 = _36879;
            _36883 = _36884;
            _36881 = _36882;
            for (int _36880 = 0; _36880 < _379._m22; )
            {
                float2 _6107 = _36887 + _36889;
                float2 _6108 = _6107 * 0.5;
                float _6111 = _36883 + _36886;
                float _6112 = _6111 * 0.5;
                float3 _6222 = float3(_6108, 1.0);
                float _6215 = 1.0 - _1056.sample(_1056Smplr, _6222.xy, uint(rint(_6222.z)), level(_5384.y)).w;
                bool _6119 = _6112 < _6215;
                bool2 _39917 = bool2(_6119);
                _36889 = select(_6108, _36889, _39917);
                _36887 = select(_36887, _6108, _39917);
                _36886 = _6119 ? _36886 : _6112;
                _36885 = _6119 ? _36885 : _6215;
                _36883 = _6119 ? _6112 : _36883;
                _36881 = _6119 ? _6215 : _36881;
                _36880++;
                continue;
            }
            float _6135 = _36881 - _36883;
            _36892 = mix(_36887, _36889, float2(fast::clamp(_6135 / fast::max(_6135 - (_36885 - _36886), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5314)
        {
            float3 _6232 = float3(_36892, 0.0);
            float4 _6233 = _1056.sample(_1056Smplr, _6232.xy, uint(rint(_6232.z)));
            float4 _38158;
            if (_379._m26 == 2)
            {
                float3 _38156;
                do
                {
                    int3 _6293 = clamp(int3(floor(((_5122._m0 - _379._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_379._m5._m3.xyz) - int3(1));
                    int _6320 = (((((_6293.z * int(_379._m5._m3.y)) + _6293.y) * int(_379._m5._m3.x)) + _6293.x) * 2) + 1;
                    if (_1394._m0[_6320] < 3)
                    {
                        _38156 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1394._m0[_6320] < 6)
                        {
                            _38156 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1394._m0[_6320] < 9)
                            {
                                _38156 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _38156 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _6242 = _38156 * (0.5 + dot(_6233.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _33086 = _6233;
                _33086.x = _6242.x;
                _33086.y = _6242.y;
                _33086.z = _6242.z;
                _38158 = _33086;
            }
            else
            {
                _38158 = _6233;
            }
            out.m_5154 = _38158;
            out.m_5154 *= _5122._m8;
            float _6339 = _5379 - _379._m17;
            float _6341 = fast::clamp(_6339 * 0.0078125, 0.0, 1.0);
            float3 _38261;
            float3 _38262;
            float3 _38267;
            float4 _38282;
            float3 _38286;
            if (_6341 < 1.0)
            {
                float4 _38189;
                float3 _38190;
                if ((_1080._m13 & 131072) == 131072)
                {
                    _38190 = fast::normalize(_5122._m3);
                    _38189 = float4(_38158.xyz, powr(1.0 + _1080._m10, 4.0));
                }
                else
                {
                    float3 _6473 = float3(_36892, 1.0);
                    float3 _6484 = float3(_1080._m9, _1080._m9, 1.0);
                    float3 _6507 = float3(_36892, 2.0);
                    float4 _6508 = _1056.sample(_1056Smplr, _6507.xy, uint(rint(_6507.z)));
                    float2 _6529;
                    _6529.x = _1056.calculate_clamped_lod(_1056Smplr, _36892);
                    _6529.y = _1056.calculate_unclamped_lod(_1056Smplr, _36892);
                    float _6551 = powr(1.0 + (_1080._m10 * _6508.w), 4.0);
                    _38190 = fast::normalize(float3x3(_5122._m4, _5122._m5, _5122._m3) * (((_1056.sample(_1056Smplr, _6473.xy, uint(rint(_6473.z))).xyz * 2.0) - float3(1.0)) * _6484));
                    _38189 = float4(_6508.xyz, _6551 * fast::min(1.0 / (1.0 + (_6551 * ((1.0 / fast::clamp(length(((_1056.sample(_1056Smplr, _6473.xy, uint(rint(_6473.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _6484), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6551 * ((1.0 / fast::clamp(length(((_1056.sample(_1056Smplr, _6473.xy, uint(rint(_6473.z)), level(fast::max(1.0, _6529.x))).xyz * 2.0) - float3(1.0)) * _6484), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6607 = powr(fast::max(_38189.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _6460 = _6607.x;
                float4 _33093 = _38189;
                _33093.x = _6460;
                float _6462 = _6607.y;
                _33093.y = _6462;
                float _6464 = _6607.z;
                _33093.z = _6464;
                float _6615 = fract(sin(dot(_5122._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6353 = sin(_6615);
                float _6355 = cos(_6615);
                float3 _6730 = fast::normalize(_5122._m1);
                float _6751 = 0.5 * _6730.z;
                float4 _6789 = _1483.sample(_1483Smplr, _5122._m7);
                float4 _6796 = _1483.sample(_1483Smplr, _5122._m7);
                float _6761 = fast::max(0.25, _6789.y) * (1.0 - (_6796.x * _379._m16));
                float3 _38192;
                _38192 = float3(0.0);
                for (int _38191 = 0; _38191 < _379._m27; )
                {
                    float3 _6849 = (_379._m29[_38191]._m1.xyz * _379._m29[_38191]._m1.w) * _379._m13;
                    _38192 += (powr(fast::max(mix(float3(dot(_6849, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6849, float3(_379._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_379._m29[_38191]._m0.z, 0.0));
                    _38191++;
                    continue;
                }
                float3 _6784 = (powr(fast::max((powr(float3(2.0) + _951.sample(_951Smplr, _6730, level(6.0)).xyz, float3(2.0)) * float3(_379._m12)) * _6761, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6751)) + (((_38192 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6761), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6751));
                float3 _38204;
                float3 _38207;
                if (_379._m23 == 0)
                {
                    int3 _6890 = clamp(int3(floor(((_5122._m0 - _379._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_379._m5._m3.xyz) - int3(1));
                    int _6911 = ((((_6890.z * int(_379._m5._m3.y)) + _6890.y) * int(_379._m5._m3.x)) + _6890.x) * 2;
                    int _6917 = _6911 + 1;
                    float3 _38205;
                    float3 _38208;
                    _38208 = float3(0.0);
                    _38205 = float3(0.0);
                    float3 _39061;
                    float3 _39062;
                    for (int _38193 = 0; _38193 < _1394._m0[_6917]; _38208 = _39062, _38205 = _39061, _38193++)
                    {
                        int _6660 = _1394._m0[_6911] + _38193;
                        do
                        {
                            float3 _6958 = _4257._m1[_1411._m0[_6660]]._m0.xyz - _5122._m0;
                            float _6967 = fast::clamp(1.0 - (length(_6958) / _4257._m1[_1411._m0[_6660]]._m0.w), 0.0, 1.0);
                            if (_6967 <= 0.0)
                            {
                                _39062 = _38208;
                                _39061 = _38205;
                                break;
                            }
                            float3 _6981 = fast::normalize(_379._m2 * float4(_6958, 0.0)).xyz;
                            bool _6992 = _1080._m13 != 0;
                            float _6996 = dot(_6981, _38190);
                            float _38877;
                            if ((((_1080._m7 & 112) != int(0u)) || ((_1080._m7 & 8) != int(0u))) || _6992)
                            {
                                _38877 = abs(_6996);
                            }
                            else
                            {
                                _38877 = fast::max(0.0, _6996);
                            }
                            if ((_6967 * _38877) <= 0.0)
                            {
                                _39062 = _38208;
                                _39061 = _38205;
                                break;
                            }
                            float3 _7089 = (_4257._m1[_1411._m0[_6660]]._m1.xyz * _4257._m1[_1411._m0[_6660]]._m1.w) * _379._m13;
                            float3 _7102 = powr(fast::max(mix(float3(dot(_7089, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7089, float3(_379._m14)) * _6967, float3(0.0)), float3(2.2000000476837158203125));
                            float _38935;
                            do
                            {
                                if (_4257._m1[_1411._m0[_6660]]._m2.x < 0.0)
                                {
                                    _38935 = 1.0;
                                    break;
                                }
                                float2 _7165 = float2(int2(_3393.get_width(), _3393.get_height()));
                                float2 _7172 = _4257._m1[_1411._m0[_6660]]._m2 / _7165;
                                float3 _7182 = _5122._m0 - _4257._m1[_1411._m0[_6660]]._m0.xyz;
                                float _7194 = ((_4257._m1[_1411._m0[_6660]]._m0.w * 3.0) * (length(_7182) / _4257._m1[_1411._m0[_6660]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7216 = (_5122._m0 + ((_5122._m1 * _7194) * (1.0 - fast::max(dot(_5122._m1, fast::normalize(-_7182)), 0.0)))) - _4257._m1[_1411._m0[_6660]]._m0.xyz;
                                float _7222 = length(_7216) / _4257._m1[_1411._m0[_6660]]._m0.w;
                                float3 _7353 = abs(_7216);
                                float _7355 = _7353.x;
                                float _7357 = _7353.y;
                                bool _7358 = _7355 >= _7357;
                                bool _7366;
                                if (_7358)
                                {
                                    _7366 = _7355 >= _7353.z;
                                }
                                else
                                {
                                    _7366 = _7358;
                                }
                                int _38880;
                                if (_7366)
                                {
                                    _38880 = (_7216.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7392 = _7357 >= _7355;
                                    bool _7400;
                                    if (_7392)
                                    {
                                        _7400 = _7357 >= _7353.z;
                                    }
                                    else
                                    {
                                        _7400 = _7392;
                                    }
                                    int _38882;
                                    if (_7400)
                                    {
                                        _38882 = (_7216.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _38882 = (_7216.z > 0.0) ? 4 : 5;
                                    }
                                    _38880 = _38882;
                                }
                                float3 _38885;
                                float3 _38890;
                                if (_38880 == 0)
                                {
                                    _38890 = float3(0.0, -1.0, 0.0);
                                    _38885 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _38886;
                                    float3 _38891;
                                    if (_38880 == 1)
                                    {
                                        _38891 = float3(0.0, -1.0, 0.0);
                                        _38886 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _38887;
                                        float3 _38892;
                                        if (_38880 == 2)
                                        {
                                            _38892 = float3(0.0, 0.0, 1.0);
                                            _38887 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7464 = _38880 == 3;
                                            float3 _38888;
                                            if (_7464)
                                            {
                                                _38888 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _38888 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38880 == 4));
                                            }
                                            _38892 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7464));
                                            _38887 = _38888;
                                        }
                                        _38891 = _38892;
                                        _38886 = _38887;
                                    }
                                    _38890 = _38891;
                                    _38885 = _38886;
                                }
                                float2 _7234 = float2(0.5) / _7165;
                                float2 _7237 = _7172 + _7234;
                                float2 _7243 = (_7172 + float2(0.03125)) - _7234;
                                float _7250 = _6967 * fast::clamp(1.0 - (_5379 * 0.00048828125), 0.0, 1.0);
                                int _38895;
                                if (_7250 > 0.300000011920928955078125)
                                {
                                    _38895 = 1;
                                }
                                else
                                {
                                    _38895 = (_7250 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7263 = max(1, (_379._m18 / _38895));
                                float _38897;
                                _38897 = 0.0;
                                float _7337;
                                for (int _38896 = 0; _38896 < _7263; _38897 = _7337, _38896++)
                                {
                                    float3 _7309 = _7216 + (((_38885 * ((_6355 * _3658[_38896].x) - (_6353 * _3658[_38896].y))) - (_38890 * ((_6353 * _3658[_38896].x) + (_6355 * _3658[_38896].y)))) * _7194);
                                    float3 _7481 = abs(_7309);
                                    float _7483 = _7481.x;
                                    float _7485 = _7481.y;
                                    bool _7486 = _7483 >= _7485;
                                    bool _7494;
                                    if (_7486)
                                    {
                                        _7494 = _7483 >= _7481.z;
                                    }
                                    else
                                    {
                                        _7494 = _7486;
                                    }
                                    float _38898;
                                    float _38903;
                                    float _38908;
                                    int _38913;
                                    if (_7494)
                                    {
                                        bool _7500 = _7309.x > 0.0;
                                        float _38899;
                                        if (_7500)
                                        {
                                            _38899 = -_7309.z;
                                        }
                                        else
                                        {
                                            _38899 = _7309.z;
                                        }
                                        _38913 = _7500 ? 0 : 1;
                                        _38908 = _7483;
                                        _38903 = -_7309.y;
                                        _38898 = _38899;
                                    }
                                    else
                                    {
                                        bool _7520 = _7485 >= _7483;
                                        bool _7528;
                                        if (_7520)
                                        {
                                            _7528 = _7485 >= _7481.z;
                                        }
                                        else
                                        {
                                            _7528 = _7520;
                                        }
                                        float _38900;
                                        float _38905;
                                        float _38910;
                                        int _38915;
                                        if (_7528)
                                        {
                                            bool _7534 = _7309.y > 0.0;
                                            float _38906;
                                            if (_7534)
                                            {
                                                _38906 = _7309.z;
                                            }
                                            else
                                            {
                                                _38906 = -_7309.z;
                                            }
                                            _38915 = _7534 ? 2 : 3;
                                            _38910 = _7485;
                                            _38905 = _38906;
                                            _38900 = _7309.x;
                                        }
                                        else
                                        {
                                            bool _7552 = _7309.z > 0.0;
                                            float _38902;
                                            if (_7552)
                                            {
                                                _38902 = _7309.x;
                                            }
                                            else
                                            {
                                                _38902 = -_7309.x;
                                            }
                                            _38915 = _7552 ? 4 : 5;
                                            _38910 = _7481.z;
                                            _38905 = -_7309.y;
                                            _38900 = _38902;
                                        }
                                        _38913 = _38915;
                                        _38908 = _38910;
                                        _38903 = _38905;
                                        _38898 = _38900;
                                    }
                                    float2 _7577 = (float2(_38898, _38903) / float2(2.0 * _38908)) + float2(0.5);
                                    _7577.y = 1.0 - _7577.y;
                                    float3 _7333 = float3(fast::clamp(_7172 + (_7577 * float2(0.03125)), _7237, _7243), _7222);
                                    float _38918;
                                    do
                                    {
                                        if (_38913 == 0)
                                        {
                                            _38918 = _3393.sample_compare(_3393Smplr, _7333.xy, _7222);
                                            break;
                                        }
                                        else
                                        {
                                            if (_38913 == 1)
                                            {
                                                _38918 = _3404.sample_compare(_3404Smplr, _7333.xy, _7222);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38913 == 2)
                                                {
                                                    _38918 = _3415.sample_compare(_3415Smplr, _7333.xy, _7222);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38913 == 3)
                                                    {
                                                        _38918 = _3426.sample_compare(_3426Smplr, _7333.xy, _7222);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38913 == 4)
                                                        {
                                                            _38918 = _3437.sample_compare(_3437Smplr, _7333.xy, _7222);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _38918 = _3444.sample_compare(_3444Smplr, _7333.xy, _7222);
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
                                    _7337 = _38897 + _38918;
                                }
                                _38935 = _38897 / float(_7263);
                                break;
                            } while(false);
                            if (_38935 <= 0.0)
                            {
                                _39062 = _38208;
                                _39061 = _38205;
                                break;
                            }
                            bool _7029 = !_6992;
                            bool _7035;
                            if (_7029)
                            {
                                _7035 = _379._m19 != 0;
                            }
                            else
                            {
                                _7035 = _7029;
                            }
                            float _39048;
                            if (_7035)
                            {
                                float _39015;
                                do
                                {
                                    float3 _7671 = fast::normalize(float3(dot(_6981, _5122._m4), dot(_6981, _5122._m5), dot(_6981, _5122._m3)));
                                    float2 _7684 = ((_7671.xy / float2(fast::max(_7671.z, 0.100000001490116119384765625))) * _5962) * _5962;
                                    float _7690 = length(_7684) / exp2(_5384.y);
                                    float _7792 = fast::clamp((_7690 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7792 <= 0.0)
                                    {
                                        _39015 = 1.0;
                                        break;
                                    }
                                    float3 _7799 = float3(_36892, 1.0);
                                    float4 _7801 = _1056.sample(_1056Smplr, _7799.xy, uint(rint(_7799.z)), level(_5384.y));
                                    float _7802 = _7801.w;
                                    float _7703 = 1.0 - _7802;
                                    float _7706 = _7792 * _7703;
                                    float _7723 = fast::clamp(ceil(((_7690 * _7706) * 2.0) * _379._m21), 1.0, 16.0 * _379._m21);
                                    float3 _7740 = float3((_7684 * _7706) * (float2(1.0) / float2(int3(_1056.get_width(), _1056.get_height(), _1056.get_array_size()).xy)), _7703) / float3(_7723);
                                    float _39010;
                                    float3 _39013;
                                    _39013 = float3(_36892, _7802);
                                    _39010 = 0.0;
                                    int _39009 = 0;
                                    for (;;)
                                    {
                                        bool _7752 = _39009 < int(_7723);
                                        bool _7758;
                                        if (_7752)
                                        {
                                            _7758 = (_39010 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7758 = _7752;
                                        }
                                        if (_7758)
                                        {
                                            float3 _7762 = _39013 + _7740;
                                            float3 _7809 = float3(_7762.xy, 1.0);
                                            _39013 = _7762;
                                            _39010 = fast::max(_39010, _1056.sample(_1056Smplr, _7809.xy, uint(rint(_7809.z)), level(_5384.y)).w - _7762.z);
                                            _39009++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _39015 = fast::clamp(1.0 - (_39010 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7042 = _38935 * _39015;
                                if (_7042 <= 0.0)
                                {
                                    _39062 = _38208;
                                    _39061 = _38205;
                                    break;
                                }
                                _39048 = _7042;
                            }
                            else
                            {
                                _39048 = _38935;
                            }
                            float3 _7827 = fast::normalize(_6981 + _5375);
                            float _7838 = 1.0 - fast::clamp(dot(_7827, _5375), 0.0, 1.0);
                            float _7841 = _7838 * _7838;
                            _39062 = _38208 + ((_7102 * _38877) * _39048);
                            _39061 = _38205 + (((_7102 * _39048) * (_33093.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6460, fast::max(_6462, _6464)), 0.0, 1.0)) - _33093.xyz) * ((_7841 * _7841) * _7838)))) * ((((_38189.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_7827, _38190)), _38189.w)) * _38877));
                            break;
                        } while(false);
                    }
                    _38207 = _38208;
                    _38204 = _38205;
                }
                else
                {
                    _38207 = float3(0.0);
                    _38204 = float3(0.0);
                }
                float3 _38203;
                float3 _38206;
                _38206 = _38207;
                _38203 = _38204;
                spvUnsafeArray<uint4, 4> _6628;
                float3 _39282;
                float3 _39283;
                for (int _38194 = 0; _38194 < _4287._m0; _38206 = _39283, _38203 = _39282, _38194++)
                {
                    _6628[0] = _4294._m1[0u];
                    _6628[1] = _4294._m1[1u];
                    _6628[2] = _4294._m1[2u];
                    _6628[3] = _4294._m1[3u];
                    if ((_6628[_38194 >> 7][(_38194 >> 5) & 3] & (1u << uint(_38194 & 31))) != 0u)
                    {
                        float3 _38844;
                        float3 _38845;
                        do
                        {
                            float3 _7929 = _4287._m1[_38194]._m0.xyz - _5122._m0;
                            float _7938 = fast::clamp(1.0 - (length(_7929) / _4287._m1[_38194]._m0.w), 0.0, 1.0);
                            if (_7938 <= 0.0)
                            {
                                _38845 = _38206;
                                _38844 = _38203;
                                break;
                            }
                            float3 _7952 = fast::normalize(_379._m2 * float4(_7929, 0.0)).xyz;
                            bool _7963 = _1080._m13 != 0;
                            float _7967 = dot(_7952, _38190);
                            float _38660;
                            if ((((_1080._m7 & 112) != int(0u)) || ((_1080._m7 & 8) != int(0u))) || _7963)
                            {
                                _38660 = abs(_7967);
                            }
                            else
                            {
                                _38660 = fast::max(0.0, _7967);
                            }
                            if ((_7938 * _38660) <= 0.0)
                            {
                                _38845 = _38206;
                                _38844 = _38203;
                                break;
                            }
                            float3 _8060 = (_4287._m1[_38194]._m1.xyz * _4287._m1[_38194]._m1.w) * _379._m13;
                            float3 _8073 = powr(fast::max(mix(float3(dot(_8060, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8060, float3(_379._m14)) * _7938, float3(0.0)), float3(2.2000000476837158203125));
                            float _38718;
                            do
                            {
                                if (_4287._m1[_38194]._m2.x < 0.0)
                                {
                                    _38718 = 1.0;
                                    break;
                                }
                                float2 _8136 = float2(int2(_3393.get_width(), _3393.get_height()));
                                float2 _8143 = _4287._m1[_38194]._m2 / _8136;
                                float3 _8153 = _5122._m0 - _4287._m1[_38194]._m0.xyz;
                                float _8165 = ((_4287._m1[_38194]._m0.w * 3.0) * (length(_8153) / _4287._m1[_38194]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _8187 = (_5122._m0 + ((_5122._m1 * _8165) * (1.0 - fast::max(dot(_5122._m1, fast::normalize(-_8153)), 0.0)))) - _4287._m1[_38194]._m0.xyz;
                                float _8193 = length(_8187) / _4287._m1[_38194]._m0.w;
                                float3 _8324 = abs(_8187);
                                float _8326 = _8324.x;
                                float _8328 = _8324.y;
                                bool _8329 = _8326 >= _8328;
                                bool _8337;
                                if (_8329)
                                {
                                    _8337 = _8326 >= _8324.z;
                                }
                                else
                                {
                                    _8337 = _8329;
                                }
                                int _38663;
                                if (_8337)
                                {
                                    _38663 = (_8187.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8363 = _8328 >= _8326;
                                    bool _8371;
                                    if (_8363)
                                    {
                                        _8371 = _8328 >= _8324.z;
                                    }
                                    else
                                    {
                                        _8371 = _8363;
                                    }
                                    int _38665;
                                    if (_8371)
                                    {
                                        _38665 = (_8187.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _38665 = (_8187.z > 0.0) ? 4 : 5;
                                    }
                                    _38663 = _38665;
                                }
                                float3 _38668;
                                float3 _38673;
                                if (_38663 == 0)
                                {
                                    _38673 = float3(0.0, -1.0, 0.0);
                                    _38668 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _38669;
                                    float3 _38674;
                                    if (_38663 == 1)
                                    {
                                        _38674 = float3(0.0, -1.0, 0.0);
                                        _38669 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _38670;
                                        float3 _38675;
                                        if (_38663 == 2)
                                        {
                                            _38675 = float3(0.0, 0.0, 1.0);
                                            _38670 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8435 = _38663 == 3;
                                            float3 _38671;
                                            if (_8435)
                                            {
                                                _38671 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _38671 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38663 == 4));
                                            }
                                            _38675 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8435));
                                            _38670 = _38671;
                                        }
                                        _38674 = _38675;
                                        _38669 = _38670;
                                    }
                                    _38673 = _38674;
                                    _38668 = _38669;
                                }
                                float2 _8205 = float2(0.5) / _8136;
                                float2 _8208 = _8143 + _8205;
                                float2 _8214 = (_8143 + float2(0.03125)) - _8205;
                                float _8221 = _7938 * fast::clamp(1.0 - (_5379 * 0.00048828125), 0.0, 1.0);
                                int _38678;
                                if (_8221 > 0.300000011920928955078125)
                                {
                                    _38678 = 1;
                                }
                                else
                                {
                                    _38678 = (_8221 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _8234 = max(1, (_379._m18 / _38678));
                                float _38680;
                                _38680 = 0.0;
                                float _8308;
                                for (int _38679 = 0; _38679 < _8234; _38680 = _8308, _38679++)
                                {
                                    float3 _8280 = _8187 + (((_38668 * ((_6355 * _3658[_38679].x) - (_6353 * _3658[_38679].y))) - (_38673 * ((_6353 * _3658[_38679].x) + (_6355 * _3658[_38679].y)))) * _8165);
                                    float3 _8452 = abs(_8280);
                                    float _8454 = _8452.x;
                                    float _8456 = _8452.y;
                                    bool _8457 = _8454 >= _8456;
                                    bool _8465;
                                    if (_8457)
                                    {
                                        _8465 = _8454 >= _8452.z;
                                    }
                                    else
                                    {
                                        _8465 = _8457;
                                    }
                                    float _38681;
                                    float _38686;
                                    float _38691;
                                    int _38696;
                                    if (_8465)
                                    {
                                        bool _8471 = _8280.x > 0.0;
                                        float _38682;
                                        if (_8471)
                                        {
                                            _38682 = -_8280.z;
                                        }
                                        else
                                        {
                                            _38682 = _8280.z;
                                        }
                                        _38696 = _8471 ? 0 : 1;
                                        _38691 = _8454;
                                        _38686 = -_8280.y;
                                        _38681 = _38682;
                                    }
                                    else
                                    {
                                        bool _8491 = _8456 >= _8454;
                                        bool _8499;
                                        if (_8491)
                                        {
                                            _8499 = _8456 >= _8452.z;
                                        }
                                        else
                                        {
                                            _8499 = _8491;
                                        }
                                        float _38683;
                                        float _38688;
                                        float _38693;
                                        int _38698;
                                        if (_8499)
                                        {
                                            bool _8505 = _8280.y > 0.0;
                                            float _38689;
                                            if (_8505)
                                            {
                                                _38689 = _8280.z;
                                            }
                                            else
                                            {
                                                _38689 = -_8280.z;
                                            }
                                            _38698 = _8505 ? 2 : 3;
                                            _38693 = _8456;
                                            _38688 = _38689;
                                            _38683 = _8280.x;
                                        }
                                        else
                                        {
                                            bool _8523 = _8280.z > 0.0;
                                            float _38685;
                                            if (_8523)
                                            {
                                                _38685 = _8280.x;
                                            }
                                            else
                                            {
                                                _38685 = -_8280.x;
                                            }
                                            _38698 = _8523 ? 4 : 5;
                                            _38693 = _8452.z;
                                            _38688 = -_8280.y;
                                            _38683 = _38685;
                                        }
                                        _38696 = _38698;
                                        _38691 = _38693;
                                        _38686 = _38688;
                                        _38681 = _38683;
                                    }
                                    float2 _8548 = (float2(_38681, _38686) / float2(2.0 * _38691)) + float2(0.5);
                                    _8548.y = 1.0 - _8548.y;
                                    float3 _8304 = float3(fast::clamp(_8143 + (_8548 * float2(0.03125)), _8208, _8214), _8193);
                                    float _38701;
                                    do
                                    {
                                        if (_38696 == 0)
                                        {
                                            _38701 = _3393.sample_compare(_3393Smplr, _8304.xy, _8193);
                                            break;
                                        }
                                        else
                                        {
                                            if (_38696 == 1)
                                            {
                                                _38701 = _3404.sample_compare(_3404Smplr, _8304.xy, _8193);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38696 == 2)
                                                {
                                                    _38701 = _3415.sample_compare(_3415Smplr, _8304.xy, _8193);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38696 == 3)
                                                    {
                                                        _38701 = _3426.sample_compare(_3426Smplr, _8304.xy, _8193);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38696 == 4)
                                                        {
                                                            _38701 = _3437.sample_compare(_3437Smplr, _8304.xy, _8193);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _38701 = _3444.sample_compare(_3444Smplr, _8304.xy, _8193);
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
                                    _8308 = _38680 + _38701;
                                }
                                _38718 = _38680 / float(_8234);
                                break;
                            } while(false);
                            if (_38718 <= 0.0)
                            {
                                _38845 = _38206;
                                _38844 = _38203;
                                break;
                            }
                            bool _8000 = !_7963;
                            bool _8006;
                            if (_8000)
                            {
                                _8006 = _379._m19 != 0;
                            }
                            else
                            {
                                _8006 = _8000;
                            }
                            float _38831;
                            if (_8006)
                            {
                                float _38798;
                                do
                                {
                                    float3 _8642 = fast::normalize(float3(dot(_7952, _5122._m4), dot(_7952, _5122._m5), dot(_7952, _5122._m3)));
                                    float2 _8655 = ((_8642.xy / float2(fast::max(_8642.z, 0.100000001490116119384765625))) * _5962) * _5962;
                                    float _8661 = length(_8655) / exp2(_5384.y);
                                    float _8763 = fast::clamp((_8661 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8763 <= 0.0)
                                    {
                                        _38798 = 1.0;
                                        break;
                                    }
                                    float3 _8770 = float3(_36892, 1.0);
                                    float4 _8772 = _1056.sample(_1056Smplr, _8770.xy, uint(rint(_8770.z)), level(_5384.y));
                                    float _8773 = _8772.w;
                                    float _8674 = 1.0 - _8773;
                                    float _8677 = _8763 * _8674;
                                    float _8694 = fast::clamp(ceil(((_8661 * _8677) * 2.0) * _379._m21), 1.0, 16.0 * _379._m21);
                                    float3 _8711 = float3((_8655 * _8677) * (float2(1.0) / float2(int3(_1056.get_width(), _1056.get_height(), _1056.get_array_size()).xy)), _8674) / float3(_8694);
                                    float _38793;
                                    float3 _38796;
                                    _38796 = float3(_36892, _8773);
                                    _38793 = 0.0;
                                    int _38792 = 0;
                                    for (;;)
                                    {
                                        bool _8723 = _38792 < int(_8694);
                                        bool _8729;
                                        if (_8723)
                                        {
                                            _8729 = (_38793 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8729 = _8723;
                                        }
                                        if (_8729)
                                        {
                                            float3 _8733 = _38796 + _8711;
                                            float3 _8780 = float3(_8733.xy, 1.0);
                                            _38796 = _8733;
                                            _38793 = fast::max(_38793, _1056.sample(_1056Smplr, _8780.xy, uint(rint(_8780.z)), level(_5384.y)).w - _8733.z);
                                            _38792++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _38798 = fast::clamp(1.0 - (_38793 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _8013 = _38718 * _38798;
                                if (_8013 <= 0.0)
                                {
                                    _38845 = _38206;
                                    _38844 = _38203;
                                    break;
                                }
                                _38831 = _8013;
                            }
                            else
                            {
                                _38831 = _38718;
                            }
                            float3 _8798 = fast::normalize(_7952 + _5375);
                            float _8809 = 1.0 - fast::clamp(dot(_8798, _5375), 0.0, 1.0);
                            float _8812 = _8809 * _8809;
                            _38845 = _38206 + ((_8073 * _38660) * _38831);
                            _38844 = _38203 + (((_8073 * _38831) * (_33093.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6460, fast::max(_6462, _6464)), 0.0, 1.0)) - _33093.xyz) * ((_8812 * _8812) * _8809)))) * ((((_38189.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_8798, _38190)), _38189.w)) * _38660));
                            break;
                        } while(false);
                        _39283 = _38845;
                        _39282 = _38844;
                    }
                    else
                    {
                        _39283 = _38206;
                        _39282 = _38203;
                    }
                }
                float3 _38257;
                do
                {
                    float4 _8946 = _1468.sample(_1468Smplr, _5122._m7);
                    float3 _8954 = ((_8946.xyz * 2.0) - float3(1.0)) * _379._m15;
                    float _8872 = length(_8954);
                    if (_8872 == 0.0)
                    {
                        _38257 = _38206;
                        break;
                    }
                    float _8898 = _8872 * ((dot(_5122._m3, fast::normalize(float3x3(_379._m2[0].xyz, _379._m2[1].xyz, _379._m2[2].xyz) * _8954)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8898 == 0.0)
                    {
                        _38257 = _38206;
                        break;
                    }
                    float3 _8914 = (_5122._m0 * 0.0500000007450580596923828125) + float3(float(_379._m11) * 0.0005000000237487256526947021484375);
                    float3 _8969 = floor(_8914);
                    float3 _8972 = _8914 - _8969;
                    float3 _8980 = (_8972 * _8972) * (float3(3.0) - (_8972 * 2.0));
                    float3 _9054 = fract(_8969 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9063 = _9054 + float3(dot(_9054, _9054.yxz + float3(19.1900005340576171875)));
                    float _9065 = _9063.x;
                    float _9067 = _9063.y;
                    float _9070 = _9063.z;
                    float3 _9097 = fract((_8969 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9106 = _9097 + float3(dot(_9097, _9097.yxz + float3(19.1900005340576171875)));
                    float _9108 = _9106.x;
                    float _9110 = _9106.y;
                    float _9113 = _9106.z;
                    float _8994 = _8980.x;
                    float3 _9140 = fract((_8969 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9149 = _9140 + float3(dot(_9140, _9140.yxz + float3(19.1900005340576171875)));
                    float _9151 = _9149.x;
                    float _9153 = _9149.y;
                    float _9156 = _9149.z;
                    float3 _9183 = fract((_8969 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9192 = _9183 + float3(dot(_9183, _9183.yxz + float3(19.1900005340576171875)));
                    float _9194 = _9192.x;
                    float _9196 = _9192.y;
                    float _9199 = _9192.z;
                    float _9012 = _8980.z;
                    float3 _9226 = fract((_8969 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9235 = _9226 + float3(dot(_9226, _9226.yxz + float3(19.1900005340576171875)));
                    float _9237 = _9235.x;
                    float _9239 = _9235.y;
                    float _9242 = _9235.z;
                    float3 _9269 = fract((_8969 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9278 = _9269 + float3(dot(_9269, _9269.yxz + float3(19.1900005340576171875)));
                    float _9280 = _9278.x;
                    float _9282 = _9278.y;
                    float _9285 = _9278.z;
                    float3 _9312 = fract((_8969 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9321 = _9312 + float3(dot(_9312, _9312.yxz + float3(19.1900005340576171875)));
                    float _9323 = _9321.x;
                    float _9325 = _9321.y;
                    float _9328 = _9321.z;
                    float3 _9355 = fract((_8969 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9364 = _9355 + float3(dot(_9355, _9355.yxz + float3(19.1900005340576171875)));
                    float _9366 = _9364.x;
                    float _9368 = _9364.y;
                    float _9371 = _9364.z;
                    float _9049 = mix(mix(mix(dot(_8972, float3(-1.0) + (fract(float3((_9065 + _9067) * _9070, (_9065 + _9070) * _9067, (_9067 + _9070) * _9065)) * 2.0)), dot(_8972 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_9108 + _9110) * _9113, (_9108 + _9113) * _9110, (_9110 + _9113) * _9108)) * 2.0)), _8994), mix(dot(_8972 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9151 + _9153) * _9156, (_9151 + _9156) * _9153, (_9153 + _9156) * _9151)) * 2.0)), dot(_8972 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9194 + _9196) * _9199, (_9194 + _9199) * _9196, (_9196 + _9199) * _9194)) * 2.0)), _8994), _9012), mix(mix(dot(_8972 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9237 + _9239) * _9242, (_9237 + _9242) * _9239, (_9239 + _9242) * _9237)) * 2.0)), dot(_8972 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9280 + _9282) * _9285, (_9280 + _9285) * _9282, (_9282 + _9285) * _9280)) * 2.0)), _8994), mix(dot(_8972 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_9323 + _9325) * _9328, (_9323 + _9328) * _9325, (_9325 + _9328) * _9323)) * 2.0)), dot(_8972 - float3(1.0), float3(-1.0) + (fract(float3((_9366 + _9368) * _9371, (_9366 + _9371) * _9368, (_9368 + _9371) * _9366)) * 2.0)), _8994), _9012), _8980.y);
                    _38257 = _38206 + fast::max(float3(0.0), ((_6784 + _38206) * _8898) * fast::clamp(powr(1.019999980926513671875 - abs(_9049), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9422 = (_1080._m7 & 112) != int(0u);
                bool _9426 = (_1080._m7 & 8) != int(0u);
                bool _9429 = _1080._m13 != 0;
                float _9568 = 1.0 - fast::clamp(_6339 * 0.001953125, 0.0, 1.0);
                float3 _38259;
                float3 _38260;
                _38260 = _38257;
                _38259 = _38203;
                float3 _39296;
                float3 _39297;
                float _39460;
                float _38535;
                for (int _38258 = 0; _38258 < _379._m27; _38535 = _39460, _38260 = _39297, _38259 = _39296, _38258++)
                {
                    float3 _9451 = fast::normalize(_379._m2 * float4(_379._m29[_38258]._m0.xyz, 0.0)).xyz;
                    float _9455 = dot(_9451, _38190);
                    float _38503;
                    if ((_9422 || _9426) || _9429)
                    {
                        _38503 = abs(_9455);
                    }
                    else
                    {
                        _38503 = fast::max(0.0, _9455);
                    }
                    if (_38503 <= 0.0)
                    {
                        _39460 = _38535;
                        _39297 = _38260;
                        _39296 = _38259;
                        continue;
                    }
                    float _38552;
                    if (_379._m29[_38258]._m5 > 0.0)
                    {
                        float _9612 = mix(1.0, _2837.sample(_2837Smplr, (((_5122._m0.xy + (_379._m41.xy * (_379._m41.z - _5122._m0.z))) - _379._m40.xy) * _379._m40.zw), level(0.0)).x, _379._m29[_38258]._m5 * fast::clamp(1.0 - ((_5122._m0.z - _379._m41.z) * _379._m41.w), 0.0, 1.0));
                        if (_9612 <= 0.0)
                        {
                            _39460 = _38535;
                            _39297 = _38260;
                            _39296 = _38259;
                            continue;
                        }
                        _38552 = _9612;
                    }
                    else
                    {
                        _38552 = 1.0;
                    }
                    float _38530;
                    do
                    {
                        if (_379._m29[_38258]._m3 == 0)
                        {
                            _38530 = 1.0;
                            break;
                        }
                        float2 _9664 = float2(1.0) / float2(int3(_2953.get_width(), _2953.get_height(), _2953.get_array_size()).xy);
                        bool _38522;
                        float _38531;
                        int _38506 = 0;
                        for (;;)
                        {
                            if (_38506 < _379._m29[_38258]._m3)
                            {
                                int _9747 = _38506 / 4;
                                int _9749 = spvSMod(_38506, 4);
                                float4 _9765 = _379._m29[_38258]._m7[_38506] * float4(_5122._m0 + (_6730 * _379._m29[_38258]._m2[_9747][_9749]), 1.0);
                                float _9768 = _9765.x * 0.5;
                                float _9769 = _9768 + 0.5;
                                float _9772 = _9765.y * 0.5;
                                float _9773 = 0.5 - _9772;
                                float _9775 = _9765.z;
                                float3 _9776 = float3(_9769, _9773, _9775);
                                float _9792 = _9664.x * 2.0;
                                float _9793 = fast::min(fast::min(_9769, _9773), fast::min(0.5 - _9768, _9772 + 0.5)) - _9792;
                                if ((isunordered(_9793, 0.0) || _9793 < 0.0))
                                {
                                    _38506++;
                                    continue;
                                }
                                float _9841 = float(_379._m29[_38258]._m4 + _38506);
                                int _38507;
                                float _38508;
                                _38508 = 0.0;
                                _38507 = -1;
                                float _38529;
                                for (; _38507 <= 1; _38508 = _38529, _38507++)
                                {
                                    _38529 = _38508;
                                    for (int _38527 = -1; _38527 <= 1; )
                                    {
                                        float4 _9868 = float4(_9776.xy + (float2(float(_38507), float(_38527)) * _9664), _9841, _9775);
                                        _38529 += _2953.sample_compare(_2953Smplr, _9868.xy, uint(rint(_9868.z)), _9775);
                                        _38527++;
                                        continue;
                                    }
                                }
                                float _9882 = _38508 * 0.111111111938953399658203125;
                                int _9813 = _38506 + 1;
                                bool _9819 = _379._m29[_38258]._m6 > 0.0;
                                float _38509;
                                if ((_9813 == _379._m29[_38258]._m3) && _9819)
                                {
                                    _38509 = mix(1.0, _9882, fast::clamp(_9793 / _379._m29[_38258]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _38509 = _9882;
                                }
                                float _9689 = _9793 * 10.0;
                                bool _9691 = _9689 < 1.0;
                                bool _9698;
                                if (_9691)
                                {
                                    _9698 = _9813 < _379._m29[_38258]._m3;
                                }
                                else
                                {
                                    _9698 = _9691;
                                }
                                float _38519;
                                if (_9698)
                                {
                                    float4 _9907 = _379._m29[_38258]._m7[_9813] * float4(_5122._m0 + (_6730 * _379._m29[_38258]._m2[_9813 / 4][spvSMod(_9813, 4)]), 1.0);
                                    float _9910 = _9907.x * 0.5;
                                    float _9911 = _9910 + 0.5;
                                    float _9914 = _9907.y * 0.5;
                                    float _9915 = 0.5 - _9914;
                                    float _9917 = _9907.z;
                                    float3 _9918 = float3(_9911, _9915, _9917);
                                    float _9935 = fast::min(fast::min(_9911, _9915), fast::min(0.5 - _9910, _9914 + 0.5)) - _9792;
                                    float _38520;
                                    if (_9935 >= 0.0)
                                    {
                                        float _9983 = float(_379._m29[_38258]._m4 + _9813);
                                        int _38514;
                                        float _38515;
                                        _38515 = 0.0;
                                        _38514 = -1;
                                        float _38526;
                                        for (; _38514 <= 1; _38515 = _38526, _38514++)
                                        {
                                            _38526 = _38515;
                                            for (int _38524 = -1; _38524 <= 1; )
                                            {
                                                float4 _10010 = float4(_9918.xy + (float2(float(_38514), float(_38524)) * _9664), _9983, _9917);
                                                _38526 += _2953.sample_compare(_2953Smplr, _10010.xy, uint(rint(_10010.z)), _9917);
                                                _38524++;
                                                continue;
                                            }
                                        }
                                        float _10024 = _38515 * 0.111111111938953399658203125;
                                        float _38516;
                                        if (((_38506 + 2) == _379._m29[_38258]._m3) && _9819)
                                        {
                                            _38516 = mix(1.0, _10024, fast::clamp(_9935 / _379._m29[_38258]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _38516 = _10024;
                                        }
                                        _38520 = mix(_38516, _38509, _9689);
                                    }
                                    else
                                    {
                                        float _38521;
                                        if (_9819)
                                        {
                                            _38521 = mix(1.0, _38509, _9689);
                                        }
                                        else
                                        {
                                            _38521 = _38509;
                                        }
                                        _38520 = _38521;
                                    }
                                    _38519 = _38520;
                                }
                                else
                                {
                                    _38519 = _38509;
                                }
                                _38531 = _38519;
                                _38522 = true;
                                break;
                            }
                            else
                            {
                                _38531 = _38535;
                                _38522 = false;
                                break;
                            }
                        }
                        if (_38522)
                        {
                            _38530 = _38531;
                            break;
                        }
                        _38530 = 1.0;
                        break;
                    } while(false);
                    float _9497 = _38552 * _38530;
                    if (_9497 <= 0.0)
                    {
                        _39460 = _38530;
                        _39297 = _38260;
                        _39296 = _38259;
                        continue;
                    }
                    bool _9503 = !_9429;
                    bool _9509;
                    if (_9503)
                    {
                        _9509 = _379._m19 != 0;
                    }
                    else
                    {
                        _9509 = _9503;
                    }
                    bool _9515;
                    if (_9509)
                    {
                        _9515 = _5962 != 0.0;
                    }
                    else
                    {
                        _9515 = _9509;
                    }
                    float _38650;
                    if (_9515 && (_9568 > 0.0))
                    {
                        float _38605;
                        do
                        {
                            float3 _10062 = fast::normalize(float3(dot(_9451, _5122._m4), dot(_9451, _5122._m5), dot(_9451, _5122._m3)));
                            float2 _10075 = ((_10062.xy / float2(fast::max(_10062.z, 0.100000001490116119384765625))) * _5962) * _5962;
                            float _10081 = length(_10075) / exp2(_5384.y);
                            float _10183 = fast::clamp((_10081 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_10183 <= 0.0)
                            {
                                _38605 = 1.0;
                                break;
                            }
                            float3 _10190 = float3(_36892, 1.0);
                            float4 _10192 = _1056.sample(_1056Smplr, _10190.xy, uint(rint(_10190.z)), level(_5384.y));
                            float _10193 = _10192.w;
                            float _10094 = 1.0 - _10193;
                            float _10097 = _10183 * _10094;
                            float _10114 = fast::clamp(ceil(((_10081 * _10097) * 2.0) * _379._m21), 1.0, 16.0 * _379._m21);
                            float3 _10131 = float3((_10075 * _10097) * (float2(1.0) / float2(int3(_1056.get_width(), _1056.get_height(), _1056.get_array_size()).xy)), _10094) / float3(_10114);
                            float _38600;
                            float3 _38603;
                            _38603 = float3(_36892, _10193);
                            _38600 = 0.0;
                            int _38599 = 0;
                            for (;;)
                            {
                                bool _10143 = _38599 < int(_10114);
                                bool _10149;
                                if (_10143)
                                {
                                    _10149 = (_38600 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _10149 = _10143;
                                }
                                if (_10149)
                                {
                                    float3 _10153 = _38603 + _10131;
                                    float3 _10200 = float3(_10153.xy, 1.0);
                                    _38603 = _10153;
                                    _38600 = fast::max(_38600, _1056.sample(_1056Smplr, _10200.xy, uint(rint(_10200.z)), level(_5384.y)).w - _10153.z);
                                    _38599++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _38605 = fast::clamp(1.0 - (_38600 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9527 = _9497 * mix(1.0, _38605, _9568);
                        if (_9527 <= 0.0)
                        {
                            _39460 = _38530;
                            _39297 = _38260;
                            _39296 = _38259;
                            continue;
                        }
                        _38650 = _9527;
                    }
                    else
                    {
                        _38650 = _9497;
                    }
                    float3 _10223 = (_379._m29[_38258]._m1.xyz * _379._m29[_38258]._m1.w) * _379._m13;
                    float3 _10236 = powr(fast::max(mix(float3(dot(_10223, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10223, float3(_379._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _10251 = fast::normalize(_9451 + _5375);
                    float _10262 = 1.0 - fast::clamp(dot(_10251, _5375), 0.0, 1.0);
                    float _10265 = _10262 * _10262;
                    _39460 = _38530;
                    _39297 = _38260 + ((_10236 * _38503) * _38650);
                    _39296 = _38259 + (((_10236 * _38650) * (_33093.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6460, fast::max(_6462, _6464)), 0.0, 1.0)) - _33093.xyz) * ((_10265 * _10265) * _10262)))) * ((((_38189.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_10251, _38190)), _38189.w)) * _38503));
                }
                _38286 = _38190;
                _38282 = _33093;
                _38267 = _38259;
                _38262 = _38260;
                _38261 = _6784;
            }
            else
            {
                _38286 = _36844;
                _38282 = _36854;
                _38267 = float3(0.0);
                _38262 = float3(0.0);
                _38261 = float3(0.0);
            }
            float3 _38276;
            float3 _38277;
            float3 _38278;
            if (_6341 > 0.0)
            {
                float3 _6379 = float3(_6341);
                bool _10331;
                if (_5314)
                {
                    _10331 = (_1080._m7 & 120) == 0;
                }
                else
                {
                    _10331 = _5314;
                }
                float3 _10334 = fast::normalize(_5122._m1);
                float3 _38264;
                _38264 = float3(0.0);
                float3 _39298;
                for (int _38263 = 0; _38263 < _379._m27; _38264 = _39298, _38263++)
                {
                    float _10347 = dot(_379._m29[_38263]._m0.xyz, _10334);
                    float _38481;
                    if (_10331)
                    {
                        _38481 = fast::max(0.0, _10347);
                    }
                    else
                    {
                        _38481 = abs(_10347);
                    }
                    if (_38481 <= 0.0)
                    {
                        _39298 = _38264;
                        continue;
                    }
                    float _38483;
                    if (_379._m29[_38263]._m5 > 0.0)
                    {
                        _38483 = mix(1.0, _2837.sample(_2837Smplr, (((_5122._m0.xy + (_379._m41.xy * (_379._m41.z - _5122._m0.z))) - _379._m40.xy) * _379._m40.zw), level(0.0)).x, _379._m29[_38263]._m5 * fast::clamp(1.0 - ((_5122._m0.z - _379._m41.z) * _379._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _38483 = 1.0;
                    }
                    float _38496;
                    if (_38483 > 0.0)
                    {
                        float _38486;
                        do
                        {
                            int _10463 = _379._m29[_38263]._m3 - 1;
                            if (_10463 < 0)
                            {
                                _38486 = 1.0;
                                break;
                            }
                            float4 _10544 = _379._m29[_38263]._m7[_10463] * float4(_5122._m0 + (_10334 * _379._m29[_38263]._m2[_10463 / 4][spvSMod(_10463, 4)]), 1.0);
                            float _10547 = _10544.x * 0.5;
                            float _10548 = _10547 + 0.5;
                            float _10551 = _10544.y * 0.5;
                            float _10552 = 0.5 - _10551;
                            float _10554 = _10544.z;
                            float _10572 = fast::min(fast::min(_10548, _10552), fast::min(0.5 - _10547, _10551 + 0.5)) - ((float2(1.0) / float2(int3(_2953.get_width(), _2953.get_height(), _2953.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10572, 0.0) || _10572 < 0.0))
                            {
                                _38486 = 1.0;
                                break;
                            }
                            float4 _10499 = float4(_10548, _10552, float(_379._m29[_38263]._m4 + _10463), _10554);
                            float _10501 = _2953.sample_compare(_2953Smplr, _10499.xy, uint(rint(_10499.z)), _10554);
                            float _38485;
                            if (_379._m29[_38263]._m6 > 0.0)
                            {
                                _38485 = mix(1.0, _10501, fast::clamp(_10572 / _379._m29[_38263]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _38485 = _10501;
                            }
                            _38486 = _38485;
                            break;
                        } while(false);
                        _38496 = _38483 * _38486;
                    }
                    else
                    {
                        _38496 = _38483;
                    }
                    float3 _10594 = (_379._m29[_38263]._m1.xyz * _379._m29[_38263]._m1.w) * _379._m13;
                    _39298 = _38264 + ((powr(fast::max(mix(float3(dot(_10594, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10594, float3(_379._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _38481) * _38496);
                }
                _38278 = mix(_38261, _5122._m9, _6379);
                _38277 = mix(_38262, _5122._m10 + _38264, _6379);
                _38276 = _38267 * (1.0 - _6341);
            }
            else
            {
                _38278 = _38261;
                _38277 = _38262;
                _38276 = _38267;
            }
            float3 _5440 = _38278 + _38277;
            float4 _5442 = out.m_5154;
            float3 _10628 = powr(fast::max((powr(fast::max(_5442.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5440) + _38276, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_5154.x = _10628.x;
            out.m_5154.y = _10628.y;
            out.m_5154.z = _10628.z;
            if ((_1080._m7 & 65536) != int(0u))
            {
                float4 _10633 = _1483.sample(_1483Smplr, _5122._m7);
                float3 _38329;
                do
                {
                    float _10663 = 1.0 - _6341;
                    if (_10663 <= 0.0)
                    {
                        _38329 = out.m_5154.xyz;
                        break;
                    }
                    float3 _10674 = float3(_36892, 2.0);
                    float4 _10675 = _1056.sample(_1056Smplr, _10674.xy, uint(rint(_10674.z)));
                    float3x3 _10687 = transpose(float3x3(_379._m2[0].xyz, _379._m2[1].xyz, _379._m2[2].xyz));
                    float3 _10694 = _10687 * reflect(-_5375, _38286);
                    float _10774 = _10694.z;
                    float _10800 = fast::max(dot(_10694, _379._m31.xyz), 0.0);
                    float _10804 = 1.0 - abs(_10774);
                    float _38326;
                    do
                    {
                        if (_379._m7.z <= 0.0)
                        {
                            _38326 = 0.0;
                            break;
                        }
                        float3 _10859 = fast::normalize(_10694);
                        float _10861 = _10859.z;
                        float _38325;
                        if (_10861 > 0.0)
                        {
                            float3 _10925 = -(_10687 * _379._m2[3].xyz);
                            float _10865 = _10925.z;
                            _38325 = fast::clamp((fast::max(_379._m35 - _10865, 0.0) + (_379._m37 * exp((-fast::max(fast::max(_10865, _379._m35) - _379._m35, 0.0)) / _379._m37))) / (_10861 * _379._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38325 = 1.0;
                        }
                        _38326 = ((_379._m6.w * _379._m34) * (1.0 - smoothstep(0.0, _379._m7.z, _10861))) * mix(_38325, 1.0, _379._m36);
                        break;
                    } while(false);
                    float3 _38328;
                    _38328 = float3(0.0);
                    for (int _38327 = 0; _38327 < _379._m27; )
                    {
                        float3 _10989 = (_379._m29[_38327]._m1.xyz * _379._m29[_38327]._m1.w) * _379._m13;
                        _38328 += (powr(fast::max(mix(float3(dot(_10989, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10989, float3(_379._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_379._m29[_38327]._m0.z, 0.0));
                        _38327++;
                        continue;
                    }
                    float3 _10711 = mix(_38328 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_951.sample(_951Smplr, float3(-_10694.x, _10694.y, _10774), level(fast::clamp(7.0 - log2(_38282.w + 1.0), 0.0, 6.0))).xyz * _379._m30.xyz) + (_379._m33.xyz * ((((((_10800 * _10800) * _10800) * _10800) * _10804) * _10804) + (0.5 * powr(_10800, 64.0)))), _379._m6.xyz, float3(fast::max(_38326, _379._m6.w * _379._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _10774)));
                    float _10724 = 1.0 - fast::clamp(dot(_38286, _5375), 0.0, 1.0);
                    float _10727 = _10724 * _10724;
                    _38329 = powr(fast::max(powr(fast::max(out.m_5154.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_38282.xyz + ((float3(1.0) - _38282.xyz) * ((_10727 * _10727) * _10724))) * mix(float3(dot(_10711, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10711, float3(0.1500000059604644775390625))) * powr(_10675.w, 4.0)) * (1.0 - (_10633.x * _379._m16))) * _10663), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_5154.x = _38329.x;
                out.m_5154.y = _38329.y;
                out.m_5154.z = _38329.z;
            }
            float _11020 = _379._m6.w * _379._m34;
            float3 _11094 = transpose(float3x3(_379._m2[0].xyz, _379._m2[1].xyz, _379._m2[2].xyz)) * _379._m2[3].xyz;
            float3 _11095 = -_11094;
            float _11047 = _11095.z;
            float _11051 = fast::min(_11047, _5122._m0.z);
            float _11055 = fast::max(_11047, _5122._m0.z);
            float _11058 = _11055 - _11051;
            float _38335;
            if (_11058 > 1.0)
            {
                _38335 = ((fast::min(_11055, _379._m35) - fast::min(_11051, _379._m35)) + (_379._m37 * (exp((-fast::max(fast::max(_11051, _379._m35) - _379._m35, 0.0)) / _379._m37) - exp((-fast::max(fast::max(_11055, _379._m35) - _379._m35, 0.0)) / _379._m37)))) / _11058;
            }
            else
            {
                _38335 = exp((-fast::max((0.5 * (_11051 + _11055)) - _379._m35, 0.0)) / _379._m37);
            }
            float _11034 = _11020 * smoothstep(_379._m7.x, fast::max(_379._m7.y, _379._m7.x + 1.0), _5379 * mix(_38335, 1.0, _379._m36));
            float4 _5487 = out.m_5154;
            float3 _5493 = float3(_11034);
            float3 _5494 = mix(_5487.xyz, _379._m6.xyz, _5493);
            out.m_5154.x = _5494.x;
            out.m_5154.y = _5494.y;
            out.m_5154.z = _5494.z;
            float _38340;
            do
            {
                if (_379._m6.w <= 0.0)
                {
                    _38340 = 0.0;
                    break;
                }
                float _38336;
                do
                {
                    if (_379._m28.y <= 0.0)
                    {
                        _38336 = 0.0;
                        break;
                    }
                    _38336 = smoothstep(_379._m28.x, fast::max(_379._m28.y, _379._m28.x + 1.0), distance(_11095, _5122._m0));
                    break;
                } while(false);
                float _38339;
                do
                {
                    if (_379._m7.w <= 0.0)
                    {
                        _38339 = 0.0;
                        break;
                    }
                    float _38338;
                    _38338 = 0.0;
                    for (int _38337 = 0; _38337 < 16; )
                    {
                        float2 _11262 = mix(_11095.xy, _5122._m0.xy, float2((float(_38337) + 0.5) * 0.0625));
                        float2 _11273 = fast::min(_11262 - _379._m8.xy, _379._m8.zw - _11262);
                        _38338 += (1.0 - smoothstep(0.0, _379._m7.w, fast::min(_11273.x, _11273.y)));
                        _38337++;
                        continue;
                    }
                    _38339 = 1.0 - exp(-(((_38338 * 0.375) * distance(_11095.xy, _5122._m0.xy)) / _379._m7.w));
                    break;
                } while(false);
                _38340 = _379._m6.w * fast::max(_38336, _38339);
                break;
            } while(false);
            bool _5507 = _38340 > 0.0;
            if (_5507)
            {
                float4 _5510 = out.m_5154;
                float3 _11313 = fast::normalize(_5122._m0 + _11094);
                float4 _11347 = _951.sample(_951Smplr, float3(-_11313.x, _11313.yz));
                float _11370 = fast::max(dot(_11313, _379._m31.xyz), 0.0);
                float _11374 = 1.0 - abs(_11313.z);
                float _38342;
                do
                {
                    if (_379._m7.z <= 0.0)
                    {
                        _38342 = 0.0;
                        break;
                    }
                    float3 _11429 = fast::normalize(_11313);
                    float _11431 = _11429.z;
                    float _38341;
                    if (_11431 > 0.0)
                    {
                        _38341 = fast::clamp((fast::max(_379._m35 - _11047, 0.0) + (_379._m37 * exp((-fast::max(fast::max(_11047, _379._m35) - _379._m35, 0.0)) / _379._m37))) / (_11431 * _379._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _38341 = 1.0;
                    }
                    _38342 = (_11020 * (1.0 - smoothstep(0.0, _379._m7.z, _11431))) * mix(_38341, 1.0, _379._m36);
                    break;
                } while(false);
                float3 _5518 = mix(_5510.xyz, mix((_11347.xyz * _379._m30.xyz) + (_379._m33.xyz * ((((((_11370 * _11370) * _11370) * _11370) * _11374) * _11374) + (0.5 * powr(_11370, 64.0)))), _379._m6.xyz, float3(fast::max(_38342, _379._m6.w * _379._m30.w))), float3(_38340));
                out.m_5154.x = _5518.x;
                out.m_5154.y = _5518.y;
                out.m_5154.z = _5518.z;
            }
            if (_1080._m30 != 0)
            {
                do
                {
                    float _11530 = (1.0 - _11034) * (1.0 - _38340);
                    for (int _38343 = 0; _38343 < 2; _38343++)
                    {
                        if ((_1080._m30 & (1 << _38343)) == 0)
                        {
                            continue;
                        }
                        float4 _11553 = _5119.sample(_5119Smplr, (_5122._m6 * _1080._m31[_38343].xy));
                        float _38478;
                        if (_1080._m31[_38343].w > 0.0)
                        {
                            _38478 = 1.0 - smoothstep(_1080._m31[_38343].z, _1080._m31[_38343].w, _5379);
                        }
                        else
                        {
                            _38478 = 1.0;
                        }
                        float4 _11579 = out.m_5154;
                        float3 _11581 = _11579.xyz * (float3(1.0) - ((_11553.xyz * _5122._m8.xyz) * (_11530 * _38478)));
                        out.m_5154.x = _11581.x;
                        out.m_5154.y = _11581.y;
                        out.m_5154.z = _11581.z;
                    }
                    if ((_1080._m30 & 4) == 0)
                    {
                        break;
                    }
                    bool _11600 = _1080._m24 > 0.0;
                    bool _11608;
                    if (_11600)
                    {
                        _11608 = _5379 >= _1080._m24;
                    }
                    else
                    {
                        _11608 = _11600;
                    }
                    if (_11608)
                    {
                        break;
                    }
                    float2 _11844 = float2(_5122._m0.x - _1080._m27, _1080._m28 - _5122._m0.y) * _1080._m29;
                    float2 _11848 = fast::clamp(_11844, float2(0.0), float2(1.0));
                    float2 _11856 = (_11848 * float2(int2(_1208.get_width(), _1208.get_height()))) - float2(0.5);
                    int2 _11859 = int2(floor(_11856));
                    float2 _11861 = fract(_11856);
                    float4 _12567 = _1208.read(uint2(clamp(_11859, int2(0), int2(_1208.get_width(), _1208.get_height()) - int2(1))), 0);
                    float _12570 = _12567.z * 255.0;
                    bool _12571 = _12570 > 254.5;
                    bool _12578;
                    if (_12571)
                    {
                        _12578 = (_12567.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12578 = _12571;
                    }
                    float _38353;
                    if (_12578)
                    {
                        _38353 = _12567.x * 255.0;
                    }
                    else
                    {
                        _38353 = _12570;
                    }
                    float4 _38354;
                    if (_12578)
                    {
                        _38354 = float4(0.0, 0.0, 0.0, _12567.w);
                    }
                    else
                    {
                        _38354 = _12567;
                    }
                    float4 _12618 = _1208.read(uint2(clamp(_11859 + int2(1, 0), int2(0), int2(_1208.get_width(), _1208.get_height()) - int2(1))), 0);
                    float _12621 = _12618.z * 255.0;
                    bool _12622 = _12621 > 254.5;
                    bool _12629;
                    if (_12622)
                    {
                        _12629 = (_12618.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12629 = _12622;
                    }
                    float _38355;
                    if (_12629)
                    {
                        _38355 = _12618.x * 255.0;
                    }
                    else
                    {
                        _38355 = _12621;
                    }
                    float4 _38356;
                    if (_12629)
                    {
                        _38356 = float4(0.0, 0.0, 0.0, _12618.w);
                    }
                    else
                    {
                        _38356 = _12618;
                    }
                    float4 _12669 = _1208.read(uint2(clamp(_11859 + int2(0, 1), int2(0), int2(_1208.get_width(), _1208.get_height()) - int2(1))), 0);
                    float _12672 = _12669.z * 255.0;
                    bool _12673 = _12672 > 254.5;
                    bool _12680;
                    if (_12673)
                    {
                        _12680 = (_12669.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12680 = _12673;
                    }
                    float _38357;
                    if (_12680)
                    {
                        _38357 = _12669.x * 255.0;
                    }
                    else
                    {
                        _38357 = _12672;
                    }
                    float4 _38358;
                    if (_12680)
                    {
                        _38358 = float4(0.0, 0.0, 0.0, _12669.w);
                    }
                    else
                    {
                        _38358 = _12669;
                    }
                    float4 _12720 = _1208.read(uint2(clamp(_11859 + int2(1), int2(0), int2(_1208.get_width(), _1208.get_height()) - int2(1))), 0);
                    float _12723 = _12720.z * 255.0;
                    bool _12724 = _12723 > 254.5;
                    bool _12731;
                    if (_12724)
                    {
                        _12731 = (_12720.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12731 = _12724;
                    }
                    float _38359;
                    if (_12731)
                    {
                        _38359 = _12720.x * 255.0;
                    }
                    else
                    {
                        _38359 = _12723;
                    }
                    float4 _38360;
                    if (_12731)
                    {
                        _38360 = float4(0.0, 0.0, 0.0, _12720.w);
                    }
                    else
                    {
                        _38360 = _12720;
                    }
                    float _11884 = _11861.x;
                    float4 _11885 = float4(_11884);
                    float _11894 = _11861.y;
                    float4 _11896 = mix(mix(_38354, _38356, _11885), mix(_38358, _38360, _11885), float4(_11894));
                    float _11922 = mix(mix(float(_12578), float(_12629), _11884), mix(float(_12680), float(_12731), _11884), _11894);
                    float2 _11924 = _5122._m0.xy * 1.7000000476837158203125;
                    float2 _12769 = fract(_11924);
                    int2 _12772 = int2(floor(_11924));
                    float2 _12780 = (_12769 * _12769) * (float2(3.0) - (_12769 * 2.0));
                    uint2 _12825 = (uint2(_12772) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12827 = _12825.y;
                    uint _12831 = _12825.x + (_12827 * 1664525u);
                    uint2 _39743 = uint2(_12831, _12827 + (_12831 * 1664525u));
                    uint2 _12844 = _39743 ^ (_39743 >> uint2(16u));
                    uint _12846 = _12844.y;
                    uint _12850 = _12844.x + (_12846 * 1664525u);
                    uint2 _39744 = uint2(_12850, _12846 + (_12850 * 1664525u));
                    uint2 _12863 = _39744 ^ (_39744 >> uint2(16u));
                    uint2 _12877 = (uint2(_12772 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12879 = _12877.y;
                    uint _12883 = _12877.x + (_12879 * 1664525u);
                    uint2 _39745 = uint2(_12883, _12879 + (_12883 * 1664525u));
                    uint2 _12896 = _39745 ^ (_39745 >> uint2(16u));
                    uint _12898 = _12896.y;
                    uint _12902 = _12896.x + (_12898 * 1664525u);
                    uint2 _39746 = uint2(_12902, _12898 + (_12902 * 1664525u));
                    uint2 _12915 = _39746 ^ (_39746 >> uint2(16u));
                    uint2 _12929 = (uint2(_12772 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12931 = _12929.y;
                    uint _12935 = _12929.x + (_12931 * 1664525u);
                    uint2 _39747 = uint2(_12935, _12931 + (_12935 * 1664525u));
                    uint2 _12948 = _39747 ^ (_39747 >> uint2(16u));
                    uint _12950 = _12948.y;
                    uint _12954 = _12948.x + (_12950 * 1664525u);
                    uint2 _39748 = uint2(_12954, _12950 + (_12954 * 1664525u));
                    uint2 _12967 = _39748 ^ (_39748 >> uint2(16u));
                    uint2 _12981 = (uint2(_12772 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12983 = _12981.y;
                    uint _12987 = _12981.x + (_12983 * 1664525u);
                    uint2 _39749 = uint2(_12987, _12983 + (_12987 * 1664525u));
                    uint2 _13000 = _39749 ^ (_39749 >> uint2(16u));
                    uint _13002 = _13000.y;
                    uint _13006 = _13000.x + (_13002 * 1664525u);
                    uint2 _39750 = uint2(_13006, _13002 + (_13006 * 1664525u));
                    uint2 _13019 = _39750 ^ (_39750 >> uint2(16u));
                    float _12807 = _12780.x;
                    float2 _11931 = (_5122._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _13039 = fract(_11931);
                    int2 _13042 = int2(floor(_11931));
                    float2 _13050 = (_13039 * _13039) * (float2(3.0) - (_13039 * 2.0));
                    uint2 _13095 = (uint2(_13042) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13097 = _13095.y;
                    uint _13101 = _13095.x + (_13097 * 1664525u);
                    uint2 _39751 = uint2(_13101, _13097 + (_13101 * 1664525u));
                    uint2 _13114 = _39751 ^ (_39751 >> uint2(16u));
                    uint _13116 = _13114.y;
                    uint _13120 = _13114.x + (_13116 * 1664525u);
                    uint2 _39752 = uint2(_13120, _13116 + (_13120 * 1664525u));
                    uint2 _13133 = _39752 ^ (_39752 >> uint2(16u));
                    uint2 _13147 = (uint2(_13042 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13149 = _13147.y;
                    uint _13153 = _13147.x + (_13149 * 1664525u);
                    uint2 _39753 = uint2(_13153, _13149 + (_13153 * 1664525u));
                    uint2 _13166 = _39753 ^ (_39753 >> uint2(16u));
                    uint _13168 = _13166.y;
                    uint _13172 = _13166.x + (_13168 * 1664525u);
                    uint2 _39754 = uint2(_13172, _13168 + (_13172 * 1664525u));
                    uint2 _13185 = _39754 ^ (_39754 >> uint2(16u));
                    uint2 _13199 = (uint2(_13042 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13201 = _13199.y;
                    uint _13205 = _13199.x + (_13201 * 1664525u);
                    uint2 _39755 = uint2(_13205, _13201 + (_13205 * 1664525u));
                    uint2 _13218 = _39755 ^ (_39755 >> uint2(16u));
                    uint _13220 = _13218.y;
                    uint _13224 = _13218.x + (_13220 * 1664525u);
                    uint2 _39756 = uint2(_13224, _13220 + (_13224 * 1664525u));
                    uint2 _13237 = _39756 ^ (_39756 >> uint2(16u));
                    uint2 _13251 = (uint2(_13042 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13253 = _13251.y;
                    uint _13257 = _13251.x + (_13253 * 1664525u);
                    uint2 _39757 = uint2(_13257, _13253 + (_13257 * 1664525u));
                    uint2 _13270 = _39757 ^ (_39757 >> uint2(16u));
                    uint _13272 = _13270.y;
                    uint _13276 = _13270.x + (_13272 * 1664525u);
                    uint2 _39758 = uint2(_13276, _13272 + (_13276 * 1664525u));
                    uint2 _13289 = _39758 ^ (_39758 >> uint2(16u));
                    float _13077 = _13050.x;
                    float _11935 = ((mix(mix(float((_12863.x ^ _12863.y) >> 8u) * 5.9604644775390625e-08, float((_12915.x ^ _12915.y) >> 8u) * 5.9604644775390625e-08, _12807), mix(float((_12967.x ^ _12967.y) >> 8u) * 5.9604644775390625e-08, float((_13019.x ^ _13019.y) >> 8u) * 5.9604644775390625e-08, _12807), _12780.y) - 0.5) * 0.5) + ((mix(mix(float((_13133.x ^ _13133.y) >> 8u) * 5.9604644775390625e-08, float((_13185.x ^ _13185.y) >> 8u) * 5.9604644775390625e-08, _13077), mix(float((_13237.x ^ _13237.y) >> 8u) * 5.9604644775390625e-08, float((_13289.x ^ _13289.y) >> 8u) * 5.9604644775390625e-08, _13077), _13050.y) - 0.5) * 0.89999997615814208984375);
                    float _11940 = ((_11896.z * 255.0) - 128.0) * 0.25;
                    float _11943 = _11940 + _11935;
                    float _11945 = fwidth(_11943);
                    float _11946 = fast::max(_11945, 0.0199999995529651641845703125);
                    float _11950 = _11896.x * 15.9375;
                    float _11955 = smoothstep(-_11946, _11946, _11943);
                    float2 _11959 = (_5122._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _13309 = fract(_11959);
                    int2 _13312 = int2(floor(_11959));
                    float2 _13320 = (_13309 * _13309) * (float2(3.0) - (_13309 * 2.0));
                    uint2 _13365 = (uint2(_13312) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13367 = _13365.y;
                    uint _13371 = _13365.x + (_13367 * 1664525u);
                    uint2 _39759 = uint2(_13371, _13367 + (_13371 * 1664525u));
                    uint2 _13384 = _39759 ^ (_39759 >> uint2(16u));
                    uint _13386 = _13384.y;
                    uint _13390 = _13384.x + (_13386 * 1664525u);
                    uint2 _39760 = uint2(_13390, _13386 + (_13390 * 1664525u));
                    uint2 _13403 = _39760 ^ (_39760 >> uint2(16u));
                    uint2 _13417 = (uint2(_13312 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13419 = _13417.y;
                    uint _13423 = _13417.x + (_13419 * 1664525u);
                    uint2 _39761 = uint2(_13423, _13419 + (_13423 * 1664525u));
                    uint2 _13436 = _39761 ^ (_39761 >> uint2(16u));
                    uint _13438 = _13436.y;
                    uint _13442 = _13436.x + (_13438 * 1664525u);
                    uint2 _39762 = uint2(_13442, _13438 + (_13442 * 1664525u));
                    uint2 _13455 = _39762 ^ (_39762 >> uint2(16u));
                    uint2 _13469 = (uint2(_13312 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13471 = _13469.y;
                    uint _13475 = _13469.x + (_13471 * 1664525u);
                    uint2 _39763 = uint2(_13475, _13471 + (_13475 * 1664525u));
                    uint2 _13488 = _39763 ^ (_39763 >> uint2(16u));
                    uint _13490 = _13488.y;
                    uint _13494 = _13488.x + (_13490 * 1664525u);
                    uint2 _39764 = uint2(_13494, _13490 + (_13494 * 1664525u));
                    uint2 _13507 = _39764 ^ (_39764 >> uint2(16u));
                    uint2 _13521 = (uint2(_13312 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13523 = _13521.y;
                    uint _13527 = _13521.x + (_13523 * 1664525u);
                    uint2 _39765 = uint2(_13527, _13523 + (_13527 * 1664525u));
                    uint2 _13540 = _39765 ^ (_39765 >> uint2(16u));
                    uint _13542 = _13540.y;
                    uint _13546 = _13540.x + (_13542 * 1664525u);
                    uint2 _39766 = uint2(_13546, _13542 + (_13546 * 1664525u));
                    uint2 _13559 = _39766 ^ (_39766 >> uint2(16u));
                    float _13347 = _13320.x;
                    float _13356 = mix(mix(float((_13403.x ^ _13403.y) >> 8u) * 5.9604644775390625e-08, float((_13455.x ^ _13455.y) >> 8u) * 5.9604644775390625e-08, _13347), mix(float((_13507.x ^ _13507.y) >> 8u) * 5.9604644775390625e-08, float((_13559.x ^ _13559.y) >> 8u) * 5.9604644775390625e-08, _13347), _13320.y);
                    float2 _11975 = (_5122._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _13579 = fract(_11975);
                    int2 _13582 = int2(floor(_11975));
                    float2 _13590 = (_13579 * _13579) * (float2(3.0) - (_13579 * 2.0));
                    uint2 _13635 = (uint2(_13582) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13637 = _13635.y;
                    uint _13641 = _13635.x + (_13637 * 1664525u);
                    uint2 _39767 = uint2(_13641, _13637 + (_13641 * 1664525u));
                    uint2 _13654 = _39767 ^ (_39767 >> uint2(16u));
                    uint _13656 = _13654.y;
                    uint _13660 = _13654.x + (_13656 * 1664525u);
                    uint2 _39768 = uint2(_13660, _13656 + (_13660 * 1664525u));
                    uint2 _13673 = _39768 ^ (_39768 >> uint2(16u));
                    uint2 _13687 = (uint2(_13582 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13689 = _13687.y;
                    uint _13693 = _13687.x + (_13689 * 1664525u);
                    uint2 _39769 = uint2(_13693, _13689 + (_13693 * 1664525u));
                    uint2 _13706 = _39769 ^ (_39769 >> uint2(16u));
                    uint _13708 = _13706.y;
                    uint _13712 = _13706.x + (_13708 * 1664525u);
                    uint2 _39770 = uint2(_13712, _13708 + (_13712 * 1664525u));
                    uint2 _13725 = _39770 ^ (_39770 >> uint2(16u));
                    uint2 _13739 = (uint2(_13582 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13741 = _13739.y;
                    uint _13745 = _13739.x + (_13741 * 1664525u);
                    uint2 _39771 = uint2(_13745, _13741 + (_13745 * 1664525u));
                    uint2 _13758 = _39771 ^ (_39771 >> uint2(16u));
                    uint _13760 = _13758.y;
                    uint _13764 = _13758.x + (_13760 * 1664525u);
                    uint2 _39772 = uint2(_13764, _13760 + (_13764 * 1664525u));
                    uint2 _13777 = _39772 ^ (_39772 >> uint2(16u));
                    uint2 _13791 = (uint2(_13582 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13793 = _13791.y;
                    uint _13797 = _13791.x + (_13793 * 1664525u);
                    uint2 _39773 = uint2(_13797, _13793 + (_13797 * 1664525u));
                    uint2 _13810 = _39773 ^ (_39773 >> uint2(16u));
                    uint _13812 = _13810.y;
                    uint _13816 = _13810.x + (_13812 * 1664525u);
                    uint2 _39774 = uint2(_13816, _13812 + (_13816 * 1664525u));
                    uint2 _13829 = _39774 ^ (_39774 >> uint2(16u));
                    float _13617 = _13590.x;
                    float _11979 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _13356), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _13356), _11943) * (1.0 - _11955)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_13673.x ^ _13673.y) >> 8u) * 5.9604644775390625e-08, float((_13725.x ^ _13725.y) >> 8u) * 5.9604644775390625e-08, _13617), mix(float((_13777.x ^ _13777.y) >> 8u) * 5.9604644775390625e-08, float((_13829.x ^ _13829.y) >> 8u) * 5.9604644775390625e-08, _13617), _13590.y)));
                    float2 _11981 = _5122._m0.xy * 0.23299999535083770751953125;
                    float2 _13845 = dfdx(_11981);
                    float2 _13847 = dfdy(_11981);
                    float2 _13851 = float2(int2(_1204.get_width(), _1204.get_height()));
                    float _13855 = _13851.x;
                    float _13858 = floor((_13851.y / _13855) + 0.5);
                    float _13874 = (0.5 * exp2(log2(fast::max(fast::max(length(_13845), length(_13847)) * _13855, 1.0)))) / _13855;
                    float2 _13882 = fast::clamp(fract(_11981), float2(_13874), float2(1.0 - _13874));
                    float2 _13896 = float2(1.0, 1.0 / _13858);
                    float3 _13904 = _1204.sample(_1204Smplr, float2(_13882.x, _13882.y / _13858), gradient2d(_13845 * _13896, _13847 * _13896)).xyz;
                    float2 _11988 = float2(_5122._m0.y, -_5122._m0.x);
                    float2 _11991 = (_11988 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _13915 = dfdx(_11991);
                    float2 _13917 = dfdy(_11991);
                    float2 _13921 = float2(int2(_1204.get_width(), _1204.get_height()));
                    float _13925 = _13921.x;
                    float _13928 = floor((_13921.y / _13925) + 0.5);
                    float _13944 = (0.5 * exp2(log2(fast::max(fast::max(length(_13915), length(_13917)) * _13925, 1.0)))) / _13925;
                    float2 _13952 = fast::clamp(fract(_11991), float2(_13944), float2(1.0 - _13944));
                    float2 _13966 = float2(1.0, 1.0 / _13928);
                    float2 _12005 = float2(1.0) / float2(int2(_1208.get_width(), _1208.get_height()));
                    float2 _12010 = float2(_12005.x, 0.0);
                    float2 _12027 = float2(0.0, _12005.y);
                    float _12045 = floor((_11896.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _12066 = (_5122._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _13989 = fract(_12066);
                    int2 _13992 = int2(floor(_12066));
                    float2 _14000 = (_13989 * _13989) * (float2(3.0) - (_13989 * 2.0));
                    uint2 _14045 = (uint2(_13992) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14047 = _14045.y;
                    uint _14051 = _14045.x + (_14047 * 1664525u);
                    uint2 _39775 = uint2(_14051, _14047 + (_14051 * 1664525u));
                    uint2 _14064 = _39775 ^ (_39775 >> uint2(16u));
                    uint _14066 = _14064.y;
                    uint _14070 = _14064.x + (_14066 * 1664525u);
                    uint2 _39776 = uint2(_14070, _14066 + (_14070 * 1664525u));
                    uint2 _14083 = _39776 ^ (_39776 >> uint2(16u));
                    uint2 _14097 = (uint2(_13992 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14099 = _14097.y;
                    uint _14103 = _14097.x + (_14099 * 1664525u);
                    uint2 _39777 = uint2(_14103, _14099 + (_14103 * 1664525u));
                    uint2 _14116 = _39777 ^ (_39777 >> uint2(16u));
                    uint _14118 = _14116.y;
                    uint _14122 = _14116.x + (_14118 * 1664525u);
                    uint2 _39778 = uint2(_14122, _14118 + (_14122 * 1664525u));
                    uint2 _14135 = _39778 ^ (_39778 >> uint2(16u));
                    uint2 _14149 = (uint2(_13992 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14151 = _14149.y;
                    uint _14155 = _14149.x + (_14151 * 1664525u);
                    uint2 _39779 = uint2(_14155, _14151 + (_14155 * 1664525u));
                    uint2 _14168 = _39779 ^ (_39779 >> uint2(16u));
                    uint _14170 = _14168.y;
                    uint _14174 = _14168.x + (_14170 * 1664525u);
                    uint2 _39780 = uint2(_14174, _14170 + (_14174 * 1664525u));
                    uint2 _14187 = _39780 ^ (_39780 >> uint2(16u));
                    uint2 _14201 = (uint2(_13992 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14203 = _14201.y;
                    uint _14207 = _14201.x + (_14203 * 1664525u);
                    uint2 _39781 = uint2(_14207, _14203 + (_14207 * 1664525u));
                    uint2 _14220 = _39781 ^ (_39781 >> uint2(16u));
                    uint _14222 = _14220.y;
                    uint _14226 = _14220.x + (_14222 * 1664525u);
                    uint2 _39782 = uint2(_14226, _14222 + (_14226 * 1664525u));
                    uint2 _14239 = _39782 ^ (_39782 >> uint2(16u));
                    float _14027 = _14000.x;
                    float _12070 = ((_11950 - _11940) * ((dot(float2(_1208.sample(_1208Smplr, (_11848 + _12010)).z - _1208.sample(_1208Smplr, (_11848 - _12010)).z, _1208.sample(_1208Smplr, (_11848 - _12027)).z - _1208.sample(_1208Smplr, (_11848 + _12027)).z), float2(-sin(_12045), cos(_12045))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_14083.x ^ _14083.y) >> 8u) * 5.9604644775390625e-08, float((_14135.x ^ _14135.y) >> 8u) * 5.9604644775390625e-08, _14027), mix(float((_14187.x ^ _14187.y) >> 8u) * 5.9604644775390625e-08, float((_14239.x ^ _14239.y) >> 8u) * 5.9604644775390625e-08, _14027), _14000.y) - 0.5));
                    float _12073 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _11950);
                    float2 _12087 = (_5122._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _14259 = fract(_12087);
                    int2 _14262 = int2(floor(_12087));
                    float2 _14270 = (_14259 * _14259) * (float2(3.0) - (_14259 * 2.0));
                    uint2 _14315 = (uint2(_14262) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14317 = _14315.y;
                    uint _14321 = _14315.x + (_14317 * 1664525u);
                    uint2 _39783 = uint2(_14321, _14317 + (_14321 * 1664525u));
                    uint2 _14334 = _39783 ^ (_39783 >> uint2(16u));
                    uint _14336 = _14334.y;
                    uint _14340 = _14334.x + (_14336 * 1664525u);
                    uint2 _39784 = uint2(_14340, _14336 + (_14340 * 1664525u));
                    uint2 _14353 = _39784 ^ (_39784 >> uint2(16u));
                    uint2 _14367 = (uint2(_14262 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14369 = _14367.y;
                    uint _14373 = _14367.x + (_14369 * 1664525u);
                    uint2 _39785 = uint2(_14373, _14369 + (_14373 * 1664525u));
                    uint2 _14386 = _39785 ^ (_39785 >> uint2(16u));
                    uint _14388 = _14386.y;
                    uint _14392 = _14386.x + (_14388 * 1664525u);
                    uint2 _39786 = uint2(_14392, _14388 + (_14392 * 1664525u));
                    uint2 _14405 = _39786 ^ (_39786 >> uint2(16u));
                    uint2 _14419 = (uint2(_14262 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14421 = _14419.y;
                    uint _14425 = _14419.x + (_14421 * 1664525u);
                    uint2 _39787 = uint2(_14425, _14421 + (_14425 * 1664525u));
                    uint2 _14438 = _39787 ^ (_39787 >> uint2(16u));
                    uint _14440 = _14438.y;
                    uint _14444 = _14438.x + (_14440 * 1664525u);
                    uint2 _39788 = uint2(_14444, _14440 + (_14444 * 1664525u));
                    uint2 _14457 = _39788 ^ (_39788 >> uint2(16u));
                    uint2 _14471 = (uint2(_14262 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14473 = _14471.y;
                    uint _14477 = _14471.x + (_14473 * 1664525u);
                    uint2 _39789 = uint2(_14477, _14473 + (_14477 * 1664525u));
                    uint2 _14490 = _39789 ^ (_39789 >> uint2(16u));
                    uint _14492 = _14490.y;
                    uint _14496 = _14490.x + (_14492 * 1664525u);
                    uint2 _39790 = uint2(_14496, _14492 + (_14496 * 1664525u));
                    uint2 _14509 = _39790 ^ (_39790 >> uint2(16u));
                    float _14297 = _14270.x;
                    float2 _12102 = (_5122._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _14529 = fract(_12102);
                    int2 _14532 = int2(floor(_12102));
                    float2 _14540 = (_14529 * _14529) * (float2(3.0) - (_14529 * 2.0));
                    uint2 _14585 = (uint2(_14532) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14587 = _14585.y;
                    uint _14591 = _14585.x + (_14587 * 1664525u);
                    uint2 _39791 = uint2(_14591, _14587 + (_14591 * 1664525u));
                    uint2 _14604 = _39791 ^ (_39791 >> uint2(16u));
                    uint _14606 = _14604.y;
                    uint _14610 = _14604.x + (_14606 * 1664525u);
                    uint2 _39792 = uint2(_14610, _14606 + (_14610 * 1664525u));
                    uint2 _14623 = _39792 ^ (_39792 >> uint2(16u));
                    uint2 _14637 = (uint2(_14532 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14639 = _14637.y;
                    uint _14643 = _14637.x + (_14639 * 1664525u);
                    uint2 _39793 = uint2(_14643, _14639 + (_14643 * 1664525u));
                    uint2 _14656 = _39793 ^ (_39793 >> uint2(16u));
                    uint _14658 = _14656.y;
                    uint _14662 = _14656.x + (_14658 * 1664525u);
                    uint2 _39794 = uint2(_14662, _14658 + (_14662 * 1664525u));
                    uint2 _14675 = _39794 ^ (_39794 >> uint2(16u));
                    uint2 _14689 = (uint2(_14532 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14691 = _14689.y;
                    uint _14695 = _14689.x + (_14691 * 1664525u);
                    uint2 _39795 = uint2(_14695, _14691 + (_14695 * 1664525u));
                    uint2 _14708 = _39795 ^ (_39795 >> uint2(16u));
                    uint _14710 = _14708.y;
                    uint _14714 = _14708.x + (_14710 * 1664525u);
                    uint2 _39796 = uint2(_14714, _14710 + (_14714 * 1664525u));
                    uint2 _14727 = _39796 ^ (_39796 >> uint2(16u));
                    uint2 _14741 = (uint2(_14532 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14743 = _14741.y;
                    uint _14747 = _14741.x + (_14743 * 1664525u);
                    uint2 _39797 = uint2(_14747, _14743 + (_14747 * 1664525u));
                    uint2 _14760 = _39797 ^ (_39797 >> uint2(16u));
                    uint _14762 = _14760.y;
                    uint _14766 = _14760.x + (_14762 * 1664525u);
                    uint2 _39798 = uint2(_14766, _14762 + (_14766 * 1664525u));
                    uint2 _14779 = _39798 ^ (_39798 >> uint2(16u));
                    float _14567 = _14540.x;
                    float2 _12108 = (_5122._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _14799 = fract(_12108);
                    int2 _14802 = int2(floor(_12108));
                    float2 _14810 = (_14799 * _14799) * (float2(3.0) - (_14799 * 2.0));
                    uint2 _14855 = (uint2(_14802) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14857 = _14855.y;
                    uint _14861 = _14855.x + (_14857 * 1664525u);
                    uint2 _39799 = uint2(_14861, _14857 + (_14861 * 1664525u));
                    uint2 _14874 = _39799 ^ (_39799 >> uint2(16u));
                    uint _14876 = _14874.y;
                    uint _14880 = _14874.x + (_14876 * 1664525u);
                    uint2 _39800 = uint2(_14880, _14876 + (_14880 * 1664525u));
                    uint2 _14893 = _39800 ^ (_39800 >> uint2(16u));
                    uint2 _14907 = (uint2(_14802 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14909 = _14907.y;
                    uint _14913 = _14907.x + (_14909 * 1664525u);
                    uint2 _39801 = uint2(_14913, _14909 + (_14913 * 1664525u));
                    uint2 _14926 = _39801 ^ (_39801 >> uint2(16u));
                    uint _14928 = _14926.y;
                    uint _14932 = _14926.x + (_14928 * 1664525u);
                    uint2 _39802 = uint2(_14932, _14928 + (_14932 * 1664525u));
                    uint2 _14945 = _39802 ^ (_39802 >> uint2(16u));
                    uint2 _14959 = (uint2(_14802 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14961 = _14959.y;
                    uint _14965 = _14959.x + (_14961 * 1664525u);
                    uint2 _39803 = uint2(_14965, _14961 + (_14965 * 1664525u));
                    uint2 _14978 = _39803 ^ (_39803 >> uint2(16u));
                    uint _14980 = _14978.y;
                    uint _14984 = _14978.x + (_14980 * 1664525u);
                    uint2 _39804 = uint2(_14984, _14980 + (_14984 * 1664525u));
                    uint2 _14997 = _39804 ^ (_39804 >> uint2(16u));
                    uint2 _15011 = (uint2(_14802 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15013 = _15011.y;
                    uint _15017 = _15011.x + (_15013 * 1664525u);
                    uint2 _39805 = uint2(_15017, _15013 + (_15017 * 1664525u));
                    uint2 _15030 = _39805 ^ (_39805 >> uint2(16u));
                    uint _15032 = _15030.y;
                    uint _15036 = _15030.x + (_15032 * 1664525u);
                    uint2 _39806 = uint2(_15036, _15032 + (_15036 * 1664525u));
                    uint2 _15049 = _39806 ^ (_39806 >> uint2(16u));
                    float _14837 = _14810.x;
                    float _12125 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_12070))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _11950))) * _12073) * _11955) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_14623.x ^ _14623.y) >> 8u) * 5.9604644775390625e-08, float((_14675.x ^ _14675.y) >> 8u) * 5.9604644775390625e-08, _14567), mix(float((_14727.x ^ _14727.y) >> 8u) * 5.9604644775390625e-08, float((_14779.x ^ _14779.y) >> 8u) * 5.9604644775390625e-08, _14567), _14540.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_14893.x ^ _14893.y) >> 8u) * 5.9604644775390625e-08, float((_14945.x ^ _14945.y) >> 8u) * 5.9604644775390625e-08, _14837), mix(float((_14997.x ^ _14997.y) >> 8u) * 5.9604644775390625e-08, float((_15049.x ^ _15049.y) >> 8u) * 5.9604644775390625e-08, _14837), _14810.y)));
                    float3 _12130 = (_13904 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1204.sample(_1204Smplr, float2(_13952.x, _13952.y / _13928), gradient2d(_13915 * _13966, _13917 * _13966)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_12070 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_12070 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_14353.x ^ _14353.y) >> 8u) * 5.9604644775390625e-08, float((_14405.x ^ _14405.y) >> 8u) * 5.9604644775390625e-08, _14297), mix(float((_14457.x ^ _14457.y) >> 8u) * 5.9604644775390625e-08, float((_14509.x ^ _14509.y) >> 8u) * 5.9604644775390625e-08, _14297), _14270.y))) * _12073) * _11955)));
                    float3 _12137 = mix(_12130, _12130 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _12125));
                    float3 _12144 = mix(_12137, _12137 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_11979 * 0.89999997615814208984375));
                    float _12151 = _11844.x;
                    float _12152 = step(0.0, _12151);
                    float _12155 = step(_12151, 1.0);
                    float _12158 = _11844.y;
                    float _12159 = step(0.0, _12158);
                    float _12163 = step(_12158, 1.0);
                    float _12166 = fast::max(_11955 * 0.949999988079071044921875, _11979 * 0.550000011920928955078125) * (((_12152 * _12155) * _12159) * _12163);
                    float3 _38361;
                    float _38362;
                    if ((floor((float(int2(_1204.get_width(), _1204.get_height()).y) / float(int2(_1204.get_width(), _1204.get_height()).x)) + 0.5) > 2.5) && (_11922 > 0.00999999977648258209228515625))
                    {
                        float _12191 = ((mix(mix(_38353, _38355, _11884), mix(_38357, _38359, _11884), _11894) - 128.0) * 0.25) + (0.300000011920928955078125 * _11935);
                        float _12194 = fast::max(fwidth(_12191), 0.0199999995529651641845703125);
                        float _12219 = ((((smoothstep(-_12194, _12194, _12191) * smoothstep(0.0199999995529651641845703125, 0.25, _11922)) * _12152) * _12155) * _12159) * _12163;
                        float2 _12223 = (_5122._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                        float2 _15065 = dfdx(_12223);
                        float2 _15067 = dfdy(_12223);
                        float2 _15071 = float2(int2(_1204.get_width(), _1204.get_height()));
                        float _15075 = _15071.x;
                        float _15078 = floor((_15071.y / _15075) + 0.5);
                        float _15094 = (0.5 * exp2(log2(fast::max(fast::max(length(_15065), length(_15067)) * _15075, 1.0)))) / _15075;
                        float2 _15102 = fast::clamp(fract(_12223), float2(_15094), float2(1.0 - _15094));
                        float2 _15116 = float2(1.0, 1.0 / _15078);
                        float2 _12233 = (_11988 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                        float2 _15135 = dfdx(_12233);
                        float2 _15137 = dfdy(_12233);
                        float2 _15141 = float2(int2(_1204.get_width(), _1204.get_height()));
                        float _15145 = _15141.x;
                        float _15148 = floor((_15141.y / _15145) + 0.5);
                        float _15164 = (0.5 * exp2(log2(fast::max(fast::max(length(_15135), length(_15137)) * _15145, 1.0)))) / _15145;
                        float2 _15172 = fast::clamp(fract(_12233), float2(_15164), float2(1.0 - _15164));
                        float2 _15186 = float2(1.0, 1.0 / _15148);
                        _38362 = fast::max(_12166 * (1.0 - _12219), _12219 * 0.9700000286102294921875);
                        _38361 = mix(_12144, (_1204.sample(_1204Smplr, float2(_15102.x, (_15102.y + 2.0) / _15078), gradient2d(_15065 * _15116, _15067 * _15116)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1204.sample(_1204Smplr, float2(_15172.x, (_15172.y + 2.0) / _15148), gradient2d(_15135 * _15186, _15137 * _15186)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1080._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12219));
                    }
                    else
                    {
                        _38362 = _12166;
                        _38361 = _12144;
                    }
                    float _12262 = _11896.w * 63.75;
                    float2 _12266 = (_5122._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _15209 = fract(_12266);
                    int2 _15212 = int2(floor(_12266));
                    float2 _15220 = (_15209 * _15209) * (float2(3.0) - (_15209 * 2.0));
                    uint2 _15265 = (uint2(_15212) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15267 = _15265.y;
                    uint _15271 = _15265.x + (_15267 * 1664525u);
                    uint2 _39807 = uint2(_15271, _15267 + (_15271 * 1664525u));
                    uint2 _15284 = _39807 ^ (_39807 >> uint2(16u));
                    uint _15286 = _15284.y;
                    uint _15290 = _15284.x + (_15286 * 1664525u);
                    uint2 _39808 = uint2(_15290, _15286 + (_15290 * 1664525u));
                    uint2 _15303 = _39808 ^ (_39808 >> uint2(16u));
                    uint2 _15317 = (uint2(_15212 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15319 = _15317.y;
                    uint _15323 = _15317.x + (_15319 * 1664525u);
                    uint2 _39809 = uint2(_15323, _15319 + (_15323 * 1664525u));
                    uint2 _15336 = _39809 ^ (_39809 >> uint2(16u));
                    uint _15338 = _15336.y;
                    uint _15342 = _15336.x + (_15338 * 1664525u);
                    uint2 _39810 = uint2(_15342, _15338 + (_15342 * 1664525u));
                    uint2 _15355 = _39810 ^ (_39810 >> uint2(16u));
                    uint2 _15369 = (uint2(_15212 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15371 = _15369.y;
                    uint _15375 = _15369.x + (_15371 * 1664525u);
                    uint2 _39811 = uint2(_15375, _15371 + (_15375 * 1664525u));
                    uint2 _15388 = _39811 ^ (_39811 >> uint2(16u));
                    uint _15390 = _15388.y;
                    uint _15394 = _15388.x + (_15390 * 1664525u);
                    uint2 _39812 = uint2(_15394, _15390 + (_15394 * 1664525u));
                    uint2 _15407 = _39812 ^ (_39812 >> uint2(16u));
                    uint2 _15421 = (uint2(_15212 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15423 = _15421.y;
                    uint _15427 = _15421.x + (_15423 * 1664525u);
                    uint2 _39813 = uint2(_15427, _15423 + (_15427 * 1664525u));
                    uint2 _15440 = _39813 ^ (_39813 >> uint2(16u));
                    uint _15442 = _15440.y;
                    uint _15446 = _15440.x + (_15442 * 1664525u);
                    uint2 _39814 = uint2(_15446, _15442 + (_15446 * 1664525u));
                    uint2 _15459 = _39814 ^ (_39814 >> uint2(16u));
                    float _15247 = _15220.x;
                    float _12269 = (mix(mix(float((_15303.x ^ _15303.y) >> 8u) * 5.9604644775390625e-08, float((_15355.x ^ _15355.y) >> 8u) * 5.9604644775390625e-08, _15247), mix(float((_15407.x ^ _15407.y) >> 8u) * 5.9604644775390625e-08, float((_15459.x ^ _15459.y) >> 8u) * 5.9604644775390625e-08, _15247), _15220.y) - 0.5) * 1.60000002384185791015625;
                    float _12280 = (1.0 - smoothstep(1.0 + _12269, 3.0 + _12269, _12262)) * (1.0 - step(60.0, _12262));
                    float3 _12292 = fast::normalize(_5122._m1);
                    float2 _12296 = (_5122._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _15479 = fract(_12296);
                    int2 _15482 = int2(floor(_12296));
                    float2 _15490 = (_15479 * _15479) * (float2(3.0) - (_15479 * 2.0));
                    uint2 _15535 = (uint2(_15482) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15537 = _15535.y;
                    uint _15541 = _15535.x + (_15537 * 1664525u);
                    uint2 _39815 = uint2(_15541, _15537 + (_15541 * 1664525u));
                    uint2 _15554 = _39815 ^ (_39815 >> uint2(16u));
                    uint _15556 = _15554.y;
                    uint _15560 = _15554.x + (_15556 * 1664525u);
                    uint2 _39816 = uint2(_15560, _15556 + (_15560 * 1664525u));
                    uint2 _15573 = _39816 ^ (_39816 >> uint2(16u));
                    uint2 _15587 = (uint2(_15482 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15589 = _15587.y;
                    uint _15593 = _15587.x + (_15589 * 1664525u);
                    uint2 _39817 = uint2(_15593, _15589 + (_15593 * 1664525u));
                    uint2 _15606 = _39817 ^ (_39817 >> uint2(16u));
                    uint _15608 = _15606.y;
                    uint _15612 = _15606.x + (_15608 * 1664525u);
                    uint2 _39818 = uint2(_15612, _15608 + (_15612 * 1664525u));
                    uint2 _15625 = _39818 ^ (_39818 >> uint2(16u));
                    uint2 _15639 = (uint2(_15482 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15641 = _15639.y;
                    uint _15645 = _15639.x + (_15641 * 1664525u);
                    uint2 _39819 = uint2(_15645, _15641 + (_15645 * 1664525u));
                    uint2 _15658 = _39819 ^ (_39819 >> uint2(16u));
                    uint _15660 = _15658.y;
                    uint _15664 = _15658.x + (_15660 * 1664525u);
                    uint2 _39820 = uint2(_15664, _15660 + (_15664 * 1664525u));
                    uint2 _15677 = _39820 ^ (_39820 >> uint2(16u));
                    uint2 _15691 = (uint2(_15482 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15693 = _15691.y;
                    uint _15697 = _15691.x + (_15693 * 1664525u);
                    uint2 _39821 = uint2(_15697, _15693 + (_15697 * 1664525u));
                    uint2 _15710 = _39821 ^ (_39821 >> uint2(16u));
                    uint _15712 = _15710.y;
                    uint _15716 = _15710.x + (_15712 * 1664525u);
                    uint2 _39822 = uint2(_15716, _15712 + (_15716 * 1664525u));
                    uint2 _15729 = _39822 ^ (_39822 >> uint2(16u));
                    float _15517 = _15490.x;
                    float2 _12303 = (_5122._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _15749 = fract(_12303);
                    int2 _15752 = int2(floor(_12303));
                    float2 _15760 = (_15749 * _15749) * (float2(3.0) - (_15749 * 2.0));
                    uint2 _15805 = (uint2(_15752) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15807 = _15805.y;
                    uint _15811 = _15805.x + (_15807 * 1664525u);
                    uint2 _39823 = uint2(_15811, _15807 + (_15811 * 1664525u));
                    uint2 _15824 = _39823 ^ (_39823 >> uint2(16u));
                    uint _15826 = _15824.y;
                    uint _15830 = _15824.x + (_15826 * 1664525u);
                    uint2 _39824 = uint2(_15830, _15826 + (_15830 * 1664525u));
                    uint2 _15843 = _39824 ^ (_39824 >> uint2(16u));
                    uint2 _15857 = (uint2(_15752 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15859 = _15857.y;
                    uint _15863 = _15857.x + (_15859 * 1664525u);
                    uint2 _39825 = uint2(_15863, _15859 + (_15863 * 1664525u));
                    uint2 _15876 = _39825 ^ (_39825 >> uint2(16u));
                    uint _15878 = _15876.y;
                    uint _15882 = _15876.x + (_15878 * 1664525u);
                    uint2 _39826 = uint2(_15882, _15878 + (_15882 * 1664525u));
                    uint2 _15895 = _39826 ^ (_39826 >> uint2(16u));
                    uint2 _15909 = (uint2(_15752 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15911 = _15909.y;
                    uint _15915 = _15909.x + (_15911 * 1664525u);
                    uint2 _39827 = uint2(_15915, _15911 + (_15915 * 1664525u));
                    uint2 _15928 = _39827 ^ (_39827 >> uint2(16u));
                    uint _15930 = _15928.y;
                    uint _15934 = _15928.x + (_15930 * 1664525u);
                    uint2 _39828 = uint2(_15934, _15930 + (_15934 * 1664525u));
                    uint2 _15947 = _39828 ^ (_39828 >> uint2(16u));
                    uint2 _15961 = (uint2(_15752 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15963 = _15961.y;
                    uint _15967 = _15961.x + (_15963 * 1664525u);
                    uint2 _39829 = uint2(_15967, _15963 + (_15967 * 1664525u));
                    uint2 _15980 = _39829 ^ (_39829 >> uint2(16u));
                    uint _15982 = _15980.y;
                    uint _15986 = _15980.x + (_15982 * 1664525u);
                    uint2 _39830 = uint2(_15986, _15982 + (_15986 * 1664525u));
                    uint2 _15999 = _39830 ^ (_39830 >> uint2(16u));
                    float _15787 = _15760.x;
                    float2 _12311 = (_5122._m0.xy * 9.0) + float2(71.0);
                    float2 _16019 = fract(_12311);
                    int2 _16022 = int2(floor(_12311));
                    float2 _16030 = (_16019 * _16019) * (float2(3.0) - (_16019 * 2.0));
                    uint2 _16075 = (uint2(_16022) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16077 = _16075.y;
                    uint _16081 = _16075.x + (_16077 * 1664525u);
                    uint2 _39831 = uint2(_16081, _16077 + (_16081 * 1664525u));
                    uint2 _16094 = _39831 ^ (_39831 >> uint2(16u));
                    uint _16096 = _16094.y;
                    uint _16100 = _16094.x + (_16096 * 1664525u);
                    uint2 _39832 = uint2(_16100, _16096 + (_16100 * 1664525u));
                    uint2 _16113 = _39832 ^ (_39832 >> uint2(16u));
                    uint2 _16127 = (uint2(_16022 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16129 = _16127.y;
                    uint _16133 = _16127.x + (_16129 * 1664525u);
                    uint2 _39833 = uint2(_16133, _16129 + (_16133 * 1664525u));
                    uint2 _16146 = _39833 ^ (_39833 >> uint2(16u));
                    uint _16148 = _16146.y;
                    uint _16152 = _16146.x + (_16148 * 1664525u);
                    uint2 _39834 = uint2(_16152, _16148 + (_16152 * 1664525u));
                    uint2 _16165 = _39834 ^ (_39834 >> uint2(16u));
                    uint2 _16179 = (uint2(_16022 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16181 = _16179.y;
                    uint _16185 = _16179.x + (_16181 * 1664525u);
                    uint2 _39835 = uint2(_16185, _16181 + (_16185 * 1664525u));
                    uint2 _16198 = _39835 ^ (_39835 >> uint2(16u));
                    uint _16200 = _16198.y;
                    uint _16204 = _16198.x + (_16200 * 1664525u);
                    uint2 _39836 = uint2(_16204, _16200 + (_16204 * 1664525u));
                    uint2 _16217 = _39836 ^ (_39836 >> uint2(16u));
                    uint2 _16231 = (uint2(_16022 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16233 = _16231.y;
                    uint _16237 = _16231.x + (_16233 * 1664525u);
                    uint2 _39837 = uint2(_16237, _16233 + (_16237 * 1664525u));
                    uint2 _16250 = _39837 ^ (_39837 >> uint2(16u));
                    uint _16252 = _16250.y;
                    uint _16256 = _16250.x + (_16252 * 1664525u);
                    uint2 _39838 = uint2(_16256, _16252 + (_16256 * 1664525u));
                    uint2 _16269 = _39838 ^ (_39838 >> uint2(16u));
                    float _16057 = _16030.x;
                    float _12315 = (((mix(mix(float((_15573.x ^ _15573.y) >> 8u) * 5.9604644775390625e-08, float((_15625.x ^ _15625.y) >> 8u) * 5.9604644775390625e-08, _15517), mix(float((_15677.x ^ _15677.y) >> 8u) * 5.9604644775390625e-08, float((_15729.x ^ _15729.y) >> 8u) * 5.9604644775390625e-08, _15517), _15490.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_15843.x ^ _15843.y) >> 8u) * 5.9604644775390625e-08, float((_15895.x ^ _15895.y) >> 8u) * 5.9604644775390625e-08, _15787), mix(float((_15947.x ^ _15947.y) >> 8u) * 5.9604644775390625e-08, float((_15999.x ^ _15999.y) >> 8u) * 5.9604644775390625e-08, _15787), _15760.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_16113.x ^ _16113.y) >> 8u) * 5.9604644775390625e-08, float((_16165.x ^ _16165.y) >> 8u) * 5.9604644775390625e-08, _16057), mix(float((_16217.x ^ _16217.y) >> 8u) * 5.9604644775390625e-08, float((_16269.x ^ _16269.y) >> 8u) * 5.9604644775390625e-08, _16057), _16030.y) - 0.5) * 0.02999999932944774627685546875);
                    float _12318 = _12292.z;
                    float _12321 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _12318 + fast::clamp(_12315, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _12325 = powr(abs(_12292.xy), float2(4.0));
                    float2 _12334 = _12325 / float2((_12325.x + _12325.y) + 9.9999997473787516355514526367188e-05);
                    float _12340 = _12334.x;
                    float _12341 = mix(_5122._m0.y, _5122._m0.x, _12340);
                    float2 _12352 = float2(_5122._m0.xz);
                    float2 _12353 = _12352 * 0.20000000298023223876953125;
                    float2 _16285 = dfdx(_12353);
                    float2 _16287 = dfdy(_12353);
                    float2 _16291 = float2(int2(_1204.get_width(), _1204.get_height()));
                    float _16295 = _16291.x;
                    float _16298 = floor((_16291.y / _16295) + 0.5);
                    float _16314 = (0.5 * exp2(log2(fast::max(fast::max(length(_16285), length(_16287)) * _16295, 1.0)))) / _16295;
                    float2 _16322 = fast::clamp(fract(_12353), float2(_16314), float2(1.0 - _16314));
                    float2 _16336 = float2(1.0, 1.0 / _16298);
                    float2 _12359 = float2(_5122._m0.yz);
                    float2 _12360 = _12359 * 0.20000000298023223876953125;
                    float2 _16355 = dfdx(_12360);
                    float2 _16357 = dfdy(_12360);
                    float2 _16361 = float2(int2(_1204.get_width(), _1204.get_height()));
                    float _16365 = _16361.x;
                    float _16368 = floor((_16361.y / _16365) + 0.5);
                    float _16384 = (0.5 * exp2(log2(fast::max(fast::max(length(_16355), length(_16357)) * _16365, 1.0)))) / _16365;
                    float2 _16392 = fast::clamp(fract(_12360), float2(_16384), float2(1.0 - _16384));
                    float2 _16406 = float2(1.0, 1.0 / _16368);
                    float3 _12364 = float3(_12340);
                    float2 _12367 = _5122._m0.xy * 0.20000000298023223876953125;
                    float2 _16425 = dfdx(_12367);
                    float2 _16427 = dfdy(_12367);
                    float2 _16431 = float2(int2(_1204.get_width(), _1204.get_height()));
                    float _16435 = _16431.x;
                    float _16438 = floor((_16431.y / _16435) + 0.5);
                    float _16454 = (0.5 * exp2(log2(fast::max(fast::max(length(_16425), length(_16427)) * _16435, 1.0)))) / _16435;
                    float2 _16462 = fast::clamp(fract(_12367), float2(_16454), float2(1.0 - _16454));
                    float2 _16476 = float2(1.0, 1.0 / _16438);
                    float3 _12370 = float3(smoothstep(0.5, 0.800000011920928955078125, _12318));
                    float2 _12379 = (_12352 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16495 = dfdx(_12379);
                    float2 _16497 = dfdy(_12379);
                    float2 _16501 = float2(int2(_1204.get_width(), _1204.get_height()));
                    float _16505 = _16501.x;
                    float _16508 = floor((_16501.y / _16505) + 0.5);
                    float _16524 = (0.5 * exp2(log2(fast::max(fast::max(length(_16495), length(_16497)) * _16505, 1.0)))) / _16505;
                    float2 _16532 = fast::clamp(fract(_12379), float2(_16524), float2(1.0 - _16524));
                    float2 _16546 = float2(1.0, 1.0 / _16508);
                    float2 _12388 = (_12359 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16565 = dfdx(_12388);
                    float2 _16567 = dfdy(_12388);
                    float2 _16571 = float2(int2(_1204.get_width(), _1204.get_height()));
                    float _16575 = _16571.x;
                    float _16578 = floor((_16571.y / _16575) + 0.5);
                    float _16594 = (0.5 * exp2(log2(fast::max(fast::max(length(_16565), length(_16567)) * _16575, 1.0)))) / _16575;
                    float2 _16602 = fast::clamp(fract(_12388), float2(_16594), float2(1.0 - _16594));
                    float2 _16616 = float2(1.0, 1.0 / _16578);
                    float2 _12397 = (_5122._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16635 = dfdx(_12397);
                    float2 _16637 = dfdy(_12397);
                    float2 _16641 = float2(int2(_1204.get_width(), _1204.get_height()));
                    float _16645 = _16641.x;
                    float _16648 = floor((_16641.y / _16645) + 0.5);
                    float _16664 = (0.5 * exp2(log2(fast::max(fast::max(length(_16635), length(_16637)) * _16645, 1.0)))) / _16645;
                    float2 _16672 = fast::clamp(fract(_12397), float2(_16664), float2(1.0 - _16664));
                    float2 _16686 = float2(1.0, 1.0 / _16648);
                    float2 _12405 = (_5122._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _16709 = fract(_12405);
                    int2 _16712 = int2(floor(_12405));
                    float2 _16720 = (_16709 * _16709) * (float2(3.0) - (_16709 * 2.0));
                    uint2 _16765 = (uint2(_16712) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16767 = _16765.y;
                    uint _16771 = _16765.x + (_16767 * 1664525u);
                    uint2 _39839 = uint2(_16771, _16767 + (_16771 * 1664525u));
                    uint2 _16784 = _39839 ^ (_39839 >> uint2(16u));
                    uint _16786 = _16784.y;
                    uint _16790 = _16784.x + (_16786 * 1664525u);
                    uint2 _39840 = uint2(_16790, _16786 + (_16790 * 1664525u));
                    uint2 _16803 = _39840 ^ (_39840 >> uint2(16u));
                    uint2 _16817 = (uint2(_16712 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16819 = _16817.y;
                    uint _16823 = _16817.x + (_16819 * 1664525u);
                    uint2 _39841 = uint2(_16823, _16819 + (_16823 * 1664525u));
                    uint2 _16836 = _39841 ^ (_39841 >> uint2(16u));
                    uint _16838 = _16836.y;
                    uint _16842 = _16836.x + (_16838 * 1664525u);
                    uint2 _39842 = uint2(_16842, _16838 + (_16842 * 1664525u));
                    uint2 _16855 = _39842 ^ (_39842 >> uint2(16u));
                    uint2 _16869 = (uint2(_16712 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16871 = _16869.y;
                    uint _16875 = _16869.x + (_16871 * 1664525u);
                    uint2 _39843 = uint2(_16875, _16871 + (_16875 * 1664525u));
                    uint2 _16888 = _39843 ^ (_39843 >> uint2(16u));
                    uint _16890 = _16888.y;
                    uint _16894 = _16888.x + (_16890 * 1664525u);
                    uint2 _39844 = uint2(_16894, _16890 + (_16894 * 1664525u));
                    uint2 _16907 = _39844 ^ (_39844 >> uint2(16u));
                    uint2 _16921 = (uint2(_16712 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16923 = _16921.y;
                    uint _16927 = _16921.x + (_16923 * 1664525u);
                    uint2 _39845 = uint2(_16927, _16923 + (_16927 * 1664525u));
                    uint2 _16940 = _39845 ^ (_39845 >> uint2(16u));
                    uint _16942 = _16940.y;
                    uint _16946 = _16940.x + (_16942 * 1664525u);
                    uint2 _39846 = uint2(_16946, _16942 + (_16946 * 1664525u));
                    uint2 _16959 = _39846 ^ (_39846 >> uint2(16u));
                    float _16747 = _16720.x;
                    float2 _12418 = (float2(_5122._m0.x + _5122._m0.y, _5122._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _16979 = fract(_12418);
                    int2 _16982 = int2(floor(_12418));
                    float2 _16990 = (_16979 * _16979) * (float2(3.0) - (_16979 * 2.0));
                    uint2 _17035 = (uint2(_16982) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17037 = _17035.y;
                    uint _17041 = _17035.x + (_17037 * 1664525u);
                    uint2 _39847 = uint2(_17041, _17037 + (_17041 * 1664525u));
                    uint2 _17054 = _39847 ^ (_39847 >> uint2(16u));
                    uint _17056 = _17054.y;
                    uint _17060 = _17054.x + (_17056 * 1664525u);
                    uint2 _39848 = uint2(_17060, _17056 + (_17060 * 1664525u));
                    uint2 _17073 = _39848 ^ (_39848 >> uint2(16u));
                    uint2 _17087 = (uint2(_16982 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17089 = _17087.y;
                    uint _17093 = _17087.x + (_17089 * 1664525u);
                    uint2 _39849 = uint2(_17093, _17089 + (_17093 * 1664525u));
                    uint2 _17106 = _39849 ^ (_39849 >> uint2(16u));
                    uint _17108 = _17106.y;
                    uint _17112 = _17106.x + (_17108 * 1664525u);
                    uint2 _39850 = uint2(_17112, _17108 + (_17112 * 1664525u));
                    uint2 _17125 = _39850 ^ (_39850 >> uint2(16u));
                    uint2 _17139 = (uint2(_16982 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17141 = _17139.y;
                    uint _17145 = _17139.x + (_17141 * 1664525u);
                    uint2 _39851 = uint2(_17145, _17141 + (_17145 * 1664525u));
                    uint2 _17158 = _39851 ^ (_39851 >> uint2(16u));
                    uint _17160 = _17158.y;
                    uint _17164 = _17158.x + (_17160 * 1664525u);
                    uint2 _39852 = uint2(_17164, _17160 + (_17164 * 1664525u));
                    uint2 _17177 = _39852 ^ (_39852 >> uint2(16u));
                    uint2 _17191 = (uint2(_16982 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17193 = _17191.y;
                    uint _17197 = _17191.x + (_17193 * 1664525u);
                    uint2 _39853 = uint2(_17197, _17193 + (_17197 * 1664525u));
                    uint2 _17210 = _39853 ^ (_39853 >> uint2(16u));
                    uint _17212 = _17210.y;
                    uint _17216 = _17210.x + (_17212 * 1664525u);
                    uint2 _39854 = uint2(_17216, _17212 + (_17216 * 1664525u));
                    uint2 _17229 = _39854 ^ (_39854 >> uint2(16u));
                    float _17017 = _16990.x;
                    float2 _12441 = float2(_12341 * 0.17000000178813934326171875, _5122._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _17249 = fract(_12441);
                    int2 _17252 = int2(floor(_12441));
                    float2 _17260 = (_17249 * _17249) * (float2(3.0) - (_17249 * 2.0));
                    uint2 _17305 = (uint2(_17252) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17307 = _17305.y;
                    uint _17311 = _17305.x + (_17307 * 1664525u);
                    uint2 _39855 = uint2(_17311, _17307 + (_17311 * 1664525u));
                    uint2 _17324 = _39855 ^ (_39855 >> uint2(16u));
                    uint _17326 = _17324.y;
                    uint _17330 = _17324.x + (_17326 * 1664525u);
                    uint2 _39856 = uint2(_17330, _17326 + (_17330 * 1664525u));
                    uint2 _17343 = _39856 ^ (_39856 >> uint2(16u));
                    uint2 _17357 = (uint2(_17252 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17359 = _17357.y;
                    uint _17363 = _17357.x + (_17359 * 1664525u);
                    uint2 _39857 = uint2(_17363, _17359 + (_17363 * 1664525u));
                    uint2 _17376 = _39857 ^ (_39857 >> uint2(16u));
                    uint _17378 = _17376.y;
                    uint _17382 = _17376.x + (_17378 * 1664525u);
                    uint2 _39858 = uint2(_17382, _17378 + (_17382 * 1664525u));
                    uint2 _17395 = _39858 ^ (_39858 >> uint2(16u));
                    uint2 _17409 = (uint2(_17252 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17411 = _17409.y;
                    uint _17415 = _17409.x + (_17411 * 1664525u);
                    uint2 _39859 = uint2(_17415, _17411 + (_17415 * 1664525u));
                    uint2 _17428 = _39859 ^ (_39859 >> uint2(16u));
                    uint _17430 = _17428.y;
                    uint _17434 = _17428.x + (_17430 * 1664525u);
                    uint2 _39860 = uint2(_17434, _17430 + (_17434 * 1664525u));
                    uint2 _17447 = _39860 ^ (_39860 >> uint2(16u));
                    uint2 _17461 = (uint2(_17252 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17463 = _17461.y;
                    uint _17467 = _17461.x + (_17463 * 1664525u);
                    uint2 _39861 = uint2(_17467, _17463 + (_17467 * 1664525u));
                    uint2 _17480 = _39861 ^ (_39861 >> uint2(16u));
                    uint _17482 = _17480.y;
                    uint _17486 = _17480.x + (_17482 * 1664525u);
                    uint2 _39862 = uint2(_17486, _17482 + (_17486 * 1664525u));
                    uint2 _17499 = _39862 ^ (_39862 >> uint2(16u));
                    float _17287 = _17260.x;
                    float2 _12452 = float2(_12341 * 0.300000011920928955078125, 3.0);
                    float2 _17519 = fract(_12452);
                    int2 _17522 = int2(floor(_12452));
                    float2 _17530 = (_17519 * _17519) * (float2(3.0) - (_17519 * 2.0));
                    uint2 _17575 = (uint2(_17522) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17577 = _17575.y;
                    uint _17581 = _17575.x + (_17577 * 1664525u);
                    uint2 _39863 = uint2(_17581, _17577 + (_17581 * 1664525u));
                    uint2 _17594 = _39863 ^ (_39863 >> uint2(16u));
                    uint _17596 = _17594.y;
                    uint _17600 = _17594.x + (_17596 * 1664525u);
                    uint2 _39864 = uint2(_17600, _17596 + (_17600 * 1664525u));
                    uint2 _17613 = _39864 ^ (_39864 >> uint2(16u));
                    uint2 _17627 = (uint2(_17522 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17629 = _17627.y;
                    uint _17633 = _17627.x + (_17629 * 1664525u);
                    uint2 _39865 = uint2(_17633, _17629 + (_17633 * 1664525u));
                    uint2 _17646 = _39865 ^ (_39865 >> uint2(16u));
                    uint _17648 = _17646.y;
                    uint _17652 = _17646.x + (_17648 * 1664525u);
                    uint2 _39866 = uint2(_17652, _17648 + (_17652 * 1664525u));
                    uint2 _17665 = _39866 ^ (_39866 >> uint2(16u));
                    uint2 _17679 = (uint2(_17522 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17681 = _17679.y;
                    uint _17685 = _17679.x + (_17681 * 1664525u);
                    uint2 _39867 = uint2(_17685, _17681 + (_17685 * 1664525u));
                    uint2 _17698 = _39867 ^ (_39867 >> uint2(16u));
                    uint _17700 = _17698.y;
                    uint _17704 = _17698.x + (_17700 * 1664525u);
                    uint2 _39868 = uint2(_17704, _17700 + (_17704 * 1664525u));
                    uint2 _17717 = _39868 ^ (_39868 >> uint2(16u));
                    uint2 _17731 = (uint2(_17522 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17733 = _17731.y;
                    uint _17737 = _17731.x + (_17733 * 1664525u);
                    uint2 _39869 = uint2(_17737, _17733 + (_17737 * 1664525u));
                    uint2 _17750 = _39869 ^ (_39869 >> uint2(16u));
                    uint _17752 = _17750.y;
                    uint _17756 = _17750.x + (_17752 * 1664525u);
                    uint2 _39870 = uint2(_17756, _17752 + (_17756 * 1664525u));
                    uint2 _17769 = _39870 ^ (_39870 >> uint2(16u));
                    float _17557 = _17530.x;
                    float _12456 = fract(((_5122._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_17343.x ^ _17343.y) >> 8u) * 5.9604644775390625e-08, float((_17395.x ^ _17395.y) >> 8u) * 5.9604644775390625e-08, _17287), mix(float((_17447.x ^ _17447.y) >> 8u) * 5.9604644775390625e-08, float((_17499.x ^ _17499.y) >> 8u) * 5.9604644775390625e-08, _17287), _17260.y))) + (0.5 * mix(mix(float((_17613.x ^ _17613.y) >> 8u) * 5.9604644775390625e-08, float((_17665.x ^ _17665.y) >> 8u) * 5.9604644775390625e-08, _17557), mix(float((_17717.x ^ _17717.y) >> 8u) * 5.9604644775390625e-08, float((_17769.x ^ _17769.y) >> 8u) * 5.9604644775390625e-08, _17557), _17530.y)));
                    float2 _12465 = float2(_12341 * 0.3300000131130218505859375, _5122._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _17789 = fract(_12465);
                    int2 _17792 = int2(floor(_12465));
                    float2 _17800 = (_17789 * _17789) * (float2(3.0) - (_17789 * 2.0));
                    uint2 _17845 = (uint2(_17792) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17847 = _17845.y;
                    uint _17851 = _17845.x + (_17847 * 1664525u);
                    uint2 _39871 = uint2(_17851, _17847 + (_17851 * 1664525u));
                    uint2 _17864 = _39871 ^ (_39871 >> uint2(16u));
                    uint _17866 = _17864.y;
                    uint _17870 = _17864.x + (_17866 * 1664525u);
                    uint2 _39872 = uint2(_17870, _17866 + (_17870 * 1664525u));
                    uint2 _17883 = _39872 ^ (_39872 >> uint2(16u));
                    uint2 _17897 = (uint2(_17792 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17899 = _17897.y;
                    uint _17903 = _17897.x + (_17899 * 1664525u);
                    uint2 _39873 = uint2(_17903, _17899 + (_17903 * 1664525u));
                    uint2 _17916 = _39873 ^ (_39873 >> uint2(16u));
                    uint _17918 = _17916.y;
                    uint _17922 = _17916.x + (_17918 * 1664525u);
                    uint2 _39874 = uint2(_17922, _17918 + (_17922 * 1664525u));
                    uint2 _17935 = _39874 ^ (_39874 >> uint2(16u));
                    uint2 _17949 = (uint2(_17792 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17951 = _17949.y;
                    uint _17955 = _17949.x + (_17951 * 1664525u);
                    uint2 _39875 = uint2(_17955, _17951 + (_17955 * 1664525u));
                    uint2 _17968 = _39875 ^ (_39875 >> uint2(16u));
                    uint _17970 = _17968.y;
                    uint _17974 = _17968.x + (_17970 * 1664525u);
                    uint2 _39876 = uint2(_17974, _17970 + (_17974 * 1664525u));
                    uint2 _17987 = _39876 ^ (_39876 >> uint2(16u));
                    uint2 _18001 = (uint2(_17792 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18003 = _18001.y;
                    uint _18007 = _18001.x + (_18003 * 1664525u);
                    uint2 _39877 = uint2(_18007, _18003 + (_18007 * 1664525u));
                    uint2 _18020 = _39877 ^ (_39877 >> uint2(16u));
                    uint _18022 = _18020.y;
                    uint _18026 = _18020.x + (_18022 * 1664525u);
                    uint2 _39878 = uint2(_18026, _18022 + (_18026 * 1664525u));
                    uint2 _18039 = _39878 ^ (_39878 >> uint2(16u));
                    float _17827 = _17800.x;
                    float2 _12493 = float2((_12341 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5122._m0.z), _5122._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _18059 = fract(_12493);
                    int2 _18062 = int2(floor(_12493));
                    float2 _18070 = (_18059 * _18059) * (float2(3.0) - (_18059 * 2.0));
                    uint2 _18115 = (uint2(_18062) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18117 = _18115.y;
                    uint _18121 = _18115.x + (_18117 * 1664525u);
                    uint2 _39879 = uint2(_18121, _18117 + (_18121 * 1664525u));
                    uint2 _18134 = _39879 ^ (_39879 >> uint2(16u));
                    uint _18136 = _18134.y;
                    uint _18140 = _18134.x + (_18136 * 1664525u);
                    uint2 _39880 = uint2(_18140, _18136 + (_18140 * 1664525u));
                    uint2 _18153 = _39880 ^ (_39880 >> uint2(16u));
                    uint2 _18167 = (uint2(_18062 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18169 = _18167.y;
                    uint _18173 = _18167.x + (_18169 * 1664525u);
                    uint2 _39881 = uint2(_18173, _18169 + (_18173 * 1664525u));
                    uint2 _18186 = _39881 ^ (_39881 >> uint2(16u));
                    uint _18188 = _18186.y;
                    uint _18192 = _18186.x + (_18188 * 1664525u);
                    uint2 _39882 = uint2(_18192, _18188 + (_18192 * 1664525u));
                    uint2 _18205 = _39882 ^ (_39882 >> uint2(16u));
                    uint2 _18219 = (uint2(_18062 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18221 = _18219.y;
                    uint _18225 = _18219.x + (_18221 * 1664525u);
                    uint2 _39883 = uint2(_18225, _18221 + (_18225 * 1664525u));
                    uint2 _18238 = _39883 ^ (_39883 >> uint2(16u));
                    uint _18240 = _18238.y;
                    uint _18244 = _18238.x + (_18240 * 1664525u);
                    uint2 _39884 = uint2(_18244, _18240 + (_18244 * 1664525u));
                    uint2 _18257 = _39884 ^ (_39884 >> uint2(16u));
                    uint2 _18271 = (uint2(_18062 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18273 = _18271.y;
                    uint _18277 = _18271.x + (_18273 * 1664525u);
                    uint2 _39885 = uint2(_18277, _18273 + (_18277 * 1664525u));
                    uint2 _18290 = _39885 ^ (_39885 >> uint2(16u));
                    uint _18292 = _18290.y;
                    uint _18296 = _18290.x + (_18292 * 1664525u);
                    uint2 _39886 = uint2(_18296, _18292 + (_18296 * 1664525u));
                    uint2 _18309 = _39886 ^ (_39886 >> uint2(16u));
                    float _18097 = _18070.x;
                    float2 _12507 = float2(_12341 * 2.099999904632568359375, _5122._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _18329 = fract(_12507);
                    int2 _18332 = int2(floor(_12507));
                    float2 _18340 = (_18329 * _18329) * (float2(3.0) - (_18329 * 2.0));
                    uint2 _18385 = (uint2(_18332) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18387 = _18385.y;
                    uint _18391 = _18385.x + (_18387 * 1664525u);
                    uint2 _39887 = uint2(_18391, _18387 + (_18391 * 1664525u));
                    uint2 _18404 = _39887 ^ (_39887 >> uint2(16u));
                    uint _18406 = _18404.y;
                    uint _18410 = _18404.x + (_18406 * 1664525u);
                    uint2 _39888 = uint2(_18410, _18406 + (_18410 * 1664525u));
                    uint2 _18423 = _39888 ^ (_39888 >> uint2(16u));
                    uint2 _18437 = (uint2(_18332 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18439 = _18437.y;
                    uint _18443 = _18437.x + (_18439 * 1664525u);
                    uint2 _39889 = uint2(_18443, _18439 + (_18443 * 1664525u));
                    uint2 _18456 = _39889 ^ (_39889 >> uint2(16u));
                    uint _18458 = _18456.y;
                    uint _18462 = _18456.x + (_18458 * 1664525u);
                    uint2 _39890 = uint2(_18462, _18458 + (_18462 * 1664525u));
                    uint2 _18475 = _39890 ^ (_39890 >> uint2(16u));
                    uint2 _18489 = (uint2(_18332 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18491 = _18489.y;
                    uint _18495 = _18489.x + (_18491 * 1664525u);
                    uint2 _39891 = uint2(_18495, _18491 + (_18495 * 1664525u));
                    uint2 _18508 = _39891 ^ (_39891 >> uint2(16u));
                    uint _18510 = _18508.y;
                    uint _18514 = _18508.x + (_18510 * 1664525u);
                    uint2 _39892 = uint2(_18514, _18510 + (_18514 * 1664525u));
                    uint2 _18527 = _39892 ^ (_39892 >> uint2(16u));
                    uint2 _18541 = (uint2(_18332 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18543 = _18541.y;
                    uint _18547 = _18541.x + (_18543 * 1664525u);
                    uint2 _39893 = uint2(_18547, _18543 + (_18547 * 1664525u));
                    uint2 _18560 = _39893 ^ (_39893 >> uint2(16u));
                    uint _18562 = _18560.y;
                    uint _18566 = _18560.x + (_18562 * 1664525u);
                    uint2 _39894 = uint2(_18566, _18562 + (_18566 * 1664525u));
                    uint2 _18579 = _39894 ^ (_39894 >> uint2(16u));
                    float _18367 = _18340.x;
                    float3 _12517 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1204.sample(_1204Smplr, float2(_16322.x, (_16322.y + 1.0) / _16298), gradient2d(_16285 * _16336, _16287 * _16336)).xyz, _1204.sample(_1204Smplr, float2(_16392.x, (_16392.y + 1.0) / _16368), gradient2d(_16355 * _16406, _16357 * _16406)).xyz, _12364), _1204.sample(_1204Smplr, float2(_16462.x, (_16462.y + 1.0) / _16438), gradient2d(_16425 * _16476, _16427 * _16476)).xyz, _12370), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1204.sample(_1204Smplr, float2(_16532.x, (_16532.y + 1.0) / _16508), gradient2d(_16495 * _16546, _16497 * _16546)).xyz, _1204.sample(_1204Smplr, float2(_16602.x, (_16602.y + 1.0) / _16578), gradient2d(_16565 * _16616, _16567 * _16616)).xyz, _12364), _1204.sample(_1204Smplr, float2(_16672.x, (_16672.y + 1.0) / _16648), gradient2d(_16635 * _16686, _16637 * _16686)).xyz, _12370), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _12456) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _12456))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _12456) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_17883.x ^ _17883.y) >> 8u) * 5.9604644775390625e-08, float((_17935.x ^ _17935.y) >> 8u) * 5.9604644775390625e-08, _17827), mix(float((_17987.x ^ _17987.y) >> 8u) * 5.9604644775390625e-08, float((_18039.x ^ _18039.y) >> 8u) * 5.9604644775390625e-08, _17827), _17800.y)))));
                    float _12522 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_18153.x ^ _18153.y) >> 8u) * 5.9604644775390625e-08, float((_18205.x ^ _18205.y) >> 8u) * 5.9604644775390625e-08, _18097), mix(float((_18257.x ^ _18257.y) >> 8u) * 5.9604644775390625e-08, float((_18309.x ^ _18309.y) >> 8u) * 5.9604644775390625e-08, _18097), _18070.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_18423.x ^ _18423.y) >> 8u) * 5.9604644775390625e-08, float((_18475.x ^ _18475.y) >> 8u) * 5.9604644775390625e-08, _18367), mix(float((_18527.x ^ _18527.y) >> 8u) * 5.9604644775390625e-08, float((_18579.x ^ _18579.y) >> 8u) * 5.9604644775390625e-08, _18367), _18340.y) - 0.5))));
                    float _12527 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_16803.x ^ _16803.y) >> 8u) * 5.9604644775390625e-08, float((_16855.x ^ _16855.y) >> 8u) * 5.9604644775390625e-08, _16747), mix(float((_16907.x ^ _16907.y) >> 8u) * 5.9604644775390625e-08, float((_16959.x ^ _16959.y) >> 8u) * 5.9604644775390625e-08, _16747), _16720.y)) + (0.4000000059604644775390625 * mix(mix(float((_17073.x ^ _17073.y) >> 8u) * 5.9604644775390625e-08, float((_17125.x ^ _17125.y) >> 8u) * 5.9604644775390625e-08, _17017), mix(float((_17177.x ^ _17177.y) >> 8u) * 5.9604644775390625e-08, float((_17229.x ^ _17229.y) >> 8u) * 5.9604644775390625e-08, _17017), _16990.y)));
                    float4 _11629 = float4(mix(mix(_38361, _13904 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_12280)), ((_12517 * (1.0 - _12522)) * (0.800000011920928955078125 + _12527)) / fast::max(_1080._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12321)), fast::max(fast::max(_38362, _12280 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _12321))) * select(_5122._m8, _1080._m0, bool4((_1080._m30 & 8) != 0));
                    float4 _38380;
                    if (_11600)
                    {
                        float4 _34933 = _11629;
                        _34933.w = _11629.w * (1.0 - smoothstep(_1080._m23, _1080._m24, _5379));
                        _38380 = _34933;
                    }
                    else
                    {
                        _38380 = _11629;
                    }
                    if ((isunordered(_38380.w, 0.0040000001899898052215576171875) || _38380.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11677 = mix(powr(fast::max((powr(fast::max(_38380.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5440, float3(_1080._m18))) + (_38276 * _1080._m18), float3(0.0)), float3(0.4545454680919647216796875)), _379._m6.xyz, _5493);
                    float3 _38473;
                    if (_5507)
                    {
                        float3 _18612 = fast::normalize(_5122._m0 + _11094);
                        float4 _18646 = _951.sample(_951Smplr, float3(-_18612.x, _18612.yz));
                        float _18669 = fast::max(dot(_18612, _379._m31.xyz), 0.0);
                        float _18673 = 1.0 - abs(_18612.z);
                        float _38472;
                        do
                        {
                            if (_379._m7.z <= 0.0)
                            {
                                _38472 = 0.0;
                                break;
                            }
                            float3 _18728 = fast::normalize(_18612);
                            float _18730 = _18728.z;
                            float _38471;
                            if (_18730 > 0.0)
                            {
                                _38471 = fast::clamp((fast::max(_379._m35 - _11047, 0.0) + (_379._m37 * exp((-fast::max(fast::max(_11047, _379._m35) - _379._m35, 0.0)) / _379._m37))) / (_18730 * _379._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _38471 = 1.0;
                            }
                            _38472 = (_11020 * (1.0 - smoothstep(0.0, _379._m7.z, _18730))) * mix(_38471, 1.0, _379._m36);
                            break;
                        } while(false);
                        _38473 = mix(_11677, mix((_18646.xyz * _379._m30.xyz) + (_379._m33.xyz * ((((((_18669 * _18669) * _18669) * _18669) * _18673) * _18673) + (0.5 * powr(_18669, 64.0)))), _379._m6.xyz, float3(fast::max(_38472, _379._m6.w * _379._m30.w))), float3(_38340));
                    }
                    else
                    {
                        _38473 = _11677;
                    }
                    float4 _11689 = out.m_5154;
                    float3 _11695 = mix(_11689.xyz, _38473, float3(_38380.w));
                    out.m_5154.x = _11695.x;
                    out.m_5154.y = _11695.y;
                    out.m_5154.z = _11695.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5541 = (_1080._m13 & 6291456) != 0;
            bool _5547;
            if (_5541)
            {
                _5547 = _4294._m2 >= 0;
            }
            else
            {
                _5547 = _5541;
            }
            bool _5555;
            if (_5547)
            {
                _5555 = _4294._m3 != 0;
            }
            else
            {
                _5555 = _5547;
            }
            float2 _36895;
            if (_5547)
            {
                _36895 = gl_FragCoord.xy / float2(_379._m0.zw);
            }
            else
            {
                _36895 = _36892;
            }
            float2 _36902;
            if (_5555)
            {
                float2 _34945 = _36895;
                _34945.x = 1.0 - _36895.x;
                _36902 = _34945;
            }
            else
            {
                _36902 = _36895;
            }
            bool _5587;
            if (_5547)
            {
                _5587 = (_1080._m13 & 16384) == 16384;
            }
            else
            {
                _5587 = _5547;
            }
            float2 _36903;
            if (_5587)
            {
                float3 _5593 = fast::normalize(_5122._m3);
                float3 _18815 = float3(_36892, 1.0);
                float4 _18816 = _1056.sample(_1056Smplr, _18815.xy, uint(rint(_18815.z)));
                float2 _5625 = (fast::normalize(float3x3(_5122._m4, _5122._m5, _5593) * (((_18816.xyz * 2.0) - float3(1.0)) * float3(_1080._m9, _1080._m9, 1.0))) - _5593).xy * _1080._m22;
                float _5628 = -_5625.y;
                float2 _34948 = _5625;
                _34948.y = _5628;
                float2 _36899;
                if (_5555)
                {
                    _36899 = float2(-_5625.x, _5628);
                }
                else
                {
                    _36899 = _34948;
                }
                _36903 = _36902 + _36899;
            }
            else
            {
                _36903 = _36902;
            }
            float4 _36924;
            if (_5547)
            {
                float3 _5650 = float3(_36903, float(_4294._m2));
                _36924 = float4(_5356.sample(_5356Smplr, _5650.xy, uint(rint(_5650.z))).xyz, 1.0);
            }
            else
            {
                float4 _36925;
                if ((_1080._m13 & 33554432) == 33554432)
                {
                    float3 _18886 = transpose(float3x3(_379._m2[0].xyz, _379._m2[1].xyz, _379._m2[2].xyz)) * _379._m2[3].xyz;
                    float3 _18887 = -_18886;
                    float3 _18842 = fast::normalize(_5122._m0 + _18886);
                    float3 _18847 = faceforward(fast::normalize(_5122._m1), _18842, _5122._m1);
                    float _18852 = fast::clamp(1.0 + dot(_18847, _18842), 0.0, 1.0);
                    float3 _18855 = reflect(_18842, _18847);
                    float4 _18903 = _951.sample(_951Smplr, float3(-_18855.x, _18855.yz));
                    float _18926 = fast::max(dot(_18855, _379._m31.xyz), 0.0);
                    float _18930 = 1.0 - abs(_18855.z);
                    float _36923;
                    do
                    {
                        if (_379._m7.z <= 0.0)
                        {
                            _36923 = 0.0;
                            break;
                        }
                        float3 _18985 = fast::normalize(_18855);
                        float _18987 = _18985.z;
                        float _36922;
                        if (_18987 > 0.0)
                        {
                            float _18991 = _18887.z;
                            _36922 = fast::clamp((fast::max(_379._m35 - _18991, 0.0) + (_379._m37 * exp((-fast::max(fast::max(_18991, _379._m35) - _379._m35, 0.0)) / _379._m37))) / (_18987 * _379._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _36922 = 1.0;
                        }
                        _36923 = ((_379._m6.w * _379._m34) * (1.0 - smoothstep(0.0, _379._m7.z, _18987))) * mix(_36922, 1.0, _379._m36);
                        break;
                    } while(false);
                    float3 _18914 = mix((_18903.xyz * _379._m30.xyz) + (_379._m33.xyz * ((((((_18926 * _18926) * _18926) * _18926) * _18930) * _18930) + (0.5 * powr(_18926, 64.0)))), _379._m6.xyz, float3(fast::max(_36923, _379._m6.w * _379._m30.w)));
                    _36925 = float4(_18914, mix(0.07999999821186065673828125, 1.0, (((_18852 * _18852) * _18852) * _18852) * _18852));
                }
                else
                {
                    float4 _36926;
                    if ((_1080._m13 & 67108864) == 67108864)
                    {
                        bool _5684 = (_1080._m13 & 16777216) == 16777216;
                        bool _5692;
                        if (_5684)
                        {
                            _5692 = _5379 >= _1080._m24;
                        }
                        else
                        {
                            _5692 = _5684;
                        }
                        if (_5692)
                        {
                            out.m_5154 = float4(0.0);
                            break;
                        }
                        float2 _19205 = float2(_5122._m0.x - _1080._m27, _1080._m28 - _5122._m0.y) * _1080._m29;
                        float2 _19209 = fast::clamp(_19205, float2(0.0), float2(1.0));
                        float2 _19217 = (_19209 * float2(int2(_1208.get_width(), _1208.get_height()))) - float2(0.5);
                        int2 _19220 = int2(floor(_19217));
                        float2 _19222 = fract(_19217);
                        float4 _19928 = _1208.read(uint2(clamp(_19220, int2(0), int2(_1208.get_width(), _1208.get_height()) - int2(1))), 0);
                        float _19931 = _19928.z * 255.0;
                        bool _19932 = _19931 > 254.5;
                        bool _19939;
                        if (_19932)
                        {
                            _19939 = (_19928.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19939 = _19932;
                        }
                        float _36912;
                        if (_19939)
                        {
                            _36912 = _19928.x * 255.0;
                        }
                        else
                        {
                            _36912 = _19931;
                        }
                        float4 _36913;
                        if (_19939)
                        {
                            _36913 = float4(0.0, 0.0, 0.0, _19928.w);
                        }
                        else
                        {
                            _36913 = _19928;
                        }
                        float4 _19979 = _1208.read(uint2(clamp(_19220 + int2(1, 0), int2(0), int2(_1208.get_width(), _1208.get_height()) - int2(1))), 0);
                        float _19982 = _19979.z * 255.0;
                        bool _19983 = _19982 > 254.5;
                        bool _19990;
                        if (_19983)
                        {
                            _19990 = (_19979.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19990 = _19983;
                        }
                        float _36914;
                        if (_19990)
                        {
                            _36914 = _19979.x * 255.0;
                        }
                        else
                        {
                            _36914 = _19982;
                        }
                        float4 _36915;
                        if (_19990)
                        {
                            _36915 = float4(0.0, 0.0, 0.0, _19979.w);
                        }
                        else
                        {
                            _36915 = _19979;
                        }
                        float4 _20030 = _1208.read(uint2(clamp(_19220 + int2(0, 1), int2(0), int2(_1208.get_width(), _1208.get_height()) - int2(1))), 0);
                        float _20033 = _20030.z * 255.0;
                        bool _20034 = _20033 > 254.5;
                        bool _20041;
                        if (_20034)
                        {
                            _20041 = (_20030.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20041 = _20034;
                        }
                        float _36916;
                        if (_20041)
                        {
                            _36916 = _20030.x * 255.0;
                        }
                        else
                        {
                            _36916 = _20033;
                        }
                        float4 _36917;
                        if (_20041)
                        {
                            _36917 = float4(0.0, 0.0, 0.0, _20030.w);
                        }
                        else
                        {
                            _36917 = _20030;
                        }
                        float4 _20081 = _1208.read(uint2(clamp(_19220 + int2(1), int2(0), int2(_1208.get_width(), _1208.get_height()) - int2(1))), 0);
                        float _20084 = _20081.z * 255.0;
                        bool _20085 = _20084 > 254.5;
                        bool _20092;
                        if (_20085)
                        {
                            _20092 = (_20081.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20092 = _20085;
                        }
                        float _36918;
                        if (_20092)
                        {
                            _36918 = _20081.x * 255.0;
                        }
                        else
                        {
                            _36918 = _20084;
                        }
                        float4 _36919;
                        if (_20092)
                        {
                            _36919 = float4(0.0, 0.0, 0.0, _20081.w);
                        }
                        else
                        {
                            _36919 = _20081;
                        }
                        float _19245 = _19222.x;
                        float4 _19246 = float4(_19245);
                        float _19255 = _19222.y;
                        float4 _19257 = mix(mix(_36913, _36915, _19246), mix(_36917, _36919, _19246), float4(_19255));
                        float _19283 = mix(mix(float(_19939), float(_19990), _19245), mix(float(_20041), float(_20092), _19245), _19255);
                        float2 _19285 = _5122._m0.xy * 1.7000000476837158203125;
                        float2 _20130 = fract(_19285);
                        int2 _20133 = int2(floor(_19285));
                        float2 _20141 = (_20130 * _20130) * (float2(3.0) - (_20130 * 2.0));
                        uint2 _20186 = (uint2(_20133) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20188 = _20186.y;
                        uint _20192 = _20186.x + (_20188 * 1664525u);
                        uint2 _39519 = uint2(_20192, _20188 + (_20192 * 1664525u));
                        uint2 _20205 = _39519 ^ (_39519 >> uint2(16u));
                        uint _20207 = _20205.y;
                        uint _20211 = _20205.x + (_20207 * 1664525u);
                        uint2 _39520 = uint2(_20211, _20207 + (_20211 * 1664525u));
                        uint2 _20224 = _39520 ^ (_39520 >> uint2(16u));
                        uint2 _20238 = (uint2(_20133 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20240 = _20238.y;
                        uint _20244 = _20238.x + (_20240 * 1664525u);
                        uint2 _39521 = uint2(_20244, _20240 + (_20244 * 1664525u));
                        uint2 _20257 = _39521 ^ (_39521 >> uint2(16u));
                        uint _20259 = _20257.y;
                        uint _20263 = _20257.x + (_20259 * 1664525u);
                        uint2 _39522 = uint2(_20263, _20259 + (_20263 * 1664525u));
                        uint2 _20276 = _39522 ^ (_39522 >> uint2(16u));
                        uint2 _20290 = (uint2(_20133 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20292 = _20290.y;
                        uint _20296 = _20290.x + (_20292 * 1664525u);
                        uint2 _39523 = uint2(_20296, _20292 + (_20296 * 1664525u));
                        uint2 _20309 = _39523 ^ (_39523 >> uint2(16u));
                        uint _20311 = _20309.y;
                        uint _20315 = _20309.x + (_20311 * 1664525u);
                        uint2 _39524 = uint2(_20315, _20311 + (_20315 * 1664525u));
                        uint2 _20328 = _39524 ^ (_39524 >> uint2(16u));
                        uint2 _20342 = (uint2(_20133 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20344 = _20342.y;
                        uint _20348 = _20342.x + (_20344 * 1664525u);
                        uint2 _39525 = uint2(_20348, _20344 + (_20348 * 1664525u));
                        uint2 _20361 = _39525 ^ (_39525 >> uint2(16u));
                        uint _20363 = _20361.y;
                        uint _20367 = _20361.x + (_20363 * 1664525u);
                        uint2 _39526 = uint2(_20367, _20363 + (_20367 * 1664525u));
                        uint2 _20380 = _39526 ^ (_39526 >> uint2(16u));
                        float _20168 = _20141.x;
                        float2 _19292 = (_5122._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _20400 = fract(_19292);
                        int2 _20403 = int2(floor(_19292));
                        float2 _20411 = (_20400 * _20400) * (float2(3.0) - (_20400 * 2.0));
                        uint2 _20456 = (uint2(_20403) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20458 = _20456.y;
                        uint _20462 = _20456.x + (_20458 * 1664525u);
                        uint2 _39527 = uint2(_20462, _20458 + (_20462 * 1664525u));
                        uint2 _20475 = _39527 ^ (_39527 >> uint2(16u));
                        uint _20477 = _20475.y;
                        uint _20481 = _20475.x + (_20477 * 1664525u);
                        uint2 _39528 = uint2(_20481, _20477 + (_20481 * 1664525u));
                        uint2 _20494 = _39528 ^ (_39528 >> uint2(16u));
                        uint2 _20508 = (uint2(_20403 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20510 = _20508.y;
                        uint _20514 = _20508.x + (_20510 * 1664525u);
                        uint2 _39529 = uint2(_20514, _20510 + (_20514 * 1664525u));
                        uint2 _20527 = _39529 ^ (_39529 >> uint2(16u));
                        uint _20529 = _20527.y;
                        uint _20533 = _20527.x + (_20529 * 1664525u);
                        uint2 _39530 = uint2(_20533, _20529 + (_20533 * 1664525u));
                        uint2 _20546 = _39530 ^ (_39530 >> uint2(16u));
                        uint2 _20560 = (uint2(_20403 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20562 = _20560.y;
                        uint _20566 = _20560.x + (_20562 * 1664525u);
                        uint2 _39531 = uint2(_20566, _20562 + (_20566 * 1664525u));
                        uint2 _20579 = _39531 ^ (_39531 >> uint2(16u));
                        uint _20581 = _20579.y;
                        uint _20585 = _20579.x + (_20581 * 1664525u);
                        uint2 _39532 = uint2(_20585, _20581 + (_20585 * 1664525u));
                        uint2 _20598 = _39532 ^ (_39532 >> uint2(16u));
                        uint2 _20612 = (uint2(_20403 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20614 = _20612.y;
                        uint _20618 = _20612.x + (_20614 * 1664525u);
                        uint2 _39533 = uint2(_20618, _20614 + (_20618 * 1664525u));
                        uint2 _20631 = _39533 ^ (_39533 >> uint2(16u));
                        uint _20633 = _20631.y;
                        uint _20637 = _20631.x + (_20633 * 1664525u);
                        uint2 _39534 = uint2(_20637, _20633 + (_20637 * 1664525u));
                        uint2 _20650 = _39534 ^ (_39534 >> uint2(16u));
                        float _20438 = _20411.x;
                        float _19296 = ((mix(mix(float((_20224.x ^ _20224.y) >> 8u) * 5.9604644775390625e-08, float((_20276.x ^ _20276.y) >> 8u) * 5.9604644775390625e-08, _20168), mix(float((_20328.x ^ _20328.y) >> 8u) * 5.9604644775390625e-08, float((_20380.x ^ _20380.y) >> 8u) * 5.9604644775390625e-08, _20168), _20141.y) - 0.5) * 0.5) + ((mix(mix(float((_20494.x ^ _20494.y) >> 8u) * 5.9604644775390625e-08, float((_20546.x ^ _20546.y) >> 8u) * 5.9604644775390625e-08, _20438), mix(float((_20598.x ^ _20598.y) >> 8u) * 5.9604644775390625e-08, float((_20650.x ^ _20650.y) >> 8u) * 5.9604644775390625e-08, _20438), _20411.y) - 0.5) * 0.89999997615814208984375);
                        float _19301 = ((_19257.z * 255.0) - 128.0) * 0.25;
                        float _19304 = _19301 + _19296;
                        float _19306 = fwidth(_19304);
                        float _19307 = fast::max(_19306, 0.0199999995529651641845703125);
                        float _19311 = _19257.x * 15.9375;
                        float _19316 = smoothstep(-_19307, _19307, _19304);
                        float2 _19320 = (_5122._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _20670 = fract(_19320);
                        int2 _20673 = int2(floor(_19320));
                        float2 _20681 = (_20670 * _20670) * (float2(3.0) - (_20670 * 2.0));
                        uint2 _20726 = (uint2(_20673) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20728 = _20726.y;
                        uint _20732 = _20726.x + (_20728 * 1664525u);
                        uint2 _39537 = uint2(_20732, _20728 + (_20732 * 1664525u));
                        uint2 _20745 = _39537 ^ (_39537 >> uint2(16u));
                        uint _20747 = _20745.y;
                        uint _20751 = _20745.x + (_20747 * 1664525u);
                        uint2 _39538 = uint2(_20751, _20747 + (_20751 * 1664525u));
                        uint2 _20764 = _39538 ^ (_39538 >> uint2(16u));
                        uint2 _20778 = (uint2(_20673 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20780 = _20778.y;
                        uint _20784 = _20778.x + (_20780 * 1664525u);
                        uint2 _39539 = uint2(_20784, _20780 + (_20784 * 1664525u));
                        uint2 _20797 = _39539 ^ (_39539 >> uint2(16u));
                        uint _20799 = _20797.y;
                        uint _20803 = _20797.x + (_20799 * 1664525u);
                        uint2 _39540 = uint2(_20803, _20799 + (_20803 * 1664525u));
                        uint2 _20816 = _39540 ^ (_39540 >> uint2(16u));
                        uint2 _20830 = (uint2(_20673 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20832 = _20830.y;
                        uint _20836 = _20830.x + (_20832 * 1664525u);
                        uint2 _39541 = uint2(_20836, _20832 + (_20836 * 1664525u));
                        uint2 _20849 = _39541 ^ (_39541 >> uint2(16u));
                        uint _20851 = _20849.y;
                        uint _20855 = _20849.x + (_20851 * 1664525u);
                        uint2 _39542 = uint2(_20855, _20851 + (_20855 * 1664525u));
                        uint2 _20868 = _39542 ^ (_39542 >> uint2(16u));
                        uint2 _20882 = (uint2(_20673 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20884 = _20882.y;
                        uint _20888 = _20882.x + (_20884 * 1664525u);
                        uint2 _39543 = uint2(_20888, _20884 + (_20888 * 1664525u));
                        uint2 _20901 = _39543 ^ (_39543 >> uint2(16u));
                        uint _20903 = _20901.y;
                        uint _20907 = _20901.x + (_20903 * 1664525u);
                        uint2 _39544 = uint2(_20907, _20903 + (_20907 * 1664525u));
                        uint2 _20920 = _39544 ^ (_39544 >> uint2(16u));
                        float _20708 = _20681.x;
                        float _20717 = mix(mix(float((_20764.x ^ _20764.y) >> 8u) * 5.9604644775390625e-08, float((_20816.x ^ _20816.y) >> 8u) * 5.9604644775390625e-08, _20708), mix(float((_20868.x ^ _20868.y) >> 8u) * 5.9604644775390625e-08, float((_20920.x ^ _20920.y) >> 8u) * 5.9604644775390625e-08, _20708), _20681.y);
                        float2 _19336 = (_5122._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _20940 = fract(_19336);
                        int2 _20943 = int2(floor(_19336));
                        float2 _20951 = (_20940 * _20940) * (float2(3.0) - (_20940 * 2.0));
                        uint2 _20996 = (uint2(_20943) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20998 = _20996.y;
                        uint _21002 = _20996.x + (_20998 * 1664525u);
                        uint2 _39545 = uint2(_21002, _20998 + (_21002 * 1664525u));
                        uint2 _21015 = _39545 ^ (_39545 >> uint2(16u));
                        uint _21017 = _21015.y;
                        uint _21021 = _21015.x + (_21017 * 1664525u);
                        uint2 _39546 = uint2(_21021, _21017 + (_21021 * 1664525u));
                        uint2 _21034 = _39546 ^ (_39546 >> uint2(16u));
                        uint2 _21048 = (uint2(_20943 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21050 = _21048.y;
                        uint _21054 = _21048.x + (_21050 * 1664525u);
                        uint2 _39547 = uint2(_21054, _21050 + (_21054 * 1664525u));
                        uint2 _21067 = _39547 ^ (_39547 >> uint2(16u));
                        uint _21069 = _21067.y;
                        uint _21073 = _21067.x + (_21069 * 1664525u);
                        uint2 _39548 = uint2(_21073, _21069 + (_21073 * 1664525u));
                        uint2 _21086 = _39548 ^ (_39548 >> uint2(16u));
                        uint2 _21100 = (uint2(_20943 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21102 = _21100.y;
                        uint _21106 = _21100.x + (_21102 * 1664525u);
                        uint2 _39549 = uint2(_21106, _21102 + (_21106 * 1664525u));
                        uint2 _21119 = _39549 ^ (_39549 >> uint2(16u));
                        uint _21121 = _21119.y;
                        uint _21125 = _21119.x + (_21121 * 1664525u);
                        uint2 _39550 = uint2(_21125, _21121 + (_21125 * 1664525u));
                        uint2 _21138 = _39550 ^ (_39550 >> uint2(16u));
                        uint2 _21152 = (uint2(_20943 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21154 = _21152.y;
                        uint _21158 = _21152.x + (_21154 * 1664525u);
                        uint2 _39551 = uint2(_21158, _21154 + (_21158 * 1664525u));
                        uint2 _21171 = _39551 ^ (_39551 >> uint2(16u));
                        uint _21173 = _21171.y;
                        uint _21177 = _21171.x + (_21173 * 1664525u);
                        uint2 _39552 = uint2(_21177, _21173 + (_21177 * 1664525u));
                        uint2 _21190 = _39552 ^ (_39552 >> uint2(16u));
                        float _20978 = _20951.x;
                        float _19340 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _20717), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _20717), _19304) * (1.0 - _19316)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_21034.x ^ _21034.y) >> 8u) * 5.9604644775390625e-08, float((_21086.x ^ _21086.y) >> 8u) * 5.9604644775390625e-08, _20978), mix(float((_21138.x ^ _21138.y) >> 8u) * 5.9604644775390625e-08, float((_21190.x ^ _21190.y) >> 8u) * 5.9604644775390625e-08, _20978), _20951.y)));
                        float2 _19342 = _5122._m0.xy * 0.23299999535083770751953125;
                        float2 _21206 = dfdx(_19342);
                        float2 _21208 = dfdy(_19342);
                        float2 _21212 = float2(int2(_1204.get_width(), _1204.get_height()));
                        float _21216 = _21212.x;
                        float _21219 = floor((_21212.y / _21216) + 0.5);
                        float _21235 = (0.5 * exp2(log2(fast::max(fast::max(length(_21206), length(_21208)) * _21216, 1.0)))) / _21216;
                        float2 _21243 = fast::clamp(fract(_19342), float2(_21235), float2(1.0 - _21235));
                        float2 _21257 = float2(1.0, 1.0 / _21219);
                        float3 _21265 = _1204.sample(_1204Smplr, float2(_21243.x, _21243.y / _21219), gradient2d(_21206 * _21257, _21208 * _21257)).xyz;
                        float2 _19349 = float2(_5122._m0.y, -_5122._m0.x);
                        float2 _19352 = (_19349 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _21276 = dfdx(_19352);
                        float2 _21278 = dfdy(_19352);
                        float2 _21282 = float2(int2(_1204.get_width(), _1204.get_height()));
                        float _21286 = _21282.x;
                        float _21289 = floor((_21282.y / _21286) + 0.5);
                        float _21305 = (0.5 * exp2(log2(fast::max(fast::max(length(_21276), length(_21278)) * _21286, 1.0)))) / _21286;
                        float2 _21313 = fast::clamp(fract(_19352), float2(_21305), float2(1.0 - _21305));
                        float2 _21327 = float2(1.0, 1.0 / _21289);
                        float2 _19366 = float2(1.0) / float2(int2(_1208.get_width(), _1208.get_height()));
                        float2 _19371 = float2(_19366.x, 0.0);
                        float2 _19388 = float2(0.0, _19366.y);
                        float _19406 = floor((_19257.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _19427 = (_5122._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _21350 = fract(_19427);
                        int2 _21353 = int2(floor(_19427));
                        float2 _21361 = (_21350 * _21350) * (float2(3.0) - (_21350 * 2.0));
                        uint2 _21406 = (uint2(_21353) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21408 = _21406.y;
                        uint _21412 = _21406.x + (_21408 * 1664525u);
                        uint2 _39553 = uint2(_21412, _21408 + (_21412 * 1664525u));
                        uint2 _21425 = _39553 ^ (_39553 >> uint2(16u));
                        uint _21427 = _21425.y;
                        uint _21431 = _21425.x + (_21427 * 1664525u);
                        uint2 _39554 = uint2(_21431, _21427 + (_21431 * 1664525u));
                        uint2 _21444 = _39554 ^ (_39554 >> uint2(16u));
                        uint2 _21458 = (uint2(_21353 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21460 = _21458.y;
                        uint _21464 = _21458.x + (_21460 * 1664525u);
                        uint2 _39555 = uint2(_21464, _21460 + (_21464 * 1664525u));
                        uint2 _21477 = _39555 ^ (_39555 >> uint2(16u));
                        uint _21479 = _21477.y;
                        uint _21483 = _21477.x + (_21479 * 1664525u);
                        uint2 _39556 = uint2(_21483, _21479 + (_21483 * 1664525u));
                        uint2 _21496 = _39556 ^ (_39556 >> uint2(16u));
                        uint2 _21510 = (uint2(_21353 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21512 = _21510.y;
                        uint _21516 = _21510.x + (_21512 * 1664525u);
                        uint2 _39557 = uint2(_21516, _21512 + (_21516 * 1664525u));
                        uint2 _21529 = _39557 ^ (_39557 >> uint2(16u));
                        uint _21531 = _21529.y;
                        uint _21535 = _21529.x + (_21531 * 1664525u);
                        uint2 _39558 = uint2(_21535, _21531 + (_21535 * 1664525u));
                        uint2 _21548 = _39558 ^ (_39558 >> uint2(16u));
                        uint2 _21562 = (uint2(_21353 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21564 = _21562.y;
                        uint _21568 = _21562.x + (_21564 * 1664525u);
                        uint2 _39559 = uint2(_21568, _21564 + (_21568 * 1664525u));
                        uint2 _21581 = _39559 ^ (_39559 >> uint2(16u));
                        uint _21583 = _21581.y;
                        uint _21587 = _21581.x + (_21583 * 1664525u);
                        uint2 _39560 = uint2(_21587, _21583 + (_21587 * 1664525u));
                        uint2 _21600 = _39560 ^ (_39560 >> uint2(16u));
                        float _21388 = _21361.x;
                        float _19431 = ((_19311 - _19301) * ((dot(float2(_1208.sample(_1208Smplr, (_19209 + _19371)).z - _1208.sample(_1208Smplr, (_19209 - _19371)).z, _1208.sample(_1208Smplr, (_19209 - _19388)).z - _1208.sample(_1208Smplr, (_19209 + _19388)).z), float2(-sin(_19406), cos(_19406))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_21444.x ^ _21444.y) >> 8u) * 5.9604644775390625e-08, float((_21496.x ^ _21496.y) >> 8u) * 5.9604644775390625e-08, _21388), mix(float((_21548.x ^ _21548.y) >> 8u) * 5.9604644775390625e-08, float((_21600.x ^ _21600.y) >> 8u) * 5.9604644775390625e-08, _21388), _21361.y) - 0.5));
                        float _19434 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _19311);
                        float2 _19448 = (_5122._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _21620 = fract(_19448);
                        int2 _21623 = int2(floor(_19448));
                        float2 _21631 = (_21620 * _21620) * (float2(3.0) - (_21620 * 2.0));
                        uint2 _21676 = (uint2(_21623) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21678 = _21676.y;
                        uint _21682 = _21676.x + (_21678 * 1664525u);
                        uint2 _39561 = uint2(_21682, _21678 + (_21682 * 1664525u));
                        uint2 _21695 = _39561 ^ (_39561 >> uint2(16u));
                        uint _21697 = _21695.y;
                        uint _21701 = _21695.x + (_21697 * 1664525u);
                        uint2 _39562 = uint2(_21701, _21697 + (_21701 * 1664525u));
                        uint2 _21714 = _39562 ^ (_39562 >> uint2(16u));
                        uint2 _21728 = (uint2(_21623 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21730 = _21728.y;
                        uint _21734 = _21728.x + (_21730 * 1664525u);
                        uint2 _39563 = uint2(_21734, _21730 + (_21734 * 1664525u));
                        uint2 _21747 = _39563 ^ (_39563 >> uint2(16u));
                        uint _21749 = _21747.y;
                        uint _21753 = _21747.x + (_21749 * 1664525u);
                        uint2 _39564 = uint2(_21753, _21749 + (_21753 * 1664525u));
                        uint2 _21766 = _39564 ^ (_39564 >> uint2(16u));
                        uint2 _21780 = (uint2(_21623 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21782 = _21780.y;
                        uint _21786 = _21780.x + (_21782 * 1664525u);
                        uint2 _39565 = uint2(_21786, _21782 + (_21786 * 1664525u));
                        uint2 _21799 = _39565 ^ (_39565 >> uint2(16u));
                        uint _21801 = _21799.y;
                        uint _21805 = _21799.x + (_21801 * 1664525u);
                        uint2 _39566 = uint2(_21805, _21801 + (_21805 * 1664525u));
                        uint2 _21818 = _39566 ^ (_39566 >> uint2(16u));
                        uint2 _21832 = (uint2(_21623 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21834 = _21832.y;
                        uint _21838 = _21832.x + (_21834 * 1664525u);
                        uint2 _39567 = uint2(_21838, _21834 + (_21838 * 1664525u));
                        uint2 _21851 = _39567 ^ (_39567 >> uint2(16u));
                        uint _21853 = _21851.y;
                        uint _21857 = _21851.x + (_21853 * 1664525u);
                        uint2 _39568 = uint2(_21857, _21853 + (_21857 * 1664525u));
                        uint2 _21870 = _39568 ^ (_39568 >> uint2(16u));
                        float _21658 = _21631.x;
                        float2 _19463 = (_5122._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _21890 = fract(_19463);
                        int2 _21893 = int2(floor(_19463));
                        float2 _21901 = (_21890 * _21890) * (float2(3.0) - (_21890 * 2.0));
                        uint2 _21946 = (uint2(_21893) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21948 = _21946.y;
                        uint _21952 = _21946.x + (_21948 * 1664525u);
                        uint2 _39569 = uint2(_21952, _21948 + (_21952 * 1664525u));
                        uint2 _21965 = _39569 ^ (_39569 >> uint2(16u));
                        uint _21967 = _21965.y;
                        uint _21971 = _21965.x + (_21967 * 1664525u);
                        uint2 _39570 = uint2(_21971, _21967 + (_21971 * 1664525u));
                        uint2 _21984 = _39570 ^ (_39570 >> uint2(16u));
                        uint2 _21998 = (uint2(_21893 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22000 = _21998.y;
                        uint _22004 = _21998.x + (_22000 * 1664525u);
                        uint2 _39571 = uint2(_22004, _22000 + (_22004 * 1664525u));
                        uint2 _22017 = _39571 ^ (_39571 >> uint2(16u));
                        uint _22019 = _22017.y;
                        uint _22023 = _22017.x + (_22019 * 1664525u);
                        uint2 _39572 = uint2(_22023, _22019 + (_22023 * 1664525u));
                        uint2 _22036 = _39572 ^ (_39572 >> uint2(16u));
                        uint2 _22050 = (uint2(_21893 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22052 = _22050.y;
                        uint _22056 = _22050.x + (_22052 * 1664525u);
                        uint2 _39573 = uint2(_22056, _22052 + (_22056 * 1664525u));
                        uint2 _22069 = _39573 ^ (_39573 >> uint2(16u));
                        uint _22071 = _22069.y;
                        uint _22075 = _22069.x + (_22071 * 1664525u);
                        uint2 _39574 = uint2(_22075, _22071 + (_22075 * 1664525u));
                        uint2 _22088 = _39574 ^ (_39574 >> uint2(16u));
                        uint2 _22102 = (uint2(_21893 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22104 = _22102.y;
                        uint _22108 = _22102.x + (_22104 * 1664525u);
                        uint2 _39575 = uint2(_22108, _22104 + (_22108 * 1664525u));
                        uint2 _22121 = _39575 ^ (_39575 >> uint2(16u));
                        uint _22123 = _22121.y;
                        uint _22127 = _22121.x + (_22123 * 1664525u);
                        uint2 _39576 = uint2(_22127, _22123 + (_22127 * 1664525u));
                        uint2 _22140 = _39576 ^ (_39576 >> uint2(16u));
                        float _21928 = _21901.x;
                        float2 _19469 = (_5122._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _22160 = fract(_19469);
                        int2 _22163 = int2(floor(_19469));
                        float2 _22171 = (_22160 * _22160) * (float2(3.0) - (_22160 * 2.0));
                        uint2 _22216 = (uint2(_22163) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22218 = _22216.y;
                        uint _22222 = _22216.x + (_22218 * 1664525u);
                        uint2 _39577 = uint2(_22222, _22218 + (_22222 * 1664525u));
                        uint2 _22235 = _39577 ^ (_39577 >> uint2(16u));
                        uint _22237 = _22235.y;
                        uint _22241 = _22235.x + (_22237 * 1664525u);
                        uint2 _39578 = uint2(_22241, _22237 + (_22241 * 1664525u));
                        uint2 _22254 = _39578 ^ (_39578 >> uint2(16u));
                        uint2 _22268 = (uint2(_22163 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22270 = _22268.y;
                        uint _22274 = _22268.x + (_22270 * 1664525u);
                        uint2 _39579 = uint2(_22274, _22270 + (_22274 * 1664525u));
                        uint2 _22287 = _39579 ^ (_39579 >> uint2(16u));
                        uint _22289 = _22287.y;
                        uint _22293 = _22287.x + (_22289 * 1664525u);
                        uint2 _39580 = uint2(_22293, _22289 + (_22293 * 1664525u));
                        uint2 _22306 = _39580 ^ (_39580 >> uint2(16u));
                        uint2 _22320 = (uint2(_22163 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22322 = _22320.y;
                        uint _22326 = _22320.x + (_22322 * 1664525u);
                        uint2 _39581 = uint2(_22326, _22322 + (_22326 * 1664525u));
                        uint2 _22339 = _39581 ^ (_39581 >> uint2(16u));
                        uint _22341 = _22339.y;
                        uint _22345 = _22339.x + (_22341 * 1664525u);
                        uint2 _39582 = uint2(_22345, _22341 + (_22345 * 1664525u));
                        uint2 _22358 = _39582 ^ (_39582 >> uint2(16u));
                        uint2 _22372 = (uint2(_22163 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22374 = _22372.y;
                        uint _22378 = _22372.x + (_22374 * 1664525u);
                        uint2 _39583 = uint2(_22378, _22374 + (_22378 * 1664525u));
                        uint2 _22391 = _39583 ^ (_39583 >> uint2(16u));
                        uint _22393 = _22391.y;
                        uint _22397 = _22391.x + (_22393 * 1664525u);
                        uint2 _39584 = uint2(_22397, _22393 + (_22397 * 1664525u));
                        uint2 _22410 = _39584 ^ (_39584 >> uint2(16u));
                        float _22198 = _22171.x;
                        float _19486 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_19431))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _19311))) * _19434) * _19316) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_21984.x ^ _21984.y) >> 8u) * 5.9604644775390625e-08, float((_22036.x ^ _22036.y) >> 8u) * 5.9604644775390625e-08, _21928), mix(float((_22088.x ^ _22088.y) >> 8u) * 5.9604644775390625e-08, float((_22140.x ^ _22140.y) >> 8u) * 5.9604644775390625e-08, _21928), _21901.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_22254.x ^ _22254.y) >> 8u) * 5.9604644775390625e-08, float((_22306.x ^ _22306.y) >> 8u) * 5.9604644775390625e-08, _22198), mix(float((_22358.x ^ _22358.y) >> 8u) * 5.9604644775390625e-08, float((_22410.x ^ _22410.y) >> 8u) * 5.9604644775390625e-08, _22198), _22171.y)));
                        float3 _19491 = (_21265 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1204.sample(_1204Smplr, float2(_21313.x, _21313.y / _21289), gradient2d(_21276 * _21327, _21278 * _21327)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19431 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19431 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_21714.x ^ _21714.y) >> 8u) * 5.9604644775390625e-08, float((_21766.x ^ _21766.y) >> 8u) * 5.9604644775390625e-08, _21658), mix(float((_21818.x ^ _21818.y) >> 8u) * 5.9604644775390625e-08, float((_21870.x ^ _21870.y) >> 8u) * 5.9604644775390625e-08, _21658), _21631.y))) * _19434) * _19316)));
                        float3 _19498 = mix(_19491, _19491 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _19486));
                        float3 _19505 = mix(_19498, _19498 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_19340 * 0.89999997615814208984375));
                        float _19512 = _19205.x;
                        float _19513 = step(0.0, _19512);
                        float _19516 = step(_19512, 1.0);
                        float _19519 = _19205.y;
                        float _19520 = step(0.0, _19519);
                        float _19524 = step(_19519, 1.0);
                        float _19527 = fast::max(_19316 * 0.949999988079071044921875, _19340 * 0.550000011920928955078125) * (((_19513 * _19516) * _19520) * _19524);
                        float3 _36920;
                        float _36921;
                        if ((floor((float(int2(_1204.get_width(), _1204.get_height()).y) / float(int2(_1204.get_width(), _1204.get_height()).x)) + 0.5) > 2.5) && (_19283 > 0.00999999977648258209228515625))
                        {
                            float _19552 = ((mix(mix(_36912, _36914, _19245), mix(_36916, _36918, _19245), _19255) - 128.0) * 0.25) + (0.300000011920928955078125 * _19296);
                            float _19555 = fast::max(fwidth(_19552), 0.0199999995529651641845703125);
                            float _19580 = ((((smoothstep(-_19555, _19555, _19552) * smoothstep(0.0199999995529651641845703125, 0.25, _19283)) * _19513) * _19516) * _19520) * _19524;
                            float2 _19584 = (_5122._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                            float2 _22426 = dfdx(_19584);
                            float2 _22428 = dfdy(_19584);
                            float2 _22432 = float2(int2(_1204.get_width(), _1204.get_height()));
                            float _22436 = _22432.x;
                            float _22439 = floor((_22432.y / _22436) + 0.5);
                            float _22455 = (0.5 * exp2(log2(fast::max(fast::max(length(_22426), length(_22428)) * _22436, 1.0)))) / _22436;
                            float2 _22463 = fast::clamp(fract(_19584), float2(_22455), float2(1.0 - _22455));
                            float2 _22477 = float2(1.0, 1.0 / _22439);
                            float2 _19594 = (_19349 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                            float2 _22496 = dfdx(_19594);
                            float2 _22498 = dfdy(_19594);
                            float2 _22502 = float2(int2(_1204.get_width(), _1204.get_height()));
                            float _22506 = _22502.x;
                            float _22509 = floor((_22502.y / _22506) + 0.5);
                            float _22525 = (0.5 * exp2(log2(fast::max(fast::max(length(_22496), length(_22498)) * _22506, 1.0)))) / _22506;
                            float2 _22533 = fast::clamp(fract(_19594), float2(_22525), float2(1.0 - _22525));
                            float2 _22547 = float2(1.0, 1.0 / _22509);
                            _36921 = fast::max(_19527 * (1.0 - _19580), _19580 * 0.9700000286102294921875);
                            _36920 = mix(_19505, (_1204.sample(_1204Smplr, float2(_22463.x, (_22463.y + 2.0) / _22439), gradient2d(_22426 * _22477, _22428 * _22477)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1204.sample(_1204Smplr, float2(_22533.x, (_22533.y + 2.0) / _22509), gradient2d(_22496 * _22547, _22498 * _22547)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1080._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19580));
                        }
                        else
                        {
                            _36921 = _19527;
                            _36920 = _19505;
                        }
                        float _19623 = _19257.w * 63.75;
                        float2 _19627 = (_5122._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _22570 = fract(_19627);
                        int2 _22573 = int2(floor(_19627));
                        float2 _22581 = (_22570 * _22570) * (float2(3.0) - (_22570 * 2.0));
                        uint2 _22626 = (uint2(_22573) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22628 = _22626.y;
                        uint _22632 = _22626.x + (_22628 * 1664525u);
                        uint2 _39586 = uint2(_22632, _22628 + (_22632 * 1664525u));
                        uint2 _22645 = _39586 ^ (_39586 >> uint2(16u));
                        uint _22647 = _22645.y;
                        uint _22651 = _22645.x + (_22647 * 1664525u);
                        uint2 _39587 = uint2(_22651, _22647 + (_22651 * 1664525u));
                        uint2 _22664 = _39587 ^ (_39587 >> uint2(16u));
                        uint2 _22678 = (uint2(_22573 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22680 = _22678.y;
                        uint _22684 = _22678.x + (_22680 * 1664525u);
                        uint2 _39588 = uint2(_22684, _22680 + (_22684 * 1664525u));
                        uint2 _22697 = _39588 ^ (_39588 >> uint2(16u));
                        uint _22699 = _22697.y;
                        uint _22703 = _22697.x + (_22699 * 1664525u);
                        uint2 _39589 = uint2(_22703, _22699 + (_22703 * 1664525u));
                        uint2 _22716 = _39589 ^ (_39589 >> uint2(16u));
                        uint2 _22730 = (uint2(_22573 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22732 = _22730.y;
                        uint _22736 = _22730.x + (_22732 * 1664525u);
                        uint2 _39590 = uint2(_22736, _22732 + (_22736 * 1664525u));
                        uint2 _22749 = _39590 ^ (_39590 >> uint2(16u));
                        uint _22751 = _22749.y;
                        uint _22755 = _22749.x + (_22751 * 1664525u);
                        uint2 _39591 = uint2(_22755, _22751 + (_22755 * 1664525u));
                        uint2 _22768 = _39591 ^ (_39591 >> uint2(16u));
                        uint2 _22782 = (uint2(_22573 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22784 = _22782.y;
                        uint _22788 = _22782.x + (_22784 * 1664525u);
                        uint2 _39592 = uint2(_22788, _22784 + (_22788 * 1664525u));
                        uint2 _22801 = _39592 ^ (_39592 >> uint2(16u));
                        uint _22803 = _22801.y;
                        uint _22807 = _22801.x + (_22803 * 1664525u);
                        uint2 _39593 = uint2(_22807, _22803 + (_22807 * 1664525u));
                        uint2 _22820 = _39593 ^ (_39593 >> uint2(16u));
                        float _22608 = _22581.x;
                        float _19630 = (mix(mix(float((_22664.x ^ _22664.y) >> 8u) * 5.9604644775390625e-08, float((_22716.x ^ _22716.y) >> 8u) * 5.9604644775390625e-08, _22608), mix(float((_22768.x ^ _22768.y) >> 8u) * 5.9604644775390625e-08, float((_22820.x ^ _22820.y) >> 8u) * 5.9604644775390625e-08, _22608), _22581.y) - 0.5) * 1.60000002384185791015625;
                        float _19641 = (1.0 - smoothstep(1.0 + _19630, 3.0 + _19630, _19623)) * (1.0 - step(60.0, _19623));
                        float3 _19653 = fast::normalize(_5122._m1);
                        float2 _19657 = (_5122._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _22840 = fract(_19657);
                        int2 _22843 = int2(floor(_19657));
                        float2 _22851 = (_22840 * _22840) * (float2(3.0) - (_22840 * 2.0));
                        uint2 _22896 = (uint2(_22843) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22898 = _22896.y;
                        uint _22902 = _22896.x + (_22898 * 1664525u);
                        uint2 _39594 = uint2(_22902, _22898 + (_22902 * 1664525u));
                        uint2 _22915 = _39594 ^ (_39594 >> uint2(16u));
                        uint _22917 = _22915.y;
                        uint _22921 = _22915.x + (_22917 * 1664525u);
                        uint2 _39595 = uint2(_22921, _22917 + (_22921 * 1664525u));
                        uint2 _22934 = _39595 ^ (_39595 >> uint2(16u));
                        uint2 _22948 = (uint2(_22843 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22950 = _22948.y;
                        uint _22954 = _22948.x + (_22950 * 1664525u);
                        uint2 _39596 = uint2(_22954, _22950 + (_22954 * 1664525u));
                        uint2 _22967 = _39596 ^ (_39596 >> uint2(16u));
                        uint _22969 = _22967.y;
                        uint _22973 = _22967.x + (_22969 * 1664525u);
                        uint2 _39597 = uint2(_22973, _22969 + (_22973 * 1664525u));
                        uint2 _22986 = _39597 ^ (_39597 >> uint2(16u));
                        uint2 _23000 = (uint2(_22843 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23002 = _23000.y;
                        uint _23006 = _23000.x + (_23002 * 1664525u);
                        uint2 _39598 = uint2(_23006, _23002 + (_23006 * 1664525u));
                        uint2 _23019 = _39598 ^ (_39598 >> uint2(16u));
                        uint _23021 = _23019.y;
                        uint _23025 = _23019.x + (_23021 * 1664525u);
                        uint2 _39599 = uint2(_23025, _23021 + (_23025 * 1664525u));
                        uint2 _23038 = _39599 ^ (_39599 >> uint2(16u));
                        uint2 _23052 = (uint2(_22843 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23054 = _23052.y;
                        uint _23058 = _23052.x + (_23054 * 1664525u);
                        uint2 _39600 = uint2(_23058, _23054 + (_23058 * 1664525u));
                        uint2 _23071 = _39600 ^ (_39600 >> uint2(16u));
                        uint _23073 = _23071.y;
                        uint _23077 = _23071.x + (_23073 * 1664525u);
                        uint2 _39601 = uint2(_23077, _23073 + (_23077 * 1664525u));
                        uint2 _23090 = _39601 ^ (_39601 >> uint2(16u));
                        float _22878 = _22851.x;
                        float2 _19664 = (_5122._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _23110 = fract(_19664);
                        int2 _23113 = int2(floor(_19664));
                        float2 _23121 = (_23110 * _23110) * (float2(3.0) - (_23110 * 2.0));
                        uint2 _23166 = (uint2(_23113) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23168 = _23166.y;
                        uint _23172 = _23166.x + (_23168 * 1664525u);
                        uint2 _39602 = uint2(_23172, _23168 + (_23172 * 1664525u));
                        uint2 _23185 = _39602 ^ (_39602 >> uint2(16u));
                        uint _23187 = _23185.y;
                        uint _23191 = _23185.x + (_23187 * 1664525u);
                        uint2 _39603 = uint2(_23191, _23187 + (_23191 * 1664525u));
                        uint2 _23204 = _39603 ^ (_39603 >> uint2(16u));
                        uint2 _23218 = (uint2(_23113 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23220 = _23218.y;
                        uint _23224 = _23218.x + (_23220 * 1664525u);
                        uint2 _39604 = uint2(_23224, _23220 + (_23224 * 1664525u));
                        uint2 _23237 = _39604 ^ (_39604 >> uint2(16u));
                        uint _23239 = _23237.y;
                        uint _23243 = _23237.x + (_23239 * 1664525u);
                        uint2 _39605 = uint2(_23243, _23239 + (_23243 * 1664525u));
                        uint2 _23256 = _39605 ^ (_39605 >> uint2(16u));
                        uint2 _23270 = (uint2(_23113 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23272 = _23270.y;
                        uint _23276 = _23270.x + (_23272 * 1664525u);
                        uint2 _39606 = uint2(_23276, _23272 + (_23276 * 1664525u));
                        uint2 _23289 = _39606 ^ (_39606 >> uint2(16u));
                        uint _23291 = _23289.y;
                        uint _23295 = _23289.x + (_23291 * 1664525u);
                        uint2 _39607 = uint2(_23295, _23291 + (_23295 * 1664525u));
                        uint2 _23308 = _39607 ^ (_39607 >> uint2(16u));
                        uint2 _23322 = (uint2(_23113 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23324 = _23322.y;
                        uint _23328 = _23322.x + (_23324 * 1664525u);
                        uint2 _39608 = uint2(_23328, _23324 + (_23328 * 1664525u));
                        uint2 _23341 = _39608 ^ (_39608 >> uint2(16u));
                        uint _23343 = _23341.y;
                        uint _23347 = _23341.x + (_23343 * 1664525u);
                        uint2 _39609 = uint2(_23347, _23343 + (_23347 * 1664525u));
                        uint2 _23360 = _39609 ^ (_39609 >> uint2(16u));
                        float _23148 = _23121.x;
                        float2 _19672 = (_5122._m0.xy * 9.0) + float2(71.0);
                        float2 _23380 = fract(_19672);
                        int2 _23383 = int2(floor(_19672));
                        float2 _23391 = (_23380 * _23380) * (float2(3.0) - (_23380 * 2.0));
                        uint2 _23436 = (uint2(_23383) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23438 = _23436.y;
                        uint _23442 = _23436.x + (_23438 * 1664525u);
                        uint2 _39610 = uint2(_23442, _23438 + (_23442 * 1664525u));
                        uint2 _23455 = _39610 ^ (_39610 >> uint2(16u));
                        uint _23457 = _23455.y;
                        uint _23461 = _23455.x + (_23457 * 1664525u);
                        uint2 _39611 = uint2(_23461, _23457 + (_23461 * 1664525u));
                        uint2 _23474 = _39611 ^ (_39611 >> uint2(16u));
                        uint2 _23488 = (uint2(_23383 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23490 = _23488.y;
                        uint _23494 = _23488.x + (_23490 * 1664525u);
                        uint2 _39612 = uint2(_23494, _23490 + (_23494 * 1664525u));
                        uint2 _23507 = _39612 ^ (_39612 >> uint2(16u));
                        uint _23509 = _23507.y;
                        uint _23513 = _23507.x + (_23509 * 1664525u);
                        uint2 _39613 = uint2(_23513, _23509 + (_23513 * 1664525u));
                        uint2 _23526 = _39613 ^ (_39613 >> uint2(16u));
                        uint2 _23540 = (uint2(_23383 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23542 = _23540.y;
                        uint _23546 = _23540.x + (_23542 * 1664525u);
                        uint2 _39614 = uint2(_23546, _23542 + (_23546 * 1664525u));
                        uint2 _23559 = _39614 ^ (_39614 >> uint2(16u));
                        uint _23561 = _23559.y;
                        uint _23565 = _23559.x + (_23561 * 1664525u);
                        uint2 _39615 = uint2(_23565, _23561 + (_23565 * 1664525u));
                        uint2 _23578 = _39615 ^ (_39615 >> uint2(16u));
                        uint2 _23592 = (uint2(_23383 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23594 = _23592.y;
                        uint _23598 = _23592.x + (_23594 * 1664525u);
                        uint2 _39616 = uint2(_23598, _23594 + (_23598 * 1664525u));
                        uint2 _23611 = _39616 ^ (_39616 >> uint2(16u));
                        uint _23613 = _23611.y;
                        uint _23617 = _23611.x + (_23613 * 1664525u);
                        uint2 _39617 = uint2(_23617, _23613 + (_23617 * 1664525u));
                        uint2 _23630 = _39617 ^ (_39617 >> uint2(16u));
                        float _23418 = _23391.x;
                        float _19676 = (((mix(mix(float((_22934.x ^ _22934.y) >> 8u) * 5.9604644775390625e-08, float((_22986.x ^ _22986.y) >> 8u) * 5.9604644775390625e-08, _22878), mix(float((_23038.x ^ _23038.y) >> 8u) * 5.9604644775390625e-08, float((_23090.x ^ _23090.y) >> 8u) * 5.9604644775390625e-08, _22878), _22851.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_23204.x ^ _23204.y) >> 8u) * 5.9604644775390625e-08, float((_23256.x ^ _23256.y) >> 8u) * 5.9604644775390625e-08, _23148), mix(float((_23308.x ^ _23308.y) >> 8u) * 5.9604644775390625e-08, float((_23360.x ^ _23360.y) >> 8u) * 5.9604644775390625e-08, _23148), _23121.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_23474.x ^ _23474.y) >> 8u) * 5.9604644775390625e-08, float((_23526.x ^ _23526.y) >> 8u) * 5.9604644775390625e-08, _23418), mix(float((_23578.x ^ _23578.y) >> 8u) * 5.9604644775390625e-08, float((_23630.x ^ _23630.y) >> 8u) * 5.9604644775390625e-08, _23418), _23391.y) - 0.5) * 0.02999999932944774627685546875);
                        float _19679 = _19653.z;
                        float _19682 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _19679 + fast::clamp(_19676, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _19686 = powr(abs(_19653.xy), float2(4.0));
                        float2 _19695 = _19686 / float2((_19686.x + _19686.y) + 9.9999997473787516355514526367188e-05);
                        float _19701 = _19695.x;
                        float _19702 = mix(_5122._m0.y, _5122._m0.x, _19701);
                        float2 _19713 = float2(_5122._m0.xz);
                        float2 _19714 = _19713 * 0.20000000298023223876953125;
                        float2 _23646 = dfdx(_19714);
                        float2 _23648 = dfdy(_19714);
                        float2 _23652 = float2(int2(_1204.get_width(), _1204.get_height()));
                        float _23656 = _23652.x;
                        float _23659 = floor((_23652.y / _23656) + 0.5);
                        float _23675 = (0.5 * exp2(log2(fast::max(fast::max(length(_23646), length(_23648)) * _23656, 1.0)))) / _23656;
                        float2 _23683 = fast::clamp(fract(_19714), float2(_23675), float2(1.0 - _23675));
                        float2 _23697 = float2(1.0, 1.0 / _23659);
                        float2 _19720 = float2(_5122._m0.yz);
                        float2 _19721 = _19720 * 0.20000000298023223876953125;
                        float2 _23716 = dfdx(_19721);
                        float2 _23718 = dfdy(_19721);
                        float2 _23722 = float2(int2(_1204.get_width(), _1204.get_height()));
                        float _23726 = _23722.x;
                        float _23729 = floor((_23722.y / _23726) + 0.5);
                        float _23745 = (0.5 * exp2(log2(fast::max(fast::max(length(_23716), length(_23718)) * _23726, 1.0)))) / _23726;
                        float2 _23753 = fast::clamp(fract(_19721), float2(_23745), float2(1.0 - _23745));
                        float2 _23767 = float2(1.0, 1.0 / _23729);
                        float3 _19725 = float3(_19701);
                        float2 _19728 = _5122._m0.xy * 0.20000000298023223876953125;
                        float2 _23786 = dfdx(_19728);
                        float2 _23788 = dfdy(_19728);
                        float2 _23792 = float2(int2(_1204.get_width(), _1204.get_height()));
                        float _23796 = _23792.x;
                        float _23799 = floor((_23792.y / _23796) + 0.5);
                        float _23815 = (0.5 * exp2(log2(fast::max(fast::max(length(_23786), length(_23788)) * _23796, 1.0)))) / _23796;
                        float2 _23823 = fast::clamp(fract(_19728), float2(_23815), float2(1.0 - _23815));
                        float2 _23837 = float2(1.0, 1.0 / _23799);
                        float3 _19731 = float3(smoothstep(0.5, 0.800000011920928955078125, _19679));
                        float2 _19740 = (_19713 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23856 = dfdx(_19740);
                        float2 _23858 = dfdy(_19740);
                        float2 _23862 = float2(int2(_1204.get_width(), _1204.get_height()));
                        float _23866 = _23862.x;
                        float _23869 = floor((_23862.y / _23866) + 0.5);
                        float _23885 = (0.5 * exp2(log2(fast::max(fast::max(length(_23856), length(_23858)) * _23866, 1.0)))) / _23866;
                        float2 _23893 = fast::clamp(fract(_19740), float2(_23885), float2(1.0 - _23885));
                        float2 _23907 = float2(1.0, 1.0 / _23869);
                        float2 _19749 = (_19720 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23926 = dfdx(_19749);
                        float2 _23928 = dfdy(_19749);
                        float2 _23932 = float2(int2(_1204.get_width(), _1204.get_height()));
                        float _23936 = _23932.x;
                        float _23939 = floor((_23932.y / _23936) + 0.5);
                        float _23955 = (0.5 * exp2(log2(fast::max(fast::max(length(_23926), length(_23928)) * _23936, 1.0)))) / _23936;
                        float2 _23963 = fast::clamp(fract(_19749), float2(_23955), float2(1.0 - _23955));
                        float2 _23977 = float2(1.0, 1.0 / _23939);
                        float2 _19758 = (_5122._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23996 = dfdx(_19758);
                        float2 _23998 = dfdy(_19758);
                        float2 _24002 = float2(int2(_1204.get_width(), _1204.get_height()));
                        float _24006 = _24002.x;
                        float _24009 = floor((_24002.y / _24006) + 0.5);
                        float _24025 = (0.5 * exp2(log2(fast::max(fast::max(length(_23996), length(_23998)) * _24006, 1.0)))) / _24006;
                        float2 _24033 = fast::clamp(fract(_19758), float2(_24025), float2(1.0 - _24025));
                        float2 _24047 = float2(1.0, 1.0 / _24009);
                        float2 _19766 = (_5122._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _24070 = fract(_19766);
                        int2 _24073 = int2(floor(_19766));
                        float2 _24081 = (_24070 * _24070) * (float2(3.0) - (_24070 * 2.0));
                        uint2 _24126 = (uint2(_24073) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24128 = _24126.y;
                        uint _24132 = _24126.x + (_24128 * 1664525u);
                        uint2 _39618 = uint2(_24132, _24128 + (_24132 * 1664525u));
                        uint2 _24145 = _39618 ^ (_39618 >> uint2(16u));
                        uint _24147 = _24145.y;
                        uint _24151 = _24145.x + (_24147 * 1664525u);
                        uint2 _39619 = uint2(_24151, _24147 + (_24151 * 1664525u));
                        uint2 _24164 = _39619 ^ (_39619 >> uint2(16u));
                        uint2 _24178 = (uint2(_24073 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24180 = _24178.y;
                        uint _24184 = _24178.x + (_24180 * 1664525u);
                        uint2 _39620 = uint2(_24184, _24180 + (_24184 * 1664525u));
                        uint2 _24197 = _39620 ^ (_39620 >> uint2(16u));
                        uint _24199 = _24197.y;
                        uint _24203 = _24197.x + (_24199 * 1664525u);
                        uint2 _39621 = uint2(_24203, _24199 + (_24203 * 1664525u));
                        uint2 _24216 = _39621 ^ (_39621 >> uint2(16u));
                        uint2 _24230 = (uint2(_24073 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24232 = _24230.y;
                        uint _24236 = _24230.x + (_24232 * 1664525u);
                        uint2 _39622 = uint2(_24236, _24232 + (_24236 * 1664525u));
                        uint2 _24249 = _39622 ^ (_39622 >> uint2(16u));
                        uint _24251 = _24249.y;
                        uint _24255 = _24249.x + (_24251 * 1664525u);
                        uint2 _39623 = uint2(_24255, _24251 + (_24255 * 1664525u));
                        uint2 _24268 = _39623 ^ (_39623 >> uint2(16u));
                        uint2 _24282 = (uint2(_24073 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24284 = _24282.y;
                        uint _24288 = _24282.x + (_24284 * 1664525u);
                        uint2 _39624 = uint2(_24288, _24284 + (_24288 * 1664525u));
                        uint2 _24301 = _39624 ^ (_39624 >> uint2(16u));
                        uint _24303 = _24301.y;
                        uint _24307 = _24301.x + (_24303 * 1664525u);
                        uint2 _39625 = uint2(_24307, _24303 + (_24307 * 1664525u));
                        uint2 _24320 = _39625 ^ (_39625 >> uint2(16u));
                        float _24108 = _24081.x;
                        float2 _19779 = (float2(_5122._m0.x + _5122._m0.y, _5122._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _24340 = fract(_19779);
                        int2 _24343 = int2(floor(_19779));
                        float2 _24351 = (_24340 * _24340) * (float2(3.0) - (_24340 * 2.0));
                        uint2 _24396 = (uint2(_24343) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24398 = _24396.y;
                        uint _24402 = _24396.x + (_24398 * 1664525u);
                        uint2 _39626 = uint2(_24402, _24398 + (_24402 * 1664525u));
                        uint2 _24415 = _39626 ^ (_39626 >> uint2(16u));
                        uint _24417 = _24415.y;
                        uint _24421 = _24415.x + (_24417 * 1664525u);
                        uint2 _39627 = uint2(_24421, _24417 + (_24421 * 1664525u));
                        uint2 _24434 = _39627 ^ (_39627 >> uint2(16u));
                        uint2 _24448 = (uint2(_24343 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24450 = _24448.y;
                        uint _24454 = _24448.x + (_24450 * 1664525u);
                        uint2 _39628 = uint2(_24454, _24450 + (_24454 * 1664525u));
                        uint2 _24467 = _39628 ^ (_39628 >> uint2(16u));
                        uint _24469 = _24467.y;
                        uint _24473 = _24467.x + (_24469 * 1664525u);
                        uint2 _39629 = uint2(_24473, _24469 + (_24473 * 1664525u));
                        uint2 _24486 = _39629 ^ (_39629 >> uint2(16u));
                        uint2 _24500 = (uint2(_24343 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24502 = _24500.y;
                        uint _24506 = _24500.x + (_24502 * 1664525u);
                        uint2 _39630 = uint2(_24506, _24502 + (_24506 * 1664525u));
                        uint2 _24519 = _39630 ^ (_39630 >> uint2(16u));
                        uint _24521 = _24519.y;
                        uint _24525 = _24519.x + (_24521 * 1664525u);
                        uint2 _39631 = uint2(_24525, _24521 + (_24525 * 1664525u));
                        uint2 _24538 = _39631 ^ (_39631 >> uint2(16u));
                        uint2 _24552 = (uint2(_24343 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24554 = _24552.y;
                        uint _24558 = _24552.x + (_24554 * 1664525u);
                        uint2 _39632 = uint2(_24558, _24554 + (_24558 * 1664525u));
                        uint2 _24571 = _39632 ^ (_39632 >> uint2(16u));
                        uint _24573 = _24571.y;
                        uint _24577 = _24571.x + (_24573 * 1664525u);
                        uint2 _39633 = uint2(_24577, _24573 + (_24577 * 1664525u));
                        uint2 _24590 = _39633 ^ (_39633 >> uint2(16u));
                        float _24378 = _24351.x;
                        float2 _19802 = float2(_19702 * 0.17000000178813934326171875, _5122._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _24610 = fract(_19802);
                        int2 _24613 = int2(floor(_19802));
                        float2 _24621 = (_24610 * _24610) * (float2(3.0) - (_24610 * 2.0));
                        uint2 _24666 = (uint2(_24613) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24668 = _24666.y;
                        uint _24672 = _24666.x + (_24668 * 1664525u);
                        uint2 _39634 = uint2(_24672, _24668 + (_24672 * 1664525u));
                        uint2 _24685 = _39634 ^ (_39634 >> uint2(16u));
                        uint _24687 = _24685.y;
                        uint _24691 = _24685.x + (_24687 * 1664525u);
                        uint2 _39635 = uint2(_24691, _24687 + (_24691 * 1664525u));
                        uint2 _24704 = _39635 ^ (_39635 >> uint2(16u));
                        uint2 _24718 = (uint2(_24613 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24720 = _24718.y;
                        uint _24724 = _24718.x + (_24720 * 1664525u);
                        uint2 _39636 = uint2(_24724, _24720 + (_24724 * 1664525u));
                        uint2 _24737 = _39636 ^ (_39636 >> uint2(16u));
                        uint _24739 = _24737.y;
                        uint _24743 = _24737.x + (_24739 * 1664525u);
                        uint2 _39637 = uint2(_24743, _24739 + (_24743 * 1664525u));
                        uint2 _24756 = _39637 ^ (_39637 >> uint2(16u));
                        uint2 _24770 = (uint2(_24613 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24772 = _24770.y;
                        uint _24776 = _24770.x + (_24772 * 1664525u);
                        uint2 _39638 = uint2(_24776, _24772 + (_24776 * 1664525u));
                        uint2 _24789 = _39638 ^ (_39638 >> uint2(16u));
                        uint _24791 = _24789.y;
                        uint _24795 = _24789.x + (_24791 * 1664525u);
                        uint2 _39639 = uint2(_24795, _24791 + (_24795 * 1664525u));
                        uint2 _24808 = _39639 ^ (_39639 >> uint2(16u));
                        uint2 _24822 = (uint2(_24613 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24824 = _24822.y;
                        uint _24828 = _24822.x + (_24824 * 1664525u);
                        uint2 _39640 = uint2(_24828, _24824 + (_24828 * 1664525u));
                        uint2 _24841 = _39640 ^ (_39640 >> uint2(16u));
                        uint _24843 = _24841.y;
                        uint _24847 = _24841.x + (_24843 * 1664525u);
                        uint2 _39641 = uint2(_24847, _24843 + (_24847 * 1664525u));
                        uint2 _24860 = _39641 ^ (_39641 >> uint2(16u));
                        float _24648 = _24621.x;
                        float2 _19813 = float2(_19702 * 0.300000011920928955078125, 3.0);
                        float2 _24880 = fract(_19813);
                        int2 _24883 = int2(floor(_19813));
                        float2 _24891 = (_24880 * _24880) * (float2(3.0) - (_24880 * 2.0));
                        uint2 _24936 = (uint2(_24883) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24938 = _24936.y;
                        uint _24942 = _24936.x + (_24938 * 1664525u);
                        uint2 _39642 = uint2(_24942, _24938 + (_24942 * 1664525u));
                        uint2 _24955 = _39642 ^ (_39642 >> uint2(16u));
                        uint _24957 = _24955.y;
                        uint _24961 = _24955.x + (_24957 * 1664525u);
                        uint2 _39643 = uint2(_24961, _24957 + (_24961 * 1664525u));
                        uint2 _24974 = _39643 ^ (_39643 >> uint2(16u));
                        uint2 _24988 = (uint2(_24883 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24990 = _24988.y;
                        uint _24994 = _24988.x + (_24990 * 1664525u);
                        uint2 _39644 = uint2(_24994, _24990 + (_24994 * 1664525u));
                        uint2 _25007 = _39644 ^ (_39644 >> uint2(16u));
                        uint _25009 = _25007.y;
                        uint _25013 = _25007.x + (_25009 * 1664525u);
                        uint2 _39645 = uint2(_25013, _25009 + (_25013 * 1664525u));
                        uint2 _25026 = _39645 ^ (_39645 >> uint2(16u));
                        uint2 _25040 = (uint2(_24883 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25042 = _25040.y;
                        uint _25046 = _25040.x + (_25042 * 1664525u);
                        uint2 _39646 = uint2(_25046, _25042 + (_25046 * 1664525u));
                        uint2 _25059 = _39646 ^ (_39646 >> uint2(16u));
                        uint _25061 = _25059.y;
                        uint _25065 = _25059.x + (_25061 * 1664525u);
                        uint2 _39647 = uint2(_25065, _25061 + (_25065 * 1664525u));
                        uint2 _25078 = _39647 ^ (_39647 >> uint2(16u));
                        uint2 _25092 = (uint2(_24883 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25094 = _25092.y;
                        uint _25098 = _25092.x + (_25094 * 1664525u);
                        uint2 _39648 = uint2(_25098, _25094 + (_25098 * 1664525u));
                        uint2 _25111 = _39648 ^ (_39648 >> uint2(16u));
                        uint _25113 = _25111.y;
                        uint _25117 = _25111.x + (_25113 * 1664525u);
                        uint2 _39649 = uint2(_25117, _25113 + (_25117 * 1664525u));
                        uint2 _25130 = _39649 ^ (_39649 >> uint2(16u));
                        float _24918 = _24891.x;
                        float _19817 = fract(((_5122._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_24704.x ^ _24704.y) >> 8u) * 5.9604644775390625e-08, float((_24756.x ^ _24756.y) >> 8u) * 5.9604644775390625e-08, _24648), mix(float((_24808.x ^ _24808.y) >> 8u) * 5.9604644775390625e-08, float((_24860.x ^ _24860.y) >> 8u) * 5.9604644775390625e-08, _24648), _24621.y))) + (0.5 * mix(mix(float((_24974.x ^ _24974.y) >> 8u) * 5.9604644775390625e-08, float((_25026.x ^ _25026.y) >> 8u) * 5.9604644775390625e-08, _24918), mix(float((_25078.x ^ _25078.y) >> 8u) * 5.9604644775390625e-08, float((_25130.x ^ _25130.y) >> 8u) * 5.9604644775390625e-08, _24918), _24891.y)));
                        float2 _19826 = float2(_19702 * 0.3300000131130218505859375, _5122._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _25150 = fract(_19826);
                        int2 _25153 = int2(floor(_19826));
                        float2 _25161 = (_25150 * _25150) * (float2(3.0) - (_25150 * 2.0));
                        uint2 _25206 = (uint2(_25153) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25208 = _25206.y;
                        uint _25212 = _25206.x + (_25208 * 1664525u);
                        uint2 _39650 = uint2(_25212, _25208 + (_25212 * 1664525u));
                        uint2 _25225 = _39650 ^ (_39650 >> uint2(16u));
                        uint _25227 = _25225.y;
                        uint _25231 = _25225.x + (_25227 * 1664525u);
                        uint2 _39651 = uint2(_25231, _25227 + (_25231 * 1664525u));
                        uint2 _25244 = _39651 ^ (_39651 >> uint2(16u));
                        uint2 _25258 = (uint2(_25153 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25260 = _25258.y;
                        uint _25264 = _25258.x + (_25260 * 1664525u);
                        uint2 _39652 = uint2(_25264, _25260 + (_25264 * 1664525u));
                        uint2 _25277 = _39652 ^ (_39652 >> uint2(16u));
                        uint _25279 = _25277.y;
                        uint _25283 = _25277.x + (_25279 * 1664525u);
                        uint2 _39653 = uint2(_25283, _25279 + (_25283 * 1664525u));
                        uint2 _25296 = _39653 ^ (_39653 >> uint2(16u));
                        uint2 _25310 = (uint2(_25153 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25312 = _25310.y;
                        uint _25316 = _25310.x + (_25312 * 1664525u);
                        uint2 _39654 = uint2(_25316, _25312 + (_25316 * 1664525u));
                        uint2 _25329 = _39654 ^ (_39654 >> uint2(16u));
                        uint _25331 = _25329.y;
                        uint _25335 = _25329.x + (_25331 * 1664525u);
                        uint2 _39655 = uint2(_25335, _25331 + (_25335 * 1664525u));
                        uint2 _25348 = _39655 ^ (_39655 >> uint2(16u));
                        uint2 _25362 = (uint2(_25153 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25364 = _25362.y;
                        uint _25368 = _25362.x + (_25364 * 1664525u);
                        uint2 _39656 = uint2(_25368, _25364 + (_25368 * 1664525u));
                        uint2 _25381 = _39656 ^ (_39656 >> uint2(16u));
                        uint _25383 = _25381.y;
                        uint _25387 = _25381.x + (_25383 * 1664525u);
                        uint2 _39657 = uint2(_25387, _25383 + (_25387 * 1664525u));
                        uint2 _25400 = _39657 ^ (_39657 >> uint2(16u));
                        float _25188 = _25161.x;
                        float2 _19854 = float2((_19702 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5122._m0.z), _5122._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _25420 = fract(_19854);
                        int2 _25423 = int2(floor(_19854));
                        float2 _25431 = (_25420 * _25420) * (float2(3.0) - (_25420 * 2.0));
                        uint2 _25476 = (uint2(_25423) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25478 = _25476.y;
                        uint _25482 = _25476.x + (_25478 * 1664525u);
                        uint2 _39658 = uint2(_25482, _25478 + (_25482 * 1664525u));
                        uint2 _25495 = _39658 ^ (_39658 >> uint2(16u));
                        uint _25497 = _25495.y;
                        uint _25501 = _25495.x + (_25497 * 1664525u);
                        uint2 _39659 = uint2(_25501, _25497 + (_25501 * 1664525u));
                        uint2 _25514 = _39659 ^ (_39659 >> uint2(16u));
                        uint2 _25528 = (uint2(_25423 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25530 = _25528.y;
                        uint _25534 = _25528.x + (_25530 * 1664525u);
                        uint2 _39660 = uint2(_25534, _25530 + (_25534 * 1664525u));
                        uint2 _25547 = _39660 ^ (_39660 >> uint2(16u));
                        uint _25549 = _25547.y;
                        uint _25553 = _25547.x + (_25549 * 1664525u);
                        uint2 _39661 = uint2(_25553, _25549 + (_25553 * 1664525u));
                        uint2 _25566 = _39661 ^ (_39661 >> uint2(16u));
                        uint2 _25580 = (uint2(_25423 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25582 = _25580.y;
                        uint _25586 = _25580.x + (_25582 * 1664525u);
                        uint2 _39662 = uint2(_25586, _25582 + (_25586 * 1664525u));
                        uint2 _25599 = _39662 ^ (_39662 >> uint2(16u));
                        uint _25601 = _25599.y;
                        uint _25605 = _25599.x + (_25601 * 1664525u);
                        uint2 _39663 = uint2(_25605, _25601 + (_25605 * 1664525u));
                        uint2 _25618 = _39663 ^ (_39663 >> uint2(16u));
                        uint2 _25632 = (uint2(_25423 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25634 = _25632.y;
                        uint _25638 = _25632.x + (_25634 * 1664525u);
                        uint2 _39664 = uint2(_25638, _25634 + (_25638 * 1664525u));
                        uint2 _25651 = _39664 ^ (_39664 >> uint2(16u));
                        uint _25653 = _25651.y;
                        uint _25657 = _25651.x + (_25653 * 1664525u);
                        uint2 _39665 = uint2(_25657, _25653 + (_25657 * 1664525u));
                        uint2 _25670 = _39665 ^ (_39665 >> uint2(16u));
                        float _25458 = _25431.x;
                        float2 _19868 = float2(_19702 * 2.099999904632568359375, _5122._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _25690 = fract(_19868);
                        int2 _25693 = int2(floor(_19868));
                        float2 _25701 = (_25690 * _25690) * (float2(3.0) - (_25690 * 2.0));
                        uint2 _25746 = (uint2(_25693) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25748 = _25746.y;
                        uint _25752 = _25746.x + (_25748 * 1664525u);
                        uint2 _39666 = uint2(_25752, _25748 + (_25752 * 1664525u));
                        uint2 _25765 = _39666 ^ (_39666 >> uint2(16u));
                        uint _25767 = _25765.y;
                        uint _25771 = _25765.x + (_25767 * 1664525u);
                        uint2 _39667 = uint2(_25771, _25767 + (_25771 * 1664525u));
                        uint2 _25784 = _39667 ^ (_39667 >> uint2(16u));
                        uint2 _25798 = (uint2(_25693 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25800 = _25798.y;
                        uint _25804 = _25798.x + (_25800 * 1664525u);
                        uint2 _39668 = uint2(_25804, _25800 + (_25804 * 1664525u));
                        uint2 _25817 = _39668 ^ (_39668 >> uint2(16u));
                        uint _25819 = _25817.y;
                        uint _25823 = _25817.x + (_25819 * 1664525u);
                        uint2 _39669 = uint2(_25823, _25819 + (_25823 * 1664525u));
                        uint2 _25836 = _39669 ^ (_39669 >> uint2(16u));
                        uint2 _25850 = (uint2(_25693 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25852 = _25850.y;
                        uint _25856 = _25850.x + (_25852 * 1664525u);
                        uint2 _39670 = uint2(_25856, _25852 + (_25856 * 1664525u));
                        uint2 _25869 = _39670 ^ (_39670 >> uint2(16u));
                        uint _25871 = _25869.y;
                        uint _25875 = _25869.x + (_25871 * 1664525u);
                        uint2 _39671 = uint2(_25875, _25871 + (_25875 * 1664525u));
                        uint2 _25888 = _39671 ^ (_39671 >> uint2(16u));
                        uint2 _25902 = (uint2(_25693 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25904 = _25902.y;
                        uint _25908 = _25902.x + (_25904 * 1664525u);
                        uint2 _39672 = uint2(_25908, _25904 + (_25908 * 1664525u));
                        uint2 _25921 = _39672 ^ (_39672 >> uint2(16u));
                        uint _25923 = _25921.y;
                        uint _25927 = _25921.x + (_25923 * 1664525u);
                        uint2 _39673 = uint2(_25927, _25923 + (_25927 * 1664525u));
                        uint2 _25940 = _39673 ^ (_39673 >> uint2(16u));
                        float _25728 = _25701.x;
                        float3 _19878 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1204.sample(_1204Smplr, float2(_23683.x, (_23683.y + 1.0) / _23659), gradient2d(_23646 * _23697, _23648 * _23697)).xyz, _1204.sample(_1204Smplr, float2(_23753.x, (_23753.y + 1.0) / _23729), gradient2d(_23716 * _23767, _23718 * _23767)).xyz, _19725), _1204.sample(_1204Smplr, float2(_23823.x, (_23823.y + 1.0) / _23799), gradient2d(_23786 * _23837, _23788 * _23837)).xyz, _19731), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1204.sample(_1204Smplr, float2(_23893.x, (_23893.y + 1.0) / _23869), gradient2d(_23856 * _23907, _23858 * _23907)).xyz, _1204.sample(_1204Smplr, float2(_23963.x, (_23963.y + 1.0) / _23939), gradient2d(_23926 * _23977, _23928 * _23977)).xyz, _19725), _1204.sample(_1204Smplr, float2(_24033.x, (_24033.y + 1.0) / _24009), gradient2d(_23996 * _24047, _23998 * _24047)).xyz, _19731), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _19817) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _19817))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _19817) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_25244.x ^ _25244.y) >> 8u) * 5.9604644775390625e-08, float((_25296.x ^ _25296.y) >> 8u) * 5.9604644775390625e-08, _25188), mix(float((_25348.x ^ _25348.y) >> 8u) * 5.9604644775390625e-08, float((_25400.x ^ _25400.y) >> 8u) * 5.9604644775390625e-08, _25188), _25161.y)))));
                        float _19883 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_25514.x ^ _25514.y) >> 8u) * 5.9604644775390625e-08, float((_25566.x ^ _25566.y) >> 8u) * 5.9604644775390625e-08, _25458), mix(float((_25618.x ^ _25618.y) >> 8u) * 5.9604644775390625e-08, float((_25670.x ^ _25670.y) >> 8u) * 5.9604644775390625e-08, _25458), _25431.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_25784.x ^ _25784.y) >> 8u) * 5.9604644775390625e-08, float((_25836.x ^ _25836.y) >> 8u) * 5.9604644775390625e-08, _25728), mix(float((_25888.x ^ _25888.y) >> 8u) * 5.9604644775390625e-08, float((_25940.x ^ _25940.y) >> 8u) * 5.9604644775390625e-08, _25728), _25701.y) - 0.5))));
                        float _19888 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_24164.x ^ _24164.y) >> 8u) * 5.9604644775390625e-08, float((_24216.x ^ _24216.y) >> 8u) * 5.9604644775390625e-08, _24108), mix(float((_24268.x ^ _24268.y) >> 8u) * 5.9604644775390625e-08, float((_24320.x ^ _24320.y) >> 8u) * 5.9604644775390625e-08, _24108), _24081.y)) + (0.4000000059604644775390625 * mix(mix(float((_24434.x ^ _24434.y) >> 8u) * 5.9604644775390625e-08, float((_24486.x ^ _24486.y) >> 8u) * 5.9604644775390625e-08, _24378), mix(float((_24538.x ^ _24538.y) >> 8u) * 5.9604644775390625e-08, float((_24590.x ^ _24590.y) >> 8u) * 5.9604644775390625e-08, _24378), _24351.y)));
                        float _19905 = fast::max(fast::max(_36921, _19641 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _19682));
                        if ((_19905 * _5122._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_5154 = float4(0.0);
                            break;
                        }
                        _36926 = float4(mix(mix(_36920, _21265 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_19641)), ((_19878 * (1.0 - _19883)) * (0.800000011920928955078125 + _19888)) / fast::max(_1080._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19682)), _19905);
                    }
                    else
                    {
                        float4 _36904;
                        do
                        {
                            if ((_1080._m13 & 2048) == 2048)
                            {
                                _36904 = mix(_1204.sample(_1204Smplr, _36903), _1208.sample(_1208Smplr, _36903), float4(_1080._m20));
                                break;
                            }
                            _36904 = _1204.sample(_1204Smplr, _36903);
                            break;
                        } while(false);
                        _36926 = _36904;
                    }
                    _36925 = _36926;
                }
                _36924 = _36925;
            }
            float4 _5723 = _36924 * _5122._m8;
            float4 _36929;
            if (_379._m26 == 2)
            {
                float3 _36927;
                do
                {
                    int3 _26031 = clamp(int3(floor(((_5122._m0 - _379._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_379._m5._m3.xyz) - int3(1));
                    int _26058 = (((((_26031.z * int(_379._m5._m3.y)) + _26031.y) * int(_379._m5._m3.x)) + _26031.x) * 2) + 1;
                    if (_1394._m0[_26058] < 3)
                    {
                        _36927 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1394._m0[_26058] < 6)
                        {
                            _36927 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1394._m0[_26058] < 9)
                            {
                                _36927 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _36927 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _25980 = _36927 * (0.5 + dot(_5723.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _36532 = _5723;
                _36532.x = _25980.x;
                _36532.y = _25980.y;
                _36532.z = _25980.z;
                _36929 = _36532;
            }
            else
            {
                _36929 = _5723;
            }
            out.m_5154 = _36929;
            if ((_1080._m13 & 65536) == 65536)
            {
                float _26077 = _5379 - _379._m17;
                float _26079 = fast::clamp(_26077 * 0.0078125, 0.0, 1.0);
                float3 _37425;
                float3 _37426;
                float3 _37431;
                if (_26079 < 1.0)
                {
                    float4 _37353;
                    float3 _37354;
                    if ((_1080._m13 & 131072) == 131072)
                    {
                        _37354 = fast::normalize(_5122._m3);
                        _37353 = float4(_36929.xyz, powr(1.0 + _1080._m10, 4.0));
                    }
                    else
                    {
                        float3 _26211 = float3(_36892, 1.0);
                        float3 _26222 = float3(_1080._m9, _1080._m9, 1.0);
                        float3 _26245 = float3(_36892, 2.0);
                        float4 _26246 = _1056.sample(_1056Smplr, _26245.xy, uint(rint(_26245.z)));
                        float2 _26267;
                        _26267.x = _1056.calculate_clamped_lod(_1056Smplr, _36892);
                        _26267.y = _1056.calculate_unclamped_lod(_1056Smplr, _36892);
                        float _26289 = powr(1.0 + (_1080._m10 * _26246.w), 4.0);
                        _37354 = fast::normalize(float3x3(_5122._m4, _5122._m5, _5122._m3) * (((_1056.sample(_1056Smplr, _26211.xy, uint(rint(_26211.z))).xyz * 2.0) - float3(1.0)) * _26222));
                        _37353 = float4(_26246.xyz, _26289 * fast::min(1.0 / (1.0 + (_26289 * ((1.0 / fast::clamp(length(((_1056.sample(_1056Smplr, _26211.xy, uint(rint(_26211.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _26222), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_26289 * ((1.0 / fast::clamp(length(((_1056.sample(_1056Smplr, _26211.xy, uint(rint(_26211.z)), level(fast::max(1.0, _26267.x))).xyz * 2.0) - float3(1.0)) * _26222), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _26345 = powr(fast::max(_37353.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _26198 = _26345.x;
                    float4 _36539;
                    _36539.x = _26198;
                    float _26200 = _26345.y;
                    _36539.y = _26200;
                    float _26202 = _26345.z;
                    _36539.z = _26202;
                    float _26353 = fract(sin(dot(_5122._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _26091 = sin(_26353);
                    float _26093 = cos(_26353);
                    float3 _26468 = fast::normalize(_5122._m1);
                    float _26489 = 0.5 * _26468.z;
                    float4 _26527 = _1483.sample(_1483Smplr, _5122._m7);
                    float4 _26534 = _1483.sample(_1483Smplr, _5122._m7);
                    float _26499 = fast::max(0.25, _26527.y) * (1.0 - (_26534.x * _379._m16));
                    float3 _37356;
                    _37356 = float3(0.0);
                    for (int _37355 = 0; _37355 < _379._m27; )
                    {
                        float3 _26587 = (_379._m29[_37355]._m1.xyz * _379._m29[_37355]._m1.w) * _379._m13;
                        _37356 += (powr(fast::max(mix(float3(dot(_26587, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26587, float3(_379._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_379._m29[_37355]._m0.z, 0.0));
                        _37355++;
                        continue;
                    }
                    float3 _26522 = (powr(fast::max((powr(float3(2.0) + _951.sample(_951Smplr, _26468, level(6.0)).xyz, float3(2.0)) * float3(_379._m12)) * _26499, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _26489)) + (((_37356 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_26499), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _26489));
                    float3 _37368;
                    float3 _37371;
                    if (_379._m23 == 0)
                    {
                        int3 _26628 = clamp(int3(floor(((_5122._m0 - _379._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_379._m5._m3.xyz) - int3(1));
                        int _26649 = ((((_26628.z * int(_379._m5._m3.y)) + _26628.y) * int(_379._m5._m3.x)) + _26628.x) * 2;
                        int _26655 = _26649 + 1;
                        float3 _37369;
                        float3 _37372;
                        _37372 = float3(0.0);
                        _37369 = float3(0.0);
                        float3 _38124;
                        float3 _38125;
                        for (int _37357 = 0; _37357 < _1394._m0[_26655]; _37372 = _38125, _37369 = _38124, _37357++)
                        {
                            int _26398 = _1394._m0[_26649] + _37357;
                            do
                            {
                                float3 _26696 = _4257._m1[_1411._m0[_26398]]._m0.xyz - _5122._m0;
                                float _26705 = fast::clamp(1.0 - (length(_26696) / _4257._m1[_1411._m0[_26398]]._m0.w), 0.0, 1.0);
                                if (_26705 <= 0.0)
                                {
                                    _38125 = _37372;
                                    _38124 = _37369;
                                    break;
                                }
                                float3 _26719 = fast::normalize(_379._m2 * float4(_26696, 0.0)).xyz;
                                bool _26730 = _1080._m13 != 0;
                                float _26734 = dot(_26719, _37354);
                                float _37940;
                                if ((((_1080._m7 & 112) != int(0u)) || ((_1080._m7 & 8) != int(0u))) || _26730)
                                {
                                    _37940 = abs(_26734);
                                }
                                else
                                {
                                    _37940 = fast::max(0.0, _26734);
                                }
                                if ((_26705 * _37940) <= 0.0)
                                {
                                    _38125 = _37372;
                                    _38124 = _37369;
                                    break;
                                }
                                float3 _26827 = (_4257._m1[_1411._m0[_26398]]._m1.xyz * _4257._m1[_1411._m0[_26398]]._m1.w) * _379._m13;
                                float3 _26840 = powr(fast::max(mix(float3(dot(_26827, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26827, float3(_379._m14)) * _26705, float3(0.0)), float3(2.2000000476837158203125));
                                float _37998;
                                do
                                {
                                    if (_4257._m1[_1411._m0[_26398]]._m2.x < 0.0)
                                    {
                                        _37998 = 1.0;
                                        break;
                                    }
                                    float2 _26903 = float2(int2(_3393.get_width(), _3393.get_height()));
                                    float2 _26910 = _4257._m1[_1411._m0[_26398]]._m2 / _26903;
                                    float3 _26920 = _5122._m0 - _4257._m1[_1411._m0[_26398]]._m0.xyz;
                                    float _26932 = ((_4257._m1[_1411._m0[_26398]]._m0.w * 3.0) * (length(_26920) / _4257._m1[_1411._m0[_26398]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _26954 = (_5122._m0 + ((_5122._m1 * _26932) * (1.0 - fast::max(dot(_5122._m1, fast::normalize(-_26920)), 0.0)))) - _4257._m1[_1411._m0[_26398]]._m0.xyz;
                                    float _26960 = length(_26954) / _4257._m1[_1411._m0[_26398]]._m0.w;
                                    float3 _27091 = abs(_26954);
                                    float _27093 = _27091.x;
                                    float _27095 = _27091.y;
                                    bool _27096 = _27093 >= _27095;
                                    bool _27104;
                                    if (_27096)
                                    {
                                        _27104 = _27093 >= _27091.z;
                                    }
                                    else
                                    {
                                        _27104 = _27096;
                                    }
                                    int _37943;
                                    if (_27104)
                                    {
                                        _37943 = (_26954.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27130 = _27095 >= _27093;
                                        bool _27138;
                                        if (_27130)
                                        {
                                            _27138 = _27095 >= _27091.z;
                                        }
                                        else
                                        {
                                            _27138 = _27130;
                                        }
                                        int _37945;
                                        if (_27138)
                                        {
                                            _37945 = (_26954.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _37945 = (_26954.z > 0.0) ? 4 : 5;
                                        }
                                        _37943 = _37945;
                                    }
                                    float3 _37948;
                                    float3 _37953;
                                    if (_37943 == 0)
                                    {
                                        _37953 = float3(0.0, -1.0, 0.0);
                                        _37948 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _37949;
                                        float3 _37954;
                                        if (_37943 == 1)
                                        {
                                            _37954 = float3(0.0, -1.0, 0.0);
                                            _37949 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _37950;
                                            float3 _37955;
                                            if (_37943 == 2)
                                            {
                                                _37955 = float3(0.0, 0.0, 1.0);
                                                _37950 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _27202 = _37943 == 3;
                                                float3 _37951;
                                                if (_27202)
                                                {
                                                    _37951 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _37951 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_37943 == 4));
                                                }
                                                _37955 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_27202));
                                                _37950 = _37951;
                                            }
                                            _37954 = _37955;
                                            _37949 = _37950;
                                        }
                                        _37953 = _37954;
                                        _37948 = _37949;
                                    }
                                    float2 _26972 = float2(0.5) / _26903;
                                    float2 _26975 = _26910 + _26972;
                                    float2 _26981 = (_26910 + float2(0.03125)) - _26972;
                                    float _26988 = _26705 * fast::clamp(1.0 - (_5379 * 0.00048828125), 0.0, 1.0);
                                    int _37958;
                                    if (_26988 > 0.300000011920928955078125)
                                    {
                                        _37958 = 1;
                                    }
                                    else
                                    {
                                        _37958 = (_26988 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _27001 = max(1, (_379._m18 / _37958));
                                    float _37960;
                                    _37960 = 0.0;
                                    float _27075;
                                    for (int _37959 = 0; _37959 < _27001; _37960 = _27075, _37959++)
                                    {
                                        float3 _27047 = _26954 + (((_37948 * ((_26093 * _3658[_37959].x) - (_26091 * _3658[_37959].y))) - (_37953 * ((_26091 * _3658[_37959].x) + (_26093 * _3658[_37959].y)))) * _26932);
                                        float3 _27219 = abs(_27047);
                                        float _27221 = _27219.x;
                                        float _27223 = _27219.y;
                                        bool _27224 = _27221 >= _27223;
                                        bool _27232;
                                        if (_27224)
                                        {
                                            _27232 = _27221 >= _27219.z;
                                        }
                                        else
                                        {
                                            _27232 = _27224;
                                        }
                                        float _37961;
                                        float _37966;
                                        float _37971;
                                        int _37976;
                                        if (_27232)
                                        {
                                            bool _27238 = _27047.x > 0.0;
                                            float _37962;
                                            if (_27238)
                                            {
                                                _37962 = -_27047.z;
                                            }
                                            else
                                            {
                                                _37962 = _27047.z;
                                            }
                                            _37976 = _27238 ? 0 : 1;
                                            _37971 = _27221;
                                            _37966 = -_27047.y;
                                            _37961 = _37962;
                                        }
                                        else
                                        {
                                            bool _27258 = _27223 >= _27221;
                                            bool _27266;
                                            if (_27258)
                                            {
                                                _27266 = _27223 >= _27219.z;
                                            }
                                            else
                                            {
                                                _27266 = _27258;
                                            }
                                            float _37963;
                                            float _37968;
                                            float _37973;
                                            int _37978;
                                            if (_27266)
                                            {
                                                bool _27272 = _27047.y > 0.0;
                                                float _37969;
                                                if (_27272)
                                                {
                                                    _37969 = _27047.z;
                                                }
                                                else
                                                {
                                                    _37969 = -_27047.z;
                                                }
                                                _37978 = _27272 ? 2 : 3;
                                                _37973 = _27223;
                                                _37968 = _37969;
                                                _37963 = _27047.x;
                                            }
                                            else
                                            {
                                                bool _27290 = _27047.z > 0.0;
                                                float _37965;
                                                if (_27290)
                                                {
                                                    _37965 = _27047.x;
                                                }
                                                else
                                                {
                                                    _37965 = -_27047.x;
                                                }
                                                _37978 = _27290 ? 4 : 5;
                                                _37973 = _27219.z;
                                                _37968 = -_27047.y;
                                                _37963 = _37965;
                                            }
                                            _37976 = _37978;
                                            _37971 = _37973;
                                            _37966 = _37968;
                                            _37961 = _37963;
                                        }
                                        float2 _27315 = (float2(_37961, _37966) / float2(2.0 * _37971)) + float2(0.5);
                                        _27315.y = 1.0 - _27315.y;
                                        float3 _27071 = float3(fast::clamp(_26910 + (_27315 * float2(0.03125)), _26975, _26981), _26960);
                                        float _37981;
                                        do
                                        {
                                            if (_37976 == 0)
                                            {
                                                _37981 = _3393.sample_compare(_3393Smplr, _27071.xy, _26960);
                                                break;
                                            }
                                            else
                                            {
                                                if (_37976 == 1)
                                                {
                                                    _37981 = _3404.sample_compare(_3404Smplr, _27071.xy, _26960);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_37976 == 2)
                                                    {
                                                        _37981 = _3415.sample_compare(_3415Smplr, _27071.xy, _26960);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_37976 == 3)
                                                        {
                                                            _37981 = _3426.sample_compare(_3426Smplr, _27071.xy, _26960);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_37976 == 4)
                                                            {
                                                                _37981 = _3437.sample_compare(_3437Smplr, _27071.xy, _26960);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _37981 = _3444.sample_compare(_3444Smplr, _27071.xy, _26960);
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
                                        _27075 = _37960 + _37981;
                                    }
                                    _37998 = _37960 / float(_27001);
                                    break;
                                } while(false);
                                if (_37998 <= 0.0)
                                {
                                    _38125 = _37372;
                                    _38124 = _37369;
                                    break;
                                }
                                bool _26767 = !_26730;
                                bool _26773;
                                if (_26767)
                                {
                                    _26773 = _379._m19 != 0;
                                }
                                else
                                {
                                    _26773 = _26767;
                                }
                                float _38111;
                                if (_26773)
                                {
                                    float _38078;
                                    do
                                    {
                                        float3 _27409 = fast::normalize(float3(dot(_26719, _5122._m4), dot(_26719, _5122._m5), dot(_26719, _5122._m3)));
                                        float2 _27422 = ((_27409.xy / float2(fast::max(_27409.z, 0.100000001490116119384765625))) * _5962) * _5962;
                                        float _27428 = length(_27422) / exp2(_5384.y);
                                        float _27530 = fast::clamp((_27428 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_27530 <= 0.0)
                                        {
                                            _38078 = 1.0;
                                            break;
                                        }
                                        float3 _27537 = float3(_36892, 1.0);
                                        float4 _27539 = _1056.sample(_1056Smplr, _27537.xy, uint(rint(_27537.z)), level(_5384.y));
                                        float _27540 = _27539.w;
                                        float _27441 = 1.0 - _27540;
                                        float _27444 = _27530 * _27441;
                                        float _27461 = fast::clamp(ceil(((_27428 * _27444) * 2.0) * _379._m21), 1.0, 16.0 * _379._m21);
                                        float3 _27478 = float3((_27422 * _27444) * (float2(1.0) / float2(int3(_1056.get_width(), _1056.get_height(), _1056.get_array_size()).xy)), _27441) / float3(_27461);
                                        float _38073;
                                        float3 _38076;
                                        _38076 = float3(_36892, _27540);
                                        _38073 = 0.0;
                                        int _38072 = 0;
                                        for (;;)
                                        {
                                            bool _27490 = _38072 < int(_27461);
                                            bool _27496;
                                            if (_27490)
                                            {
                                                _27496 = (_38073 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _27496 = _27490;
                                            }
                                            if (_27496)
                                            {
                                                float3 _27500 = _38076 + _27478;
                                                float3 _27547 = float3(_27500.xy, 1.0);
                                                _38076 = _27500;
                                                _38073 = fast::max(_38073, _1056.sample(_1056Smplr, _27547.xy, uint(rint(_27547.z)), level(_5384.y)).w - _27500.z);
                                                _38072++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _38078 = fast::clamp(1.0 - (_38073 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _26780 = _37998 * _38078;
                                    if (_26780 <= 0.0)
                                    {
                                        _38125 = _37372;
                                        _38124 = _37369;
                                        break;
                                    }
                                    _38111 = _26780;
                                }
                                else
                                {
                                    _38111 = _37998;
                                }
                                float3 _27565 = fast::normalize(_26719 + _5375);
                                float _27576 = 1.0 - fast::clamp(dot(_27565, _5375), 0.0, 1.0);
                                float _27579 = _27576 * _27576;
                                _38125 = _37372 + ((_26840 * _37940) * _38111);
                                _38124 = _37369 + (((_26840 * _38111) * (_36539.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26198, fast::max(_26200, _26202)), 0.0, 1.0)) - _36539.xyz) * ((_27579 * _27579) * _27576)))) * ((((_37353.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_27565, _37354)), _37353.w)) * _37940));
                                break;
                            } while(false);
                        }
                        _37371 = _37372;
                        _37368 = _37369;
                    }
                    else
                    {
                        _37371 = float3(0.0);
                        _37368 = float3(0.0);
                    }
                    float3 _37367;
                    float3 _37370;
                    _37370 = _37371;
                    _37367 = _37368;
                    spvUnsafeArray<uint4, 4> _26366;
                    float3 _39102;
                    float3 _39103;
                    for (int _37358 = 0; _37358 < _4287._m0; _37370 = _39103, _37367 = _39102, _37358++)
                    {
                        _26366[0] = _4294._m1[0u];
                        _26366[1] = _4294._m1[1u];
                        _26366[2] = _4294._m1[2u];
                        _26366[3] = _4294._m1[3u];
                        if ((_26366[_37358 >> 7][(_37358 >> 5) & 3] & (1u << uint(_37358 & 31))) != 0u)
                        {
                            float3 _37907;
                            float3 _37908;
                            do
                            {
                                float3 _27667 = _4287._m1[_37358]._m0.xyz - _5122._m0;
                                float _27676 = fast::clamp(1.0 - (length(_27667) / _4287._m1[_37358]._m0.w), 0.0, 1.0);
                                if (_27676 <= 0.0)
                                {
                                    _37908 = _37370;
                                    _37907 = _37367;
                                    break;
                                }
                                float3 _27690 = fast::normalize(_379._m2 * float4(_27667, 0.0)).xyz;
                                bool _27701 = _1080._m13 != 0;
                                float _27705 = dot(_27690, _37354);
                                float _37723;
                                if ((((_1080._m7 & 112) != int(0u)) || ((_1080._m7 & 8) != int(0u))) || _27701)
                                {
                                    _37723 = abs(_27705);
                                }
                                else
                                {
                                    _37723 = fast::max(0.0, _27705);
                                }
                                if ((_27676 * _37723) <= 0.0)
                                {
                                    _37908 = _37370;
                                    _37907 = _37367;
                                    break;
                                }
                                float3 _27798 = (_4287._m1[_37358]._m1.xyz * _4287._m1[_37358]._m1.w) * _379._m13;
                                float3 _27811 = powr(fast::max(mix(float3(dot(_27798, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27798, float3(_379._m14)) * _27676, float3(0.0)), float3(2.2000000476837158203125));
                                float _37781;
                                do
                                {
                                    if (_4287._m1[_37358]._m2.x < 0.0)
                                    {
                                        _37781 = 1.0;
                                        break;
                                    }
                                    float2 _27874 = float2(int2(_3393.get_width(), _3393.get_height()));
                                    float2 _27881 = _4287._m1[_37358]._m2 / _27874;
                                    float3 _27891 = _5122._m0 - _4287._m1[_37358]._m0.xyz;
                                    float _27903 = ((_4287._m1[_37358]._m0.w * 3.0) * (length(_27891) / _4287._m1[_37358]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _27925 = (_5122._m0 + ((_5122._m1 * _27903) * (1.0 - fast::max(dot(_5122._m1, fast::normalize(-_27891)), 0.0)))) - _4287._m1[_37358]._m0.xyz;
                                    float _27931 = length(_27925) / _4287._m1[_37358]._m0.w;
                                    float3 _28062 = abs(_27925);
                                    float _28064 = _28062.x;
                                    float _28066 = _28062.y;
                                    bool _28067 = _28064 >= _28066;
                                    bool _28075;
                                    if (_28067)
                                    {
                                        _28075 = _28064 >= _28062.z;
                                    }
                                    else
                                    {
                                        _28075 = _28067;
                                    }
                                    int _37726;
                                    if (_28075)
                                    {
                                        _37726 = (_27925.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _28101 = _28066 >= _28064;
                                        bool _28109;
                                        if (_28101)
                                        {
                                            _28109 = _28066 >= _28062.z;
                                        }
                                        else
                                        {
                                            _28109 = _28101;
                                        }
                                        int _37728;
                                        if (_28109)
                                        {
                                            _37728 = (_27925.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _37728 = (_27925.z > 0.0) ? 4 : 5;
                                        }
                                        _37726 = _37728;
                                    }
                                    float3 _37731;
                                    float3 _37736;
                                    if (_37726 == 0)
                                    {
                                        _37736 = float3(0.0, -1.0, 0.0);
                                        _37731 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _37732;
                                        float3 _37737;
                                        if (_37726 == 1)
                                        {
                                            _37737 = float3(0.0, -1.0, 0.0);
                                            _37732 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _37733;
                                            float3 _37738;
                                            if (_37726 == 2)
                                            {
                                                _37738 = float3(0.0, 0.0, 1.0);
                                                _37733 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _28173 = _37726 == 3;
                                                float3 _37734;
                                                if (_28173)
                                                {
                                                    _37734 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _37734 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_37726 == 4));
                                                }
                                                _37738 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_28173));
                                                _37733 = _37734;
                                            }
                                            _37737 = _37738;
                                            _37732 = _37733;
                                        }
                                        _37736 = _37737;
                                        _37731 = _37732;
                                    }
                                    float2 _27943 = float2(0.5) / _27874;
                                    float2 _27946 = _27881 + _27943;
                                    float2 _27952 = (_27881 + float2(0.03125)) - _27943;
                                    float _27959 = _27676 * fast::clamp(1.0 - (_5379 * 0.00048828125), 0.0, 1.0);
                                    int _37741;
                                    if (_27959 > 0.300000011920928955078125)
                                    {
                                        _37741 = 1;
                                    }
                                    else
                                    {
                                        _37741 = (_27959 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _27972 = max(1, (_379._m18 / _37741));
                                    float _37743;
                                    _37743 = 0.0;
                                    float _28046;
                                    for (int _37742 = 0; _37742 < _27972; _37743 = _28046, _37742++)
                                    {
                                        float3 _28018 = _27925 + (((_37731 * ((_26093 * _3658[_37742].x) - (_26091 * _3658[_37742].y))) - (_37736 * ((_26091 * _3658[_37742].x) + (_26093 * _3658[_37742].y)))) * _27903);
                                        float3 _28190 = abs(_28018);
                                        float _28192 = _28190.x;
                                        float _28194 = _28190.y;
                                        bool _28195 = _28192 >= _28194;
                                        bool _28203;
                                        if (_28195)
                                        {
                                            _28203 = _28192 >= _28190.z;
                                        }
                                        else
                                        {
                                            _28203 = _28195;
                                        }
                                        float _37744;
                                        float _37749;
                                        float _37754;
                                        int _37759;
                                        if (_28203)
                                        {
                                            bool _28209 = _28018.x > 0.0;
                                            float _37745;
                                            if (_28209)
                                            {
                                                _37745 = -_28018.z;
                                            }
                                            else
                                            {
                                                _37745 = _28018.z;
                                            }
                                            _37759 = _28209 ? 0 : 1;
                                            _37754 = _28192;
                                            _37749 = -_28018.y;
                                            _37744 = _37745;
                                        }
                                        else
                                        {
                                            bool _28229 = _28194 >= _28192;
                                            bool _28237;
                                            if (_28229)
                                            {
                                                _28237 = _28194 >= _28190.z;
                                            }
                                            else
                                            {
                                                _28237 = _28229;
                                            }
                                            float _37746;
                                            float _37751;
                                            float _37756;
                                            int _37761;
                                            if (_28237)
                                            {
                                                bool _28243 = _28018.y > 0.0;
                                                float _37752;
                                                if (_28243)
                                                {
                                                    _37752 = _28018.z;
                                                }
                                                else
                                                {
                                                    _37752 = -_28018.z;
                                                }
                                                _37761 = _28243 ? 2 : 3;
                                                _37756 = _28194;
                                                _37751 = _37752;
                                                _37746 = _28018.x;
                                            }
                                            else
                                            {
                                                bool _28261 = _28018.z > 0.0;
                                                float _37748;
                                                if (_28261)
                                                {
                                                    _37748 = _28018.x;
                                                }
                                                else
                                                {
                                                    _37748 = -_28018.x;
                                                }
                                                _37761 = _28261 ? 4 : 5;
                                                _37756 = _28190.z;
                                                _37751 = -_28018.y;
                                                _37746 = _37748;
                                            }
                                            _37759 = _37761;
                                            _37754 = _37756;
                                            _37749 = _37751;
                                            _37744 = _37746;
                                        }
                                        float2 _28286 = (float2(_37744, _37749) / float2(2.0 * _37754)) + float2(0.5);
                                        _28286.y = 1.0 - _28286.y;
                                        float3 _28042 = float3(fast::clamp(_27881 + (_28286 * float2(0.03125)), _27946, _27952), _27931);
                                        float _37764;
                                        do
                                        {
                                            if (_37759 == 0)
                                            {
                                                _37764 = _3393.sample_compare(_3393Smplr, _28042.xy, _27931);
                                                break;
                                            }
                                            else
                                            {
                                                if (_37759 == 1)
                                                {
                                                    _37764 = _3404.sample_compare(_3404Smplr, _28042.xy, _27931);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_37759 == 2)
                                                    {
                                                        _37764 = _3415.sample_compare(_3415Smplr, _28042.xy, _27931);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_37759 == 3)
                                                        {
                                                            _37764 = _3426.sample_compare(_3426Smplr, _28042.xy, _27931);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_37759 == 4)
                                                            {
                                                                _37764 = _3437.sample_compare(_3437Smplr, _28042.xy, _27931);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _37764 = _3444.sample_compare(_3444Smplr, _28042.xy, _27931);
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
                                        _28046 = _37743 + _37764;
                                    }
                                    _37781 = _37743 / float(_27972);
                                    break;
                                } while(false);
                                if (_37781 <= 0.0)
                                {
                                    _37908 = _37370;
                                    _37907 = _37367;
                                    break;
                                }
                                bool _27738 = !_27701;
                                bool _27744;
                                if (_27738)
                                {
                                    _27744 = _379._m19 != 0;
                                }
                                else
                                {
                                    _27744 = _27738;
                                }
                                float _37894;
                                if (_27744)
                                {
                                    float _37861;
                                    do
                                    {
                                        float3 _28380 = fast::normalize(float3(dot(_27690, _5122._m4), dot(_27690, _5122._m5), dot(_27690, _5122._m3)));
                                        float2 _28393 = ((_28380.xy / float2(fast::max(_28380.z, 0.100000001490116119384765625))) * _5962) * _5962;
                                        float _28399 = length(_28393) / exp2(_5384.y);
                                        float _28501 = fast::clamp((_28399 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_28501 <= 0.0)
                                        {
                                            _37861 = 1.0;
                                            break;
                                        }
                                        float3 _28508 = float3(_36892, 1.0);
                                        float4 _28510 = _1056.sample(_1056Smplr, _28508.xy, uint(rint(_28508.z)), level(_5384.y));
                                        float _28511 = _28510.w;
                                        float _28412 = 1.0 - _28511;
                                        float _28415 = _28501 * _28412;
                                        float _28432 = fast::clamp(ceil(((_28399 * _28415) * 2.0) * _379._m21), 1.0, 16.0 * _379._m21);
                                        float3 _28449 = float3((_28393 * _28415) * (float2(1.0) / float2(int3(_1056.get_width(), _1056.get_height(), _1056.get_array_size()).xy)), _28412) / float3(_28432);
                                        float _37856;
                                        float3 _37859;
                                        _37859 = float3(_36892, _28511);
                                        _37856 = 0.0;
                                        int _37855 = 0;
                                        for (;;)
                                        {
                                            bool _28461 = _37855 < int(_28432);
                                            bool _28467;
                                            if (_28461)
                                            {
                                                _28467 = (_37856 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _28467 = _28461;
                                            }
                                            if (_28467)
                                            {
                                                float3 _28471 = _37859 + _28449;
                                                float3 _28518 = float3(_28471.xy, 1.0);
                                                _37859 = _28471;
                                                _37856 = fast::max(_37856, _1056.sample(_1056Smplr, _28518.xy, uint(rint(_28518.z)), level(_5384.y)).w - _28471.z);
                                                _37855++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _37861 = fast::clamp(1.0 - (_37856 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _27751 = _37781 * _37861;
                                    if (_27751 <= 0.0)
                                    {
                                        _37908 = _37370;
                                        _37907 = _37367;
                                        break;
                                    }
                                    _37894 = _27751;
                                }
                                else
                                {
                                    _37894 = _37781;
                                }
                                float3 _28536 = fast::normalize(_27690 + _5375);
                                float _28547 = 1.0 - fast::clamp(dot(_28536, _5375), 0.0, 1.0);
                                float _28550 = _28547 * _28547;
                                _37908 = _37370 + ((_27811 * _37723) * _37894);
                                _37907 = _37367 + (((_27811 * _37894) * (_36539.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26198, fast::max(_26200, _26202)), 0.0, 1.0)) - _36539.xyz) * ((_28550 * _28550) * _28547)))) * ((((_37353.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_28536, _37354)), _37353.w)) * _37723));
                                break;
                            } while(false);
                            _39103 = _37908;
                            _39102 = _37907;
                        }
                        else
                        {
                            _39103 = _37370;
                            _39102 = _37367;
                        }
                    }
                    float3 _37421;
                    do
                    {
                        float4 _28684 = _1468.sample(_1468Smplr, _5122._m7);
                        float3 _28692 = ((_28684.xyz * 2.0) - float3(1.0)) * _379._m15;
                        float _28610 = length(_28692);
                        if (_28610 == 0.0)
                        {
                            _37421 = _37370;
                            break;
                        }
                        float _28636 = _28610 * ((dot(_5122._m3, fast::normalize(float3x3(_379._m2[0].xyz, _379._m2[1].xyz, _379._m2[2].xyz) * _28692)) < (-0.25)) ? 0.25 : 1.0);
                        if (_28636 == 0.0)
                        {
                            _37421 = _37370;
                            break;
                        }
                        float3 _28652 = (_5122._m0 * 0.0500000007450580596923828125) + float3(float(_379._m11) * 0.0005000000237487256526947021484375);
                        float3 _28707 = floor(_28652);
                        float3 _28710 = _28652 - _28707;
                        float3 _28718 = (_28710 * _28710) * (float3(3.0) - (_28710 * 2.0));
                        float3 _28792 = fract(_28707 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28801 = _28792 + float3(dot(_28792, _28792.yxz + float3(19.1900005340576171875)));
                        float _28803 = _28801.x;
                        float _28805 = _28801.y;
                        float _28808 = _28801.z;
                        float3 _28835 = fract((_28707 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28844 = _28835 + float3(dot(_28835, _28835.yxz + float3(19.1900005340576171875)));
                        float _28846 = _28844.x;
                        float _28848 = _28844.y;
                        float _28851 = _28844.z;
                        float _28732 = _28718.x;
                        float3 _28878 = fract((_28707 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28887 = _28878 + float3(dot(_28878, _28878.yxz + float3(19.1900005340576171875)));
                        float _28889 = _28887.x;
                        float _28891 = _28887.y;
                        float _28894 = _28887.z;
                        float3 _28921 = fract((_28707 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28930 = _28921 + float3(dot(_28921, _28921.yxz + float3(19.1900005340576171875)));
                        float _28932 = _28930.x;
                        float _28934 = _28930.y;
                        float _28937 = _28930.z;
                        float _28750 = _28718.z;
                        float3 _28964 = fract((_28707 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28973 = _28964 + float3(dot(_28964, _28964.yxz + float3(19.1900005340576171875)));
                        float _28975 = _28973.x;
                        float _28977 = _28973.y;
                        float _28980 = _28973.z;
                        float3 _29007 = fract((_28707 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29016 = _29007 + float3(dot(_29007, _29007.yxz + float3(19.1900005340576171875)));
                        float _29018 = _29016.x;
                        float _29020 = _29016.y;
                        float _29023 = _29016.z;
                        float3 _29050 = fract((_28707 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29059 = _29050 + float3(dot(_29050, _29050.yxz + float3(19.1900005340576171875)));
                        float _29061 = _29059.x;
                        float _29063 = _29059.y;
                        float _29066 = _29059.z;
                        float3 _29093 = fract((_28707 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29102 = _29093 + float3(dot(_29093, _29093.yxz + float3(19.1900005340576171875)));
                        float _29104 = _29102.x;
                        float _29106 = _29102.y;
                        float _29109 = _29102.z;
                        float _28787 = mix(mix(mix(dot(_28710, float3(-1.0) + (fract(float3((_28803 + _28805) * _28808, (_28803 + _28808) * _28805, (_28805 + _28808) * _28803)) * 2.0)), dot(_28710 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_28846 + _28848) * _28851, (_28846 + _28851) * _28848, (_28848 + _28851) * _28846)) * 2.0)), _28732), mix(dot(_28710 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_28889 + _28891) * _28894, (_28889 + _28894) * _28891, (_28891 + _28894) * _28889)) * 2.0)), dot(_28710 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_28932 + _28934) * _28937, (_28932 + _28937) * _28934, (_28934 + _28937) * _28932)) * 2.0)), _28732), _28750), mix(mix(dot(_28710 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_28975 + _28977) * _28980, (_28975 + _28980) * _28977, (_28977 + _28980) * _28975)) * 2.0)), dot(_28710 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_29018 + _29020) * _29023, (_29018 + _29023) * _29020, (_29020 + _29023) * _29018)) * 2.0)), _28732), mix(dot(_28710 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_29061 + _29063) * _29066, (_29061 + _29066) * _29063, (_29063 + _29066) * _29061)) * 2.0)), dot(_28710 - float3(1.0), float3(-1.0) + (fract(float3((_29104 + _29106) * _29109, (_29104 + _29109) * _29106, (_29106 + _29109) * _29104)) * 2.0)), _28732), _28750), _28718.y);
                        _37421 = _37370 + fast::max(float3(0.0), ((_26522 + _37370) * _28636) * fast::clamp(powr(1.019999980926513671875 - abs(_28787), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _29160 = (_1080._m7 & 112) != int(0u);
                    bool _29164 = (_1080._m7 & 8) != int(0u);
                    bool _29167 = _1080._m13 != 0;
                    float _29306 = 1.0 - fast::clamp(_26077 * 0.001953125, 0.0, 1.0);
                    float3 _37423;
                    float3 _37424;
                    _37424 = _37421;
                    _37423 = _37367;
                    float3 _39116;
                    float3 _39117;
                    float _39272;
                    float _37571;
                    for (int _37422 = 0; _37422 < _379._m27; _37571 = _39272, _37424 = _39117, _37423 = _39116, _37422++)
                    {
                        float3 _29189 = fast::normalize(_379._m2 * float4(_379._m29[_37422]._m0.xyz, 0.0)).xyz;
                        float _29193 = dot(_29189, _37354);
                        float _37539;
                        if ((_29160 || _29164) || _29167)
                        {
                            _37539 = abs(_29193);
                        }
                        else
                        {
                            _37539 = fast::max(0.0, _29193);
                        }
                        if (_37539 <= 0.0)
                        {
                            _39272 = _37571;
                            _39117 = _37424;
                            _39116 = _37423;
                            continue;
                        }
                        float _37615;
                        if (_379._m29[_37422]._m5 > 0.0)
                        {
                            float _29350 = mix(1.0, _2837.sample(_2837Smplr, (((_5122._m0.xy + (_379._m41.xy * (_379._m41.z - _5122._m0.z))) - _379._m40.xy) * _379._m40.zw), level(0.0)).x, _379._m29[_37422]._m5 * fast::clamp(1.0 - ((_5122._m0.z - _379._m41.z) * _379._m41.w), 0.0, 1.0));
                            if (_29350 <= 0.0)
                            {
                                _39272 = _37571;
                                _39117 = _37424;
                                _39116 = _37423;
                                continue;
                            }
                            _37615 = _29350;
                        }
                        else
                        {
                            _37615 = 1.0;
                        }
                        float _37566;
                        do
                        {
                            if (_379._m29[_37422]._m3 == 0)
                            {
                                _37566 = 1.0;
                                break;
                            }
                            float2 _29402 = float2(1.0) / float2(int3(_2953.get_width(), _2953.get_height(), _2953.get_array_size()).xy);
                            bool _37558;
                            float _37567;
                            int _37542 = 0;
                            for (;;)
                            {
                                if (_37542 < _379._m29[_37422]._m3)
                                {
                                    int _29485 = _37542 / 4;
                                    int _29487 = spvSMod(_37542, 4);
                                    float4 _29503 = _379._m29[_37422]._m7[_37542] * float4(_5122._m0 + (_26468 * _379._m29[_37422]._m2[_29485][_29487]), 1.0);
                                    float _29506 = _29503.x * 0.5;
                                    float _29507 = _29506 + 0.5;
                                    float _29510 = _29503.y * 0.5;
                                    float _29511 = 0.5 - _29510;
                                    float _29513 = _29503.z;
                                    float3 _29514 = float3(_29507, _29511, _29513);
                                    float _29530 = _29402.x * 2.0;
                                    float _29531 = fast::min(fast::min(_29507, _29511), fast::min(0.5 - _29506, _29510 + 0.5)) - _29530;
                                    if ((isunordered(_29531, 0.0) || _29531 < 0.0))
                                    {
                                        _37542++;
                                        continue;
                                    }
                                    float _29579 = float(_379._m29[_37422]._m4 + _37542);
                                    int _37543;
                                    float _37544;
                                    _37544 = 0.0;
                                    _37543 = -1;
                                    float _37565;
                                    for (; _37543 <= 1; _37544 = _37565, _37543++)
                                    {
                                        _37565 = _37544;
                                        for (int _37563 = -1; _37563 <= 1; )
                                        {
                                            float4 _29606 = float4(_29514.xy + (float2(float(_37543), float(_37563)) * _29402), _29579, _29513);
                                            _37565 += _2953.sample_compare(_2953Smplr, _29606.xy, uint(rint(_29606.z)), _29513);
                                            _37563++;
                                            continue;
                                        }
                                    }
                                    float _29620 = _37544 * 0.111111111938953399658203125;
                                    int _29551 = _37542 + 1;
                                    bool _29557 = _379._m29[_37422]._m6 > 0.0;
                                    float _37545;
                                    if ((_29551 == _379._m29[_37422]._m3) && _29557)
                                    {
                                        _37545 = mix(1.0, _29620, fast::clamp(_29531 / _379._m29[_37422]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _37545 = _29620;
                                    }
                                    float _29427 = _29531 * 10.0;
                                    bool _29429 = _29427 < 1.0;
                                    bool _29436;
                                    if (_29429)
                                    {
                                        _29436 = _29551 < _379._m29[_37422]._m3;
                                    }
                                    else
                                    {
                                        _29436 = _29429;
                                    }
                                    float _37555;
                                    if (_29436)
                                    {
                                        float4 _29645 = _379._m29[_37422]._m7[_29551] * float4(_5122._m0 + (_26468 * _379._m29[_37422]._m2[_29551 / 4][spvSMod(_29551, 4)]), 1.0);
                                        float _29648 = _29645.x * 0.5;
                                        float _29649 = _29648 + 0.5;
                                        float _29652 = _29645.y * 0.5;
                                        float _29653 = 0.5 - _29652;
                                        float _29655 = _29645.z;
                                        float3 _29656 = float3(_29649, _29653, _29655);
                                        float _29673 = fast::min(fast::min(_29649, _29653), fast::min(0.5 - _29648, _29652 + 0.5)) - _29530;
                                        float _37556;
                                        if (_29673 >= 0.0)
                                        {
                                            float _29721 = float(_379._m29[_37422]._m4 + _29551);
                                            int _37550;
                                            float _37551;
                                            _37551 = 0.0;
                                            _37550 = -1;
                                            float _37562;
                                            for (; _37550 <= 1; _37551 = _37562, _37550++)
                                            {
                                                _37562 = _37551;
                                                for (int _37560 = -1; _37560 <= 1; )
                                                {
                                                    float4 _29748 = float4(_29656.xy + (float2(float(_37550), float(_37560)) * _29402), _29721, _29655);
                                                    _37562 += _2953.sample_compare(_2953Smplr, _29748.xy, uint(rint(_29748.z)), _29655);
                                                    _37560++;
                                                    continue;
                                                }
                                            }
                                            float _29762 = _37551 * 0.111111111938953399658203125;
                                            float _37552;
                                            if (((_37542 + 2) == _379._m29[_37422]._m3) && _29557)
                                            {
                                                _37552 = mix(1.0, _29762, fast::clamp(_29673 / _379._m29[_37422]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _37552 = _29762;
                                            }
                                            _37556 = mix(_37552, _37545, _29427);
                                        }
                                        else
                                        {
                                            float _37557;
                                            if (_29557)
                                            {
                                                _37557 = mix(1.0, _37545, _29427);
                                            }
                                            else
                                            {
                                                _37557 = _37545;
                                            }
                                            _37556 = _37557;
                                        }
                                        _37555 = _37556;
                                    }
                                    else
                                    {
                                        _37555 = _37545;
                                    }
                                    _37567 = _37555;
                                    _37558 = true;
                                    break;
                                }
                                else
                                {
                                    _37567 = _37571;
                                    _37558 = false;
                                    break;
                                }
                            }
                            if (_37558)
                            {
                                _37566 = _37567;
                                break;
                            }
                            _37566 = 1.0;
                            break;
                        } while(false);
                        float _29235 = _37615 * _37566;
                        if (_29235 <= 0.0)
                        {
                            _39272 = _37566;
                            _39117 = _37424;
                            _39116 = _37423;
                            continue;
                        }
                        bool _29241 = !_29167;
                        bool _29247;
                        if (_29241)
                        {
                            _29247 = _379._m19 != 0;
                        }
                        else
                        {
                            _29247 = _29241;
                        }
                        bool _29253;
                        if (_29247)
                        {
                            _29253 = _5962 != 0.0;
                        }
                        else
                        {
                            _29253 = _29247;
                        }
                        float _37713;
                        if (_29253 && (_29306 > 0.0))
                        {
                            float _37668;
                            do
                            {
                                float3 _29800 = fast::normalize(float3(dot(_29189, _5122._m4), dot(_29189, _5122._m5), dot(_29189, _5122._m3)));
                                float2 _29813 = ((_29800.xy / float2(fast::max(_29800.z, 0.100000001490116119384765625))) * _5962) * _5962;
                                float _29819 = length(_29813) / exp2(_5384.y);
                                float _29921 = fast::clamp((_29819 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_29921 <= 0.0)
                                {
                                    _37668 = 1.0;
                                    break;
                                }
                                float3 _29928 = float3(_36892, 1.0);
                                float4 _29930 = _1056.sample(_1056Smplr, _29928.xy, uint(rint(_29928.z)), level(_5384.y));
                                float _29931 = _29930.w;
                                float _29832 = 1.0 - _29931;
                                float _29835 = _29921 * _29832;
                                float _29852 = fast::clamp(ceil(((_29819 * _29835) * 2.0) * _379._m21), 1.0, 16.0 * _379._m21);
                                float3 _29869 = float3((_29813 * _29835) * (float2(1.0) / float2(int3(_1056.get_width(), _1056.get_height(), _1056.get_array_size()).xy)), _29832) / float3(_29852);
                                float _37663;
                                float3 _37666;
                                _37666 = float3(_36892, _29931);
                                _37663 = 0.0;
                                int _37662 = 0;
                                for (;;)
                                {
                                    bool _29881 = _37662 < int(_29852);
                                    bool _29887;
                                    if (_29881)
                                    {
                                        _29887 = (_37663 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _29887 = _29881;
                                    }
                                    if (_29887)
                                    {
                                        float3 _29891 = _37666 + _29869;
                                        float3 _29938 = float3(_29891.xy, 1.0);
                                        _37666 = _29891;
                                        _37663 = fast::max(_37663, _1056.sample(_1056Smplr, _29938.xy, uint(rint(_29938.z)), level(_5384.y)).w - _29891.z);
                                        _37662++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _37668 = fast::clamp(1.0 - (_37663 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _29265 = _29235 * mix(1.0, _37668, _29306);
                            if (_29265 <= 0.0)
                            {
                                _39272 = _37566;
                                _39117 = _37424;
                                _39116 = _37423;
                                continue;
                            }
                            _37713 = _29265;
                        }
                        else
                        {
                            _37713 = _29235;
                        }
                        float3 _29961 = (_379._m29[_37422]._m1.xyz * _379._m29[_37422]._m1.w) * _379._m13;
                        float3 _29974 = powr(fast::max(mix(float3(dot(_29961, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _29961, float3(_379._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _29989 = fast::normalize(_29189 + _5375);
                        float _30000 = 1.0 - fast::clamp(dot(_29989, _5375), 0.0, 1.0);
                        float _30003 = _30000 * _30000;
                        _39272 = _37566;
                        _39117 = _37424 + ((_29974 * _37539) * _37713);
                        _39116 = _37423 + (((_29974 * _37713) * (_36539.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26198, fast::max(_26200, _26202)), 0.0, 1.0)) - _36539.xyz) * ((_30003 * _30003) * _30000)))) * ((((_37353.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_29989, _37354)), _37353.w)) * _37539));
                    }
                    _37431 = _37423;
                    _37426 = _37424;
                    _37425 = _26522;
                }
                else
                {
                    _37431 = float3(0.0);
                    _37426 = float3(0.0);
                    _37425 = float3(0.0);
                }
                float3 _37440;
                float3 _37441;
                float3 _37442;
                if (_26079 > 0.0)
                {
                    float3 _26117 = float3(_26079);
                    bool _30069;
                    if (_5314)
                    {
                        _30069 = (_1080._m7 & 120) == 0;
                    }
                    else
                    {
                        _30069 = _5314;
                    }
                    float3 _30072 = fast::normalize(_5122._m1);
                    float3 _37428;
                    _37428 = float3(0.0);
                    float3 _39118;
                    for (int _37427 = 0; _37427 < _379._m27; _37428 = _39118, _37427++)
                    {
                        float _30085 = dot(_379._m29[_37427]._m0.xyz, _30072);
                        float _37517;
                        if (_30069)
                        {
                            _37517 = fast::max(0.0, _30085);
                        }
                        else
                        {
                            _37517 = abs(_30085);
                        }
                        if (_37517 <= 0.0)
                        {
                            _39118 = _37428;
                            continue;
                        }
                        float _37519;
                        if (_379._m29[_37427]._m5 > 0.0)
                        {
                            _37519 = mix(1.0, _2837.sample(_2837Smplr, (((_5122._m0.xy + (_379._m41.xy * (_379._m41.z - _5122._m0.z))) - _379._m40.xy) * _379._m40.zw), level(0.0)).x, _379._m29[_37427]._m5 * fast::clamp(1.0 - ((_5122._m0.z - _379._m41.z) * _379._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _37519 = 1.0;
                        }
                        float _37532;
                        if (_37519 > 0.0)
                        {
                            float _37522;
                            do
                            {
                                int _30201 = _379._m29[_37427]._m3 - 1;
                                if (_30201 < 0)
                                {
                                    _37522 = 1.0;
                                    break;
                                }
                                float4 _30282 = _379._m29[_37427]._m7[_30201] * float4(_5122._m0 + (_30072 * _379._m29[_37427]._m2[_30201 / 4][spvSMod(_30201, 4)]), 1.0);
                                float _30285 = _30282.x * 0.5;
                                float _30286 = _30285 + 0.5;
                                float _30289 = _30282.y * 0.5;
                                float _30290 = 0.5 - _30289;
                                float _30292 = _30282.z;
                                float _30310 = fast::min(fast::min(_30286, _30290), fast::min(0.5 - _30285, _30289 + 0.5)) - ((float2(1.0) / float2(int3(_2953.get_width(), _2953.get_height(), _2953.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_30310, 0.0) || _30310 < 0.0))
                                {
                                    _37522 = 1.0;
                                    break;
                                }
                                float4 _30237 = float4(_30286, _30290, float(_379._m29[_37427]._m4 + _30201), _30292);
                                float _30239 = _2953.sample_compare(_2953Smplr, _30237.xy, uint(rint(_30237.z)), _30292);
                                float _37521;
                                if (_379._m29[_37427]._m6 > 0.0)
                                {
                                    _37521 = mix(1.0, _30239, fast::clamp(_30310 / _379._m29[_37427]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _37521 = _30239;
                                }
                                _37522 = _37521;
                                break;
                            } while(false);
                            _37532 = _37519 * _37522;
                        }
                        else
                        {
                            _37532 = _37519;
                        }
                        float3 _30332 = (_379._m29[_37427]._m1.xyz * _379._m29[_37427]._m1.w) * _379._m13;
                        _39118 = _37428 + ((powr(fast::max(mix(float3(dot(_30332, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30332, float3(_379._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _37517) * _37532);
                    }
                    _37442 = mix(_37425, _5122._m9, _26117);
                    _37441 = mix(_37426, _5122._m10 + _37428, _26117);
                    _37440 = _37431 * (1.0 - _26079);
                }
                else
                {
                    _37442 = _37425;
                    _37441 = _37426;
                    _37440 = _37431;
                }
                float4 _5774 = out.m_5154;
                float3 _30366 = powr(fast::max((powr(fast::max(_5774.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _37442 + _37441, float3(_1080._m18))) + (_37440 * _1080._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_5154.x = _30366.x;
                out.m_5154.y = _30366.y;
                out.m_5154.z = _30366.z;
            }
            if ((_1080._m13 & 262144) == 262144)
            {
                float4 _5799 = out.m_5154;
                float3 _5801 = _5799.xyz + (_36929.xyz * _1080._m19);
                out.m_5154.x = _5801.x;
                out.m_5154.y = _5801.y;
                out.m_5154.z = _5801.z;
            }
            float4 _5809 = out.m_5154;
            float4 _37515;
            do
            {
                float _30494 = _379._m6.w * _379._m34;
                float3 _30568 = transpose(float3x3(_379._m2[0].xyz, _379._m2[1].xyz, _379._m2[2].xyz)) * _379._m2[3].xyz;
                float3 _30569 = -_30568;
                float _30521 = _30569.z;
                float _30525 = fast::min(_30521, _5122._m0.z);
                float _30529 = fast::max(_30521, _5122._m0.z);
                float _30532 = _30529 - _30525;
                float _37492;
                if (_30532 > 1.0)
                {
                    _37492 = ((fast::min(_30529, _379._m35) - fast::min(_30525, _379._m35)) + (_379._m37 * (exp((-fast::max(fast::max(_30525, _379._m35) - _379._m35, 0.0)) / _379._m37) - exp((-fast::max(fast::max(_30529, _379._m35) - _379._m35, 0.0)) / _379._m37)))) / _30532;
                }
                else
                {
                    _37492 = exp((-fast::max((0.5 * (_30525 + _30529)) - _379._m35, 0.0)) / _379._m37);
                }
                float _30508 = _30494 * smoothstep(_379._m7.x, fast::max(_379._m7.y, _379._m7.x + 1.0), _5379 * mix(_37492, 1.0, _379._m36));
                float _37497;
                do
                {
                    if (_379._m6.w <= 0.0)
                    {
                        _37497 = 0.0;
                        break;
                    }
                    float _37493;
                    do
                    {
                        if (_379._m28.y <= 0.0)
                        {
                            _37493 = 0.0;
                            break;
                        }
                        _37493 = smoothstep(_379._m28.x, fast::max(_379._m28.y, _379._m28.x + 1.0), distance(_30569, _5122._m0));
                        break;
                    } while(false);
                    float _37496;
                    do
                    {
                        if (_379._m7.w <= 0.0)
                        {
                            _37496 = 0.0;
                            break;
                        }
                        float _37495;
                        _37495 = 0.0;
                        for (int _37494 = 0; _37494 < 16; )
                        {
                            float2 _30736 = mix(_30569.xy, _5122._m0.xy, float2((float(_37494) + 0.5) * 0.0625));
                            float2 _30747 = fast::min(_30736 - _379._m8.xy, _379._m8.zw - _30736);
                            _37495 += (1.0 - smoothstep(0.0, _379._m7.w, fast::min(_30747.x, _30747.y)));
                            _37494++;
                            continue;
                        }
                        _37496 = 1.0 - exp(-(((_37495 * 0.375) * distance(_30569.xy, _5122._m0.xy)) / _379._m7.w));
                        break;
                    } while(false);
                    _37497 = _379._m6.w * fast::max(_37493, _37496);
                    break;
                } while(false);
                float _37504;
                if ((_1080._m13 & 16777216) == 16777216)
                {
                    _37504 = 1.0 - smoothstep(_1080._m23, _1080._m24, _5379);
                }
                else
                {
                    _37504 = 1.0;
                }
                if ((_1080._m13 & 67108864) == 67108864)
                {
                    float3 _30408 = mix(_5809.xyz, _379._m6.xyz, float3(_30508));
                    float4 _36790;
                    _36790.x = _30408.x;
                    _36790.y = _30408.y;
                    _36790.z = _30408.z;
                    float3 _30787 = fast::normalize(_5122._m0 + _30568);
                    float4 _30821 = _951.sample(_951Smplr, float3(-_30787.x, _30787.yz));
                    float _30844 = fast::max(dot(_30787, _379._m31.xyz), 0.0);
                    float _30848 = 1.0 - abs(_30787.z);
                    float _37510;
                    do
                    {
                        if (_379._m7.z <= 0.0)
                        {
                            _37510 = 0.0;
                            break;
                        }
                        float3 _30903 = fast::normalize(_30787);
                        float _30905 = _30903.z;
                        float _37509;
                        if (_30905 > 0.0)
                        {
                            _37509 = fast::clamp((fast::max(_379._m35 - _30521, 0.0) + (_379._m37 * exp((-fast::max(fast::max(_30521, _379._m35) - _379._m35, 0.0)) / _379._m37))) / (_30905 * _379._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37509 = 1.0;
                        }
                        _37510 = (_30494 * (1.0 - smoothstep(0.0, _379._m7.z, _30905))) * mix(_37509, 1.0, _379._m36);
                        break;
                    } while(false);
                    _37515 = float4(mix(_36790.xyz, mix((_30821.xyz * _379._m30.xyz) + (_379._m33.xyz * ((((((_30844 * _30844) * _30844) * _30844) * _30848) * _30848) + (0.5 * powr(_30844, 64.0)))), _379._m6.xyz, float3(fast::max(_37510, _379._m6.w * _379._m30.w))), float3(_37497)), _5809.w * _37504);
                    break;
                }
                float4 _37516;
                if (_1080._m25 < 0.0)
                {
                    float3 _30445 = mix(_5809.xyz, _379._m6.xyz, float3(_30508));
                    float4 _36812 = _5809;
                    _36812.x = _30445.x;
                    _36812.y = _30445.y;
                    _36812.z = _30445.z;
                    float3 _30988 = fast::normalize(_5122._m0 + _30568);
                    float4 _31022 = _951.sample(_951Smplr, float3(-_30988.x, _30988.yz));
                    float _31045 = fast::max(dot(_30988, _379._m31.xyz), 0.0);
                    float _31049 = 1.0 - abs(_30988.z);
                    float _37506;
                    do
                    {
                        if (_379._m7.z <= 0.0)
                        {
                            _37506 = 0.0;
                            break;
                        }
                        float3 _31104 = fast::normalize(_30988);
                        float _31106 = _31104.z;
                        float _37505;
                        if (_31106 > 0.0)
                        {
                            _37505 = fast::clamp((fast::max(_379._m35 - _30521, 0.0) + (_379._m37 * exp((-fast::max(fast::max(_30521, _379._m35) - _379._m35, 0.0)) / _379._m37))) / (_31106 * _379._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37505 = 1.0;
                        }
                        _37506 = (_30494 * (1.0 - smoothstep(0.0, _379._m7.z, _31106))) * mix(_37505, 1.0, _379._m36);
                        break;
                    } while(false);
                    float3 _30458 = mix(_36812.xyz, mix((_31022.xyz * _379._m30.xyz) + (_379._m33.xyz * ((((((_31045 * _31045) * _31045) * _31045) * _31049) * _31049) + (0.5 * powr(_31045, 64.0)))), _379._m6.xyz, float3(fast::max(_37506, _379._m6.w * _379._m30.w))), float3(_37497));
                    float4 _36825 = _36812;
                    _36825.x = _30458.x;
                    _36825.y = _30458.y;
                    _36825.z = _30458.z;
                    _37516 = _36825;
                }
                else
                {
                    _37516 = mix(float4(_1080._m25, _1080._m25, _1080._m25, _1080._m26), _5809, float4(((1.0 - _30508) * (1.0 - _37497)) * _37504));
                }
                _37515 = _37516;
                break;
            } while(false);
            out.m_5154 = _37515;
        }
        if (_379._m26 == 1)
        {
            float3 _38477;
            do
            {
                int3 _31233 = clamp(int3(floor(((_5122._m0 - _379._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_379._m5._m3.xyz) - int3(1));
                int _31260 = (((((_31233.z * int(_379._m5._m3.y)) + _31233.y) * int(_379._m5._m3.x)) + _31233.x) * 2) + 1;
                if (_1394._m0[_31260] < 3)
                {
                    _38477 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1394._m0[_31260] < 6)
                    {
                        _38477 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1394._m0[_31260] < 9)
                        {
                            _38477 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _38477 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_5154.x = _38477.x;
            out.m_5154.y = _38477.y;
            out.m_5154.z = _38477.z;
        }
        break;
    } while(false);
    return out;
}


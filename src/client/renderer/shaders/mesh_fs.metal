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

struct _254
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

struct _316
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _321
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

struct _323
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _316 _m5;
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
    _321 _m29[2];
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

struct _997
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
    float4 _m31[3];
};

struct _1325
{
    int _m0[1];
};

struct _1342
{
    int _m0[1];
};

struct _2787
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2789
{
    int _m0;
    _2787 _m1[1];
};

struct _2819
{
    int _m0;
    _2787 _m1[1];
};

struct _2826
{
    uint4 _m0[4];
    float _m1;
};

constant float _15000 = {};
constant float4 _16907 = {};

constant spvUnsafeArray<float2, 16> _2406 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3294 [[color(0)]];
    float m_3250 [[color(1)]];
};

struct main0_in
{
    float3 m_3300_m0 [[user(locn0)]];
    float3 m_3300_m1 [[user(locn1)]];
    float3 m_3300_m2 [[user(locn2)]];
    float3 m_3300_m3 [[user(locn3)]];
    float3 m_3300_m4 [[user(locn4)]];
    float3 m_3300_m5 [[user(locn5)]];
    float2 m_3300_m6 [[user(locn6)]];
    float3 m_3300_m7 [[user(locn7)]];
    float4 m_3300_m8 [[user(locn8)]];
    float3 m_3300_m9 [[user(locn9)]];
    float3 m_3300_m10 [[user(locn10)]];
    float m_3300_m11 [[user(locn11)]];
    float m_3239 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _323& _325 [[buffer(0)]], constant _2826& _2828 [[buffer(1)]], constant _997& _999 [[buffer(2)]], const device _2789& _2791 [[buffer(3)]], const device _2819& _2821 [[buffer(4)]], const device _1325& _1327 [[buffer(5)]], const device _1342& _1344 [[buffer(6)]], texture2d_array<float> _975 [[texture(0)]], depth2d<float> _2139 [[texture(1)]], depth2d<float> _2150 [[texture(2)]], depth2d<float> _2161 [[texture(3)]], depth2d<float> _2172 [[texture(4)]], depth2d<float> _2183 [[texture(5)]], depth2d<float> _2190 [[texture(6)]], texture3d<float> _1401 [[texture(7)]], texture3d<float> _1416 [[texture(8)]], texturecube<float> _898 [[texture(9)]], texture2d<float> _1114 [[texture(10)]], texture2d<float> _1118 [[texture(11)]], depth2d_array<float> _1709 [[texture(12)]], texture2d<float> _1594 [[texture(13)]], sampler _975Smplr [[sampler(0)]], sampler _2139Smplr [[sampler(1)]], sampler _2150Smplr [[sampler(2)]], sampler _2161Smplr [[sampler(3)]], sampler _2172Smplr [[sampler(4)]], sampler _2183Smplr [[sampler(5)]], sampler _2190Smplr [[sampler(6)]], sampler _1401Smplr [[sampler(7)]], sampler _1416Smplr [[sampler(8)]], sampler _898Smplr [[sampler(9)]], sampler _1114Smplr [[sampler(10)]], sampler _1118Smplr [[sampler(11)]], sampler _1709Smplr [[sampler(12)]], sampler _1594Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _254 _3300 = {};
    _3300._m0 = in.m_3300_m0;
    _3300._m1 = in.m_3300_m1;
    _3300._m2 = in.m_3300_m2;
    _3300._m3 = in.m_3300_m3;
    _3300._m4 = in.m_3300_m4;
    _3300._m5 = in.m_3300_m5;
    _3300._m6 = in.m_3300_m6;
    _3300._m7 = in.m_3300_m7;
    _3300._m8 = in.m_3300_m8;
    _3300._m9 = in.m_3300_m9;
    _3300._m10 = in.m_3300_m10;
    _3300._m11 = in.m_3300_m11;
    do
    {
        out.m_3250 = gl_FragCoord.z;
        bool _3257 = _2828._m1 > 0.0;
        bool _3267;
        if (_3257)
        {
            _3267 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2828._m1;
        }
        else
        {
            _3267 = _3257;
        }
        if (_3267)
        {
            discard_fragment();
        }
        bool _3273 = _2828._m1 < 0.0;
        bool _3284;
        if (_3273)
        {
            _3284 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2828._m1);
        }
        else
        {
            _3284 = _3273;
        }
        if (_3284)
        {
            discard_fragment();
        }
        if (_325._m25 != 0)
        {
            out.m_3294 = float4(1.0);
            break;
        }
        float3 _3305 = fast::normalize(-_3300._m2);
        float _3310 = length(_3300._m2);
        bool _3320 = _999._m14 == 0;
        if (_3320)
        {
            float3 _3736 = float3(_3300._m6, 0.0);
            float4 _3737 = _975.sample(_975Smplr, _3736.xy, uint(rint(_3736.z)));
            float4 _15777;
            do
            {
                if (int3(_975.get_width(), _975.get_height(), _975.get_array_size()).z < 4)
                {
                    _15777 = float4(0.0);
                    break;
                }
                float3 _3754 = float3(_3300._m6, 3.0);
                _15777 = _975.sample(_975Smplr, _3754.xy, uint(rint(_3754.z)));
                break;
            } while(false);
            float3 _3340 = _3737.xyz * (1.0 - _15777.w);
            _3737.x = _3340.x;
            _3737.y = _3340.y;
            _3737.z = _3340.z;
            float3 _3359 = _3737.xyz + ((_999._m31[0] * _15777.x).xyz * _15777.w);
            float4 _14392 = _3737;
            _14392.x = _3359.x;
            _14392.y = _3359.y;
            _14392.z = _3359.z;
            float3 _3378 = _14392.xyz + ((_999._m31[1] * _15777.y).xyz * _15777.w);
            float4 _14400 = _14392;
            _14400.x = _3378.x;
            _14400.y = _3378.y;
            _14400.z = _3378.z;
            float3 _3397 = _14400.xyz + ((_999._m31[2] * _15777.z).xyz * _15777.w);
            float4 _14408 = _14400;
            _14408.x = _3397.x;
            _14408.y = _3397.y;
            _14408.z = _3397.z;
            float4 _15781;
            if (_325._m26 == 2)
            {
                float3 _15779;
                do
                {
                    int3 _3817 = clamp(int3(floor(((_3300._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _3844 = (((((_3817.z * int(_325._m5._m3.y)) + _3817.y) * int(_325._m5._m3.x)) + _3817.x) * 2) + 1;
                    if (_1327._m0[_3844] < 3)
                    {
                        _15779 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_3844] < 6)
                        {
                            _15779 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1327._m0[_3844] < 9)
                            {
                                _15779 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15779 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3766 = _15779 * (0.5 + dot(_14408.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14417 = _14408;
                _14417.x = _3766.x;
                _14417.y = _3766.y;
                _14417.z = _3766.z;
                _15781 = _14417;
            }
            else
            {
                _15781 = _14408;
            }
            out.m_3294 = _15781 * _3300._m8;
            float _3881 = fast::clamp((_3310 - _325._m17) * 0.0078125, 0.0, 1.0);
            float3 _15904;
            float3 _15905;
            float3 _15910;
            if (_3881 < 1.0)
            {
                float4 _15832;
                float3 _15833;
                if ((_999._m14 & 131072) == 131072)
                {
                    _15833 = fast::normalize(_3300._m3);
                    _15832 = float4(_15781.xyz, powr(1.0 + _999._m11, 4.0));
                }
                else
                {
                    float3 _4013 = float3(_3300._m6, 1.0);
                    float3 _4024 = float3(_999._m9, _999._m9, 1.0);
                    float3 _4048 = float3(_3300._m6, 2.0);
                    float4 _4049 = _975.sample(_975Smplr, _4048.xy, uint(rint(_4048.z)));
                    float2 _4081;
                    _4081.x = _975.calculate_clamped_lod(_975Smplr, _3300._m6);
                    _4081.y = _975.calculate_unclamped_lod(_975Smplr, _3300._m6);
                    float _4103 = powr(1.0 + (_999._m11 * _4049.w), 4.0);
                    _15833 = fast::normalize(float3x3(_3300._m4, _3300._m5, _3300._m3) * (((_975.sample(_975Smplr, _4013.xy, uint(rint(_4013.z))).xyz * 2.0) - float3(1.0)) * _4024));
                    _15832 = float4(_4049.xyz * _999._m10, _4103 * fast::min(1.0 / (1.0 + (_4103 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4013.xy, uint(rint(_4013.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4024), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4103 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4013.xy, uint(rint(_4013.z)), level(fast::max(1.0, _4081.x))).xyz * 2.0) - float3(1.0)) * _4024), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4155 = powr(fast::max(_15832.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14432;
                _14432.x = _4155.x;
                _14432.y = _4155.y;
                _14432.z = _4155.z;
                float _4163 = fract(sin(dot(_3300._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3893 = sin(_4163);
                float _3895 = cos(_4163);
                float3 _4278 = fast::normalize(_3300._m1);
                float _4299 = 0.5 * _4278.z;
                float4 _4337 = _1416.sample(_1416Smplr, _3300._m7);
                float4 _4344 = _1416.sample(_1416Smplr, _3300._m7);
                float _4309 = fast::max(0.25, _4337.y) * (1.0 - (_4344.x * _325._m16));
                float3 _15835;
                _15835 = float3(0.0);
                for (int _15834 = 0; _15834 < _325._m27; )
                {
                    float3 _4397 = (_325._m29[_15834]._m1.xyz * _325._m29[_15834]._m1.w) * _325._m13;
                    _15835 += (powr(fast::max(mix(float3(dot(_4397, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4397, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15834]._m0.z, 0.0));
                    _15834++;
                    continue;
                }
                float3 _4332 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _4278, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _4309, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4299)) + (((_15835 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4309), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4299));
                float3 _15847;
                float3 _15850;
                if (_325._m23 == 0)
                {
                    int3 _4438 = clamp(int3(floor(((_3300._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _4459 = ((((_4438.z * int(_325._m5._m3.y)) + _4438.y) * int(_325._m5._m3.x)) + _4438.x) * 2;
                    int _4465 = _4459 + 1;
                    float3 _15848;
                    float3 _15851;
                    _15851 = float3(0.0);
                    _15848 = float3(0.0);
                    float3 _16447;
                    float3 _16448;
                    for (int _15836 = 0; _15836 < _1327._m0[_4465]; _15851 = _16448, _15848 = _16447, _15836++)
                    {
                        int _4208 = _1327._m0[_4459] + _15836;
                        do
                        {
                            float3 _4502 = _2791._m1[_1344._m0[_4208]]._m0.xyz - _3300._m0;
                            float _4511 = fast::clamp(1.0 - (length(_4502) / _2791._m1[_1344._m0[_4208]]._m0.w), 0.0, 1.0);
                            if (_4511 <= 0.0)
                            {
                                _16448 = _15851;
                                _16447 = _15848;
                                break;
                            }
                            float3 _4525 = fast::normalize(_325._m2 * float4(_4502, 0.0)).xyz;
                            float _4540 = dot(_4525, _15833);
                            float _16295;
                            if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                            {
                                _16295 = abs(_4540);
                            }
                            else
                            {
                                _16295 = fast::max(0.0, _4540);
                            }
                            if ((_4511 * _16295) <= 0.0)
                            {
                                _16448 = _15851;
                                _16447 = _15848;
                                break;
                            }
                            float3 _4612 = (_2791._m1[_1344._m0[_4208]]._m1.xyz * _2791._m1[_1344._m0[_4208]]._m1.w) * _325._m13;
                            float3 _4625 = powr(fast::max(mix(float3(dot(_4612, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4612, float3(_325._m14)) * _4511, float3(0.0)), float3(2.2000000476837158203125));
                            float _16353;
                            do
                            {
                                if (_2791._m1[_1344._m0[_4208]]._m2.x < 0.0)
                                {
                                    _16353 = 1.0;
                                    break;
                                }
                                float2 _4688 = float2(int2(_2139.get_width(), _2139.get_height()));
                                float2 _4695 = _2791._m1[_1344._m0[_4208]]._m2 / _4688;
                                float3 _4705 = _3300._m0 - _2791._m1[_1344._m0[_4208]]._m0.xyz;
                                float _4717 = ((_2791._m1[_1344._m0[_4208]]._m0.w * 3.0) * (length(_4705) / _2791._m1[_1344._m0[_4208]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4739 = (_3300._m0 + ((_3300._m1 * _4717) * (1.0 - fast::max(dot(_3300._m1, fast::normalize(-_4705)), 0.0)))) - _2791._m1[_1344._m0[_4208]]._m0.xyz;
                                float _4745 = length(_4739) / _2791._m1[_1344._m0[_4208]]._m0.w;
                                float3 _4876 = abs(_4739);
                                float _4878 = _4876.x;
                                float _4880 = _4876.y;
                                bool _4881 = _4878 >= _4880;
                                bool _4889;
                                if (_4881)
                                {
                                    _4889 = _4878 >= _4876.z;
                                }
                                else
                                {
                                    _4889 = _4881;
                                }
                                int _16298;
                                if (_4889)
                                {
                                    _16298 = (_4739.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4915 = _4880 >= _4878;
                                    bool _4923;
                                    if (_4915)
                                    {
                                        _4923 = _4880 >= _4876.z;
                                    }
                                    else
                                    {
                                        _4923 = _4915;
                                    }
                                    int _16300;
                                    if (_4923)
                                    {
                                        _16300 = (_4739.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16300 = (_4739.z > 0.0) ? 4 : 5;
                                    }
                                    _16298 = _16300;
                                }
                                float3 _16303;
                                float3 _16308;
                                if (_16298 == 0)
                                {
                                    _16308 = float3(0.0, -1.0, 0.0);
                                    _16303 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16304;
                                    float3 _16309;
                                    if (_16298 == 1)
                                    {
                                        _16309 = float3(0.0, -1.0, 0.0);
                                        _16304 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16305;
                                        float3 _16310;
                                        if (_16298 == 2)
                                        {
                                            _16310 = float3(0.0, 0.0, 1.0);
                                            _16305 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4987 = _16298 == 3;
                                            float3 _16306;
                                            if (_4987)
                                            {
                                                _16306 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16306 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16298 == 4));
                                            }
                                            _16310 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4987));
                                            _16305 = _16306;
                                        }
                                        _16309 = _16310;
                                        _16304 = _16305;
                                    }
                                    _16308 = _16309;
                                    _16303 = _16304;
                                }
                                float2 _4757 = float2(0.5) / _4688;
                                float2 _4760 = _4695 + _4757;
                                float2 _4766 = (_4695 + float2(0.03125)) - _4757;
                                float _4773 = _4511 * fast::clamp(1.0 - (_3310 * 0.00048828125), 0.0, 1.0);
                                int _16313;
                                if (_4773 > 0.300000011920928955078125)
                                {
                                    _16313 = 1;
                                }
                                else
                                {
                                    _16313 = (_4773 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4786 = max(1, (_325._m18 / _16313));
                                float _16315;
                                _16315 = 0.0;
                                float _4860;
                                for (int _16314 = 0; _16314 < _4786; _16315 = _4860, _16314++)
                                {
                                    float3 _4832 = _4739 + (((_16303 * ((_3895 * _2406[_16314].x) - (_3893 * _2406[_16314].y))) - (_16308 * ((_3893 * _2406[_16314].x) + (_3895 * _2406[_16314].y)))) * _4717);
                                    float3 _5004 = abs(_4832);
                                    float _5006 = _5004.x;
                                    float _5008 = _5004.y;
                                    bool _5009 = _5006 >= _5008;
                                    bool _5017;
                                    if (_5009)
                                    {
                                        _5017 = _5006 >= _5004.z;
                                    }
                                    else
                                    {
                                        _5017 = _5009;
                                    }
                                    float _16316;
                                    float _16321;
                                    float _16326;
                                    int _16331;
                                    if (_5017)
                                    {
                                        bool _5023 = _4832.x > 0.0;
                                        float _16317;
                                        if (_5023)
                                        {
                                            _16317 = -_4832.z;
                                        }
                                        else
                                        {
                                            _16317 = _4832.z;
                                        }
                                        _16331 = _5023 ? 0 : 1;
                                        _16326 = _5006;
                                        _16321 = -_4832.y;
                                        _16316 = _16317;
                                    }
                                    else
                                    {
                                        bool _5043 = _5008 >= _5006;
                                        bool _5051;
                                        if (_5043)
                                        {
                                            _5051 = _5008 >= _5004.z;
                                        }
                                        else
                                        {
                                            _5051 = _5043;
                                        }
                                        float _16318;
                                        float _16323;
                                        float _16328;
                                        int _16333;
                                        if (_5051)
                                        {
                                            bool _5057 = _4832.y > 0.0;
                                            float _16324;
                                            if (_5057)
                                            {
                                                _16324 = _4832.z;
                                            }
                                            else
                                            {
                                                _16324 = -_4832.z;
                                            }
                                            _16333 = _5057 ? 2 : 3;
                                            _16328 = _5008;
                                            _16323 = _16324;
                                            _16318 = _4832.x;
                                        }
                                        else
                                        {
                                            bool _5075 = _4832.z > 0.0;
                                            float _16320;
                                            if (_5075)
                                            {
                                                _16320 = _4832.x;
                                            }
                                            else
                                            {
                                                _16320 = -_4832.x;
                                            }
                                            _16333 = _5075 ? 4 : 5;
                                            _16328 = _5004.z;
                                            _16323 = -_4832.y;
                                            _16318 = _16320;
                                        }
                                        _16331 = _16333;
                                        _16326 = _16328;
                                        _16321 = _16323;
                                        _16316 = _16318;
                                    }
                                    float2 _5100 = (float2(_16316, _16321) / float2(2.0 * _16326)) + float2(0.5);
                                    _5100.y = 1.0 - _5100.y;
                                    float3 _4856 = float3(fast::clamp(_4695 + (_5100 * float2(0.03125)), _4760, _4766), _4745);
                                    float _16336;
                                    do
                                    {
                                        if (_16331 == 0)
                                        {
                                            _16336 = _2139.sample_compare(_2139Smplr, _4856.xy, _4745);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16331 == 1)
                                            {
                                                _16336 = _2150.sample_compare(_2150Smplr, _4856.xy, _4745);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16331 == 2)
                                                {
                                                    _16336 = _2161.sample_compare(_2161Smplr, _4856.xy, _4745);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16331 == 3)
                                                    {
                                                        _16336 = _2172.sample_compare(_2172Smplr, _4856.xy, _4745);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16331 == 4)
                                                        {
                                                            _16336 = _2183.sample_compare(_2183Smplr, _4856.xy, _4745);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16336 = _2190.sample_compare(_2190Smplr, _4856.xy, _4745);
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
                                    _4860 = _16315 + _16336;
                                }
                                _16353 = _16315 / float(_4786);
                                break;
                            } while(false);
                            if (_16353 <= 0.0)
                            {
                                _16448 = _15851;
                                _16447 = _15848;
                                break;
                            }
                            _16448 = _15851 + ((_4625 * _16295) * _16353);
                            _16447 = _15848 + (((_4625 * _16353) * _14432.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4525 + _3305), _15833)), _15832.w));
                            break;
                        } while(false);
                    }
                    _15850 = _15851;
                    _15847 = _15848;
                }
                else
                {
                    _15850 = float3(0.0);
                    _15847 = float3(0.0);
                }
                float3 _15846;
                float3 _15849;
                _15849 = _15850;
                _15846 = _15847;
                spvUnsafeArray<uint4, 4> _4176;
                float3 _16640;
                float3 _16641;
                for (int _15837 = 0; _15837 < _2821._m0; _15849 = _16641, _15846 = _16640, _15837++)
                {
                    _4176[0] = _2828._m0[0u];
                    _4176[1] = _2828._m0[1u];
                    _4176[2] = _2828._m0[2u];
                    _4176[3] = _2828._m0[3u];
                    if ((_4176[_15837 >> 7][(_15837 >> 5) & 3] & (1u << uint(_15837 & 31))) != 0u)
                    {
                        float3 _16267;
                        float3 _16268;
                        do
                        {
                            float3 _5226 = _2821._m1[_15837]._m0.xyz - _3300._m0;
                            float _5235 = fast::clamp(1.0 - (length(_5226) / _2821._m1[_15837]._m0.w), 0.0, 1.0);
                            if (_5235 <= 0.0)
                            {
                                _16268 = _15849;
                                _16267 = _15846;
                                break;
                            }
                            float3 _5249 = fast::normalize(_325._m2 * float4(_5226, 0.0)).xyz;
                            float _5264 = dot(_5249, _15833);
                            float _16115;
                            if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                            {
                                _16115 = abs(_5264);
                            }
                            else
                            {
                                _16115 = fast::max(0.0, _5264);
                            }
                            if ((_5235 * _16115) <= 0.0)
                            {
                                _16268 = _15849;
                                _16267 = _15846;
                                break;
                            }
                            float3 _5336 = (_2821._m1[_15837]._m1.xyz * _2821._m1[_15837]._m1.w) * _325._m13;
                            float3 _5349 = powr(fast::max(mix(float3(dot(_5336, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5336, float3(_325._m14)) * _5235, float3(0.0)), float3(2.2000000476837158203125));
                            float _16173;
                            do
                            {
                                if (_2821._m1[_15837]._m2.x < 0.0)
                                {
                                    _16173 = 1.0;
                                    break;
                                }
                                float2 _5412 = float2(int2(_2139.get_width(), _2139.get_height()));
                                float2 _5419 = _2821._m1[_15837]._m2 / _5412;
                                float3 _5429 = _3300._m0 - _2821._m1[_15837]._m0.xyz;
                                float _5441 = ((_2821._m1[_15837]._m0.w * 3.0) * (length(_5429) / _2821._m1[_15837]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5463 = (_3300._m0 + ((_3300._m1 * _5441) * (1.0 - fast::max(dot(_3300._m1, fast::normalize(-_5429)), 0.0)))) - _2821._m1[_15837]._m0.xyz;
                                float _5469 = length(_5463) / _2821._m1[_15837]._m0.w;
                                float3 _5600 = abs(_5463);
                                float _5602 = _5600.x;
                                float _5604 = _5600.y;
                                bool _5605 = _5602 >= _5604;
                                bool _5613;
                                if (_5605)
                                {
                                    _5613 = _5602 >= _5600.z;
                                }
                                else
                                {
                                    _5613 = _5605;
                                }
                                int _16118;
                                if (_5613)
                                {
                                    _16118 = (_5463.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5639 = _5604 >= _5602;
                                    bool _5647;
                                    if (_5639)
                                    {
                                        _5647 = _5604 >= _5600.z;
                                    }
                                    else
                                    {
                                        _5647 = _5639;
                                    }
                                    int _16120;
                                    if (_5647)
                                    {
                                        _16120 = (_5463.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16120 = (_5463.z > 0.0) ? 4 : 5;
                                    }
                                    _16118 = _16120;
                                }
                                float3 _16123;
                                float3 _16128;
                                if (_16118 == 0)
                                {
                                    _16128 = float3(0.0, -1.0, 0.0);
                                    _16123 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16124;
                                    float3 _16129;
                                    if (_16118 == 1)
                                    {
                                        _16129 = float3(0.0, -1.0, 0.0);
                                        _16124 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16125;
                                        float3 _16130;
                                        if (_16118 == 2)
                                        {
                                            _16130 = float3(0.0, 0.0, 1.0);
                                            _16125 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5711 = _16118 == 3;
                                            float3 _16126;
                                            if (_5711)
                                            {
                                                _16126 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16126 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16118 == 4));
                                            }
                                            _16130 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5711));
                                            _16125 = _16126;
                                        }
                                        _16129 = _16130;
                                        _16124 = _16125;
                                    }
                                    _16128 = _16129;
                                    _16123 = _16124;
                                }
                                float2 _5481 = float2(0.5) / _5412;
                                float2 _5484 = _5419 + _5481;
                                float2 _5490 = (_5419 + float2(0.03125)) - _5481;
                                float _5497 = _5235 * fast::clamp(1.0 - (_3310 * 0.00048828125), 0.0, 1.0);
                                int _16133;
                                if (_5497 > 0.300000011920928955078125)
                                {
                                    _16133 = 1;
                                }
                                else
                                {
                                    _16133 = (_5497 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5510 = max(1, (_325._m18 / _16133));
                                float _16135;
                                _16135 = 0.0;
                                float _5584;
                                for (int _16134 = 0; _16134 < _5510; _16135 = _5584, _16134++)
                                {
                                    float3 _5556 = _5463 + (((_16123 * ((_3895 * _2406[_16134].x) - (_3893 * _2406[_16134].y))) - (_16128 * ((_3893 * _2406[_16134].x) + (_3895 * _2406[_16134].y)))) * _5441);
                                    float3 _5728 = abs(_5556);
                                    float _5730 = _5728.x;
                                    float _5732 = _5728.y;
                                    bool _5733 = _5730 >= _5732;
                                    bool _5741;
                                    if (_5733)
                                    {
                                        _5741 = _5730 >= _5728.z;
                                    }
                                    else
                                    {
                                        _5741 = _5733;
                                    }
                                    float _16136;
                                    float _16141;
                                    float _16146;
                                    int _16151;
                                    if (_5741)
                                    {
                                        bool _5747 = _5556.x > 0.0;
                                        float _16137;
                                        if (_5747)
                                        {
                                            _16137 = -_5556.z;
                                        }
                                        else
                                        {
                                            _16137 = _5556.z;
                                        }
                                        _16151 = _5747 ? 0 : 1;
                                        _16146 = _5730;
                                        _16141 = -_5556.y;
                                        _16136 = _16137;
                                    }
                                    else
                                    {
                                        bool _5767 = _5732 >= _5730;
                                        bool _5775;
                                        if (_5767)
                                        {
                                            _5775 = _5732 >= _5728.z;
                                        }
                                        else
                                        {
                                            _5775 = _5767;
                                        }
                                        float _16138;
                                        float _16143;
                                        float _16148;
                                        int _16153;
                                        if (_5775)
                                        {
                                            bool _5781 = _5556.y > 0.0;
                                            float _16144;
                                            if (_5781)
                                            {
                                                _16144 = _5556.z;
                                            }
                                            else
                                            {
                                                _16144 = -_5556.z;
                                            }
                                            _16153 = _5781 ? 2 : 3;
                                            _16148 = _5732;
                                            _16143 = _16144;
                                            _16138 = _5556.x;
                                        }
                                        else
                                        {
                                            bool _5799 = _5556.z > 0.0;
                                            float _16140;
                                            if (_5799)
                                            {
                                                _16140 = _5556.x;
                                            }
                                            else
                                            {
                                                _16140 = -_5556.x;
                                            }
                                            _16153 = _5799 ? 4 : 5;
                                            _16148 = _5728.z;
                                            _16143 = -_5556.y;
                                            _16138 = _16140;
                                        }
                                        _16151 = _16153;
                                        _16146 = _16148;
                                        _16141 = _16143;
                                        _16136 = _16138;
                                    }
                                    float2 _5824 = (float2(_16136, _16141) / float2(2.0 * _16146)) + float2(0.5);
                                    _5824.y = 1.0 - _5824.y;
                                    float3 _5580 = float3(fast::clamp(_5419 + (_5824 * float2(0.03125)), _5484, _5490), _5469);
                                    float _16156;
                                    do
                                    {
                                        if (_16151 == 0)
                                        {
                                            _16156 = _2139.sample_compare(_2139Smplr, _5580.xy, _5469);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16151 == 1)
                                            {
                                                _16156 = _2150.sample_compare(_2150Smplr, _5580.xy, _5469);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16151 == 2)
                                                {
                                                    _16156 = _2161.sample_compare(_2161Smplr, _5580.xy, _5469);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16151 == 3)
                                                    {
                                                        _16156 = _2172.sample_compare(_2172Smplr, _5580.xy, _5469);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16151 == 4)
                                                        {
                                                            _16156 = _2183.sample_compare(_2183Smplr, _5580.xy, _5469);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16156 = _2190.sample_compare(_2190Smplr, _5580.xy, _5469);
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
                                    _5584 = _16135 + _16156;
                                }
                                _16173 = _16135 / float(_5510);
                                break;
                            } while(false);
                            if (_16173 <= 0.0)
                            {
                                _16268 = _15849;
                                _16267 = _15846;
                                break;
                            }
                            _16268 = _15849 + ((_5349 * _16115) * _16173);
                            _16267 = _15846 + (((_5349 * _16173) * _14432.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5249 + _3305), _15833)), _15832.w));
                            break;
                        } while(false);
                        _16641 = _16268;
                        _16640 = _16267;
                    }
                    else
                    {
                        _16641 = _15849;
                        _16640 = _15846;
                    }
                }
                float3 _15900;
                do
                {
                    float4 _6000 = _1401.sample(_1401Smplr, _3300._m7);
                    float3 _6008 = ((_6000.xyz * 2.0) - float3(1.0)) * _325._m15;
                    float _5926 = length(_6008);
                    if (_5926 == 0.0)
                    {
                        _15900 = _15849;
                        break;
                    }
                    float _5952 = _5926 * ((dot(_3300._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _6008)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5952 == 0.0)
                    {
                        _15900 = _15849;
                        break;
                    }
                    float3 _5968 = (_3300._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                    float3 _6023 = floor(_5968);
                    float3 _6026 = _5968 - _6023;
                    float3 _6034 = (_6026 * _6026) * (float3(3.0) - (_6026 * 2.0));
                    float3 _6108 = fract(_6023 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6117 = _6108 + float3(dot(_6108, _6108.yxz + float3(19.1900005340576171875)));
                    float _6119 = _6117.x;
                    float _6121 = _6117.y;
                    float _6124 = _6117.z;
                    float3 _6151 = fract((_6023 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6160 = _6151 + float3(dot(_6151, _6151.yxz + float3(19.1900005340576171875)));
                    float _6162 = _6160.x;
                    float _6164 = _6160.y;
                    float _6167 = _6160.z;
                    float _6048 = _6034.x;
                    float3 _6194 = fract((_6023 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6203 = _6194 + float3(dot(_6194, _6194.yxz + float3(19.1900005340576171875)));
                    float _6205 = _6203.x;
                    float _6207 = _6203.y;
                    float _6210 = _6203.z;
                    float3 _6237 = fract((_6023 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6246 = _6237 + float3(dot(_6237, _6237.yxz + float3(19.1900005340576171875)));
                    float _6248 = _6246.x;
                    float _6250 = _6246.y;
                    float _6253 = _6246.z;
                    float _6066 = _6034.z;
                    float3 _6280 = fract((_6023 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6289 = _6280 + float3(dot(_6280, _6280.yxz + float3(19.1900005340576171875)));
                    float _6291 = _6289.x;
                    float _6293 = _6289.y;
                    float _6296 = _6289.z;
                    float3 _6323 = fract((_6023 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6332 = _6323 + float3(dot(_6323, _6323.yxz + float3(19.1900005340576171875)));
                    float _6334 = _6332.x;
                    float _6336 = _6332.y;
                    float _6339 = _6332.z;
                    float3 _6366 = fract((_6023 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6375 = _6366 + float3(dot(_6366, _6366.yxz + float3(19.1900005340576171875)));
                    float _6377 = _6375.x;
                    float _6379 = _6375.y;
                    float _6382 = _6375.z;
                    float3 _6409 = fract((_6023 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6418 = _6409 + float3(dot(_6409, _6409.yxz + float3(19.1900005340576171875)));
                    float _6420 = _6418.x;
                    float _6422 = _6418.y;
                    float _6425 = _6418.z;
                    float _6103 = mix(mix(mix(dot(_6026, float3(-1.0) + (fract(float3((_6119 + _6121) * _6124, (_6119 + _6124) * _6121, (_6121 + _6124) * _6119)) * 2.0)), dot(_6026 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6162 + _6164) * _6167, (_6162 + _6167) * _6164, (_6164 + _6167) * _6162)) * 2.0)), _6048), mix(dot(_6026 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6205 + _6207) * _6210, (_6205 + _6210) * _6207, (_6207 + _6210) * _6205)) * 2.0)), dot(_6026 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6248 + _6250) * _6253, (_6248 + _6253) * _6250, (_6250 + _6253) * _6248)) * 2.0)), _6048), _6066), mix(mix(dot(_6026 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6291 + _6293) * _6296, (_6291 + _6296) * _6293, (_6293 + _6296) * _6291)) * 2.0)), dot(_6026 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6334 + _6336) * _6339, (_6334 + _6339) * _6336, (_6336 + _6339) * _6334)) * 2.0)), _6048), mix(dot(_6026 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6377 + _6379) * _6382, (_6377 + _6382) * _6379, (_6379 + _6382) * _6377)) * 2.0)), dot(_6026 - float3(1.0), float3(-1.0) + (fract(float3((_6420 + _6422) * _6425, (_6420 + _6425) * _6422, (_6422 + _6425) * _6420)) * 2.0)), _6048), _6066), _6034.y);
                    _15900 = _15849 + fast::max(float3(0.0), ((_4332 + _15849) * _5952) * fast::clamp(powr(1.019999980926513671875 - abs(_6103), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6470 = (_999._m7 & 112) != int(0u);
                bool _6474 = (_999._m7 & 8) != int(0u);
                bool _6477 = _999._m14 != 0;
                float3 _15902;
                float3 _15903;
                _15903 = _15900;
                _15902 = _15846;
                float3 _16654;
                float3 _16655;
                float _16800;
                float _16031;
                for (int _15901 = 0; _15901 < _325._m27; _16031 = _16800, _15903 = _16655, _15902 = _16654, _15901++)
                {
                    float3 _6497 = fast::normalize(_325._m2 * float4(_325._m29[_15901]._m0.xyz, 0.0)).xyz;
                    float _6501 = dot(_6497, _15833);
                    float _15999;
                    if ((_6470 || _6474) || _6477)
                    {
                        _15999 = abs(_6501);
                    }
                    else
                    {
                        _15999 = fast::max(0.0, _6501);
                    }
                    if (_15999 <= 0.0)
                    {
                        _16800 = _16031;
                        _16655 = _15903;
                        _16654 = _15902;
                        continue;
                    }
                    float _16044;
                    if (_325._m29[_15901]._m5 > 0.0)
                    {
                        float _6616 = mix(1.0, _1594.sample(_1594Smplr, (((_3300._m0.xy + (_325._m41.xy * (_325._m41.z - _3300._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15901]._m5 * fast::clamp(1.0 - ((_3300._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        if (_6616 <= 0.0)
                        {
                            _16800 = _16031;
                            _16655 = _15903;
                            _16654 = _15902;
                            continue;
                        }
                        _16044 = _6616;
                    }
                    else
                    {
                        _16044 = 1.0;
                    }
                    float _16026;
                    do
                    {
                        if (_325._m29[_15901]._m3 == 0)
                        {
                            _16026 = 1.0;
                            break;
                        }
                        float2 _6668 = float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy);
                        bool _16018;
                        float _16027;
                        int _16002 = 0;
                        for (;;)
                        {
                            if (_16002 < _325._m29[_15901]._m3)
                            {
                                int _6751 = _16002 / 4;
                                int _6753 = spvSMod(_16002, 4);
                                float4 _6769 = _325._m29[_15901]._m7[_16002] * float4(_3300._m0 + (_4278 * _325._m29[_15901]._m2[_6751][_6753]), 1.0);
                                float _6772 = _6769.x * 0.5;
                                float _6773 = _6772 + 0.5;
                                float _6776 = _6769.y * 0.5;
                                float _6777 = 0.5 - _6776;
                                float _6779 = _6769.z;
                                float3 _6780 = float3(_6773, _6777, _6779);
                                float _6796 = _6668.x * 2.0;
                                float _6797 = fast::min(fast::min(_6773, _6777), fast::min(0.5 - _6772, _6776 + 0.5)) - _6796;
                                if ((isunordered(_6797, 0.0) || _6797 < 0.0))
                                {
                                    _16002++;
                                    continue;
                                }
                                float _6845 = float(_325._m29[_15901]._m4 + _16002);
                                int _16003;
                                float _16004;
                                _16004 = 0.0;
                                _16003 = -1;
                                float _16025;
                                for (; _16003 <= 1; _16004 = _16025, _16003++)
                                {
                                    _16025 = _16004;
                                    for (int _16023 = -1; _16023 <= 1; )
                                    {
                                        float4 _6872 = float4(_6780.xy + (float2(float(_16003), float(_16023)) * _6668), _6845, _6779);
                                        _16025 += _1709.sample_compare(_1709Smplr, _6872.xy, uint(rint(_6872.z)), _6779);
                                        _16023++;
                                        continue;
                                    }
                                }
                                float _6886 = _16004 * 0.111111111938953399658203125;
                                int _6817 = _16002 + 1;
                                bool _6823 = _325._m29[_15901]._m6 > 0.0;
                                float _16005;
                                if ((_6817 == _325._m29[_15901]._m3) && _6823)
                                {
                                    _16005 = mix(1.0, _6886, fast::clamp(_6797 / _325._m29[_15901]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16005 = _6886;
                                }
                                float _6693 = _6797 * 10.0;
                                bool _6695 = _6693 < 1.0;
                                bool _6702;
                                if (_6695)
                                {
                                    _6702 = _6817 < _325._m29[_15901]._m3;
                                }
                                else
                                {
                                    _6702 = _6695;
                                }
                                float _16015;
                                if (_6702)
                                {
                                    float4 _6911 = _325._m29[_15901]._m7[_6817] * float4(_3300._m0 + (_4278 * _325._m29[_15901]._m2[_6817 / 4][spvSMod(_6817, 4)]), 1.0);
                                    float _6914 = _6911.x * 0.5;
                                    float _6915 = _6914 + 0.5;
                                    float _6918 = _6911.y * 0.5;
                                    float _6919 = 0.5 - _6918;
                                    float _6921 = _6911.z;
                                    float3 _6922 = float3(_6915, _6919, _6921);
                                    float _6939 = fast::min(fast::min(_6915, _6919), fast::min(0.5 - _6914, _6918 + 0.5)) - _6796;
                                    float _16016;
                                    if (_6939 >= 0.0)
                                    {
                                        float _6987 = float(_325._m29[_15901]._m4 + _6817);
                                        int _16010;
                                        float _16011;
                                        _16011 = 0.0;
                                        _16010 = -1;
                                        float _16022;
                                        for (; _16010 <= 1; _16011 = _16022, _16010++)
                                        {
                                            _16022 = _16011;
                                            for (int _16020 = -1; _16020 <= 1; )
                                            {
                                                float4 _7014 = float4(_6922.xy + (float2(float(_16010), float(_16020)) * _6668), _6987, _6921);
                                                _16022 += _1709.sample_compare(_1709Smplr, _7014.xy, uint(rint(_7014.z)), _6921);
                                                _16020++;
                                                continue;
                                            }
                                        }
                                        float _7028 = _16011 * 0.111111111938953399658203125;
                                        float _16012;
                                        if (((_16002 + 2) == _325._m29[_15901]._m3) && _6823)
                                        {
                                            _16012 = mix(1.0, _7028, fast::clamp(_6939 / _325._m29[_15901]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16012 = _7028;
                                        }
                                        _16016 = mix(_16012, _16005, _6693);
                                    }
                                    else
                                    {
                                        float _16017;
                                        if (_6823)
                                        {
                                            _16017 = mix(1.0, _16005, _6693);
                                        }
                                        else
                                        {
                                            _16017 = _16005;
                                        }
                                        _16016 = _16017;
                                    }
                                    _16015 = _16016;
                                }
                                else
                                {
                                    _16015 = _16005;
                                }
                                _16027 = _16015;
                                _16018 = true;
                                break;
                            }
                            else
                            {
                                _16027 = _16031;
                                _16018 = false;
                                break;
                            }
                        }
                        if (_16018)
                        {
                            _16026 = _16027;
                            break;
                        }
                        _16026 = 1.0;
                        break;
                    } while(false);
                    float _6543 = _16044 * _16026;
                    if (_6543 <= 0.0)
                    {
                        _16800 = _16026;
                        _16655 = _15903;
                        _16654 = _15902;
                        continue;
                    }
                    float3 _7048 = (_325._m29[_15901]._m1.xyz * _325._m29[_15901]._m1.w) * _325._m13;
                    float3 _7061 = powr(fast::max(mix(float3(dot(_7048, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7048, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _16800 = _16026;
                    _16655 = _15903 + ((_7061 * _15999) * _6543);
                    _16654 = _15902 + (((_7061 * _6543) * _14432.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6497 + _3305), _15833)), _15832.w));
                }
                _15910 = _15902;
                _15905 = _15903;
                _15904 = _4332;
            }
            else
            {
                _15910 = float3(0.0);
                _15905 = float3(0.0);
                _15904 = float3(0.0);
            }
            float3 _15919;
            float3 _15920;
            float3 _15921;
            if (_3881 > 0.0)
            {
                float3 _3919 = float3(_3881);
                bool _7113;
                if (_3320)
                {
                    _7113 = (_999._m7 & 120) == 0;
                }
                else
                {
                    _7113 = _3320;
                }
                float3 _7116 = fast::normalize(_3300._m1);
                float3 _15907;
                _15907 = float3(0.0);
                float3 _16656;
                for (int _15906 = 0; _15906 < _325._m27; _15907 = _16656, _15906++)
                {
                    float _7129 = dot(_325._m29[_15906]._m0.xyz, _7116);
                    float _15977;
                    if (_7113)
                    {
                        _15977 = fast::max(0.0, _7129);
                    }
                    else
                    {
                        _15977 = abs(_7129);
                    }
                    if (_15977 <= 0.0)
                    {
                        _16656 = _15907;
                        continue;
                    }
                    float _15979;
                    if (_325._m29[_15906]._m5 > 0.0)
                    {
                        _15979 = mix(1.0, _1594.sample(_1594Smplr, (((_3300._m0.xy + (_325._m41.xy * (_325._m41.z - _3300._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15906]._m5 * fast::clamp(1.0 - ((_3300._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _15979 = 1.0;
                    }
                    float _15992;
                    if (_15979 > 0.0)
                    {
                        float _15982;
                        do
                        {
                            int _7245 = _325._m29[_15906]._m3 - 1;
                            if (_7245 < 0)
                            {
                                _15982 = 1.0;
                                break;
                            }
                            float4 _7326 = _325._m29[_15906]._m7[_7245] * float4(_3300._m0 + (_7116 * _325._m29[_15906]._m2[_7245 / 4][spvSMod(_7245, 4)]), 1.0);
                            float _7329 = _7326.x * 0.5;
                            float _7330 = _7329 + 0.5;
                            float _7333 = _7326.y * 0.5;
                            float _7334 = 0.5 - _7333;
                            float _7336 = _7326.z;
                            float _7354 = fast::min(fast::min(_7330, _7334), fast::min(0.5 - _7329, _7333 + 0.5)) - ((float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7354, 0.0) || _7354 < 0.0))
                            {
                                _15982 = 1.0;
                                break;
                            }
                            float4 _7281 = float4(_7330, _7334, float(_325._m29[_15906]._m4 + _7245), _7336);
                            float _7283 = _1709.sample_compare(_1709Smplr, _7281.xy, uint(rint(_7281.z)), _7336);
                            float _15981;
                            if (_325._m29[_15906]._m6 > 0.0)
                            {
                                _15981 = mix(1.0, _7283, fast::clamp(_7354 / _325._m29[_15906]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _15981 = _7283;
                            }
                            _15982 = _15981;
                            break;
                        } while(false);
                        _15992 = _15979 * _15982;
                    }
                    else
                    {
                        _15992 = _15979;
                    }
                    float3 _7376 = (_325._m29[_15906]._m1.xyz * _325._m29[_15906]._m1.w) * _325._m13;
                    _16656 = _15907 + ((powr(fast::max(mix(float3(dot(_7376, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7376, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15977) * _15992);
                }
                _15921 = mix(_15904, _3300._m9, _3919);
                _15920 = mix(_15905, _3300._m10 + _15907, _3919);
                _15919 = _15910 * (1.0 - _3881);
            }
            else
            {
                _15921 = _15904;
                _15920 = _15905;
                _15919 = _15910;
            }
            float4 _3440 = out.m_3294;
            float3 _7410 = powr(fast::max((powr(fast::max(_3440.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15921 * (1.0 - (in.m_3239 * _325._m16))) + _15920)) + _15919, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3294.x = _7410.x;
            out.m_3294.y = _7410.y;
            out.m_3294.z = _7410.z;
            float4 _3453 = out.m_3294;
            float _7418 = _325._m6.w * _325._m34;
            float3 _7492 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
            float3 _7493 = -_7492;
            float _7445 = _7493.z;
            float _7449 = fast::min(_7445, _3300._m0.z);
            float _7453 = fast::max(_7445, _3300._m0.z);
            float _7456 = _7453 - _7449;
            float _15968;
            if (_7456 > 1.0)
            {
                _15968 = ((fast::min(_7453, _325._m35) - fast::min(_7449, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_7449, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_7453, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _7456;
            }
            else
            {
                _15968 = exp((-fast::max((0.5 * (_7449 + _7453)) - _325._m35, 0.0)) / _325._m37);
            }
            float3 _3466 = mix(_3453.xyz, _325._m6.xyz, float3(_7418 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3310 * mix(_15968, 1.0, _325._m36))));
            out.m_3294.x = _3466.x;
            out.m_3294.y = _3466.y;
            out.m_3294.z = _3466.z;
            float _15973;
            do
            {
                if (_325._m6.w <= 0.0)
                {
                    _15973 = 0.0;
                    break;
                }
                float _15969;
                do
                {
                    if (_325._m28.y <= 0.0)
                    {
                        _15969 = 0.0;
                        break;
                    }
                    _15969 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_7493, _3300._m0));
                    break;
                } while(false);
                float _15972;
                do
                {
                    if (_325._m7.w <= 0.0)
                    {
                        _15972 = 0.0;
                        break;
                    }
                    float _15971;
                    _15971 = 0.0;
                    for (int _15970 = 0; _15970 < 16; )
                    {
                        float2 _7660 = mix(_7493.xy, _3300._m0.xy, float2((float(_15970) + 0.5) * 0.0625));
                        float2 _7671 = fast::min(_7660 - _325._m8.xy, _325._m8.zw - _7660);
                        _15971 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_7671.x, _7671.y)));
                        _15970++;
                        continue;
                    }
                    _15972 = 1.0 - exp(-(((_15971 * 0.375) * distance(_7493.xy, _3300._m0.xy)) / _325._m7.w));
                    break;
                } while(false);
                _15973 = _325._m6.w * fast::max(_15969, _15972);
                break;
            } while(false);
            if (_15973 > 0.0)
            {
                float4 _3482 = out.m_3294;
                float3 _7711 = fast::normalize(_3300._m0 + _7492);
                float4 _7745 = _898.sample(_898Smplr, float3(-_7711.x, _7711.yz));
                float _7768 = fast::max(dot(_7711, _325._m31.xyz), 0.0);
                float _7772 = 1.0 - abs(_7711.z);
                float _15975;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _15975 = 0.0;
                        break;
                    }
                    float3 _7827 = fast::normalize(_7711);
                    float _7829 = _7827.z;
                    float _15974;
                    if (_7829 > 0.0)
                    {
                        _15974 = fast::clamp((fast::max(_325._m35 - _7445, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_7445, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_7829 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15974 = 1.0;
                    }
                    _15975 = (_7418 * (1.0 - smoothstep(0.0, _325._m7.z, _7829))) * mix(_15974, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _3490 = mix(_3482.xyz, mix((_7745.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_7768 * _7768) * _7768) * _7768) * _7772) * _7772) + (0.5 * powr(_7768, 64.0)))), _325._m6.xyz, float3(fast::max(_15975, _325._m6.w * _325._m30.w))), float3(_15973));
                out.m_3294.x = _3490.x;
                out.m_3294.y = _3490.y;
                out.m_3294.z = _3490.z;
            }
        }
        else
        {
            float4 _14982;
            if ((_999._m14 & 33554432) == 33554432)
            {
                float3 _7959 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _7960 = -_7959;
                float3 _7915 = fast::normalize(_3300._m0 + _7959);
                float3 _7920 = faceforward(fast::normalize(_3300._m1), _7915, _3300._m1);
                float _7925 = fast::clamp(1.0 + dot(_7920, _7915), 0.0, 1.0);
                float3 _7928 = reflect(_7915, _7920);
                float4 _7976 = _898.sample(_898Smplr, float3(-_7928.x, _7928.yz));
                float _7999 = fast::max(dot(_7928, _325._m31.xyz), 0.0);
                float _8003 = 1.0 - abs(_7928.z);
                float _14981;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _14981 = 0.0;
                        break;
                    }
                    float3 _8058 = fast::normalize(_7928);
                    float _8060 = _8058.z;
                    float _14980;
                    if (_8060 > 0.0)
                    {
                        float _8064 = _7960.z;
                        _14980 = fast::clamp((fast::max(_325._m35 - _8064, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_8064, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_8060 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14980 = 1.0;
                    }
                    _14981 = ((_325._m6.w * _325._m34) * (1.0 - smoothstep(0.0, _325._m7.z, _8060))) * mix(_14980, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _7987 = mix((_7976.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_7999 * _7999) * _7999) * _7999) * _8003) * _8003) + (0.5 * powr(_7999, 64.0)))), _325._m6.xyz, float3(fast::max(_14981, _325._m6.w * _325._m30.w)));
                _14982 = float4(_7987, mix(0.07999999821186065673828125, 1.0, (((_7925 * _7925) * _7925) * _7925) * _7925)) * _3300._m8;
            }
            else
            {
                float4 _14979;
                do
                {
                    if ((_999._m14 & 2048) == 2048)
                    {
                        _14979 = mix(_1114.sample(_1114Smplr, _3300._m6), _1118.sample(_1118Smplr, _3300._m6), float4(_999._m21));
                        break;
                    }
                    _14979 = _1114.sample(_1114Smplr, _3300._m6);
                    break;
                } while(false);
                _14982 = _14979 * _3300._m8;
            }
            float4 _14985;
            if (_325._m26 == 2)
            {
                float3 _14983;
                do
                {
                    int3 _8222 = clamp(int3(floor(((_3300._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _8249 = (((((_8222.z * int(_325._m5._m3.y)) + _8222.y) * int(_325._m5._m3.x)) + _8222.x) * 2) + 1;
                    if (_1327._m0[_8249] < 3)
                    {
                        _14983 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_8249] < 6)
                        {
                            _14983 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1327._m0[_8249] < 9)
                            {
                                _14983 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14983 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8171 = _14983 * (0.5 + dot(_14982.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14685 = _14982;
                _14685.x = _8171.x;
                _14685.y = _8171.y;
                _14685.z = _8171.z;
                _14985 = _14685;
            }
            else
            {
                _14985 = _14982;
            }
            out.m_3294 = _14985;
            if ((_999._m14 & 65536) == 65536)
            {
                float _8286 = fast::clamp((_3310 - _325._m17) * 0.0078125, 0.0, 1.0);
                float3 _15185;
                float3 _15186;
                float3 _15191;
                if (_8286 < 1.0)
                {
                    float4 _15113;
                    float3 _15114;
                    if ((_999._m14 & 131072) == 131072)
                    {
                        _15114 = fast::normalize(_3300._m3);
                        _15113 = float4(_14985.xyz, powr(1.0 + _999._m11, 4.0));
                    }
                    else
                    {
                        float3 _8418 = float3(_3300._m6, 1.0);
                        float3 _8429 = float3(_999._m9, _999._m9, 1.0);
                        float3 _8453 = float3(_3300._m6, 2.0);
                        float4 _8454 = _975.sample(_975Smplr, _8453.xy, uint(rint(_8453.z)));
                        float2 _8486;
                        _8486.x = _975.calculate_clamped_lod(_975Smplr, _3300._m6);
                        _8486.y = _975.calculate_unclamped_lod(_975Smplr, _3300._m6);
                        float _8508 = powr(1.0 + (_999._m11 * _8454.w), 4.0);
                        _15114 = fast::normalize(float3x3(_3300._m4, _3300._m5, _3300._m3) * (((_975.sample(_975Smplr, _8418.xy, uint(rint(_8418.z))).xyz * 2.0) - float3(1.0)) * _8429));
                        _15113 = float4(_8454.xyz * _999._m10, _8508 * fast::min(1.0 / (1.0 + (_8508 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8418.xy, uint(rint(_8418.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8429), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8508 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8418.xy, uint(rint(_8418.z)), level(fast::max(1.0, _8486.x))).xyz * 2.0) - float3(1.0)) * _8429), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8560 = powr(fast::max(_15113.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _14700;
                    _14700.x = _8560.x;
                    _14700.y = _8560.y;
                    _14700.z = _8560.z;
                    float _8568 = fract(sin(dot(_3300._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8298 = sin(_8568);
                    float _8300 = cos(_8568);
                    float3 _8683 = fast::normalize(_3300._m1);
                    float _8704 = 0.5 * _8683.z;
                    float4 _8742 = _1416.sample(_1416Smplr, _3300._m7);
                    float4 _8749 = _1416.sample(_1416Smplr, _3300._m7);
                    float _8714 = fast::max(0.25, _8742.y) * (1.0 - (_8749.x * _325._m16));
                    float3 _15116;
                    _15116 = float3(0.0);
                    for (int _15115 = 0; _15115 < _325._m27; )
                    {
                        float3 _8802 = (_325._m29[_15115]._m1.xyz * _325._m29[_15115]._m1.w) * _325._m13;
                        _15116 += (powr(fast::max(mix(float3(dot(_8802, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8802, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15115]._m0.z, 0.0));
                        _15115++;
                        continue;
                    }
                    float3 _8737 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _8683, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _8714, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8704)) + (((_15116 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8714), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8704));
                    float3 _15128;
                    float3 _15131;
                    if (_325._m23 == 0)
                    {
                        int3 _8843 = clamp(int3(floor(((_3300._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                        int _8864 = ((((_8843.z * int(_325._m5._m3.y)) + _8843.y) * int(_325._m5._m3.x)) + _8843.x) * 2;
                        int _8870 = _8864 + 1;
                        float3 _15129;
                        float3 _15132;
                        _15132 = float3(0.0);
                        _15129 = float3(0.0);
                        float3 _15750;
                        float3 _15751;
                        for (int _15117 = 0; _15117 < _1327._m0[_8870]; _15132 = _15751, _15129 = _15750, _15117++)
                        {
                            int _8613 = _1327._m0[_8864] + _15117;
                            do
                            {
                                float3 _8907 = _2791._m1[_1344._m0[_8613]]._m0.xyz - _3300._m0;
                                float _8916 = fast::clamp(1.0 - (length(_8907) / _2791._m1[_1344._m0[_8613]]._m0.w), 0.0, 1.0);
                                if (_8916 <= 0.0)
                                {
                                    _15751 = _15132;
                                    _15750 = _15129;
                                    break;
                                }
                                float3 _8930 = fast::normalize(_325._m2 * float4(_8907, 0.0)).xyz;
                                float _8945 = dot(_8930, _15114);
                                float _15598;
                                if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                                {
                                    _15598 = abs(_8945);
                                }
                                else
                                {
                                    _15598 = fast::max(0.0, _8945);
                                }
                                if ((_8916 * _15598) <= 0.0)
                                {
                                    _15751 = _15132;
                                    _15750 = _15129;
                                    break;
                                }
                                float3 _9017 = (_2791._m1[_1344._m0[_8613]]._m1.xyz * _2791._m1[_1344._m0[_8613]]._m1.w) * _325._m13;
                                float3 _9030 = powr(fast::max(mix(float3(dot(_9017, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9017, float3(_325._m14)) * _8916, float3(0.0)), float3(2.2000000476837158203125));
                                float _15656;
                                do
                                {
                                    if (_2791._m1[_1344._m0[_8613]]._m2.x < 0.0)
                                    {
                                        _15656 = 1.0;
                                        break;
                                    }
                                    float2 _9093 = float2(int2(_2139.get_width(), _2139.get_height()));
                                    float2 _9100 = _2791._m1[_1344._m0[_8613]]._m2 / _9093;
                                    float3 _9110 = _3300._m0 - _2791._m1[_1344._m0[_8613]]._m0.xyz;
                                    float _9122 = ((_2791._m1[_1344._m0[_8613]]._m0.w * 3.0) * (length(_9110) / _2791._m1[_1344._m0[_8613]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9144 = (_3300._m0 + ((_3300._m1 * _9122) * (1.0 - fast::max(dot(_3300._m1, fast::normalize(-_9110)), 0.0)))) - _2791._m1[_1344._m0[_8613]]._m0.xyz;
                                    float _9150 = length(_9144) / _2791._m1[_1344._m0[_8613]]._m0.w;
                                    float3 _9281 = abs(_9144);
                                    float _9283 = _9281.x;
                                    float _9285 = _9281.y;
                                    bool _9286 = _9283 >= _9285;
                                    bool _9294;
                                    if (_9286)
                                    {
                                        _9294 = _9283 >= _9281.z;
                                    }
                                    else
                                    {
                                        _9294 = _9286;
                                    }
                                    int _15601;
                                    if (_9294)
                                    {
                                        _15601 = (_9144.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9320 = _9285 >= _9283;
                                        bool _9328;
                                        if (_9320)
                                        {
                                            _9328 = _9285 >= _9281.z;
                                        }
                                        else
                                        {
                                            _9328 = _9320;
                                        }
                                        int _15603;
                                        if (_9328)
                                        {
                                            _15603 = (_9144.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15603 = (_9144.z > 0.0) ? 4 : 5;
                                        }
                                        _15601 = _15603;
                                    }
                                    float3 _15606;
                                    float3 _15611;
                                    if (_15601 == 0)
                                    {
                                        _15611 = float3(0.0, -1.0, 0.0);
                                        _15606 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15607;
                                        float3 _15612;
                                        if (_15601 == 1)
                                        {
                                            _15612 = float3(0.0, -1.0, 0.0);
                                            _15607 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15608;
                                            float3 _15613;
                                            if (_15601 == 2)
                                            {
                                                _15613 = float3(0.0, 0.0, 1.0);
                                                _15608 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9392 = _15601 == 3;
                                                float3 _15609;
                                                if (_9392)
                                                {
                                                    _15609 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15609 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15601 == 4));
                                                }
                                                _15613 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9392));
                                                _15608 = _15609;
                                            }
                                            _15612 = _15613;
                                            _15607 = _15608;
                                        }
                                        _15611 = _15612;
                                        _15606 = _15607;
                                    }
                                    float2 _9162 = float2(0.5) / _9093;
                                    float2 _9165 = _9100 + _9162;
                                    float2 _9171 = (_9100 + float2(0.03125)) - _9162;
                                    float _9178 = _8916 * fast::clamp(1.0 - (_3310 * 0.00048828125), 0.0, 1.0);
                                    int _15616;
                                    if (_9178 > 0.300000011920928955078125)
                                    {
                                        _15616 = 1;
                                    }
                                    else
                                    {
                                        _15616 = (_9178 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9191 = max(1, (_325._m18 / _15616));
                                    float _15618;
                                    _15618 = 0.0;
                                    float _9265;
                                    for (int _15617 = 0; _15617 < _9191; _15618 = _9265, _15617++)
                                    {
                                        float3 _9237 = _9144 + (((_15606 * ((_8300 * _2406[_15617].x) - (_8298 * _2406[_15617].y))) - (_15611 * ((_8298 * _2406[_15617].x) + (_8300 * _2406[_15617].y)))) * _9122);
                                        float3 _9409 = abs(_9237);
                                        float _9411 = _9409.x;
                                        float _9413 = _9409.y;
                                        bool _9414 = _9411 >= _9413;
                                        bool _9422;
                                        if (_9414)
                                        {
                                            _9422 = _9411 >= _9409.z;
                                        }
                                        else
                                        {
                                            _9422 = _9414;
                                        }
                                        float _15619;
                                        float _15624;
                                        float _15629;
                                        int _15634;
                                        if (_9422)
                                        {
                                            bool _9428 = _9237.x > 0.0;
                                            float _15620;
                                            if (_9428)
                                            {
                                                _15620 = -_9237.z;
                                            }
                                            else
                                            {
                                                _15620 = _9237.z;
                                            }
                                            _15634 = _9428 ? 0 : 1;
                                            _15629 = _9411;
                                            _15624 = -_9237.y;
                                            _15619 = _15620;
                                        }
                                        else
                                        {
                                            bool _9448 = _9413 >= _9411;
                                            bool _9456;
                                            if (_9448)
                                            {
                                                _9456 = _9413 >= _9409.z;
                                            }
                                            else
                                            {
                                                _9456 = _9448;
                                            }
                                            float _15621;
                                            float _15626;
                                            float _15631;
                                            int _15636;
                                            if (_9456)
                                            {
                                                bool _9462 = _9237.y > 0.0;
                                                float _15627;
                                                if (_9462)
                                                {
                                                    _15627 = _9237.z;
                                                }
                                                else
                                                {
                                                    _15627 = -_9237.z;
                                                }
                                                _15636 = _9462 ? 2 : 3;
                                                _15631 = _9413;
                                                _15626 = _15627;
                                                _15621 = _9237.x;
                                            }
                                            else
                                            {
                                                bool _9480 = _9237.z > 0.0;
                                                float _15623;
                                                if (_9480)
                                                {
                                                    _15623 = _9237.x;
                                                }
                                                else
                                                {
                                                    _15623 = -_9237.x;
                                                }
                                                _15636 = _9480 ? 4 : 5;
                                                _15631 = _9409.z;
                                                _15626 = -_9237.y;
                                                _15621 = _15623;
                                            }
                                            _15634 = _15636;
                                            _15629 = _15631;
                                            _15624 = _15626;
                                            _15619 = _15621;
                                        }
                                        float2 _9505 = (float2(_15619, _15624) / float2(2.0 * _15629)) + float2(0.5);
                                        _9505.y = 1.0 - _9505.y;
                                        float3 _9261 = float3(fast::clamp(_9100 + (_9505 * float2(0.03125)), _9165, _9171), _9150);
                                        float _15639;
                                        do
                                        {
                                            if (_15634 == 0)
                                            {
                                                _15639 = _2139.sample_compare(_2139Smplr, _9261.xy, _9150);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15634 == 1)
                                                {
                                                    _15639 = _2150.sample_compare(_2150Smplr, _9261.xy, _9150);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15634 == 2)
                                                    {
                                                        _15639 = _2161.sample_compare(_2161Smplr, _9261.xy, _9150);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15634 == 3)
                                                        {
                                                            _15639 = _2172.sample_compare(_2172Smplr, _9261.xy, _9150);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15634 == 4)
                                                            {
                                                                _15639 = _2183.sample_compare(_2183Smplr, _9261.xy, _9150);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15639 = _2190.sample_compare(_2190Smplr, _9261.xy, _9150);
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
                                        _9265 = _15618 + _15639;
                                    }
                                    _15656 = _15618 / float(_9191);
                                    break;
                                } while(false);
                                if (_15656 <= 0.0)
                                {
                                    _15751 = _15132;
                                    _15750 = _15129;
                                    break;
                                }
                                _15751 = _15132 + ((_9030 * _15598) * _15656);
                                _15750 = _15129 + (((_9030 * _15656) * _14700.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8930 + _3305), _15114)), _15113.w));
                                break;
                            } while(false);
                        }
                        _15131 = _15132;
                        _15128 = _15129;
                    }
                    else
                    {
                        _15131 = float3(0.0);
                        _15128 = float3(0.0);
                    }
                    float3 _15127;
                    float3 _15130;
                    _15130 = _15131;
                    _15127 = _15128;
                    spvUnsafeArray<uint4, 4> _8581;
                    float3 _16476;
                    float3 _16477;
                    for (int _15118 = 0; _15118 < _2821._m0; _15130 = _16477, _15127 = _16476, _15118++)
                    {
                        _8581[0] = _2828._m0[0u];
                        _8581[1] = _2828._m0[1u];
                        _8581[2] = _2828._m0[2u];
                        _8581[3] = _2828._m0[3u];
                        if ((_8581[_15118 >> 7][(_15118 >> 5) & 3] & (1u << uint(_15118 & 31))) != 0u)
                        {
                            float3 _15570;
                            float3 _15571;
                            do
                            {
                                float3 _9631 = _2821._m1[_15118]._m0.xyz - _3300._m0;
                                float _9640 = fast::clamp(1.0 - (length(_9631) / _2821._m1[_15118]._m0.w), 0.0, 1.0);
                                if (_9640 <= 0.0)
                                {
                                    _15571 = _15130;
                                    _15570 = _15127;
                                    break;
                                }
                                float3 _9654 = fast::normalize(_325._m2 * float4(_9631, 0.0)).xyz;
                                float _9669 = dot(_9654, _15114);
                                float _15418;
                                if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                                {
                                    _15418 = abs(_9669);
                                }
                                else
                                {
                                    _15418 = fast::max(0.0, _9669);
                                }
                                if ((_9640 * _15418) <= 0.0)
                                {
                                    _15571 = _15130;
                                    _15570 = _15127;
                                    break;
                                }
                                float3 _9741 = (_2821._m1[_15118]._m1.xyz * _2821._m1[_15118]._m1.w) * _325._m13;
                                float3 _9754 = powr(fast::max(mix(float3(dot(_9741, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9741, float3(_325._m14)) * _9640, float3(0.0)), float3(2.2000000476837158203125));
                                float _15476;
                                do
                                {
                                    if (_2821._m1[_15118]._m2.x < 0.0)
                                    {
                                        _15476 = 1.0;
                                        break;
                                    }
                                    float2 _9817 = float2(int2(_2139.get_width(), _2139.get_height()));
                                    float2 _9824 = _2821._m1[_15118]._m2 / _9817;
                                    float3 _9834 = _3300._m0 - _2821._m1[_15118]._m0.xyz;
                                    float _9846 = ((_2821._m1[_15118]._m0.w * 3.0) * (length(_9834) / _2821._m1[_15118]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9868 = (_3300._m0 + ((_3300._m1 * _9846) * (1.0 - fast::max(dot(_3300._m1, fast::normalize(-_9834)), 0.0)))) - _2821._m1[_15118]._m0.xyz;
                                    float _9874 = length(_9868) / _2821._m1[_15118]._m0.w;
                                    float3 _10005 = abs(_9868);
                                    float _10007 = _10005.x;
                                    float _10009 = _10005.y;
                                    bool _10010 = _10007 >= _10009;
                                    bool _10018;
                                    if (_10010)
                                    {
                                        _10018 = _10007 >= _10005.z;
                                    }
                                    else
                                    {
                                        _10018 = _10010;
                                    }
                                    int _15421;
                                    if (_10018)
                                    {
                                        _15421 = (_9868.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10044 = _10009 >= _10007;
                                        bool _10052;
                                        if (_10044)
                                        {
                                            _10052 = _10009 >= _10005.z;
                                        }
                                        else
                                        {
                                            _10052 = _10044;
                                        }
                                        int _15423;
                                        if (_10052)
                                        {
                                            _15423 = (_9868.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15423 = (_9868.z > 0.0) ? 4 : 5;
                                        }
                                        _15421 = _15423;
                                    }
                                    float3 _15426;
                                    float3 _15431;
                                    if (_15421 == 0)
                                    {
                                        _15431 = float3(0.0, -1.0, 0.0);
                                        _15426 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15427;
                                        float3 _15432;
                                        if (_15421 == 1)
                                        {
                                            _15432 = float3(0.0, -1.0, 0.0);
                                            _15427 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15428;
                                            float3 _15433;
                                            if (_15421 == 2)
                                            {
                                                _15433 = float3(0.0, 0.0, 1.0);
                                                _15428 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10116 = _15421 == 3;
                                                float3 _15429;
                                                if (_10116)
                                                {
                                                    _15429 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15429 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15421 == 4));
                                                }
                                                _15433 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10116));
                                                _15428 = _15429;
                                            }
                                            _15432 = _15433;
                                            _15427 = _15428;
                                        }
                                        _15431 = _15432;
                                        _15426 = _15427;
                                    }
                                    float2 _9886 = float2(0.5) / _9817;
                                    float2 _9889 = _9824 + _9886;
                                    float2 _9895 = (_9824 + float2(0.03125)) - _9886;
                                    float _9902 = _9640 * fast::clamp(1.0 - (_3310 * 0.00048828125), 0.0, 1.0);
                                    int _15436;
                                    if (_9902 > 0.300000011920928955078125)
                                    {
                                        _15436 = 1;
                                    }
                                    else
                                    {
                                        _15436 = (_9902 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9915 = max(1, (_325._m18 / _15436));
                                    float _15438;
                                    _15438 = 0.0;
                                    float _9989;
                                    for (int _15437 = 0; _15437 < _9915; _15438 = _9989, _15437++)
                                    {
                                        float3 _9961 = _9868 + (((_15426 * ((_8300 * _2406[_15437].x) - (_8298 * _2406[_15437].y))) - (_15431 * ((_8298 * _2406[_15437].x) + (_8300 * _2406[_15437].y)))) * _9846);
                                        float3 _10133 = abs(_9961);
                                        float _10135 = _10133.x;
                                        float _10137 = _10133.y;
                                        bool _10138 = _10135 >= _10137;
                                        bool _10146;
                                        if (_10138)
                                        {
                                            _10146 = _10135 >= _10133.z;
                                        }
                                        else
                                        {
                                            _10146 = _10138;
                                        }
                                        float _15439;
                                        float _15444;
                                        float _15449;
                                        int _15454;
                                        if (_10146)
                                        {
                                            bool _10152 = _9961.x > 0.0;
                                            float _15440;
                                            if (_10152)
                                            {
                                                _15440 = -_9961.z;
                                            }
                                            else
                                            {
                                                _15440 = _9961.z;
                                            }
                                            _15454 = _10152 ? 0 : 1;
                                            _15449 = _10135;
                                            _15444 = -_9961.y;
                                            _15439 = _15440;
                                        }
                                        else
                                        {
                                            bool _10172 = _10137 >= _10135;
                                            bool _10180;
                                            if (_10172)
                                            {
                                                _10180 = _10137 >= _10133.z;
                                            }
                                            else
                                            {
                                                _10180 = _10172;
                                            }
                                            float _15441;
                                            float _15446;
                                            float _15451;
                                            int _15456;
                                            if (_10180)
                                            {
                                                bool _10186 = _9961.y > 0.0;
                                                float _15447;
                                                if (_10186)
                                                {
                                                    _15447 = _9961.z;
                                                }
                                                else
                                                {
                                                    _15447 = -_9961.z;
                                                }
                                                _15456 = _10186 ? 2 : 3;
                                                _15451 = _10137;
                                                _15446 = _15447;
                                                _15441 = _9961.x;
                                            }
                                            else
                                            {
                                                bool _10204 = _9961.z > 0.0;
                                                float _15443;
                                                if (_10204)
                                                {
                                                    _15443 = _9961.x;
                                                }
                                                else
                                                {
                                                    _15443 = -_9961.x;
                                                }
                                                _15456 = _10204 ? 4 : 5;
                                                _15451 = _10133.z;
                                                _15446 = -_9961.y;
                                                _15441 = _15443;
                                            }
                                            _15454 = _15456;
                                            _15449 = _15451;
                                            _15444 = _15446;
                                            _15439 = _15441;
                                        }
                                        float2 _10229 = (float2(_15439, _15444) / float2(2.0 * _15449)) + float2(0.5);
                                        _10229.y = 1.0 - _10229.y;
                                        float3 _9985 = float3(fast::clamp(_9824 + (_10229 * float2(0.03125)), _9889, _9895), _9874);
                                        float _15459;
                                        do
                                        {
                                            if (_15454 == 0)
                                            {
                                                _15459 = _2139.sample_compare(_2139Smplr, _9985.xy, _9874);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15454 == 1)
                                                {
                                                    _15459 = _2150.sample_compare(_2150Smplr, _9985.xy, _9874);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15454 == 2)
                                                    {
                                                        _15459 = _2161.sample_compare(_2161Smplr, _9985.xy, _9874);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15454 == 3)
                                                        {
                                                            _15459 = _2172.sample_compare(_2172Smplr, _9985.xy, _9874);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15454 == 4)
                                                            {
                                                                _15459 = _2183.sample_compare(_2183Smplr, _9985.xy, _9874);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15459 = _2190.sample_compare(_2190Smplr, _9985.xy, _9874);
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
                                        _9989 = _15438 + _15459;
                                    }
                                    _15476 = _15438 / float(_9915);
                                    break;
                                } while(false);
                                if (_15476 <= 0.0)
                                {
                                    _15571 = _15130;
                                    _15570 = _15127;
                                    break;
                                }
                                _15571 = _15130 + ((_9754 * _15418) * _15476);
                                _15570 = _15127 + (((_9754 * _15476) * _14700.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9654 + _3305), _15114)), _15113.w));
                                break;
                            } while(false);
                            _16477 = _15571;
                            _16476 = _15570;
                        }
                        else
                        {
                            _16477 = _15130;
                            _16476 = _15127;
                        }
                    }
                    float3 _15181;
                    do
                    {
                        float4 _10405 = _1401.sample(_1401Smplr, _3300._m7);
                        float3 _10413 = ((_10405.xyz * 2.0) - float3(1.0)) * _325._m15;
                        float _10331 = length(_10413);
                        if (_10331 == 0.0)
                        {
                            _15181 = _15130;
                            break;
                        }
                        float _10357 = _10331 * ((dot(_3300._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _10413)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10357 == 0.0)
                        {
                            _15181 = _15130;
                            break;
                        }
                        float3 _10373 = (_3300._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                        float3 _10428 = floor(_10373);
                        float3 _10431 = _10373 - _10428;
                        float3 _10439 = (_10431 * _10431) * (float3(3.0) - (_10431 * 2.0));
                        float3 _10513 = fract(_10428 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10522 = _10513 + float3(dot(_10513, _10513.yxz + float3(19.1900005340576171875)));
                        float _10524 = _10522.x;
                        float _10526 = _10522.y;
                        float _10529 = _10522.z;
                        float3 _10556 = fract((_10428 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10565 = _10556 + float3(dot(_10556, _10556.yxz + float3(19.1900005340576171875)));
                        float _10567 = _10565.x;
                        float _10569 = _10565.y;
                        float _10572 = _10565.z;
                        float _10453 = _10439.x;
                        float3 _10599 = fract((_10428 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10608 = _10599 + float3(dot(_10599, _10599.yxz + float3(19.1900005340576171875)));
                        float _10610 = _10608.x;
                        float _10612 = _10608.y;
                        float _10615 = _10608.z;
                        float3 _10642 = fract((_10428 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10651 = _10642 + float3(dot(_10642, _10642.yxz + float3(19.1900005340576171875)));
                        float _10653 = _10651.x;
                        float _10655 = _10651.y;
                        float _10658 = _10651.z;
                        float _10471 = _10439.z;
                        float3 _10685 = fract((_10428 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10694 = _10685 + float3(dot(_10685, _10685.yxz + float3(19.1900005340576171875)));
                        float _10696 = _10694.x;
                        float _10698 = _10694.y;
                        float _10701 = _10694.z;
                        float3 _10728 = fract((_10428 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10737 = _10728 + float3(dot(_10728, _10728.yxz + float3(19.1900005340576171875)));
                        float _10739 = _10737.x;
                        float _10741 = _10737.y;
                        float _10744 = _10737.z;
                        float3 _10771 = fract((_10428 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10780 = _10771 + float3(dot(_10771, _10771.yxz + float3(19.1900005340576171875)));
                        float _10782 = _10780.x;
                        float _10784 = _10780.y;
                        float _10787 = _10780.z;
                        float3 _10814 = fract((_10428 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10823 = _10814 + float3(dot(_10814, _10814.yxz + float3(19.1900005340576171875)));
                        float _10825 = _10823.x;
                        float _10827 = _10823.y;
                        float _10830 = _10823.z;
                        float _10508 = mix(mix(mix(dot(_10431, float3(-1.0) + (fract(float3((_10524 + _10526) * _10529, (_10524 + _10529) * _10526, (_10526 + _10529) * _10524)) * 2.0)), dot(_10431 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10567 + _10569) * _10572, (_10567 + _10572) * _10569, (_10569 + _10572) * _10567)) * 2.0)), _10453), mix(dot(_10431 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10610 + _10612) * _10615, (_10610 + _10615) * _10612, (_10612 + _10615) * _10610)) * 2.0)), dot(_10431 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10653 + _10655) * _10658, (_10653 + _10658) * _10655, (_10655 + _10658) * _10653)) * 2.0)), _10453), _10471), mix(mix(dot(_10431 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10696 + _10698) * _10701, (_10696 + _10701) * _10698, (_10698 + _10701) * _10696)) * 2.0)), dot(_10431 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10739 + _10741) * _10744, (_10739 + _10744) * _10741, (_10741 + _10744) * _10739)) * 2.0)), _10453), mix(dot(_10431 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10782 + _10784) * _10787, (_10782 + _10787) * _10784, (_10784 + _10787) * _10782)) * 2.0)), dot(_10431 - float3(1.0), float3(-1.0) + (fract(float3((_10825 + _10827) * _10830, (_10825 + _10830) * _10827, (_10827 + _10830) * _10825)) * 2.0)), _10453), _10471), _10439.y);
                        _15181 = _15130 + fast::max(float3(0.0), ((_8737 + _15130) * _10357) * fast::clamp(powr(1.019999980926513671875 - abs(_10508), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _10875 = (_999._m7 & 112) != int(0u);
                    bool _10879 = (_999._m7 & 8) != int(0u);
                    bool _10882 = _999._m14 != 0;
                    float3 _15183;
                    float3 _15184;
                    _15184 = _15181;
                    _15183 = _15127;
                    float3 _16490;
                    float3 _16491;
                    float _16636;
                    float _15331;
                    for (int _15182 = 0; _15182 < _325._m27; _15331 = _16636, _15184 = _16491, _15183 = _16490, _15182++)
                    {
                        float3 _10902 = fast::normalize(_325._m2 * float4(_325._m29[_15182]._m0.xyz, 0.0)).xyz;
                        float _10906 = dot(_10902, _15114);
                        float _15299;
                        if ((_10875 || _10879) || _10882)
                        {
                            _15299 = abs(_10906);
                        }
                        else
                        {
                            _15299 = fast::max(0.0, _10906);
                        }
                        if (_15299 <= 0.0)
                        {
                            _16636 = _15331;
                            _16491 = _15184;
                            _16490 = _15183;
                            continue;
                        }
                        float _15347;
                        if (_325._m29[_15182]._m5 > 0.0)
                        {
                            float _11021 = mix(1.0, _1594.sample(_1594Smplr, (((_3300._m0.xy + (_325._m41.xy * (_325._m41.z - _3300._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15182]._m5 * fast::clamp(1.0 - ((_3300._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                            if (_11021 <= 0.0)
                            {
                                _16636 = _15331;
                                _16491 = _15184;
                                _16490 = _15183;
                                continue;
                            }
                            _15347 = _11021;
                        }
                        else
                        {
                            _15347 = 1.0;
                        }
                        float _15326;
                        do
                        {
                            if (_325._m29[_15182]._m3 == 0)
                            {
                                _15326 = 1.0;
                                break;
                            }
                            float2 _11073 = float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy);
                            bool _15318;
                            float _15327;
                            int _15302 = 0;
                            for (;;)
                            {
                                if (_15302 < _325._m29[_15182]._m3)
                                {
                                    int _11156 = _15302 / 4;
                                    int _11158 = spvSMod(_15302, 4);
                                    float4 _11174 = _325._m29[_15182]._m7[_15302] * float4(_3300._m0 + (_8683 * _325._m29[_15182]._m2[_11156][_11158]), 1.0);
                                    float _11177 = _11174.x * 0.5;
                                    float _11178 = _11177 + 0.5;
                                    float _11181 = _11174.y * 0.5;
                                    float _11182 = 0.5 - _11181;
                                    float _11184 = _11174.z;
                                    float3 _11185 = float3(_11178, _11182, _11184);
                                    float _11201 = _11073.x * 2.0;
                                    float _11202 = fast::min(fast::min(_11178, _11182), fast::min(0.5 - _11177, _11181 + 0.5)) - _11201;
                                    if ((isunordered(_11202, 0.0) || _11202 < 0.0))
                                    {
                                        _15302++;
                                        continue;
                                    }
                                    float _11250 = float(_325._m29[_15182]._m4 + _15302);
                                    int _15303;
                                    float _15304;
                                    _15304 = 0.0;
                                    _15303 = -1;
                                    float _15325;
                                    for (; _15303 <= 1; _15304 = _15325, _15303++)
                                    {
                                        _15325 = _15304;
                                        for (int _15323 = -1; _15323 <= 1; )
                                        {
                                            float4 _11277 = float4(_11185.xy + (float2(float(_15303), float(_15323)) * _11073), _11250, _11184);
                                            _15325 += _1709.sample_compare(_1709Smplr, _11277.xy, uint(rint(_11277.z)), _11184);
                                            _15323++;
                                            continue;
                                        }
                                    }
                                    float _11291 = _15304 * 0.111111111938953399658203125;
                                    int _11222 = _15302 + 1;
                                    bool _11228 = _325._m29[_15182]._m6 > 0.0;
                                    float _15305;
                                    if ((_11222 == _325._m29[_15182]._m3) && _11228)
                                    {
                                        _15305 = mix(1.0, _11291, fast::clamp(_11202 / _325._m29[_15182]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15305 = _11291;
                                    }
                                    float _11098 = _11202 * 10.0;
                                    bool _11100 = _11098 < 1.0;
                                    bool _11107;
                                    if (_11100)
                                    {
                                        _11107 = _11222 < _325._m29[_15182]._m3;
                                    }
                                    else
                                    {
                                        _11107 = _11100;
                                    }
                                    float _15315;
                                    if (_11107)
                                    {
                                        float4 _11316 = _325._m29[_15182]._m7[_11222] * float4(_3300._m0 + (_8683 * _325._m29[_15182]._m2[_11222 / 4][spvSMod(_11222, 4)]), 1.0);
                                        float _11319 = _11316.x * 0.5;
                                        float _11320 = _11319 + 0.5;
                                        float _11323 = _11316.y * 0.5;
                                        float _11324 = 0.5 - _11323;
                                        float _11326 = _11316.z;
                                        float3 _11327 = float3(_11320, _11324, _11326);
                                        float _11344 = fast::min(fast::min(_11320, _11324), fast::min(0.5 - _11319, _11323 + 0.5)) - _11201;
                                        float _15316;
                                        if (_11344 >= 0.0)
                                        {
                                            float _11392 = float(_325._m29[_15182]._m4 + _11222);
                                            int _15310;
                                            float _15311;
                                            _15311 = 0.0;
                                            _15310 = -1;
                                            float _15322;
                                            for (; _15310 <= 1; _15311 = _15322, _15310++)
                                            {
                                                _15322 = _15311;
                                                for (int _15320 = -1; _15320 <= 1; )
                                                {
                                                    float4 _11419 = float4(_11327.xy + (float2(float(_15310), float(_15320)) * _11073), _11392, _11326);
                                                    _15322 += _1709.sample_compare(_1709Smplr, _11419.xy, uint(rint(_11419.z)), _11326);
                                                    _15320++;
                                                    continue;
                                                }
                                            }
                                            float _11433 = _15311 * 0.111111111938953399658203125;
                                            float _15312;
                                            if (((_15302 + 2) == _325._m29[_15182]._m3) && _11228)
                                            {
                                                _15312 = mix(1.0, _11433, fast::clamp(_11344 / _325._m29[_15182]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15312 = _11433;
                                            }
                                            _15316 = mix(_15312, _15305, _11098);
                                        }
                                        else
                                        {
                                            float _15317;
                                            if (_11228)
                                            {
                                                _15317 = mix(1.0, _15305, _11098);
                                            }
                                            else
                                            {
                                                _15317 = _15305;
                                            }
                                            _15316 = _15317;
                                        }
                                        _15315 = _15316;
                                    }
                                    else
                                    {
                                        _15315 = _15305;
                                    }
                                    _15327 = _15315;
                                    _15318 = true;
                                    break;
                                }
                                else
                                {
                                    _15327 = _15331;
                                    _15318 = false;
                                    break;
                                }
                            }
                            if (_15318)
                            {
                                _15326 = _15327;
                                break;
                            }
                            _15326 = 1.0;
                            break;
                        } while(false);
                        float _10948 = _15347 * _15326;
                        if (_10948 <= 0.0)
                        {
                            _16636 = _15326;
                            _16491 = _15184;
                            _16490 = _15183;
                            continue;
                        }
                        float3 _11453 = (_325._m29[_15182]._m1.xyz * _325._m29[_15182]._m1.w) * _325._m13;
                        float3 _11466 = powr(fast::max(mix(float3(dot(_11453, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11453, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _16636 = _15326;
                        _16491 = _15184 + ((_11466 * _15299) * _10948);
                        _16490 = _15183 + (((_11466 * _10948) * _14700.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10902 + _3305), _15114)), _15113.w));
                    }
                    _15191 = _15183;
                    _15186 = _15184;
                    _15185 = _8737;
                }
                else
                {
                    _15191 = float3(0.0);
                    _15186 = float3(0.0);
                    _15185 = float3(0.0);
                }
                float3 _15200;
                float3 _15201;
                float3 _15202;
                if (_8286 > 0.0)
                {
                    float3 _8324 = float3(_8286);
                    bool _11518;
                    if (_3320)
                    {
                        _11518 = (_999._m7 & 120) == 0;
                    }
                    else
                    {
                        _11518 = _3320;
                    }
                    float3 _11521 = fast::normalize(_3300._m1);
                    float3 _15188;
                    _15188 = float3(0.0);
                    float3 _16492;
                    for (int _15187 = 0; _15187 < _325._m27; _15188 = _16492, _15187++)
                    {
                        float _11534 = dot(_325._m29[_15187]._m0.xyz, _11521);
                        float _15277;
                        if (_11518)
                        {
                            _15277 = fast::max(0.0, _11534);
                        }
                        else
                        {
                            _15277 = abs(_11534);
                        }
                        if (_15277 <= 0.0)
                        {
                            _16492 = _15188;
                            continue;
                        }
                        float _15279;
                        if (_325._m29[_15187]._m5 > 0.0)
                        {
                            _15279 = mix(1.0, _1594.sample(_1594Smplr, (((_3300._m0.xy + (_325._m41.xy * (_325._m41.z - _3300._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15187]._m5 * fast::clamp(1.0 - ((_3300._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15279 = 1.0;
                        }
                        float _15292;
                        if (_15279 > 0.0)
                        {
                            float _15282;
                            do
                            {
                                int _11650 = _325._m29[_15187]._m3 - 1;
                                if (_11650 < 0)
                                {
                                    _15282 = 1.0;
                                    break;
                                }
                                float4 _11731 = _325._m29[_15187]._m7[_11650] * float4(_3300._m0 + (_11521 * _325._m29[_15187]._m2[_11650 / 4][spvSMod(_11650, 4)]), 1.0);
                                float _11734 = _11731.x * 0.5;
                                float _11735 = _11734 + 0.5;
                                float _11738 = _11731.y * 0.5;
                                float _11739 = 0.5 - _11738;
                                float _11741 = _11731.z;
                                float _11759 = fast::min(fast::min(_11735, _11739), fast::min(0.5 - _11734, _11738 + 0.5)) - ((float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_11759, 0.0) || _11759 < 0.0))
                                {
                                    _15282 = 1.0;
                                    break;
                                }
                                float4 _11686 = float4(_11735, _11739, float(_325._m29[_15187]._m4 + _11650), _11741);
                                float _11688 = _1709.sample_compare(_1709Smplr, _11686.xy, uint(rint(_11686.z)), _11741);
                                float _15281;
                                if (_325._m29[_15187]._m6 > 0.0)
                                {
                                    _15281 = mix(1.0, _11688, fast::clamp(_11759 / _325._m29[_15187]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15281 = _11688;
                                }
                                _15282 = _15281;
                                break;
                            } while(false);
                            _15292 = _15279 * _15282;
                        }
                        else
                        {
                            _15292 = _15279;
                        }
                        float3 _11781 = (_325._m29[_15187]._m1.xyz * _325._m29[_15187]._m1.w) * _325._m13;
                        _16492 = _15188 + ((powr(fast::max(mix(float3(dot(_11781, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11781, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15277) * _15292);
                    }
                    _15202 = mix(_15185, _3300._m9, _8324);
                    _15201 = mix(_15186, _3300._m10 + _15188, _8324);
                    _15200 = _15191 * (1.0 - _8286);
                }
                else
                {
                    _15202 = _15185;
                    _15201 = _15186;
                    _15200 = _15191;
                }
                float4 _3576 = out.m_3294;
                float3 _11815 = powr(fast::max((powr(fast::max(_3576.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15202 * (1.0 - (in.m_3239 * _325._m16))) + _15201, float3(_999._m19))) + (_15200 * _999._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3294.x = _11815.x;
                out.m_3294.y = _11815.y;
                out.m_3294.z = _11815.z;
            }
            if ((_999._m14 & 262144) == 262144)
            {
                float4 _3602 = out.m_3294;
                float3 _3604 = _3602.xyz + (_14985.xyz * _999._m20);
                out.m_3294.x = _3604.x;
                out.m_3294.y = _3604.y;
                out.m_3294.z = _3604.z;
            }
            float4 _3612 = out.m_3294;
            float4 _15275;
            do
            {
                float _11948 = _325._m6.w * _325._m34;
                float3 _12022 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _12023 = -_12022;
                float _11975 = _12023.z;
                float _11979 = fast::min(_11975, _3300._m0.z);
                float _11983 = fast::max(_11975, _3300._m0.z);
                float _11986 = _11983 - _11979;
                float _15252;
                if (_11986 > 1.0)
                {
                    _15252 = ((fast::min(_11983, _325._m35) - fast::min(_11979, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_11979, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_11983, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _11986;
                }
                else
                {
                    _15252 = exp((-fast::max((0.5 * (_11979 + _11983)) - _325._m35, 0.0)) / _325._m37);
                }
                float _11962 = _11948 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3310 * mix(_15252, 1.0, _325._m36));
                float _15257;
                do
                {
                    if (_325._m6.w <= 0.0)
                    {
                        _15257 = 0.0;
                        break;
                    }
                    float _15253;
                    do
                    {
                        if (_325._m28.y <= 0.0)
                        {
                            _15253 = 0.0;
                            break;
                        }
                        _15253 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_12023, _3300._m0));
                        break;
                    } while(false);
                    float _15256;
                    do
                    {
                        if (_325._m7.w <= 0.0)
                        {
                            _15256 = 0.0;
                            break;
                        }
                        float _15255;
                        _15255 = 0.0;
                        for (int _15254 = 0; _15254 < 16; )
                        {
                            float2 _12190 = mix(_12023.xy, _3300._m0.xy, float2((float(_15254) + 0.5) * 0.0625));
                            float2 _12201 = fast::min(_12190 - _325._m8.xy, _325._m8.zw - _12190);
                            _15255 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_12201.x, _12201.y)));
                            _15254++;
                            continue;
                        }
                        _15256 = 1.0 - exp(-(((_15255 * 0.375) * distance(_12023.xy, _3300._m0.xy)) / _325._m7.w));
                        break;
                    } while(false);
                    _15257 = _325._m6.w * fast::max(_15253, _15256);
                    break;
                } while(false);
                float _15264;
                if ((_999._m14 & 16777216) == 16777216)
                {
                    _15264 = 1.0 - smoothstep(_999._m24, _999._m25, _3310);
                }
                else
                {
                    _15264 = 1.0;
                }
                if ((_999._m14 & 67108864) == 67108864)
                {
                    float3 _11857 = mix(_3612.xyz, _325._m6.xyz, float3(_11962));
                    float4 _14936;
                    _14936.x = _11857.x;
                    _14936.y = _11857.y;
                    _14936.z = _11857.z;
                    float3 _12241 = fast::normalize(_3300._m0 + _12022);
                    float4 _12275 = _898.sample(_898Smplr, float3(-_12241.x, _12241.yz));
                    float _12298 = fast::max(dot(_12241, _325._m31.xyz), 0.0);
                    float _12302 = 1.0 - abs(_12241.z);
                    float _15270;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15270 = 0.0;
                            break;
                        }
                        float3 _12357 = fast::normalize(_12241);
                        float _12359 = _12357.z;
                        float _15269;
                        if (_12359 > 0.0)
                        {
                            _15269 = fast::clamp((fast::max(_325._m35 - _11975, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11975, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12359 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15269 = 1.0;
                        }
                        _15270 = (_11948 * (1.0 - smoothstep(0.0, _325._m7.z, _12359))) * mix(_15269, 1.0, _325._m36);
                        break;
                    } while(false);
                    _15275 = float4(mix(_14936.xyz, mix((_12275.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12298 * _12298) * _12298) * _12298) * _12302) * _12302) + (0.5 * powr(_12298, 64.0)))), _325._m6.xyz, float3(fast::max(_15270, _325._m6.w * _325._m30.w))), float3(_15257)), _3612.w * _15264);
                    break;
                }
                float4 _15276;
                if (_999._m26 < 0.0)
                {
                    if (_15264 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _11898 = mix(_3612.xyz, _325._m6.xyz, float3(_11962));
                    float4 _14958 = _3612;
                    _14958.x = _11898.x;
                    _14958.y = _11898.y;
                    _14958.z = _11898.z;
                    float3 _12442 = fast::normalize(_3300._m0 + _12022);
                    float4 _12476 = _898.sample(_898Smplr, float3(-_12442.x, _12442.yz));
                    float _12499 = fast::max(dot(_12442, _325._m31.xyz), 0.0);
                    float _12503 = 1.0 - abs(_12442.z);
                    float _15266;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15266 = 0.0;
                            break;
                        }
                        float3 _12558 = fast::normalize(_12442);
                        float _12560 = _12558.z;
                        float _15265;
                        if (_12560 > 0.0)
                        {
                            _15265 = fast::clamp((fast::max(_325._m35 - _11975, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11975, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12560 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15265 = 1.0;
                        }
                        _15266 = (_11948 * (1.0 - smoothstep(0.0, _325._m7.z, _12560))) * mix(_15265, 1.0, _325._m36);
                        break;
                    } while(false);
                    float3 _11911 = mix(_14958.xyz, mix((_12476.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12499 * _12499) * _12499) * _12499) * _12503) * _12503) + (0.5 * powr(_12499, 64.0)))), _325._m6.xyz, float3(fast::max(_15266, _325._m6.w * _325._m30.w))), float3(_15257));
                    float4 _14971 = _14958;
                    _14971.x = _11911.x;
                    _14971.y = _11911.y;
                    _14971.z = _11911.z;
                    _15276 = _14971;
                }
                else
                {
                    _15276 = mix(float4(_999._m26, _999._m26, _999._m26, _999._m27), _3612, float4(((1.0 - _11962) * (1.0 - _15257)) * _15264));
                }
                _15275 = _15276;
                break;
            } while(false);
            out.m_3294 = _15275;
        }
        if (_325._m26 == 1)
        {
            float3 _15976;
            do
            {
                int3 _12687 = clamp(int3(floor(((_3300._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                int _12714 = (((((_12687.z * int(_325._m5._m3.y)) + _12687.y) * int(_325._m5._m3.x)) + _12687.x) * 2) + 1;
                if (_1327._m0[_12714] < 3)
                {
                    _15976 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1327._m0[_12714] < 6)
                    {
                        _15976 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_12714] < 9)
                        {
                            _15976 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _15976 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3294.x = _15976.x;
            out.m_3294.y = _15976.y;
            out.m_3294.z = _15976.z;
        }
        break;
    } while(false);
    return out;
}


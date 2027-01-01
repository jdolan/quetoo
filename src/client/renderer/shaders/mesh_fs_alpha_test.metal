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

struct _263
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

struct _330
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _335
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

struct _337
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _330 _m5;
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
    _335 _m29[2];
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

struct _1060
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

struct _1389
{
    int _m0[1];
};

struct _1406
{
    int _m0[1];
};

struct _2952
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2954
{
    int _m0;
    _2952 _m1[1];
};

struct _2984
{
    int _m0;
    _2952 _m1[1];
};

struct _2991
{
    uint4 _m0[4];
    float _m1;
};

constant float _16450 = {};
constant float3 _16459 = {};
constant float4 _16484 = {};
constant float4 _18370 = {};

constant spvUnsafeArray<float2, 16> _2471 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3576 [[color(0)]];
    float m_3532 [[color(1)]];
};

struct main0_in
{
    float3 m_3582_m0 [[user(locn0)]];
    float3 m_3582_m1 [[user(locn1)]];
    float3 m_3582_m2 [[user(locn2)]];
    float3 m_3582_m3 [[user(locn3)]];
    float3 m_3582_m4 [[user(locn4)]];
    float3 m_3582_m5 [[user(locn5)]];
    float2 m_3582_m6 [[user(locn6)]];
    float3 m_3582_m7 [[user(locn7)]];
    float4 m_3582_m8 [[user(locn8)]];
    float3 m_3582_m9 [[user(locn9)]];
    float3 m_3582_m10 [[user(locn10)]];
    float m_3582_m11 [[user(locn11)]];
    float m_3521 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _337& _339 [[buffer(0)]], constant _2991& _2993 [[buffer(1)]], constant _1060& _1062 [[buffer(2)]], const device _2954& _2956 [[buffer(3)]], const device _2984& _2986 [[buffer(4)]], const device _1389& _1391 [[buffer(5)]], const device _1406& _1408 [[buffer(6)]], texture2d_array<float> _1037 [[texture(0)]], depth2d<float> _2204 [[texture(1)]], depth2d<float> _2215 [[texture(2)]], depth2d<float> _2226 [[texture(3)]], depth2d<float> _2237 [[texture(4)]], depth2d<float> _2248 [[texture(5)]], depth2d<float> _2255 [[texture(6)]], texture3d<float> _1465 [[texture(7)]], texture3d<float> _1480 [[texture(8)]], texturecube<float> _932 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], depth2d_array<float> _1774 [[texture(12)]], texture2d<float> _1659 [[texture(13)]], sampler _1037Smplr [[sampler(0)]], sampler _2204Smplr [[sampler(1)]], sampler _2215Smplr [[sampler(2)]], sampler _2226Smplr [[sampler(3)]], sampler _2237Smplr [[sampler(4)]], sampler _2248Smplr [[sampler(5)]], sampler _2255Smplr [[sampler(6)]], sampler _1465Smplr [[sampler(7)]], sampler _1480Smplr [[sampler(8)]], sampler _932Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _1774Smplr [[sampler(12)]], sampler _1659Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _263 _3582 = {};
    _3582._m0 = in.m_3582_m0;
    _3582._m1 = in.m_3582_m1;
    _3582._m2 = in.m_3582_m2;
    _3582._m3 = in.m_3582_m3;
    _3582._m4 = in.m_3582_m4;
    _3582._m5 = in.m_3582_m5;
    _3582._m6 = in.m_3582_m6;
    _3582._m7 = in.m_3582_m7;
    _3582._m8 = in.m_3582_m8;
    _3582._m9 = in.m_3582_m9;
    _3582._m10 = in.m_3582_m10;
    _3582._m11 = in.m_3582_m11;
    do
    {
        out.m_3532 = gl_FragCoord.z;
        bool _3539 = _2993._m1 > 0.0;
        bool _3549;
        if (_3539)
        {
            _3549 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2993._m1;
        }
        else
        {
            _3549 = _3539;
        }
        if (_3549)
        {
            discard_fragment();
        }
        bool _3555 = _2993._m1 < 0.0;
        bool _3566;
        if (_3555)
        {
            _3566 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2993._m1);
        }
        else
        {
            _3566 = _3555;
        }
        if (_3566)
        {
            discard_fragment();
        }
        if (_339._m25 != 0)
        {
            out.m_3576 = float4(1.0);
            break;
        }
        float3 _3587 = fast::normalize(-_3582._m2);
        float _3592 = length(_3582._m2);
        bool _3602 = _1062._m13 == 0;
        if (_3602)
        {
            float3 _4058 = float3(_3582._m6, 0.0);
            float4 _4059 = _1037.sample(_1037Smplr, _4058.xy, uint(rint(_4058.z)));
            if ((_1062._m7 & 1024) == 1024)
            {
                if (_4059.w < _1062._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17220;
            do
            {
                if (int3(_1037.get_width(), _1037.get_height(), _1037.get_array_size()).z < 4)
                {
                    _17220 = float4(0.0);
                    break;
                }
                float3 _4076 = float3(_3582._m6, 3.0);
                _17220 = _1037.sample(_1037Smplr, _4076.xy, uint(rint(_4076.z)));
                break;
            } while(false);
            float3 _3637 = _4059.xyz * (1.0 - _17220.w);
            _4059.x = _3637.x;
            _4059.y = _3637.y;
            _4059.z = _3637.z;
            float3 _3657 = _4059.xyz + ((_1062._m32[0] * _17220.x).xyz * _17220.w);
            float4 _15827 = _4059;
            _15827.x = _3657.x;
            _15827.y = _3657.y;
            _15827.z = _3657.z;
            float3 _3676 = _15827.xyz + ((_1062._m32[1] * _17220.y).xyz * _17220.w);
            float4 _15835 = _15827;
            _15835.x = _3676.x;
            _15835.y = _3676.y;
            _15835.z = _3676.z;
            float3 _3695 = _15835.xyz + ((_1062._m32[2] * _17220.z).xyz * _17220.w);
            float4 _15843 = _15835;
            _15843.x = _3695.x;
            _15843.y = _3695.y;
            _15843.z = _3695.z;
            float4 _17225;
            if (_339._m26 == 2)
            {
                float3 _17223;
                do
                {
                    int3 _4139 = clamp(int3(floor(((_3582._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                    int _4166 = (((((_4139.z * int(_339._m5._m3.y)) + _4139.y) * int(_339._m5._m3.x)) + _4139.x) * 2) + 1;
                    if (_1391._m0[_4166] < 3)
                    {
                        _17223 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_4166] < 6)
                        {
                            _17223 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_4166] < 9)
                            {
                                _17223 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17223 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4088 = _17223 * (0.5 + dot(_15843.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15852 = _15843;
                _15852.x = _4088.x;
                _15852.y = _4088.y;
                _15852.z = _4088.z;
                _17225 = _15852;
            }
            else
            {
                _17225 = _15843;
            }
            out.m_3576 = _17225 * _3582._m8;
            float _4203 = fast::clamp((_3592 - _339._m17) * 0.0078125, 0.0, 1.0);
            float3 _17357;
            float3 _17358;
            float3 _17363;
            float4 _17378;
            float3 _17382;
            if (_4203 < 1.0)
            {
                float4 _17285;
                float3 _17286;
                if ((_1062._m13 & 131072) == 131072)
                {
                    float _4280 = powr(1.0 + _1062._m10, 4.0);
                    _17286 = fast::normalize(_3582._m3);
                    _17285 = float4(_17225.xyz * powr(8.0 / (_4280 + 2.0), 0.4545454680919647216796875), _4280);
                }
                else
                {
                    float3 _4342 = float3(_3582._m6, 1.0);
                    float3 _4353 = float3(_1062._m9, _1062._m9, 1.0);
                    float3 _4380 = float3(_3582._m6, 2.0);
                    float4 _4381 = _1037.sample(_1037Smplr, _4380.xy, uint(rint(_4380.z)));
                    float2 _4390;
                    _4390.x = _1037.calculate_clamped_lod(_1037Smplr, _3582._m6);
                    _4390.y = _1037.calculate_unclamped_lod(_1037Smplr, _3582._m6);
                    float3 _4401 = (_1037.sample(_1037Smplr, _4342.xy, uint(rint(_4342.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _4413 = (_1037.sample(_1037Smplr, _4342.xy, uint(rint(_4342.z)), level(fast::max(1.0, _4390.x))).xyz * 2.0) - float3(1.0);
                    float _4451 = length(_4401);
                    float _4457 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _4390.x, 0.0, 1.0);
                    float _4474 = length(_4413);
                    float _4430 = powr(1.0 + (_1062._m10 * _4381.w), 4.0);
                    _17286 = fast::normalize(float3x3(_3582._m4, _3582._m5, _3582._m3) * (((_1037.sample(_1037Smplr, _4342.xy, uint(rint(_4342.z))).xyz * 2.0) - float3(1.0)) * _4353));
                    _17285 = float4(_4381.xyz, _4430 * fast::min(1.0 / (1.0 + (_4430 * ((1.0 / fast::clamp(length((_4401 * (fast::min(_4451 + _4457, fast::max(_4451, 1.0)) / _4451)) * _4353), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4430 * ((1.0 / fast::clamp(length((_4413 * (fast::min(_4474 + _4457, fast::max(_4474, 1.0)) / _4474)) * _4353), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4532 = powr(fast::max(_17285.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4329 = _4532.x;
                float4 _15859 = _17285;
                _15859.x = _4329;
                float _4331 = _4532.y;
                _15859.y = _4331;
                float _4333 = _4532.z;
                _15859.z = _4333;
                float _4540 = fract(sin(dot(_3582._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4215 = sin(_4540);
                float _4217 = cos(_4540);
                float3 _4655 = fast::normalize(_3582._m1);
                float _4676 = 0.5 * _4655.z;
                float4 _4714 = _1480.sample(_1480Smplr, _3582._m7);
                float4 _4721 = _1480.sample(_1480Smplr, _3582._m7);
                float _4686 = fast::max(0.25, _4714.y) * (1.0 - (_4721.x * _339._m16));
                float3 _17288;
                _17288 = float3(0.0);
                for (int _17287 = 0; _17287 < _339._m27; )
                {
                    float3 _4774 = (_339._m29[_17287]._m1.xyz * _339._m29[_17287]._m1.w) * _339._m13;
                    _17288 += (powr(fast::max(mix(float3(dot(_4774, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4774, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_339._m29[_17287]._m0.z, 0.0));
                    _17287++;
                    continue;
                }
                float3 _4709 = (powr(fast::max((powr(float3(2.0) + _932.sample(_932Smplr, _4655, level(6.0)).xyz, float3(2.0)) * float3(_339._m12)) * _4686, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4676)) + (((_17288 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4686), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4676));
                float3 _17300;
                float3 _17303;
                if (_339._m23 == 0)
                {
                    int3 _4815 = clamp(int3(floor(((_3582._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                    int _4836 = ((((_4815.z * int(_339._m5._m3.y)) + _4815.y) * int(_339._m5._m3.x)) + _4815.x) * 2;
                    int _4842 = _4836 + 1;
                    float3 _17301;
                    float3 _17304;
                    _17304 = float3(0.0);
                    _17301 = float3(0.0);
                    float3 _17911;
                    float3 _17912;
                    for (int _17289 = 0; _17289 < _1391._m0[_4842]; _17304 = _17912, _17301 = _17911, _17289++)
                    {
                        int _4585 = _1391._m0[_4836] + _17289;
                        do
                        {
                            float3 _4879 = _2956._m1[_1408._m0[_4585]]._m0.xyz - _3582._m0;
                            float _4888 = fast::clamp(1.0 - (length(_4879) / _2956._m1[_1408._m0[_4585]]._m0.w), 0.0, 1.0);
                            if (_4888 <= 0.0)
                            {
                                _17912 = _17304;
                                _17911 = _17301;
                                break;
                            }
                            float3 _4902 = fast::normalize(_339._m2 * float4(_4879, 0.0)).xyz;
                            float _4917 = dot(_4902, _17286);
                            float _17759;
                            if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                            {
                                _17759 = abs(_4917);
                            }
                            else
                            {
                                _17759 = fast::max(0.0, _4917);
                            }
                            if ((_4888 * _17759) <= 0.0)
                            {
                                _17912 = _17304;
                                _17911 = _17301;
                                break;
                            }
                            float3 _4989 = (_2956._m1[_1408._m0[_4585]]._m1.xyz * _2956._m1[_1408._m0[_4585]]._m1.w) * _339._m13;
                            float3 _5002 = powr(fast::max(mix(float3(dot(_4989, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4989, float3(_339._m14)) * _4888, float3(0.0)), float3(2.2000000476837158203125));
                            float _17817;
                            do
                            {
                                if (_2956._m1[_1408._m0[_4585]]._m2.x < 0.0)
                                {
                                    _17817 = 1.0;
                                    break;
                                }
                                float2 _5065 = float2(int2(_2204.get_width(), _2204.get_height()));
                                float2 _5072 = _2956._m1[_1408._m0[_4585]]._m2 / _5065;
                                float3 _5082 = _3582._m0 - _2956._m1[_1408._m0[_4585]]._m0.xyz;
                                float _5094 = ((_2956._m1[_1408._m0[_4585]]._m0.w * 3.0) * (length(_5082) / _2956._m1[_1408._m0[_4585]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5116 = (_3582._m0 + ((_3582._m1 * _5094) * (1.0 - fast::max(dot(_3582._m1, fast::normalize(-_5082)), 0.0)))) - _2956._m1[_1408._m0[_4585]]._m0.xyz;
                                float _5122 = length(_5116) / _2956._m1[_1408._m0[_4585]]._m0.w;
                                float3 _5253 = abs(_5116);
                                float _5255 = _5253.x;
                                float _5257 = _5253.y;
                                bool _5258 = _5255 >= _5257;
                                bool _5266;
                                if (_5258)
                                {
                                    _5266 = _5255 >= _5253.z;
                                }
                                else
                                {
                                    _5266 = _5258;
                                }
                                int _17762;
                                if (_5266)
                                {
                                    _17762 = (_5116.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5292 = _5257 >= _5255;
                                    bool _5300;
                                    if (_5292)
                                    {
                                        _5300 = _5257 >= _5253.z;
                                    }
                                    else
                                    {
                                        _5300 = _5292;
                                    }
                                    int _17764;
                                    if (_5300)
                                    {
                                        _17764 = (_5116.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17764 = (_5116.z > 0.0) ? 4 : 5;
                                    }
                                    _17762 = _17764;
                                }
                                float3 _17767;
                                float3 _17772;
                                if (_17762 == 0)
                                {
                                    _17772 = float3(0.0, -1.0, 0.0);
                                    _17767 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17768;
                                    float3 _17773;
                                    if (_17762 == 1)
                                    {
                                        _17773 = float3(0.0, -1.0, 0.0);
                                        _17768 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17769;
                                        float3 _17774;
                                        if (_17762 == 2)
                                        {
                                            _17774 = float3(0.0, 0.0, 1.0);
                                            _17769 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5364 = _17762 == 3;
                                            float3 _17770;
                                            if (_5364)
                                            {
                                                _17770 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17770 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17762 == 4));
                                            }
                                            _17774 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5364));
                                            _17769 = _17770;
                                        }
                                        _17773 = _17774;
                                        _17768 = _17769;
                                    }
                                    _17772 = _17773;
                                    _17767 = _17768;
                                }
                                float2 _5134 = float2(0.5) / _5065;
                                float2 _5137 = _5072 + _5134;
                                float2 _5143 = (_5072 + float2(0.03125)) - _5134;
                                float _5150 = _4888 * fast::clamp(1.0 - (_3592 * 0.00048828125), 0.0, 1.0);
                                int _17777;
                                if (_5150 > 0.300000011920928955078125)
                                {
                                    _17777 = 1;
                                }
                                else
                                {
                                    _17777 = (_5150 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5163 = max(1, (_339._m18 / _17777));
                                float _17779;
                                _17779 = 0.0;
                                float _5237;
                                for (int _17778 = 0; _17778 < _5163; _17779 = _5237, _17778++)
                                {
                                    float3 _5209 = _5116 + (((_17767 * ((_4217 * _2471[_17778].x) - (_4215 * _2471[_17778].y))) - (_17772 * ((_4215 * _2471[_17778].x) + (_4217 * _2471[_17778].y)))) * _5094);
                                    float3 _5381 = abs(_5209);
                                    float _5383 = _5381.x;
                                    float _5385 = _5381.y;
                                    bool _5386 = _5383 >= _5385;
                                    bool _5394;
                                    if (_5386)
                                    {
                                        _5394 = _5383 >= _5381.z;
                                    }
                                    else
                                    {
                                        _5394 = _5386;
                                    }
                                    float _17780;
                                    float _17785;
                                    float _17790;
                                    int _17795;
                                    if (_5394)
                                    {
                                        bool _5400 = _5209.x > 0.0;
                                        float _17781;
                                        if (_5400)
                                        {
                                            _17781 = -_5209.z;
                                        }
                                        else
                                        {
                                            _17781 = _5209.z;
                                        }
                                        _17795 = _5400 ? 0 : 1;
                                        _17790 = _5383;
                                        _17785 = -_5209.y;
                                        _17780 = _17781;
                                    }
                                    else
                                    {
                                        bool _5420 = _5385 >= _5383;
                                        bool _5428;
                                        if (_5420)
                                        {
                                            _5428 = _5385 >= _5381.z;
                                        }
                                        else
                                        {
                                            _5428 = _5420;
                                        }
                                        float _17782;
                                        float _17787;
                                        float _17792;
                                        int _17797;
                                        if (_5428)
                                        {
                                            bool _5434 = _5209.y > 0.0;
                                            float _17788;
                                            if (_5434)
                                            {
                                                _17788 = _5209.z;
                                            }
                                            else
                                            {
                                                _17788 = -_5209.z;
                                            }
                                            _17797 = _5434 ? 2 : 3;
                                            _17792 = _5385;
                                            _17787 = _17788;
                                            _17782 = _5209.x;
                                        }
                                        else
                                        {
                                            bool _5452 = _5209.z > 0.0;
                                            float _17784;
                                            if (_5452)
                                            {
                                                _17784 = _5209.x;
                                            }
                                            else
                                            {
                                                _17784 = -_5209.x;
                                            }
                                            _17797 = _5452 ? 4 : 5;
                                            _17792 = _5381.z;
                                            _17787 = -_5209.y;
                                            _17782 = _17784;
                                        }
                                        _17795 = _17797;
                                        _17790 = _17792;
                                        _17785 = _17787;
                                        _17780 = _17782;
                                    }
                                    float2 _5477 = (float2(_17780, _17785) / float2(2.0 * _17790)) + float2(0.5);
                                    _5477.y = 1.0 - _5477.y;
                                    float3 _5233 = float3(fast::clamp(_5072 + (_5477 * float2(0.03125)), _5137, _5143), _5122);
                                    float _17800;
                                    do
                                    {
                                        if (_17795 == 0)
                                        {
                                            _17800 = _2204.sample_compare(_2204Smplr, _5233.xy, _5122);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17795 == 1)
                                            {
                                                _17800 = _2215.sample_compare(_2215Smplr, _5233.xy, _5122);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17795 == 2)
                                                {
                                                    _17800 = _2226.sample_compare(_2226Smplr, _5233.xy, _5122);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17795 == 3)
                                                    {
                                                        _17800 = _2237.sample_compare(_2237Smplr, _5233.xy, _5122);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17795 == 4)
                                                        {
                                                            _17800 = _2248.sample_compare(_2248Smplr, _5233.xy, _5122);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17800 = _2255.sample_compare(_2255Smplr, _5233.xy, _5122);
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
                                    _5237 = _17779 + _17800;
                                }
                                _17817 = _17779 / float(_5163);
                                break;
                            } while(false);
                            if (_17817 <= 0.0)
                            {
                                _17912 = _17304;
                                _17911 = _17301;
                                break;
                            }
                            float _5552 = fast::max(0.0, _4917);
                            float3 _5557 = fast::normalize(_4902 + _3587);
                            float _5570 = fast::max(0.0, dot(_3587, _17286));
                            float _5572 = _17285.w + 2.0;
                            float _5573 = 2.0 / _5572;
                            float _5579 = 1.0 - _5573;
                            float _5632 = 1.0 - fast::clamp(fast::max(0.0, dot(_5557, _3587)), 0.0, 1.0);
                            float _5635 = _5632 * _5632;
                            _17912 = _17304 + ((_5002 * _17759) * _17817);
                            _17911 = _17301 + (((_5002 * _17817) * (_15859.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4329, fast::max(_4331, _4333)), 0.0, 1.0)) - _15859.xyz) * ((_5635 * _5635) * _5632)))) * ((((_5572 * 0.5) * powr(fast::max(0.0, dot(_5557, _17286)), _17285.w)) * (0.5 / fast::max((_5570 * sqrt(((_5552 * _5552) * _5579) + _5573)) + (_5552 * sqrt(((_5570 * _5570) * _5579) + _5573)), 9.9999997473787516355514526367188e-05))) * _5552));
                            break;
                        } while(false);
                    }
                    _17303 = _17304;
                    _17300 = _17301;
                }
                else
                {
                    _17303 = float3(0.0);
                    _17300 = float3(0.0);
                }
                float3 _17299;
                float3 _17302;
                _17302 = _17303;
                _17299 = _17300;
                spvUnsafeArray<uint4, 4> _4553;
                float3 _18104;
                float3 _18105;
                for (int _17290 = 0; _17290 < _2986._m0; _17302 = _18105, _17299 = _18104, _17290++)
                {
                    _4553[0] = _2993._m0[0u];
                    _4553[1] = _2993._m0[1u];
                    _4553[2] = _2993._m0[2u];
                    _4553[3] = _2993._m0[3u];
                    if ((_4553[_17290 >> 7][(_17290 >> 5) & 3] & (1u << uint(_17290 & 31))) != 0u)
                    {
                        float3 _17731;
                        float3 _17732;
                        do
                        {
                            float3 _5701 = _2986._m1[_17290]._m0.xyz - _3582._m0;
                            float _5710 = fast::clamp(1.0 - (length(_5701) / _2986._m1[_17290]._m0.w), 0.0, 1.0);
                            if (_5710 <= 0.0)
                            {
                                _17732 = _17302;
                                _17731 = _17299;
                                break;
                            }
                            float3 _5724 = fast::normalize(_339._m2 * float4(_5701, 0.0)).xyz;
                            float _5739 = dot(_5724, _17286);
                            float _17579;
                            if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                            {
                                _17579 = abs(_5739);
                            }
                            else
                            {
                                _17579 = fast::max(0.0, _5739);
                            }
                            if ((_5710 * _17579) <= 0.0)
                            {
                                _17732 = _17302;
                                _17731 = _17299;
                                break;
                            }
                            float3 _5811 = (_2986._m1[_17290]._m1.xyz * _2986._m1[_17290]._m1.w) * _339._m13;
                            float3 _5824 = powr(fast::max(mix(float3(dot(_5811, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5811, float3(_339._m14)) * _5710, float3(0.0)), float3(2.2000000476837158203125));
                            float _17637;
                            do
                            {
                                if (_2986._m1[_17290]._m2.x < 0.0)
                                {
                                    _17637 = 1.0;
                                    break;
                                }
                                float2 _5887 = float2(int2(_2204.get_width(), _2204.get_height()));
                                float2 _5894 = _2986._m1[_17290]._m2 / _5887;
                                float3 _5904 = _3582._m0 - _2986._m1[_17290]._m0.xyz;
                                float _5916 = ((_2986._m1[_17290]._m0.w * 3.0) * (length(_5904) / _2986._m1[_17290]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5938 = (_3582._m0 + ((_3582._m1 * _5916) * (1.0 - fast::max(dot(_3582._m1, fast::normalize(-_5904)), 0.0)))) - _2986._m1[_17290]._m0.xyz;
                                float _5944 = length(_5938) / _2986._m1[_17290]._m0.w;
                                float3 _6075 = abs(_5938);
                                float _6077 = _6075.x;
                                float _6079 = _6075.y;
                                bool _6080 = _6077 >= _6079;
                                bool _6088;
                                if (_6080)
                                {
                                    _6088 = _6077 >= _6075.z;
                                }
                                else
                                {
                                    _6088 = _6080;
                                }
                                int _17582;
                                if (_6088)
                                {
                                    _17582 = (_5938.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6114 = _6079 >= _6077;
                                    bool _6122;
                                    if (_6114)
                                    {
                                        _6122 = _6079 >= _6075.z;
                                    }
                                    else
                                    {
                                        _6122 = _6114;
                                    }
                                    int _17584;
                                    if (_6122)
                                    {
                                        _17584 = (_5938.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17584 = (_5938.z > 0.0) ? 4 : 5;
                                    }
                                    _17582 = _17584;
                                }
                                float3 _17587;
                                float3 _17592;
                                if (_17582 == 0)
                                {
                                    _17592 = float3(0.0, -1.0, 0.0);
                                    _17587 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17588;
                                    float3 _17593;
                                    if (_17582 == 1)
                                    {
                                        _17593 = float3(0.0, -1.0, 0.0);
                                        _17588 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17589;
                                        float3 _17594;
                                        if (_17582 == 2)
                                        {
                                            _17594 = float3(0.0, 0.0, 1.0);
                                            _17589 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6186 = _17582 == 3;
                                            float3 _17590;
                                            if (_6186)
                                            {
                                                _17590 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17590 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17582 == 4));
                                            }
                                            _17594 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6186));
                                            _17589 = _17590;
                                        }
                                        _17593 = _17594;
                                        _17588 = _17589;
                                    }
                                    _17592 = _17593;
                                    _17587 = _17588;
                                }
                                float2 _5956 = float2(0.5) / _5887;
                                float2 _5959 = _5894 + _5956;
                                float2 _5965 = (_5894 + float2(0.03125)) - _5956;
                                float _5972 = _5710 * fast::clamp(1.0 - (_3592 * 0.00048828125), 0.0, 1.0);
                                int _17597;
                                if (_5972 > 0.300000011920928955078125)
                                {
                                    _17597 = 1;
                                }
                                else
                                {
                                    _17597 = (_5972 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5985 = max(1, (_339._m18 / _17597));
                                float _17599;
                                _17599 = 0.0;
                                float _6059;
                                for (int _17598 = 0; _17598 < _5985; _17599 = _6059, _17598++)
                                {
                                    float3 _6031 = _5938 + (((_17587 * ((_4217 * _2471[_17598].x) - (_4215 * _2471[_17598].y))) - (_17592 * ((_4215 * _2471[_17598].x) + (_4217 * _2471[_17598].y)))) * _5916);
                                    float3 _6203 = abs(_6031);
                                    float _6205 = _6203.x;
                                    float _6207 = _6203.y;
                                    bool _6208 = _6205 >= _6207;
                                    bool _6216;
                                    if (_6208)
                                    {
                                        _6216 = _6205 >= _6203.z;
                                    }
                                    else
                                    {
                                        _6216 = _6208;
                                    }
                                    float _17600;
                                    float _17605;
                                    float _17610;
                                    int _17615;
                                    if (_6216)
                                    {
                                        bool _6222 = _6031.x > 0.0;
                                        float _17601;
                                        if (_6222)
                                        {
                                            _17601 = -_6031.z;
                                        }
                                        else
                                        {
                                            _17601 = _6031.z;
                                        }
                                        _17615 = _6222 ? 0 : 1;
                                        _17610 = _6205;
                                        _17605 = -_6031.y;
                                        _17600 = _17601;
                                    }
                                    else
                                    {
                                        bool _6242 = _6207 >= _6205;
                                        bool _6250;
                                        if (_6242)
                                        {
                                            _6250 = _6207 >= _6203.z;
                                        }
                                        else
                                        {
                                            _6250 = _6242;
                                        }
                                        float _17602;
                                        float _17607;
                                        float _17612;
                                        int _17617;
                                        if (_6250)
                                        {
                                            bool _6256 = _6031.y > 0.0;
                                            float _17608;
                                            if (_6256)
                                            {
                                                _17608 = _6031.z;
                                            }
                                            else
                                            {
                                                _17608 = -_6031.z;
                                            }
                                            _17617 = _6256 ? 2 : 3;
                                            _17612 = _6207;
                                            _17607 = _17608;
                                            _17602 = _6031.x;
                                        }
                                        else
                                        {
                                            bool _6274 = _6031.z > 0.0;
                                            float _17604;
                                            if (_6274)
                                            {
                                                _17604 = _6031.x;
                                            }
                                            else
                                            {
                                                _17604 = -_6031.x;
                                            }
                                            _17617 = _6274 ? 4 : 5;
                                            _17612 = _6203.z;
                                            _17607 = -_6031.y;
                                            _17602 = _17604;
                                        }
                                        _17615 = _17617;
                                        _17610 = _17612;
                                        _17605 = _17607;
                                        _17600 = _17602;
                                    }
                                    float2 _6299 = (float2(_17600, _17605) / float2(2.0 * _17610)) + float2(0.5);
                                    _6299.y = 1.0 - _6299.y;
                                    float3 _6055 = float3(fast::clamp(_5894 + (_6299 * float2(0.03125)), _5959, _5965), _5944);
                                    float _17620;
                                    do
                                    {
                                        if (_17615 == 0)
                                        {
                                            _17620 = _2204.sample_compare(_2204Smplr, _6055.xy, _5944);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17615 == 1)
                                            {
                                                _17620 = _2215.sample_compare(_2215Smplr, _6055.xy, _5944);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17615 == 2)
                                                {
                                                    _17620 = _2226.sample_compare(_2226Smplr, _6055.xy, _5944);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17615 == 3)
                                                    {
                                                        _17620 = _2237.sample_compare(_2237Smplr, _6055.xy, _5944);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17615 == 4)
                                                        {
                                                            _17620 = _2248.sample_compare(_2248Smplr, _6055.xy, _5944);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17620 = _2255.sample_compare(_2255Smplr, _6055.xy, _5944);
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
                                    _6059 = _17599 + _17620;
                                }
                                _17637 = _17599 / float(_5985);
                                break;
                            } while(false);
                            if (_17637 <= 0.0)
                            {
                                _17732 = _17302;
                                _17731 = _17299;
                                break;
                            }
                            float _6374 = fast::max(0.0, _5739);
                            float3 _6379 = fast::normalize(_5724 + _3587);
                            float _6392 = fast::max(0.0, dot(_3587, _17286));
                            float _6394 = _17285.w + 2.0;
                            float _6395 = 2.0 / _6394;
                            float _6401 = 1.0 - _6395;
                            float _6454 = 1.0 - fast::clamp(fast::max(0.0, dot(_6379, _3587)), 0.0, 1.0);
                            float _6457 = _6454 * _6454;
                            _17732 = _17302 + ((_5824 * _17579) * _17637);
                            _17731 = _17299 + (((_5824 * _17637) * (_15859.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4329, fast::max(_4331, _4333)), 0.0, 1.0)) - _15859.xyz) * ((_6457 * _6457) * _6454)))) * ((((_6394 * 0.5) * powr(fast::max(0.0, dot(_6379, _17286)), _17285.w)) * (0.5 / fast::max((_6392 * sqrt(((_6374 * _6374) * _6401) + _6395)) + (_6374 * sqrt(((_6392 * _6392) * _6401) + _6395)), 9.9999997473787516355514526367188e-05))) * _6374));
                            break;
                        } while(false);
                        _18105 = _17732;
                        _18104 = _17731;
                    }
                    else
                    {
                        _18105 = _17302;
                        _18104 = _17299;
                    }
                }
                float3 _17353;
                do
                {
                    float4 _6573 = _1465.sample(_1465Smplr, _3582._m7);
                    float3 _6581 = ((_6573.xyz * 2.0) - float3(1.0)) * _339._m15;
                    float _6499 = length(_6581);
                    if (_6499 == 0.0)
                    {
                        _17353 = _17302;
                        break;
                    }
                    float _6525 = _6499 * ((dot(_3582._m3, fast::normalize(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz) * _6581)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6525 == 0.0)
                    {
                        _17353 = _17302;
                        break;
                    }
                    float3 _6541 = (_3582._m0 * 0.0500000007450580596923828125) + float3(float(_339._m11) * 0.0005000000237487256526947021484375);
                    float3 _6596 = floor(_6541);
                    float3 _6599 = _6541 - _6596;
                    float3 _6607 = (_6599 * _6599) * (float3(3.0) - (_6599 * 2.0));
                    float3 _6681 = fract(_6596 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6690 = _6681 + float3(dot(_6681, _6681.yxz + float3(19.1900005340576171875)));
                    float _6692 = _6690.x;
                    float _6694 = _6690.y;
                    float _6697 = _6690.z;
                    float3 _6724 = fract((_6596 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6733 = _6724 + float3(dot(_6724, _6724.yxz + float3(19.1900005340576171875)));
                    float _6735 = _6733.x;
                    float _6737 = _6733.y;
                    float _6740 = _6733.z;
                    float _6621 = _6607.x;
                    float3 _6767 = fract((_6596 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6776 = _6767 + float3(dot(_6767, _6767.yxz + float3(19.1900005340576171875)));
                    float _6778 = _6776.x;
                    float _6780 = _6776.y;
                    float _6783 = _6776.z;
                    float3 _6810 = fract((_6596 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6819 = _6810 + float3(dot(_6810, _6810.yxz + float3(19.1900005340576171875)));
                    float _6821 = _6819.x;
                    float _6823 = _6819.y;
                    float _6826 = _6819.z;
                    float _6639 = _6607.z;
                    float3 _6853 = fract((_6596 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6862 = _6853 + float3(dot(_6853, _6853.yxz + float3(19.1900005340576171875)));
                    float _6864 = _6862.x;
                    float _6866 = _6862.y;
                    float _6869 = _6862.z;
                    float3 _6896 = fract((_6596 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6905 = _6896 + float3(dot(_6896, _6896.yxz + float3(19.1900005340576171875)));
                    float _6907 = _6905.x;
                    float _6909 = _6905.y;
                    float _6912 = _6905.z;
                    float3 _6939 = fract((_6596 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6948 = _6939 + float3(dot(_6939, _6939.yxz + float3(19.1900005340576171875)));
                    float _6950 = _6948.x;
                    float _6952 = _6948.y;
                    float _6955 = _6948.z;
                    float3 _6982 = fract((_6596 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6991 = _6982 + float3(dot(_6982, _6982.yxz + float3(19.1900005340576171875)));
                    float _6993 = _6991.x;
                    float _6995 = _6991.y;
                    float _6998 = _6991.z;
                    float _6676 = mix(mix(mix(dot(_6599, float3(-1.0) + (fract(float3((_6692 + _6694) * _6697, (_6692 + _6697) * _6694, (_6694 + _6697) * _6692)) * 2.0)), dot(_6599 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6735 + _6737) * _6740, (_6735 + _6740) * _6737, (_6737 + _6740) * _6735)) * 2.0)), _6621), mix(dot(_6599 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6778 + _6780) * _6783, (_6778 + _6783) * _6780, (_6780 + _6783) * _6778)) * 2.0)), dot(_6599 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6821 + _6823) * _6826, (_6821 + _6826) * _6823, (_6823 + _6826) * _6821)) * 2.0)), _6621), _6639), mix(mix(dot(_6599 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6864 + _6866) * _6869, (_6864 + _6869) * _6866, (_6866 + _6869) * _6864)) * 2.0)), dot(_6599 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6907 + _6909) * _6912, (_6907 + _6912) * _6909, (_6909 + _6912) * _6907)) * 2.0)), _6621), mix(dot(_6599 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6950 + _6952) * _6955, (_6950 + _6955) * _6952, (_6952 + _6955) * _6950)) * 2.0)), dot(_6599 - float3(1.0), float3(-1.0) + (fract(float3((_6993 + _6995) * _6998, (_6993 + _6998) * _6995, (_6995 + _6998) * _6993)) * 2.0)), _6621), _6639), _6607.y);
                    _17353 = _17302 + fast::max(float3(0.0), ((_4709 + _17302) * _6525) * fast::clamp(powr(1.019999980926513671875 - abs(_6676), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7043 = (_1062._m7 & 112) != int(0u);
                bool _7047 = (_1062._m7 & 8) != int(0u);
                bool _7050 = _1062._m13 != 0;
                float3 _17355;
                float3 _17356;
                _17356 = _17353;
                _17355 = _17299;
                float3 _18118;
                float3 _18119;
                float _18264;
                float _17494;
                for (int _17354 = 0; _17354 < _339._m27; _17494 = _18264, _17356 = _18119, _17355 = _18118, _17354++)
                {
                    float3 _7070 = fast::normalize(_339._m2 * float4(_339._m29[_17354]._m0.xyz, 0.0)).xyz;
                    float _7074 = dot(_7070, _17286);
                    float _17462;
                    if ((_7043 || _7047) || _7050)
                    {
                        _17462 = abs(_7074);
                    }
                    else
                    {
                        _17462 = fast::max(0.0, _7074);
                    }
                    if (_17462 <= 0.0)
                    {
                        _18264 = _17494;
                        _18119 = _17356;
                        _18118 = _17355;
                        continue;
                    }
                    float _17508;
                    if (_339._m29[_17354]._m5 > 0.0)
                    {
                        float _7189 = mix(1.0, _1659.sample(_1659Smplr, (((_3582._m0.xy + (_339._m41.xy * (_339._m41.z - _3582._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_17354]._m5 * fast::clamp(1.0 - ((_3582._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                        if (_7189 <= 0.0)
                        {
                            _18264 = _17494;
                            _18119 = _17356;
                            _18118 = _17355;
                            continue;
                        }
                        _17508 = _7189;
                    }
                    else
                    {
                        _17508 = 1.0;
                    }
                    float _17489;
                    do
                    {
                        if (_339._m29[_17354]._m3 == 0)
                        {
                            _17489 = 1.0;
                            break;
                        }
                        float2 _7241 = float2(1.0) / float2(int3(_1774.get_width(), _1774.get_height(), _1774.get_array_size()).xy);
                        bool _17481;
                        float _17490;
                        int _17465 = 0;
                        for (;;)
                        {
                            if (_17465 < _339._m29[_17354]._m3)
                            {
                                int _7324 = _17465 / 4;
                                int _7326 = spvSMod(_17465, 4);
                                float4 _7342 = _339._m29[_17354]._m7[_17465] * float4(_3582._m0 + (_4655 * _339._m29[_17354]._m2[_7324][_7326]), 1.0);
                                float _7345 = _7342.x * 0.5;
                                float _7346 = _7345 + 0.5;
                                float _7349 = _7342.y * 0.5;
                                float _7350 = 0.5 - _7349;
                                float _7352 = _7342.z;
                                float3 _7353 = float3(_7346, _7350, _7352);
                                float _7369 = _7241.x * 2.0;
                                float _7370 = fast::min(fast::min(_7346, _7350), fast::min(0.5 - _7345, _7349 + 0.5)) - _7369;
                                if ((isunordered(_7370, 0.0) || _7370 < 0.0))
                                {
                                    _17465++;
                                    continue;
                                }
                                float _7418 = float(_339._m29[_17354]._m4 + _17465);
                                int _17466;
                                float _17467;
                                _17467 = 0.0;
                                _17466 = -1;
                                float _17488;
                                for (; _17466 <= 1; _17467 = _17488, _17466++)
                                {
                                    _17488 = _17467;
                                    for (int _17486 = -1; _17486 <= 1; )
                                    {
                                        float4 _7445 = float4(_7353.xy + (float2(float(_17466), float(_17486)) * _7241), _7418, _7352);
                                        _17488 += _1774.sample_compare(_1774Smplr, _7445.xy, uint(rint(_7445.z)), _7352);
                                        _17486++;
                                        continue;
                                    }
                                }
                                float _7459 = _17467 * 0.111111111938953399658203125;
                                int _7390 = _17465 + 1;
                                bool _7396 = _339._m29[_17354]._m6 > 0.0;
                                float _17468;
                                if ((_7390 == _339._m29[_17354]._m3) && _7396)
                                {
                                    _17468 = mix(1.0, _7459, fast::clamp(_7370 / _339._m29[_17354]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17468 = _7459;
                                }
                                float _7266 = _7370 * 10.0;
                                bool _7268 = _7266 < 1.0;
                                bool _7275;
                                if (_7268)
                                {
                                    _7275 = _7390 < _339._m29[_17354]._m3;
                                }
                                else
                                {
                                    _7275 = _7268;
                                }
                                float _17478;
                                if (_7275)
                                {
                                    float4 _7484 = _339._m29[_17354]._m7[_7390] * float4(_3582._m0 + (_4655 * _339._m29[_17354]._m2[_7390 / 4][spvSMod(_7390, 4)]), 1.0);
                                    float _7487 = _7484.x * 0.5;
                                    float _7488 = _7487 + 0.5;
                                    float _7491 = _7484.y * 0.5;
                                    float _7492 = 0.5 - _7491;
                                    float _7494 = _7484.z;
                                    float3 _7495 = float3(_7488, _7492, _7494);
                                    float _7512 = fast::min(fast::min(_7488, _7492), fast::min(0.5 - _7487, _7491 + 0.5)) - _7369;
                                    float _17479;
                                    if (_7512 >= 0.0)
                                    {
                                        float _7560 = float(_339._m29[_17354]._m4 + _7390);
                                        int _17473;
                                        float _17474;
                                        _17474 = 0.0;
                                        _17473 = -1;
                                        float _17485;
                                        for (; _17473 <= 1; _17474 = _17485, _17473++)
                                        {
                                            _17485 = _17474;
                                            for (int _17483 = -1; _17483 <= 1; )
                                            {
                                                float4 _7587 = float4(_7495.xy + (float2(float(_17473), float(_17483)) * _7241), _7560, _7494);
                                                _17485 += _1774.sample_compare(_1774Smplr, _7587.xy, uint(rint(_7587.z)), _7494);
                                                _17483++;
                                                continue;
                                            }
                                        }
                                        float _7601 = _17474 * 0.111111111938953399658203125;
                                        float _17475;
                                        if (((_17465 + 2) == _339._m29[_17354]._m3) && _7396)
                                        {
                                            _17475 = mix(1.0, _7601, fast::clamp(_7512 / _339._m29[_17354]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17475 = _7601;
                                        }
                                        _17479 = mix(_17475, _17468, _7266);
                                    }
                                    else
                                    {
                                        float _17480;
                                        if (_7396)
                                        {
                                            _17480 = mix(1.0, _17468, _7266);
                                        }
                                        else
                                        {
                                            _17480 = _17468;
                                        }
                                        _17479 = _17480;
                                    }
                                    _17478 = _17479;
                                }
                                else
                                {
                                    _17478 = _17468;
                                }
                                _17490 = _17478;
                                _17481 = true;
                                break;
                            }
                            else
                            {
                                _17490 = _17494;
                                _17481 = false;
                                break;
                            }
                        }
                        if (_17481)
                        {
                            _17489 = _17490;
                            break;
                        }
                        _17489 = 1.0;
                        break;
                    } while(false);
                    float _7116 = _17508 * _17489;
                    if (_7116 <= 0.0)
                    {
                        _18264 = _17489;
                        _18119 = _17356;
                        _18118 = _17355;
                        continue;
                    }
                    float3 _7621 = (_339._m29[_17354]._m1.xyz * _339._m29[_17354]._m1.w) * _339._m13;
                    float3 _7634 = powr(fast::max(mix(float3(dot(_7621, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7621, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7653 = fast::max(0.0, _7074);
                    float3 _7658 = fast::normalize(_7070 + _3587);
                    float _7671 = fast::max(0.0, dot(_3587, _17286));
                    float _7673 = _17285.w + 2.0;
                    float _7674 = 2.0 / _7673;
                    float _7680 = 1.0 - _7674;
                    float _7733 = 1.0 - fast::clamp(fast::max(0.0, dot(_7658, _3587)), 0.0, 1.0);
                    float _7736 = _7733 * _7733;
                    _18264 = _17489;
                    _18119 = _17356 + ((_7634 * _17462) * _7116);
                    _18118 = _17355 + (((_7634 * _7116) * (_15859.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4329, fast::max(_4331, _4333)), 0.0, 1.0)) - _15859.xyz) * ((_7736 * _7736) * _7733)))) * ((((_7673 * 0.5) * powr(fast::max(0.0, dot(_7658, _17286)), _17285.w)) * (0.5 / fast::max((_7671 * sqrt(((_7653 * _7653) * _7680) + _7674)) + (_7653 * sqrt(((_7671 * _7671) * _7680) + _7674)), 9.9999997473787516355514526367188e-05))) * _7653));
                }
                _17382 = _17286;
                _17378 = _15859;
                _17363 = _17355;
                _17358 = _17356;
                _17357 = _4709;
            }
            else
            {
                _17382 = _16459;
                _17378 = _16484;
                _17363 = float3(0.0);
                _17358 = float3(0.0);
                _17357 = float3(0.0);
            }
            float3 _17372;
            float3 _17373;
            float3 _17374;
            if (_4203 > 0.0)
            {
                float3 _4241 = float3(_4203);
                bool _7784;
                if (_3602)
                {
                    _7784 = (_1062._m7 & 120) == 0;
                }
                else
                {
                    _7784 = _3602;
                }
                float3 _7787 = fast::normalize(_3582._m1);
                float3 _17360;
                _17360 = float3(0.0);
                float3 _18120;
                for (int _17359 = 0; _17359 < _339._m27; _17360 = _18120, _17359++)
                {
                    float _7800 = dot(_339._m29[_17359]._m0.xyz, _7787);
                    float _17440;
                    if (_7784)
                    {
                        _17440 = fast::max(0.0, _7800);
                    }
                    else
                    {
                        _17440 = abs(_7800);
                    }
                    if (_17440 <= 0.0)
                    {
                        _18120 = _17360;
                        continue;
                    }
                    float _17442;
                    if (_339._m29[_17359]._m5 > 0.0)
                    {
                        _17442 = mix(1.0, _1659.sample(_1659Smplr, (((_3582._m0.xy + (_339._m41.xy * (_339._m41.z - _3582._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_17359]._m5 * fast::clamp(1.0 - ((_3582._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17442 = 1.0;
                    }
                    float _17455;
                    if (_17442 > 0.0)
                    {
                        float _17445;
                        do
                        {
                            int _7916 = _339._m29[_17359]._m3 - 1;
                            if (_7916 < 0)
                            {
                                _17445 = 1.0;
                                break;
                            }
                            float4 _7997 = _339._m29[_17359]._m7[_7916] * float4(_3582._m0 + (_7787 * _339._m29[_17359]._m2[_7916 / 4][spvSMod(_7916, 4)]), 1.0);
                            float _8000 = _7997.x * 0.5;
                            float _8001 = _8000 + 0.5;
                            float _8004 = _7997.y * 0.5;
                            float _8005 = 0.5 - _8004;
                            float _8007 = _7997.z;
                            float _8025 = fast::min(fast::min(_8001, _8005), fast::min(0.5 - _8000, _8004 + 0.5)) - ((float2(1.0) / float2(int3(_1774.get_width(), _1774.get_height(), _1774.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8025, 0.0) || _8025 < 0.0))
                            {
                                _17445 = 1.0;
                                break;
                            }
                            float4 _7952 = float4(_8001, _8005, float(_339._m29[_17359]._m4 + _7916), _8007);
                            float _7954 = _1774.sample_compare(_1774Smplr, _7952.xy, uint(rint(_7952.z)), _8007);
                            float _17444;
                            if (_339._m29[_17359]._m6 > 0.0)
                            {
                                _17444 = mix(1.0, _7954, fast::clamp(_8025 / _339._m29[_17359]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17444 = _7954;
                            }
                            _17445 = _17444;
                            break;
                        } while(false);
                        _17455 = _17442 * _17445;
                    }
                    else
                    {
                        _17455 = _17442;
                    }
                    float3 _8047 = (_339._m29[_17359]._m1.xyz * _339._m29[_17359]._m1.w) * _339._m13;
                    _18120 = _17360 + ((powr(fast::max(mix(float3(dot(_8047, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8047, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17440) * _17455);
                }
                _17374 = mix(_17357, _3582._m9, _4241);
                _17373 = mix(_17358, _3582._m10 + _17360, _4241);
                _17372 = _17363 * (1.0 - _4203);
            }
            else
            {
                _17374 = _17357;
                _17373 = _17358;
                _17372 = _17363;
            }
            float _4181 = 1.0 - (in.m_3521 * _339._m16);
            float4 _3738 = out.m_3576;
            float3 _8081 = powr(fast::max((powr(fast::max(_3738.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17374 * _4181) + _17373)) + _17372, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3576.x = _8081.x;
            out.m_3576.y = _8081.y;
            out.m_3576.z = _8081.z;
            if ((_1062._m7 & 65536) != int(0u))
            {
                float3 _17425;
                do
                {
                    float _8109 = 1.0 - _4203;
                    if (_8109 <= 0.0)
                    {
                        _17425 = out.m_3576.xyz;
                        break;
                    }
                    float3 _8120 = float3(_3582._m6, 2.0);
                    float4 _8121 = _1037.sample(_1037Smplr, _8120.xy, uint(rint(_8120.z)));
                    float3x3 _8133 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz));
                    float3 _8140 = _8133 * reflect(-_3587, _17382);
                    float _8206 = _8140.z;
                    float _8232 = fast::max(dot(_8140, _339._m31.xyz), 0.0);
                    float _8236 = 1.0 - abs(_8206);
                    float _17422;
                    do
                    {
                        if (_339._m7.z <= 0.0)
                        {
                            _17422 = 0.0;
                            break;
                        }
                        float3 _8291 = fast::normalize(_8140);
                        float _8293 = _8291.z;
                        float _17421;
                        if (_8293 > 0.0)
                        {
                            float3 _8357 = -(_8133 * _339._m2[3].xyz);
                            float _8297 = _8357.z;
                            _17421 = fast::clamp((fast::max(_339._m35 - _8297, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_8297, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_8293 * _339._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17421 = 1.0;
                        }
                        _17422 = ((_339._m6.w * _339._m34) * (1.0 - smoothstep(0.0, _339._m7.z, _8293))) * mix(_17421, 1.0, _339._m36);
                        break;
                    } while(false);
                    float3 _17424;
                    _17424 = float3(0.0);
                    for (int _17423 = 0; _17423 < _339._m27; )
                    {
                        float3 _8421 = (_339._m29[_17423]._m1.xyz * _339._m29[_17423]._m1.w) * _339._m13;
                        _17424 += (powr(fast::max(mix(float3(dot(_8421, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8421, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_339._m29[_17423]._m0.z, 0.0));
                        _17423++;
                        continue;
                    }
                    float3 _8157 = mix(_17424 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_932.sample(_932Smplr, float3(-_8140.x, _8140.y, _8206), level(fast::clamp(7.0 - log2(_17378.w + 1.0), 0.0, 6.0))).xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_8232 * _8232) * _8232) * _8232) * _8236) * _8236) + (0.5 * powr(_8232, 64.0)))), _339._m6.xyz, float3(fast::max(_17422, _339._m6.w * _339._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8206)));
                    float _8442 = 1.0 - fast::clamp(dot(_17382, _3587), 0.0, 1.0);
                    float _8445 = _8442 * _8442;
                    _17425 = powr(fast::max(powr(fast::max(out.m_3576.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_17378.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17378.x, fast::max(_17378.y, _17378.z)), 0.0, 1.0)) - _17378.xyz) * ((_8445 * _8445) * _8442))) * mix(float3(dot(_8157, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8157, float3(0.1500000059604644775390625))) * powr(_8121.w, 4.0)) * _4181) * _8109), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3576.x = _17425.x;
                out.m_3576.y = _17425.y;
                out.m_3576.z = _17425.z;
            }
            float4 _3772 = out.m_3576;
            float _8486 = _339._m6.w * _339._m34;
            float3 _8560 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz)) * _339._m2[3].xyz;
            float3 _8561 = -_8560;
            float _8513 = _8561.z;
            float _8517 = fast::min(_8513, _3582._m0.z);
            float _8521 = fast::max(_8513, _3582._m0.z);
            float _8524 = _8521 - _8517;
            float _17431;
            if (_8524 > 1.0)
            {
                _17431 = ((fast::min(_8521, _339._m35) - fast::min(_8517, _339._m35)) + (_339._m37 * (exp((-fast::max(fast::max(_8517, _339._m35) - _339._m35, 0.0)) / _339._m37) - exp((-fast::max(fast::max(_8521, _339._m35) - _339._m35, 0.0)) / _339._m37)))) / _8524;
            }
            else
            {
                _17431 = exp((-fast::max((0.5 * (_8517 + _8521)) - _339._m35, 0.0)) / _339._m37);
            }
            float3 _3785 = mix(_3772.xyz, _339._m6.xyz, float3(_8486 * smoothstep(_339._m7.x, fast::max(_339._m7.y, _339._m7.x + 1.0), _3592 * mix(_17431, 1.0, _339._m36))));
            out.m_3576.x = _3785.x;
            out.m_3576.y = _3785.y;
            out.m_3576.z = _3785.z;
            float _17436;
            do
            {
                if (_339._m6.w <= 0.0)
                {
                    _17436 = 0.0;
                    break;
                }
                float _17432;
                do
                {
                    if (_339._m28.y <= 0.0)
                    {
                        _17432 = 0.0;
                        break;
                    }
                    _17432 = smoothstep(_339._m28.x, fast::max(_339._m28.y, _339._m28.x + 1.0), distance(_8561, _3582._m0));
                    break;
                } while(false);
                float _17435;
                do
                {
                    if (_339._m7.w <= 0.0)
                    {
                        _17435 = 0.0;
                        break;
                    }
                    float _17434;
                    _17434 = 0.0;
                    for (int _17433 = 0; _17433 < 16; )
                    {
                        float2 _8728 = mix(_8561.xy, _3582._m0.xy, float2((float(_17433) + 0.5) * 0.0625));
                        float2 _8739 = fast::min(_8728 - _339._m8.xy, _339._m8.zw - _8728);
                        _17434 += (1.0 - smoothstep(0.0, _339._m7.w, fast::min(_8739.x, _8739.y)));
                        _17433++;
                        continue;
                    }
                    _17435 = 1.0 - exp(-(((_17434 * 0.375) * distance(_8561.xy, _3582._m0.xy)) / _339._m7.w));
                    break;
                } while(false);
                _17436 = _339._m6.w * fast::max(_17432, _17435);
                break;
            } while(false);
            if (_17436 > 0.0)
            {
                float4 _3801 = out.m_3576;
                float3 _8779 = fast::normalize(_3582._m0 + _8560);
                float4 _8813 = _932.sample(_932Smplr, float3(-_8779.x, _8779.yz));
                float _8836 = fast::max(dot(_8779, _339._m31.xyz), 0.0);
                float _8840 = 1.0 - abs(_8779.z);
                float _17438;
                do
                {
                    if (_339._m7.z <= 0.0)
                    {
                        _17438 = 0.0;
                        break;
                    }
                    float3 _8895 = fast::normalize(_8779);
                    float _8897 = _8895.z;
                    float _17437;
                    if (_8897 > 0.0)
                    {
                        _17437 = fast::clamp((fast::max(_339._m35 - _8513, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_8513, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_8897 * _339._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17437 = 1.0;
                    }
                    _17438 = (_8486 * (1.0 - smoothstep(0.0, _339._m7.z, _8897))) * mix(_17437, 1.0, _339._m36);
                    break;
                } while(false);
                float3 _3809 = mix(_3801.xyz, mix((_8813.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_8836 * _8836) * _8836) * _8836) * _8840) * _8840) + (0.5 * powr(_8836, 64.0)))), _339._m6.xyz, float3(fast::max(_17438, _339._m6.w * _339._m30.w))), float3(_17436));
                out.m_3576.x = _3809.x;
                out.m_3576.y = _3809.y;
                out.m_3576.z = _3809.z;
            }
        }
        else
        {
            float4 _16432;
            if ((_1062._m13 & 33554432) == 33554432)
            {
                float3 _9027 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz)) * _339._m2[3].xyz;
                float3 _9028 = -_9027;
                float3 _8983 = fast::normalize(_3582._m0 + _9027);
                float3 _8988 = faceforward(fast::normalize(_3582._m1), _8983, _3582._m1);
                float _8993 = fast::clamp(1.0 + dot(_8988, _8983), 0.0, 1.0);
                float3 _8996 = reflect(_8983, _8988);
                float4 _9044 = _932.sample(_932Smplr, float3(-_8996.x, _8996.yz));
                float _9067 = fast::max(dot(_8996, _339._m31.xyz), 0.0);
                float _9071 = 1.0 - abs(_8996.z);
                float _16431;
                do
                {
                    if (_339._m7.z <= 0.0)
                    {
                        _16431 = 0.0;
                        break;
                    }
                    float3 _9126 = fast::normalize(_8996);
                    float _9128 = _9126.z;
                    float _16430;
                    if (_9128 > 0.0)
                    {
                        float _9132 = _9028.z;
                        _16430 = fast::clamp((fast::max(_339._m35 - _9132, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_9132, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_9128 * _339._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16430 = 1.0;
                    }
                    _16431 = ((_339._m6.w * _339._m34) * (1.0 - smoothstep(0.0, _339._m7.z, _9128))) * mix(_16430, 1.0, _339._m36);
                    break;
                } while(false);
                float3 _9055 = mix((_9044.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_9067 * _9067) * _9067) * _9067) * _9071) * _9071) + (0.5 * powr(_9067, 64.0)))), _339._m6.xyz, float3(fast::max(_16431, _339._m6.w * _339._m30.w)));
                _16432 = float4(_9055, mix(0.07999999821186065673828125, 1.0, (((_8993 * _8993) * _8993) * _8993) * _8993)) * _3582._m8;
            }
            else
            {
                float4 _16429;
                do
                {
                    if ((_1062._m13 & 2048) == 2048)
                    {
                        _16429 = mix(_1178.sample(_1178Smplr, _3582._m6), _1182.sample(_1182Smplr, _3582._m6), float4(_1062._m20));
                        break;
                    }
                    _16429 = _1178.sample(_1178Smplr, _3582._m6);
                    break;
                } while(false);
                _16432 = _16429 * _3582._m8;
            }
            float4 _16435;
            if (_339._m26 == 2)
            {
                float3 _16433;
                do
                {
                    int3 _9290 = clamp(int3(floor(((_3582._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                    int _9317 = (((((_9290.z * int(_339._m5._m3.y)) + _9290.y) * int(_339._m5._m3.x)) + _9290.x) * 2) + 1;
                    if (_1391._m0[_9317] < 3)
                    {
                        _16433 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_9317] < 6)
                        {
                            _16433 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_9317] < 9)
                            {
                                _16433 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16433 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9239 = _16433 * (0.5 + dot(_16432.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16134 = _16432;
                _16134.x = _9239.x;
                _16134.y = _9239.y;
                _16134.z = _9239.z;
                _16435 = _16134;
            }
            else
            {
                _16435 = _16432;
            }
            out.m_3576 = _16435;
            if ((_1062._m13 & 65536) == 65536)
            {
                float _9354 = fast::clamp((_3592 - _339._m17) * 0.0078125, 0.0, 1.0);
                float3 _16627;
                float3 _16628;
                float3 _16633;
                if (_9354 < 1.0)
                {
                    float4 _16555;
                    float3 _16556;
                    if ((_1062._m13 & 131072) == 131072)
                    {
                        float _9431 = powr(1.0 + _1062._m10, 4.0);
                        _16556 = fast::normalize(_3582._m3);
                        _16555 = float4(_16435.xyz * powr(8.0 / (_9431 + 2.0), 0.4545454680919647216796875), _9431);
                    }
                    else
                    {
                        float3 _9493 = float3(_3582._m6, 1.0);
                        float3 _9504 = float3(_1062._m9, _1062._m9, 1.0);
                        float3 _9531 = float3(_3582._m6, 2.0);
                        float4 _9532 = _1037.sample(_1037Smplr, _9531.xy, uint(rint(_9531.z)));
                        float2 _9541;
                        _9541.x = _1037.calculate_clamped_lod(_1037Smplr, _3582._m6);
                        _9541.y = _1037.calculate_unclamped_lod(_1037Smplr, _3582._m6);
                        float3 _9552 = (_1037.sample(_1037Smplr, _9493.xy, uint(rint(_9493.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _9564 = (_1037.sample(_1037Smplr, _9493.xy, uint(rint(_9493.z)), level(fast::max(1.0, _9541.x))).xyz * 2.0) - float3(1.0);
                        float _9602 = length(_9552);
                        float _9608 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _9541.x, 0.0, 1.0);
                        float _9625 = length(_9564);
                        float _9581 = powr(1.0 + (_1062._m10 * _9532.w), 4.0);
                        _16556 = fast::normalize(float3x3(_3582._m4, _3582._m5, _3582._m3) * (((_1037.sample(_1037Smplr, _9493.xy, uint(rint(_9493.z))).xyz * 2.0) - float3(1.0)) * _9504));
                        _16555 = float4(_9532.xyz, _9581 * fast::min(1.0 / (1.0 + (_9581 * ((1.0 / fast::clamp(length((_9552 * (fast::min(_9602 + _9608, fast::max(_9602, 1.0)) / _9602)) * _9504), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9581 * ((1.0 / fast::clamp(length((_9564 * (fast::min(_9625 + _9608, fast::max(_9625, 1.0)) / _9625)) * _9504), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9683 = powr(fast::max(_16555.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9480 = _9683.x;
                    float4 _16141;
                    _16141.x = _9480;
                    float _9482 = _9683.y;
                    _16141.y = _9482;
                    float _9484 = _9683.z;
                    _16141.z = _9484;
                    float _9691 = fract(sin(dot(_3582._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9366 = sin(_9691);
                    float _9368 = cos(_9691);
                    float3 _9806 = fast::normalize(_3582._m1);
                    float _9827 = 0.5 * _9806.z;
                    float4 _9865 = _1480.sample(_1480Smplr, _3582._m7);
                    float4 _9872 = _1480.sample(_1480Smplr, _3582._m7);
                    float _9837 = fast::max(0.25, _9865.y) * (1.0 - (_9872.x * _339._m16));
                    float3 _16558;
                    _16558 = float3(0.0);
                    for (int _16557 = 0; _16557 < _339._m27; )
                    {
                        float3 _9925 = (_339._m29[_16557]._m1.xyz * _339._m29[_16557]._m1.w) * _339._m13;
                        _16558 += (powr(fast::max(mix(float3(dot(_9925, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9925, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_339._m29[_16557]._m0.z, 0.0));
                        _16557++;
                        continue;
                    }
                    float3 _9860 = (powr(fast::max((powr(float3(2.0) + _932.sample(_932Smplr, _9806, level(6.0)).xyz, float3(2.0)) * float3(_339._m12)) * _9837, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9827)) + (((_16558 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9837), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9827));
                    float3 _16570;
                    float3 _16573;
                    if (_339._m23 == 0)
                    {
                        int3 _9966 = clamp(int3(floor(((_3582._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                        int _9987 = ((((_9966.z * int(_339._m5._m3.y)) + _9966.y) * int(_339._m5._m3.x)) + _9966.x) * 2;
                        int _9993 = _9987 + 1;
                        float3 _16571;
                        float3 _16574;
                        _16574 = float3(0.0);
                        _16571 = float3(0.0);
                        float3 _17192;
                        float3 _17193;
                        for (int _16559 = 0; _16559 < _1391._m0[_9993]; _16574 = _17193, _16571 = _17192, _16559++)
                        {
                            int _9736 = _1391._m0[_9987] + _16559;
                            do
                            {
                                float3 _10030 = _2956._m1[_1408._m0[_9736]]._m0.xyz - _3582._m0;
                                float _10039 = fast::clamp(1.0 - (length(_10030) / _2956._m1[_1408._m0[_9736]]._m0.w), 0.0, 1.0);
                                if (_10039 <= 0.0)
                                {
                                    _17193 = _16574;
                                    _17192 = _16571;
                                    break;
                                }
                                float3 _10053 = fast::normalize(_339._m2 * float4(_10030, 0.0)).xyz;
                                float _10068 = dot(_10053, _16556);
                                float _17040;
                                if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                                {
                                    _17040 = abs(_10068);
                                }
                                else
                                {
                                    _17040 = fast::max(0.0, _10068);
                                }
                                if ((_10039 * _17040) <= 0.0)
                                {
                                    _17193 = _16574;
                                    _17192 = _16571;
                                    break;
                                }
                                float3 _10140 = (_2956._m1[_1408._m0[_9736]]._m1.xyz * _2956._m1[_1408._m0[_9736]]._m1.w) * _339._m13;
                                float3 _10153 = powr(fast::max(mix(float3(dot(_10140, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10140, float3(_339._m14)) * _10039, float3(0.0)), float3(2.2000000476837158203125));
                                float _17098;
                                do
                                {
                                    if (_2956._m1[_1408._m0[_9736]]._m2.x < 0.0)
                                    {
                                        _17098 = 1.0;
                                        break;
                                    }
                                    float2 _10216 = float2(int2(_2204.get_width(), _2204.get_height()));
                                    float2 _10223 = _2956._m1[_1408._m0[_9736]]._m2 / _10216;
                                    float3 _10233 = _3582._m0 - _2956._m1[_1408._m0[_9736]]._m0.xyz;
                                    float _10245 = ((_2956._m1[_1408._m0[_9736]]._m0.w * 3.0) * (length(_10233) / _2956._m1[_1408._m0[_9736]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10267 = (_3582._m0 + ((_3582._m1 * _10245) * (1.0 - fast::max(dot(_3582._m1, fast::normalize(-_10233)), 0.0)))) - _2956._m1[_1408._m0[_9736]]._m0.xyz;
                                    float _10273 = length(_10267) / _2956._m1[_1408._m0[_9736]]._m0.w;
                                    float3 _10404 = abs(_10267);
                                    float _10406 = _10404.x;
                                    float _10408 = _10404.y;
                                    bool _10409 = _10406 >= _10408;
                                    bool _10417;
                                    if (_10409)
                                    {
                                        _10417 = _10406 >= _10404.z;
                                    }
                                    else
                                    {
                                        _10417 = _10409;
                                    }
                                    int _17043;
                                    if (_10417)
                                    {
                                        _17043 = (_10267.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10443 = _10408 >= _10406;
                                        bool _10451;
                                        if (_10443)
                                        {
                                            _10451 = _10408 >= _10404.z;
                                        }
                                        else
                                        {
                                            _10451 = _10443;
                                        }
                                        int _17045;
                                        if (_10451)
                                        {
                                            _17045 = (_10267.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17045 = (_10267.z > 0.0) ? 4 : 5;
                                        }
                                        _17043 = _17045;
                                    }
                                    float3 _17048;
                                    float3 _17053;
                                    if (_17043 == 0)
                                    {
                                        _17053 = float3(0.0, -1.0, 0.0);
                                        _17048 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17049;
                                        float3 _17054;
                                        if (_17043 == 1)
                                        {
                                            _17054 = float3(0.0, -1.0, 0.0);
                                            _17049 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17050;
                                            float3 _17055;
                                            if (_17043 == 2)
                                            {
                                                _17055 = float3(0.0, 0.0, 1.0);
                                                _17050 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10515 = _17043 == 3;
                                                float3 _17051;
                                                if (_10515)
                                                {
                                                    _17051 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17051 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17043 == 4));
                                                }
                                                _17055 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10515));
                                                _17050 = _17051;
                                            }
                                            _17054 = _17055;
                                            _17049 = _17050;
                                        }
                                        _17053 = _17054;
                                        _17048 = _17049;
                                    }
                                    float2 _10285 = float2(0.5) / _10216;
                                    float2 _10288 = _10223 + _10285;
                                    float2 _10294 = (_10223 + float2(0.03125)) - _10285;
                                    float _10301 = _10039 * fast::clamp(1.0 - (_3592 * 0.00048828125), 0.0, 1.0);
                                    int _17058;
                                    if (_10301 > 0.300000011920928955078125)
                                    {
                                        _17058 = 1;
                                    }
                                    else
                                    {
                                        _17058 = (_10301 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10314 = max(1, (_339._m18 / _17058));
                                    float _17060;
                                    _17060 = 0.0;
                                    float _10388;
                                    for (int _17059 = 0; _17059 < _10314; _17060 = _10388, _17059++)
                                    {
                                        float3 _10360 = _10267 + (((_17048 * ((_9368 * _2471[_17059].x) - (_9366 * _2471[_17059].y))) - (_17053 * ((_9366 * _2471[_17059].x) + (_9368 * _2471[_17059].y)))) * _10245);
                                        float3 _10532 = abs(_10360);
                                        float _10534 = _10532.x;
                                        float _10536 = _10532.y;
                                        bool _10537 = _10534 >= _10536;
                                        bool _10545;
                                        if (_10537)
                                        {
                                            _10545 = _10534 >= _10532.z;
                                        }
                                        else
                                        {
                                            _10545 = _10537;
                                        }
                                        float _17061;
                                        float _17066;
                                        float _17071;
                                        int _17076;
                                        if (_10545)
                                        {
                                            bool _10551 = _10360.x > 0.0;
                                            float _17062;
                                            if (_10551)
                                            {
                                                _17062 = -_10360.z;
                                            }
                                            else
                                            {
                                                _17062 = _10360.z;
                                            }
                                            _17076 = _10551 ? 0 : 1;
                                            _17071 = _10534;
                                            _17066 = -_10360.y;
                                            _17061 = _17062;
                                        }
                                        else
                                        {
                                            bool _10571 = _10536 >= _10534;
                                            bool _10579;
                                            if (_10571)
                                            {
                                                _10579 = _10536 >= _10532.z;
                                            }
                                            else
                                            {
                                                _10579 = _10571;
                                            }
                                            float _17063;
                                            float _17068;
                                            float _17073;
                                            int _17078;
                                            if (_10579)
                                            {
                                                bool _10585 = _10360.y > 0.0;
                                                float _17069;
                                                if (_10585)
                                                {
                                                    _17069 = _10360.z;
                                                }
                                                else
                                                {
                                                    _17069 = -_10360.z;
                                                }
                                                _17078 = _10585 ? 2 : 3;
                                                _17073 = _10536;
                                                _17068 = _17069;
                                                _17063 = _10360.x;
                                            }
                                            else
                                            {
                                                bool _10603 = _10360.z > 0.0;
                                                float _17065;
                                                if (_10603)
                                                {
                                                    _17065 = _10360.x;
                                                }
                                                else
                                                {
                                                    _17065 = -_10360.x;
                                                }
                                                _17078 = _10603 ? 4 : 5;
                                                _17073 = _10532.z;
                                                _17068 = -_10360.y;
                                                _17063 = _17065;
                                            }
                                            _17076 = _17078;
                                            _17071 = _17073;
                                            _17066 = _17068;
                                            _17061 = _17063;
                                        }
                                        float2 _10628 = (float2(_17061, _17066) / float2(2.0 * _17071)) + float2(0.5);
                                        _10628.y = 1.0 - _10628.y;
                                        float3 _10384 = float3(fast::clamp(_10223 + (_10628 * float2(0.03125)), _10288, _10294), _10273);
                                        float _17081;
                                        do
                                        {
                                            if (_17076 == 0)
                                            {
                                                _17081 = _2204.sample_compare(_2204Smplr, _10384.xy, _10273);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17076 == 1)
                                                {
                                                    _17081 = _2215.sample_compare(_2215Smplr, _10384.xy, _10273);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17076 == 2)
                                                    {
                                                        _17081 = _2226.sample_compare(_2226Smplr, _10384.xy, _10273);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17076 == 3)
                                                        {
                                                            _17081 = _2237.sample_compare(_2237Smplr, _10384.xy, _10273);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17076 == 4)
                                                            {
                                                                _17081 = _2248.sample_compare(_2248Smplr, _10384.xy, _10273);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17081 = _2255.sample_compare(_2255Smplr, _10384.xy, _10273);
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
                                        _10388 = _17060 + _17081;
                                    }
                                    _17098 = _17060 / float(_10314);
                                    break;
                                } while(false);
                                if (_17098 <= 0.0)
                                {
                                    _17193 = _16574;
                                    _17192 = _16571;
                                    break;
                                }
                                float _10703 = fast::max(0.0, _10068);
                                float3 _10708 = fast::normalize(_10053 + _3587);
                                float _10721 = fast::max(0.0, dot(_3587, _16556));
                                float _10723 = _16555.w + 2.0;
                                float _10724 = 2.0 / _10723;
                                float _10730 = 1.0 - _10724;
                                float _10783 = 1.0 - fast::clamp(fast::max(0.0, dot(_10708, _3587)), 0.0, 1.0);
                                float _10786 = _10783 * _10783;
                                _17193 = _16574 + ((_10153 * _17040) * _17098);
                                _17192 = _16571 + (((_10153 * _17098) * (_16141.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9480, fast::max(_9482, _9484)), 0.0, 1.0)) - _16141.xyz) * ((_10786 * _10786) * _10783)))) * ((((_10723 * 0.5) * powr(fast::max(0.0, dot(_10708, _16556)), _16555.w)) * (0.5 / fast::max((_10721 * sqrt(((_10703 * _10703) * _10730) + _10724)) + (_10703 * sqrt(((_10721 * _10721) * _10730) + _10724)), 9.9999997473787516355514526367188e-05))) * _10703));
                                break;
                            } while(false);
                        }
                        _16573 = _16574;
                        _16570 = _16571;
                    }
                    else
                    {
                        _16573 = float3(0.0);
                        _16570 = float3(0.0);
                    }
                    float3 _16569;
                    float3 _16572;
                    _16572 = _16573;
                    _16569 = _16570;
                    spvUnsafeArray<uint4, 4> _9704;
                    float3 _17940;
                    float3 _17941;
                    for (int _16560 = 0; _16560 < _2986._m0; _16572 = _17941, _16569 = _17940, _16560++)
                    {
                        _9704[0] = _2993._m0[0u];
                        _9704[1] = _2993._m0[1u];
                        _9704[2] = _2993._m0[2u];
                        _9704[3] = _2993._m0[3u];
                        if ((_9704[_16560 >> 7][(_16560 >> 5) & 3] & (1u << uint(_16560 & 31))) != 0u)
                        {
                            float3 _17012;
                            float3 _17013;
                            do
                            {
                                float3 _10852 = _2986._m1[_16560]._m0.xyz - _3582._m0;
                                float _10861 = fast::clamp(1.0 - (length(_10852) / _2986._m1[_16560]._m0.w), 0.0, 1.0);
                                if (_10861 <= 0.0)
                                {
                                    _17013 = _16572;
                                    _17012 = _16569;
                                    break;
                                }
                                float3 _10875 = fast::normalize(_339._m2 * float4(_10852, 0.0)).xyz;
                                float _10890 = dot(_10875, _16556);
                                float _16860;
                                if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                                {
                                    _16860 = abs(_10890);
                                }
                                else
                                {
                                    _16860 = fast::max(0.0, _10890);
                                }
                                if ((_10861 * _16860) <= 0.0)
                                {
                                    _17013 = _16572;
                                    _17012 = _16569;
                                    break;
                                }
                                float3 _10962 = (_2986._m1[_16560]._m1.xyz * _2986._m1[_16560]._m1.w) * _339._m13;
                                float3 _10975 = powr(fast::max(mix(float3(dot(_10962, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10962, float3(_339._m14)) * _10861, float3(0.0)), float3(2.2000000476837158203125));
                                float _16918;
                                do
                                {
                                    if (_2986._m1[_16560]._m2.x < 0.0)
                                    {
                                        _16918 = 1.0;
                                        break;
                                    }
                                    float2 _11038 = float2(int2(_2204.get_width(), _2204.get_height()));
                                    float2 _11045 = _2986._m1[_16560]._m2 / _11038;
                                    float3 _11055 = _3582._m0 - _2986._m1[_16560]._m0.xyz;
                                    float _11067 = ((_2986._m1[_16560]._m0.w * 3.0) * (length(_11055) / _2986._m1[_16560]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11089 = (_3582._m0 + ((_3582._m1 * _11067) * (1.0 - fast::max(dot(_3582._m1, fast::normalize(-_11055)), 0.0)))) - _2986._m1[_16560]._m0.xyz;
                                    float _11095 = length(_11089) / _2986._m1[_16560]._m0.w;
                                    float3 _11226 = abs(_11089);
                                    float _11228 = _11226.x;
                                    float _11230 = _11226.y;
                                    bool _11231 = _11228 >= _11230;
                                    bool _11239;
                                    if (_11231)
                                    {
                                        _11239 = _11228 >= _11226.z;
                                    }
                                    else
                                    {
                                        _11239 = _11231;
                                    }
                                    int _16863;
                                    if (_11239)
                                    {
                                        _16863 = (_11089.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11265 = _11230 >= _11228;
                                        bool _11273;
                                        if (_11265)
                                        {
                                            _11273 = _11230 >= _11226.z;
                                        }
                                        else
                                        {
                                            _11273 = _11265;
                                        }
                                        int _16865;
                                        if (_11273)
                                        {
                                            _16865 = (_11089.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16865 = (_11089.z > 0.0) ? 4 : 5;
                                        }
                                        _16863 = _16865;
                                    }
                                    float3 _16868;
                                    float3 _16873;
                                    if (_16863 == 0)
                                    {
                                        _16873 = float3(0.0, -1.0, 0.0);
                                        _16868 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16869;
                                        float3 _16874;
                                        if (_16863 == 1)
                                        {
                                            _16874 = float3(0.0, -1.0, 0.0);
                                            _16869 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16870;
                                            float3 _16875;
                                            if (_16863 == 2)
                                            {
                                                _16875 = float3(0.0, 0.0, 1.0);
                                                _16870 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11337 = _16863 == 3;
                                                float3 _16871;
                                                if (_11337)
                                                {
                                                    _16871 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16871 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16863 == 4));
                                                }
                                                _16875 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11337));
                                                _16870 = _16871;
                                            }
                                            _16874 = _16875;
                                            _16869 = _16870;
                                        }
                                        _16873 = _16874;
                                        _16868 = _16869;
                                    }
                                    float2 _11107 = float2(0.5) / _11038;
                                    float2 _11110 = _11045 + _11107;
                                    float2 _11116 = (_11045 + float2(0.03125)) - _11107;
                                    float _11123 = _10861 * fast::clamp(1.0 - (_3592 * 0.00048828125), 0.0, 1.0);
                                    int _16878;
                                    if (_11123 > 0.300000011920928955078125)
                                    {
                                        _16878 = 1;
                                    }
                                    else
                                    {
                                        _16878 = (_11123 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11136 = max(1, (_339._m18 / _16878));
                                    float _16880;
                                    _16880 = 0.0;
                                    float _11210;
                                    for (int _16879 = 0; _16879 < _11136; _16880 = _11210, _16879++)
                                    {
                                        float3 _11182 = _11089 + (((_16868 * ((_9368 * _2471[_16879].x) - (_9366 * _2471[_16879].y))) - (_16873 * ((_9366 * _2471[_16879].x) + (_9368 * _2471[_16879].y)))) * _11067);
                                        float3 _11354 = abs(_11182);
                                        float _11356 = _11354.x;
                                        float _11358 = _11354.y;
                                        bool _11359 = _11356 >= _11358;
                                        bool _11367;
                                        if (_11359)
                                        {
                                            _11367 = _11356 >= _11354.z;
                                        }
                                        else
                                        {
                                            _11367 = _11359;
                                        }
                                        float _16881;
                                        float _16886;
                                        float _16891;
                                        int _16896;
                                        if (_11367)
                                        {
                                            bool _11373 = _11182.x > 0.0;
                                            float _16882;
                                            if (_11373)
                                            {
                                                _16882 = -_11182.z;
                                            }
                                            else
                                            {
                                                _16882 = _11182.z;
                                            }
                                            _16896 = _11373 ? 0 : 1;
                                            _16891 = _11356;
                                            _16886 = -_11182.y;
                                            _16881 = _16882;
                                        }
                                        else
                                        {
                                            bool _11393 = _11358 >= _11356;
                                            bool _11401;
                                            if (_11393)
                                            {
                                                _11401 = _11358 >= _11354.z;
                                            }
                                            else
                                            {
                                                _11401 = _11393;
                                            }
                                            float _16883;
                                            float _16888;
                                            float _16893;
                                            int _16898;
                                            if (_11401)
                                            {
                                                bool _11407 = _11182.y > 0.0;
                                                float _16889;
                                                if (_11407)
                                                {
                                                    _16889 = _11182.z;
                                                }
                                                else
                                                {
                                                    _16889 = -_11182.z;
                                                }
                                                _16898 = _11407 ? 2 : 3;
                                                _16893 = _11358;
                                                _16888 = _16889;
                                                _16883 = _11182.x;
                                            }
                                            else
                                            {
                                                bool _11425 = _11182.z > 0.0;
                                                float _16885;
                                                if (_11425)
                                                {
                                                    _16885 = _11182.x;
                                                }
                                                else
                                                {
                                                    _16885 = -_11182.x;
                                                }
                                                _16898 = _11425 ? 4 : 5;
                                                _16893 = _11354.z;
                                                _16888 = -_11182.y;
                                                _16883 = _16885;
                                            }
                                            _16896 = _16898;
                                            _16891 = _16893;
                                            _16886 = _16888;
                                            _16881 = _16883;
                                        }
                                        float2 _11450 = (float2(_16881, _16886) / float2(2.0 * _16891)) + float2(0.5);
                                        _11450.y = 1.0 - _11450.y;
                                        float3 _11206 = float3(fast::clamp(_11045 + (_11450 * float2(0.03125)), _11110, _11116), _11095);
                                        float _16901;
                                        do
                                        {
                                            if (_16896 == 0)
                                            {
                                                _16901 = _2204.sample_compare(_2204Smplr, _11206.xy, _11095);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16896 == 1)
                                                {
                                                    _16901 = _2215.sample_compare(_2215Smplr, _11206.xy, _11095);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16896 == 2)
                                                    {
                                                        _16901 = _2226.sample_compare(_2226Smplr, _11206.xy, _11095);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16896 == 3)
                                                        {
                                                            _16901 = _2237.sample_compare(_2237Smplr, _11206.xy, _11095);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16896 == 4)
                                                            {
                                                                _16901 = _2248.sample_compare(_2248Smplr, _11206.xy, _11095);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16901 = _2255.sample_compare(_2255Smplr, _11206.xy, _11095);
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
                                        _11210 = _16880 + _16901;
                                    }
                                    _16918 = _16880 / float(_11136);
                                    break;
                                } while(false);
                                if (_16918 <= 0.0)
                                {
                                    _17013 = _16572;
                                    _17012 = _16569;
                                    break;
                                }
                                float _11525 = fast::max(0.0, _10890);
                                float3 _11530 = fast::normalize(_10875 + _3587);
                                float _11543 = fast::max(0.0, dot(_3587, _16556));
                                float _11545 = _16555.w + 2.0;
                                float _11546 = 2.0 / _11545;
                                float _11552 = 1.0 - _11546;
                                float _11605 = 1.0 - fast::clamp(fast::max(0.0, dot(_11530, _3587)), 0.0, 1.0);
                                float _11608 = _11605 * _11605;
                                _17013 = _16572 + ((_10975 * _16860) * _16918);
                                _17012 = _16569 + (((_10975 * _16918) * (_16141.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9480, fast::max(_9482, _9484)), 0.0, 1.0)) - _16141.xyz) * ((_11608 * _11608) * _11605)))) * ((((_11545 * 0.5) * powr(fast::max(0.0, dot(_11530, _16556)), _16555.w)) * (0.5 / fast::max((_11543 * sqrt(((_11525 * _11525) * _11552) + _11546)) + (_11525 * sqrt(((_11543 * _11543) * _11552) + _11546)), 9.9999997473787516355514526367188e-05))) * _11525));
                                break;
                            } while(false);
                            _17941 = _17013;
                            _17940 = _17012;
                        }
                        else
                        {
                            _17941 = _16572;
                            _17940 = _16569;
                        }
                    }
                    float3 _16623;
                    do
                    {
                        float4 _11724 = _1465.sample(_1465Smplr, _3582._m7);
                        float3 _11732 = ((_11724.xyz * 2.0) - float3(1.0)) * _339._m15;
                        float _11650 = length(_11732);
                        if (_11650 == 0.0)
                        {
                            _16623 = _16572;
                            break;
                        }
                        float _11676 = _11650 * ((dot(_3582._m3, fast::normalize(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz) * _11732)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11676 == 0.0)
                        {
                            _16623 = _16572;
                            break;
                        }
                        float3 _11692 = (_3582._m0 * 0.0500000007450580596923828125) + float3(float(_339._m11) * 0.0005000000237487256526947021484375);
                        float3 _11747 = floor(_11692);
                        float3 _11750 = _11692 - _11747;
                        float3 _11758 = (_11750 * _11750) * (float3(3.0) - (_11750 * 2.0));
                        float3 _11832 = fract(_11747 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11841 = _11832 + float3(dot(_11832, _11832.yxz + float3(19.1900005340576171875)));
                        float _11843 = _11841.x;
                        float _11845 = _11841.y;
                        float _11848 = _11841.z;
                        float3 _11875 = fract((_11747 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11884 = _11875 + float3(dot(_11875, _11875.yxz + float3(19.1900005340576171875)));
                        float _11886 = _11884.x;
                        float _11888 = _11884.y;
                        float _11891 = _11884.z;
                        float _11772 = _11758.x;
                        float3 _11918 = fract((_11747 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11927 = _11918 + float3(dot(_11918, _11918.yxz + float3(19.1900005340576171875)));
                        float _11929 = _11927.x;
                        float _11931 = _11927.y;
                        float _11934 = _11927.z;
                        float3 _11961 = fract((_11747 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11970 = _11961 + float3(dot(_11961, _11961.yxz + float3(19.1900005340576171875)));
                        float _11972 = _11970.x;
                        float _11974 = _11970.y;
                        float _11977 = _11970.z;
                        float _11790 = _11758.z;
                        float3 _12004 = fract((_11747 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12013 = _12004 + float3(dot(_12004, _12004.yxz + float3(19.1900005340576171875)));
                        float _12015 = _12013.x;
                        float _12017 = _12013.y;
                        float _12020 = _12013.z;
                        float3 _12047 = fract((_11747 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12056 = _12047 + float3(dot(_12047, _12047.yxz + float3(19.1900005340576171875)));
                        float _12058 = _12056.x;
                        float _12060 = _12056.y;
                        float _12063 = _12056.z;
                        float3 _12090 = fract((_11747 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12099 = _12090 + float3(dot(_12090, _12090.yxz + float3(19.1900005340576171875)));
                        float _12101 = _12099.x;
                        float _12103 = _12099.y;
                        float _12106 = _12099.z;
                        float3 _12133 = fract((_11747 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12142 = _12133 + float3(dot(_12133, _12133.yxz + float3(19.1900005340576171875)));
                        float _12144 = _12142.x;
                        float _12146 = _12142.y;
                        float _12149 = _12142.z;
                        float _11827 = mix(mix(mix(dot(_11750, float3(-1.0) + (fract(float3((_11843 + _11845) * _11848, (_11843 + _11848) * _11845, (_11845 + _11848) * _11843)) * 2.0)), dot(_11750 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11886 + _11888) * _11891, (_11886 + _11891) * _11888, (_11888 + _11891) * _11886)) * 2.0)), _11772), mix(dot(_11750 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11929 + _11931) * _11934, (_11929 + _11934) * _11931, (_11931 + _11934) * _11929)) * 2.0)), dot(_11750 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11972 + _11974) * _11977, (_11972 + _11977) * _11974, (_11974 + _11977) * _11972)) * 2.0)), _11772), _11790), mix(mix(dot(_11750 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12015 + _12017) * _12020, (_12015 + _12020) * _12017, (_12017 + _12020) * _12015)) * 2.0)), dot(_11750 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12058 + _12060) * _12063, (_12058 + _12063) * _12060, (_12060 + _12063) * _12058)) * 2.0)), _11772), mix(dot(_11750 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12101 + _12103) * _12106, (_12101 + _12106) * _12103, (_12103 + _12106) * _12101)) * 2.0)), dot(_11750 - float3(1.0), float3(-1.0) + (fract(float3((_12144 + _12146) * _12149, (_12144 + _12149) * _12146, (_12146 + _12149) * _12144)) * 2.0)), _11772), _11790), _11758.y);
                        _16623 = _16572 + fast::max(float3(0.0), ((_9860 + _16572) * _11676) * fast::clamp(powr(1.019999980926513671875 - abs(_11827), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12194 = (_1062._m7 & 112) != int(0u);
                    bool _12198 = (_1062._m7 & 8) != int(0u);
                    bool _12201 = _1062._m13 != 0;
                    float3 _16625;
                    float3 _16626;
                    _16626 = _16623;
                    _16625 = _16569;
                    float3 _17954;
                    float3 _17955;
                    float _18100;
                    float _16773;
                    for (int _16624 = 0; _16624 < _339._m27; _16773 = _18100, _16626 = _17955, _16625 = _17954, _16624++)
                    {
                        float3 _12221 = fast::normalize(_339._m2 * float4(_339._m29[_16624]._m0.xyz, 0.0)).xyz;
                        float _12225 = dot(_12221, _16556);
                        float _16741;
                        if ((_12194 || _12198) || _12201)
                        {
                            _16741 = abs(_12225);
                        }
                        else
                        {
                            _16741 = fast::max(0.0, _12225);
                        }
                        if (_16741 <= 0.0)
                        {
                            _18100 = _16773;
                            _17955 = _16626;
                            _17954 = _16625;
                            continue;
                        }
                        float _16789;
                        if (_339._m29[_16624]._m5 > 0.0)
                        {
                            float _12340 = mix(1.0, _1659.sample(_1659Smplr, (((_3582._m0.xy + (_339._m41.xy * (_339._m41.z - _3582._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_16624]._m5 * fast::clamp(1.0 - ((_3582._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                            if (_12340 <= 0.0)
                            {
                                _18100 = _16773;
                                _17955 = _16626;
                                _17954 = _16625;
                                continue;
                            }
                            _16789 = _12340;
                        }
                        else
                        {
                            _16789 = 1.0;
                        }
                        float _16768;
                        do
                        {
                            if (_339._m29[_16624]._m3 == 0)
                            {
                                _16768 = 1.0;
                                break;
                            }
                            float2 _12392 = float2(1.0) / float2(int3(_1774.get_width(), _1774.get_height(), _1774.get_array_size()).xy);
                            bool _16760;
                            float _16769;
                            int _16744 = 0;
                            for (;;)
                            {
                                if (_16744 < _339._m29[_16624]._m3)
                                {
                                    int _12475 = _16744 / 4;
                                    int _12477 = spvSMod(_16744, 4);
                                    float4 _12493 = _339._m29[_16624]._m7[_16744] * float4(_3582._m0 + (_9806 * _339._m29[_16624]._m2[_12475][_12477]), 1.0);
                                    float _12496 = _12493.x * 0.5;
                                    float _12497 = _12496 + 0.5;
                                    float _12500 = _12493.y * 0.5;
                                    float _12501 = 0.5 - _12500;
                                    float _12503 = _12493.z;
                                    float3 _12504 = float3(_12497, _12501, _12503);
                                    float _12520 = _12392.x * 2.0;
                                    float _12521 = fast::min(fast::min(_12497, _12501), fast::min(0.5 - _12496, _12500 + 0.5)) - _12520;
                                    if ((isunordered(_12521, 0.0) || _12521 < 0.0))
                                    {
                                        _16744++;
                                        continue;
                                    }
                                    float _12569 = float(_339._m29[_16624]._m4 + _16744);
                                    int _16745;
                                    float _16746;
                                    _16746 = 0.0;
                                    _16745 = -1;
                                    float _16767;
                                    for (; _16745 <= 1; _16746 = _16767, _16745++)
                                    {
                                        _16767 = _16746;
                                        for (int _16765 = -1; _16765 <= 1; )
                                        {
                                            float4 _12596 = float4(_12504.xy + (float2(float(_16745), float(_16765)) * _12392), _12569, _12503);
                                            _16767 += _1774.sample_compare(_1774Smplr, _12596.xy, uint(rint(_12596.z)), _12503);
                                            _16765++;
                                            continue;
                                        }
                                    }
                                    float _12610 = _16746 * 0.111111111938953399658203125;
                                    int _12541 = _16744 + 1;
                                    bool _12547 = _339._m29[_16624]._m6 > 0.0;
                                    float _16747;
                                    if ((_12541 == _339._m29[_16624]._m3) && _12547)
                                    {
                                        _16747 = mix(1.0, _12610, fast::clamp(_12521 / _339._m29[_16624]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16747 = _12610;
                                    }
                                    float _12417 = _12521 * 10.0;
                                    bool _12419 = _12417 < 1.0;
                                    bool _12426;
                                    if (_12419)
                                    {
                                        _12426 = _12541 < _339._m29[_16624]._m3;
                                    }
                                    else
                                    {
                                        _12426 = _12419;
                                    }
                                    float _16757;
                                    if (_12426)
                                    {
                                        float4 _12635 = _339._m29[_16624]._m7[_12541] * float4(_3582._m0 + (_9806 * _339._m29[_16624]._m2[_12541 / 4][spvSMod(_12541, 4)]), 1.0);
                                        float _12638 = _12635.x * 0.5;
                                        float _12639 = _12638 + 0.5;
                                        float _12642 = _12635.y * 0.5;
                                        float _12643 = 0.5 - _12642;
                                        float _12645 = _12635.z;
                                        float3 _12646 = float3(_12639, _12643, _12645);
                                        float _12663 = fast::min(fast::min(_12639, _12643), fast::min(0.5 - _12638, _12642 + 0.5)) - _12520;
                                        float _16758;
                                        if (_12663 >= 0.0)
                                        {
                                            float _12711 = float(_339._m29[_16624]._m4 + _12541);
                                            int _16752;
                                            float _16753;
                                            _16753 = 0.0;
                                            _16752 = -1;
                                            float _16764;
                                            for (; _16752 <= 1; _16753 = _16764, _16752++)
                                            {
                                                _16764 = _16753;
                                                for (int _16762 = -1; _16762 <= 1; )
                                                {
                                                    float4 _12738 = float4(_12646.xy + (float2(float(_16752), float(_16762)) * _12392), _12711, _12645);
                                                    _16764 += _1774.sample_compare(_1774Smplr, _12738.xy, uint(rint(_12738.z)), _12645);
                                                    _16762++;
                                                    continue;
                                                }
                                            }
                                            float _12752 = _16753 * 0.111111111938953399658203125;
                                            float _16754;
                                            if (((_16744 + 2) == _339._m29[_16624]._m3) && _12547)
                                            {
                                                _16754 = mix(1.0, _12752, fast::clamp(_12663 / _339._m29[_16624]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16754 = _12752;
                                            }
                                            _16758 = mix(_16754, _16747, _12417);
                                        }
                                        else
                                        {
                                            float _16759;
                                            if (_12547)
                                            {
                                                _16759 = mix(1.0, _16747, _12417);
                                            }
                                            else
                                            {
                                                _16759 = _16747;
                                            }
                                            _16758 = _16759;
                                        }
                                        _16757 = _16758;
                                    }
                                    else
                                    {
                                        _16757 = _16747;
                                    }
                                    _16769 = _16757;
                                    _16760 = true;
                                    break;
                                }
                                else
                                {
                                    _16769 = _16773;
                                    _16760 = false;
                                    break;
                                }
                            }
                            if (_16760)
                            {
                                _16768 = _16769;
                                break;
                            }
                            _16768 = 1.0;
                            break;
                        } while(false);
                        float _12267 = _16789 * _16768;
                        if (_12267 <= 0.0)
                        {
                            _18100 = _16768;
                            _17955 = _16626;
                            _17954 = _16625;
                            continue;
                        }
                        float3 _12772 = (_339._m29[_16624]._m1.xyz * _339._m29[_16624]._m1.w) * _339._m13;
                        float3 _12785 = powr(fast::max(mix(float3(dot(_12772, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12772, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12804 = fast::max(0.0, _12225);
                        float3 _12809 = fast::normalize(_12221 + _3587);
                        float _12822 = fast::max(0.0, dot(_3587, _16556));
                        float _12824 = _16555.w + 2.0;
                        float _12825 = 2.0 / _12824;
                        float _12831 = 1.0 - _12825;
                        float _12884 = 1.0 - fast::clamp(fast::max(0.0, dot(_12809, _3587)), 0.0, 1.0);
                        float _12887 = _12884 * _12884;
                        _18100 = _16768;
                        _17955 = _16626 + ((_12785 * _16741) * _12267);
                        _17954 = _16625 + (((_12785 * _12267) * (_16141.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9480, fast::max(_9482, _9484)), 0.0, 1.0)) - _16141.xyz) * ((_12887 * _12887) * _12884)))) * ((((_12824 * 0.5) * powr(fast::max(0.0, dot(_12809, _16556)), _16555.w)) * (0.5 / fast::max((_12822 * sqrt(((_12804 * _12804) * _12831) + _12825)) + (_12804 * sqrt(((_12822 * _12822) * _12831) + _12825)), 9.9999997473787516355514526367188e-05))) * _12804));
                    }
                    _16633 = _16625;
                    _16628 = _16626;
                    _16627 = _9860;
                }
                else
                {
                    _16633 = float3(0.0);
                    _16628 = float3(0.0);
                    _16627 = float3(0.0);
                }
                float3 _16642;
                float3 _16643;
                float3 _16644;
                if (_9354 > 0.0)
                {
                    float3 _9392 = float3(_9354);
                    bool _12935;
                    if (_3602)
                    {
                        _12935 = (_1062._m7 & 120) == 0;
                    }
                    else
                    {
                        _12935 = _3602;
                    }
                    float3 _12938 = fast::normalize(_3582._m1);
                    float3 _16630;
                    _16630 = float3(0.0);
                    float3 _17956;
                    for (int _16629 = 0; _16629 < _339._m27; _16630 = _17956, _16629++)
                    {
                        float _12951 = dot(_339._m29[_16629]._m0.xyz, _12938);
                        float _16719;
                        if (_12935)
                        {
                            _16719 = fast::max(0.0, _12951);
                        }
                        else
                        {
                            _16719 = abs(_12951);
                        }
                        if (_16719 <= 0.0)
                        {
                            _17956 = _16630;
                            continue;
                        }
                        float _16721;
                        if (_339._m29[_16629]._m5 > 0.0)
                        {
                            _16721 = mix(1.0, _1659.sample(_1659Smplr, (((_3582._m0.xy + (_339._m41.xy * (_339._m41.z - _3582._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_16629]._m5 * fast::clamp(1.0 - ((_3582._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16721 = 1.0;
                        }
                        float _16734;
                        if (_16721 > 0.0)
                        {
                            float _16724;
                            do
                            {
                                int _13067 = _339._m29[_16629]._m3 - 1;
                                if (_13067 < 0)
                                {
                                    _16724 = 1.0;
                                    break;
                                }
                                float4 _13148 = _339._m29[_16629]._m7[_13067] * float4(_3582._m0 + (_12938 * _339._m29[_16629]._m2[_13067 / 4][spvSMod(_13067, 4)]), 1.0);
                                float _13151 = _13148.x * 0.5;
                                float _13152 = _13151 + 0.5;
                                float _13155 = _13148.y * 0.5;
                                float _13156 = 0.5 - _13155;
                                float _13158 = _13148.z;
                                float _13176 = fast::min(fast::min(_13152, _13156), fast::min(0.5 - _13151, _13155 + 0.5)) - ((float2(1.0) / float2(int3(_1774.get_width(), _1774.get_height(), _1774.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13176, 0.0) || _13176 < 0.0))
                                {
                                    _16724 = 1.0;
                                    break;
                                }
                                float4 _13103 = float4(_13152, _13156, float(_339._m29[_16629]._m4 + _13067), _13158);
                                float _13105 = _1774.sample_compare(_1774Smplr, _13103.xy, uint(rint(_13103.z)), _13158);
                                float _16723;
                                if (_339._m29[_16629]._m6 > 0.0)
                                {
                                    _16723 = mix(1.0, _13105, fast::clamp(_13176 / _339._m29[_16629]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16723 = _13105;
                                }
                                _16724 = _16723;
                                break;
                            } while(false);
                            _16734 = _16721 * _16724;
                        }
                        else
                        {
                            _16734 = _16721;
                        }
                        float3 _13198 = (_339._m29[_16629]._m1.xyz * _339._m29[_16629]._m1.w) * _339._m13;
                        _17956 = _16630 + ((powr(fast::max(mix(float3(dot(_13198, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13198, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16719) * _16734);
                    }
                    _16644 = mix(_16627, _3582._m9, _9392);
                    _16643 = mix(_16628, _3582._m10 + _16630, _9392);
                    _16642 = _16633 * (1.0 - _9354);
                }
                else
                {
                    _16644 = _16627;
                    _16643 = _16628;
                    _16642 = _16633;
                }
                float4 _3893 = out.m_3576;
                float3 _13232 = powr(fast::max((powr(fast::max(_3893.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16644 * (1.0 - (in.m_3521 * _339._m16))) + _16643, float3(_1062._m18))) + (_16642 * _1062._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3576.x = _13232.x;
                out.m_3576.y = _13232.y;
                out.m_3576.z = _13232.z;
            }
            if ((_1062._m13 & 262144) == 262144)
            {
                float4 _3919 = out.m_3576;
                float3 _3921 = _3919.xyz + (_16435.xyz * _1062._m19);
                out.m_3576.x = _3921.x;
                out.m_3576.y = _3921.y;
                out.m_3576.z = _3921.z;
            }
            float4 _3929 = out.m_3576;
            float4 _16717;
            do
            {
                float _13365 = _339._m6.w * _339._m34;
                float3 _13439 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz)) * _339._m2[3].xyz;
                float3 _13440 = -_13439;
                float _13392 = _13440.z;
                float _13396 = fast::min(_13392, _3582._m0.z);
                float _13400 = fast::max(_13392, _3582._m0.z);
                float _13403 = _13400 - _13396;
                float _16694;
                if (_13403 > 1.0)
                {
                    _16694 = ((fast::min(_13400, _339._m35) - fast::min(_13396, _339._m35)) + (_339._m37 * (exp((-fast::max(fast::max(_13396, _339._m35) - _339._m35, 0.0)) / _339._m37) - exp((-fast::max(fast::max(_13400, _339._m35) - _339._m35, 0.0)) / _339._m37)))) / _13403;
                }
                else
                {
                    _16694 = exp((-fast::max((0.5 * (_13396 + _13400)) - _339._m35, 0.0)) / _339._m37);
                }
                float _13379 = _13365 * smoothstep(_339._m7.x, fast::max(_339._m7.y, _339._m7.x + 1.0), _3592 * mix(_16694, 1.0, _339._m36));
                float _16699;
                do
                {
                    if (_339._m6.w <= 0.0)
                    {
                        _16699 = 0.0;
                        break;
                    }
                    float _16695;
                    do
                    {
                        if (_339._m28.y <= 0.0)
                        {
                            _16695 = 0.0;
                            break;
                        }
                        _16695 = smoothstep(_339._m28.x, fast::max(_339._m28.y, _339._m28.x + 1.0), distance(_13440, _3582._m0));
                        break;
                    } while(false);
                    float _16698;
                    do
                    {
                        if (_339._m7.w <= 0.0)
                        {
                            _16698 = 0.0;
                            break;
                        }
                        float _16697;
                        _16697 = 0.0;
                        for (int _16696 = 0; _16696 < 16; )
                        {
                            float2 _13607 = mix(_13440.xy, _3582._m0.xy, float2((float(_16696) + 0.5) * 0.0625));
                            float2 _13618 = fast::min(_13607 - _339._m8.xy, _339._m8.zw - _13607);
                            _16697 += (1.0 - smoothstep(0.0, _339._m7.w, fast::min(_13618.x, _13618.y)));
                            _16696++;
                            continue;
                        }
                        _16698 = 1.0 - exp(-(((_16697 * 0.375) * distance(_13440.xy, _3582._m0.xy)) / _339._m7.w));
                        break;
                    } while(false);
                    _16699 = _339._m6.w * fast::max(_16695, _16698);
                    break;
                } while(false);
                float _16706;
                if ((_1062._m13 & 16777216) == 16777216)
                {
                    _16706 = 1.0 - smoothstep(_1062._m23, _1062._m24, _3592);
                }
                else
                {
                    _16706 = 1.0;
                }
                if ((_1062._m13 & 67108864) == 67108864)
                {
                    float3 _13274 = mix(_3929.xyz, _339._m6.xyz, float3(_13379));
                    float4 _16386;
                    _16386.x = _13274.x;
                    _16386.y = _13274.y;
                    _16386.z = _13274.z;
                    float3 _13658 = fast::normalize(_3582._m0 + _13439);
                    float4 _13692 = _932.sample(_932Smplr, float3(-_13658.x, _13658.yz));
                    float _13715 = fast::max(dot(_13658, _339._m31.xyz), 0.0);
                    float _13719 = 1.0 - abs(_13658.z);
                    float _16712;
                    do
                    {
                        if (_339._m7.z <= 0.0)
                        {
                            _16712 = 0.0;
                            break;
                        }
                        float3 _13774 = fast::normalize(_13658);
                        float _13776 = _13774.z;
                        float _16711;
                        if (_13776 > 0.0)
                        {
                            _16711 = fast::clamp((fast::max(_339._m35 - _13392, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_13392, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_13776 * _339._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16711 = 1.0;
                        }
                        _16712 = (_13365 * (1.0 - smoothstep(0.0, _339._m7.z, _13776))) * mix(_16711, 1.0, _339._m36);
                        break;
                    } while(false);
                    _16717 = float4(mix(_16386.xyz, mix((_13692.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_13715 * _13715) * _13715) * _13715) * _13719) * _13719) + (0.5 * powr(_13715, 64.0)))), _339._m6.xyz, float3(fast::max(_16712, _339._m6.w * _339._m30.w))), float3(_16699)), _3929.w * _16706);
                    break;
                }
                float4 _16718;
                if (_1062._m25 < 0.0)
                {
                    if (_16706 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13315 = mix(_3929.xyz, _339._m6.xyz, float3(_13379));
                    float4 _16408 = _3929;
                    _16408.x = _13315.x;
                    _16408.y = _13315.y;
                    _16408.z = _13315.z;
                    float3 _13859 = fast::normalize(_3582._m0 + _13439);
                    float4 _13893 = _932.sample(_932Smplr, float3(-_13859.x, _13859.yz));
                    float _13916 = fast::max(dot(_13859, _339._m31.xyz), 0.0);
                    float _13920 = 1.0 - abs(_13859.z);
                    float _16708;
                    do
                    {
                        if (_339._m7.z <= 0.0)
                        {
                            _16708 = 0.0;
                            break;
                        }
                        float3 _13975 = fast::normalize(_13859);
                        float _13977 = _13975.z;
                        float _16707;
                        if (_13977 > 0.0)
                        {
                            _16707 = fast::clamp((fast::max(_339._m35 - _13392, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_13392, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_13977 * _339._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16707 = 1.0;
                        }
                        _16708 = (_13365 * (1.0 - smoothstep(0.0, _339._m7.z, _13977))) * mix(_16707, 1.0, _339._m36);
                        break;
                    } while(false);
                    float3 _13328 = mix(_16408.xyz, mix((_13893.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_13916 * _13916) * _13916) * _13916) * _13920) * _13920) + (0.5 * powr(_13916, 64.0)))), _339._m6.xyz, float3(fast::max(_16708, _339._m6.w * _339._m30.w))), float3(_16699));
                    float4 _16421 = _16408;
                    _16421.x = _13328.x;
                    _16421.y = _13328.y;
                    _16421.z = _13328.z;
                    _16718 = _16421;
                }
                else
                {
                    _16718 = mix(float4(_1062._m25, _1062._m25, _1062._m25, _1062._m26), _3929, float4(((1.0 - _13379) * (1.0 - _16699)) * _16706));
                }
                _16717 = _16718;
                break;
            } while(false);
            out.m_3576 = _16717;
        }
        if (_339._m26 == 1)
        {
            float3 _17439;
            do
            {
                int3 _14104 = clamp(int3(floor(((_3582._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                int _14131 = (((((_14104.z * int(_339._m5._m3.y)) + _14104.y) * int(_339._m5._m3.x)) + _14104.x) * 2) + 1;
                if (_1391._m0[_14131] < 3)
                {
                    _17439 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1391._m0[_14131] < 6)
                    {
                        _17439 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_14131] < 9)
                        {
                            _17439 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17439 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3576.x = _17439.x;
            out.m_3576.y = _17439.y;
            out.m_3576.z = _17439.z;
        }
        break;
    } while(false);
    return out;
}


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

struct _259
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

struct _327
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _332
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

struct _334
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _327 _m5;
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
    _332 _m29[2];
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

struct _1037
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
    float4 _m33[3];
};

struct _1382
{
    int _m0[1];
};

struct _1399
{
    int _m0[1];
};

struct _2843
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2845
{
    int _m0;
    _2843 _m1[1];
};

struct _2875
{
    int _m0;
    _2843 _m1[1];
};

struct _2882
{
    uint4 _m0[4];
    float _m1;
};

constant float _15681 = {};
constant float3 _15690 = {};
constant float4 _15715 = {};
constant float4 _17599 = {};

constant spvUnsafeArray<float2, 16> _2462 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3476 [[color(0)]];
    float m_3435 [[color(1)]];
};

struct main0_in
{
    float3 m_3482_m0 [[user(locn0)]];
    float3 m_3482_m1 [[user(locn1)]];
    float3 m_3482_m2 [[user(locn2)]];
    float3 m_3482_m3 [[user(locn3)]];
    float3 m_3482_m4 [[user(locn4)]];
    float3 m_3482_m5 [[user(locn5)]];
    float2 m_3482_m6 [[user(locn6)]];
    float3 m_3482_m7 [[user(locn7)]];
    float4 m_3482_m8 [[user(locn8)]];
    float3 m_3482_m9 [[user(locn9)]];
    float3 m_3482_m10 [[user(locn10)]];
    float m_3482_m11 [[user(locn11)]];
    float m_3440 [[user(locn12), flat]];
    float m_3424 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _334& _336 [[buffer(0)]], constant _2882& _2884 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _2845& _2847 [[buffer(3)]], const device _2875& _2877 [[buffer(4)]], const device _1382& _1384 [[buffer(5)]], const device _1399& _1401 [[buffer(6)]], texture2d_array<float> _1014 [[texture(0)]], depth2d<float> _2195 [[texture(1)]], depth2d<float> _2206 [[texture(2)]], depth2d<float> _2217 [[texture(3)]], depth2d<float> _2228 [[texture(4)]], depth2d<float> _2239 [[texture(5)]], depth2d<float> _2246 [[texture(6)]], texture3d<float> _1458 [[texture(7)]], texture3d<float> _1473 [[texture(8)]], texturecube<float> _909 [[texture(9)]], texture2d<float> _1176 [[texture(10)]], texture2d<float> _1180 [[texture(11)]], depth2d_array<float> _1765 [[texture(12)]], texture2d<float> _1650 [[texture(13)]], sampler _1014Smplr [[sampler(0)]], sampler _2195Smplr [[sampler(1)]], sampler _2206Smplr [[sampler(2)]], sampler _2217Smplr [[sampler(3)]], sampler _2228Smplr [[sampler(4)]], sampler _2239Smplr [[sampler(5)]], sampler _2246Smplr [[sampler(6)]], sampler _1458Smplr [[sampler(7)]], sampler _1473Smplr [[sampler(8)]], sampler _909Smplr [[sampler(9)]], sampler _1176Smplr [[sampler(10)]], sampler _1180Smplr [[sampler(11)]], sampler _1765Smplr [[sampler(12)]], sampler _1650Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3482 = {};
    _3482._m0 = in.m_3482_m0;
    _3482._m1 = in.m_3482_m1;
    _3482._m2 = in.m_3482_m2;
    _3482._m3 = in.m_3482_m3;
    _3482._m4 = in.m_3482_m4;
    _3482._m5 = in.m_3482_m5;
    _3482._m6 = in.m_3482_m6;
    _3482._m7 = in.m_3482_m7;
    _3482._m8 = in.m_3482_m8;
    _3482._m9 = in.m_3482_m9;
    _3482._m10 = in.m_3482_m10;
    _3482._m11 = in.m_3482_m11;
    do
    {
        out.m_3435 = gl_FragCoord.z;
        bool _3442 = in.m_3440 > 0.0;
        bool _3451;
        if (_3442)
        {
            _3451 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3440;
        }
        else
        {
            _3451 = _3442;
        }
        if (_3451)
        {
            discard_fragment();
        }
        bool _3456 = in.m_3440 < 0.0;
        bool _3466;
        if (_3456)
        {
            _3466 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3440);
        }
        else
        {
            _3466 = _3456;
        }
        if (_3466)
        {
            discard_fragment();
        }
        if (_336._m25 != 0)
        {
            out.m_3476 = float4(1.0);
            break;
        }
        float3 _3487 = fast::normalize(-_3482._m2);
        float _3492 = length(_3482._m2);
        bool _3502 = _1039._m14 == 0;
        if (_3502)
        {
            float3 _3943 = float3(_3482._m6, 0.0);
            float4 _3944 = _1014.sample(_1014Smplr, _3943.xy, uint(rint(_3943.z)));
            float4 _16458;
            do
            {
                if (int3(_1014.get_width(), _1014.get_height(), _1014.get_array_size()).z < 4)
                {
                    _16458 = float4(0.0);
                    break;
                }
                float3 _3961 = float3(_3482._m6, 3.0);
                _16458 = _1014.sample(_1014Smplr, _3961.xy, uint(rint(_3961.z)));
                break;
            } while(false);
            float3 _3522 = _3944.xyz * (1.0 - _16458.w);
            _3944.x = _3522.x;
            _3944.y = _3522.y;
            _3944.z = _3522.z;
            float3 _3541 = _3944.xyz + ((_1039._m33[0] * _16458.x).xyz * _16458.w);
            float4 _15050 = _3944;
            _15050.x = _3541.x;
            _15050.y = _3541.y;
            _15050.z = _3541.z;
            float3 _3560 = _15050.xyz + ((_1039._m33[1] * _16458.y).xyz * _16458.w);
            float4 _15058 = _15050;
            _15058.x = _3560.x;
            _15058.y = _3560.y;
            _15058.z = _3560.z;
            float3 _3579 = _15058.xyz + ((_1039._m33[2] * _16458.z).xyz * _16458.w);
            float4 _15066 = _15058;
            _15066.x = _3579.x;
            _15066.y = _3579.y;
            _15066.z = _3579.z;
            float4 _16462;
            if (_336._m26 == 2)
            {
                float3 _16460;
                do
                {
                    int3 _4024 = clamp(int3(floor(((_3482._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4051 = (((((_4024.z * int(_336._m5._m3.y)) + _4024.y) * int(_336._m5._m3.x)) + _4024.x) * 2) + 1;
                    if (_1384._m0[_4051] < 3)
                    {
                        _16460 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1384._m0[_4051] < 6)
                        {
                            _16460 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1384._m0[_4051] < 9)
                            {
                                _16460 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16460 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3973 = _16460 * (0.5 + dot(_15066.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15075 = _15066;
                _15075.x = _3973.x;
                _15075.y = _3973.y;
                _15075.z = _3973.z;
                _16462 = _15075;
            }
            else
            {
                _16462 = _15066;
            }
            out.m_3476 = _16462 * _3482._m8;
            float _4088 = fast::clamp((_3492 - _336._m17) * 0.0078125, 0.0, 1.0);
            float3 _16585;
            float3 _16586;
            float3 _16591;
            float4 _16606;
            float3 _16610;
            if (_4088 < 1.0)
            {
                float4 _16513;
                float3 _16514;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _16514 = fast::normalize(_3482._m3);
                    _16513 = float4(_16462.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _4220 = float3(_3482._m6, 1.0);
                    float3 _4231 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _4256 = float3(_3482._m6, 2.0);
                    float4 _4257 = _1014.sample(_1014Smplr, _4256.xy, uint(rint(_4256.z)));
                    float3 _4262 = _4257.xyz * _1039._m10;
                    float4 _15081;
                    _15081.x = _4262.x;
                    _15081.y = _4262.y;
                    _15081.z = _4262.z;
                    float2 _4289;
                    _4289.x = _1014.calculate_clamped_lod(_1014Smplr, _3482._m6);
                    _4289.y = _1014.calculate_unclamped_lod(_1014Smplr, _3482._m6);
                    float _4311 = powr(1.0 + (_1039._m11 * _4257.w), 4.0);
                    _16514 = fast::normalize(float3x3(_3482._m4, _3482._m5, _3482._m3) * (((_1014.sample(_1014Smplr, _4220.xy, uint(rint(_4220.z))).xyz * 2.0) - float3(1.0)) * _4231));
                    _16513 = float4(_15081.xyz * powr((_4311 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4311 * fast::min(1.0 / (1.0 + (_4311 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4220.xy, uint(rint(_4220.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4231), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4311 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4220.xy, uint(rint(_4220.z)), level(fast::max(1.0, _4289.x))).xyz * 2.0) - float3(1.0)) * _4231), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4382 = powr(fast::max(_16513.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15096 = _16513;
                _15096.x = _4382.x;
                _15096.y = _4382.y;
                _15096.z = _4382.z;
                float _4390 = fract(sin(dot(_3482._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4100 = sin(_4390);
                float _4102 = cos(_4390);
                float3 _4505 = fast::normalize(_3482._m1);
                float _4526 = 0.5 * _4505.z;
                float4 _4564 = _1473.sample(_1473Smplr, _3482._m7);
                float4 _4571 = _1473.sample(_1473Smplr, _3482._m7);
                float _4536 = fast::max(0.25, _4564.y) * (1.0 - (_4571.x * _336._m16));
                float3 _16516;
                _16516 = float3(0.0);
                for (int _16515 = 0; _16515 < _336._m27; )
                {
                    float3 _4624 = (_336._m29[_16515]._m1.xyz * _336._m29[_16515]._m1.w) * _336._m13;
                    _16516 += (powr(fast::max(mix(float3(dot(_4624, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4624, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16515]._m0.z, 0.0));
                    _16515++;
                    continue;
                }
                float3 _4559 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _4505, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _4536, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4526)) + (((_16516 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4536), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4526));
                float3 _16528;
                float3 _16531;
                if (_336._m23 == 0)
                {
                    int3 _4665 = clamp(int3(floor(((_3482._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4686 = ((((_4665.z * int(_336._m5._m3.y)) + _4665.y) * int(_336._m5._m3.x)) + _4665.x) * 2;
                    int _4692 = _4686 + 1;
                    float3 _16529;
                    float3 _16532;
                    _16532 = float3(0.0);
                    _16529 = float3(0.0);
                    float3 _17138;
                    float3 _17139;
                    for (int _16517 = 0; _16517 < _1384._m0[_4692]; _16532 = _17139, _16529 = _17138, _16517++)
                    {
                        int _4435 = _1384._m0[_4686] + _16517;
                        do
                        {
                            float3 _4729 = _2847._m1[_1401._m0[_4435]]._m0.xyz - _3482._m0;
                            float _4738 = fast::clamp(1.0 - (length(_4729) / _2847._m1[_1401._m0[_4435]]._m0.w), 0.0, 1.0);
                            if (_4738 <= 0.0)
                            {
                                _17139 = _16532;
                                _17138 = _16529;
                                break;
                            }
                            float3 _4752 = fast::normalize(_336._m2 * float4(_4729, 0.0)).xyz;
                            float _4767 = dot(_4752, _16514);
                            float _16986;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16986 = abs(_4767);
                            }
                            else
                            {
                                _16986 = fast::max(0.0, _4767);
                            }
                            if ((_4738 * _16986) <= 0.0)
                            {
                                _17139 = _16532;
                                _17138 = _16529;
                                break;
                            }
                            float3 _4839 = (_2847._m1[_1401._m0[_4435]]._m1.xyz * _2847._m1[_1401._m0[_4435]]._m1.w) * _336._m13;
                            float3 _4852 = powr(fast::max(mix(float3(dot(_4839, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4839, float3(_336._m14)) * _4738, float3(0.0)), float3(2.2000000476837158203125));
                            float _17044;
                            do
                            {
                                if (_2847._m1[_1401._m0[_4435]]._m2.x < 0.0)
                                {
                                    _17044 = 1.0;
                                    break;
                                }
                                float2 _4915 = float2(int2(_2195.get_width(), _2195.get_height()));
                                float2 _4922 = _2847._m1[_1401._m0[_4435]]._m2 / _4915;
                                float3 _4932 = _3482._m0 - _2847._m1[_1401._m0[_4435]]._m0.xyz;
                                float _4944 = ((_2847._m1[_1401._m0[_4435]]._m0.w * 3.0) * (length(_4932) / _2847._m1[_1401._m0[_4435]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4966 = (_3482._m0 + ((_3482._m1 * _4944) * (1.0 - fast::max(dot(_3482._m1, fast::normalize(-_4932)), 0.0)))) - _2847._m1[_1401._m0[_4435]]._m0.xyz;
                                float _4972 = length(_4966) / _2847._m1[_1401._m0[_4435]]._m0.w;
                                float3 _5103 = abs(_4966);
                                float _5105 = _5103.x;
                                float _5107 = _5103.y;
                                bool _5108 = _5105 >= _5107;
                                bool _5116;
                                if (_5108)
                                {
                                    _5116 = _5105 >= _5103.z;
                                }
                                else
                                {
                                    _5116 = _5108;
                                }
                                int _16989;
                                if (_5116)
                                {
                                    _16989 = (_4966.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5142 = _5107 >= _5105;
                                    bool _5150;
                                    if (_5142)
                                    {
                                        _5150 = _5107 >= _5103.z;
                                    }
                                    else
                                    {
                                        _5150 = _5142;
                                    }
                                    int _16991;
                                    if (_5150)
                                    {
                                        _16991 = (_4966.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16991 = (_4966.z > 0.0) ? 4 : 5;
                                    }
                                    _16989 = _16991;
                                }
                                float3 _16994;
                                float3 _16999;
                                if (_16989 == 0)
                                {
                                    _16999 = float3(0.0, -1.0, 0.0);
                                    _16994 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16995;
                                    float3 _17000;
                                    if (_16989 == 1)
                                    {
                                        _17000 = float3(0.0, -1.0, 0.0);
                                        _16995 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16996;
                                        float3 _17001;
                                        if (_16989 == 2)
                                        {
                                            _17001 = float3(0.0, 0.0, 1.0);
                                            _16996 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5214 = _16989 == 3;
                                            float3 _16997;
                                            if (_5214)
                                            {
                                                _16997 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16997 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16989 == 4));
                                            }
                                            _17001 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5214));
                                            _16996 = _16997;
                                        }
                                        _17000 = _17001;
                                        _16995 = _16996;
                                    }
                                    _16999 = _17000;
                                    _16994 = _16995;
                                }
                                float2 _4984 = float2(0.5) / _4915;
                                float2 _4987 = _4922 + _4984;
                                float2 _4993 = (_4922 + float2(0.03125)) - _4984;
                                float _5000 = _4738 * fast::clamp(1.0 - (_3492 * 0.00048828125), 0.0, 1.0);
                                int _17004;
                                if (_5000 > 0.300000011920928955078125)
                                {
                                    _17004 = 1;
                                }
                                else
                                {
                                    _17004 = (_5000 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5013 = max(1, (_336._m18 / _17004));
                                float _17006;
                                _17006 = 0.0;
                                float _5087;
                                for (int _17005 = 0; _17005 < _5013; _17006 = _5087, _17005++)
                                {
                                    float3 _5059 = _4966 + (((_16994 * ((_4102 * _2462[_17005].x) - (_4100 * _2462[_17005].y))) - (_16999 * ((_4100 * _2462[_17005].x) + (_4102 * _2462[_17005].y)))) * _4944);
                                    float3 _5231 = abs(_5059);
                                    float _5233 = _5231.x;
                                    float _5235 = _5231.y;
                                    bool _5236 = _5233 >= _5235;
                                    bool _5244;
                                    if (_5236)
                                    {
                                        _5244 = _5233 >= _5231.z;
                                    }
                                    else
                                    {
                                        _5244 = _5236;
                                    }
                                    float _17007;
                                    float _17012;
                                    float _17017;
                                    int _17022;
                                    if (_5244)
                                    {
                                        bool _5250 = _5059.x > 0.0;
                                        float _17008;
                                        if (_5250)
                                        {
                                            _17008 = -_5059.z;
                                        }
                                        else
                                        {
                                            _17008 = _5059.z;
                                        }
                                        _17022 = _5250 ? 0 : 1;
                                        _17017 = _5233;
                                        _17012 = -_5059.y;
                                        _17007 = _17008;
                                    }
                                    else
                                    {
                                        bool _5270 = _5235 >= _5233;
                                        bool _5278;
                                        if (_5270)
                                        {
                                            _5278 = _5235 >= _5231.z;
                                        }
                                        else
                                        {
                                            _5278 = _5270;
                                        }
                                        float _17009;
                                        float _17014;
                                        float _17019;
                                        int _17024;
                                        if (_5278)
                                        {
                                            bool _5284 = _5059.y > 0.0;
                                            float _17015;
                                            if (_5284)
                                            {
                                                _17015 = _5059.z;
                                            }
                                            else
                                            {
                                                _17015 = -_5059.z;
                                            }
                                            _17024 = _5284 ? 2 : 3;
                                            _17019 = _5235;
                                            _17014 = _17015;
                                            _17009 = _5059.x;
                                        }
                                        else
                                        {
                                            bool _5302 = _5059.z > 0.0;
                                            float _17011;
                                            if (_5302)
                                            {
                                                _17011 = _5059.x;
                                            }
                                            else
                                            {
                                                _17011 = -_5059.x;
                                            }
                                            _17024 = _5302 ? 4 : 5;
                                            _17019 = _5231.z;
                                            _17014 = -_5059.y;
                                            _17009 = _17011;
                                        }
                                        _17022 = _17024;
                                        _17017 = _17019;
                                        _17012 = _17014;
                                        _17007 = _17009;
                                    }
                                    float2 _5327 = (float2(_17007, _17012) / float2(2.0 * _17017)) + float2(0.5);
                                    _5327.y = 1.0 - _5327.y;
                                    float3 _5083 = float3(fast::clamp(_4922 + (_5327 * float2(0.03125)), _4987, _4993), _4972);
                                    float _17027;
                                    do
                                    {
                                        if (_17022 == 0)
                                        {
                                            _17027 = _2195.sample_compare(_2195Smplr, _5083.xy, _4972);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17022 == 1)
                                            {
                                                _17027 = _2206.sample_compare(_2206Smplr, _5083.xy, _4972);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17022 == 2)
                                                {
                                                    _17027 = _2217.sample_compare(_2217Smplr, _5083.xy, _4972);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17022 == 3)
                                                    {
                                                        _17027 = _2228.sample_compare(_2228Smplr, _5083.xy, _4972);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17022 == 4)
                                                        {
                                                            _17027 = _2239.sample_compare(_2239Smplr, _5083.xy, _4972);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17027 = _2246.sample_compare(_2246Smplr, _5083.xy, _4972);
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
                                    _5087 = _17006 + _17027;
                                }
                                _17044 = _17006 / float(_5013);
                                break;
                            } while(false);
                            if (_17044 <= 0.0)
                            {
                                _17139 = _16532;
                                _17138 = _16529;
                                break;
                            }
                            _17139 = _16532 + ((_4852 * _16986) * _17044);
                            _17138 = _16529 + (((_4852 * _17044) * _15096.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4752 + _3487), _16514)), _16513.w));
                            break;
                        } while(false);
                    }
                    _16531 = _16532;
                    _16528 = _16529;
                }
                else
                {
                    _16531 = float3(0.0);
                    _16528 = float3(0.0);
                }
                float3 _16527;
                float3 _16530;
                _16530 = _16531;
                _16527 = _16528;
                spvUnsafeArray<uint4, 4> _4403;
                float3 _17331;
                float3 _17332;
                for (int _16518 = 0; _16518 < _2877._m0; _16530 = _17332, _16527 = _17331, _16518++)
                {
                    _4403[0] = _2884._m0[0u];
                    _4403[1] = _2884._m0[1u];
                    _4403[2] = _2884._m0[2u];
                    _4403[3] = _2884._m0[3u];
                    if ((_4403[_16518 >> 7][(_16518 >> 5) & 3] & (1u << uint(_16518 & 31))) != 0u)
                    {
                        float3 _16958;
                        float3 _16959;
                        do
                        {
                            float3 _5453 = _2877._m1[_16518]._m0.xyz - _3482._m0;
                            float _5462 = fast::clamp(1.0 - (length(_5453) / _2877._m1[_16518]._m0.w), 0.0, 1.0);
                            if (_5462 <= 0.0)
                            {
                                _16959 = _16530;
                                _16958 = _16527;
                                break;
                            }
                            float3 _5476 = fast::normalize(_336._m2 * float4(_5453, 0.0)).xyz;
                            float _5491 = dot(_5476, _16514);
                            float _16806;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16806 = abs(_5491);
                            }
                            else
                            {
                                _16806 = fast::max(0.0, _5491);
                            }
                            if ((_5462 * _16806) <= 0.0)
                            {
                                _16959 = _16530;
                                _16958 = _16527;
                                break;
                            }
                            float3 _5563 = (_2877._m1[_16518]._m1.xyz * _2877._m1[_16518]._m1.w) * _336._m13;
                            float3 _5576 = powr(fast::max(mix(float3(dot(_5563, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5563, float3(_336._m14)) * _5462, float3(0.0)), float3(2.2000000476837158203125));
                            float _16864;
                            do
                            {
                                if (_2877._m1[_16518]._m2.x < 0.0)
                                {
                                    _16864 = 1.0;
                                    break;
                                }
                                float2 _5639 = float2(int2(_2195.get_width(), _2195.get_height()));
                                float2 _5646 = _2877._m1[_16518]._m2 / _5639;
                                float3 _5656 = _3482._m0 - _2877._m1[_16518]._m0.xyz;
                                float _5668 = ((_2877._m1[_16518]._m0.w * 3.0) * (length(_5656) / _2877._m1[_16518]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5690 = (_3482._m0 + ((_3482._m1 * _5668) * (1.0 - fast::max(dot(_3482._m1, fast::normalize(-_5656)), 0.0)))) - _2877._m1[_16518]._m0.xyz;
                                float _5696 = length(_5690) / _2877._m1[_16518]._m0.w;
                                float3 _5827 = abs(_5690);
                                float _5829 = _5827.x;
                                float _5831 = _5827.y;
                                bool _5832 = _5829 >= _5831;
                                bool _5840;
                                if (_5832)
                                {
                                    _5840 = _5829 >= _5827.z;
                                }
                                else
                                {
                                    _5840 = _5832;
                                }
                                int _16809;
                                if (_5840)
                                {
                                    _16809 = (_5690.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5866 = _5831 >= _5829;
                                    bool _5874;
                                    if (_5866)
                                    {
                                        _5874 = _5831 >= _5827.z;
                                    }
                                    else
                                    {
                                        _5874 = _5866;
                                    }
                                    int _16811;
                                    if (_5874)
                                    {
                                        _16811 = (_5690.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16811 = (_5690.z > 0.0) ? 4 : 5;
                                    }
                                    _16809 = _16811;
                                }
                                float3 _16814;
                                float3 _16819;
                                if (_16809 == 0)
                                {
                                    _16819 = float3(0.0, -1.0, 0.0);
                                    _16814 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16815;
                                    float3 _16820;
                                    if (_16809 == 1)
                                    {
                                        _16820 = float3(0.0, -1.0, 0.0);
                                        _16815 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16816;
                                        float3 _16821;
                                        if (_16809 == 2)
                                        {
                                            _16821 = float3(0.0, 0.0, 1.0);
                                            _16816 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5938 = _16809 == 3;
                                            float3 _16817;
                                            if (_5938)
                                            {
                                                _16817 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16817 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16809 == 4));
                                            }
                                            _16821 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5938));
                                            _16816 = _16817;
                                        }
                                        _16820 = _16821;
                                        _16815 = _16816;
                                    }
                                    _16819 = _16820;
                                    _16814 = _16815;
                                }
                                float2 _5708 = float2(0.5) / _5639;
                                float2 _5711 = _5646 + _5708;
                                float2 _5717 = (_5646 + float2(0.03125)) - _5708;
                                float _5724 = _5462 * fast::clamp(1.0 - (_3492 * 0.00048828125), 0.0, 1.0);
                                int _16824;
                                if (_5724 > 0.300000011920928955078125)
                                {
                                    _16824 = 1;
                                }
                                else
                                {
                                    _16824 = (_5724 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5737 = max(1, (_336._m18 / _16824));
                                float _16826;
                                _16826 = 0.0;
                                float _5811;
                                for (int _16825 = 0; _16825 < _5737; _16826 = _5811, _16825++)
                                {
                                    float3 _5783 = _5690 + (((_16814 * ((_4102 * _2462[_16825].x) - (_4100 * _2462[_16825].y))) - (_16819 * ((_4100 * _2462[_16825].x) + (_4102 * _2462[_16825].y)))) * _5668);
                                    float3 _5955 = abs(_5783);
                                    float _5957 = _5955.x;
                                    float _5959 = _5955.y;
                                    bool _5960 = _5957 >= _5959;
                                    bool _5968;
                                    if (_5960)
                                    {
                                        _5968 = _5957 >= _5955.z;
                                    }
                                    else
                                    {
                                        _5968 = _5960;
                                    }
                                    float _16827;
                                    float _16832;
                                    float _16837;
                                    int _16842;
                                    if (_5968)
                                    {
                                        bool _5974 = _5783.x > 0.0;
                                        float _16828;
                                        if (_5974)
                                        {
                                            _16828 = -_5783.z;
                                        }
                                        else
                                        {
                                            _16828 = _5783.z;
                                        }
                                        _16842 = _5974 ? 0 : 1;
                                        _16837 = _5957;
                                        _16832 = -_5783.y;
                                        _16827 = _16828;
                                    }
                                    else
                                    {
                                        bool _5994 = _5959 >= _5957;
                                        bool _6002;
                                        if (_5994)
                                        {
                                            _6002 = _5959 >= _5955.z;
                                        }
                                        else
                                        {
                                            _6002 = _5994;
                                        }
                                        float _16829;
                                        float _16834;
                                        float _16839;
                                        int _16844;
                                        if (_6002)
                                        {
                                            bool _6008 = _5783.y > 0.0;
                                            float _16835;
                                            if (_6008)
                                            {
                                                _16835 = _5783.z;
                                            }
                                            else
                                            {
                                                _16835 = -_5783.z;
                                            }
                                            _16844 = _6008 ? 2 : 3;
                                            _16839 = _5959;
                                            _16834 = _16835;
                                            _16829 = _5783.x;
                                        }
                                        else
                                        {
                                            bool _6026 = _5783.z > 0.0;
                                            float _16831;
                                            if (_6026)
                                            {
                                                _16831 = _5783.x;
                                            }
                                            else
                                            {
                                                _16831 = -_5783.x;
                                            }
                                            _16844 = _6026 ? 4 : 5;
                                            _16839 = _5955.z;
                                            _16834 = -_5783.y;
                                            _16829 = _16831;
                                        }
                                        _16842 = _16844;
                                        _16837 = _16839;
                                        _16832 = _16834;
                                        _16827 = _16829;
                                    }
                                    float2 _6051 = (float2(_16827, _16832) / float2(2.0 * _16837)) + float2(0.5);
                                    _6051.y = 1.0 - _6051.y;
                                    float3 _5807 = float3(fast::clamp(_5646 + (_6051 * float2(0.03125)), _5711, _5717), _5696);
                                    float _16847;
                                    do
                                    {
                                        if (_16842 == 0)
                                        {
                                            _16847 = _2195.sample_compare(_2195Smplr, _5807.xy, _5696);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16842 == 1)
                                            {
                                                _16847 = _2206.sample_compare(_2206Smplr, _5807.xy, _5696);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16842 == 2)
                                                {
                                                    _16847 = _2217.sample_compare(_2217Smplr, _5807.xy, _5696);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16842 == 3)
                                                    {
                                                        _16847 = _2228.sample_compare(_2228Smplr, _5807.xy, _5696);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16842 == 4)
                                                        {
                                                            _16847 = _2239.sample_compare(_2239Smplr, _5807.xy, _5696);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16847 = _2246.sample_compare(_2246Smplr, _5807.xy, _5696);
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
                                    _5811 = _16826 + _16847;
                                }
                                _16864 = _16826 / float(_5737);
                                break;
                            } while(false);
                            if (_16864 <= 0.0)
                            {
                                _16959 = _16530;
                                _16958 = _16527;
                                break;
                            }
                            _16959 = _16530 + ((_5576 * _16806) * _16864);
                            _16958 = _16527 + (((_5576 * _16864) * _15096.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5476 + _3487), _16514)), _16513.w));
                            break;
                        } while(false);
                        _17332 = _16959;
                        _17331 = _16958;
                    }
                    else
                    {
                        _17332 = _16530;
                        _17331 = _16527;
                    }
                }
                float3 _16581;
                do
                {
                    float4 _6227 = _1458.sample(_1458Smplr, _3482._m7);
                    float3 _6235 = ((_6227.xyz * 2.0) - float3(1.0)) * _336._m15;
                    float _6153 = length(_6235);
                    if (_6153 == 0.0)
                    {
                        _16581 = _16530;
                        break;
                    }
                    float _6179 = _6153 * ((dot(_3482._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _6235)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6179 == 0.0)
                    {
                        _16581 = _16530;
                        break;
                    }
                    float3 _6195 = (_3482._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                    float3 _6250 = floor(_6195);
                    float3 _6253 = _6195 - _6250;
                    float3 _6261 = (_6253 * _6253) * (float3(3.0) - (_6253 * 2.0));
                    float3 _6335 = fract(_6250 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6344 = _6335 + float3(dot(_6335, _6335.yxz + float3(19.1900005340576171875)));
                    float _6346 = _6344.x;
                    float _6348 = _6344.y;
                    float _6351 = _6344.z;
                    float3 _6378 = fract((_6250 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6387 = _6378 + float3(dot(_6378, _6378.yxz + float3(19.1900005340576171875)));
                    float _6389 = _6387.x;
                    float _6391 = _6387.y;
                    float _6394 = _6387.z;
                    float _6275 = _6261.x;
                    float3 _6421 = fract((_6250 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6430 = _6421 + float3(dot(_6421, _6421.yxz + float3(19.1900005340576171875)));
                    float _6432 = _6430.x;
                    float _6434 = _6430.y;
                    float _6437 = _6430.z;
                    float3 _6464 = fract((_6250 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6473 = _6464 + float3(dot(_6464, _6464.yxz + float3(19.1900005340576171875)));
                    float _6475 = _6473.x;
                    float _6477 = _6473.y;
                    float _6480 = _6473.z;
                    float _6293 = _6261.z;
                    float3 _6507 = fract((_6250 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6516 = _6507 + float3(dot(_6507, _6507.yxz + float3(19.1900005340576171875)));
                    float _6518 = _6516.x;
                    float _6520 = _6516.y;
                    float _6523 = _6516.z;
                    float3 _6550 = fract((_6250 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6559 = _6550 + float3(dot(_6550, _6550.yxz + float3(19.1900005340576171875)));
                    float _6561 = _6559.x;
                    float _6563 = _6559.y;
                    float _6566 = _6559.z;
                    float3 _6593 = fract((_6250 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6602 = _6593 + float3(dot(_6593, _6593.yxz + float3(19.1900005340576171875)));
                    float _6604 = _6602.x;
                    float _6606 = _6602.y;
                    float _6609 = _6602.z;
                    float3 _6636 = fract((_6250 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6645 = _6636 + float3(dot(_6636, _6636.yxz + float3(19.1900005340576171875)));
                    float _6647 = _6645.x;
                    float _6649 = _6645.y;
                    float _6652 = _6645.z;
                    float _6330 = mix(mix(mix(dot(_6253, float3(-1.0) + (fract(float3((_6346 + _6348) * _6351, (_6346 + _6351) * _6348, (_6348 + _6351) * _6346)) * 2.0)), dot(_6253 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6389 + _6391) * _6394, (_6389 + _6394) * _6391, (_6391 + _6394) * _6389)) * 2.0)), _6275), mix(dot(_6253 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6432 + _6434) * _6437, (_6432 + _6437) * _6434, (_6434 + _6437) * _6432)) * 2.0)), dot(_6253 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6475 + _6477) * _6480, (_6475 + _6480) * _6477, (_6477 + _6480) * _6475)) * 2.0)), _6275), _6293), mix(mix(dot(_6253 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6518 + _6520) * _6523, (_6518 + _6523) * _6520, (_6520 + _6523) * _6518)) * 2.0)), dot(_6253 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6561 + _6563) * _6566, (_6561 + _6566) * _6563, (_6563 + _6566) * _6561)) * 2.0)), _6275), mix(dot(_6253 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6604 + _6606) * _6609, (_6604 + _6609) * _6606, (_6606 + _6609) * _6604)) * 2.0)), dot(_6253 - float3(1.0), float3(-1.0) + (fract(float3((_6647 + _6649) * _6652, (_6647 + _6652) * _6649, (_6649 + _6652) * _6647)) * 2.0)), _6275), _6293), _6261.y);
                    _16581 = _16530 + fast::max(float3(0.0), ((_4559 + _16530) * _6179) * fast::clamp(powr(1.019999980926513671875 - abs(_6330), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6697 = (_1039._m7 & 112) != int(0u);
                bool _6701 = (_1039._m7 & 8) != int(0u);
                bool _6704 = _1039._m14 != 0;
                float3 _16583;
                float3 _16584;
                _16584 = _16581;
                _16583 = _16527;
                float3 _17345;
                float3 _17346;
                float _17491;
                float _16722;
                for (int _16582 = 0; _16582 < _336._m27; _16722 = _17491, _16584 = _17346, _16583 = _17345, _16582++)
                {
                    float3 _6724 = fast::normalize(_336._m2 * float4(_336._m29[_16582]._m0.xyz, 0.0)).xyz;
                    float _6728 = dot(_6724, _16514);
                    float _16690;
                    if ((_6697 || _6701) || _6704)
                    {
                        _16690 = abs(_6728);
                    }
                    else
                    {
                        _16690 = fast::max(0.0, _6728);
                    }
                    if (_16690 <= 0.0)
                    {
                        _17491 = _16722;
                        _17346 = _16584;
                        _17345 = _16583;
                        continue;
                    }
                    float _16735;
                    if (_336._m29[_16582]._m5 > 0.0)
                    {
                        float _6843 = mix(1.0, _1650.sample(_1650Smplr, (((_3482._m0.xy + (_336._m41.xy * (_336._m41.z - _3482._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16582]._m5 * fast::clamp(1.0 - ((_3482._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        if (_6843 <= 0.0)
                        {
                            _17491 = _16722;
                            _17346 = _16584;
                            _17345 = _16583;
                            continue;
                        }
                        _16735 = _6843;
                    }
                    else
                    {
                        _16735 = 1.0;
                    }
                    float _16717;
                    do
                    {
                        if (_336._m29[_16582]._m3 == 0)
                        {
                            _16717 = 1.0;
                            break;
                        }
                        float2 _6895 = float2(1.0) / float2(int3(_1765.get_width(), _1765.get_height(), _1765.get_array_size()).xy);
                        bool _16709;
                        float _16718;
                        int _16693 = 0;
                        for (;;)
                        {
                            if (_16693 < _336._m29[_16582]._m3)
                            {
                                int _6978 = _16693 / 4;
                                int _6980 = spvSMod(_16693, 4);
                                float4 _6996 = _336._m29[_16582]._m7[_16693] * float4(_3482._m0 + (_4505 * _336._m29[_16582]._m2[_6978][_6980]), 1.0);
                                float _6999 = _6996.x * 0.5;
                                float _7000 = _6999 + 0.5;
                                float _7003 = _6996.y * 0.5;
                                float _7004 = 0.5 - _7003;
                                float _7006 = _6996.z;
                                float3 _7007 = float3(_7000, _7004, _7006);
                                float _7023 = _6895.x * 2.0;
                                float _7024 = fast::min(fast::min(_7000, _7004), fast::min(0.5 - _6999, _7003 + 0.5)) - _7023;
                                if ((isunordered(_7024, 0.0) || _7024 < 0.0))
                                {
                                    _16693++;
                                    continue;
                                }
                                float _7072 = float(_336._m29[_16582]._m4 + _16693);
                                int _16694;
                                float _16695;
                                _16695 = 0.0;
                                _16694 = -1;
                                float _16716;
                                for (; _16694 <= 1; _16695 = _16716, _16694++)
                                {
                                    _16716 = _16695;
                                    for (int _16714 = -1; _16714 <= 1; )
                                    {
                                        float4 _7099 = float4(_7007.xy + (float2(float(_16694), float(_16714)) * _6895), _7072, _7006);
                                        _16716 += _1765.sample_compare(_1765Smplr, _7099.xy, uint(rint(_7099.z)), _7006);
                                        _16714++;
                                        continue;
                                    }
                                }
                                float _7113 = _16695 * 0.111111111938953399658203125;
                                int _7044 = _16693 + 1;
                                bool _7050 = _336._m29[_16582]._m6 > 0.0;
                                float _16696;
                                if ((_7044 == _336._m29[_16582]._m3) && _7050)
                                {
                                    _16696 = mix(1.0, _7113, fast::clamp(_7024 / _336._m29[_16582]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16696 = _7113;
                                }
                                float _6920 = _7024 * 10.0;
                                bool _6922 = _6920 < 1.0;
                                bool _6929;
                                if (_6922)
                                {
                                    _6929 = _7044 < _336._m29[_16582]._m3;
                                }
                                else
                                {
                                    _6929 = _6922;
                                }
                                float _16706;
                                if (_6929)
                                {
                                    float4 _7138 = _336._m29[_16582]._m7[_7044] * float4(_3482._m0 + (_4505 * _336._m29[_16582]._m2[_7044 / 4][spvSMod(_7044, 4)]), 1.0);
                                    float _7141 = _7138.x * 0.5;
                                    float _7142 = _7141 + 0.5;
                                    float _7145 = _7138.y * 0.5;
                                    float _7146 = 0.5 - _7145;
                                    float _7148 = _7138.z;
                                    float3 _7149 = float3(_7142, _7146, _7148);
                                    float _7166 = fast::min(fast::min(_7142, _7146), fast::min(0.5 - _7141, _7145 + 0.5)) - _7023;
                                    float _16707;
                                    if (_7166 >= 0.0)
                                    {
                                        float _7214 = float(_336._m29[_16582]._m4 + _7044);
                                        int _16701;
                                        float _16702;
                                        _16702 = 0.0;
                                        _16701 = -1;
                                        float _16713;
                                        for (; _16701 <= 1; _16702 = _16713, _16701++)
                                        {
                                            _16713 = _16702;
                                            for (int _16711 = -1; _16711 <= 1; )
                                            {
                                                float4 _7241 = float4(_7149.xy + (float2(float(_16701), float(_16711)) * _6895), _7214, _7148);
                                                _16713 += _1765.sample_compare(_1765Smplr, _7241.xy, uint(rint(_7241.z)), _7148);
                                                _16711++;
                                                continue;
                                            }
                                        }
                                        float _7255 = _16702 * 0.111111111938953399658203125;
                                        float _16703;
                                        if (((_16693 + 2) == _336._m29[_16582]._m3) && _7050)
                                        {
                                            _16703 = mix(1.0, _7255, fast::clamp(_7166 / _336._m29[_16582]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16703 = _7255;
                                        }
                                        _16707 = mix(_16703, _16696, _6920);
                                    }
                                    else
                                    {
                                        float _16708;
                                        if (_7050)
                                        {
                                            _16708 = mix(1.0, _16696, _6920);
                                        }
                                        else
                                        {
                                            _16708 = _16696;
                                        }
                                        _16707 = _16708;
                                    }
                                    _16706 = _16707;
                                }
                                else
                                {
                                    _16706 = _16696;
                                }
                                _16718 = _16706;
                                _16709 = true;
                                break;
                            }
                            else
                            {
                                _16718 = _16722;
                                _16709 = false;
                                break;
                            }
                        }
                        if (_16709)
                        {
                            _16717 = _16718;
                            break;
                        }
                        _16717 = 1.0;
                        break;
                    } while(false);
                    float _6770 = _16735 * _16717;
                    if (_6770 <= 0.0)
                    {
                        _17491 = _16717;
                        _17346 = _16584;
                        _17345 = _16583;
                        continue;
                    }
                    float3 _7275 = (_336._m29[_16582]._m1.xyz * _336._m29[_16582]._m1.w) * _336._m13;
                    float3 _7288 = powr(fast::max(mix(float3(dot(_7275, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7275, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17491 = _16717;
                    _17346 = _16584 + ((_7288 * _16690) * _6770);
                    _17345 = _16583 + (((_7288 * _6770) * _15096.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6724 + _3487), _16514)), _16513.w));
                }
                _16610 = _16514;
                _16606 = _15096;
                _16591 = _16583;
                _16586 = _16584;
                _16585 = _4559;
            }
            else
            {
                _16610 = _15690;
                _16606 = _15715;
                _16591 = float3(0.0);
                _16586 = float3(0.0);
                _16585 = float3(0.0);
            }
            float3 _16600;
            float3 _16601;
            float3 _16602;
            if (_4088 > 0.0)
            {
                float3 _4126 = float3(_4088);
                bool _7340;
                if (_3502)
                {
                    _7340 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _7340 = _3502;
                }
                float3 _7343 = fast::normalize(_3482._m1);
                float3 _16588;
                _16588 = float3(0.0);
                float3 _17347;
                for (int _16587 = 0; _16587 < _336._m27; _16588 = _17347, _16587++)
                {
                    float _7356 = dot(_336._m29[_16587]._m0.xyz, _7343);
                    float _16668;
                    if (_7340)
                    {
                        _16668 = fast::max(0.0, _7356);
                    }
                    else
                    {
                        _16668 = abs(_7356);
                    }
                    if (_16668 <= 0.0)
                    {
                        _17347 = _16588;
                        continue;
                    }
                    float _16670;
                    if (_336._m29[_16587]._m5 > 0.0)
                    {
                        _16670 = mix(1.0, _1650.sample(_1650Smplr, (((_3482._m0.xy + (_336._m41.xy * (_336._m41.z - _3482._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16587]._m5 * fast::clamp(1.0 - ((_3482._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16670 = 1.0;
                    }
                    float _16683;
                    if (_16670 > 0.0)
                    {
                        float _16673;
                        do
                        {
                            int _7472 = _336._m29[_16587]._m3 - 1;
                            if (_7472 < 0)
                            {
                                _16673 = 1.0;
                                break;
                            }
                            float4 _7553 = _336._m29[_16587]._m7[_7472] * float4(_3482._m0 + (_7343 * _336._m29[_16587]._m2[_7472 / 4][spvSMod(_7472, 4)]), 1.0);
                            float _7556 = _7553.x * 0.5;
                            float _7557 = _7556 + 0.5;
                            float _7560 = _7553.y * 0.5;
                            float _7561 = 0.5 - _7560;
                            float _7563 = _7553.z;
                            float _7581 = fast::min(fast::min(_7557, _7561), fast::min(0.5 - _7556, _7560 + 0.5)) - ((float2(1.0) / float2(int3(_1765.get_width(), _1765.get_height(), _1765.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7581, 0.0) || _7581 < 0.0))
                            {
                                _16673 = 1.0;
                                break;
                            }
                            float4 _7508 = float4(_7557, _7561, float(_336._m29[_16587]._m4 + _7472), _7563);
                            float _7510 = _1765.sample_compare(_1765Smplr, _7508.xy, uint(rint(_7508.z)), _7563);
                            float _16672;
                            if (_336._m29[_16587]._m6 > 0.0)
                            {
                                _16672 = mix(1.0, _7510, fast::clamp(_7581 / _336._m29[_16587]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16672 = _7510;
                            }
                            _16673 = _16672;
                            break;
                        } while(false);
                        _16683 = _16670 * _16673;
                    }
                    else
                    {
                        _16683 = _16670;
                    }
                    float3 _7603 = (_336._m29[_16587]._m1.xyz * _336._m29[_16587]._m1.w) * _336._m13;
                    _17347 = _16588 + ((powr(fast::max(mix(float3(dot(_7603, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7603, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16668) * _16683);
                }
                _16602 = mix(_16585, _3482._m9, _4126);
                _16601 = mix(_16586, _3482._m10 + _16588, _4126);
                _16600 = _16591 * (1.0 - _4088);
            }
            else
            {
                _16602 = _16585;
                _16601 = _16586;
                _16600 = _16591;
            }
            float _4066 = 1.0 - (in.m_3424 * _336._m16);
            float4 _3622 = out.m_3476;
            float3 _7637 = powr(fast::max((powr(fast::max(_3622.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16602 * _4066) + _16601)) + _16600, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3476.x = _7637.x;
            out.m_3476.y = _7637.y;
            out.m_3476.z = _7637.z;
            if ((_1039._m7 & 65536) != int(0u))
            {
                float3 _16653;
                do
                {
                    float _7668 = 1.0 - _4088;
                    if (_7668 <= 0.0)
                    {
                        _16653 = out.m_3476.xyz;
                        break;
                    }
                    float3 _7679 = float3(_3482._m6, 2.0);
                    float4 _7680 = _1014.sample(_1014Smplr, _7679.xy, uint(rint(_7679.z)));
                    float3x3 _7693 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz));
                    float3 _7700 = _7693 * reflect(-_3487, _16610);
                    float _7782 = _7700.z;
                    float _7808 = fast::max(dot(_7700, _336._m31.xyz), 0.0);
                    float _7812 = 1.0 - abs(_7782);
                    float _16650;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16650 = 0.0;
                            break;
                        }
                        float3 _7867 = fast::normalize(_7700);
                        float _7869 = _7867.z;
                        float _16649;
                        if (_7869 > 0.0)
                        {
                            float3 _7933 = -(_7693 * _336._m2[3].xyz);
                            float _7873 = _7933.z;
                            _16649 = fast::clamp((fast::max(_336._m35 - _7873, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_7873, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_7869 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16649 = 1.0;
                        }
                        _16650 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _7869))) * mix(_16649, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _16652;
                    _16652 = float3(0.0);
                    for (int _16651 = 0; _16651 < _336._m27; )
                    {
                        float3 _7997 = (_336._m29[_16651]._m1.xyz * _336._m29[_16651]._m1.w) * _336._m13;
                        _16652 += (powr(fast::max(mix(float3(dot(_7997, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7997, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16651]._m0.z, 0.0));
                        _16651++;
                        continue;
                    }
                    float3 _7717 = mix(_16652 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_909.sample(_909Smplr, float3(-_7700.x, _7700.y, _7782), level(fast::clamp(7.0 - log2(_16606.w + 1.0), 0.0, 6.0))).xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_7808 * _7808) * _7808) * _7808) * _7812) * _7812) + (0.5 * powr(_7808, 64.0)))), _336._m6.xyz, float3(fast::max(_16650, _336._m6.w * _336._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7782)));
                    float _7730 = 1.0 - fast::clamp(dot(_16610, _3487), 0.0, 1.0);
                    float _7733 = _7730 * _7730;
                    float3 _7738 = fast::clamp(powr(fast::max(_7680.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _16653 = powr(fast::max(powr(fast::max(out.m_3476.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7738 + ((float3(1.0) - _7738) * ((_7733 * _7733) * _7730))) * mix(float3(dot(_7717, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7717, float3(0.1500000059604644775390625))) * powr(_7680.w, 4.0)) * _4066) * _7668), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3476.x = _16653.x;
                out.m_3476.y = _16653.y;
                out.m_3476.z = _16653.z;
            }
            float4 _3656 = out.m_3476;
            float _8033 = _336._m6.w * _336._m34;
            float3 _8107 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
            float3 _8108 = -_8107;
            float _8060 = _8108.z;
            float _8064 = fast::min(_8060, _3482._m0.z);
            float _8068 = fast::max(_8060, _3482._m0.z);
            float _8071 = _8068 - _8064;
            float _16659;
            if (_8071 > 1.0)
            {
                _16659 = ((fast::min(_8068, _336._m35) - fast::min(_8064, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_8064, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_8068, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _8071;
            }
            else
            {
                _16659 = exp((-fast::max((0.5 * (_8064 + _8068)) - _336._m35, 0.0)) / _336._m37);
            }
            float3 _3669 = mix(_3656.xyz, _336._m6.xyz, float3(_8033 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3492 * mix(_16659, 1.0, _336._m36))));
            out.m_3476.x = _3669.x;
            out.m_3476.y = _3669.y;
            out.m_3476.z = _3669.z;
            float _16664;
            do
            {
                if (_336._m6.w <= 0.0)
                {
                    _16664 = 0.0;
                    break;
                }
                float _16660;
                do
                {
                    if (_336._m28.y <= 0.0)
                    {
                        _16660 = 0.0;
                        break;
                    }
                    _16660 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_8108, _3482._m0));
                    break;
                } while(false);
                float _16663;
                do
                {
                    if (_336._m7.w <= 0.0)
                    {
                        _16663 = 0.0;
                        break;
                    }
                    float _16662;
                    _16662 = 0.0;
                    for (int _16661 = 0; _16661 < 16; )
                    {
                        float2 _8275 = mix(_8108.xy, _3482._m0.xy, float2((float(_16661) + 0.5) * 0.0625));
                        float2 _8286 = fast::min(_8275 - _336._m8.xy, _336._m8.zw - _8275);
                        _16662 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_8286.x, _8286.y)));
                        _16661++;
                        continue;
                    }
                    _16663 = 1.0 - exp(-(((_16662 * 0.375) * distance(_8108.xy, _3482._m0.xy)) / _336._m7.w));
                    break;
                } while(false);
                _16664 = _336._m6.w * fast::max(_16660, _16663);
                break;
            } while(false);
            if (_16664 > 0.0)
            {
                float4 _3685 = out.m_3476;
                float3 _8326 = fast::normalize(_3482._m0 + _8107);
                float4 _8360 = _909.sample(_909Smplr, float3(-_8326.x, _8326.yz));
                float _8383 = fast::max(dot(_8326, _336._m31.xyz), 0.0);
                float _8387 = 1.0 - abs(_8326.z);
                float _16666;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _16666 = 0.0;
                        break;
                    }
                    float3 _8442 = fast::normalize(_8326);
                    float _8444 = _8442.z;
                    float _16665;
                    if (_8444 > 0.0)
                    {
                        _16665 = fast::clamp((fast::max(_336._m35 - _8060, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8060, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8444 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16665 = 1.0;
                    }
                    _16666 = (_8033 * (1.0 - smoothstep(0.0, _336._m7.z, _8444))) * mix(_16665, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _3693 = mix(_3685.xyz, mix((_8360.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8383 * _8383) * _8383) * _8383) * _8387) * _8387) + (0.5 * powr(_8383, 64.0)))), _336._m6.xyz, float3(fast::max(_16666, _336._m6.w * _336._m30.w))), float3(_16664));
                out.m_3476.x = _3693.x;
                out.m_3476.y = _3693.y;
                out.m_3476.z = _3693.z;
            }
        }
        else
        {
            float4 _15663;
            if ((_1039._m14 & 33554432) == 33554432)
            {
                float3 _8574 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _8575 = -_8574;
                float3 _8530 = fast::normalize(_3482._m0 + _8574);
                float3 _8535 = faceforward(fast::normalize(_3482._m1), _8530, _3482._m1);
                float _8540 = fast::clamp(1.0 + dot(_8535, _8530), 0.0, 1.0);
                float3 _8543 = reflect(_8530, _8535);
                float4 _8591 = _909.sample(_909Smplr, float3(-_8543.x, _8543.yz));
                float _8614 = fast::max(dot(_8543, _336._m31.xyz), 0.0);
                float _8618 = 1.0 - abs(_8543.z);
                float _15662;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _15662 = 0.0;
                        break;
                    }
                    float3 _8673 = fast::normalize(_8543);
                    float _8675 = _8673.z;
                    float _15661;
                    if (_8675 > 0.0)
                    {
                        float _8679 = _8575.z;
                        _15661 = fast::clamp((fast::max(_336._m35 - _8679, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8679, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8675 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15661 = 1.0;
                    }
                    _15662 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _8675))) * mix(_15661, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _8602 = mix((_8591.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8614 * _8614) * _8614) * _8614) * _8618) * _8618) + (0.5 * powr(_8614, 64.0)))), _336._m6.xyz, float3(fast::max(_15662, _336._m6.w * _336._m30.w)));
                _15663 = float4(_8602, mix(0.07999999821186065673828125, 1.0, (((_8540 * _8540) * _8540) * _8540) * _8540)) * _3482._m8;
            }
            else
            {
                float4 _15660;
                do
                {
                    if ((_1039._m14 & 2048) == 2048)
                    {
                        _15660 = mix(_1176.sample(_1176Smplr, _3482._m6), _1180.sample(_1180Smplr, _3482._m6), float4(_1039._m21));
                        break;
                    }
                    _15660 = _1176.sample(_1176Smplr, _3482._m6);
                    break;
                } while(false);
                _15663 = _15660 * _3482._m8;
            }
            float4 _15666;
            if (_336._m26 == 2)
            {
                float3 _15664;
                do
                {
                    int3 _8837 = clamp(int3(floor(((_3482._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _8864 = (((((_8837.z * int(_336._m5._m3.y)) + _8837.y) * int(_336._m5._m3.x)) + _8837.x) * 2) + 1;
                    if (_1384._m0[_8864] < 3)
                    {
                        _15664 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1384._m0[_8864] < 6)
                        {
                            _15664 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1384._m0[_8864] < 9)
                            {
                                _15664 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15664 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8786 = _15664 * (0.5 + dot(_15663.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15360 = _15663;
                _15360.x = _8786.x;
                _15360.y = _8786.y;
                _15360.z = _8786.z;
                _15666 = _15360;
            }
            else
            {
                _15666 = _15663;
            }
            out.m_3476 = _15666;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _8901 = fast::clamp((_3492 - _336._m17) * 0.0078125, 0.0, 1.0);
                float3 _15866;
                float3 _15867;
                float3 _15872;
                if (_8901 < 1.0)
                {
                    float4 _15794;
                    float3 _15795;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _15795 = fast::normalize(_3482._m3);
                        _15794 = float4(_15666.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _9033 = float3(_3482._m6, 1.0);
                        float3 _9044 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _9069 = float3(_3482._m6, 2.0);
                        float4 _9070 = _1014.sample(_1014Smplr, _9069.xy, uint(rint(_9069.z)));
                        float3 _9075 = _9070.xyz * _1039._m10;
                        float4 _15366;
                        _15366.x = _9075.x;
                        _15366.y = _9075.y;
                        _15366.z = _9075.z;
                        float2 _9102;
                        _9102.x = _1014.calculate_clamped_lod(_1014Smplr, _3482._m6);
                        _9102.y = _1014.calculate_unclamped_lod(_1014Smplr, _3482._m6);
                        float _9124 = powr(1.0 + (_1039._m11 * _9070.w), 4.0);
                        _15795 = fast::normalize(float3x3(_3482._m4, _3482._m5, _3482._m3) * (((_1014.sample(_1014Smplr, _9033.xy, uint(rint(_9033.z))).xyz * 2.0) - float3(1.0)) * _9044));
                        _15794 = float4(_15366.xyz * powr((_9124 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9124 * fast::min(1.0 / (1.0 + (_9124 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9033.xy, uint(rint(_9033.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9044), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9124 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9033.xy, uint(rint(_9033.z)), level(fast::max(1.0, _9102.x))).xyz * 2.0) - float3(1.0)) * _9044), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9195 = powr(fast::max(_15794.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15381;
                    _15381.x = _9195.x;
                    _15381.y = _9195.y;
                    _15381.z = _9195.z;
                    float _9203 = fract(sin(dot(_3482._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8913 = sin(_9203);
                    float _8915 = cos(_9203);
                    float3 _9318 = fast::normalize(_3482._m1);
                    float _9339 = 0.5 * _9318.z;
                    float4 _9377 = _1473.sample(_1473Smplr, _3482._m7);
                    float4 _9384 = _1473.sample(_1473Smplr, _3482._m7);
                    float _9349 = fast::max(0.25, _9377.y) * (1.0 - (_9384.x * _336._m16));
                    float3 _15797;
                    _15797 = float3(0.0);
                    for (int _15796 = 0; _15796 < _336._m27; )
                    {
                        float3 _9437 = (_336._m29[_15796]._m1.xyz * _336._m29[_15796]._m1.w) * _336._m13;
                        _15797 += (powr(fast::max(mix(float3(dot(_9437, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9437, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_15796]._m0.z, 0.0));
                        _15796++;
                        continue;
                    }
                    float3 _9372 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _9318, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _9349, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9339)) + (((_15797 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9349), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9339));
                    float3 _15809;
                    float3 _15812;
                    if (_336._m23 == 0)
                    {
                        int3 _9478 = clamp(int3(floor(((_3482._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                        int _9499 = ((((_9478.z * int(_336._m5._m3.y)) + _9478.y) * int(_336._m5._m3.x)) + _9478.x) * 2;
                        int _9505 = _9499 + 1;
                        float3 _15810;
                        float3 _15813;
                        _15813 = float3(0.0);
                        _15810 = float3(0.0);
                        float3 _16431;
                        float3 _16432;
                        for (int _15798 = 0; _15798 < _1384._m0[_9505]; _15813 = _16432, _15810 = _16431, _15798++)
                        {
                            int _9248 = _1384._m0[_9499] + _15798;
                            do
                            {
                                float3 _9542 = _2847._m1[_1401._m0[_9248]]._m0.xyz - _3482._m0;
                                float _9551 = fast::clamp(1.0 - (length(_9542) / _2847._m1[_1401._m0[_9248]]._m0.w), 0.0, 1.0);
                                if (_9551 <= 0.0)
                                {
                                    _16432 = _15813;
                                    _16431 = _15810;
                                    break;
                                }
                                float3 _9565 = fast::normalize(_336._m2 * float4(_9542, 0.0)).xyz;
                                float _9580 = dot(_9565, _15795);
                                float _16279;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16279 = abs(_9580);
                                }
                                else
                                {
                                    _16279 = fast::max(0.0, _9580);
                                }
                                if ((_9551 * _16279) <= 0.0)
                                {
                                    _16432 = _15813;
                                    _16431 = _15810;
                                    break;
                                }
                                float3 _9652 = (_2847._m1[_1401._m0[_9248]]._m1.xyz * _2847._m1[_1401._m0[_9248]]._m1.w) * _336._m13;
                                float3 _9665 = powr(fast::max(mix(float3(dot(_9652, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9652, float3(_336._m14)) * _9551, float3(0.0)), float3(2.2000000476837158203125));
                                float _16337;
                                do
                                {
                                    if (_2847._m1[_1401._m0[_9248]]._m2.x < 0.0)
                                    {
                                        _16337 = 1.0;
                                        break;
                                    }
                                    float2 _9728 = float2(int2(_2195.get_width(), _2195.get_height()));
                                    float2 _9735 = _2847._m1[_1401._m0[_9248]]._m2 / _9728;
                                    float3 _9745 = _3482._m0 - _2847._m1[_1401._m0[_9248]]._m0.xyz;
                                    float _9757 = ((_2847._m1[_1401._m0[_9248]]._m0.w * 3.0) * (length(_9745) / _2847._m1[_1401._m0[_9248]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9779 = (_3482._m0 + ((_3482._m1 * _9757) * (1.0 - fast::max(dot(_3482._m1, fast::normalize(-_9745)), 0.0)))) - _2847._m1[_1401._m0[_9248]]._m0.xyz;
                                    float _9785 = length(_9779) / _2847._m1[_1401._m0[_9248]]._m0.w;
                                    float3 _9916 = abs(_9779);
                                    float _9918 = _9916.x;
                                    float _9920 = _9916.y;
                                    bool _9921 = _9918 >= _9920;
                                    bool _9929;
                                    if (_9921)
                                    {
                                        _9929 = _9918 >= _9916.z;
                                    }
                                    else
                                    {
                                        _9929 = _9921;
                                    }
                                    int _16282;
                                    if (_9929)
                                    {
                                        _16282 = (_9779.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9955 = _9920 >= _9918;
                                        bool _9963;
                                        if (_9955)
                                        {
                                            _9963 = _9920 >= _9916.z;
                                        }
                                        else
                                        {
                                            _9963 = _9955;
                                        }
                                        int _16284;
                                        if (_9963)
                                        {
                                            _16284 = (_9779.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16284 = (_9779.z > 0.0) ? 4 : 5;
                                        }
                                        _16282 = _16284;
                                    }
                                    float3 _16287;
                                    float3 _16292;
                                    if (_16282 == 0)
                                    {
                                        _16292 = float3(0.0, -1.0, 0.0);
                                        _16287 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16288;
                                        float3 _16293;
                                        if (_16282 == 1)
                                        {
                                            _16293 = float3(0.0, -1.0, 0.0);
                                            _16288 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16289;
                                            float3 _16294;
                                            if (_16282 == 2)
                                            {
                                                _16294 = float3(0.0, 0.0, 1.0);
                                                _16289 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10027 = _16282 == 3;
                                                float3 _16290;
                                                if (_10027)
                                                {
                                                    _16290 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16290 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16282 == 4));
                                                }
                                                _16294 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10027));
                                                _16289 = _16290;
                                            }
                                            _16293 = _16294;
                                            _16288 = _16289;
                                        }
                                        _16292 = _16293;
                                        _16287 = _16288;
                                    }
                                    float2 _9797 = float2(0.5) / _9728;
                                    float2 _9800 = _9735 + _9797;
                                    float2 _9806 = (_9735 + float2(0.03125)) - _9797;
                                    float _9813 = _9551 * fast::clamp(1.0 - (_3492 * 0.00048828125), 0.0, 1.0);
                                    int _16297;
                                    if (_9813 > 0.300000011920928955078125)
                                    {
                                        _16297 = 1;
                                    }
                                    else
                                    {
                                        _16297 = (_9813 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9826 = max(1, (_336._m18 / _16297));
                                    float _16299;
                                    _16299 = 0.0;
                                    float _9900;
                                    for (int _16298 = 0; _16298 < _9826; _16299 = _9900, _16298++)
                                    {
                                        float3 _9872 = _9779 + (((_16287 * ((_8915 * _2462[_16298].x) - (_8913 * _2462[_16298].y))) - (_16292 * ((_8913 * _2462[_16298].x) + (_8915 * _2462[_16298].y)))) * _9757);
                                        float3 _10044 = abs(_9872);
                                        float _10046 = _10044.x;
                                        float _10048 = _10044.y;
                                        bool _10049 = _10046 >= _10048;
                                        bool _10057;
                                        if (_10049)
                                        {
                                            _10057 = _10046 >= _10044.z;
                                        }
                                        else
                                        {
                                            _10057 = _10049;
                                        }
                                        float _16300;
                                        float _16305;
                                        float _16310;
                                        int _16315;
                                        if (_10057)
                                        {
                                            bool _10063 = _9872.x > 0.0;
                                            float _16301;
                                            if (_10063)
                                            {
                                                _16301 = -_9872.z;
                                            }
                                            else
                                            {
                                                _16301 = _9872.z;
                                            }
                                            _16315 = _10063 ? 0 : 1;
                                            _16310 = _10046;
                                            _16305 = -_9872.y;
                                            _16300 = _16301;
                                        }
                                        else
                                        {
                                            bool _10083 = _10048 >= _10046;
                                            bool _10091;
                                            if (_10083)
                                            {
                                                _10091 = _10048 >= _10044.z;
                                            }
                                            else
                                            {
                                                _10091 = _10083;
                                            }
                                            float _16302;
                                            float _16307;
                                            float _16312;
                                            int _16317;
                                            if (_10091)
                                            {
                                                bool _10097 = _9872.y > 0.0;
                                                float _16308;
                                                if (_10097)
                                                {
                                                    _16308 = _9872.z;
                                                }
                                                else
                                                {
                                                    _16308 = -_9872.z;
                                                }
                                                _16317 = _10097 ? 2 : 3;
                                                _16312 = _10048;
                                                _16307 = _16308;
                                                _16302 = _9872.x;
                                            }
                                            else
                                            {
                                                bool _10115 = _9872.z > 0.0;
                                                float _16304;
                                                if (_10115)
                                                {
                                                    _16304 = _9872.x;
                                                }
                                                else
                                                {
                                                    _16304 = -_9872.x;
                                                }
                                                _16317 = _10115 ? 4 : 5;
                                                _16312 = _10044.z;
                                                _16307 = -_9872.y;
                                                _16302 = _16304;
                                            }
                                            _16315 = _16317;
                                            _16310 = _16312;
                                            _16305 = _16307;
                                            _16300 = _16302;
                                        }
                                        float2 _10140 = (float2(_16300, _16305) / float2(2.0 * _16310)) + float2(0.5);
                                        _10140.y = 1.0 - _10140.y;
                                        float3 _9896 = float3(fast::clamp(_9735 + (_10140 * float2(0.03125)), _9800, _9806), _9785);
                                        float _16320;
                                        do
                                        {
                                            if (_16315 == 0)
                                            {
                                                _16320 = _2195.sample_compare(_2195Smplr, _9896.xy, _9785);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16315 == 1)
                                                {
                                                    _16320 = _2206.sample_compare(_2206Smplr, _9896.xy, _9785);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16315 == 2)
                                                    {
                                                        _16320 = _2217.sample_compare(_2217Smplr, _9896.xy, _9785);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16315 == 3)
                                                        {
                                                            _16320 = _2228.sample_compare(_2228Smplr, _9896.xy, _9785);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16315 == 4)
                                                            {
                                                                _16320 = _2239.sample_compare(_2239Smplr, _9896.xy, _9785);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16320 = _2246.sample_compare(_2246Smplr, _9896.xy, _9785);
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
                                        _9900 = _16299 + _16320;
                                    }
                                    _16337 = _16299 / float(_9826);
                                    break;
                                } while(false);
                                if (_16337 <= 0.0)
                                {
                                    _16432 = _15813;
                                    _16431 = _15810;
                                    break;
                                }
                                _16432 = _15813 + ((_9665 * _16279) * _16337);
                                _16431 = _15810 + (((_9665 * _16337) * _15381.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9565 + _3487), _15795)), _15794.w));
                                break;
                            } while(false);
                        }
                        _15812 = _15813;
                        _15809 = _15810;
                    }
                    else
                    {
                        _15812 = float3(0.0);
                        _15809 = float3(0.0);
                    }
                    float3 _15808;
                    float3 _15811;
                    _15811 = _15812;
                    _15808 = _15809;
                    spvUnsafeArray<uint4, 4> _9216;
                    float3 _17167;
                    float3 _17168;
                    for (int _15799 = 0; _15799 < _2877._m0; _15811 = _17168, _15808 = _17167, _15799++)
                    {
                        _9216[0] = _2884._m0[0u];
                        _9216[1] = _2884._m0[1u];
                        _9216[2] = _2884._m0[2u];
                        _9216[3] = _2884._m0[3u];
                        if ((_9216[_15799 >> 7][(_15799 >> 5) & 3] & (1u << uint(_15799 & 31))) != 0u)
                        {
                            float3 _16251;
                            float3 _16252;
                            do
                            {
                                float3 _10266 = _2877._m1[_15799]._m0.xyz - _3482._m0;
                                float _10275 = fast::clamp(1.0 - (length(_10266) / _2877._m1[_15799]._m0.w), 0.0, 1.0);
                                if (_10275 <= 0.0)
                                {
                                    _16252 = _15811;
                                    _16251 = _15808;
                                    break;
                                }
                                float3 _10289 = fast::normalize(_336._m2 * float4(_10266, 0.0)).xyz;
                                float _10304 = dot(_10289, _15795);
                                float _16099;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16099 = abs(_10304);
                                }
                                else
                                {
                                    _16099 = fast::max(0.0, _10304);
                                }
                                if ((_10275 * _16099) <= 0.0)
                                {
                                    _16252 = _15811;
                                    _16251 = _15808;
                                    break;
                                }
                                float3 _10376 = (_2877._m1[_15799]._m1.xyz * _2877._m1[_15799]._m1.w) * _336._m13;
                                float3 _10389 = powr(fast::max(mix(float3(dot(_10376, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10376, float3(_336._m14)) * _10275, float3(0.0)), float3(2.2000000476837158203125));
                                float _16157;
                                do
                                {
                                    if (_2877._m1[_15799]._m2.x < 0.0)
                                    {
                                        _16157 = 1.0;
                                        break;
                                    }
                                    float2 _10452 = float2(int2(_2195.get_width(), _2195.get_height()));
                                    float2 _10459 = _2877._m1[_15799]._m2 / _10452;
                                    float3 _10469 = _3482._m0 - _2877._m1[_15799]._m0.xyz;
                                    float _10481 = ((_2877._m1[_15799]._m0.w * 3.0) * (length(_10469) / _2877._m1[_15799]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10503 = (_3482._m0 + ((_3482._m1 * _10481) * (1.0 - fast::max(dot(_3482._m1, fast::normalize(-_10469)), 0.0)))) - _2877._m1[_15799]._m0.xyz;
                                    float _10509 = length(_10503) / _2877._m1[_15799]._m0.w;
                                    float3 _10640 = abs(_10503);
                                    float _10642 = _10640.x;
                                    float _10644 = _10640.y;
                                    bool _10645 = _10642 >= _10644;
                                    bool _10653;
                                    if (_10645)
                                    {
                                        _10653 = _10642 >= _10640.z;
                                    }
                                    else
                                    {
                                        _10653 = _10645;
                                    }
                                    int _16102;
                                    if (_10653)
                                    {
                                        _16102 = (_10503.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10679 = _10644 >= _10642;
                                        bool _10687;
                                        if (_10679)
                                        {
                                            _10687 = _10644 >= _10640.z;
                                        }
                                        else
                                        {
                                            _10687 = _10679;
                                        }
                                        int _16104;
                                        if (_10687)
                                        {
                                            _16104 = (_10503.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16104 = (_10503.z > 0.0) ? 4 : 5;
                                        }
                                        _16102 = _16104;
                                    }
                                    float3 _16107;
                                    float3 _16112;
                                    if (_16102 == 0)
                                    {
                                        _16112 = float3(0.0, -1.0, 0.0);
                                        _16107 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16108;
                                        float3 _16113;
                                        if (_16102 == 1)
                                        {
                                            _16113 = float3(0.0, -1.0, 0.0);
                                            _16108 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16109;
                                            float3 _16114;
                                            if (_16102 == 2)
                                            {
                                                _16114 = float3(0.0, 0.0, 1.0);
                                                _16109 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10751 = _16102 == 3;
                                                float3 _16110;
                                                if (_10751)
                                                {
                                                    _16110 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16110 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16102 == 4));
                                                }
                                                _16114 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10751));
                                                _16109 = _16110;
                                            }
                                            _16113 = _16114;
                                            _16108 = _16109;
                                        }
                                        _16112 = _16113;
                                        _16107 = _16108;
                                    }
                                    float2 _10521 = float2(0.5) / _10452;
                                    float2 _10524 = _10459 + _10521;
                                    float2 _10530 = (_10459 + float2(0.03125)) - _10521;
                                    float _10537 = _10275 * fast::clamp(1.0 - (_3492 * 0.00048828125), 0.0, 1.0);
                                    int _16117;
                                    if (_10537 > 0.300000011920928955078125)
                                    {
                                        _16117 = 1;
                                    }
                                    else
                                    {
                                        _16117 = (_10537 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10550 = max(1, (_336._m18 / _16117));
                                    float _16119;
                                    _16119 = 0.0;
                                    float _10624;
                                    for (int _16118 = 0; _16118 < _10550; _16119 = _10624, _16118++)
                                    {
                                        float3 _10596 = _10503 + (((_16107 * ((_8915 * _2462[_16118].x) - (_8913 * _2462[_16118].y))) - (_16112 * ((_8913 * _2462[_16118].x) + (_8915 * _2462[_16118].y)))) * _10481);
                                        float3 _10768 = abs(_10596);
                                        float _10770 = _10768.x;
                                        float _10772 = _10768.y;
                                        bool _10773 = _10770 >= _10772;
                                        bool _10781;
                                        if (_10773)
                                        {
                                            _10781 = _10770 >= _10768.z;
                                        }
                                        else
                                        {
                                            _10781 = _10773;
                                        }
                                        float _16120;
                                        float _16125;
                                        float _16130;
                                        int _16135;
                                        if (_10781)
                                        {
                                            bool _10787 = _10596.x > 0.0;
                                            float _16121;
                                            if (_10787)
                                            {
                                                _16121 = -_10596.z;
                                            }
                                            else
                                            {
                                                _16121 = _10596.z;
                                            }
                                            _16135 = _10787 ? 0 : 1;
                                            _16130 = _10770;
                                            _16125 = -_10596.y;
                                            _16120 = _16121;
                                        }
                                        else
                                        {
                                            bool _10807 = _10772 >= _10770;
                                            bool _10815;
                                            if (_10807)
                                            {
                                                _10815 = _10772 >= _10768.z;
                                            }
                                            else
                                            {
                                                _10815 = _10807;
                                            }
                                            float _16122;
                                            float _16127;
                                            float _16132;
                                            int _16137;
                                            if (_10815)
                                            {
                                                bool _10821 = _10596.y > 0.0;
                                                float _16128;
                                                if (_10821)
                                                {
                                                    _16128 = _10596.z;
                                                }
                                                else
                                                {
                                                    _16128 = -_10596.z;
                                                }
                                                _16137 = _10821 ? 2 : 3;
                                                _16132 = _10772;
                                                _16127 = _16128;
                                                _16122 = _10596.x;
                                            }
                                            else
                                            {
                                                bool _10839 = _10596.z > 0.0;
                                                float _16124;
                                                if (_10839)
                                                {
                                                    _16124 = _10596.x;
                                                }
                                                else
                                                {
                                                    _16124 = -_10596.x;
                                                }
                                                _16137 = _10839 ? 4 : 5;
                                                _16132 = _10768.z;
                                                _16127 = -_10596.y;
                                                _16122 = _16124;
                                            }
                                            _16135 = _16137;
                                            _16130 = _16132;
                                            _16125 = _16127;
                                            _16120 = _16122;
                                        }
                                        float2 _10864 = (float2(_16120, _16125) / float2(2.0 * _16130)) + float2(0.5);
                                        _10864.y = 1.0 - _10864.y;
                                        float3 _10620 = float3(fast::clamp(_10459 + (_10864 * float2(0.03125)), _10524, _10530), _10509);
                                        float _16140;
                                        do
                                        {
                                            if (_16135 == 0)
                                            {
                                                _16140 = _2195.sample_compare(_2195Smplr, _10620.xy, _10509);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16135 == 1)
                                                {
                                                    _16140 = _2206.sample_compare(_2206Smplr, _10620.xy, _10509);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16135 == 2)
                                                    {
                                                        _16140 = _2217.sample_compare(_2217Smplr, _10620.xy, _10509);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16135 == 3)
                                                        {
                                                            _16140 = _2228.sample_compare(_2228Smplr, _10620.xy, _10509);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16135 == 4)
                                                            {
                                                                _16140 = _2239.sample_compare(_2239Smplr, _10620.xy, _10509);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16140 = _2246.sample_compare(_2246Smplr, _10620.xy, _10509);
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
                                        _10624 = _16119 + _16140;
                                    }
                                    _16157 = _16119 / float(_10550);
                                    break;
                                } while(false);
                                if (_16157 <= 0.0)
                                {
                                    _16252 = _15811;
                                    _16251 = _15808;
                                    break;
                                }
                                _16252 = _15811 + ((_10389 * _16099) * _16157);
                                _16251 = _15808 + (((_10389 * _16157) * _15381.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10289 + _3487), _15795)), _15794.w));
                                break;
                            } while(false);
                            _17168 = _16252;
                            _17167 = _16251;
                        }
                        else
                        {
                            _17168 = _15811;
                            _17167 = _15808;
                        }
                    }
                    float3 _15862;
                    do
                    {
                        float4 _11040 = _1458.sample(_1458Smplr, _3482._m7);
                        float3 _11048 = ((_11040.xyz * 2.0) - float3(1.0)) * _336._m15;
                        float _10966 = length(_11048);
                        if (_10966 == 0.0)
                        {
                            _15862 = _15811;
                            break;
                        }
                        float _10992 = _10966 * ((dot(_3482._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _11048)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10992 == 0.0)
                        {
                            _15862 = _15811;
                            break;
                        }
                        float3 _11008 = (_3482._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                        float3 _11063 = floor(_11008);
                        float3 _11066 = _11008 - _11063;
                        float3 _11074 = (_11066 * _11066) * (float3(3.0) - (_11066 * 2.0));
                        float3 _11148 = fract(_11063 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11157 = _11148 + float3(dot(_11148, _11148.yxz + float3(19.1900005340576171875)));
                        float _11159 = _11157.x;
                        float _11161 = _11157.y;
                        float _11164 = _11157.z;
                        float3 _11191 = fract((_11063 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11200 = _11191 + float3(dot(_11191, _11191.yxz + float3(19.1900005340576171875)));
                        float _11202 = _11200.x;
                        float _11204 = _11200.y;
                        float _11207 = _11200.z;
                        float _11088 = _11074.x;
                        float3 _11234 = fract((_11063 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11243 = _11234 + float3(dot(_11234, _11234.yxz + float3(19.1900005340576171875)));
                        float _11245 = _11243.x;
                        float _11247 = _11243.y;
                        float _11250 = _11243.z;
                        float3 _11277 = fract((_11063 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11286 = _11277 + float3(dot(_11277, _11277.yxz + float3(19.1900005340576171875)));
                        float _11288 = _11286.x;
                        float _11290 = _11286.y;
                        float _11293 = _11286.z;
                        float _11106 = _11074.z;
                        float3 _11320 = fract((_11063 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11329 = _11320 + float3(dot(_11320, _11320.yxz + float3(19.1900005340576171875)));
                        float _11331 = _11329.x;
                        float _11333 = _11329.y;
                        float _11336 = _11329.z;
                        float3 _11363 = fract((_11063 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11372 = _11363 + float3(dot(_11363, _11363.yxz + float3(19.1900005340576171875)));
                        float _11374 = _11372.x;
                        float _11376 = _11372.y;
                        float _11379 = _11372.z;
                        float3 _11406 = fract((_11063 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11415 = _11406 + float3(dot(_11406, _11406.yxz + float3(19.1900005340576171875)));
                        float _11417 = _11415.x;
                        float _11419 = _11415.y;
                        float _11422 = _11415.z;
                        float3 _11449 = fract((_11063 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11458 = _11449 + float3(dot(_11449, _11449.yxz + float3(19.1900005340576171875)));
                        float _11460 = _11458.x;
                        float _11462 = _11458.y;
                        float _11465 = _11458.z;
                        float _11143 = mix(mix(mix(dot(_11066, float3(-1.0) + (fract(float3((_11159 + _11161) * _11164, (_11159 + _11164) * _11161, (_11161 + _11164) * _11159)) * 2.0)), dot(_11066 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11202 + _11204) * _11207, (_11202 + _11207) * _11204, (_11204 + _11207) * _11202)) * 2.0)), _11088), mix(dot(_11066 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11245 + _11247) * _11250, (_11245 + _11250) * _11247, (_11247 + _11250) * _11245)) * 2.0)), dot(_11066 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11288 + _11290) * _11293, (_11288 + _11293) * _11290, (_11290 + _11293) * _11288)) * 2.0)), _11088), _11106), mix(mix(dot(_11066 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11331 + _11333) * _11336, (_11331 + _11336) * _11333, (_11333 + _11336) * _11331)) * 2.0)), dot(_11066 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11374 + _11376) * _11379, (_11374 + _11379) * _11376, (_11376 + _11379) * _11374)) * 2.0)), _11088), mix(dot(_11066 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11417 + _11419) * _11422, (_11417 + _11422) * _11419, (_11419 + _11422) * _11417)) * 2.0)), dot(_11066 - float3(1.0), float3(-1.0) + (fract(float3((_11460 + _11462) * _11465, (_11460 + _11465) * _11462, (_11462 + _11465) * _11460)) * 2.0)), _11088), _11106), _11074.y);
                        _15862 = _15811 + fast::max(float3(0.0), ((_9372 + _15811) * _10992) * fast::clamp(powr(1.019999980926513671875 - abs(_11143), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11510 = (_1039._m7 & 112) != int(0u);
                    bool _11514 = (_1039._m7 & 8) != int(0u);
                    bool _11517 = _1039._m14 != 0;
                    float3 _15864;
                    float3 _15865;
                    _15865 = _15862;
                    _15864 = _15808;
                    float3 _17181;
                    float3 _17182;
                    float _17327;
                    float _16012;
                    for (int _15863 = 0; _15863 < _336._m27; _16012 = _17327, _15865 = _17182, _15864 = _17181, _15863++)
                    {
                        float3 _11537 = fast::normalize(_336._m2 * float4(_336._m29[_15863]._m0.xyz, 0.0)).xyz;
                        float _11541 = dot(_11537, _15795);
                        float _15980;
                        if ((_11510 || _11514) || _11517)
                        {
                            _15980 = abs(_11541);
                        }
                        else
                        {
                            _15980 = fast::max(0.0, _11541);
                        }
                        if (_15980 <= 0.0)
                        {
                            _17327 = _16012;
                            _17182 = _15865;
                            _17181 = _15864;
                            continue;
                        }
                        float _16028;
                        if (_336._m29[_15863]._m5 > 0.0)
                        {
                            float _11656 = mix(1.0, _1650.sample(_1650Smplr, (((_3482._m0.xy + (_336._m41.xy * (_336._m41.z - _3482._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15863]._m5 * fast::clamp(1.0 - ((_3482._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                            if (_11656 <= 0.0)
                            {
                                _17327 = _16012;
                                _17182 = _15865;
                                _17181 = _15864;
                                continue;
                            }
                            _16028 = _11656;
                        }
                        else
                        {
                            _16028 = 1.0;
                        }
                        float _16007;
                        do
                        {
                            if (_336._m29[_15863]._m3 == 0)
                            {
                                _16007 = 1.0;
                                break;
                            }
                            float2 _11708 = float2(1.0) / float2(int3(_1765.get_width(), _1765.get_height(), _1765.get_array_size()).xy);
                            bool _15999;
                            float _16008;
                            int _15983 = 0;
                            for (;;)
                            {
                                if (_15983 < _336._m29[_15863]._m3)
                                {
                                    int _11791 = _15983 / 4;
                                    int _11793 = spvSMod(_15983, 4);
                                    float4 _11809 = _336._m29[_15863]._m7[_15983] * float4(_3482._m0 + (_9318 * _336._m29[_15863]._m2[_11791][_11793]), 1.0);
                                    float _11812 = _11809.x * 0.5;
                                    float _11813 = _11812 + 0.5;
                                    float _11816 = _11809.y * 0.5;
                                    float _11817 = 0.5 - _11816;
                                    float _11819 = _11809.z;
                                    float3 _11820 = float3(_11813, _11817, _11819);
                                    float _11836 = _11708.x * 2.0;
                                    float _11837 = fast::min(fast::min(_11813, _11817), fast::min(0.5 - _11812, _11816 + 0.5)) - _11836;
                                    if ((isunordered(_11837, 0.0) || _11837 < 0.0))
                                    {
                                        _15983++;
                                        continue;
                                    }
                                    float _11885 = float(_336._m29[_15863]._m4 + _15983);
                                    int _15984;
                                    float _15985;
                                    _15985 = 0.0;
                                    _15984 = -1;
                                    float _16006;
                                    for (; _15984 <= 1; _15985 = _16006, _15984++)
                                    {
                                        _16006 = _15985;
                                        for (int _16004 = -1; _16004 <= 1; )
                                        {
                                            float4 _11912 = float4(_11820.xy + (float2(float(_15984), float(_16004)) * _11708), _11885, _11819);
                                            _16006 += _1765.sample_compare(_1765Smplr, _11912.xy, uint(rint(_11912.z)), _11819);
                                            _16004++;
                                            continue;
                                        }
                                    }
                                    float _11926 = _15985 * 0.111111111938953399658203125;
                                    int _11857 = _15983 + 1;
                                    bool _11863 = _336._m29[_15863]._m6 > 0.0;
                                    float _15986;
                                    if ((_11857 == _336._m29[_15863]._m3) && _11863)
                                    {
                                        _15986 = mix(1.0, _11926, fast::clamp(_11837 / _336._m29[_15863]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15986 = _11926;
                                    }
                                    float _11733 = _11837 * 10.0;
                                    bool _11735 = _11733 < 1.0;
                                    bool _11742;
                                    if (_11735)
                                    {
                                        _11742 = _11857 < _336._m29[_15863]._m3;
                                    }
                                    else
                                    {
                                        _11742 = _11735;
                                    }
                                    float _15996;
                                    if (_11742)
                                    {
                                        float4 _11951 = _336._m29[_15863]._m7[_11857] * float4(_3482._m0 + (_9318 * _336._m29[_15863]._m2[_11857 / 4][spvSMod(_11857, 4)]), 1.0);
                                        float _11954 = _11951.x * 0.5;
                                        float _11955 = _11954 + 0.5;
                                        float _11958 = _11951.y * 0.5;
                                        float _11959 = 0.5 - _11958;
                                        float _11961 = _11951.z;
                                        float3 _11962 = float3(_11955, _11959, _11961);
                                        float _11979 = fast::min(fast::min(_11955, _11959), fast::min(0.5 - _11954, _11958 + 0.5)) - _11836;
                                        float _15997;
                                        if (_11979 >= 0.0)
                                        {
                                            float _12027 = float(_336._m29[_15863]._m4 + _11857);
                                            int _15991;
                                            float _15992;
                                            _15992 = 0.0;
                                            _15991 = -1;
                                            float _16003;
                                            for (; _15991 <= 1; _15992 = _16003, _15991++)
                                            {
                                                _16003 = _15992;
                                                for (int _16001 = -1; _16001 <= 1; )
                                                {
                                                    float4 _12054 = float4(_11962.xy + (float2(float(_15991), float(_16001)) * _11708), _12027, _11961);
                                                    _16003 += _1765.sample_compare(_1765Smplr, _12054.xy, uint(rint(_12054.z)), _11961);
                                                    _16001++;
                                                    continue;
                                                }
                                            }
                                            float _12068 = _15992 * 0.111111111938953399658203125;
                                            float _15993;
                                            if (((_15983 + 2) == _336._m29[_15863]._m3) && _11863)
                                            {
                                                _15993 = mix(1.0, _12068, fast::clamp(_11979 / _336._m29[_15863]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15993 = _12068;
                                            }
                                            _15997 = mix(_15993, _15986, _11733);
                                        }
                                        else
                                        {
                                            float _15998;
                                            if (_11863)
                                            {
                                                _15998 = mix(1.0, _15986, _11733);
                                            }
                                            else
                                            {
                                                _15998 = _15986;
                                            }
                                            _15997 = _15998;
                                        }
                                        _15996 = _15997;
                                    }
                                    else
                                    {
                                        _15996 = _15986;
                                    }
                                    _16008 = _15996;
                                    _15999 = true;
                                    break;
                                }
                                else
                                {
                                    _16008 = _16012;
                                    _15999 = false;
                                    break;
                                }
                            }
                            if (_15999)
                            {
                                _16007 = _16008;
                                break;
                            }
                            _16007 = 1.0;
                            break;
                        } while(false);
                        float _11583 = _16028 * _16007;
                        if (_11583 <= 0.0)
                        {
                            _17327 = _16007;
                            _17182 = _15865;
                            _17181 = _15864;
                            continue;
                        }
                        float3 _12088 = (_336._m29[_15863]._m1.xyz * _336._m29[_15863]._m1.w) * _336._m13;
                        float3 _12101 = powr(fast::max(mix(float3(dot(_12088, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12088, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17327 = _16007;
                        _17182 = _15865 + ((_12101 * _15980) * _11583);
                        _17181 = _15864 + (((_12101 * _11583) * _15381.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11537 + _3487), _15795)), _15794.w));
                    }
                    _15872 = _15864;
                    _15867 = _15865;
                    _15866 = _9372;
                }
                else
                {
                    _15872 = float3(0.0);
                    _15867 = float3(0.0);
                    _15866 = float3(0.0);
                }
                float3 _15881;
                float3 _15882;
                float3 _15883;
                if (_8901 > 0.0)
                {
                    float3 _8939 = float3(_8901);
                    bool _12153;
                    if (_3502)
                    {
                        _12153 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _12153 = _3502;
                    }
                    float3 _12156 = fast::normalize(_3482._m1);
                    float3 _15869;
                    _15869 = float3(0.0);
                    float3 _17183;
                    for (int _15868 = 0; _15868 < _336._m27; _15869 = _17183, _15868++)
                    {
                        float _12169 = dot(_336._m29[_15868]._m0.xyz, _12156);
                        float _15958;
                        if (_12153)
                        {
                            _15958 = fast::max(0.0, _12169);
                        }
                        else
                        {
                            _15958 = abs(_12169);
                        }
                        if (_15958 <= 0.0)
                        {
                            _17183 = _15869;
                            continue;
                        }
                        float _15960;
                        if (_336._m29[_15868]._m5 > 0.0)
                        {
                            _15960 = mix(1.0, _1650.sample(_1650Smplr, (((_3482._m0.xy + (_336._m41.xy * (_336._m41.z - _3482._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15868]._m5 * fast::clamp(1.0 - ((_3482._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15960 = 1.0;
                        }
                        float _15973;
                        if (_15960 > 0.0)
                        {
                            float _15963;
                            do
                            {
                                int _12285 = _336._m29[_15868]._m3 - 1;
                                if (_12285 < 0)
                                {
                                    _15963 = 1.0;
                                    break;
                                }
                                float4 _12366 = _336._m29[_15868]._m7[_12285] * float4(_3482._m0 + (_12156 * _336._m29[_15868]._m2[_12285 / 4][spvSMod(_12285, 4)]), 1.0);
                                float _12369 = _12366.x * 0.5;
                                float _12370 = _12369 + 0.5;
                                float _12373 = _12366.y * 0.5;
                                float _12374 = 0.5 - _12373;
                                float _12376 = _12366.z;
                                float _12394 = fast::min(fast::min(_12370, _12374), fast::min(0.5 - _12369, _12373 + 0.5)) - ((float2(1.0) / float2(int3(_1765.get_width(), _1765.get_height(), _1765.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12394, 0.0) || _12394 < 0.0))
                                {
                                    _15963 = 1.0;
                                    break;
                                }
                                float4 _12321 = float4(_12370, _12374, float(_336._m29[_15868]._m4 + _12285), _12376);
                                float _12323 = _1765.sample_compare(_1765Smplr, _12321.xy, uint(rint(_12321.z)), _12376);
                                float _15962;
                                if (_336._m29[_15868]._m6 > 0.0)
                                {
                                    _15962 = mix(1.0, _12323, fast::clamp(_12394 / _336._m29[_15868]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15962 = _12323;
                                }
                                _15963 = _15962;
                                break;
                            } while(false);
                            _15973 = _15960 * _15963;
                        }
                        else
                        {
                            _15973 = _15960;
                        }
                        float3 _12416 = (_336._m29[_15868]._m1.xyz * _336._m29[_15868]._m1.w) * _336._m13;
                        _17183 = _15869 + ((powr(fast::max(mix(float3(dot(_12416, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12416, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15958) * _15973);
                    }
                    _15883 = mix(_15866, _3482._m9, _8939);
                    _15882 = mix(_15867, _3482._m10 + _15869, _8939);
                    _15881 = _15872 * (1.0 - _8901);
                }
                else
                {
                    _15883 = _15866;
                    _15882 = _15867;
                    _15881 = _15872;
                }
                float4 _3778 = out.m_3476;
                float3 _12450 = powr(fast::max((powr(fast::max(_3778.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15883 * (1.0 - (in.m_3424 * _336._m16))) + _15882, float3(_1039._m19))) + (_15881 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3476.x = _12450.x;
                out.m_3476.y = _12450.y;
                out.m_3476.z = _12450.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _3804 = out.m_3476;
                float3 _3806 = _3804.xyz + (_15666.xyz * _1039._m20);
                out.m_3476.x = _3806.x;
                out.m_3476.y = _3806.y;
                out.m_3476.z = _3806.z;
            }
            float4 _3814 = out.m_3476;
            float4 _15956;
            do
            {
                float _12578 = _336._m6.w * _336._m34;
                float3 _12652 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _12653 = -_12652;
                float _12605 = _12653.z;
                float _12609 = fast::min(_12605, _3482._m0.z);
                float _12613 = fast::max(_12605, _3482._m0.z);
                float _12616 = _12613 - _12609;
                float _15933;
                if (_12616 > 1.0)
                {
                    _15933 = ((fast::min(_12613, _336._m35) - fast::min(_12609, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_12609, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_12613, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _12616;
                }
                else
                {
                    _15933 = exp((-fast::max((0.5 * (_12609 + _12613)) - _336._m35, 0.0)) / _336._m37);
                }
                float _12592 = _12578 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3492 * mix(_15933, 1.0, _336._m36));
                float _15938;
                do
                {
                    if (_336._m6.w <= 0.0)
                    {
                        _15938 = 0.0;
                        break;
                    }
                    float _15934;
                    do
                    {
                        if (_336._m28.y <= 0.0)
                        {
                            _15934 = 0.0;
                            break;
                        }
                        _15934 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_12653, _3482._m0));
                        break;
                    } while(false);
                    float _15937;
                    do
                    {
                        if (_336._m7.w <= 0.0)
                        {
                            _15937 = 0.0;
                            break;
                        }
                        float _15936;
                        _15936 = 0.0;
                        for (int _15935 = 0; _15935 < 16; )
                        {
                            float2 _12820 = mix(_12653.xy, _3482._m0.xy, float2((float(_15935) + 0.5) * 0.0625));
                            float2 _12831 = fast::min(_12820 - _336._m8.xy, _336._m8.zw - _12820);
                            _15936 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_12831.x, _12831.y)));
                            _15935++;
                            continue;
                        }
                        _15937 = 1.0 - exp(-(((_15936 * 0.375) * distance(_12653.xy, _3482._m0.xy)) / _336._m7.w));
                        break;
                    } while(false);
                    _15938 = _336._m6.w * fast::max(_15934, _15937);
                    break;
                } while(false);
                float _15945;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _15945 = 1.0 - smoothstep(_1039._m24, _1039._m25, _3492);
                }
                else
                {
                    _15945 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _12492 = mix(_3814.xyz, _336._m6.xyz, float3(_12592));
                    float4 _15617;
                    _15617.x = _12492.x;
                    _15617.y = _12492.y;
                    _15617.z = _12492.z;
                    float3 _12871 = fast::normalize(_3482._m0 + _12652);
                    float4 _12905 = _909.sample(_909Smplr, float3(-_12871.x, _12871.yz));
                    float _12928 = fast::max(dot(_12871, _336._m31.xyz), 0.0);
                    float _12932 = 1.0 - abs(_12871.z);
                    float _15951;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15951 = 0.0;
                            break;
                        }
                        float3 _12987 = fast::normalize(_12871);
                        float _12989 = _12987.z;
                        float _15950;
                        if (_12989 > 0.0)
                        {
                            _15950 = fast::clamp((fast::max(_336._m35 - _12605, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12605, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_12989 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15950 = 1.0;
                        }
                        _15951 = (_12578 * (1.0 - smoothstep(0.0, _336._m7.z, _12989))) * mix(_15950, 1.0, _336._m36);
                        break;
                    } while(false);
                    _15956 = float4(mix(_15617.xyz, mix((_12905.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_12928 * _12928) * _12928) * _12928) * _12932) * _12932) + (0.5 * powr(_12928, 64.0)))), _336._m6.xyz, float3(fast::max(_15951, _336._m6.w * _336._m30.w))), float3(_15938)), _3814.w * _15945);
                    break;
                }
                float4 _15957;
                if (_1039._m26 < 0.0)
                {
                    float3 _12529 = mix(_3814.xyz, _336._m6.xyz, float3(_12592));
                    float4 _15639 = _3814;
                    _15639.x = _12529.x;
                    _15639.y = _12529.y;
                    _15639.z = _12529.z;
                    float3 _13072 = fast::normalize(_3482._m0 + _12652);
                    float4 _13106 = _909.sample(_909Smplr, float3(-_13072.x, _13072.yz));
                    float _13129 = fast::max(dot(_13072, _336._m31.xyz), 0.0);
                    float _13133 = 1.0 - abs(_13072.z);
                    float _15947;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15947 = 0.0;
                            break;
                        }
                        float3 _13188 = fast::normalize(_13072);
                        float _13190 = _13188.z;
                        float _15946;
                        if (_13190 > 0.0)
                        {
                            _15946 = fast::clamp((fast::max(_336._m35 - _12605, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12605, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13190 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15946 = 1.0;
                        }
                        _15947 = (_12578 * (1.0 - smoothstep(0.0, _336._m7.z, _13190))) * mix(_15946, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _12542 = mix(_15639.xyz, mix((_13106.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13129 * _13129) * _13129) * _13129) * _13133) * _13133) + (0.5 * powr(_13129, 64.0)))), _336._m6.xyz, float3(fast::max(_15947, _336._m6.w * _336._m30.w))), float3(_15938));
                    float4 _15652 = _15639;
                    _15652.x = _12542.x;
                    _15652.y = _12542.y;
                    _15652.z = _12542.z;
                    _15957 = _15652;
                }
                else
                {
                    _15957 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _3814, float4(((1.0 - _12592) * (1.0 - _15938)) * _15945));
                }
                _15956 = _15957;
                break;
            } while(false);
            out.m_3476 = _15956;
        }
        if (_336._m26 == 1)
        {
            float3 _16667;
            do
            {
                int3 _13317 = clamp(int3(floor(((_3482._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                int _13344 = (((((_13317.z * int(_336._m5._m3.y)) + _13317.y) * int(_336._m5._m3.x)) + _13317.x) * 2) + 1;
                if (_1384._m0[_13344] < 3)
                {
                    _16667 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1384._m0[_13344] < 6)
                    {
                        _16667 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1384._m0[_13344] < 9)
                        {
                            _16667 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16667 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3476.x = _16667.x;
            out.m_3476.y = _16667.y;
            out.m_3476.z = _16667.z;
        }
        break;
    } while(false);
    return out;
}


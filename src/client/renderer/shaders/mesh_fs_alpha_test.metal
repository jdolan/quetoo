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
    float _m31;
    int _m32;
    float4 _m33[2];
    float4 _m34[3];
};

struct _1387
{
    int _m0[1];
};

struct _1404
{
    int _m0[1];
};

struct _2848
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2850
{
    int _m0;
    _2848 _m1[1];
};

struct _2880
{
    int _m0;
    _2848 _m1[1];
};

struct _2887
{
    uint4 _m0[4];
    float _m1;
};

constant float _15714 = {};
constant float3 _15723 = {};
constant float4 _15748 = {};
constant float4 _17650 = {};

constant spvUnsafeArray<float2, 16> _2467 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3486 [[color(0)]];
    float m_3442 [[color(1)]];
};

struct main0_in
{
    float3 m_3492_m0 [[user(locn0)]];
    float3 m_3492_m1 [[user(locn1)]];
    float3 m_3492_m2 [[user(locn2)]];
    float3 m_3492_m3 [[user(locn3)]];
    float3 m_3492_m4 [[user(locn4)]];
    float3 m_3492_m5 [[user(locn5)]];
    float2 m_3492_m6 [[user(locn6)]];
    float3 m_3492_m7 [[user(locn7)]];
    float4 m_3492_m8 [[user(locn8)]];
    float3 m_3492_m9 [[user(locn9)]];
    float3 m_3492_m10 [[user(locn10)]];
    float m_3492_m11 [[user(locn11)]];
    float m_3300 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _334& _336 [[buffer(0)]], constant _2887& _2889 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _2850& _2852 [[buffer(3)]], const device _2880& _2882 [[buffer(4)]], const device _1387& _1389 [[buffer(5)]], const device _1404& _1406 [[buffer(6)]], texture2d_array<float> _1014 [[texture(0)]], depth2d<float> _2200 [[texture(1)]], depth2d<float> _2211 [[texture(2)]], depth2d<float> _2222 [[texture(3)]], depth2d<float> _2233 [[texture(4)]], depth2d<float> _2244 [[texture(5)]], depth2d<float> _2251 [[texture(6)]], texture3d<float> _1463 [[texture(7)]], texture3d<float> _1478 [[texture(8)]], texturecube<float> _909 [[texture(9)]], texture2d<float> _1176 [[texture(10)]], texture2d<float> _1180 [[texture(11)]], depth2d_array<float> _1770 [[texture(12)]], texture2d<float> _1655 [[texture(13)]], sampler _1014Smplr [[sampler(0)]], sampler _2200Smplr [[sampler(1)]], sampler _2211Smplr [[sampler(2)]], sampler _2222Smplr [[sampler(3)]], sampler _2233Smplr [[sampler(4)]], sampler _2244Smplr [[sampler(5)]], sampler _2251Smplr [[sampler(6)]], sampler _1463Smplr [[sampler(7)]], sampler _1478Smplr [[sampler(8)]], sampler _909Smplr [[sampler(9)]], sampler _1176Smplr [[sampler(10)]], sampler _1180Smplr [[sampler(11)]], sampler _1770Smplr [[sampler(12)]], sampler _1655Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3492 = {};
    _3492._m0 = in.m_3492_m0;
    _3492._m1 = in.m_3492_m1;
    _3492._m2 = in.m_3492_m2;
    _3492._m3 = in.m_3492_m3;
    _3492._m4 = in.m_3492_m4;
    _3492._m5 = in.m_3492_m5;
    _3492._m6 = in.m_3492_m6;
    _3492._m7 = in.m_3492_m7;
    _3492._m8 = in.m_3492_m8;
    _3492._m9 = in.m_3492_m9;
    _3492._m10 = in.m_3492_m10;
    _3492._m11 = in.m_3492_m11;
    do
    {
        out.m_3442 = gl_FragCoord.z;
        bool _3449 = _2889._m1 > 0.0;
        bool _3459;
        if (_3449)
        {
            _3459 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2889._m1;
        }
        else
        {
            _3459 = _3449;
        }
        if (_3459)
        {
            discard_fragment();
        }
        bool _3465 = _2889._m1 < 0.0;
        bool _3476;
        if (_3465)
        {
            _3476 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2889._m1);
        }
        else
        {
            _3476 = _3465;
        }
        if (_3476)
        {
            discard_fragment();
        }
        if (_336._m25 != 0)
        {
            out.m_3486 = float4(1.0);
            break;
        }
        float3 _3497 = fast::normalize(-_3492._m2);
        float _3502 = length(_3492._m2);
        bool _3512 = _1039._m14 == 0;
        if (_3512)
        {
            float3 _3967 = float3(_3492._m6, 0.0);
            float4 _3968 = _1014.sample(_1014Smplr, _3967.xy, uint(rint(_3967.z)));
            if ((_1039._m7 & 1024) == 1024)
            {
                if (_3968.w < _1039._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16492;
            do
            {
                if (int3(_1014.get_width(), _1014.get_height(), _1014.get_array_size()).z < 4)
                {
                    _16492 = float4(0.0);
                    break;
                }
                float3 _3985 = float3(_3492._m6, 3.0);
                _16492 = _1014.sample(_1014Smplr, _3985.xy, uint(rint(_3985.z)));
                break;
            } while(false);
            float3 _3547 = _3968.xyz * (1.0 - _16492.w);
            _3968.x = _3547.x;
            _3968.y = _3547.y;
            _3968.z = _3547.z;
            float3 _3566 = _3968.xyz + ((_1039._m34[0] * _16492.x).xyz * _16492.w);
            float4 _15083 = _3968;
            _15083.x = _3566.x;
            _15083.y = _3566.y;
            _15083.z = _3566.z;
            float3 _3585 = _15083.xyz + ((_1039._m34[1] * _16492.y).xyz * _16492.w);
            float4 _15091 = _15083;
            _15091.x = _3585.x;
            _15091.y = _3585.y;
            _15091.z = _3585.z;
            float3 _3604 = _15091.xyz + ((_1039._m34[2] * _16492.z).xyz * _16492.w);
            float4 _15099 = _15091;
            _15099.x = _3604.x;
            _15099.y = _3604.y;
            _15099.z = _3604.z;
            float4 _16497;
            if (_336._m26 == 2)
            {
                float3 _16495;
                do
                {
                    int3 _4048 = clamp(int3(floor(((_3492._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4075 = (((((_4048.z * int(_336._m5._m3.y)) + _4048.y) * int(_336._m5._m3.x)) + _4048.x) * 2) + 1;
                    if (_1389._m0[_4075] < 3)
                    {
                        _16495 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_4075] < 6)
                        {
                            _16495 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1389._m0[_4075] < 9)
                            {
                                _16495 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16495 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3997 = _16495 * (0.5 + dot(_15099.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15108 = _15099;
                _15108.x = _3997.x;
                _15108.y = _3997.y;
                _15108.z = _3997.z;
                _16497 = _15108;
            }
            else
            {
                _16497 = _15099;
            }
            out.m_3486 = _16497 * _3492._m8;
            float _4112 = fast::clamp((_3502 - _336._m17) * 0.0078125, 0.0, 1.0);
            float3 _16635;
            float3 _16636;
            float3 _16641;
            float4 _16656;
            float3 _16660;
            if (_4112 < 1.0)
            {
                float4 _16563;
                float3 _16564;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _16564 = fast::normalize(_3492._m3);
                    _16563 = float4(_16497.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _4244 = float3(_3492._m6, 1.0);
                    float3 _4255 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _4280 = float3(_3492._m6, 2.0);
                    float4 _4281 = _1014.sample(_1014Smplr, _4280.xy, uint(rint(_4280.z)));
                    float3 _4286 = _4281.xyz * _1039._m10;
                    float4 _15114;
                    _15114.x = _4286.x;
                    _15114.y = _4286.y;
                    _15114.z = _4286.z;
                    float2 _4313;
                    _4313.x = _1014.calculate_clamped_lod(_1014Smplr, _3492._m6);
                    _4313.y = _1014.calculate_unclamped_lod(_1014Smplr, _3492._m6);
                    float _4335 = powr(1.0 + (_1039._m11 * _4281.w), 4.0);
                    _16564 = fast::normalize(float3x3(_3492._m4, _3492._m5, _3492._m3) * (((_1014.sample(_1014Smplr, _4244.xy, uint(rint(_4244.z))).xyz * 2.0) - float3(1.0)) * _4255));
                    _16563 = float4(_15114.xyz * powr((_4335 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4335 * fast::min(1.0 / (1.0 + (_4335 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4244.xy, uint(rint(_4244.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4255), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4335 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4244.xy, uint(rint(_4244.z)), level(fast::max(1.0, _4313.x))).xyz * 2.0) - float3(1.0)) * _4255), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4406 = powr(fast::max(_16563.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15129 = _16563;
                _15129.x = _4406.x;
                _15129.y = _4406.y;
                _15129.z = _4406.z;
                float _4414 = fract(sin(dot(_3492._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4124 = sin(_4414);
                float _4126 = cos(_4414);
                float3 _4529 = fast::normalize(_3492._m1);
                float _4550 = 0.5 * _4529.z;
                float4 _4588 = _1478.sample(_1478Smplr, _3492._m7);
                float4 _4595 = _1478.sample(_1478Smplr, _3492._m7);
                float _4560 = fast::max(0.25, _4588.y) * (1.0 - (_4595.x * _336._m16));
                float3 _16566;
                _16566 = float3(0.0);
                for (int _16565 = 0; _16565 < _336._m27; )
                {
                    float3 _4648 = (_336._m29[_16565]._m1.xyz * _336._m29[_16565]._m1.w) * _336._m13;
                    _16566 += (powr(fast::max(mix(float3(dot(_4648, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4648, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16565]._m0.z, 0.0));
                    _16565++;
                    continue;
                }
                float3 _4583 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _4529, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _4560, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4550)) + (((_16566 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4560), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4550));
                float3 _16578;
                float3 _16581;
                if (_336._m23 == 0)
                {
                    int3 _4689 = clamp(int3(floor(((_3492._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4710 = ((((_4689.z * int(_336._m5._m3.y)) + _4689.y) * int(_336._m5._m3.x)) + _4689.x) * 2;
                    int _4716 = _4710 + 1;
                    float3 _16579;
                    float3 _16582;
                    _16582 = float3(0.0);
                    _16579 = float3(0.0);
                    float3 _17189;
                    float3 _17190;
                    for (int _16567 = 0; _16567 < _1389._m0[_4716]; _16582 = _17190, _16579 = _17189, _16567++)
                    {
                        int _4459 = _1389._m0[_4710] + _16567;
                        do
                        {
                            float3 _4753 = _2852._m1[_1406._m0[_4459]]._m0.xyz - _3492._m0;
                            float _4762 = fast::clamp(1.0 - (length(_4753) / _2852._m1[_1406._m0[_4459]]._m0.w), 0.0, 1.0);
                            if (_4762 <= 0.0)
                            {
                                _17190 = _16582;
                                _17189 = _16579;
                                break;
                            }
                            float3 _4776 = fast::normalize(_336._m2 * float4(_4753, 0.0)).xyz;
                            float _4791 = dot(_4776, _16564);
                            float _17037;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _17037 = abs(_4791);
                            }
                            else
                            {
                                _17037 = fast::max(0.0, _4791);
                            }
                            if ((_4762 * _17037) <= 0.0)
                            {
                                _17190 = _16582;
                                _17189 = _16579;
                                break;
                            }
                            float3 _4863 = (_2852._m1[_1406._m0[_4459]]._m1.xyz * _2852._m1[_1406._m0[_4459]]._m1.w) * _336._m13;
                            float3 _4876 = powr(fast::max(mix(float3(dot(_4863, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4863, float3(_336._m14)) * _4762, float3(0.0)), float3(2.2000000476837158203125));
                            float _17095;
                            do
                            {
                                if (_2852._m1[_1406._m0[_4459]]._m2.x < 0.0)
                                {
                                    _17095 = 1.0;
                                    break;
                                }
                                float2 _4939 = float2(int2(_2200.get_width(), _2200.get_height()));
                                float2 _4946 = _2852._m1[_1406._m0[_4459]]._m2 / _4939;
                                float3 _4956 = _3492._m0 - _2852._m1[_1406._m0[_4459]]._m0.xyz;
                                float _4968 = ((_2852._m1[_1406._m0[_4459]]._m0.w * 3.0) * (length(_4956) / _2852._m1[_1406._m0[_4459]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4990 = (_3492._m0 + ((_3492._m1 * _4968) * (1.0 - fast::max(dot(_3492._m1, fast::normalize(-_4956)), 0.0)))) - _2852._m1[_1406._m0[_4459]]._m0.xyz;
                                float _4996 = length(_4990) / _2852._m1[_1406._m0[_4459]]._m0.w;
                                float3 _5127 = abs(_4990);
                                float _5129 = _5127.x;
                                float _5131 = _5127.y;
                                bool _5132 = _5129 >= _5131;
                                bool _5140;
                                if (_5132)
                                {
                                    _5140 = _5129 >= _5127.z;
                                }
                                else
                                {
                                    _5140 = _5132;
                                }
                                int _17040;
                                if (_5140)
                                {
                                    _17040 = (_4990.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5166 = _5131 >= _5129;
                                    bool _5174;
                                    if (_5166)
                                    {
                                        _5174 = _5131 >= _5127.z;
                                    }
                                    else
                                    {
                                        _5174 = _5166;
                                    }
                                    int _17042;
                                    if (_5174)
                                    {
                                        _17042 = (_4990.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17042 = (_4990.z > 0.0) ? 4 : 5;
                                    }
                                    _17040 = _17042;
                                }
                                float3 _17045;
                                float3 _17050;
                                if (_17040 == 0)
                                {
                                    _17050 = float3(0.0, -1.0, 0.0);
                                    _17045 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17046;
                                    float3 _17051;
                                    if (_17040 == 1)
                                    {
                                        _17051 = float3(0.0, -1.0, 0.0);
                                        _17046 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17047;
                                        float3 _17052;
                                        if (_17040 == 2)
                                        {
                                            _17052 = float3(0.0, 0.0, 1.0);
                                            _17047 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5238 = _17040 == 3;
                                            float3 _17048;
                                            if (_5238)
                                            {
                                                _17048 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17048 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17040 == 4));
                                            }
                                            _17052 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5238));
                                            _17047 = _17048;
                                        }
                                        _17051 = _17052;
                                        _17046 = _17047;
                                    }
                                    _17050 = _17051;
                                    _17045 = _17046;
                                }
                                float2 _5008 = float2(0.5) / _4939;
                                float2 _5011 = _4946 + _5008;
                                float2 _5017 = (_4946 + float2(0.03125)) - _5008;
                                float _5024 = _4762 * fast::clamp(1.0 - (_3502 * 0.00048828125), 0.0, 1.0);
                                int _17055;
                                if (_5024 > 0.300000011920928955078125)
                                {
                                    _17055 = 1;
                                }
                                else
                                {
                                    _17055 = (_5024 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5037 = max(1, (_336._m18 / _17055));
                                float _17057;
                                _17057 = 0.0;
                                float _5111;
                                for (int _17056 = 0; _17056 < _5037; _17057 = _5111, _17056++)
                                {
                                    float3 _5083 = _4990 + (((_17045 * ((_4126 * _2467[_17056].x) - (_4124 * _2467[_17056].y))) - (_17050 * ((_4124 * _2467[_17056].x) + (_4126 * _2467[_17056].y)))) * _4968);
                                    float3 _5255 = abs(_5083);
                                    float _5257 = _5255.x;
                                    float _5259 = _5255.y;
                                    bool _5260 = _5257 >= _5259;
                                    bool _5268;
                                    if (_5260)
                                    {
                                        _5268 = _5257 >= _5255.z;
                                    }
                                    else
                                    {
                                        _5268 = _5260;
                                    }
                                    float _17058;
                                    float _17063;
                                    float _17068;
                                    int _17073;
                                    if (_5268)
                                    {
                                        bool _5274 = _5083.x > 0.0;
                                        float _17059;
                                        if (_5274)
                                        {
                                            _17059 = -_5083.z;
                                        }
                                        else
                                        {
                                            _17059 = _5083.z;
                                        }
                                        _17073 = _5274 ? 0 : 1;
                                        _17068 = _5257;
                                        _17063 = -_5083.y;
                                        _17058 = _17059;
                                    }
                                    else
                                    {
                                        bool _5294 = _5259 >= _5257;
                                        bool _5302;
                                        if (_5294)
                                        {
                                            _5302 = _5259 >= _5255.z;
                                        }
                                        else
                                        {
                                            _5302 = _5294;
                                        }
                                        float _17060;
                                        float _17065;
                                        float _17070;
                                        int _17075;
                                        if (_5302)
                                        {
                                            bool _5308 = _5083.y > 0.0;
                                            float _17066;
                                            if (_5308)
                                            {
                                                _17066 = _5083.z;
                                            }
                                            else
                                            {
                                                _17066 = -_5083.z;
                                            }
                                            _17075 = _5308 ? 2 : 3;
                                            _17070 = _5259;
                                            _17065 = _17066;
                                            _17060 = _5083.x;
                                        }
                                        else
                                        {
                                            bool _5326 = _5083.z > 0.0;
                                            float _17062;
                                            if (_5326)
                                            {
                                                _17062 = _5083.x;
                                            }
                                            else
                                            {
                                                _17062 = -_5083.x;
                                            }
                                            _17075 = _5326 ? 4 : 5;
                                            _17070 = _5255.z;
                                            _17065 = -_5083.y;
                                            _17060 = _17062;
                                        }
                                        _17073 = _17075;
                                        _17068 = _17070;
                                        _17063 = _17065;
                                        _17058 = _17060;
                                    }
                                    float2 _5351 = (float2(_17058, _17063) / float2(2.0 * _17068)) + float2(0.5);
                                    _5351.y = 1.0 - _5351.y;
                                    float3 _5107 = float3(fast::clamp(_4946 + (_5351 * float2(0.03125)), _5011, _5017), _4996);
                                    float _17078;
                                    do
                                    {
                                        if (_17073 == 0)
                                        {
                                            _17078 = _2200.sample_compare(_2200Smplr, _5107.xy, _4996);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17073 == 1)
                                            {
                                                _17078 = _2211.sample_compare(_2211Smplr, _5107.xy, _4996);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17073 == 2)
                                                {
                                                    _17078 = _2222.sample_compare(_2222Smplr, _5107.xy, _4996);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17073 == 3)
                                                    {
                                                        _17078 = _2233.sample_compare(_2233Smplr, _5107.xy, _4996);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17073 == 4)
                                                        {
                                                            _17078 = _2244.sample_compare(_2244Smplr, _5107.xy, _4996);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17078 = _2251.sample_compare(_2251Smplr, _5107.xy, _4996);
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
                                    _5111 = _17057 + _17078;
                                }
                                _17095 = _17057 / float(_5037);
                                break;
                            } while(false);
                            if (_17095 <= 0.0)
                            {
                                _17190 = _16582;
                                _17189 = _16579;
                                break;
                            }
                            _17190 = _16582 + ((_4876 * _17037) * _17095);
                            _17189 = _16579 + (((_4876 * _17095) * _15129.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4776 + _3497), _16564)), _16563.w));
                            break;
                        } while(false);
                    }
                    _16581 = _16582;
                    _16578 = _16579;
                }
                else
                {
                    _16581 = float3(0.0);
                    _16578 = float3(0.0);
                }
                float3 _16577;
                float3 _16580;
                _16580 = _16581;
                _16577 = _16578;
                spvUnsafeArray<uint4, 4> _4427;
                float3 _17382;
                float3 _17383;
                for (int _16568 = 0; _16568 < _2882._m0; _16580 = _17383, _16577 = _17382, _16568++)
                {
                    _4427[0] = _2889._m0[0u];
                    _4427[1] = _2889._m0[1u];
                    _4427[2] = _2889._m0[2u];
                    _4427[3] = _2889._m0[3u];
                    if ((_4427[_16568 >> 7][(_16568 >> 5) & 3] & (1u << uint(_16568 & 31))) != 0u)
                    {
                        float3 _17009;
                        float3 _17010;
                        do
                        {
                            float3 _5477 = _2882._m1[_16568]._m0.xyz - _3492._m0;
                            float _5486 = fast::clamp(1.0 - (length(_5477) / _2882._m1[_16568]._m0.w), 0.0, 1.0);
                            if (_5486 <= 0.0)
                            {
                                _17010 = _16580;
                                _17009 = _16577;
                                break;
                            }
                            float3 _5500 = fast::normalize(_336._m2 * float4(_5477, 0.0)).xyz;
                            float _5515 = dot(_5500, _16564);
                            float _16857;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16857 = abs(_5515);
                            }
                            else
                            {
                                _16857 = fast::max(0.0, _5515);
                            }
                            if ((_5486 * _16857) <= 0.0)
                            {
                                _17010 = _16580;
                                _17009 = _16577;
                                break;
                            }
                            float3 _5587 = (_2882._m1[_16568]._m1.xyz * _2882._m1[_16568]._m1.w) * _336._m13;
                            float3 _5600 = powr(fast::max(mix(float3(dot(_5587, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5587, float3(_336._m14)) * _5486, float3(0.0)), float3(2.2000000476837158203125));
                            float _16915;
                            do
                            {
                                if (_2882._m1[_16568]._m2.x < 0.0)
                                {
                                    _16915 = 1.0;
                                    break;
                                }
                                float2 _5663 = float2(int2(_2200.get_width(), _2200.get_height()));
                                float2 _5670 = _2882._m1[_16568]._m2 / _5663;
                                float3 _5680 = _3492._m0 - _2882._m1[_16568]._m0.xyz;
                                float _5692 = ((_2882._m1[_16568]._m0.w * 3.0) * (length(_5680) / _2882._m1[_16568]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5714 = (_3492._m0 + ((_3492._m1 * _5692) * (1.0 - fast::max(dot(_3492._m1, fast::normalize(-_5680)), 0.0)))) - _2882._m1[_16568]._m0.xyz;
                                float _5720 = length(_5714) / _2882._m1[_16568]._m0.w;
                                float3 _5851 = abs(_5714);
                                float _5853 = _5851.x;
                                float _5855 = _5851.y;
                                bool _5856 = _5853 >= _5855;
                                bool _5864;
                                if (_5856)
                                {
                                    _5864 = _5853 >= _5851.z;
                                }
                                else
                                {
                                    _5864 = _5856;
                                }
                                int _16860;
                                if (_5864)
                                {
                                    _16860 = (_5714.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5890 = _5855 >= _5853;
                                    bool _5898;
                                    if (_5890)
                                    {
                                        _5898 = _5855 >= _5851.z;
                                    }
                                    else
                                    {
                                        _5898 = _5890;
                                    }
                                    int _16862;
                                    if (_5898)
                                    {
                                        _16862 = (_5714.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16862 = (_5714.z > 0.0) ? 4 : 5;
                                    }
                                    _16860 = _16862;
                                }
                                float3 _16865;
                                float3 _16870;
                                if (_16860 == 0)
                                {
                                    _16870 = float3(0.0, -1.0, 0.0);
                                    _16865 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16866;
                                    float3 _16871;
                                    if (_16860 == 1)
                                    {
                                        _16871 = float3(0.0, -1.0, 0.0);
                                        _16866 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16867;
                                        float3 _16872;
                                        if (_16860 == 2)
                                        {
                                            _16872 = float3(0.0, 0.0, 1.0);
                                            _16867 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5962 = _16860 == 3;
                                            float3 _16868;
                                            if (_5962)
                                            {
                                                _16868 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16868 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16860 == 4));
                                            }
                                            _16872 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5962));
                                            _16867 = _16868;
                                        }
                                        _16871 = _16872;
                                        _16866 = _16867;
                                    }
                                    _16870 = _16871;
                                    _16865 = _16866;
                                }
                                float2 _5732 = float2(0.5) / _5663;
                                float2 _5735 = _5670 + _5732;
                                float2 _5741 = (_5670 + float2(0.03125)) - _5732;
                                float _5748 = _5486 * fast::clamp(1.0 - (_3502 * 0.00048828125), 0.0, 1.0);
                                int _16875;
                                if (_5748 > 0.300000011920928955078125)
                                {
                                    _16875 = 1;
                                }
                                else
                                {
                                    _16875 = (_5748 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5761 = max(1, (_336._m18 / _16875));
                                float _16877;
                                _16877 = 0.0;
                                float _5835;
                                for (int _16876 = 0; _16876 < _5761; _16877 = _5835, _16876++)
                                {
                                    float3 _5807 = _5714 + (((_16865 * ((_4126 * _2467[_16876].x) - (_4124 * _2467[_16876].y))) - (_16870 * ((_4124 * _2467[_16876].x) + (_4126 * _2467[_16876].y)))) * _5692);
                                    float3 _5979 = abs(_5807);
                                    float _5981 = _5979.x;
                                    float _5983 = _5979.y;
                                    bool _5984 = _5981 >= _5983;
                                    bool _5992;
                                    if (_5984)
                                    {
                                        _5992 = _5981 >= _5979.z;
                                    }
                                    else
                                    {
                                        _5992 = _5984;
                                    }
                                    float _16878;
                                    float _16883;
                                    float _16888;
                                    int _16893;
                                    if (_5992)
                                    {
                                        bool _5998 = _5807.x > 0.0;
                                        float _16879;
                                        if (_5998)
                                        {
                                            _16879 = -_5807.z;
                                        }
                                        else
                                        {
                                            _16879 = _5807.z;
                                        }
                                        _16893 = _5998 ? 0 : 1;
                                        _16888 = _5981;
                                        _16883 = -_5807.y;
                                        _16878 = _16879;
                                    }
                                    else
                                    {
                                        bool _6018 = _5983 >= _5981;
                                        bool _6026;
                                        if (_6018)
                                        {
                                            _6026 = _5983 >= _5979.z;
                                        }
                                        else
                                        {
                                            _6026 = _6018;
                                        }
                                        float _16880;
                                        float _16885;
                                        float _16890;
                                        int _16895;
                                        if (_6026)
                                        {
                                            bool _6032 = _5807.y > 0.0;
                                            float _16886;
                                            if (_6032)
                                            {
                                                _16886 = _5807.z;
                                            }
                                            else
                                            {
                                                _16886 = -_5807.z;
                                            }
                                            _16895 = _6032 ? 2 : 3;
                                            _16890 = _5983;
                                            _16885 = _16886;
                                            _16880 = _5807.x;
                                        }
                                        else
                                        {
                                            bool _6050 = _5807.z > 0.0;
                                            float _16882;
                                            if (_6050)
                                            {
                                                _16882 = _5807.x;
                                            }
                                            else
                                            {
                                                _16882 = -_5807.x;
                                            }
                                            _16895 = _6050 ? 4 : 5;
                                            _16890 = _5979.z;
                                            _16885 = -_5807.y;
                                            _16880 = _16882;
                                        }
                                        _16893 = _16895;
                                        _16888 = _16890;
                                        _16883 = _16885;
                                        _16878 = _16880;
                                    }
                                    float2 _6075 = (float2(_16878, _16883) / float2(2.0 * _16888)) + float2(0.5);
                                    _6075.y = 1.0 - _6075.y;
                                    float3 _5831 = float3(fast::clamp(_5670 + (_6075 * float2(0.03125)), _5735, _5741), _5720);
                                    float _16898;
                                    do
                                    {
                                        if (_16893 == 0)
                                        {
                                            _16898 = _2200.sample_compare(_2200Smplr, _5831.xy, _5720);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16893 == 1)
                                            {
                                                _16898 = _2211.sample_compare(_2211Smplr, _5831.xy, _5720);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16893 == 2)
                                                {
                                                    _16898 = _2222.sample_compare(_2222Smplr, _5831.xy, _5720);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16893 == 3)
                                                    {
                                                        _16898 = _2233.sample_compare(_2233Smplr, _5831.xy, _5720);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16893 == 4)
                                                        {
                                                            _16898 = _2244.sample_compare(_2244Smplr, _5831.xy, _5720);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16898 = _2251.sample_compare(_2251Smplr, _5831.xy, _5720);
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
                                    _5835 = _16877 + _16898;
                                }
                                _16915 = _16877 / float(_5761);
                                break;
                            } while(false);
                            if (_16915 <= 0.0)
                            {
                                _17010 = _16580;
                                _17009 = _16577;
                                break;
                            }
                            _17010 = _16580 + ((_5600 * _16857) * _16915);
                            _17009 = _16577 + (((_5600 * _16915) * _15129.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5500 + _3497), _16564)), _16563.w));
                            break;
                        } while(false);
                        _17383 = _17010;
                        _17382 = _17009;
                    }
                    else
                    {
                        _17383 = _16580;
                        _17382 = _16577;
                    }
                }
                float3 _16631;
                do
                {
                    float4 _6251 = _1463.sample(_1463Smplr, _3492._m7);
                    float3 _6259 = ((_6251.xyz * 2.0) - float3(1.0)) * _336._m15;
                    float _6177 = length(_6259);
                    if (_6177 == 0.0)
                    {
                        _16631 = _16580;
                        break;
                    }
                    float _6203 = _6177 * ((dot(_3492._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _6259)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6203 == 0.0)
                    {
                        _16631 = _16580;
                        break;
                    }
                    float3 _6219 = (_3492._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                    float3 _6274 = floor(_6219);
                    float3 _6277 = _6219 - _6274;
                    float3 _6285 = (_6277 * _6277) * (float3(3.0) - (_6277 * 2.0));
                    float3 _6359 = fract(_6274 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6368 = _6359 + float3(dot(_6359, _6359.yxz + float3(19.1900005340576171875)));
                    float _6370 = _6368.x;
                    float _6372 = _6368.y;
                    float _6375 = _6368.z;
                    float3 _6402 = fract((_6274 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6411 = _6402 + float3(dot(_6402, _6402.yxz + float3(19.1900005340576171875)));
                    float _6413 = _6411.x;
                    float _6415 = _6411.y;
                    float _6418 = _6411.z;
                    float _6299 = _6285.x;
                    float3 _6445 = fract((_6274 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6454 = _6445 + float3(dot(_6445, _6445.yxz + float3(19.1900005340576171875)));
                    float _6456 = _6454.x;
                    float _6458 = _6454.y;
                    float _6461 = _6454.z;
                    float3 _6488 = fract((_6274 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6497 = _6488 + float3(dot(_6488, _6488.yxz + float3(19.1900005340576171875)));
                    float _6499 = _6497.x;
                    float _6501 = _6497.y;
                    float _6504 = _6497.z;
                    float _6317 = _6285.z;
                    float3 _6531 = fract((_6274 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6540 = _6531 + float3(dot(_6531, _6531.yxz + float3(19.1900005340576171875)));
                    float _6542 = _6540.x;
                    float _6544 = _6540.y;
                    float _6547 = _6540.z;
                    float3 _6574 = fract((_6274 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6583 = _6574 + float3(dot(_6574, _6574.yxz + float3(19.1900005340576171875)));
                    float _6585 = _6583.x;
                    float _6587 = _6583.y;
                    float _6590 = _6583.z;
                    float3 _6617 = fract((_6274 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6626 = _6617 + float3(dot(_6617, _6617.yxz + float3(19.1900005340576171875)));
                    float _6628 = _6626.x;
                    float _6630 = _6626.y;
                    float _6633 = _6626.z;
                    float3 _6660 = fract((_6274 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6669 = _6660 + float3(dot(_6660, _6660.yxz + float3(19.1900005340576171875)));
                    float _6671 = _6669.x;
                    float _6673 = _6669.y;
                    float _6676 = _6669.z;
                    float _6354 = mix(mix(mix(dot(_6277, float3(-1.0) + (fract(float3((_6370 + _6372) * _6375, (_6370 + _6375) * _6372, (_6372 + _6375) * _6370)) * 2.0)), dot(_6277 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6413 + _6415) * _6418, (_6413 + _6418) * _6415, (_6415 + _6418) * _6413)) * 2.0)), _6299), mix(dot(_6277 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6456 + _6458) * _6461, (_6456 + _6461) * _6458, (_6458 + _6461) * _6456)) * 2.0)), dot(_6277 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6499 + _6501) * _6504, (_6499 + _6504) * _6501, (_6501 + _6504) * _6499)) * 2.0)), _6299), _6317), mix(mix(dot(_6277 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6542 + _6544) * _6547, (_6542 + _6547) * _6544, (_6544 + _6547) * _6542)) * 2.0)), dot(_6277 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6585 + _6587) * _6590, (_6585 + _6590) * _6587, (_6587 + _6590) * _6585)) * 2.0)), _6299), mix(dot(_6277 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6628 + _6630) * _6633, (_6628 + _6633) * _6630, (_6630 + _6633) * _6628)) * 2.0)), dot(_6277 - float3(1.0), float3(-1.0) + (fract(float3((_6671 + _6673) * _6676, (_6671 + _6676) * _6673, (_6673 + _6676) * _6671)) * 2.0)), _6299), _6317), _6285.y);
                    _16631 = _16580 + fast::max(float3(0.0), ((_4583 + _16580) * _6203) * fast::clamp(powr(1.019999980926513671875 - abs(_6354), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6721 = (_1039._m7 & 112) != int(0u);
                bool _6725 = (_1039._m7 & 8) != int(0u);
                bool _6728 = _1039._m14 != 0;
                float3 _16633;
                float3 _16634;
                _16634 = _16631;
                _16633 = _16577;
                float3 _17396;
                float3 _17397;
                float _17542;
                float _16772;
                for (int _16632 = 0; _16632 < _336._m27; _16772 = _17542, _16634 = _17397, _16633 = _17396, _16632++)
                {
                    float3 _6748 = fast::normalize(_336._m2 * float4(_336._m29[_16632]._m0.xyz, 0.0)).xyz;
                    float _6752 = dot(_6748, _16564);
                    float _16740;
                    if ((_6721 || _6725) || _6728)
                    {
                        _16740 = abs(_6752);
                    }
                    else
                    {
                        _16740 = fast::max(0.0, _6752);
                    }
                    if (_16740 <= 0.0)
                    {
                        _17542 = _16772;
                        _17397 = _16634;
                        _17396 = _16633;
                        continue;
                    }
                    float _16786;
                    if (_336._m29[_16632]._m5 > 0.0)
                    {
                        float _6867 = mix(1.0, _1655.sample(_1655Smplr, (((_3492._m0.xy + (_336._m41.xy * (_336._m41.z - _3492._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16632]._m5 * fast::clamp(1.0 - ((_3492._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        if (_6867 <= 0.0)
                        {
                            _17542 = _16772;
                            _17397 = _16634;
                            _17396 = _16633;
                            continue;
                        }
                        _16786 = _6867;
                    }
                    else
                    {
                        _16786 = 1.0;
                    }
                    float _16767;
                    do
                    {
                        if (_336._m29[_16632]._m3 == 0)
                        {
                            _16767 = 1.0;
                            break;
                        }
                        float2 _6919 = float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy);
                        bool _16759;
                        float _16768;
                        int _16743 = 0;
                        for (;;)
                        {
                            if (_16743 < _336._m29[_16632]._m3)
                            {
                                int _7002 = _16743 / 4;
                                int _7004 = spvSMod(_16743, 4);
                                float4 _7020 = _336._m29[_16632]._m7[_16743] * float4(_3492._m0 + (_4529 * _336._m29[_16632]._m2[_7002][_7004]), 1.0);
                                float _7023 = _7020.x * 0.5;
                                float _7024 = _7023 + 0.5;
                                float _7027 = _7020.y * 0.5;
                                float _7028 = 0.5 - _7027;
                                float _7030 = _7020.z;
                                float3 _7031 = float3(_7024, _7028, _7030);
                                float _7047 = _6919.x * 2.0;
                                float _7048 = fast::min(fast::min(_7024, _7028), fast::min(0.5 - _7023, _7027 + 0.5)) - _7047;
                                if ((isunordered(_7048, 0.0) || _7048 < 0.0))
                                {
                                    _16743++;
                                    continue;
                                }
                                float _7096 = float(_336._m29[_16632]._m4 + _16743);
                                int _16744;
                                float _16745;
                                _16745 = 0.0;
                                _16744 = -1;
                                float _16766;
                                for (; _16744 <= 1; _16745 = _16766, _16744++)
                                {
                                    _16766 = _16745;
                                    for (int _16764 = -1; _16764 <= 1; )
                                    {
                                        float4 _7123 = float4(_7031.xy + (float2(float(_16744), float(_16764)) * _6919), _7096, _7030);
                                        _16766 += _1770.sample_compare(_1770Smplr, _7123.xy, uint(rint(_7123.z)), _7030);
                                        _16764++;
                                        continue;
                                    }
                                }
                                float _7137 = _16745 * 0.111111111938953399658203125;
                                int _7068 = _16743 + 1;
                                bool _7074 = _336._m29[_16632]._m6 > 0.0;
                                float _16746;
                                if ((_7068 == _336._m29[_16632]._m3) && _7074)
                                {
                                    _16746 = mix(1.0, _7137, fast::clamp(_7048 / _336._m29[_16632]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16746 = _7137;
                                }
                                float _6944 = _7048 * 10.0;
                                bool _6946 = _6944 < 1.0;
                                bool _6953;
                                if (_6946)
                                {
                                    _6953 = _7068 < _336._m29[_16632]._m3;
                                }
                                else
                                {
                                    _6953 = _6946;
                                }
                                float _16756;
                                if (_6953)
                                {
                                    float4 _7162 = _336._m29[_16632]._m7[_7068] * float4(_3492._m0 + (_4529 * _336._m29[_16632]._m2[_7068 / 4][spvSMod(_7068, 4)]), 1.0);
                                    float _7165 = _7162.x * 0.5;
                                    float _7166 = _7165 + 0.5;
                                    float _7169 = _7162.y * 0.5;
                                    float _7170 = 0.5 - _7169;
                                    float _7172 = _7162.z;
                                    float3 _7173 = float3(_7166, _7170, _7172);
                                    float _7190 = fast::min(fast::min(_7166, _7170), fast::min(0.5 - _7165, _7169 + 0.5)) - _7047;
                                    float _16757;
                                    if (_7190 >= 0.0)
                                    {
                                        float _7238 = float(_336._m29[_16632]._m4 + _7068);
                                        int _16751;
                                        float _16752;
                                        _16752 = 0.0;
                                        _16751 = -1;
                                        float _16763;
                                        for (; _16751 <= 1; _16752 = _16763, _16751++)
                                        {
                                            _16763 = _16752;
                                            for (int _16761 = -1; _16761 <= 1; )
                                            {
                                                float4 _7265 = float4(_7173.xy + (float2(float(_16751), float(_16761)) * _6919), _7238, _7172);
                                                _16763 += _1770.sample_compare(_1770Smplr, _7265.xy, uint(rint(_7265.z)), _7172);
                                                _16761++;
                                                continue;
                                            }
                                        }
                                        float _7279 = _16752 * 0.111111111938953399658203125;
                                        float _16753;
                                        if (((_16743 + 2) == _336._m29[_16632]._m3) && _7074)
                                        {
                                            _16753 = mix(1.0, _7279, fast::clamp(_7190 / _336._m29[_16632]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16753 = _7279;
                                        }
                                        _16757 = mix(_16753, _16746, _6944);
                                    }
                                    else
                                    {
                                        float _16758;
                                        if (_7074)
                                        {
                                            _16758 = mix(1.0, _16746, _6944);
                                        }
                                        else
                                        {
                                            _16758 = _16746;
                                        }
                                        _16757 = _16758;
                                    }
                                    _16756 = _16757;
                                }
                                else
                                {
                                    _16756 = _16746;
                                }
                                _16768 = _16756;
                                _16759 = true;
                                break;
                            }
                            else
                            {
                                _16768 = _16772;
                                _16759 = false;
                                break;
                            }
                        }
                        if (_16759)
                        {
                            _16767 = _16768;
                            break;
                        }
                        _16767 = 1.0;
                        break;
                    } while(false);
                    float _6794 = _16786 * _16767;
                    if (_6794 <= 0.0)
                    {
                        _17542 = _16767;
                        _17397 = _16634;
                        _17396 = _16633;
                        continue;
                    }
                    float3 _7299 = (_336._m29[_16632]._m1.xyz * _336._m29[_16632]._m1.w) * _336._m13;
                    float3 _7312 = powr(fast::max(mix(float3(dot(_7299, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7299, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17542 = _16767;
                    _17397 = _16634 + ((_7312 * _16740) * _6794);
                    _17396 = _16633 + (((_7312 * _6794) * _15129.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6748 + _3497), _16564)), _16563.w));
                }
                _16660 = _16564;
                _16656 = _15129;
                _16641 = _16633;
                _16636 = _16634;
                _16635 = _4583;
            }
            else
            {
                _16660 = _15723;
                _16656 = _15748;
                _16641 = float3(0.0);
                _16636 = float3(0.0);
                _16635 = float3(0.0);
            }
            float3 _16650;
            float3 _16651;
            float3 _16652;
            if (_4112 > 0.0)
            {
                float3 _4150 = float3(_4112);
                bool _7364;
                if (_3512)
                {
                    _7364 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _7364 = _3512;
                }
                float3 _7367 = fast::normalize(_3492._m1);
                float3 _16638;
                _16638 = float3(0.0);
                float3 _17398;
                for (int _16637 = 0; _16637 < _336._m27; _16638 = _17398, _16637++)
                {
                    float _7380 = dot(_336._m29[_16637]._m0.xyz, _7367);
                    float _16718;
                    if (_7364)
                    {
                        _16718 = fast::max(0.0, _7380);
                    }
                    else
                    {
                        _16718 = abs(_7380);
                    }
                    if (_16718 <= 0.0)
                    {
                        _17398 = _16638;
                        continue;
                    }
                    float _16720;
                    if (_336._m29[_16637]._m5 > 0.0)
                    {
                        _16720 = mix(1.0, _1655.sample(_1655Smplr, (((_3492._m0.xy + (_336._m41.xy * (_336._m41.z - _3492._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16637]._m5 * fast::clamp(1.0 - ((_3492._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16720 = 1.0;
                    }
                    float _16733;
                    if (_16720 > 0.0)
                    {
                        float _16723;
                        do
                        {
                            int _7496 = _336._m29[_16637]._m3 - 1;
                            if (_7496 < 0)
                            {
                                _16723 = 1.0;
                                break;
                            }
                            float4 _7577 = _336._m29[_16637]._m7[_7496] * float4(_3492._m0 + (_7367 * _336._m29[_16637]._m2[_7496 / 4][spvSMod(_7496, 4)]), 1.0);
                            float _7580 = _7577.x * 0.5;
                            float _7581 = _7580 + 0.5;
                            float _7584 = _7577.y * 0.5;
                            float _7585 = 0.5 - _7584;
                            float _7587 = _7577.z;
                            float _7605 = fast::min(fast::min(_7581, _7585), fast::min(0.5 - _7580, _7584 + 0.5)) - ((float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7605, 0.0) || _7605 < 0.0))
                            {
                                _16723 = 1.0;
                                break;
                            }
                            float4 _7532 = float4(_7581, _7585, float(_336._m29[_16637]._m4 + _7496), _7587);
                            float _7534 = _1770.sample_compare(_1770Smplr, _7532.xy, uint(rint(_7532.z)), _7587);
                            float _16722;
                            if (_336._m29[_16637]._m6 > 0.0)
                            {
                                _16722 = mix(1.0, _7534, fast::clamp(_7605 / _336._m29[_16637]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16722 = _7534;
                            }
                            _16723 = _16722;
                            break;
                        } while(false);
                        _16733 = _16720 * _16723;
                    }
                    else
                    {
                        _16733 = _16720;
                    }
                    float3 _7627 = (_336._m29[_16637]._m1.xyz * _336._m29[_16637]._m1.w) * _336._m13;
                    _17398 = _16638 + ((powr(fast::max(mix(float3(dot(_7627, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7627, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16718) * _16733);
                }
                _16652 = mix(_16635, _3492._m9, _4150);
                _16651 = mix(_16636, _3492._m10 + _16638, _4150);
                _16650 = _16641 * (1.0 - _4112);
            }
            else
            {
                _16652 = _16635;
                _16651 = _16636;
                _16650 = _16641;
            }
            float _4090 = 1.0 - (in.m_3300 * _336._m16);
            float4 _3647 = out.m_3486;
            float3 _7661 = powr(fast::max((powr(fast::max(_3647.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16652 * _4090) + _16651)) + _16650, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3486.x = _7661.x;
            out.m_3486.y = _7661.y;
            out.m_3486.z = _7661.z;
            if (_1039._m31 > 0.0)
            {
                float3 _16703;
                do
                {
                    float _7692 = 1.0 - _4112;
                    if (_7692 <= 0.0)
                    {
                        _16703 = out.m_3486.xyz;
                        break;
                    }
                    float3 _7703 = float3(_3492._m6, 2.0);
                    float4 _7704 = _1014.sample(_1014Smplr, _7703.xy, uint(rint(_7703.z)));
                    float3x3 _7717 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz));
                    float3 _7724 = _7717 * reflect(-_3497, _16660);
                    float _7808 = _7724.z;
                    float _7834 = fast::max(dot(_7724, _336._m31.xyz), 0.0);
                    float _7838 = 1.0 - abs(_7808);
                    float _16700;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16700 = 0.0;
                            break;
                        }
                        float3 _7893 = fast::normalize(_7724);
                        float _7895 = _7893.z;
                        float _16699;
                        if (_7895 > 0.0)
                        {
                            float3 _7959 = -(_7717 * _336._m2[3].xyz);
                            float _7899 = _7959.z;
                            _16699 = fast::clamp((fast::max(_336._m35 - _7899, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_7899, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_7895 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16699 = 1.0;
                        }
                        _16700 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _7895))) * mix(_16699, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _16702;
                    _16702 = float3(0.0);
                    for (int _16701 = 0; _16701 < _336._m27; )
                    {
                        float3 _8023 = (_336._m29[_16701]._m1.xyz * _336._m29[_16701]._m1.w) * _336._m13;
                        _16702 += (powr(fast::max(mix(float3(dot(_8023, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8023, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16701]._m0.z, 0.0));
                        _16701++;
                        continue;
                    }
                    float3 _7741 = mix(_16702 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_909.sample(_909Smplr, float3(-_7724.x, _7724.y, _7808), level(fast::clamp(7.0 - log2(_16656.w + 1.0), 0.0, 6.0))).xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_7834 * _7834) * _7834) * _7834) * _7838) * _7838) + (0.5 * powr(_7834, 64.0)))), _336._m6.xyz, float3(fast::max(_16700, _336._m6.w * _336._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7808)));
                    float _7754 = 1.0 - fast::clamp(dot(_16660, _3497), 0.0, 1.0);
                    float _7757 = _7754 * _7754;
                    float3 _7764 = fast::clamp(powr(fast::max(_7704.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _1039._m31, float3(0.0), float3(1.0));
                    _16703 = powr(fast::max(powr(fast::max(out.m_3486.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7764 + ((float3(1.0) - _7764) * ((_7757 * _7757) * _7754))) * mix(float3(dot(_7741, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7741, float3(0.1500000059604644775390625))) * powr(_7704.w, 4.0)) * _4090) * _7692), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3486.x = _16703.x;
                out.m_3486.y = _16703.y;
                out.m_3486.z = _16703.z;
            }
            float4 _3679 = out.m_3486;
            float _8059 = _336._m6.w * _336._m34;
            float3 _8133 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
            float3 _8134 = -_8133;
            float _8086 = _8134.z;
            float _8090 = fast::min(_8086, _3492._m0.z);
            float _8094 = fast::max(_8086, _3492._m0.z);
            float _8097 = _8094 - _8090;
            float _16709;
            if (_8097 > 1.0)
            {
                _16709 = ((fast::min(_8094, _336._m35) - fast::min(_8090, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_8090, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_8094, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _8097;
            }
            else
            {
                _16709 = exp((-fast::max((0.5 * (_8090 + _8094)) - _336._m35, 0.0)) / _336._m37);
            }
            float3 _3692 = mix(_3679.xyz, _336._m6.xyz, float3(_8059 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3502 * mix(_16709, 1.0, _336._m36))));
            out.m_3486.x = _3692.x;
            out.m_3486.y = _3692.y;
            out.m_3486.z = _3692.z;
            float _16714;
            do
            {
                if (_336._m6.w <= 0.0)
                {
                    _16714 = 0.0;
                    break;
                }
                float _16710;
                do
                {
                    if (_336._m28.y <= 0.0)
                    {
                        _16710 = 0.0;
                        break;
                    }
                    _16710 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_8134, _3492._m0));
                    break;
                } while(false);
                float _16713;
                do
                {
                    if (_336._m7.w <= 0.0)
                    {
                        _16713 = 0.0;
                        break;
                    }
                    float _16712;
                    _16712 = 0.0;
                    for (int _16711 = 0; _16711 < 16; )
                    {
                        float2 _8301 = mix(_8134.xy, _3492._m0.xy, float2((float(_16711) + 0.5) * 0.0625));
                        float2 _8312 = fast::min(_8301 - _336._m8.xy, _336._m8.zw - _8301);
                        _16712 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_8312.x, _8312.y)));
                        _16711++;
                        continue;
                    }
                    _16713 = 1.0 - exp(-(((_16712 * 0.375) * distance(_8134.xy, _3492._m0.xy)) / _336._m7.w));
                    break;
                } while(false);
                _16714 = _336._m6.w * fast::max(_16710, _16713);
                break;
            } while(false);
            if (_16714 > 0.0)
            {
                float4 _3708 = out.m_3486;
                float3 _8352 = fast::normalize(_3492._m0 + _8133);
                float4 _8386 = _909.sample(_909Smplr, float3(-_8352.x, _8352.yz));
                float _8409 = fast::max(dot(_8352, _336._m31.xyz), 0.0);
                float _8413 = 1.0 - abs(_8352.z);
                float _16716;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _16716 = 0.0;
                        break;
                    }
                    float3 _8468 = fast::normalize(_8352);
                    float _8470 = _8468.z;
                    float _16715;
                    if (_8470 > 0.0)
                    {
                        _16715 = fast::clamp((fast::max(_336._m35 - _8086, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8086, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8470 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16715 = 1.0;
                    }
                    _16716 = (_8059 * (1.0 - smoothstep(0.0, _336._m7.z, _8470))) * mix(_16715, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _3716 = mix(_3708.xyz, mix((_8386.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8409 * _8409) * _8409) * _8409) * _8413) * _8413) + (0.5 * powr(_8409, 64.0)))), _336._m6.xyz, float3(fast::max(_16716, _336._m6.w * _336._m30.w))), float3(_16714));
                out.m_3486.x = _3716.x;
                out.m_3486.y = _3716.y;
                out.m_3486.z = _3716.z;
            }
        }
        else
        {
            float4 _15696;
            if ((_1039._m14 & 33554432) == 33554432)
            {
                float3 _8600 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _8601 = -_8600;
                float3 _8556 = fast::normalize(_3492._m0 + _8600);
                float3 _8561 = faceforward(fast::normalize(_3492._m1), _8556, _3492._m1);
                float _8566 = fast::clamp(1.0 + dot(_8561, _8556), 0.0, 1.0);
                float3 _8569 = reflect(_8556, _8561);
                float4 _8617 = _909.sample(_909Smplr, float3(-_8569.x, _8569.yz));
                float _8640 = fast::max(dot(_8569, _336._m31.xyz), 0.0);
                float _8644 = 1.0 - abs(_8569.z);
                float _15695;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _15695 = 0.0;
                        break;
                    }
                    float3 _8699 = fast::normalize(_8569);
                    float _8701 = _8699.z;
                    float _15694;
                    if (_8701 > 0.0)
                    {
                        float _8705 = _8601.z;
                        _15694 = fast::clamp((fast::max(_336._m35 - _8705, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8705, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8701 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15694 = 1.0;
                    }
                    _15695 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _8701))) * mix(_15694, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _8628 = mix((_8617.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8640 * _8640) * _8640) * _8640) * _8644) * _8644) + (0.5 * powr(_8640, 64.0)))), _336._m6.xyz, float3(fast::max(_15695, _336._m6.w * _336._m30.w)));
                _15696 = float4(_8628, mix(0.07999999821186065673828125, 1.0, (((_8566 * _8566) * _8566) * _8566) * _8566)) * _3492._m8;
            }
            else
            {
                float4 _15693;
                do
                {
                    if ((_1039._m14 & 2048) == 2048)
                    {
                        _15693 = mix(_1176.sample(_1176Smplr, _3492._m6), _1180.sample(_1180Smplr, _3492._m6), float4(_1039._m21));
                        break;
                    }
                    _15693 = _1176.sample(_1176Smplr, _3492._m6);
                    break;
                } while(false);
                _15696 = _15693 * _3492._m8;
            }
            float4 _15699;
            if (_336._m26 == 2)
            {
                float3 _15697;
                do
                {
                    int3 _8863 = clamp(int3(floor(((_3492._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _8890 = (((((_8863.z * int(_336._m5._m3.y)) + _8863.y) * int(_336._m5._m3.x)) + _8863.x) * 2) + 1;
                    if (_1389._m0[_8890] < 3)
                    {
                        _15697 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_8890] < 6)
                        {
                            _15697 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1389._m0[_8890] < 9)
                            {
                                _15697 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15697 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8812 = _15697 * (0.5 + dot(_15696.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15393 = _15696;
                _15393.x = _8812.x;
                _15393.y = _8812.y;
                _15393.z = _8812.z;
                _15699 = _15393;
            }
            else
            {
                _15699 = _15696;
            }
            out.m_3486 = _15699;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _8927 = fast::clamp((_3502 - _336._m17) * 0.0078125, 0.0, 1.0);
                float3 _15899;
                float3 _15900;
                float3 _15905;
                if (_8927 < 1.0)
                {
                    float4 _15827;
                    float3 _15828;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _15828 = fast::normalize(_3492._m3);
                        _15827 = float4(_15699.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _9059 = float3(_3492._m6, 1.0);
                        float3 _9070 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _9095 = float3(_3492._m6, 2.0);
                        float4 _9096 = _1014.sample(_1014Smplr, _9095.xy, uint(rint(_9095.z)));
                        float3 _9101 = _9096.xyz * _1039._m10;
                        float4 _15399;
                        _15399.x = _9101.x;
                        _15399.y = _9101.y;
                        _15399.z = _9101.z;
                        float2 _9128;
                        _9128.x = _1014.calculate_clamped_lod(_1014Smplr, _3492._m6);
                        _9128.y = _1014.calculate_unclamped_lod(_1014Smplr, _3492._m6);
                        float _9150 = powr(1.0 + (_1039._m11 * _9096.w), 4.0);
                        _15828 = fast::normalize(float3x3(_3492._m4, _3492._m5, _3492._m3) * (((_1014.sample(_1014Smplr, _9059.xy, uint(rint(_9059.z))).xyz * 2.0) - float3(1.0)) * _9070));
                        _15827 = float4(_15399.xyz * powr((_9150 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9150 * fast::min(1.0 / (1.0 + (_9150 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9059.xy, uint(rint(_9059.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9070), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9150 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9059.xy, uint(rint(_9059.z)), level(fast::max(1.0, _9128.x))).xyz * 2.0) - float3(1.0)) * _9070), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9221 = powr(fast::max(_15827.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15414;
                    _15414.x = _9221.x;
                    _15414.y = _9221.y;
                    _15414.z = _9221.z;
                    float _9229 = fract(sin(dot(_3492._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8939 = sin(_9229);
                    float _8941 = cos(_9229);
                    float3 _9344 = fast::normalize(_3492._m1);
                    float _9365 = 0.5 * _9344.z;
                    float4 _9403 = _1478.sample(_1478Smplr, _3492._m7);
                    float4 _9410 = _1478.sample(_1478Smplr, _3492._m7);
                    float _9375 = fast::max(0.25, _9403.y) * (1.0 - (_9410.x * _336._m16));
                    float3 _15830;
                    _15830 = float3(0.0);
                    for (int _15829 = 0; _15829 < _336._m27; )
                    {
                        float3 _9463 = (_336._m29[_15829]._m1.xyz * _336._m29[_15829]._m1.w) * _336._m13;
                        _15830 += (powr(fast::max(mix(float3(dot(_9463, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9463, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_15829]._m0.z, 0.0));
                        _15829++;
                        continue;
                    }
                    float3 _9398 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _9344, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _9375, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9365)) + (((_15830 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9375), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9365));
                    float3 _15842;
                    float3 _15845;
                    if (_336._m23 == 0)
                    {
                        int3 _9504 = clamp(int3(floor(((_3492._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                        int _9525 = ((((_9504.z * int(_336._m5._m3.y)) + _9504.y) * int(_336._m5._m3.x)) + _9504.x) * 2;
                        int _9531 = _9525 + 1;
                        float3 _15843;
                        float3 _15846;
                        _15846 = float3(0.0);
                        _15843 = float3(0.0);
                        float3 _16464;
                        float3 _16465;
                        for (int _15831 = 0; _15831 < _1389._m0[_9531]; _15846 = _16465, _15843 = _16464, _15831++)
                        {
                            int _9274 = _1389._m0[_9525] + _15831;
                            do
                            {
                                float3 _9568 = _2852._m1[_1406._m0[_9274]]._m0.xyz - _3492._m0;
                                float _9577 = fast::clamp(1.0 - (length(_9568) / _2852._m1[_1406._m0[_9274]]._m0.w), 0.0, 1.0);
                                if (_9577 <= 0.0)
                                {
                                    _16465 = _15846;
                                    _16464 = _15843;
                                    break;
                                }
                                float3 _9591 = fast::normalize(_336._m2 * float4(_9568, 0.0)).xyz;
                                float _9606 = dot(_9591, _15828);
                                float _16312;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16312 = abs(_9606);
                                }
                                else
                                {
                                    _16312 = fast::max(0.0, _9606);
                                }
                                if ((_9577 * _16312) <= 0.0)
                                {
                                    _16465 = _15846;
                                    _16464 = _15843;
                                    break;
                                }
                                float3 _9678 = (_2852._m1[_1406._m0[_9274]]._m1.xyz * _2852._m1[_1406._m0[_9274]]._m1.w) * _336._m13;
                                float3 _9691 = powr(fast::max(mix(float3(dot(_9678, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9678, float3(_336._m14)) * _9577, float3(0.0)), float3(2.2000000476837158203125));
                                float _16370;
                                do
                                {
                                    if (_2852._m1[_1406._m0[_9274]]._m2.x < 0.0)
                                    {
                                        _16370 = 1.0;
                                        break;
                                    }
                                    float2 _9754 = float2(int2(_2200.get_width(), _2200.get_height()));
                                    float2 _9761 = _2852._m1[_1406._m0[_9274]]._m2 / _9754;
                                    float3 _9771 = _3492._m0 - _2852._m1[_1406._m0[_9274]]._m0.xyz;
                                    float _9783 = ((_2852._m1[_1406._m0[_9274]]._m0.w * 3.0) * (length(_9771) / _2852._m1[_1406._m0[_9274]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9805 = (_3492._m0 + ((_3492._m1 * _9783) * (1.0 - fast::max(dot(_3492._m1, fast::normalize(-_9771)), 0.0)))) - _2852._m1[_1406._m0[_9274]]._m0.xyz;
                                    float _9811 = length(_9805) / _2852._m1[_1406._m0[_9274]]._m0.w;
                                    float3 _9942 = abs(_9805);
                                    float _9944 = _9942.x;
                                    float _9946 = _9942.y;
                                    bool _9947 = _9944 >= _9946;
                                    bool _9955;
                                    if (_9947)
                                    {
                                        _9955 = _9944 >= _9942.z;
                                    }
                                    else
                                    {
                                        _9955 = _9947;
                                    }
                                    int _16315;
                                    if (_9955)
                                    {
                                        _16315 = (_9805.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9981 = _9946 >= _9944;
                                        bool _9989;
                                        if (_9981)
                                        {
                                            _9989 = _9946 >= _9942.z;
                                        }
                                        else
                                        {
                                            _9989 = _9981;
                                        }
                                        int _16317;
                                        if (_9989)
                                        {
                                            _16317 = (_9805.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16317 = (_9805.z > 0.0) ? 4 : 5;
                                        }
                                        _16315 = _16317;
                                    }
                                    float3 _16320;
                                    float3 _16325;
                                    if (_16315 == 0)
                                    {
                                        _16325 = float3(0.0, -1.0, 0.0);
                                        _16320 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16321;
                                        float3 _16326;
                                        if (_16315 == 1)
                                        {
                                            _16326 = float3(0.0, -1.0, 0.0);
                                            _16321 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16322;
                                            float3 _16327;
                                            if (_16315 == 2)
                                            {
                                                _16327 = float3(0.0, 0.0, 1.0);
                                                _16322 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10053 = _16315 == 3;
                                                float3 _16323;
                                                if (_10053)
                                                {
                                                    _16323 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16323 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16315 == 4));
                                                }
                                                _16327 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10053));
                                                _16322 = _16323;
                                            }
                                            _16326 = _16327;
                                            _16321 = _16322;
                                        }
                                        _16325 = _16326;
                                        _16320 = _16321;
                                    }
                                    float2 _9823 = float2(0.5) / _9754;
                                    float2 _9826 = _9761 + _9823;
                                    float2 _9832 = (_9761 + float2(0.03125)) - _9823;
                                    float _9839 = _9577 * fast::clamp(1.0 - (_3502 * 0.00048828125), 0.0, 1.0);
                                    int _16330;
                                    if (_9839 > 0.300000011920928955078125)
                                    {
                                        _16330 = 1;
                                    }
                                    else
                                    {
                                        _16330 = (_9839 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9852 = max(1, (_336._m18 / _16330));
                                    float _16332;
                                    _16332 = 0.0;
                                    float _9926;
                                    for (int _16331 = 0; _16331 < _9852; _16332 = _9926, _16331++)
                                    {
                                        float3 _9898 = _9805 + (((_16320 * ((_8941 * _2467[_16331].x) - (_8939 * _2467[_16331].y))) - (_16325 * ((_8939 * _2467[_16331].x) + (_8941 * _2467[_16331].y)))) * _9783);
                                        float3 _10070 = abs(_9898);
                                        float _10072 = _10070.x;
                                        float _10074 = _10070.y;
                                        bool _10075 = _10072 >= _10074;
                                        bool _10083;
                                        if (_10075)
                                        {
                                            _10083 = _10072 >= _10070.z;
                                        }
                                        else
                                        {
                                            _10083 = _10075;
                                        }
                                        float _16333;
                                        float _16338;
                                        float _16343;
                                        int _16348;
                                        if (_10083)
                                        {
                                            bool _10089 = _9898.x > 0.0;
                                            float _16334;
                                            if (_10089)
                                            {
                                                _16334 = -_9898.z;
                                            }
                                            else
                                            {
                                                _16334 = _9898.z;
                                            }
                                            _16348 = _10089 ? 0 : 1;
                                            _16343 = _10072;
                                            _16338 = -_9898.y;
                                            _16333 = _16334;
                                        }
                                        else
                                        {
                                            bool _10109 = _10074 >= _10072;
                                            bool _10117;
                                            if (_10109)
                                            {
                                                _10117 = _10074 >= _10070.z;
                                            }
                                            else
                                            {
                                                _10117 = _10109;
                                            }
                                            float _16335;
                                            float _16340;
                                            float _16345;
                                            int _16350;
                                            if (_10117)
                                            {
                                                bool _10123 = _9898.y > 0.0;
                                                float _16341;
                                                if (_10123)
                                                {
                                                    _16341 = _9898.z;
                                                }
                                                else
                                                {
                                                    _16341 = -_9898.z;
                                                }
                                                _16350 = _10123 ? 2 : 3;
                                                _16345 = _10074;
                                                _16340 = _16341;
                                                _16335 = _9898.x;
                                            }
                                            else
                                            {
                                                bool _10141 = _9898.z > 0.0;
                                                float _16337;
                                                if (_10141)
                                                {
                                                    _16337 = _9898.x;
                                                }
                                                else
                                                {
                                                    _16337 = -_9898.x;
                                                }
                                                _16350 = _10141 ? 4 : 5;
                                                _16345 = _10070.z;
                                                _16340 = -_9898.y;
                                                _16335 = _16337;
                                            }
                                            _16348 = _16350;
                                            _16343 = _16345;
                                            _16338 = _16340;
                                            _16333 = _16335;
                                        }
                                        float2 _10166 = (float2(_16333, _16338) / float2(2.0 * _16343)) + float2(0.5);
                                        _10166.y = 1.0 - _10166.y;
                                        float3 _9922 = float3(fast::clamp(_9761 + (_10166 * float2(0.03125)), _9826, _9832), _9811);
                                        float _16353;
                                        do
                                        {
                                            if (_16348 == 0)
                                            {
                                                _16353 = _2200.sample_compare(_2200Smplr, _9922.xy, _9811);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16348 == 1)
                                                {
                                                    _16353 = _2211.sample_compare(_2211Smplr, _9922.xy, _9811);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16348 == 2)
                                                    {
                                                        _16353 = _2222.sample_compare(_2222Smplr, _9922.xy, _9811);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16348 == 3)
                                                        {
                                                            _16353 = _2233.sample_compare(_2233Smplr, _9922.xy, _9811);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16348 == 4)
                                                            {
                                                                _16353 = _2244.sample_compare(_2244Smplr, _9922.xy, _9811);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16353 = _2251.sample_compare(_2251Smplr, _9922.xy, _9811);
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
                                        _9926 = _16332 + _16353;
                                    }
                                    _16370 = _16332 / float(_9852);
                                    break;
                                } while(false);
                                if (_16370 <= 0.0)
                                {
                                    _16465 = _15846;
                                    _16464 = _15843;
                                    break;
                                }
                                _16465 = _15846 + ((_9691 * _16312) * _16370);
                                _16464 = _15843 + (((_9691 * _16370) * _15414.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9591 + _3497), _15828)), _15827.w));
                                break;
                            } while(false);
                        }
                        _15845 = _15846;
                        _15842 = _15843;
                    }
                    else
                    {
                        _15845 = float3(0.0);
                        _15842 = float3(0.0);
                    }
                    float3 _15841;
                    float3 _15844;
                    _15844 = _15845;
                    _15841 = _15842;
                    spvUnsafeArray<uint4, 4> _9242;
                    float3 _17218;
                    float3 _17219;
                    for (int _15832 = 0; _15832 < _2882._m0; _15844 = _17219, _15841 = _17218, _15832++)
                    {
                        _9242[0] = _2889._m0[0u];
                        _9242[1] = _2889._m0[1u];
                        _9242[2] = _2889._m0[2u];
                        _9242[3] = _2889._m0[3u];
                        if ((_9242[_15832 >> 7][(_15832 >> 5) & 3] & (1u << uint(_15832 & 31))) != 0u)
                        {
                            float3 _16284;
                            float3 _16285;
                            do
                            {
                                float3 _10292 = _2882._m1[_15832]._m0.xyz - _3492._m0;
                                float _10301 = fast::clamp(1.0 - (length(_10292) / _2882._m1[_15832]._m0.w), 0.0, 1.0);
                                if (_10301 <= 0.0)
                                {
                                    _16285 = _15844;
                                    _16284 = _15841;
                                    break;
                                }
                                float3 _10315 = fast::normalize(_336._m2 * float4(_10292, 0.0)).xyz;
                                float _10330 = dot(_10315, _15828);
                                float _16132;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16132 = abs(_10330);
                                }
                                else
                                {
                                    _16132 = fast::max(0.0, _10330);
                                }
                                if ((_10301 * _16132) <= 0.0)
                                {
                                    _16285 = _15844;
                                    _16284 = _15841;
                                    break;
                                }
                                float3 _10402 = (_2882._m1[_15832]._m1.xyz * _2882._m1[_15832]._m1.w) * _336._m13;
                                float3 _10415 = powr(fast::max(mix(float3(dot(_10402, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10402, float3(_336._m14)) * _10301, float3(0.0)), float3(2.2000000476837158203125));
                                float _16190;
                                do
                                {
                                    if (_2882._m1[_15832]._m2.x < 0.0)
                                    {
                                        _16190 = 1.0;
                                        break;
                                    }
                                    float2 _10478 = float2(int2(_2200.get_width(), _2200.get_height()));
                                    float2 _10485 = _2882._m1[_15832]._m2 / _10478;
                                    float3 _10495 = _3492._m0 - _2882._m1[_15832]._m0.xyz;
                                    float _10507 = ((_2882._m1[_15832]._m0.w * 3.0) * (length(_10495) / _2882._m1[_15832]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10529 = (_3492._m0 + ((_3492._m1 * _10507) * (1.0 - fast::max(dot(_3492._m1, fast::normalize(-_10495)), 0.0)))) - _2882._m1[_15832]._m0.xyz;
                                    float _10535 = length(_10529) / _2882._m1[_15832]._m0.w;
                                    float3 _10666 = abs(_10529);
                                    float _10668 = _10666.x;
                                    float _10670 = _10666.y;
                                    bool _10671 = _10668 >= _10670;
                                    bool _10679;
                                    if (_10671)
                                    {
                                        _10679 = _10668 >= _10666.z;
                                    }
                                    else
                                    {
                                        _10679 = _10671;
                                    }
                                    int _16135;
                                    if (_10679)
                                    {
                                        _16135 = (_10529.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10705 = _10670 >= _10668;
                                        bool _10713;
                                        if (_10705)
                                        {
                                            _10713 = _10670 >= _10666.z;
                                        }
                                        else
                                        {
                                            _10713 = _10705;
                                        }
                                        int _16137;
                                        if (_10713)
                                        {
                                            _16137 = (_10529.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16137 = (_10529.z > 0.0) ? 4 : 5;
                                        }
                                        _16135 = _16137;
                                    }
                                    float3 _16140;
                                    float3 _16145;
                                    if (_16135 == 0)
                                    {
                                        _16145 = float3(0.0, -1.0, 0.0);
                                        _16140 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16141;
                                        float3 _16146;
                                        if (_16135 == 1)
                                        {
                                            _16146 = float3(0.0, -1.0, 0.0);
                                            _16141 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16142;
                                            float3 _16147;
                                            if (_16135 == 2)
                                            {
                                                _16147 = float3(0.0, 0.0, 1.0);
                                                _16142 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10777 = _16135 == 3;
                                                float3 _16143;
                                                if (_10777)
                                                {
                                                    _16143 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16143 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16135 == 4));
                                                }
                                                _16147 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10777));
                                                _16142 = _16143;
                                            }
                                            _16146 = _16147;
                                            _16141 = _16142;
                                        }
                                        _16145 = _16146;
                                        _16140 = _16141;
                                    }
                                    float2 _10547 = float2(0.5) / _10478;
                                    float2 _10550 = _10485 + _10547;
                                    float2 _10556 = (_10485 + float2(0.03125)) - _10547;
                                    float _10563 = _10301 * fast::clamp(1.0 - (_3502 * 0.00048828125), 0.0, 1.0);
                                    int _16150;
                                    if (_10563 > 0.300000011920928955078125)
                                    {
                                        _16150 = 1;
                                    }
                                    else
                                    {
                                        _16150 = (_10563 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10576 = max(1, (_336._m18 / _16150));
                                    float _16152;
                                    _16152 = 0.0;
                                    float _10650;
                                    for (int _16151 = 0; _16151 < _10576; _16152 = _10650, _16151++)
                                    {
                                        float3 _10622 = _10529 + (((_16140 * ((_8941 * _2467[_16151].x) - (_8939 * _2467[_16151].y))) - (_16145 * ((_8939 * _2467[_16151].x) + (_8941 * _2467[_16151].y)))) * _10507);
                                        float3 _10794 = abs(_10622);
                                        float _10796 = _10794.x;
                                        float _10798 = _10794.y;
                                        bool _10799 = _10796 >= _10798;
                                        bool _10807;
                                        if (_10799)
                                        {
                                            _10807 = _10796 >= _10794.z;
                                        }
                                        else
                                        {
                                            _10807 = _10799;
                                        }
                                        float _16153;
                                        float _16158;
                                        float _16163;
                                        int _16168;
                                        if (_10807)
                                        {
                                            bool _10813 = _10622.x > 0.0;
                                            float _16154;
                                            if (_10813)
                                            {
                                                _16154 = -_10622.z;
                                            }
                                            else
                                            {
                                                _16154 = _10622.z;
                                            }
                                            _16168 = _10813 ? 0 : 1;
                                            _16163 = _10796;
                                            _16158 = -_10622.y;
                                            _16153 = _16154;
                                        }
                                        else
                                        {
                                            bool _10833 = _10798 >= _10796;
                                            bool _10841;
                                            if (_10833)
                                            {
                                                _10841 = _10798 >= _10794.z;
                                            }
                                            else
                                            {
                                                _10841 = _10833;
                                            }
                                            float _16155;
                                            float _16160;
                                            float _16165;
                                            int _16170;
                                            if (_10841)
                                            {
                                                bool _10847 = _10622.y > 0.0;
                                                float _16161;
                                                if (_10847)
                                                {
                                                    _16161 = _10622.z;
                                                }
                                                else
                                                {
                                                    _16161 = -_10622.z;
                                                }
                                                _16170 = _10847 ? 2 : 3;
                                                _16165 = _10798;
                                                _16160 = _16161;
                                                _16155 = _10622.x;
                                            }
                                            else
                                            {
                                                bool _10865 = _10622.z > 0.0;
                                                float _16157;
                                                if (_10865)
                                                {
                                                    _16157 = _10622.x;
                                                }
                                                else
                                                {
                                                    _16157 = -_10622.x;
                                                }
                                                _16170 = _10865 ? 4 : 5;
                                                _16165 = _10794.z;
                                                _16160 = -_10622.y;
                                                _16155 = _16157;
                                            }
                                            _16168 = _16170;
                                            _16163 = _16165;
                                            _16158 = _16160;
                                            _16153 = _16155;
                                        }
                                        float2 _10890 = (float2(_16153, _16158) / float2(2.0 * _16163)) + float2(0.5);
                                        _10890.y = 1.0 - _10890.y;
                                        float3 _10646 = float3(fast::clamp(_10485 + (_10890 * float2(0.03125)), _10550, _10556), _10535);
                                        float _16173;
                                        do
                                        {
                                            if (_16168 == 0)
                                            {
                                                _16173 = _2200.sample_compare(_2200Smplr, _10646.xy, _10535);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16168 == 1)
                                                {
                                                    _16173 = _2211.sample_compare(_2211Smplr, _10646.xy, _10535);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16168 == 2)
                                                    {
                                                        _16173 = _2222.sample_compare(_2222Smplr, _10646.xy, _10535);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16168 == 3)
                                                        {
                                                            _16173 = _2233.sample_compare(_2233Smplr, _10646.xy, _10535);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16168 == 4)
                                                            {
                                                                _16173 = _2244.sample_compare(_2244Smplr, _10646.xy, _10535);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16173 = _2251.sample_compare(_2251Smplr, _10646.xy, _10535);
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
                                        _10650 = _16152 + _16173;
                                    }
                                    _16190 = _16152 / float(_10576);
                                    break;
                                } while(false);
                                if (_16190 <= 0.0)
                                {
                                    _16285 = _15844;
                                    _16284 = _15841;
                                    break;
                                }
                                _16285 = _15844 + ((_10415 * _16132) * _16190);
                                _16284 = _15841 + (((_10415 * _16190) * _15414.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10315 + _3497), _15828)), _15827.w));
                                break;
                            } while(false);
                            _17219 = _16285;
                            _17218 = _16284;
                        }
                        else
                        {
                            _17219 = _15844;
                            _17218 = _15841;
                        }
                    }
                    float3 _15895;
                    do
                    {
                        float4 _11066 = _1463.sample(_1463Smplr, _3492._m7);
                        float3 _11074 = ((_11066.xyz * 2.0) - float3(1.0)) * _336._m15;
                        float _10992 = length(_11074);
                        if (_10992 == 0.0)
                        {
                            _15895 = _15844;
                            break;
                        }
                        float _11018 = _10992 * ((dot(_3492._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _11074)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11018 == 0.0)
                        {
                            _15895 = _15844;
                            break;
                        }
                        float3 _11034 = (_3492._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                        float3 _11089 = floor(_11034);
                        float3 _11092 = _11034 - _11089;
                        float3 _11100 = (_11092 * _11092) * (float3(3.0) - (_11092 * 2.0));
                        float3 _11174 = fract(_11089 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11183 = _11174 + float3(dot(_11174, _11174.yxz + float3(19.1900005340576171875)));
                        float _11185 = _11183.x;
                        float _11187 = _11183.y;
                        float _11190 = _11183.z;
                        float3 _11217 = fract((_11089 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11226 = _11217 + float3(dot(_11217, _11217.yxz + float3(19.1900005340576171875)));
                        float _11228 = _11226.x;
                        float _11230 = _11226.y;
                        float _11233 = _11226.z;
                        float _11114 = _11100.x;
                        float3 _11260 = fract((_11089 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11269 = _11260 + float3(dot(_11260, _11260.yxz + float3(19.1900005340576171875)));
                        float _11271 = _11269.x;
                        float _11273 = _11269.y;
                        float _11276 = _11269.z;
                        float3 _11303 = fract((_11089 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11312 = _11303 + float3(dot(_11303, _11303.yxz + float3(19.1900005340576171875)));
                        float _11314 = _11312.x;
                        float _11316 = _11312.y;
                        float _11319 = _11312.z;
                        float _11132 = _11100.z;
                        float3 _11346 = fract((_11089 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11355 = _11346 + float3(dot(_11346, _11346.yxz + float3(19.1900005340576171875)));
                        float _11357 = _11355.x;
                        float _11359 = _11355.y;
                        float _11362 = _11355.z;
                        float3 _11389 = fract((_11089 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11398 = _11389 + float3(dot(_11389, _11389.yxz + float3(19.1900005340576171875)));
                        float _11400 = _11398.x;
                        float _11402 = _11398.y;
                        float _11405 = _11398.z;
                        float3 _11432 = fract((_11089 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11441 = _11432 + float3(dot(_11432, _11432.yxz + float3(19.1900005340576171875)));
                        float _11443 = _11441.x;
                        float _11445 = _11441.y;
                        float _11448 = _11441.z;
                        float3 _11475 = fract((_11089 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11484 = _11475 + float3(dot(_11475, _11475.yxz + float3(19.1900005340576171875)));
                        float _11486 = _11484.x;
                        float _11488 = _11484.y;
                        float _11491 = _11484.z;
                        float _11169 = mix(mix(mix(dot(_11092, float3(-1.0) + (fract(float3((_11185 + _11187) * _11190, (_11185 + _11190) * _11187, (_11187 + _11190) * _11185)) * 2.0)), dot(_11092 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11228 + _11230) * _11233, (_11228 + _11233) * _11230, (_11230 + _11233) * _11228)) * 2.0)), _11114), mix(dot(_11092 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11271 + _11273) * _11276, (_11271 + _11276) * _11273, (_11273 + _11276) * _11271)) * 2.0)), dot(_11092 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11314 + _11316) * _11319, (_11314 + _11319) * _11316, (_11316 + _11319) * _11314)) * 2.0)), _11114), _11132), mix(mix(dot(_11092 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11357 + _11359) * _11362, (_11357 + _11362) * _11359, (_11359 + _11362) * _11357)) * 2.0)), dot(_11092 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11400 + _11402) * _11405, (_11400 + _11405) * _11402, (_11402 + _11405) * _11400)) * 2.0)), _11114), mix(dot(_11092 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11443 + _11445) * _11448, (_11443 + _11448) * _11445, (_11445 + _11448) * _11443)) * 2.0)), dot(_11092 - float3(1.0), float3(-1.0) + (fract(float3((_11486 + _11488) * _11491, (_11486 + _11491) * _11488, (_11488 + _11491) * _11486)) * 2.0)), _11114), _11132), _11100.y);
                        _15895 = _15844 + fast::max(float3(0.0), ((_9398 + _15844) * _11018) * fast::clamp(powr(1.019999980926513671875 - abs(_11169), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11536 = (_1039._m7 & 112) != int(0u);
                    bool _11540 = (_1039._m7 & 8) != int(0u);
                    bool _11543 = _1039._m14 != 0;
                    float3 _15897;
                    float3 _15898;
                    _15898 = _15895;
                    _15897 = _15841;
                    float3 _17232;
                    float3 _17233;
                    float _17378;
                    float _16045;
                    for (int _15896 = 0; _15896 < _336._m27; _16045 = _17378, _15898 = _17233, _15897 = _17232, _15896++)
                    {
                        float3 _11563 = fast::normalize(_336._m2 * float4(_336._m29[_15896]._m0.xyz, 0.0)).xyz;
                        float _11567 = dot(_11563, _15828);
                        float _16013;
                        if ((_11536 || _11540) || _11543)
                        {
                            _16013 = abs(_11567);
                        }
                        else
                        {
                            _16013 = fast::max(0.0, _11567);
                        }
                        if (_16013 <= 0.0)
                        {
                            _17378 = _16045;
                            _17233 = _15898;
                            _17232 = _15897;
                            continue;
                        }
                        float _16061;
                        if (_336._m29[_15896]._m5 > 0.0)
                        {
                            float _11682 = mix(1.0, _1655.sample(_1655Smplr, (((_3492._m0.xy + (_336._m41.xy * (_336._m41.z - _3492._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15896]._m5 * fast::clamp(1.0 - ((_3492._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                            if (_11682 <= 0.0)
                            {
                                _17378 = _16045;
                                _17233 = _15898;
                                _17232 = _15897;
                                continue;
                            }
                            _16061 = _11682;
                        }
                        else
                        {
                            _16061 = 1.0;
                        }
                        float _16040;
                        do
                        {
                            if (_336._m29[_15896]._m3 == 0)
                            {
                                _16040 = 1.0;
                                break;
                            }
                            float2 _11734 = float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy);
                            bool _16032;
                            float _16041;
                            int _16016 = 0;
                            for (;;)
                            {
                                if (_16016 < _336._m29[_15896]._m3)
                                {
                                    int _11817 = _16016 / 4;
                                    int _11819 = spvSMod(_16016, 4);
                                    float4 _11835 = _336._m29[_15896]._m7[_16016] * float4(_3492._m0 + (_9344 * _336._m29[_15896]._m2[_11817][_11819]), 1.0);
                                    float _11838 = _11835.x * 0.5;
                                    float _11839 = _11838 + 0.5;
                                    float _11842 = _11835.y * 0.5;
                                    float _11843 = 0.5 - _11842;
                                    float _11845 = _11835.z;
                                    float3 _11846 = float3(_11839, _11843, _11845);
                                    float _11862 = _11734.x * 2.0;
                                    float _11863 = fast::min(fast::min(_11839, _11843), fast::min(0.5 - _11838, _11842 + 0.5)) - _11862;
                                    if ((isunordered(_11863, 0.0) || _11863 < 0.0))
                                    {
                                        _16016++;
                                        continue;
                                    }
                                    float _11911 = float(_336._m29[_15896]._m4 + _16016);
                                    int _16017;
                                    float _16018;
                                    _16018 = 0.0;
                                    _16017 = -1;
                                    float _16039;
                                    for (; _16017 <= 1; _16018 = _16039, _16017++)
                                    {
                                        _16039 = _16018;
                                        for (int _16037 = -1; _16037 <= 1; )
                                        {
                                            float4 _11938 = float4(_11846.xy + (float2(float(_16017), float(_16037)) * _11734), _11911, _11845);
                                            _16039 += _1770.sample_compare(_1770Smplr, _11938.xy, uint(rint(_11938.z)), _11845);
                                            _16037++;
                                            continue;
                                        }
                                    }
                                    float _11952 = _16018 * 0.111111111938953399658203125;
                                    int _11883 = _16016 + 1;
                                    bool _11889 = _336._m29[_15896]._m6 > 0.0;
                                    float _16019;
                                    if ((_11883 == _336._m29[_15896]._m3) && _11889)
                                    {
                                        _16019 = mix(1.0, _11952, fast::clamp(_11863 / _336._m29[_15896]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16019 = _11952;
                                    }
                                    float _11759 = _11863 * 10.0;
                                    bool _11761 = _11759 < 1.0;
                                    bool _11768;
                                    if (_11761)
                                    {
                                        _11768 = _11883 < _336._m29[_15896]._m3;
                                    }
                                    else
                                    {
                                        _11768 = _11761;
                                    }
                                    float _16029;
                                    if (_11768)
                                    {
                                        float4 _11977 = _336._m29[_15896]._m7[_11883] * float4(_3492._m0 + (_9344 * _336._m29[_15896]._m2[_11883 / 4][spvSMod(_11883, 4)]), 1.0);
                                        float _11980 = _11977.x * 0.5;
                                        float _11981 = _11980 + 0.5;
                                        float _11984 = _11977.y * 0.5;
                                        float _11985 = 0.5 - _11984;
                                        float _11987 = _11977.z;
                                        float3 _11988 = float3(_11981, _11985, _11987);
                                        float _12005 = fast::min(fast::min(_11981, _11985), fast::min(0.5 - _11980, _11984 + 0.5)) - _11862;
                                        float _16030;
                                        if (_12005 >= 0.0)
                                        {
                                            float _12053 = float(_336._m29[_15896]._m4 + _11883);
                                            int _16024;
                                            float _16025;
                                            _16025 = 0.0;
                                            _16024 = -1;
                                            float _16036;
                                            for (; _16024 <= 1; _16025 = _16036, _16024++)
                                            {
                                                _16036 = _16025;
                                                for (int _16034 = -1; _16034 <= 1; )
                                                {
                                                    float4 _12080 = float4(_11988.xy + (float2(float(_16024), float(_16034)) * _11734), _12053, _11987);
                                                    _16036 += _1770.sample_compare(_1770Smplr, _12080.xy, uint(rint(_12080.z)), _11987);
                                                    _16034++;
                                                    continue;
                                                }
                                            }
                                            float _12094 = _16025 * 0.111111111938953399658203125;
                                            float _16026;
                                            if (((_16016 + 2) == _336._m29[_15896]._m3) && _11889)
                                            {
                                                _16026 = mix(1.0, _12094, fast::clamp(_12005 / _336._m29[_15896]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16026 = _12094;
                                            }
                                            _16030 = mix(_16026, _16019, _11759);
                                        }
                                        else
                                        {
                                            float _16031;
                                            if (_11889)
                                            {
                                                _16031 = mix(1.0, _16019, _11759);
                                            }
                                            else
                                            {
                                                _16031 = _16019;
                                            }
                                            _16030 = _16031;
                                        }
                                        _16029 = _16030;
                                    }
                                    else
                                    {
                                        _16029 = _16019;
                                    }
                                    _16041 = _16029;
                                    _16032 = true;
                                    break;
                                }
                                else
                                {
                                    _16041 = _16045;
                                    _16032 = false;
                                    break;
                                }
                            }
                            if (_16032)
                            {
                                _16040 = _16041;
                                break;
                            }
                            _16040 = 1.0;
                            break;
                        } while(false);
                        float _11609 = _16061 * _16040;
                        if (_11609 <= 0.0)
                        {
                            _17378 = _16040;
                            _17233 = _15898;
                            _17232 = _15897;
                            continue;
                        }
                        float3 _12114 = (_336._m29[_15896]._m1.xyz * _336._m29[_15896]._m1.w) * _336._m13;
                        float3 _12127 = powr(fast::max(mix(float3(dot(_12114, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12114, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17378 = _16040;
                        _17233 = _15898 + ((_12127 * _16013) * _11609);
                        _17232 = _15897 + (((_12127 * _11609) * _15414.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11563 + _3497), _15828)), _15827.w));
                    }
                    _15905 = _15897;
                    _15900 = _15898;
                    _15899 = _9398;
                }
                else
                {
                    _15905 = float3(0.0);
                    _15900 = float3(0.0);
                    _15899 = float3(0.0);
                }
                float3 _15914;
                float3 _15915;
                float3 _15916;
                if (_8927 > 0.0)
                {
                    float3 _8965 = float3(_8927);
                    bool _12179;
                    if (_3512)
                    {
                        _12179 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _12179 = _3512;
                    }
                    float3 _12182 = fast::normalize(_3492._m1);
                    float3 _15902;
                    _15902 = float3(0.0);
                    float3 _17234;
                    for (int _15901 = 0; _15901 < _336._m27; _15902 = _17234, _15901++)
                    {
                        float _12195 = dot(_336._m29[_15901]._m0.xyz, _12182);
                        float _15991;
                        if (_12179)
                        {
                            _15991 = fast::max(0.0, _12195);
                        }
                        else
                        {
                            _15991 = abs(_12195);
                        }
                        if (_15991 <= 0.0)
                        {
                            _17234 = _15902;
                            continue;
                        }
                        float _15993;
                        if (_336._m29[_15901]._m5 > 0.0)
                        {
                            _15993 = mix(1.0, _1655.sample(_1655Smplr, (((_3492._m0.xy + (_336._m41.xy * (_336._m41.z - _3492._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15901]._m5 * fast::clamp(1.0 - ((_3492._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15993 = 1.0;
                        }
                        float _16006;
                        if (_15993 > 0.0)
                        {
                            float _15996;
                            do
                            {
                                int _12311 = _336._m29[_15901]._m3 - 1;
                                if (_12311 < 0)
                                {
                                    _15996 = 1.0;
                                    break;
                                }
                                float4 _12392 = _336._m29[_15901]._m7[_12311] * float4(_3492._m0 + (_12182 * _336._m29[_15901]._m2[_12311 / 4][spvSMod(_12311, 4)]), 1.0);
                                float _12395 = _12392.x * 0.5;
                                float _12396 = _12395 + 0.5;
                                float _12399 = _12392.y * 0.5;
                                float _12400 = 0.5 - _12399;
                                float _12402 = _12392.z;
                                float _12420 = fast::min(fast::min(_12396, _12400), fast::min(0.5 - _12395, _12399 + 0.5)) - ((float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12420, 0.0) || _12420 < 0.0))
                                {
                                    _15996 = 1.0;
                                    break;
                                }
                                float4 _12347 = float4(_12396, _12400, float(_336._m29[_15901]._m4 + _12311), _12402);
                                float _12349 = _1770.sample_compare(_1770Smplr, _12347.xy, uint(rint(_12347.z)), _12402);
                                float _15995;
                                if (_336._m29[_15901]._m6 > 0.0)
                                {
                                    _15995 = mix(1.0, _12349, fast::clamp(_12420 / _336._m29[_15901]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15995 = _12349;
                                }
                                _15996 = _15995;
                                break;
                            } while(false);
                            _16006 = _15993 * _15996;
                        }
                        else
                        {
                            _16006 = _15993;
                        }
                        float3 _12442 = (_336._m29[_15901]._m1.xyz * _336._m29[_15901]._m1.w) * _336._m13;
                        _17234 = _15902 + ((powr(fast::max(mix(float3(dot(_12442, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12442, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15991) * _16006);
                    }
                    _15916 = mix(_15899, _3492._m9, _8965);
                    _15915 = mix(_15900, _3492._m10 + _15902, _8965);
                    _15914 = _15905 * (1.0 - _8927);
                }
                else
                {
                    _15916 = _15899;
                    _15915 = _15900;
                    _15914 = _15905;
                }
                float4 _3802 = out.m_3486;
                float3 _12476 = powr(fast::max((powr(fast::max(_3802.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15916 * (1.0 - (in.m_3300 * _336._m16))) + _15915, float3(_1039._m19))) + (_15914 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3486.x = _12476.x;
                out.m_3486.y = _12476.y;
                out.m_3486.z = _12476.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _3828 = out.m_3486;
                float3 _3830 = _3828.xyz + (_15699.xyz * _1039._m20);
                out.m_3486.x = _3830.x;
                out.m_3486.y = _3830.y;
                out.m_3486.z = _3830.z;
            }
            float4 _3838 = out.m_3486;
            float4 _15989;
            do
            {
                float _12609 = _336._m6.w * _336._m34;
                float3 _12683 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _12684 = -_12683;
                float _12636 = _12684.z;
                float _12640 = fast::min(_12636, _3492._m0.z);
                float _12644 = fast::max(_12636, _3492._m0.z);
                float _12647 = _12644 - _12640;
                float _15966;
                if (_12647 > 1.0)
                {
                    _15966 = ((fast::min(_12644, _336._m35) - fast::min(_12640, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_12640, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_12644, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _12647;
                }
                else
                {
                    _15966 = exp((-fast::max((0.5 * (_12640 + _12644)) - _336._m35, 0.0)) / _336._m37);
                }
                float _12623 = _12609 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3502 * mix(_15966, 1.0, _336._m36));
                float _15971;
                do
                {
                    if (_336._m6.w <= 0.0)
                    {
                        _15971 = 0.0;
                        break;
                    }
                    float _15967;
                    do
                    {
                        if (_336._m28.y <= 0.0)
                        {
                            _15967 = 0.0;
                            break;
                        }
                        _15967 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_12684, _3492._m0));
                        break;
                    } while(false);
                    float _15970;
                    do
                    {
                        if (_336._m7.w <= 0.0)
                        {
                            _15970 = 0.0;
                            break;
                        }
                        float _15969;
                        _15969 = 0.0;
                        for (int _15968 = 0; _15968 < 16; )
                        {
                            float2 _12851 = mix(_12684.xy, _3492._m0.xy, float2((float(_15968) + 0.5) * 0.0625));
                            float2 _12862 = fast::min(_12851 - _336._m8.xy, _336._m8.zw - _12851);
                            _15969 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_12862.x, _12862.y)));
                            _15968++;
                            continue;
                        }
                        _15970 = 1.0 - exp(-(((_15969 * 0.375) * distance(_12684.xy, _3492._m0.xy)) / _336._m7.w));
                        break;
                    } while(false);
                    _15971 = _336._m6.w * fast::max(_15967, _15970);
                    break;
                } while(false);
                float _15978;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _15978 = 1.0 - smoothstep(_1039._m24, _1039._m25, _3502);
                }
                else
                {
                    _15978 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _12518 = mix(_3838.xyz, _336._m6.xyz, float3(_12623));
                    float4 _15650;
                    _15650.x = _12518.x;
                    _15650.y = _12518.y;
                    _15650.z = _12518.z;
                    float3 _12902 = fast::normalize(_3492._m0 + _12683);
                    float4 _12936 = _909.sample(_909Smplr, float3(-_12902.x, _12902.yz));
                    float _12959 = fast::max(dot(_12902, _336._m31.xyz), 0.0);
                    float _12963 = 1.0 - abs(_12902.z);
                    float _15984;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15984 = 0.0;
                            break;
                        }
                        float3 _13018 = fast::normalize(_12902);
                        float _13020 = _13018.z;
                        float _15983;
                        if (_13020 > 0.0)
                        {
                            _15983 = fast::clamp((fast::max(_336._m35 - _12636, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12636, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13020 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15983 = 1.0;
                        }
                        _15984 = (_12609 * (1.0 - smoothstep(0.0, _336._m7.z, _13020))) * mix(_15983, 1.0, _336._m36);
                        break;
                    } while(false);
                    _15989 = float4(mix(_15650.xyz, mix((_12936.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_12959 * _12959) * _12959) * _12959) * _12963) * _12963) + (0.5 * powr(_12959, 64.0)))), _336._m6.xyz, float3(fast::max(_15984, _336._m6.w * _336._m30.w))), float3(_15971)), _3838.w * _15978);
                    break;
                }
                float4 _15990;
                if (_1039._m26 < 0.0)
                {
                    if (_15978 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12559 = mix(_3838.xyz, _336._m6.xyz, float3(_12623));
                    float4 _15672 = _3838;
                    _15672.x = _12559.x;
                    _15672.y = _12559.y;
                    _15672.z = _12559.z;
                    float3 _13103 = fast::normalize(_3492._m0 + _12683);
                    float4 _13137 = _909.sample(_909Smplr, float3(-_13103.x, _13103.yz));
                    float _13160 = fast::max(dot(_13103, _336._m31.xyz), 0.0);
                    float _13164 = 1.0 - abs(_13103.z);
                    float _15980;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15980 = 0.0;
                            break;
                        }
                        float3 _13219 = fast::normalize(_13103);
                        float _13221 = _13219.z;
                        float _15979;
                        if (_13221 > 0.0)
                        {
                            _15979 = fast::clamp((fast::max(_336._m35 - _12636, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12636, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13221 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15979 = 1.0;
                        }
                        _15980 = (_12609 * (1.0 - smoothstep(0.0, _336._m7.z, _13221))) * mix(_15979, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _12572 = mix(_15672.xyz, mix((_13137.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13160 * _13160) * _13160) * _13160) * _13164) * _13164) + (0.5 * powr(_13160, 64.0)))), _336._m6.xyz, float3(fast::max(_15980, _336._m6.w * _336._m30.w))), float3(_15971));
                    float4 _15685 = _15672;
                    _15685.x = _12572.x;
                    _15685.y = _12572.y;
                    _15685.z = _12572.z;
                    _15990 = _15685;
                }
                else
                {
                    _15990 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _3838, float4(((1.0 - _12623) * (1.0 - _15971)) * _15978));
                }
                _15989 = _15990;
                break;
            } while(false);
            out.m_3486 = _15989;
        }
        if (_336._m26 == 1)
        {
            float3 _16717;
            do
            {
                int3 _13348 = clamp(int3(floor(((_3492._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                int _13375 = (((((_13348.z * int(_336._m5._m3.y)) + _13348.y) * int(_336._m5._m3.x)) + _13348.x) * 2) + 1;
                if (_1389._m0[_13375] < 3)
                {
                    _16717 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1389._m0[_13375] < 6)
                    {
                        _16717 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_13375] < 9)
                        {
                            _16717 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16717 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3486.x = _16717.x;
            out.m_3486.y = _16717.y;
            out.m_3486.z = _16717.z;
        }
        break;
    } while(false);
    return out;
}


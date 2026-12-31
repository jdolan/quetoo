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

struct _998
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

struct _1321
{
    int _m0[1];
};

struct _1338
{
    int _m0[1];
};

struct _2783
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2785
{
    int _m0;
    _2783 _m1[1];
};

struct _2815
{
    int _m0;
    _2783 _m1[1];
};

struct _2822
{
    uint4 _m0[4];
    float _m1;
};

constant float _14988 = {};
constant float4 _16895 = {};

constant spvUnsafeArray<float2, 16> _2402 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3287 [[color(0)]];
    float m_3246 [[color(1)]];
};

struct main0_in
{
    float3 m_3293_m0 [[user(locn0)]];
    float3 m_3293_m1 [[user(locn1)]];
    float3 m_3293_m2 [[user(locn2)]];
    float3 m_3293_m3 [[user(locn3)]];
    float3 m_3293_m4 [[user(locn4)]];
    float3 m_3293_m5 [[user(locn5)]];
    float2 m_3293_m6 [[user(locn6)]];
    float3 m_3293_m7 [[user(locn7)]];
    float4 m_3293_m8 [[user(locn8)]];
    float3 m_3293_m9 [[user(locn9)]];
    float3 m_3293_m10 [[user(locn10)]];
    float m_3293_m11 [[user(locn11)]];
    float m_3251 [[user(locn12), flat]];
    float m_3235 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _323& _325 [[buffer(0)]], constant _2822& _2824 [[buffer(1)]], constant _998& _1000 [[buffer(2)]], const device _2785& _2787 [[buffer(3)]], const device _2815& _2817 [[buffer(4)]], const device _1321& _1323 [[buffer(5)]], const device _1338& _1340 [[buffer(6)]], texture2d_array<float> _975 [[texture(0)]], depth2d<float> _2135 [[texture(1)]], depth2d<float> _2146 [[texture(2)]], depth2d<float> _2157 [[texture(3)]], depth2d<float> _2168 [[texture(4)]], depth2d<float> _2179 [[texture(5)]], depth2d<float> _2186 [[texture(6)]], texture3d<float> _1397 [[texture(7)]], texture3d<float> _1412 [[texture(8)]], texturecube<float> _898 [[texture(9)]], texture2d<float> _1115 [[texture(10)]], texture2d<float> _1119 [[texture(11)]], depth2d_array<float> _1705 [[texture(12)]], texture2d<float> _1590 [[texture(13)]], sampler _975Smplr [[sampler(0)]], sampler _2135Smplr [[sampler(1)]], sampler _2146Smplr [[sampler(2)]], sampler _2157Smplr [[sampler(3)]], sampler _2168Smplr [[sampler(4)]], sampler _2179Smplr [[sampler(5)]], sampler _2186Smplr [[sampler(6)]], sampler _1397Smplr [[sampler(7)]], sampler _1412Smplr [[sampler(8)]], sampler _898Smplr [[sampler(9)]], sampler _1115Smplr [[sampler(10)]], sampler _1119Smplr [[sampler(11)]], sampler _1705Smplr [[sampler(12)]], sampler _1590Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _254 _3293 = {};
    _3293._m0 = in.m_3293_m0;
    _3293._m1 = in.m_3293_m1;
    _3293._m2 = in.m_3293_m2;
    _3293._m3 = in.m_3293_m3;
    _3293._m4 = in.m_3293_m4;
    _3293._m5 = in.m_3293_m5;
    _3293._m6 = in.m_3293_m6;
    _3293._m7 = in.m_3293_m7;
    _3293._m8 = in.m_3293_m8;
    _3293._m9 = in.m_3293_m9;
    _3293._m10 = in.m_3293_m10;
    _3293._m11 = in.m_3293_m11;
    do
    {
        out.m_3246 = gl_FragCoord.z;
        bool _3253 = in.m_3251 > 0.0;
        bool _3262;
        if (_3253)
        {
            _3262 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3251;
        }
        else
        {
            _3262 = _3253;
        }
        if (_3262)
        {
            discard_fragment();
        }
        bool _3267 = in.m_3251 < 0.0;
        bool _3277;
        if (_3267)
        {
            _3277 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3251);
        }
        else
        {
            _3277 = _3267;
        }
        if (_3277)
        {
            discard_fragment();
        }
        if (_325._m25 != 0)
        {
            out.m_3287 = float4(1.0);
            break;
        }
        float3 _3298 = fast::normalize(-_3293._m2);
        float _3303 = length(_3293._m2);
        bool _3313 = _1000._m14 == 0;
        if (_3313)
        {
            float3 _3729 = float3(_3293._m6, 0.0);
            float4 _3730 = _975.sample(_975Smplr, _3729.xy, uint(rint(_3729.z)));
            float4 _15765;
            do
            {
                if (int3(_975.get_width(), _975.get_height(), _975.get_array_size()).z < 4)
                {
                    _15765 = float4(0.0);
                    break;
                }
                float3 _3747 = float3(_3293._m6, 3.0);
                _15765 = _975.sample(_975Smplr, _3747.xy, uint(rint(_3747.z)));
                break;
            } while(false);
            float3 _3333 = _3730.xyz * (1.0 - _15765.w);
            _3730.x = _3333.x;
            _3730.y = _3333.y;
            _3730.z = _3333.z;
            float3 _3352 = _3730.xyz + ((_1000._m33[0] * _15765.x).xyz * _15765.w);
            float4 _14380 = _3730;
            _14380.x = _3352.x;
            _14380.y = _3352.y;
            _14380.z = _3352.z;
            float3 _3371 = _14380.xyz + ((_1000._m33[1] * _15765.y).xyz * _15765.w);
            float4 _14388 = _14380;
            _14388.x = _3371.x;
            _14388.y = _3371.y;
            _14388.z = _3371.z;
            float3 _3390 = _14388.xyz + ((_1000._m33[2] * _15765.z).xyz * _15765.w);
            float4 _14396 = _14388;
            _14396.x = _3390.x;
            _14396.y = _3390.y;
            _14396.z = _3390.z;
            float4 _15769;
            if (_325._m26 == 2)
            {
                float3 _15767;
                do
                {
                    int3 _3810 = clamp(int3(floor(((_3293._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _3837 = (((((_3810.z * int(_325._m5._m3.y)) + _3810.y) * int(_325._m5._m3.x)) + _3810.x) * 2) + 1;
                    if (_1323._m0[_3837] < 3)
                    {
                        _15767 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1323._m0[_3837] < 6)
                        {
                            _15767 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1323._m0[_3837] < 9)
                            {
                                _15767 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15767 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3759 = _15767 * (0.5 + dot(_14396.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14405 = _14396;
                _14405.x = _3759.x;
                _14405.y = _3759.y;
                _14405.z = _3759.z;
                _15769 = _14405;
            }
            else
            {
                _15769 = _14396;
            }
            out.m_3287 = _15769 * _3293._m8;
            float _3874 = fast::clamp((_3303 - _325._m17) * 0.0078125, 0.0, 1.0);
            float3 _15892;
            float3 _15893;
            float3 _15898;
            if (_3874 < 1.0)
            {
                float4 _15820;
                float3 _15821;
                if ((_1000._m14 & 131072) == 131072)
                {
                    _15821 = fast::normalize(_3293._m3);
                    _15820 = float4(_15769.xyz, powr(1.0 + _1000._m11, 4.0));
                }
                else
                {
                    float3 _4006 = float3(_3293._m6, 1.0);
                    float3 _4017 = float3(_1000._m9, _1000._m9, 1.0);
                    float3 _4041 = float3(_3293._m6, 2.0);
                    float4 _4042 = _975.sample(_975Smplr, _4041.xy, uint(rint(_4041.z)));
                    float2 _4074;
                    _4074.x = _975.calculate_clamped_lod(_975Smplr, _3293._m6);
                    _4074.y = _975.calculate_unclamped_lod(_975Smplr, _3293._m6);
                    float _4096 = powr(1.0 + (_1000._m11 * _4042.w), 4.0);
                    _15821 = fast::normalize(float3x3(_3293._m4, _3293._m5, _3293._m3) * (((_975.sample(_975Smplr, _4006.xy, uint(rint(_4006.z))).xyz * 2.0) - float3(1.0)) * _4017));
                    _15820 = float4(_4042.xyz * _1000._m10, _4096 * fast::min(1.0 / (1.0 + (_4096 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4006.xy, uint(rint(_4006.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4017), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4096 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4006.xy, uint(rint(_4006.z)), level(fast::max(1.0, _4074.x))).xyz * 2.0) - float3(1.0)) * _4017), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4148 = powr(fast::max(_15820.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14420;
                _14420.x = _4148.x;
                _14420.y = _4148.y;
                _14420.z = _4148.z;
                float _4156 = fract(sin(dot(_3293._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3886 = sin(_4156);
                float _3888 = cos(_4156);
                float3 _4271 = fast::normalize(_3293._m1);
                float _4292 = 0.5 * _4271.z;
                float4 _4330 = _1412.sample(_1412Smplr, _3293._m7);
                float4 _4337 = _1412.sample(_1412Smplr, _3293._m7);
                float _4302 = fast::max(0.25, _4330.y) * (1.0 - (_4337.x * _325._m16));
                float3 _15823;
                _15823 = float3(0.0);
                for (int _15822 = 0; _15822 < _325._m27; )
                {
                    float3 _4390 = (_325._m29[_15822]._m1.xyz * _325._m29[_15822]._m1.w) * _325._m13;
                    _15823 += (powr(fast::max(mix(float3(dot(_4390, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4390, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15822]._m0.z, 0.0));
                    _15822++;
                    continue;
                }
                float3 _4325 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _4271, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _4302, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4292)) + (((_15823 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4302), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4292));
                float3 _15835;
                float3 _15838;
                if (_325._m23 == 0)
                {
                    int3 _4431 = clamp(int3(floor(((_3293._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _4452 = ((((_4431.z * int(_325._m5._m3.y)) + _4431.y) * int(_325._m5._m3.x)) + _4431.x) * 2;
                    int _4458 = _4452 + 1;
                    float3 _15836;
                    float3 _15839;
                    _15839 = float3(0.0);
                    _15836 = float3(0.0);
                    float3 _16435;
                    float3 _16436;
                    for (int _15824 = 0; _15824 < _1323._m0[_4458]; _15839 = _16436, _15836 = _16435, _15824++)
                    {
                        int _4201 = _1323._m0[_4452] + _15824;
                        do
                        {
                            float3 _4495 = _2787._m1[_1340._m0[_4201]]._m0.xyz - _3293._m0;
                            float _4504 = fast::clamp(1.0 - (length(_4495) / _2787._m1[_1340._m0[_4201]]._m0.w), 0.0, 1.0);
                            if (_4504 <= 0.0)
                            {
                                _16436 = _15839;
                                _16435 = _15836;
                                break;
                            }
                            float3 _4518 = fast::normalize(_325._m2 * float4(_4495, 0.0)).xyz;
                            float _4533 = dot(_4518, _15821);
                            float _16283;
                            if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                            {
                                _16283 = abs(_4533);
                            }
                            else
                            {
                                _16283 = fast::max(0.0, _4533);
                            }
                            if ((_4504 * _16283) <= 0.0)
                            {
                                _16436 = _15839;
                                _16435 = _15836;
                                break;
                            }
                            float3 _4605 = (_2787._m1[_1340._m0[_4201]]._m1.xyz * _2787._m1[_1340._m0[_4201]]._m1.w) * _325._m13;
                            float3 _4618 = powr(fast::max(mix(float3(dot(_4605, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4605, float3(_325._m14)) * _4504, float3(0.0)), float3(2.2000000476837158203125));
                            float _16341;
                            do
                            {
                                if (_2787._m1[_1340._m0[_4201]]._m2.x < 0.0)
                                {
                                    _16341 = 1.0;
                                    break;
                                }
                                float2 _4681 = float2(int2(_2135.get_width(), _2135.get_height()));
                                float2 _4688 = _2787._m1[_1340._m0[_4201]]._m2 / _4681;
                                float3 _4698 = _3293._m0 - _2787._m1[_1340._m0[_4201]]._m0.xyz;
                                float _4710 = ((_2787._m1[_1340._m0[_4201]]._m0.w * 3.0) * (length(_4698) / _2787._m1[_1340._m0[_4201]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4732 = (_3293._m0 + ((_3293._m1 * _4710) * (1.0 - fast::max(dot(_3293._m1, fast::normalize(-_4698)), 0.0)))) - _2787._m1[_1340._m0[_4201]]._m0.xyz;
                                float _4738 = length(_4732) / _2787._m1[_1340._m0[_4201]]._m0.w;
                                float3 _4869 = abs(_4732);
                                float _4871 = _4869.x;
                                float _4873 = _4869.y;
                                bool _4874 = _4871 >= _4873;
                                bool _4882;
                                if (_4874)
                                {
                                    _4882 = _4871 >= _4869.z;
                                }
                                else
                                {
                                    _4882 = _4874;
                                }
                                int _16286;
                                if (_4882)
                                {
                                    _16286 = (_4732.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4908 = _4873 >= _4871;
                                    bool _4916;
                                    if (_4908)
                                    {
                                        _4916 = _4873 >= _4869.z;
                                    }
                                    else
                                    {
                                        _4916 = _4908;
                                    }
                                    int _16288;
                                    if (_4916)
                                    {
                                        _16288 = (_4732.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16288 = (_4732.z > 0.0) ? 4 : 5;
                                    }
                                    _16286 = _16288;
                                }
                                float3 _16291;
                                float3 _16296;
                                if (_16286 == 0)
                                {
                                    _16296 = float3(0.0, -1.0, 0.0);
                                    _16291 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16292;
                                    float3 _16297;
                                    if (_16286 == 1)
                                    {
                                        _16297 = float3(0.0, -1.0, 0.0);
                                        _16292 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16293;
                                        float3 _16298;
                                        if (_16286 == 2)
                                        {
                                            _16298 = float3(0.0, 0.0, 1.0);
                                            _16293 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4980 = _16286 == 3;
                                            float3 _16294;
                                            if (_4980)
                                            {
                                                _16294 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16294 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16286 == 4));
                                            }
                                            _16298 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4980));
                                            _16293 = _16294;
                                        }
                                        _16297 = _16298;
                                        _16292 = _16293;
                                    }
                                    _16296 = _16297;
                                    _16291 = _16292;
                                }
                                float2 _4750 = float2(0.5) / _4681;
                                float2 _4753 = _4688 + _4750;
                                float2 _4759 = (_4688 + float2(0.03125)) - _4750;
                                float _4766 = _4504 * fast::clamp(1.0 - (_3303 * 0.00048828125), 0.0, 1.0);
                                int _16301;
                                if (_4766 > 0.300000011920928955078125)
                                {
                                    _16301 = 1;
                                }
                                else
                                {
                                    _16301 = (_4766 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4779 = max(1, (_325._m18 / _16301));
                                float _16303;
                                _16303 = 0.0;
                                float _4853;
                                for (int _16302 = 0; _16302 < _4779; _16303 = _4853, _16302++)
                                {
                                    float3 _4825 = _4732 + (((_16291 * ((_3888 * _2402[_16302].x) - (_3886 * _2402[_16302].y))) - (_16296 * ((_3886 * _2402[_16302].x) + (_3888 * _2402[_16302].y)))) * _4710);
                                    float3 _4997 = abs(_4825);
                                    float _4999 = _4997.x;
                                    float _5001 = _4997.y;
                                    bool _5002 = _4999 >= _5001;
                                    bool _5010;
                                    if (_5002)
                                    {
                                        _5010 = _4999 >= _4997.z;
                                    }
                                    else
                                    {
                                        _5010 = _5002;
                                    }
                                    float _16304;
                                    float _16309;
                                    float _16314;
                                    int _16319;
                                    if (_5010)
                                    {
                                        bool _5016 = _4825.x > 0.0;
                                        float _16305;
                                        if (_5016)
                                        {
                                            _16305 = -_4825.z;
                                        }
                                        else
                                        {
                                            _16305 = _4825.z;
                                        }
                                        _16319 = _5016 ? 0 : 1;
                                        _16314 = _4999;
                                        _16309 = -_4825.y;
                                        _16304 = _16305;
                                    }
                                    else
                                    {
                                        bool _5036 = _5001 >= _4999;
                                        bool _5044;
                                        if (_5036)
                                        {
                                            _5044 = _5001 >= _4997.z;
                                        }
                                        else
                                        {
                                            _5044 = _5036;
                                        }
                                        float _16306;
                                        float _16311;
                                        float _16316;
                                        int _16321;
                                        if (_5044)
                                        {
                                            bool _5050 = _4825.y > 0.0;
                                            float _16312;
                                            if (_5050)
                                            {
                                                _16312 = _4825.z;
                                            }
                                            else
                                            {
                                                _16312 = -_4825.z;
                                            }
                                            _16321 = _5050 ? 2 : 3;
                                            _16316 = _5001;
                                            _16311 = _16312;
                                            _16306 = _4825.x;
                                        }
                                        else
                                        {
                                            bool _5068 = _4825.z > 0.0;
                                            float _16308;
                                            if (_5068)
                                            {
                                                _16308 = _4825.x;
                                            }
                                            else
                                            {
                                                _16308 = -_4825.x;
                                            }
                                            _16321 = _5068 ? 4 : 5;
                                            _16316 = _4997.z;
                                            _16311 = -_4825.y;
                                            _16306 = _16308;
                                        }
                                        _16319 = _16321;
                                        _16314 = _16316;
                                        _16309 = _16311;
                                        _16304 = _16306;
                                    }
                                    float2 _5093 = (float2(_16304, _16309) / float2(2.0 * _16314)) + float2(0.5);
                                    _5093.y = 1.0 - _5093.y;
                                    float3 _4849 = float3(fast::clamp(_4688 + (_5093 * float2(0.03125)), _4753, _4759), _4738);
                                    float _16324;
                                    do
                                    {
                                        if (_16319 == 0)
                                        {
                                            _16324 = _2135.sample_compare(_2135Smplr, _4849.xy, _4738);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16319 == 1)
                                            {
                                                _16324 = _2146.sample_compare(_2146Smplr, _4849.xy, _4738);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16319 == 2)
                                                {
                                                    _16324 = _2157.sample_compare(_2157Smplr, _4849.xy, _4738);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16319 == 3)
                                                    {
                                                        _16324 = _2168.sample_compare(_2168Smplr, _4849.xy, _4738);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16319 == 4)
                                                        {
                                                            _16324 = _2179.sample_compare(_2179Smplr, _4849.xy, _4738);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16324 = _2186.sample_compare(_2186Smplr, _4849.xy, _4738);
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
                                    _4853 = _16303 + _16324;
                                }
                                _16341 = _16303 / float(_4779);
                                break;
                            } while(false);
                            if (_16341 <= 0.0)
                            {
                                _16436 = _15839;
                                _16435 = _15836;
                                break;
                            }
                            _16436 = _15839 + ((_4618 * _16283) * _16341);
                            _16435 = _15836 + (((_4618 * _16341) * _14420.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4518 + _3298), _15821)), _15820.w));
                            break;
                        } while(false);
                    }
                    _15838 = _15839;
                    _15835 = _15836;
                }
                else
                {
                    _15838 = float3(0.0);
                    _15835 = float3(0.0);
                }
                float3 _15834;
                float3 _15837;
                _15837 = _15838;
                _15834 = _15835;
                spvUnsafeArray<uint4, 4> _4169;
                float3 _16628;
                float3 _16629;
                for (int _15825 = 0; _15825 < _2817._m0; _15837 = _16629, _15834 = _16628, _15825++)
                {
                    _4169[0] = _2824._m0[0u];
                    _4169[1] = _2824._m0[1u];
                    _4169[2] = _2824._m0[2u];
                    _4169[3] = _2824._m0[3u];
                    if ((_4169[_15825 >> 7][(_15825 >> 5) & 3] & (1u << uint(_15825 & 31))) != 0u)
                    {
                        float3 _16255;
                        float3 _16256;
                        do
                        {
                            float3 _5219 = _2817._m1[_15825]._m0.xyz - _3293._m0;
                            float _5228 = fast::clamp(1.0 - (length(_5219) / _2817._m1[_15825]._m0.w), 0.0, 1.0);
                            if (_5228 <= 0.0)
                            {
                                _16256 = _15837;
                                _16255 = _15834;
                                break;
                            }
                            float3 _5242 = fast::normalize(_325._m2 * float4(_5219, 0.0)).xyz;
                            float _5257 = dot(_5242, _15821);
                            float _16103;
                            if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                            {
                                _16103 = abs(_5257);
                            }
                            else
                            {
                                _16103 = fast::max(0.0, _5257);
                            }
                            if ((_5228 * _16103) <= 0.0)
                            {
                                _16256 = _15837;
                                _16255 = _15834;
                                break;
                            }
                            float3 _5329 = (_2817._m1[_15825]._m1.xyz * _2817._m1[_15825]._m1.w) * _325._m13;
                            float3 _5342 = powr(fast::max(mix(float3(dot(_5329, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5329, float3(_325._m14)) * _5228, float3(0.0)), float3(2.2000000476837158203125));
                            float _16161;
                            do
                            {
                                if (_2817._m1[_15825]._m2.x < 0.0)
                                {
                                    _16161 = 1.0;
                                    break;
                                }
                                float2 _5405 = float2(int2(_2135.get_width(), _2135.get_height()));
                                float2 _5412 = _2817._m1[_15825]._m2 / _5405;
                                float3 _5422 = _3293._m0 - _2817._m1[_15825]._m0.xyz;
                                float _5434 = ((_2817._m1[_15825]._m0.w * 3.0) * (length(_5422) / _2817._m1[_15825]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5456 = (_3293._m0 + ((_3293._m1 * _5434) * (1.0 - fast::max(dot(_3293._m1, fast::normalize(-_5422)), 0.0)))) - _2817._m1[_15825]._m0.xyz;
                                float _5462 = length(_5456) / _2817._m1[_15825]._m0.w;
                                float3 _5593 = abs(_5456);
                                float _5595 = _5593.x;
                                float _5597 = _5593.y;
                                bool _5598 = _5595 >= _5597;
                                bool _5606;
                                if (_5598)
                                {
                                    _5606 = _5595 >= _5593.z;
                                }
                                else
                                {
                                    _5606 = _5598;
                                }
                                int _16106;
                                if (_5606)
                                {
                                    _16106 = (_5456.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5632 = _5597 >= _5595;
                                    bool _5640;
                                    if (_5632)
                                    {
                                        _5640 = _5597 >= _5593.z;
                                    }
                                    else
                                    {
                                        _5640 = _5632;
                                    }
                                    int _16108;
                                    if (_5640)
                                    {
                                        _16108 = (_5456.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16108 = (_5456.z > 0.0) ? 4 : 5;
                                    }
                                    _16106 = _16108;
                                }
                                float3 _16111;
                                float3 _16116;
                                if (_16106 == 0)
                                {
                                    _16116 = float3(0.0, -1.0, 0.0);
                                    _16111 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16112;
                                    float3 _16117;
                                    if (_16106 == 1)
                                    {
                                        _16117 = float3(0.0, -1.0, 0.0);
                                        _16112 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16113;
                                        float3 _16118;
                                        if (_16106 == 2)
                                        {
                                            _16118 = float3(0.0, 0.0, 1.0);
                                            _16113 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5704 = _16106 == 3;
                                            float3 _16114;
                                            if (_5704)
                                            {
                                                _16114 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16114 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16106 == 4));
                                            }
                                            _16118 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5704));
                                            _16113 = _16114;
                                        }
                                        _16117 = _16118;
                                        _16112 = _16113;
                                    }
                                    _16116 = _16117;
                                    _16111 = _16112;
                                }
                                float2 _5474 = float2(0.5) / _5405;
                                float2 _5477 = _5412 + _5474;
                                float2 _5483 = (_5412 + float2(0.03125)) - _5474;
                                float _5490 = _5228 * fast::clamp(1.0 - (_3303 * 0.00048828125), 0.0, 1.0);
                                int _16121;
                                if (_5490 > 0.300000011920928955078125)
                                {
                                    _16121 = 1;
                                }
                                else
                                {
                                    _16121 = (_5490 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5503 = max(1, (_325._m18 / _16121));
                                float _16123;
                                _16123 = 0.0;
                                float _5577;
                                for (int _16122 = 0; _16122 < _5503; _16123 = _5577, _16122++)
                                {
                                    float3 _5549 = _5456 + (((_16111 * ((_3888 * _2402[_16122].x) - (_3886 * _2402[_16122].y))) - (_16116 * ((_3886 * _2402[_16122].x) + (_3888 * _2402[_16122].y)))) * _5434);
                                    float3 _5721 = abs(_5549);
                                    float _5723 = _5721.x;
                                    float _5725 = _5721.y;
                                    bool _5726 = _5723 >= _5725;
                                    bool _5734;
                                    if (_5726)
                                    {
                                        _5734 = _5723 >= _5721.z;
                                    }
                                    else
                                    {
                                        _5734 = _5726;
                                    }
                                    float _16124;
                                    float _16129;
                                    float _16134;
                                    int _16139;
                                    if (_5734)
                                    {
                                        bool _5740 = _5549.x > 0.0;
                                        float _16125;
                                        if (_5740)
                                        {
                                            _16125 = -_5549.z;
                                        }
                                        else
                                        {
                                            _16125 = _5549.z;
                                        }
                                        _16139 = _5740 ? 0 : 1;
                                        _16134 = _5723;
                                        _16129 = -_5549.y;
                                        _16124 = _16125;
                                    }
                                    else
                                    {
                                        bool _5760 = _5725 >= _5723;
                                        bool _5768;
                                        if (_5760)
                                        {
                                            _5768 = _5725 >= _5721.z;
                                        }
                                        else
                                        {
                                            _5768 = _5760;
                                        }
                                        float _16126;
                                        float _16131;
                                        float _16136;
                                        int _16141;
                                        if (_5768)
                                        {
                                            bool _5774 = _5549.y > 0.0;
                                            float _16132;
                                            if (_5774)
                                            {
                                                _16132 = _5549.z;
                                            }
                                            else
                                            {
                                                _16132 = -_5549.z;
                                            }
                                            _16141 = _5774 ? 2 : 3;
                                            _16136 = _5725;
                                            _16131 = _16132;
                                            _16126 = _5549.x;
                                        }
                                        else
                                        {
                                            bool _5792 = _5549.z > 0.0;
                                            float _16128;
                                            if (_5792)
                                            {
                                                _16128 = _5549.x;
                                            }
                                            else
                                            {
                                                _16128 = -_5549.x;
                                            }
                                            _16141 = _5792 ? 4 : 5;
                                            _16136 = _5721.z;
                                            _16131 = -_5549.y;
                                            _16126 = _16128;
                                        }
                                        _16139 = _16141;
                                        _16134 = _16136;
                                        _16129 = _16131;
                                        _16124 = _16126;
                                    }
                                    float2 _5817 = (float2(_16124, _16129) / float2(2.0 * _16134)) + float2(0.5);
                                    _5817.y = 1.0 - _5817.y;
                                    float3 _5573 = float3(fast::clamp(_5412 + (_5817 * float2(0.03125)), _5477, _5483), _5462);
                                    float _16144;
                                    do
                                    {
                                        if (_16139 == 0)
                                        {
                                            _16144 = _2135.sample_compare(_2135Smplr, _5573.xy, _5462);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16139 == 1)
                                            {
                                                _16144 = _2146.sample_compare(_2146Smplr, _5573.xy, _5462);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16139 == 2)
                                                {
                                                    _16144 = _2157.sample_compare(_2157Smplr, _5573.xy, _5462);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16139 == 3)
                                                    {
                                                        _16144 = _2168.sample_compare(_2168Smplr, _5573.xy, _5462);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16139 == 4)
                                                        {
                                                            _16144 = _2179.sample_compare(_2179Smplr, _5573.xy, _5462);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16144 = _2186.sample_compare(_2186Smplr, _5573.xy, _5462);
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
                                    _5577 = _16123 + _16144;
                                }
                                _16161 = _16123 / float(_5503);
                                break;
                            } while(false);
                            if (_16161 <= 0.0)
                            {
                                _16256 = _15837;
                                _16255 = _15834;
                                break;
                            }
                            _16256 = _15837 + ((_5342 * _16103) * _16161);
                            _16255 = _15834 + (((_5342 * _16161) * _14420.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5242 + _3298), _15821)), _15820.w));
                            break;
                        } while(false);
                        _16629 = _16256;
                        _16628 = _16255;
                    }
                    else
                    {
                        _16629 = _15837;
                        _16628 = _15834;
                    }
                }
                float3 _15888;
                do
                {
                    float4 _5993 = _1397.sample(_1397Smplr, _3293._m7);
                    float3 _6001 = ((_5993.xyz * 2.0) - float3(1.0)) * _325._m15;
                    float _5919 = length(_6001);
                    if (_5919 == 0.0)
                    {
                        _15888 = _15837;
                        break;
                    }
                    float _5945 = _5919 * ((dot(_3293._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _6001)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5945 == 0.0)
                    {
                        _15888 = _15837;
                        break;
                    }
                    float3 _5961 = (_3293._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                    float3 _6016 = floor(_5961);
                    float3 _6019 = _5961 - _6016;
                    float3 _6027 = (_6019 * _6019) * (float3(3.0) - (_6019 * 2.0));
                    float3 _6101 = fract(_6016 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6110 = _6101 + float3(dot(_6101, _6101.yxz + float3(19.1900005340576171875)));
                    float _6112 = _6110.x;
                    float _6114 = _6110.y;
                    float _6117 = _6110.z;
                    float3 _6144 = fract((_6016 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6153 = _6144 + float3(dot(_6144, _6144.yxz + float3(19.1900005340576171875)));
                    float _6155 = _6153.x;
                    float _6157 = _6153.y;
                    float _6160 = _6153.z;
                    float _6041 = _6027.x;
                    float3 _6187 = fract((_6016 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6196 = _6187 + float3(dot(_6187, _6187.yxz + float3(19.1900005340576171875)));
                    float _6198 = _6196.x;
                    float _6200 = _6196.y;
                    float _6203 = _6196.z;
                    float3 _6230 = fract((_6016 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6239 = _6230 + float3(dot(_6230, _6230.yxz + float3(19.1900005340576171875)));
                    float _6241 = _6239.x;
                    float _6243 = _6239.y;
                    float _6246 = _6239.z;
                    float _6059 = _6027.z;
                    float3 _6273 = fract((_6016 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6282 = _6273 + float3(dot(_6273, _6273.yxz + float3(19.1900005340576171875)));
                    float _6284 = _6282.x;
                    float _6286 = _6282.y;
                    float _6289 = _6282.z;
                    float3 _6316 = fract((_6016 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6325 = _6316 + float3(dot(_6316, _6316.yxz + float3(19.1900005340576171875)));
                    float _6327 = _6325.x;
                    float _6329 = _6325.y;
                    float _6332 = _6325.z;
                    float3 _6359 = fract((_6016 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6368 = _6359 + float3(dot(_6359, _6359.yxz + float3(19.1900005340576171875)));
                    float _6370 = _6368.x;
                    float _6372 = _6368.y;
                    float _6375 = _6368.z;
                    float3 _6402 = fract((_6016 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6411 = _6402 + float3(dot(_6402, _6402.yxz + float3(19.1900005340576171875)));
                    float _6413 = _6411.x;
                    float _6415 = _6411.y;
                    float _6418 = _6411.z;
                    float _6096 = mix(mix(mix(dot(_6019, float3(-1.0) + (fract(float3((_6112 + _6114) * _6117, (_6112 + _6117) * _6114, (_6114 + _6117) * _6112)) * 2.0)), dot(_6019 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6155 + _6157) * _6160, (_6155 + _6160) * _6157, (_6157 + _6160) * _6155)) * 2.0)), _6041), mix(dot(_6019 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6198 + _6200) * _6203, (_6198 + _6203) * _6200, (_6200 + _6203) * _6198)) * 2.0)), dot(_6019 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6241 + _6243) * _6246, (_6241 + _6246) * _6243, (_6243 + _6246) * _6241)) * 2.0)), _6041), _6059), mix(mix(dot(_6019 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6284 + _6286) * _6289, (_6284 + _6289) * _6286, (_6286 + _6289) * _6284)) * 2.0)), dot(_6019 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6327 + _6329) * _6332, (_6327 + _6332) * _6329, (_6329 + _6332) * _6327)) * 2.0)), _6041), mix(dot(_6019 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6370 + _6372) * _6375, (_6370 + _6375) * _6372, (_6372 + _6375) * _6370)) * 2.0)), dot(_6019 - float3(1.0), float3(-1.0) + (fract(float3((_6413 + _6415) * _6418, (_6413 + _6418) * _6415, (_6415 + _6418) * _6413)) * 2.0)), _6041), _6059), _6027.y);
                    _15888 = _15837 + fast::max(float3(0.0), ((_4325 + _15837) * _5945) * fast::clamp(powr(1.019999980926513671875 - abs(_6096), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6463 = (_1000._m7 & 112) != int(0u);
                bool _6467 = (_1000._m7 & 8) != int(0u);
                bool _6470 = _1000._m14 != 0;
                float3 _15890;
                float3 _15891;
                _15891 = _15888;
                _15890 = _15834;
                float3 _16642;
                float3 _16643;
                float _16788;
                float _16019;
                for (int _15889 = 0; _15889 < _325._m27; _16019 = _16788, _15891 = _16643, _15890 = _16642, _15889++)
                {
                    float3 _6490 = fast::normalize(_325._m2 * float4(_325._m29[_15889]._m0.xyz, 0.0)).xyz;
                    float _6494 = dot(_6490, _15821);
                    float _15987;
                    if ((_6463 || _6467) || _6470)
                    {
                        _15987 = abs(_6494);
                    }
                    else
                    {
                        _15987 = fast::max(0.0, _6494);
                    }
                    if (_15987 <= 0.0)
                    {
                        _16788 = _16019;
                        _16643 = _15891;
                        _16642 = _15890;
                        continue;
                    }
                    float _16032;
                    if (_325._m29[_15889]._m5 > 0.0)
                    {
                        float _6609 = mix(1.0, _1590.sample(_1590Smplr, (((_3293._m0.xy + (_325._m41.xy * (_325._m41.z - _3293._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15889]._m5 * fast::clamp(1.0 - ((_3293._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        if (_6609 <= 0.0)
                        {
                            _16788 = _16019;
                            _16643 = _15891;
                            _16642 = _15890;
                            continue;
                        }
                        _16032 = _6609;
                    }
                    else
                    {
                        _16032 = 1.0;
                    }
                    float _16014;
                    do
                    {
                        if (_325._m29[_15889]._m3 == 0)
                        {
                            _16014 = 1.0;
                            break;
                        }
                        float2 _6661 = float2(1.0) / float2(int3(_1705.get_width(), _1705.get_height(), _1705.get_array_size()).xy);
                        bool _16006;
                        float _16015;
                        int _15990 = 0;
                        for (;;)
                        {
                            if (_15990 < _325._m29[_15889]._m3)
                            {
                                int _6744 = _15990 / 4;
                                int _6746 = spvSMod(_15990, 4);
                                float4 _6762 = _325._m29[_15889]._m7[_15990] * float4(_3293._m0 + (_4271 * _325._m29[_15889]._m2[_6744][_6746]), 1.0);
                                float _6765 = _6762.x * 0.5;
                                float _6766 = _6765 + 0.5;
                                float _6769 = _6762.y * 0.5;
                                float _6770 = 0.5 - _6769;
                                float _6772 = _6762.z;
                                float3 _6773 = float3(_6766, _6770, _6772);
                                float _6789 = _6661.x * 2.0;
                                float _6790 = fast::min(fast::min(_6766, _6770), fast::min(0.5 - _6765, _6769 + 0.5)) - _6789;
                                if ((isunordered(_6790, 0.0) || _6790 < 0.0))
                                {
                                    _15990++;
                                    continue;
                                }
                                float _6838 = float(_325._m29[_15889]._m4 + _15990);
                                int _15991;
                                float _15992;
                                _15992 = 0.0;
                                _15991 = -1;
                                float _16013;
                                for (; _15991 <= 1; _15992 = _16013, _15991++)
                                {
                                    _16013 = _15992;
                                    for (int _16011 = -1; _16011 <= 1; )
                                    {
                                        float4 _6865 = float4(_6773.xy + (float2(float(_15991), float(_16011)) * _6661), _6838, _6772);
                                        _16013 += _1705.sample_compare(_1705Smplr, _6865.xy, uint(rint(_6865.z)), _6772);
                                        _16011++;
                                        continue;
                                    }
                                }
                                float _6879 = _15992 * 0.111111111938953399658203125;
                                int _6810 = _15990 + 1;
                                bool _6816 = _325._m29[_15889]._m6 > 0.0;
                                float _15993;
                                if ((_6810 == _325._m29[_15889]._m3) && _6816)
                                {
                                    _15993 = mix(1.0, _6879, fast::clamp(_6790 / _325._m29[_15889]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15993 = _6879;
                                }
                                float _6686 = _6790 * 10.0;
                                bool _6688 = _6686 < 1.0;
                                bool _6695;
                                if (_6688)
                                {
                                    _6695 = _6810 < _325._m29[_15889]._m3;
                                }
                                else
                                {
                                    _6695 = _6688;
                                }
                                float _16003;
                                if (_6695)
                                {
                                    float4 _6904 = _325._m29[_15889]._m7[_6810] * float4(_3293._m0 + (_4271 * _325._m29[_15889]._m2[_6810 / 4][spvSMod(_6810, 4)]), 1.0);
                                    float _6907 = _6904.x * 0.5;
                                    float _6908 = _6907 + 0.5;
                                    float _6911 = _6904.y * 0.5;
                                    float _6912 = 0.5 - _6911;
                                    float _6914 = _6904.z;
                                    float3 _6915 = float3(_6908, _6912, _6914);
                                    float _6932 = fast::min(fast::min(_6908, _6912), fast::min(0.5 - _6907, _6911 + 0.5)) - _6789;
                                    float _16004;
                                    if (_6932 >= 0.0)
                                    {
                                        float _6980 = float(_325._m29[_15889]._m4 + _6810);
                                        int _15998;
                                        float _15999;
                                        _15999 = 0.0;
                                        _15998 = -1;
                                        float _16010;
                                        for (; _15998 <= 1; _15999 = _16010, _15998++)
                                        {
                                            _16010 = _15999;
                                            for (int _16008 = -1; _16008 <= 1; )
                                            {
                                                float4 _7007 = float4(_6915.xy + (float2(float(_15998), float(_16008)) * _6661), _6980, _6914);
                                                _16010 += _1705.sample_compare(_1705Smplr, _7007.xy, uint(rint(_7007.z)), _6914);
                                                _16008++;
                                                continue;
                                            }
                                        }
                                        float _7021 = _15999 * 0.111111111938953399658203125;
                                        float _16000;
                                        if (((_15990 + 2) == _325._m29[_15889]._m3) && _6816)
                                        {
                                            _16000 = mix(1.0, _7021, fast::clamp(_6932 / _325._m29[_15889]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16000 = _7021;
                                        }
                                        _16004 = mix(_16000, _15993, _6686);
                                    }
                                    else
                                    {
                                        float _16005;
                                        if (_6816)
                                        {
                                            _16005 = mix(1.0, _15993, _6686);
                                        }
                                        else
                                        {
                                            _16005 = _15993;
                                        }
                                        _16004 = _16005;
                                    }
                                    _16003 = _16004;
                                }
                                else
                                {
                                    _16003 = _15993;
                                }
                                _16015 = _16003;
                                _16006 = true;
                                break;
                            }
                            else
                            {
                                _16015 = _16019;
                                _16006 = false;
                                break;
                            }
                        }
                        if (_16006)
                        {
                            _16014 = _16015;
                            break;
                        }
                        _16014 = 1.0;
                        break;
                    } while(false);
                    float _6536 = _16032 * _16014;
                    if (_6536 <= 0.0)
                    {
                        _16788 = _16014;
                        _16643 = _15891;
                        _16642 = _15890;
                        continue;
                    }
                    float3 _7041 = (_325._m29[_15889]._m1.xyz * _325._m29[_15889]._m1.w) * _325._m13;
                    float3 _7054 = powr(fast::max(mix(float3(dot(_7041, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7041, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _16788 = _16014;
                    _16643 = _15891 + ((_7054 * _15987) * _6536);
                    _16642 = _15890 + (((_7054 * _6536) * _14420.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6490 + _3298), _15821)), _15820.w));
                }
                _15898 = _15890;
                _15893 = _15891;
                _15892 = _4325;
            }
            else
            {
                _15898 = float3(0.0);
                _15893 = float3(0.0);
                _15892 = float3(0.0);
            }
            float3 _15907;
            float3 _15908;
            float3 _15909;
            if (_3874 > 0.0)
            {
                float3 _3912 = float3(_3874);
                bool _7106;
                if (_3313)
                {
                    _7106 = (_1000._m7 & 120) == 0;
                }
                else
                {
                    _7106 = _3313;
                }
                float3 _7109 = fast::normalize(_3293._m1);
                float3 _15895;
                _15895 = float3(0.0);
                float3 _16644;
                for (int _15894 = 0; _15894 < _325._m27; _15895 = _16644, _15894++)
                {
                    float _7122 = dot(_325._m29[_15894]._m0.xyz, _7109);
                    float _15965;
                    if (_7106)
                    {
                        _15965 = fast::max(0.0, _7122);
                    }
                    else
                    {
                        _15965 = abs(_7122);
                    }
                    if (_15965 <= 0.0)
                    {
                        _16644 = _15895;
                        continue;
                    }
                    float _15967;
                    if (_325._m29[_15894]._m5 > 0.0)
                    {
                        _15967 = mix(1.0, _1590.sample(_1590Smplr, (((_3293._m0.xy + (_325._m41.xy * (_325._m41.z - _3293._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15894]._m5 * fast::clamp(1.0 - ((_3293._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _15967 = 1.0;
                    }
                    float _15980;
                    if (_15967 > 0.0)
                    {
                        float _15970;
                        do
                        {
                            int _7238 = _325._m29[_15894]._m3 - 1;
                            if (_7238 < 0)
                            {
                                _15970 = 1.0;
                                break;
                            }
                            float4 _7319 = _325._m29[_15894]._m7[_7238] * float4(_3293._m0 + (_7109 * _325._m29[_15894]._m2[_7238 / 4][spvSMod(_7238, 4)]), 1.0);
                            float _7322 = _7319.x * 0.5;
                            float _7323 = _7322 + 0.5;
                            float _7326 = _7319.y * 0.5;
                            float _7327 = 0.5 - _7326;
                            float _7329 = _7319.z;
                            float _7347 = fast::min(fast::min(_7323, _7327), fast::min(0.5 - _7322, _7326 + 0.5)) - ((float2(1.0) / float2(int3(_1705.get_width(), _1705.get_height(), _1705.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7347, 0.0) || _7347 < 0.0))
                            {
                                _15970 = 1.0;
                                break;
                            }
                            float4 _7274 = float4(_7323, _7327, float(_325._m29[_15894]._m4 + _7238), _7329);
                            float _7276 = _1705.sample_compare(_1705Smplr, _7274.xy, uint(rint(_7274.z)), _7329);
                            float _15969;
                            if (_325._m29[_15894]._m6 > 0.0)
                            {
                                _15969 = mix(1.0, _7276, fast::clamp(_7347 / _325._m29[_15894]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _15969 = _7276;
                            }
                            _15970 = _15969;
                            break;
                        } while(false);
                        _15980 = _15967 * _15970;
                    }
                    else
                    {
                        _15980 = _15967;
                    }
                    float3 _7369 = (_325._m29[_15894]._m1.xyz * _325._m29[_15894]._m1.w) * _325._m13;
                    _16644 = _15895 + ((powr(fast::max(mix(float3(dot(_7369, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7369, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15965) * _15980);
                }
                _15909 = mix(_15892, _3293._m9, _3912);
                _15908 = mix(_15893, _3293._m10 + _15895, _3912);
                _15907 = _15898 * (1.0 - _3874);
            }
            else
            {
                _15909 = _15892;
                _15908 = _15893;
                _15907 = _15898;
            }
            float4 _3433 = out.m_3287;
            float3 _7403 = powr(fast::max((powr(fast::max(_3433.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15909 * (1.0 - (in.m_3235 * _325._m16))) + _15908)) + _15907, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3287.x = _7403.x;
            out.m_3287.y = _7403.y;
            out.m_3287.z = _7403.z;
            float4 _3446 = out.m_3287;
            float _7411 = _325._m6.w * _325._m34;
            float3 _7485 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
            float3 _7486 = -_7485;
            float _7438 = _7486.z;
            float _7442 = fast::min(_7438, _3293._m0.z);
            float _7446 = fast::max(_7438, _3293._m0.z);
            float _7449 = _7446 - _7442;
            float _15956;
            if (_7449 > 1.0)
            {
                _15956 = ((fast::min(_7446, _325._m35) - fast::min(_7442, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_7442, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_7446, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _7449;
            }
            else
            {
                _15956 = exp((-fast::max((0.5 * (_7442 + _7446)) - _325._m35, 0.0)) / _325._m37);
            }
            float3 _3459 = mix(_3446.xyz, _325._m6.xyz, float3(_7411 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3303 * mix(_15956, 1.0, _325._m36))));
            out.m_3287.x = _3459.x;
            out.m_3287.y = _3459.y;
            out.m_3287.z = _3459.z;
            float _15961;
            do
            {
                if (_325._m6.w <= 0.0)
                {
                    _15961 = 0.0;
                    break;
                }
                float _15957;
                do
                {
                    if (_325._m28.y <= 0.0)
                    {
                        _15957 = 0.0;
                        break;
                    }
                    _15957 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_7486, _3293._m0));
                    break;
                } while(false);
                float _15960;
                do
                {
                    if (_325._m7.w <= 0.0)
                    {
                        _15960 = 0.0;
                        break;
                    }
                    float _15959;
                    _15959 = 0.0;
                    for (int _15958 = 0; _15958 < 16; )
                    {
                        float2 _7653 = mix(_7486.xy, _3293._m0.xy, float2((float(_15958) + 0.5) * 0.0625));
                        float2 _7664 = fast::min(_7653 - _325._m8.xy, _325._m8.zw - _7653);
                        _15959 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_7664.x, _7664.y)));
                        _15958++;
                        continue;
                    }
                    _15960 = 1.0 - exp(-(((_15959 * 0.375) * distance(_7486.xy, _3293._m0.xy)) / _325._m7.w));
                    break;
                } while(false);
                _15961 = _325._m6.w * fast::max(_15957, _15960);
                break;
            } while(false);
            if (_15961 > 0.0)
            {
                float4 _3475 = out.m_3287;
                float3 _7704 = fast::normalize(_3293._m0 + _7485);
                float4 _7738 = _898.sample(_898Smplr, float3(-_7704.x, _7704.yz));
                float _7761 = fast::max(dot(_7704, _325._m31.xyz), 0.0);
                float _7765 = 1.0 - abs(_7704.z);
                float _15963;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _15963 = 0.0;
                        break;
                    }
                    float3 _7820 = fast::normalize(_7704);
                    float _7822 = _7820.z;
                    float _15962;
                    if (_7822 > 0.0)
                    {
                        _15962 = fast::clamp((fast::max(_325._m35 - _7438, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_7438, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_7822 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15962 = 1.0;
                    }
                    _15963 = (_7411 * (1.0 - smoothstep(0.0, _325._m7.z, _7822))) * mix(_15962, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _3483 = mix(_3475.xyz, mix((_7738.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_7761 * _7761) * _7761) * _7761) * _7765) * _7765) + (0.5 * powr(_7761, 64.0)))), _325._m6.xyz, float3(fast::max(_15963, _325._m6.w * _325._m30.w))), float3(_15961));
                out.m_3287.x = _3483.x;
                out.m_3287.y = _3483.y;
                out.m_3287.z = _3483.z;
            }
        }
        else
        {
            float4 _14970;
            if ((_1000._m14 & 33554432) == 33554432)
            {
                float3 _7952 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _7953 = -_7952;
                float3 _7908 = fast::normalize(_3293._m0 + _7952);
                float3 _7913 = faceforward(fast::normalize(_3293._m1), _7908, _3293._m1);
                float _7918 = fast::clamp(1.0 + dot(_7913, _7908), 0.0, 1.0);
                float3 _7921 = reflect(_7908, _7913);
                float4 _7969 = _898.sample(_898Smplr, float3(-_7921.x, _7921.yz));
                float _7992 = fast::max(dot(_7921, _325._m31.xyz), 0.0);
                float _7996 = 1.0 - abs(_7921.z);
                float _14969;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _14969 = 0.0;
                        break;
                    }
                    float3 _8051 = fast::normalize(_7921);
                    float _8053 = _8051.z;
                    float _14968;
                    if (_8053 > 0.0)
                    {
                        float _8057 = _7953.z;
                        _14968 = fast::clamp((fast::max(_325._m35 - _8057, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_8057, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_8053 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14968 = 1.0;
                    }
                    _14969 = ((_325._m6.w * _325._m34) * (1.0 - smoothstep(0.0, _325._m7.z, _8053))) * mix(_14968, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _7980 = mix((_7969.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_7992 * _7992) * _7992) * _7992) * _7996) * _7996) + (0.5 * powr(_7992, 64.0)))), _325._m6.xyz, float3(fast::max(_14969, _325._m6.w * _325._m30.w)));
                _14970 = float4(_7980, mix(0.07999999821186065673828125, 1.0, (((_7918 * _7918) * _7918) * _7918) * _7918)) * _3293._m8;
            }
            else
            {
                float4 _14967;
                do
                {
                    if ((_1000._m14 & 2048) == 2048)
                    {
                        _14967 = mix(_1115.sample(_1115Smplr, _3293._m6), _1119.sample(_1119Smplr, _3293._m6), float4(_1000._m21));
                        break;
                    }
                    _14967 = _1115.sample(_1115Smplr, _3293._m6);
                    break;
                } while(false);
                _14970 = _14967 * _3293._m8;
            }
            float4 _14973;
            if (_325._m26 == 2)
            {
                float3 _14971;
                do
                {
                    int3 _8215 = clamp(int3(floor(((_3293._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _8242 = (((((_8215.z * int(_325._m5._m3.y)) + _8215.y) * int(_325._m5._m3.x)) + _8215.x) * 2) + 1;
                    if (_1323._m0[_8242] < 3)
                    {
                        _14971 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1323._m0[_8242] < 6)
                        {
                            _14971 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1323._m0[_8242] < 9)
                            {
                                _14971 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14971 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8164 = _14971 * (0.5 + dot(_14970.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14673 = _14970;
                _14673.x = _8164.x;
                _14673.y = _8164.y;
                _14673.z = _8164.z;
                _14973 = _14673;
            }
            else
            {
                _14973 = _14970;
            }
            out.m_3287 = _14973;
            if ((_1000._m14 & 65536) == 65536)
            {
                float _8279 = fast::clamp((_3303 - _325._m17) * 0.0078125, 0.0, 1.0);
                float3 _15173;
                float3 _15174;
                float3 _15179;
                if (_8279 < 1.0)
                {
                    float4 _15101;
                    float3 _15102;
                    if ((_1000._m14 & 131072) == 131072)
                    {
                        _15102 = fast::normalize(_3293._m3);
                        _15101 = float4(_14973.xyz, powr(1.0 + _1000._m11, 4.0));
                    }
                    else
                    {
                        float3 _8411 = float3(_3293._m6, 1.0);
                        float3 _8422 = float3(_1000._m9, _1000._m9, 1.0);
                        float3 _8446 = float3(_3293._m6, 2.0);
                        float4 _8447 = _975.sample(_975Smplr, _8446.xy, uint(rint(_8446.z)));
                        float2 _8479;
                        _8479.x = _975.calculate_clamped_lod(_975Smplr, _3293._m6);
                        _8479.y = _975.calculate_unclamped_lod(_975Smplr, _3293._m6);
                        float _8501 = powr(1.0 + (_1000._m11 * _8447.w), 4.0);
                        _15102 = fast::normalize(float3x3(_3293._m4, _3293._m5, _3293._m3) * (((_975.sample(_975Smplr, _8411.xy, uint(rint(_8411.z))).xyz * 2.0) - float3(1.0)) * _8422));
                        _15101 = float4(_8447.xyz * _1000._m10, _8501 * fast::min(1.0 / (1.0 + (_8501 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8411.xy, uint(rint(_8411.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8422), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8501 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8411.xy, uint(rint(_8411.z)), level(fast::max(1.0, _8479.x))).xyz * 2.0) - float3(1.0)) * _8422), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8553 = powr(fast::max(_15101.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _14688;
                    _14688.x = _8553.x;
                    _14688.y = _8553.y;
                    _14688.z = _8553.z;
                    float _8561 = fract(sin(dot(_3293._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8291 = sin(_8561);
                    float _8293 = cos(_8561);
                    float3 _8676 = fast::normalize(_3293._m1);
                    float _8697 = 0.5 * _8676.z;
                    float4 _8735 = _1412.sample(_1412Smplr, _3293._m7);
                    float4 _8742 = _1412.sample(_1412Smplr, _3293._m7);
                    float _8707 = fast::max(0.25, _8735.y) * (1.0 - (_8742.x * _325._m16));
                    float3 _15104;
                    _15104 = float3(0.0);
                    for (int _15103 = 0; _15103 < _325._m27; )
                    {
                        float3 _8795 = (_325._m29[_15103]._m1.xyz * _325._m29[_15103]._m1.w) * _325._m13;
                        _15104 += (powr(fast::max(mix(float3(dot(_8795, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8795, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15103]._m0.z, 0.0));
                        _15103++;
                        continue;
                    }
                    float3 _8730 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _8676, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _8707, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8697)) + (((_15104 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8707), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8697));
                    float3 _15116;
                    float3 _15119;
                    if (_325._m23 == 0)
                    {
                        int3 _8836 = clamp(int3(floor(((_3293._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                        int _8857 = ((((_8836.z * int(_325._m5._m3.y)) + _8836.y) * int(_325._m5._m3.x)) + _8836.x) * 2;
                        int _8863 = _8857 + 1;
                        float3 _15117;
                        float3 _15120;
                        _15120 = float3(0.0);
                        _15117 = float3(0.0);
                        float3 _15738;
                        float3 _15739;
                        for (int _15105 = 0; _15105 < _1323._m0[_8863]; _15120 = _15739, _15117 = _15738, _15105++)
                        {
                            int _8606 = _1323._m0[_8857] + _15105;
                            do
                            {
                                float3 _8900 = _2787._m1[_1340._m0[_8606]]._m0.xyz - _3293._m0;
                                float _8909 = fast::clamp(1.0 - (length(_8900) / _2787._m1[_1340._m0[_8606]]._m0.w), 0.0, 1.0);
                                if (_8909 <= 0.0)
                                {
                                    _15739 = _15120;
                                    _15738 = _15117;
                                    break;
                                }
                                float3 _8923 = fast::normalize(_325._m2 * float4(_8900, 0.0)).xyz;
                                float _8938 = dot(_8923, _15102);
                                float _15586;
                                if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                                {
                                    _15586 = abs(_8938);
                                }
                                else
                                {
                                    _15586 = fast::max(0.0, _8938);
                                }
                                if ((_8909 * _15586) <= 0.0)
                                {
                                    _15739 = _15120;
                                    _15738 = _15117;
                                    break;
                                }
                                float3 _9010 = (_2787._m1[_1340._m0[_8606]]._m1.xyz * _2787._m1[_1340._m0[_8606]]._m1.w) * _325._m13;
                                float3 _9023 = powr(fast::max(mix(float3(dot(_9010, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9010, float3(_325._m14)) * _8909, float3(0.0)), float3(2.2000000476837158203125));
                                float _15644;
                                do
                                {
                                    if (_2787._m1[_1340._m0[_8606]]._m2.x < 0.0)
                                    {
                                        _15644 = 1.0;
                                        break;
                                    }
                                    float2 _9086 = float2(int2(_2135.get_width(), _2135.get_height()));
                                    float2 _9093 = _2787._m1[_1340._m0[_8606]]._m2 / _9086;
                                    float3 _9103 = _3293._m0 - _2787._m1[_1340._m0[_8606]]._m0.xyz;
                                    float _9115 = ((_2787._m1[_1340._m0[_8606]]._m0.w * 3.0) * (length(_9103) / _2787._m1[_1340._m0[_8606]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9137 = (_3293._m0 + ((_3293._m1 * _9115) * (1.0 - fast::max(dot(_3293._m1, fast::normalize(-_9103)), 0.0)))) - _2787._m1[_1340._m0[_8606]]._m0.xyz;
                                    float _9143 = length(_9137) / _2787._m1[_1340._m0[_8606]]._m0.w;
                                    float3 _9274 = abs(_9137);
                                    float _9276 = _9274.x;
                                    float _9278 = _9274.y;
                                    bool _9279 = _9276 >= _9278;
                                    bool _9287;
                                    if (_9279)
                                    {
                                        _9287 = _9276 >= _9274.z;
                                    }
                                    else
                                    {
                                        _9287 = _9279;
                                    }
                                    int _15589;
                                    if (_9287)
                                    {
                                        _15589 = (_9137.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9313 = _9278 >= _9276;
                                        bool _9321;
                                        if (_9313)
                                        {
                                            _9321 = _9278 >= _9274.z;
                                        }
                                        else
                                        {
                                            _9321 = _9313;
                                        }
                                        int _15591;
                                        if (_9321)
                                        {
                                            _15591 = (_9137.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15591 = (_9137.z > 0.0) ? 4 : 5;
                                        }
                                        _15589 = _15591;
                                    }
                                    float3 _15594;
                                    float3 _15599;
                                    if (_15589 == 0)
                                    {
                                        _15599 = float3(0.0, -1.0, 0.0);
                                        _15594 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15595;
                                        float3 _15600;
                                        if (_15589 == 1)
                                        {
                                            _15600 = float3(0.0, -1.0, 0.0);
                                            _15595 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15596;
                                            float3 _15601;
                                            if (_15589 == 2)
                                            {
                                                _15601 = float3(0.0, 0.0, 1.0);
                                                _15596 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9385 = _15589 == 3;
                                                float3 _15597;
                                                if (_9385)
                                                {
                                                    _15597 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15597 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15589 == 4));
                                                }
                                                _15601 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9385));
                                                _15596 = _15597;
                                            }
                                            _15600 = _15601;
                                            _15595 = _15596;
                                        }
                                        _15599 = _15600;
                                        _15594 = _15595;
                                    }
                                    float2 _9155 = float2(0.5) / _9086;
                                    float2 _9158 = _9093 + _9155;
                                    float2 _9164 = (_9093 + float2(0.03125)) - _9155;
                                    float _9171 = _8909 * fast::clamp(1.0 - (_3303 * 0.00048828125), 0.0, 1.0);
                                    int _15604;
                                    if (_9171 > 0.300000011920928955078125)
                                    {
                                        _15604 = 1;
                                    }
                                    else
                                    {
                                        _15604 = (_9171 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9184 = max(1, (_325._m18 / _15604));
                                    float _15606;
                                    _15606 = 0.0;
                                    float _9258;
                                    for (int _15605 = 0; _15605 < _9184; _15606 = _9258, _15605++)
                                    {
                                        float3 _9230 = _9137 + (((_15594 * ((_8293 * _2402[_15605].x) - (_8291 * _2402[_15605].y))) - (_15599 * ((_8291 * _2402[_15605].x) + (_8293 * _2402[_15605].y)))) * _9115);
                                        float3 _9402 = abs(_9230);
                                        float _9404 = _9402.x;
                                        float _9406 = _9402.y;
                                        bool _9407 = _9404 >= _9406;
                                        bool _9415;
                                        if (_9407)
                                        {
                                            _9415 = _9404 >= _9402.z;
                                        }
                                        else
                                        {
                                            _9415 = _9407;
                                        }
                                        float _15607;
                                        float _15612;
                                        float _15617;
                                        int _15622;
                                        if (_9415)
                                        {
                                            bool _9421 = _9230.x > 0.0;
                                            float _15608;
                                            if (_9421)
                                            {
                                                _15608 = -_9230.z;
                                            }
                                            else
                                            {
                                                _15608 = _9230.z;
                                            }
                                            _15622 = _9421 ? 0 : 1;
                                            _15617 = _9404;
                                            _15612 = -_9230.y;
                                            _15607 = _15608;
                                        }
                                        else
                                        {
                                            bool _9441 = _9406 >= _9404;
                                            bool _9449;
                                            if (_9441)
                                            {
                                                _9449 = _9406 >= _9402.z;
                                            }
                                            else
                                            {
                                                _9449 = _9441;
                                            }
                                            float _15609;
                                            float _15614;
                                            float _15619;
                                            int _15624;
                                            if (_9449)
                                            {
                                                bool _9455 = _9230.y > 0.0;
                                                float _15615;
                                                if (_9455)
                                                {
                                                    _15615 = _9230.z;
                                                }
                                                else
                                                {
                                                    _15615 = -_9230.z;
                                                }
                                                _15624 = _9455 ? 2 : 3;
                                                _15619 = _9406;
                                                _15614 = _15615;
                                                _15609 = _9230.x;
                                            }
                                            else
                                            {
                                                bool _9473 = _9230.z > 0.0;
                                                float _15611;
                                                if (_9473)
                                                {
                                                    _15611 = _9230.x;
                                                }
                                                else
                                                {
                                                    _15611 = -_9230.x;
                                                }
                                                _15624 = _9473 ? 4 : 5;
                                                _15619 = _9402.z;
                                                _15614 = -_9230.y;
                                                _15609 = _15611;
                                            }
                                            _15622 = _15624;
                                            _15617 = _15619;
                                            _15612 = _15614;
                                            _15607 = _15609;
                                        }
                                        float2 _9498 = (float2(_15607, _15612) / float2(2.0 * _15617)) + float2(0.5);
                                        _9498.y = 1.0 - _9498.y;
                                        float3 _9254 = float3(fast::clamp(_9093 + (_9498 * float2(0.03125)), _9158, _9164), _9143);
                                        float _15627;
                                        do
                                        {
                                            if (_15622 == 0)
                                            {
                                                _15627 = _2135.sample_compare(_2135Smplr, _9254.xy, _9143);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15622 == 1)
                                                {
                                                    _15627 = _2146.sample_compare(_2146Smplr, _9254.xy, _9143);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15622 == 2)
                                                    {
                                                        _15627 = _2157.sample_compare(_2157Smplr, _9254.xy, _9143);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15622 == 3)
                                                        {
                                                            _15627 = _2168.sample_compare(_2168Smplr, _9254.xy, _9143);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15622 == 4)
                                                            {
                                                                _15627 = _2179.sample_compare(_2179Smplr, _9254.xy, _9143);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15627 = _2186.sample_compare(_2186Smplr, _9254.xy, _9143);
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
                                        _9258 = _15606 + _15627;
                                    }
                                    _15644 = _15606 / float(_9184);
                                    break;
                                } while(false);
                                if (_15644 <= 0.0)
                                {
                                    _15739 = _15120;
                                    _15738 = _15117;
                                    break;
                                }
                                _15739 = _15120 + ((_9023 * _15586) * _15644);
                                _15738 = _15117 + (((_9023 * _15644) * _14688.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8923 + _3298), _15102)), _15101.w));
                                break;
                            } while(false);
                        }
                        _15119 = _15120;
                        _15116 = _15117;
                    }
                    else
                    {
                        _15119 = float3(0.0);
                        _15116 = float3(0.0);
                    }
                    float3 _15115;
                    float3 _15118;
                    _15118 = _15119;
                    _15115 = _15116;
                    spvUnsafeArray<uint4, 4> _8574;
                    float3 _16464;
                    float3 _16465;
                    for (int _15106 = 0; _15106 < _2817._m0; _15118 = _16465, _15115 = _16464, _15106++)
                    {
                        _8574[0] = _2824._m0[0u];
                        _8574[1] = _2824._m0[1u];
                        _8574[2] = _2824._m0[2u];
                        _8574[3] = _2824._m0[3u];
                        if ((_8574[_15106 >> 7][(_15106 >> 5) & 3] & (1u << uint(_15106 & 31))) != 0u)
                        {
                            float3 _15558;
                            float3 _15559;
                            do
                            {
                                float3 _9624 = _2817._m1[_15106]._m0.xyz - _3293._m0;
                                float _9633 = fast::clamp(1.0 - (length(_9624) / _2817._m1[_15106]._m0.w), 0.0, 1.0);
                                if (_9633 <= 0.0)
                                {
                                    _15559 = _15118;
                                    _15558 = _15115;
                                    break;
                                }
                                float3 _9647 = fast::normalize(_325._m2 * float4(_9624, 0.0)).xyz;
                                float _9662 = dot(_9647, _15102);
                                float _15406;
                                if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                                {
                                    _15406 = abs(_9662);
                                }
                                else
                                {
                                    _15406 = fast::max(0.0, _9662);
                                }
                                if ((_9633 * _15406) <= 0.0)
                                {
                                    _15559 = _15118;
                                    _15558 = _15115;
                                    break;
                                }
                                float3 _9734 = (_2817._m1[_15106]._m1.xyz * _2817._m1[_15106]._m1.w) * _325._m13;
                                float3 _9747 = powr(fast::max(mix(float3(dot(_9734, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9734, float3(_325._m14)) * _9633, float3(0.0)), float3(2.2000000476837158203125));
                                float _15464;
                                do
                                {
                                    if (_2817._m1[_15106]._m2.x < 0.0)
                                    {
                                        _15464 = 1.0;
                                        break;
                                    }
                                    float2 _9810 = float2(int2(_2135.get_width(), _2135.get_height()));
                                    float2 _9817 = _2817._m1[_15106]._m2 / _9810;
                                    float3 _9827 = _3293._m0 - _2817._m1[_15106]._m0.xyz;
                                    float _9839 = ((_2817._m1[_15106]._m0.w * 3.0) * (length(_9827) / _2817._m1[_15106]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9861 = (_3293._m0 + ((_3293._m1 * _9839) * (1.0 - fast::max(dot(_3293._m1, fast::normalize(-_9827)), 0.0)))) - _2817._m1[_15106]._m0.xyz;
                                    float _9867 = length(_9861) / _2817._m1[_15106]._m0.w;
                                    float3 _9998 = abs(_9861);
                                    float _10000 = _9998.x;
                                    float _10002 = _9998.y;
                                    bool _10003 = _10000 >= _10002;
                                    bool _10011;
                                    if (_10003)
                                    {
                                        _10011 = _10000 >= _9998.z;
                                    }
                                    else
                                    {
                                        _10011 = _10003;
                                    }
                                    int _15409;
                                    if (_10011)
                                    {
                                        _15409 = (_9861.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10037 = _10002 >= _10000;
                                        bool _10045;
                                        if (_10037)
                                        {
                                            _10045 = _10002 >= _9998.z;
                                        }
                                        else
                                        {
                                            _10045 = _10037;
                                        }
                                        int _15411;
                                        if (_10045)
                                        {
                                            _15411 = (_9861.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15411 = (_9861.z > 0.0) ? 4 : 5;
                                        }
                                        _15409 = _15411;
                                    }
                                    float3 _15414;
                                    float3 _15419;
                                    if (_15409 == 0)
                                    {
                                        _15419 = float3(0.0, -1.0, 0.0);
                                        _15414 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15415;
                                        float3 _15420;
                                        if (_15409 == 1)
                                        {
                                            _15420 = float3(0.0, -1.0, 0.0);
                                            _15415 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15416;
                                            float3 _15421;
                                            if (_15409 == 2)
                                            {
                                                _15421 = float3(0.0, 0.0, 1.0);
                                                _15416 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10109 = _15409 == 3;
                                                float3 _15417;
                                                if (_10109)
                                                {
                                                    _15417 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15417 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15409 == 4));
                                                }
                                                _15421 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10109));
                                                _15416 = _15417;
                                            }
                                            _15420 = _15421;
                                            _15415 = _15416;
                                        }
                                        _15419 = _15420;
                                        _15414 = _15415;
                                    }
                                    float2 _9879 = float2(0.5) / _9810;
                                    float2 _9882 = _9817 + _9879;
                                    float2 _9888 = (_9817 + float2(0.03125)) - _9879;
                                    float _9895 = _9633 * fast::clamp(1.0 - (_3303 * 0.00048828125), 0.0, 1.0);
                                    int _15424;
                                    if (_9895 > 0.300000011920928955078125)
                                    {
                                        _15424 = 1;
                                    }
                                    else
                                    {
                                        _15424 = (_9895 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9908 = max(1, (_325._m18 / _15424));
                                    float _15426;
                                    _15426 = 0.0;
                                    float _9982;
                                    for (int _15425 = 0; _15425 < _9908; _15426 = _9982, _15425++)
                                    {
                                        float3 _9954 = _9861 + (((_15414 * ((_8293 * _2402[_15425].x) - (_8291 * _2402[_15425].y))) - (_15419 * ((_8291 * _2402[_15425].x) + (_8293 * _2402[_15425].y)))) * _9839);
                                        float3 _10126 = abs(_9954);
                                        float _10128 = _10126.x;
                                        float _10130 = _10126.y;
                                        bool _10131 = _10128 >= _10130;
                                        bool _10139;
                                        if (_10131)
                                        {
                                            _10139 = _10128 >= _10126.z;
                                        }
                                        else
                                        {
                                            _10139 = _10131;
                                        }
                                        float _15427;
                                        float _15432;
                                        float _15437;
                                        int _15442;
                                        if (_10139)
                                        {
                                            bool _10145 = _9954.x > 0.0;
                                            float _15428;
                                            if (_10145)
                                            {
                                                _15428 = -_9954.z;
                                            }
                                            else
                                            {
                                                _15428 = _9954.z;
                                            }
                                            _15442 = _10145 ? 0 : 1;
                                            _15437 = _10128;
                                            _15432 = -_9954.y;
                                            _15427 = _15428;
                                        }
                                        else
                                        {
                                            bool _10165 = _10130 >= _10128;
                                            bool _10173;
                                            if (_10165)
                                            {
                                                _10173 = _10130 >= _10126.z;
                                            }
                                            else
                                            {
                                                _10173 = _10165;
                                            }
                                            float _15429;
                                            float _15434;
                                            float _15439;
                                            int _15444;
                                            if (_10173)
                                            {
                                                bool _10179 = _9954.y > 0.0;
                                                float _15435;
                                                if (_10179)
                                                {
                                                    _15435 = _9954.z;
                                                }
                                                else
                                                {
                                                    _15435 = -_9954.z;
                                                }
                                                _15444 = _10179 ? 2 : 3;
                                                _15439 = _10130;
                                                _15434 = _15435;
                                                _15429 = _9954.x;
                                            }
                                            else
                                            {
                                                bool _10197 = _9954.z > 0.0;
                                                float _15431;
                                                if (_10197)
                                                {
                                                    _15431 = _9954.x;
                                                }
                                                else
                                                {
                                                    _15431 = -_9954.x;
                                                }
                                                _15444 = _10197 ? 4 : 5;
                                                _15439 = _10126.z;
                                                _15434 = -_9954.y;
                                                _15429 = _15431;
                                            }
                                            _15442 = _15444;
                                            _15437 = _15439;
                                            _15432 = _15434;
                                            _15427 = _15429;
                                        }
                                        float2 _10222 = (float2(_15427, _15432) / float2(2.0 * _15437)) + float2(0.5);
                                        _10222.y = 1.0 - _10222.y;
                                        float3 _9978 = float3(fast::clamp(_9817 + (_10222 * float2(0.03125)), _9882, _9888), _9867);
                                        float _15447;
                                        do
                                        {
                                            if (_15442 == 0)
                                            {
                                                _15447 = _2135.sample_compare(_2135Smplr, _9978.xy, _9867);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15442 == 1)
                                                {
                                                    _15447 = _2146.sample_compare(_2146Smplr, _9978.xy, _9867);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15442 == 2)
                                                    {
                                                        _15447 = _2157.sample_compare(_2157Smplr, _9978.xy, _9867);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15442 == 3)
                                                        {
                                                            _15447 = _2168.sample_compare(_2168Smplr, _9978.xy, _9867);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15442 == 4)
                                                            {
                                                                _15447 = _2179.sample_compare(_2179Smplr, _9978.xy, _9867);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15447 = _2186.sample_compare(_2186Smplr, _9978.xy, _9867);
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
                                        _9982 = _15426 + _15447;
                                    }
                                    _15464 = _15426 / float(_9908);
                                    break;
                                } while(false);
                                if (_15464 <= 0.0)
                                {
                                    _15559 = _15118;
                                    _15558 = _15115;
                                    break;
                                }
                                _15559 = _15118 + ((_9747 * _15406) * _15464);
                                _15558 = _15115 + (((_9747 * _15464) * _14688.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9647 + _3298), _15102)), _15101.w));
                                break;
                            } while(false);
                            _16465 = _15559;
                            _16464 = _15558;
                        }
                        else
                        {
                            _16465 = _15118;
                            _16464 = _15115;
                        }
                    }
                    float3 _15169;
                    do
                    {
                        float4 _10398 = _1397.sample(_1397Smplr, _3293._m7);
                        float3 _10406 = ((_10398.xyz * 2.0) - float3(1.0)) * _325._m15;
                        float _10324 = length(_10406);
                        if (_10324 == 0.0)
                        {
                            _15169 = _15118;
                            break;
                        }
                        float _10350 = _10324 * ((dot(_3293._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _10406)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10350 == 0.0)
                        {
                            _15169 = _15118;
                            break;
                        }
                        float3 _10366 = (_3293._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                        float3 _10421 = floor(_10366);
                        float3 _10424 = _10366 - _10421;
                        float3 _10432 = (_10424 * _10424) * (float3(3.0) - (_10424 * 2.0));
                        float3 _10506 = fract(_10421 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10515 = _10506 + float3(dot(_10506, _10506.yxz + float3(19.1900005340576171875)));
                        float _10517 = _10515.x;
                        float _10519 = _10515.y;
                        float _10522 = _10515.z;
                        float3 _10549 = fract((_10421 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10558 = _10549 + float3(dot(_10549, _10549.yxz + float3(19.1900005340576171875)));
                        float _10560 = _10558.x;
                        float _10562 = _10558.y;
                        float _10565 = _10558.z;
                        float _10446 = _10432.x;
                        float3 _10592 = fract((_10421 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10601 = _10592 + float3(dot(_10592, _10592.yxz + float3(19.1900005340576171875)));
                        float _10603 = _10601.x;
                        float _10605 = _10601.y;
                        float _10608 = _10601.z;
                        float3 _10635 = fract((_10421 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10644 = _10635 + float3(dot(_10635, _10635.yxz + float3(19.1900005340576171875)));
                        float _10646 = _10644.x;
                        float _10648 = _10644.y;
                        float _10651 = _10644.z;
                        float _10464 = _10432.z;
                        float3 _10678 = fract((_10421 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10687 = _10678 + float3(dot(_10678, _10678.yxz + float3(19.1900005340576171875)));
                        float _10689 = _10687.x;
                        float _10691 = _10687.y;
                        float _10694 = _10687.z;
                        float3 _10721 = fract((_10421 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10730 = _10721 + float3(dot(_10721, _10721.yxz + float3(19.1900005340576171875)));
                        float _10732 = _10730.x;
                        float _10734 = _10730.y;
                        float _10737 = _10730.z;
                        float3 _10764 = fract((_10421 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10773 = _10764 + float3(dot(_10764, _10764.yxz + float3(19.1900005340576171875)));
                        float _10775 = _10773.x;
                        float _10777 = _10773.y;
                        float _10780 = _10773.z;
                        float3 _10807 = fract((_10421 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10816 = _10807 + float3(dot(_10807, _10807.yxz + float3(19.1900005340576171875)));
                        float _10818 = _10816.x;
                        float _10820 = _10816.y;
                        float _10823 = _10816.z;
                        float _10501 = mix(mix(mix(dot(_10424, float3(-1.0) + (fract(float3((_10517 + _10519) * _10522, (_10517 + _10522) * _10519, (_10519 + _10522) * _10517)) * 2.0)), dot(_10424 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10560 + _10562) * _10565, (_10560 + _10565) * _10562, (_10562 + _10565) * _10560)) * 2.0)), _10446), mix(dot(_10424 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10603 + _10605) * _10608, (_10603 + _10608) * _10605, (_10605 + _10608) * _10603)) * 2.0)), dot(_10424 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10646 + _10648) * _10651, (_10646 + _10651) * _10648, (_10648 + _10651) * _10646)) * 2.0)), _10446), _10464), mix(mix(dot(_10424 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10689 + _10691) * _10694, (_10689 + _10694) * _10691, (_10691 + _10694) * _10689)) * 2.0)), dot(_10424 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10732 + _10734) * _10737, (_10732 + _10737) * _10734, (_10734 + _10737) * _10732)) * 2.0)), _10446), mix(dot(_10424 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10775 + _10777) * _10780, (_10775 + _10780) * _10777, (_10777 + _10780) * _10775)) * 2.0)), dot(_10424 - float3(1.0), float3(-1.0) + (fract(float3((_10818 + _10820) * _10823, (_10818 + _10823) * _10820, (_10820 + _10823) * _10818)) * 2.0)), _10446), _10464), _10432.y);
                        _15169 = _15118 + fast::max(float3(0.0), ((_8730 + _15118) * _10350) * fast::clamp(powr(1.019999980926513671875 - abs(_10501), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _10868 = (_1000._m7 & 112) != int(0u);
                    bool _10872 = (_1000._m7 & 8) != int(0u);
                    bool _10875 = _1000._m14 != 0;
                    float3 _15171;
                    float3 _15172;
                    _15172 = _15169;
                    _15171 = _15115;
                    float3 _16478;
                    float3 _16479;
                    float _16624;
                    float _15319;
                    for (int _15170 = 0; _15170 < _325._m27; _15319 = _16624, _15172 = _16479, _15171 = _16478, _15170++)
                    {
                        float3 _10895 = fast::normalize(_325._m2 * float4(_325._m29[_15170]._m0.xyz, 0.0)).xyz;
                        float _10899 = dot(_10895, _15102);
                        float _15287;
                        if ((_10868 || _10872) || _10875)
                        {
                            _15287 = abs(_10899);
                        }
                        else
                        {
                            _15287 = fast::max(0.0, _10899);
                        }
                        if (_15287 <= 0.0)
                        {
                            _16624 = _15319;
                            _16479 = _15172;
                            _16478 = _15171;
                            continue;
                        }
                        float _15335;
                        if (_325._m29[_15170]._m5 > 0.0)
                        {
                            float _11014 = mix(1.0, _1590.sample(_1590Smplr, (((_3293._m0.xy + (_325._m41.xy * (_325._m41.z - _3293._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15170]._m5 * fast::clamp(1.0 - ((_3293._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                            if (_11014 <= 0.0)
                            {
                                _16624 = _15319;
                                _16479 = _15172;
                                _16478 = _15171;
                                continue;
                            }
                            _15335 = _11014;
                        }
                        else
                        {
                            _15335 = 1.0;
                        }
                        float _15314;
                        do
                        {
                            if (_325._m29[_15170]._m3 == 0)
                            {
                                _15314 = 1.0;
                                break;
                            }
                            float2 _11066 = float2(1.0) / float2(int3(_1705.get_width(), _1705.get_height(), _1705.get_array_size()).xy);
                            bool _15306;
                            float _15315;
                            int _15290 = 0;
                            for (;;)
                            {
                                if (_15290 < _325._m29[_15170]._m3)
                                {
                                    int _11149 = _15290 / 4;
                                    int _11151 = spvSMod(_15290, 4);
                                    float4 _11167 = _325._m29[_15170]._m7[_15290] * float4(_3293._m0 + (_8676 * _325._m29[_15170]._m2[_11149][_11151]), 1.0);
                                    float _11170 = _11167.x * 0.5;
                                    float _11171 = _11170 + 0.5;
                                    float _11174 = _11167.y * 0.5;
                                    float _11175 = 0.5 - _11174;
                                    float _11177 = _11167.z;
                                    float3 _11178 = float3(_11171, _11175, _11177);
                                    float _11194 = _11066.x * 2.0;
                                    float _11195 = fast::min(fast::min(_11171, _11175), fast::min(0.5 - _11170, _11174 + 0.5)) - _11194;
                                    if ((isunordered(_11195, 0.0) || _11195 < 0.0))
                                    {
                                        _15290++;
                                        continue;
                                    }
                                    float _11243 = float(_325._m29[_15170]._m4 + _15290);
                                    int _15291;
                                    float _15292;
                                    _15292 = 0.0;
                                    _15291 = -1;
                                    float _15313;
                                    for (; _15291 <= 1; _15292 = _15313, _15291++)
                                    {
                                        _15313 = _15292;
                                        for (int _15311 = -1; _15311 <= 1; )
                                        {
                                            float4 _11270 = float4(_11178.xy + (float2(float(_15291), float(_15311)) * _11066), _11243, _11177);
                                            _15313 += _1705.sample_compare(_1705Smplr, _11270.xy, uint(rint(_11270.z)), _11177);
                                            _15311++;
                                            continue;
                                        }
                                    }
                                    float _11284 = _15292 * 0.111111111938953399658203125;
                                    int _11215 = _15290 + 1;
                                    bool _11221 = _325._m29[_15170]._m6 > 0.0;
                                    float _15293;
                                    if ((_11215 == _325._m29[_15170]._m3) && _11221)
                                    {
                                        _15293 = mix(1.0, _11284, fast::clamp(_11195 / _325._m29[_15170]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15293 = _11284;
                                    }
                                    float _11091 = _11195 * 10.0;
                                    bool _11093 = _11091 < 1.0;
                                    bool _11100;
                                    if (_11093)
                                    {
                                        _11100 = _11215 < _325._m29[_15170]._m3;
                                    }
                                    else
                                    {
                                        _11100 = _11093;
                                    }
                                    float _15303;
                                    if (_11100)
                                    {
                                        float4 _11309 = _325._m29[_15170]._m7[_11215] * float4(_3293._m0 + (_8676 * _325._m29[_15170]._m2[_11215 / 4][spvSMod(_11215, 4)]), 1.0);
                                        float _11312 = _11309.x * 0.5;
                                        float _11313 = _11312 + 0.5;
                                        float _11316 = _11309.y * 0.5;
                                        float _11317 = 0.5 - _11316;
                                        float _11319 = _11309.z;
                                        float3 _11320 = float3(_11313, _11317, _11319);
                                        float _11337 = fast::min(fast::min(_11313, _11317), fast::min(0.5 - _11312, _11316 + 0.5)) - _11194;
                                        float _15304;
                                        if (_11337 >= 0.0)
                                        {
                                            float _11385 = float(_325._m29[_15170]._m4 + _11215);
                                            int _15298;
                                            float _15299;
                                            _15299 = 0.0;
                                            _15298 = -1;
                                            float _15310;
                                            for (; _15298 <= 1; _15299 = _15310, _15298++)
                                            {
                                                _15310 = _15299;
                                                for (int _15308 = -1; _15308 <= 1; )
                                                {
                                                    float4 _11412 = float4(_11320.xy + (float2(float(_15298), float(_15308)) * _11066), _11385, _11319);
                                                    _15310 += _1705.sample_compare(_1705Smplr, _11412.xy, uint(rint(_11412.z)), _11319);
                                                    _15308++;
                                                    continue;
                                                }
                                            }
                                            float _11426 = _15299 * 0.111111111938953399658203125;
                                            float _15300;
                                            if (((_15290 + 2) == _325._m29[_15170]._m3) && _11221)
                                            {
                                                _15300 = mix(1.0, _11426, fast::clamp(_11337 / _325._m29[_15170]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15300 = _11426;
                                            }
                                            _15304 = mix(_15300, _15293, _11091);
                                        }
                                        else
                                        {
                                            float _15305;
                                            if (_11221)
                                            {
                                                _15305 = mix(1.0, _15293, _11091);
                                            }
                                            else
                                            {
                                                _15305 = _15293;
                                            }
                                            _15304 = _15305;
                                        }
                                        _15303 = _15304;
                                    }
                                    else
                                    {
                                        _15303 = _15293;
                                    }
                                    _15315 = _15303;
                                    _15306 = true;
                                    break;
                                }
                                else
                                {
                                    _15315 = _15319;
                                    _15306 = false;
                                    break;
                                }
                            }
                            if (_15306)
                            {
                                _15314 = _15315;
                                break;
                            }
                            _15314 = 1.0;
                            break;
                        } while(false);
                        float _10941 = _15335 * _15314;
                        if (_10941 <= 0.0)
                        {
                            _16624 = _15314;
                            _16479 = _15172;
                            _16478 = _15171;
                            continue;
                        }
                        float3 _11446 = (_325._m29[_15170]._m1.xyz * _325._m29[_15170]._m1.w) * _325._m13;
                        float3 _11459 = powr(fast::max(mix(float3(dot(_11446, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11446, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _16624 = _15314;
                        _16479 = _15172 + ((_11459 * _15287) * _10941);
                        _16478 = _15171 + (((_11459 * _10941) * _14688.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10895 + _3298), _15102)), _15101.w));
                    }
                    _15179 = _15171;
                    _15174 = _15172;
                    _15173 = _8730;
                }
                else
                {
                    _15179 = float3(0.0);
                    _15174 = float3(0.0);
                    _15173 = float3(0.0);
                }
                float3 _15188;
                float3 _15189;
                float3 _15190;
                if (_8279 > 0.0)
                {
                    float3 _8317 = float3(_8279);
                    bool _11511;
                    if (_3313)
                    {
                        _11511 = (_1000._m7 & 120) == 0;
                    }
                    else
                    {
                        _11511 = _3313;
                    }
                    float3 _11514 = fast::normalize(_3293._m1);
                    float3 _15176;
                    _15176 = float3(0.0);
                    float3 _16480;
                    for (int _15175 = 0; _15175 < _325._m27; _15176 = _16480, _15175++)
                    {
                        float _11527 = dot(_325._m29[_15175]._m0.xyz, _11514);
                        float _15265;
                        if (_11511)
                        {
                            _15265 = fast::max(0.0, _11527);
                        }
                        else
                        {
                            _15265 = abs(_11527);
                        }
                        if (_15265 <= 0.0)
                        {
                            _16480 = _15176;
                            continue;
                        }
                        float _15267;
                        if (_325._m29[_15175]._m5 > 0.0)
                        {
                            _15267 = mix(1.0, _1590.sample(_1590Smplr, (((_3293._m0.xy + (_325._m41.xy * (_325._m41.z - _3293._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15175]._m5 * fast::clamp(1.0 - ((_3293._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15267 = 1.0;
                        }
                        float _15280;
                        if (_15267 > 0.0)
                        {
                            float _15270;
                            do
                            {
                                int _11643 = _325._m29[_15175]._m3 - 1;
                                if (_11643 < 0)
                                {
                                    _15270 = 1.0;
                                    break;
                                }
                                float4 _11724 = _325._m29[_15175]._m7[_11643] * float4(_3293._m0 + (_11514 * _325._m29[_15175]._m2[_11643 / 4][spvSMod(_11643, 4)]), 1.0);
                                float _11727 = _11724.x * 0.5;
                                float _11728 = _11727 + 0.5;
                                float _11731 = _11724.y * 0.5;
                                float _11732 = 0.5 - _11731;
                                float _11734 = _11724.z;
                                float _11752 = fast::min(fast::min(_11728, _11732), fast::min(0.5 - _11727, _11731 + 0.5)) - ((float2(1.0) / float2(int3(_1705.get_width(), _1705.get_height(), _1705.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_11752, 0.0) || _11752 < 0.0))
                                {
                                    _15270 = 1.0;
                                    break;
                                }
                                float4 _11679 = float4(_11728, _11732, float(_325._m29[_15175]._m4 + _11643), _11734);
                                float _11681 = _1705.sample_compare(_1705Smplr, _11679.xy, uint(rint(_11679.z)), _11734);
                                float _15269;
                                if (_325._m29[_15175]._m6 > 0.0)
                                {
                                    _15269 = mix(1.0, _11681, fast::clamp(_11752 / _325._m29[_15175]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15269 = _11681;
                                }
                                _15270 = _15269;
                                break;
                            } while(false);
                            _15280 = _15267 * _15270;
                        }
                        else
                        {
                            _15280 = _15267;
                        }
                        float3 _11774 = (_325._m29[_15175]._m1.xyz * _325._m29[_15175]._m1.w) * _325._m13;
                        _16480 = _15176 + ((powr(fast::max(mix(float3(dot(_11774, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11774, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15265) * _15280);
                    }
                    _15190 = mix(_15173, _3293._m9, _8317);
                    _15189 = mix(_15174, _3293._m10 + _15176, _8317);
                    _15188 = _15179 * (1.0 - _8279);
                }
                else
                {
                    _15190 = _15173;
                    _15189 = _15174;
                    _15188 = _15179;
                }
                float4 _3569 = out.m_3287;
                float3 _11808 = powr(fast::max((powr(fast::max(_3569.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15190 * (1.0 - (in.m_3235 * _325._m16))) + _15189, float3(_1000._m19))) + (_15188 * _1000._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3287.x = _11808.x;
                out.m_3287.y = _11808.y;
                out.m_3287.z = _11808.z;
            }
            if ((_1000._m14 & 262144) == 262144)
            {
                float4 _3595 = out.m_3287;
                float3 _3597 = _3595.xyz + (_14973.xyz * _1000._m20);
                out.m_3287.x = _3597.x;
                out.m_3287.y = _3597.y;
                out.m_3287.z = _3597.z;
            }
            float4 _3605 = out.m_3287;
            float4 _15263;
            do
            {
                float _11936 = _325._m6.w * _325._m34;
                float3 _12010 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _12011 = -_12010;
                float _11963 = _12011.z;
                float _11967 = fast::min(_11963, _3293._m0.z);
                float _11971 = fast::max(_11963, _3293._m0.z);
                float _11974 = _11971 - _11967;
                float _15240;
                if (_11974 > 1.0)
                {
                    _15240 = ((fast::min(_11971, _325._m35) - fast::min(_11967, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_11967, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_11971, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _11974;
                }
                else
                {
                    _15240 = exp((-fast::max((0.5 * (_11967 + _11971)) - _325._m35, 0.0)) / _325._m37);
                }
                float _11950 = _11936 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3303 * mix(_15240, 1.0, _325._m36));
                float _15245;
                do
                {
                    if (_325._m6.w <= 0.0)
                    {
                        _15245 = 0.0;
                        break;
                    }
                    float _15241;
                    do
                    {
                        if (_325._m28.y <= 0.0)
                        {
                            _15241 = 0.0;
                            break;
                        }
                        _15241 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_12011, _3293._m0));
                        break;
                    } while(false);
                    float _15244;
                    do
                    {
                        if (_325._m7.w <= 0.0)
                        {
                            _15244 = 0.0;
                            break;
                        }
                        float _15243;
                        _15243 = 0.0;
                        for (int _15242 = 0; _15242 < 16; )
                        {
                            float2 _12178 = mix(_12011.xy, _3293._m0.xy, float2((float(_15242) + 0.5) * 0.0625));
                            float2 _12189 = fast::min(_12178 - _325._m8.xy, _325._m8.zw - _12178);
                            _15243 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_12189.x, _12189.y)));
                            _15242++;
                            continue;
                        }
                        _15244 = 1.0 - exp(-(((_15243 * 0.375) * distance(_12011.xy, _3293._m0.xy)) / _325._m7.w));
                        break;
                    } while(false);
                    _15245 = _325._m6.w * fast::max(_15241, _15244);
                    break;
                } while(false);
                float _15252;
                if ((_1000._m14 & 16777216) == 16777216)
                {
                    _15252 = 1.0 - smoothstep(_1000._m24, _1000._m25, _3303);
                }
                else
                {
                    _15252 = 1.0;
                }
                if ((_1000._m14 & 67108864) == 67108864)
                {
                    float3 _11850 = mix(_3605.xyz, _325._m6.xyz, float3(_11950));
                    float4 _14924;
                    _14924.x = _11850.x;
                    _14924.y = _11850.y;
                    _14924.z = _11850.z;
                    float3 _12229 = fast::normalize(_3293._m0 + _12010);
                    float4 _12263 = _898.sample(_898Smplr, float3(-_12229.x, _12229.yz));
                    float _12286 = fast::max(dot(_12229, _325._m31.xyz), 0.0);
                    float _12290 = 1.0 - abs(_12229.z);
                    float _15258;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15258 = 0.0;
                            break;
                        }
                        float3 _12345 = fast::normalize(_12229);
                        float _12347 = _12345.z;
                        float _15257;
                        if (_12347 > 0.0)
                        {
                            _15257 = fast::clamp((fast::max(_325._m35 - _11963, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11963, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12347 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15257 = 1.0;
                        }
                        _15258 = (_11936 * (1.0 - smoothstep(0.0, _325._m7.z, _12347))) * mix(_15257, 1.0, _325._m36);
                        break;
                    } while(false);
                    _15263 = float4(mix(_14924.xyz, mix((_12263.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12286 * _12286) * _12286) * _12286) * _12290) * _12290) + (0.5 * powr(_12286, 64.0)))), _325._m6.xyz, float3(fast::max(_15258, _325._m6.w * _325._m30.w))), float3(_15245)), _3605.w * _15252);
                    break;
                }
                float4 _15264;
                if (_1000._m26 < 0.0)
                {
                    float3 _11887 = mix(_3605.xyz, _325._m6.xyz, float3(_11950));
                    float4 _14946 = _3605;
                    _14946.x = _11887.x;
                    _14946.y = _11887.y;
                    _14946.z = _11887.z;
                    float3 _12430 = fast::normalize(_3293._m0 + _12010);
                    float4 _12464 = _898.sample(_898Smplr, float3(-_12430.x, _12430.yz));
                    float _12487 = fast::max(dot(_12430, _325._m31.xyz), 0.0);
                    float _12491 = 1.0 - abs(_12430.z);
                    float _15254;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15254 = 0.0;
                            break;
                        }
                        float3 _12546 = fast::normalize(_12430);
                        float _12548 = _12546.z;
                        float _15253;
                        if (_12548 > 0.0)
                        {
                            _15253 = fast::clamp((fast::max(_325._m35 - _11963, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11963, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12548 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15253 = 1.0;
                        }
                        _15254 = (_11936 * (1.0 - smoothstep(0.0, _325._m7.z, _12548))) * mix(_15253, 1.0, _325._m36);
                        break;
                    } while(false);
                    float3 _11900 = mix(_14946.xyz, mix((_12464.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12487 * _12487) * _12487) * _12487) * _12491) * _12491) + (0.5 * powr(_12487, 64.0)))), _325._m6.xyz, float3(fast::max(_15254, _325._m6.w * _325._m30.w))), float3(_15245));
                    float4 _14959 = _14946;
                    _14959.x = _11900.x;
                    _14959.y = _11900.y;
                    _14959.z = _11900.z;
                    _15264 = _14959;
                }
                else
                {
                    _15264 = mix(float4(_1000._m26, _1000._m26, _1000._m26, _1000._m27), _3605, float4(((1.0 - _11950) * (1.0 - _15245)) * _15252));
                }
                _15263 = _15264;
                break;
            } while(false);
            out.m_3287 = _15263;
        }
        if (_325._m26 == 1)
        {
            float3 _15964;
            do
            {
                int3 _12675 = clamp(int3(floor(((_3293._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                int _12702 = (((((_12675.z * int(_325._m5._m3.y)) + _12675.y) * int(_325._m5._m3.x)) + _12675.x) * 2) + 1;
                if (_1323._m0[_12702] < 3)
                {
                    _15964 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1323._m0[_12702] < 6)
                    {
                        _15964 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1323._m0[_12702] < 9)
                        {
                            _15964 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _15964 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3287.x = _15964.x;
            out.m_3287.y = _15964.y;
            out.m_3287.z = _15964.z;
        }
        break;
    } while(false);
    return out;
}


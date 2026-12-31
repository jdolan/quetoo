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

struct _1326
{
    int _m0[1];
};

struct _1343
{
    int _m0[1];
};

struct _2788
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2790
{
    int _m0;
    _2788 _m1[1];
};

struct _2820
{
    int _m0;
    _2788 _m1[1];
};

struct _2827
{
    uint4 _m0[4];
    float _m1;
};

constant float _15015 = {};
constant float4 _16940 = {};

constant spvUnsafeArray<float2, 16> _2407 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3292 [[color(0)]];
    float m_3251 [[color(1)]];
};

struct main0_in
{
    float3 m_3298_m0 [[user(locn0)]];
    float3 m_3298_m1 [[user(locn1)]];
    float3 m_3298_m2 [[user(locn2)]];
    float3 m_3298_m3 [[user(locn3)]];
    float3 m_3298_m4 [[user(locn4)]];
    float3 m_3298_m5 [[user(locn5)]];
    float2 m_3298_m6 [[user(locn6)]];
    float3 m_3298_m7 [[user(locn7)]];
    float4 m_3298_m8 [[user(locn8)]];
    float3 m_3298_m9 [[user(locn9)]];
    float3 m_3298_m10 [[user(locn10)]];
    float m_3298_m11 [[user(locn11)]];
    float m_3256 [[user(locn12), flat]];
    float m_3240 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _323& _325 [[buffer(0)]], constant _2827& _2829 [[buffer(1)]], constant _998& _1000 [[buffer(2)]], const device _2790& _2792 [[buffer(3)]], const device _2820& _2822 [[buffer(4)]], const device _1326& _1328 [[buffer(5)]], const device _1343& _1345 [[buffer(6)]], texture2d_array<float> _975 [[texture(0)]], depth2d<float> _2140 [[texture(1)]], depth2d<float> _2151 [[texture(2)]], depth2d<float> _2162 [[texture(3)]], depth2d<float> _2173 [[texture(4)]], depth2d<float> _2184 [[texture(5)]], depth2d<float> _2191 [[texture(6)]], texture3d<float> _1402 [[texture(7)]], texture3d<float> _1417 [[texture(8)]], texturecube<float> _898 [[texture(9)]], texture2d<float> _1115 [[texture(10)]], texture2d<float> _1119 [[texture(11)]], depth2d_array<float> _1710 [[texture(12)]], texture2d<float> _1595 [[texture(13)]], sampler _975Smplr [[sampler(0)]], sampler _2140Smplr [[sampler(1)]], sampler _2151Smplr [[sampler(2)]], sampler _2162Smplr [[sampler(3)]], sampler _2173Smplr [[sampler(4)]], sampler _2184Smplr [[sampler(5)]], sampler _2191Smplr [[sampler(6)]], sampler _1402Smplr [[sampler(7)]], sampler _1417Smplr [[sampler(8)]], sampler _898Smplr [[sampler(9)]], sampler _1115Smplr [[sampler(10)]], sampler _1119Smplr [[sampler(11)]], sampler _1710Smplr [[sampler(12)]], sampler _1595Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _254 _3298 = {};
    _3298._m0 = in.m_3298_m0;
    _3298._m1 = in.m_3298_m1;
    _3298._m2 = in.m_3298_m2;
    _3298._m3 = in.m_3298_m3;
    _3298._m4 = in.m_3298_m4;
    _3298._m5 = in.m_3298_m5;
    _3298._m6 = in.m_3298_m6;
    _3298._m7 = in.m_3298_m7;
    _3298._m8 = in.m_3298_m8;
    _3298._m9 = in.m_3298_m9;
    _3298._m10 = in.m_3298_m10;
    _3298._m11 = in.m_3298_m11;
    do
    {
        out.m_3251 = gl_FragCoord.z;
        bool _3258 = in.m_3256 > 0.0;
        bool _3267;
        if (_3258)
        {
            _3267 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3256;
        }
        else
        {
            _3267 = _3258;
        }
        if (_3267)
        {
            discard_fragment();
        }
        bool _3272 = in.m_3256 < 0.0;
        bool _3282;
        if (_3272)
        {
            _3282 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3256);
        }
        else
        {
            _3282 = _3272;
        }
        if (_3282)
        {
            discard_fragment();
        }
        if (_325._m25 != 0)
        {
            out.m_3292 = float4(1.0);
            break;
        }
        float3 _3303 = fast::normalize(-_3298._m2);
        float _3308 = length(_3298._m2);
        bool _3318 = _1000._m14 == 0;
        if (_3318)
        {
            float3 _3749 = float3(_3298._m6, 0.0);
            float4 _3750 = _975.sample(_975Smplr, _3749.xy, uint(rint(_3749.z)));
            if ((_1000._m7 & 1024) == 1024)
            {
                if (_3750.w < _1000._m8)
                {
                    discard_fragment();
                }
            }
            float4 _15793;
            do
            {
                if (int3(_975.get_width(), _975.get_height(), _975.get_array_size()).z < 4)
                {
                    _15793 = float4(0.0);
                    break;
                }
                float3 _3767 = float3(_3298._m6, 3.0);
                _15793 = _975.sample(_975Smplr, _3767.xy, uint(rint(_3767.z)));
                break;
            } while(false);
            float3 _3353 = _3750.xyz * (1.0 - _15793.w);
            _3750.x = _3353.x;
            _3750.y = _3353.y;
            _3750.z = _3353.z;
            float3 _3372 = _3750.xyz + ((_1000._m33[0] * _15793.x).xyz * _15793.w);
            float4 _14407 = _3750;
            _14407.x = _3372.x;
            _14407.y = _3372.y;
            _14407.z = _3372.z;
            float3 _3391 = _14407.xyz + ((_1000._m33[1] * _15793.y).xyz * _15793.w);
            float4 _14415 = _14407;
            _14415.x = _3391.x;
            _14415.y = _3391.y;
            _14415.z = _3391.z;
            float3 _3410 = _14415.xyz + ((_1000._m33[2] * _15793.z).xyz * _15793.w);
            float4 _14423 = _14415;
            _14423.x = _3410.x;
            _14423.y = _3410.y;
            _14423.z = _3410.z;
            float4 _15798;
            if (_325._m26 == 2)
            {
                float3 _15796;
                do
                {
                    int3 _3830 = clamp(int3(floor(((_3298._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _3857 = (((((_3830.z * int(_325._m5._m3.y)) + _3830.y) * int(_325._m5._m3.x)) + _3830.x) * 2) + 1;
                    if (_1328._m0[_3857] < 3)
                    {
                        _15796 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1328._m0[_3857] < 6)
                        {
                            _15796 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1328._m0[_3857] < 9)
                            {
                                _15796 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15796 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3779 = _15796 * (0.5 + dot(_14423.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14432 = _14423;
                _14432.x = _3779.x;
                _14432.y = _3779.y;
                _14432.z = _3779.z;
                _15798 = _14432;
            }
            else
            {
                _15798 = _14423;
            }
            out.m_3292 = _15798 * _3298._m8;
            float _3894 = fast::clamp((_3308 - _325._m17) * 0.0078125, 0.0, 1.0);
            float3 _15936;
            float3 _15937;
            float3 _15942;
            if (_3894 < 1.0)
            {
                float4 _15864;
                float3 _15865;
                if ((_1000._m14 & 131072) == 131072)
                {
                    _15865 = fast::normalize(_3298._m3);
                    _15864 = float4(_15798.xyz, powr(1.0 + _1000._m11, 4.0));
                }
                else
                {
                    float3 _4026 = float3(_3298._m6, 1.0);
                    float3 _4037 = float3(_1000._m9, _1000._m9, 1.0);
                    float3 _4061 = float3(_3298._m6, 2.0);
                    float4 _4062 = _975.sample(_975Smplr, _4061.xy, uint(rint(_4061.z)));
                    float2 _4094;
                    _4094.x = _975.calculate_clamped_lod(_975Smplr, _3298._m6);
                    _4094.y = _975.calculate_unclamped_lod(_975Smplr, _3298._m6);
                    float _4116 = powr(1.0 + (_1000._m11 * _4062.w), 4.0);
                    _15865 = fast::normalize(float3x3(_3298._m4, _3298._m5, _3298._m3) * (((_975.sample(_975Smplr, _4026.xy, uint(rint(_4026.z))).xyz * 2.0) - float3(1.0)) * _4037));
                    _15864 = float4(_4062.xyz * _1000._m10, _4116 * fast::min(1.0 / (1.0 + (_4116 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4026.xy, uint(rint(_4026.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4037), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4116 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4026.xy, uint(rint(_4026.z)), level(fast::max(1.0, _4094.x))).xyz * 2.0) - float3(1.0)) * _4037), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4168 = powr(fast::max(_15864.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14447;
                _14447.x = _4168.x;
                _14447.y = _4168.y;
                _14447.z = _4168.z;
                float _4176 = fract(sin(dot(_3298._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3906 = sin(_4176);
                float _3908 = cos(_4176);
                float3 _4291 = fast::normalize(_3298._m1);
                float _4312 = 0.5 * _4291.z;
                float4 _4350 = _1417.sample(_1417Smplr, _3298._m7);
                float4 _4357 = _1417.sample(_1417Smplr, _3298._m7);
                float _4322 = fast::max(0.25, _4350.y) * (1.0 - (_4357.x * _325._m16));
                float3 _15867;
                _15867 = float3(0.0);
                for (int _15866 = 0; _15866 < _325._m27; )
                {
                    float3 _4410 = (_325._m29[_15866]._m1.xyz * _325._m29[_15866]._m1.w) * _325._m13;
                    _15867 += (powr(fast::max(mix(float3(dot(_4410, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4410, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15866]._m0.z, 0.0));
                    _15866++;
                    continue;
                }
                float3 _4345 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _4291, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _4322, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4312)) + (((_15867 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4322), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4312));
                float3 _15879;
                float3 _15882;
                if (_325._m23 == 0)
                {
                    int3 _4451 = clamp(int3(floor(((_3298._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _4472 = ((((_4451.z * int(_325._m5._m3.y)) + _4451.y) * int(_325._m5._m3.x)) + _4451.x) * 2;
                    int _4478 = _4472 + 1;
                    float3 _15880;
                    float3 _15883;
                    _15883 = float3(0.0);
                    _15880 = float3(0.0);
                    float3 _16480;
                    float3 _16481;
                    for (int _15868 = 0; _15868 < _1328._m0[_4478]; _15883 = _16481, _15880 = _16480, _15868++)
                    {
                        int _4221 = _1328._m0[_4472] + _15868;
                        do
                        {
                            float3 _4515 = _2792._m1[_1345._m0[_4221]]._m0.xyz - _3298._m0;
                            float _4524 = fast::clamp(1.0 - (length(_4515) / _2792._m1[_1345._m0[_4221]]._m0.w), 0.0, 1.0);
                            if (_4524 <= 0.0)
                            {
                                _16481 = _15883;
                                _16480 = _15880;
                                break;
                            }
                            float3 _4538 = fast::normalize(_325._m2 * float4(_4515, 0.0)).xyz;
                            float _4553 = dot(_4538, _15865);
                            float _16328;
                            if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                            {
                                _16328 = abs(_4553);
                            }
                            else
                            {
                                _16328 = fast::max(0.0, _4553);
                            }
                            if ((_4524 * _16328) <= 0.0)
                            {
                                _16481 = _15883;
                                _16480 = _15880;
                                break;
                            }
                            float3 _4625 = (_2792._m1[_1345._m0[_4221]]._m1.xyz * _2792._m1[_1345._m0[_4221]]._m1.w) * _325._m13;
                            float3 _4638 = powr(fast::max(mix(float3(dot(_4625, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4625, float3(_325._m14)) * _4524, float3(0.0)), float3(2.2000000476837158203125));
                            float _16386;
                            do
                            {
                                if (_2792._m1[_1345._m0[_4221]]._m2.x < 0.0)
                                {
                                    _16386 = 1.0;
                                    break;
                                }
                                float2 _4701 = float2(int2(_2140.get_width(), _2140.get_height()));
                                float2 _4708 = _2792._m1[_1345._m0[_4221]]._m2 / _4701;
                                float3 _4718 = _3298._m0 - _2792._m1[_1345._m0[_4221]]._m0.xyz;
                                float _4730 = ((_2792._m1[_1345._m0[_4221]]._m0.w * 3.0) * (length(_4718) / _2792._m1[_1345._m0[_4221]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4752 = (_3298._m0 + ((_3298._m1 * _4730) * (1.0 - fast::max(dot(_3298._m1, fast::normalize(-_4718)), 0.0)))) - _2792._m1[_1345._m0[_4221]]._m0.xyz;
                                float _4758 = length(_4752) / _2792._m1[_1345._m0[_4221]]._m0.w;
                                float3 _4889 = abs(_4752);
                                float _4891 = _4889.x;
                                float _4893 = _4889.y;
                                bool _4894 = _4891 >= _4893;
                                bool _4902;
                                if (_4894)
                                {
                                    _4902 = _4891 >= _4889.z;
                                }
                                else
                                {
                                    _4902 = _4894;
                                }
                                int _16331;
                                if (_4902)
                                {
                                    _16331 = (_4752.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4928 = _4893 >= _4891;
                                    bool _4936;
                                    if (_4928)
                                    {
                                        _4936 = _4893 >= _4889.z;
                                    }
                                    else
                                    {
                                        _4936 = _4928;
                                    }
                                    int _16333;
                                    if (_4936)
                                    {
                                        _16333 = (_4752.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16333 = (_4752.z > 0.0) ? 4 : 5;
                                    }
                                    _16331 = _16333;
                                }
                                float3 _16336;
                                float3 _16341;
                                if (_16331 == 0)
                                {
                                    _16341 = float3(0.0, -1.0, 0.0);
                                    _16336 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16337;
                                    float3 _16342;
                                    if (_16331 == 1)
                                    {
                                        _16342 = float3(0.0, -1.0, 0.0);
                                        _16337 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16338;
                                        float3 _16343;
                                        if (_16331 == 2)
                                        {
                                            _16343 = float3(0.0, 0.0, 1.0);
                                            _16338 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5000 = _16331 == 3;
                                            float3 _16339;
                                            if (_5000)
                                            {
                                                _16339 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16339 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16331 == 4));
                                            }
                                            _16343 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5000));
                                            _16338 = _16339;
                                        }
                                        _16342 = _16343;
                                        _16337 = _16338;
                                    }
                                    _16341 = _16342;
                                    _16336 = _16337;
                                }
                                float2 _4770 = float2(0.5) / _4701;
                                float2 _4773 = _4708 + _4770;
                                float2 _4779 = (_4708 + float2(0.03125)) - _4770;
                                float _4786 = _4524 * fast::clamp(1.0 - (_3308 * 0.00048828125), 0.0, 1.0);
                                int _16346;
                                if (_4786 > 0.300000011920928955078125)
                                {
                                    _16346 = 1;
                                }
                                else
                                {
                                    _16346 = (_4786 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4799 = max(1, (_325._m18 / _16346));
                                float _16348;
                                _16348 = 0.0;
                                float _4873;
                                for (int _16347 = 0; _16347 < _4799; _16348 = _4873, _16347++)
                                {
                                    float3 _4845 = _4752 + (((_16336 * ((_3908 * _2407[_16347].x) - (_3906 * _2407[_16347].y))) - (_16341 * ((_3906 * _2407[_16347].x) + (_3908 * _2407[_16347].y)))) * _4730);
                                    float3 _5017 = abs(_4845);
                                    float _5019 = _5017.x;
                                    float _5021 = _5017.y;
                                    bool _5022 = _5019 >= _5021;
                                    bool _5030;
                                    if (_5022)
                                    {
                                        _5030 = _5019 >= _5017.z;
                                    }
                                    else
                                    {
                                        _5030 = _5022;
                                    }
                                    float _16349;
                                    float _16354;
                                    float _16359;
                                    int _16364;
                                    if (_5030)
                                    {
                                        bool _5036 = _4845.x > 0.0;
                                        float _16350;
                                        if (_5036)
                                        {
                                            _16350 = -_4845.z;
                                        }
                                        else
                                        {
                                            _16350 = _4845.z;
                                        }
                                        _16364 = _5036 ? 0 : 1;
                                        _16359 = _5019;
                                        _16354 = -_4845.y;
                                        _16349 = _16350;
                                    }
                                    else
                                    {
                                        bool _5056 = _5021 >= _5019;
                                        bool _5064;
                                        if (_5056)
                                        {
                                            _5064 = _5021 >= _5017.z;
                                        }
                                        else
                                        {
                                            _5064 = _5056;
                                        }
                                        float _16351;
                                        float _16356;
                                        float _16361;
                                        int _16366;
                                        if (_5064)
                                        {
                                            bool _5070 = _4845.y > 0.0;
                                            float _16357;
                                            if (_5070)
                                            {
                                                _16357 = _4845.z;
                                            }
                                            else
                                            {
                                                _16357 = -_4845.z;
                                            }
                                            _16366 = _5070 ? 2 : 3;
                                            _16361 = _5021;
                                            _16356 = _16357;
                                            _16351 = _4845.x;
                                        }
                                        else
                                        {
                                            bool _5088 = _4845.z > 0.0;
                                            float _16353;
                                            if (_5088)
                                            {
                                                _16353 = _4845.x;
                                            }
                                            else
                                            {
                                                _16353 = -_4845.x;
                                            }
                                            _16366 = _5088 ? 4 : 5;
                                            _16361 = _5017.z;
                                            _16356 = -_4845.y;
                                            _16351 = _16353;
                                        }
                                        _16364 = _16366;
                                        _16359 = _16361;
                                        _16354 = _16356;
                                        _16349 = _16351;
                                    }
                                    float2 _5113 = (float2(_16349, _16354) / float2(2.0 * _16359)) + float2(0.5);
                                    _5113.y = 1.0 - _5113.y;
                                    float3 _4869 = float3(fast::clamp(_4708 + (_5113 * float2(0.03125)), _4773, _4779), _4758);
                                    float _16369;
                                    do
                                    {
                                        if (_16364 == 0)
                                        {
                                            _16369 = _2140.sample_compare(_2140Smplr, _4869.xy, _4758);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16364 == 1)
                                            {
                                                _16369 = _2151.sample_compare(_2151Smplr, _4869.xy, _4758);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16364 == 2)
                                                {
                                                    _16369 = _2162.sample_compare(_2162Smplr, _4869.xy, _4758);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16364 == 3)
                                                    {
                                                        _16369 = _2173.sample_compare(_2173Smplr, _4869.xy, _4758);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16364 == 4)
                                                        {
                                                            _16369 = _2184.sample_compare(_2184Smplr, _4869.xy, _4758);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16369 = _2191.sample_compare(_2191Smplr, _4869.xy, _4758);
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
                                    _4873 = _16348 + _16369;
                                }
                                _16386 = _16348 / float(_4799);
                                break;
                            } while(false);
                            if (_16386 <= 0.0)
                            {
                                _16481 = _15883;
                                _16480 = _15880;
                                break;
                            }
                            _16481 = _15883 + ((_4638 * _16328) * _16386);
                            _16480 = _15880 + (((_4638 * _16386) * _14447.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4538 + _3303), _15865)), _15864.w));
                            break;
                        } while(false);
                    }
                    _15882 = _15883;
                    _15879 = _15880;
                }
                else
                {
                    _15882 = float3(0.0);
                    _15879 = float3(0.0);
                }
                float3 _15878;
                float3 _15881;
                _15881 = _15882;
                _15878 = _15879;
                spvUnsafeArray<uint4, 4> _4189;
                float3 _16673;
                float3 _16674;
                for (int _15869 = 0; _15869 < _2822._m0; _15881 = _16674, _15878 = _16673, _15869++)
                {
                    _4189[0] = _2829._m0[0u];
                    _4189[1] = _2829._m0[1u];
                    _4189[2] = _2829._m0[2u];
                    _4189[3] = _2829._m0[3u];
                    if ((_4189[_15869 >> 7][(_15869 >> 5) & 3] & (1u << uint(_15869 & 31))) != 0u)
                    {
                        float3 _16300;
                        float3 _16301;
                        do
                        {
                            float3 _5239 = _2822._m1[_15869]._m0.xyz - _3298._m0;
                            float _5248 = fast::clamp(1.0 - (length(_5239) / _2822._m1[_15869]._m0.w), 0.0, 1.0);
                            if (_5248 <= 0.0)
                            {
                                _16301 = _15881;
                                _16300 = _15878;
                                break;
                            }
                            float3 _5262 = fast::normalize(_325._m2 * float4(_5239, 0.0)).xyz;
                            float _5277 = dot(_5262, _15865);
                            float _16148;
                            if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                            {
                                _16148 = abs(_5277);
                            }
                            else
                            {
                                _16148 = fast::max(0.0, _5277);
                            }
                            if ((_5248 * _16148) <= 0.0)
                            {
                                _16301 = _15881;
                                _16300 = _15878;
                                break;
                            }
                            float3 _5349 = (_2822._m1[_15869]._m1.xyz * _2822._m1[_15869]._m1.w) * _325._m13;
                            float3 _5362 = powr(fast::max(mix(float3(dot(_5349, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5349, float3(_325._m14)) * _5248, float3(0.0)), float3(2.2000000476837158203125));
                            float _16206;
                            do
                            {
                                if (_2822._m1[_15869]._m2.x < 0.0)
                                {
                                    _16206 = 1.0;
                                    break;
                                }
                                float2 _5425 = float2(int2(_2140.get_width(), _2140.get_height()));
                                float2 _5432 = _2822._m1[_15869]._m2 / _5425;
                                float3 _5442 = _3298._m0 - _2822._m1[_15869]._m0.xyz;
                                float _5454 = ((_2822._m1[_15869]._m0.w * 3.0) * (length(_5442) / _2822._m1[_15869]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5476 = (_3298._m0 + ((_3298._m1 * _5454) * (1.0 - fast::max(dot(_3298._m1, fast::normalize(-_5442)), 0.0)))) - _2822._m1[_15869]._m0.xyz;
                                float _5482 = length(_5476) / _2822._m1[_15869]._m0.w;
                                float3 _5613 = abs(_5476);
                                float _5615 = _5613.x;
                                float _5617 = _5613.y;
                                bool _5618 = _5615 >= _5617;
                                bool _5626;
                                if (_5618)
                                {
                                    _5626 = _5615 >= _5613.z;
                                }
                                else
                                {
                                    _5626 = _5618;
                                }
                                int _16151;
                                if (_5626)
                                {
                                    _16151 = (_5476.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5652 = _5617 >= _5615;
                                    bool _5660;
                                    if (_5652)
                                    {
                                        _5660 = _5617 >= _5613.z;
                                    }
                                    else
                                    {
                                        _5660 = _5652;
                                    }
                                    int _16153;
                                    if (_5660)
                                    {
                                        _16153 = (_5476.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16153 = (_5476.z > 0.0) ? 4 : 5;
                                    }
                                    _16151 = _16153;
                                }
                                float3 _16156;
                                float3 _16161;
                                if (_16151 == 0)
                                {
                                    _16161 = float3(0.0, -1.0, 0.0);
                                    _16156 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16157;
                                    float3 _16162;
                                    if (_16151 == 1)
                                    {
                                        _16162 = float3(0.0, -1.0, 0.0);
                                        _16157 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16158;
                                        float3 _16163;
                                        if (_16151 == 2)
                                        {
                                            _16163 = float3(0.0, 0.0, 1.0);
                                            _16158 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5724 = _16151 == 3;
                                            float3 _16159;
                                            if (_5724)
                                            {
                                                _16159 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16159 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16151 == 4));
                                            }
                                            _16163 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5724));
                                            _16158 = _16159;
                                        }
                                        _16162 = _16163;
                                        _16157 = _16158;
                                    }
                                    _16161 = _16162;
                                    _16156 = _16157;
                                }
                                float2 _5494 = float2(0.5) / _5425;
                                float2 _5497 = _5432 + _5494;
                                float2 _5503 = (_5432 + float2(0.03125)) - _5494;
                                float _5510 = _5248 * fast::clamp(1.0 - (_3308 * 0.00048828125), 0.0, 1.0);
                                int _16166;
                                if (_5510 > 0.300000011920928955078125)
                                {
                                    _16166 = 1;
                                }
                                else
                                {
                                    _16166 = (_5510 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5523 = max(1, (_325._m18 / _16166));
                                float _16168;
                                _16168 = 0.0;
                                float _5597;
                                for (int _16167 = 0; _16167 < _5523; _16168 = _5597, _16167++)
                                {
                                    float3 _5569 = _5476 + (((_16156 * ((_3908 * _2407[_16167].x) - (_3906 * _2407[_16167].y))) - (_16161 * ((_3906 * _2407[_16167].x) + (_3908 * _2407[_16167].y)))) * _5454);
                                    float3 _5741 = abs(_5569);
                                    float _5743 = _5741.x;
                                    float _5745 = _5741.y;
                                    bool _5746 = _5743 >= _5745;
                                    bool _5754;
                                    if (_5746)
                                    {
                                        _5754 = _5743 >= _5741.z;
                                    }
                                    else
                                    {
                                        _5754 = _5746;
                                    }
                                    float _16169;
                                    float _16174;
                                    float _16179;
                                    int _16184;
                                    if (_5754)
                                    {
                                        bool _5760 = _5569.x > 0.0;
                                        float _16170;
                                        if (_5760)
                                        {
                                            _16170 = -_5569.z;
                                        }
                                        else
                                        {
                                            _16170 = _5569.z;
                                        }
                                        _16184 = _5760 ? 0 : 1;
                                        _16179 = _5743;
                                        _16174 = -_5569.y;
                                        _16169 = _16170;
                                    }
                                    else
                                    {
                                        bool _5780 = _5745 >= _5743;
                                        bool _5788;
                                        if (_5780)
                                        {
                                            _5788 = _5745 >= _5741.z;
                                        }
                                        else
                                        {
                                            _5788 = _5780;
                                        }
                                        float _16171;
                                        float _16176;
                                        float _16181;
                                        int _16186;
                                        if (_5788)
                                        {
                                            bool _5794 = _5569.y > 0.0;
                                            float _16177;
                                            if (_5794)
                                            {
                                                _16177 = _5569.z;
                                            }
                                            else
                                            {
                                                _16177 = -_5569.z;
                                            }
                                            _16186 = _5794 ? 2 : 3;
                                            _16181 = _5745;
                                            _16176 = _16177;
                                            _16171 = _5569.x;
                                        }
                                        else
                                        {
                                            bool _5812 = _5569.z > 0.0;
                                            float _16173;
                                            if (_5812)
                                            {
                                                _16173 = _5569.x;
                                            }
                                            else
                                            {
                                                _16173 = -_5569.x;
                                            }
                                            _16186 = _5812 ? 4 : 5;
                                            _16181 = _5741.z;
                                            _16176 = -_5569.y;
                                            _16171 = _16173;
                                        }
                                        _16184 = _16186;
                                        _16179 = _16181;
                                        _16174 = _16176;
                                        _16169 = _16171;
                                    }
                                    float2 _5837 = (float2(_16169, _16174) / float2(2.0 * _16179)) + float2(0.5);
                                    _5837.y = 1.0 - _5837.y;
                                    float3 _5593 = float3(fast::clamp(_5432 + (_5837 * float2(0.03125)), _5497, _5503), _5482);
                                    float _16189;
                                    do
                                    {
                                        if (_16184 == 0)
                                        {
                                            _16189 = _2140.sample_compare(_2140Smplr, _5593.xy, _5482);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16184 == 1)
                                            {
                                                _16189 = _2151.sample_compare(_2151Smplr, _5593.xy, _5482);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16184 == 2)
                                                {
                                                    _16189 = _2162.sample_compare(_2162Smplr, _5593.xy, _5482);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16184 == 3)
                                                    {
                                                        _16189 = _2173.sample_compare(_2173Smplr, _5593.xy, _5482);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16184 == 4)
                                                        {
                                                            _16189 = _2184.sample_compare(_2184Smplr, _5593.xy, _5482);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16189 = _2191.sample_compare(_2191Smplr, _5593.xy, _5482);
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
                                    _5597 = _16168 + _16189;
                                }
                                _16206 = _16168 / float(_5523);
                                break;
                            } while(false);
                            if (_16206 <= 0.0)
                            {
                                _16301 = _15881;
                                _16300 = _15878;
                                break;
                            }
                            _16301 = _15881 + ((_5362 * _16148) * _16206);
                            _16300 = _15878 + (((_5362 * _16206) * _14447.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5262 + _3303), _15865)), _15864.w));
                            break;
                        } while(false);
                        _16674 = _16301;
                        _16673 = _16300;
                    }
                    else
                    {
                        _16674 = _15881;
                        _16673 = _15878;
                    }
                }
                float3 _15932;
                do
                {
                    float4 _6013 = _1402.sample(_1402Smplr, _3298._m7);
                    float3 _6021 = ((_6013.xyz * 2.0) - float3(1.0)) * _325._m15;
                    float _5939 = length(_6021);
                    if (_5939 == 0.0)
                    {
                        _15932 = _15881;
                        break;
                    }
                    float _5965 = _5939 * ((dot(_3298._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _6021)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5965 == 0.0)
                    {
                        _15932 = _15881;
                        break;
                    }
                    float3 _5981 = (_3298._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                    float3 _6036 = floor(_5981);
                    float3 _6039 = _5981 - _6036;
                    float3 _6047 = (_6039 * _6039) * (float3(3.0) - (_6039 * 2.0));
                    float3 _6121 = fract(_6036 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6130 = _6121 + float3(dot(_6121, _6121.yxz + float3(19.1900005340576171875)));
                    float _6132 = _6130.x;
                    float _6134 = _6130.y;
                    float _6137 = _6130.z;
                    float3 _6164 = fract((_6036 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6173 = _6164 + float3(dot(_6164, _6164.yxz + float3(19.1900005340576171875)));
                    float _6175 = _6173.x;
                    float _6177 = _6173.y;
                    float _6180 = _6173.z;
                    float _6061 = _6047.x;
                    float3 _6207 = fract((_6036 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6216 = _6207 + float3(dot(_6207, _6207.yxz + float3(19.1900005340576171875)));
                    float _6218 = _6216.x;
                    float _6220 = _6216.y;
                    float _6223 = _6216.z;
                    float3 _6250 = fract((_6036 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6259 = _6250 + float3(dot(_6250, _6250.yxz + float3(19.1900005340576171875)));
                    float _6261 = _6259.x;
                    float _6263 = _6259.y;
                    float _6266 = _6259.z;
                    float _6079 = _6047.z;
                    float3 _6293 = fract((_6036 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6302 = _6293 + float3(dot(_6293, _6293.yxz + float3(19.1900005340576171875)));
                    float _6304 = _6302.x;
                    float _6306 = _6302.y;
                    float _6309 = _6302.z;
                    float3 _6336 = fract((_6036 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6345 = _6336 + float3(dot(_6336, _6336.yxz + float3(19.1900005340576171875)));
                    float _6347 = _6345.x;
                    float _6349 = _6345.y;
                    float _6352 = _6345.z;
                    float3 _6379 = fract((_6036 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6388 = _6379 + float3(dot(_6379, _6379.yxz + float3(19.1900005340576171875)));
                    float _6390 = _6388.x;
                    float _6392 = _6388.y;
                    float _6395 = _6388.z;
                    float3 _6422 = fract((_6036 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6431 = _6422 + float3(dot(_6422, _6422.yxz + float3(19.1900005340576171875)));
                    float _6433 = _6431.x;
                    float _6435 = _6431.y;
                    float _6438 = _6431.z;
                    float _6116 = mix(mix(mix(dot(_6039, float3(-1.0) + (fract(float3((_6132 + _6134) * _6137, (_6132 + _6137) * _6134, (_6134 + _6137) * _6132)) * 2.0)), dot(_6039 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6175 + _6177) * _6180, (_6175 + _6180) * _6177, (_6177 + _6180) * _6175)) * 2.0)), _6061), mix(dot(_6039 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6218 + _6220) * _6223, (_6218 + _6223) * _6220, (_6220 + _6223) * _6218)) * 2.0)), dot(_6039 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6261 + _6263) * _6266, (_6261 + _6266) * _6263, (_6263 + _6266) * _6261)) * 2.0)), _6061), _6079), mix(mix(dot(_6039 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6304 + _6306) * _6309, (_6304 + _6309) * _6306, (_6306 + _6309) * _6304)) * 2.0)), dot(_6039 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6347 + _6349) * _6352, (_6347 + _6352) * _6349, (_6349 + _6352) * _6347)) * 2.0)), _6061), mix(dot(_6039 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6390 + _6392) * _6395, (_6390 + _6395) * _6392, (_6392 + _6395) * _6390)) * 2.0)), dot(_6039 - float3(1.0), float3(-1.0) + (fract(float3((_6433 + _6435) * _6438, (_6433 + _6438) * _6435, (_6435 + _6438) * _6433)) * 2.0)), _6061), _6079), _6047.y);
                    _15932 = _15881 + fast::max(float3(0.0), ((_4345 + _15881) * _5965) * fast::clamp(powr(1.019999980926513671875 - abs(_6116), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6483 = (_1000._m7 & 112) != int(0u);
                bool _6487 = (_1000._m7 & 8) != int(0u);
                bool _6490 = _1000._m14 != 0;
                float3 _15934;
                float3 _15935;
                _15935 = _15932;
                _15934 = _15878;
                float3 _16687;
                float3 _16688;
                float _16833;
                float _16063;
                for (int _15933 = 0; _15933 < _325._m27; _16063 = _16833, _15935 = _16688, _15934 = _16687, _15933++)
                {
                    float3 _6510 = fast::normalize(_325._m2 * float4(_325._m29[_15933]._m0.xyz, 0.0)).xyz;
                    float _6514 = dot(_6510, _15865);
                    float _16031;
                    if ((_6483 || _6487) || _6490)
                    {
                        _16031 = abs(_6514);
                    }
                    else
                    {
                        _16031 = fast::max(0.0, _6514);
                    }
                    if (_16031 <= 0.0)
                    {
                        _16833 = _16063;
                        _16688 = _15935;
                        _16687 = _15934;
                        continue;
                    }
                    float _16077;
                    if (_325._m29[_15933]._m5 > 0.0)
                    {
                        float _6629 = mix(1.0, _1595.sample(_1595Smplr, (((_3298._m0.xy + (_325._m41.xy * (_325._m41.z - _3298._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15933]._m5 * fast::clamp(1.0 - ((_3298._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        if (_6629 <= 0.0)
                        {
                            _16833 = _16063;
                            _16688 = _15935;
                            _16687 = _15934;
                            continue;
                        }
                        _16077 = _6629;
                    }
                    else
                    {
                        _16077 = 1.0;
                    }
                    float _16058;
                    do
                    {
                        if (_325._m29[_15933]._m3 == 0)
                        {
                            _16058 = 1.0;
                            break;
                        }
                        float2 _6681 = float2(1.0) / float2(int3(_1710.get_width(), _1710.get_height(), _1710.get_array_size()).xy);
                        bool _16050;
                        float _16059;
                        int _16034 = 0;
                        for (;;)
                        {
                            if (_16034 < _325._m29[_15933]._m3)
                            {
                                int _6764 = _16034 / 4;
                                int _6766 = spvSMod(_16034, 4);
                                float4 _6782 = _325._m29[_15933]._m7[_16034] * float4(_3298._m0 + (_4291 * _325._m29[_15933]._m2[_6764][_6766]), 1.0);
                                float _6785 = _6782.x * 0.5;
                                float _6786 = _6785 + 0.5;
                                float _6789 = _6782.y * 0.5;
                                float _6790 = 0.5 - _6789;
                                float _6792 = _6782.z;
                                float3 _6793 = float3(_6786, _6790, _6792);
                                float _6809 = _6681.x * 2.0;
                                float _6810 = fast::min(fast::min(_6786, _6790), fast::min(0.5 - _6785, _6789 + 0.5)) - _6809;
                                if ((isunordered(_6810, 0.0) || _6810 < 0.0))
                                {
                                    _16034++;
                                    continue;
                                }
                                float _6858 = float(_325._m29[_15933]._m4 + _16034);
                                int _16035;
                                float _16036;
                                _16036 = 0.0;
                                _16035 = -1;
                                float _16057;
                                for (; _16035 <= 1; _16036 = _16057, _16035++)
                                {
                                    _16057 = _16036;
                                    for (int _16055 = -1; _16055 <= 1; )
                                    {
                                        float4 _6885 = float4(_6793.xy + (float2(float(_16035), float(_16055)) * _6681), _6858, _6792);
                                        _16057 += _1710.sample_compare(_1710Smplr, _6885.xy, uint(rint(_6885.z)), _6792);
                                        _16055++;
                                        continue;
                                    }
                                }
                                float _6899 = _16036 * 0.111111111938953399658203125;
                                int _6830 = _16034 + 1;
                                bool _6836 = _325._m29[_15933]._m6 > 0.0;
                                float _16037;
                                if ((_6830 == _325._m29[_15933]._m3) && _6836)
                                {
                                    _16037 = mix(1.0, _6899, fast::clamp(_6810 / _325._m29[_15933]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16037 = _6899;
                                }
                                float _6706 = _6810 * 10.0;
                                bool _6708 = _6706 < 1.0;
                                bool _6715;
                                if (_6708)
                                {
                                    _6715 = _6830 < _325._m29[_15933]._m3;
                                }
                                else
                                {
                                    _6715 = _6708;
                                }
                                float _16047;
                                if (_6715)
                                {
                                    float4 _6924 = _325._m29[_15933]._m7[_6830] * float4(_3298._m0 + (_4291 * _325._m29[_15933]._m2[_6830 / 4][spvSMod(_6830, 4)]), 1.0);
                                    float _6927 = _6924.x * 0.5;
                                    float _6928 = _6927 + 0.5;
                                    float _6931 = _6924.y * 0.5;
                                    float _6932 = 0.5 - _6931;
                                    float _6934 = _6924.z;
                                    float3 _6935 = float3(_6928, _6932, _6934);
                                    float _6952 = fast::min(fast::min(_6928, _6932), fast::min(0.5 - _6927, _6931 + 0.5)) - _6809;
                                    float _16048;
                                    if (_6952 >= 0.0)
                                    {
                                        float _7000 = float(_325._m29[_15933]._m4 + _6830);
                                        int _16042;
                                        float _16043;
                                        _16043 = 0.0;
                                        _16042 = -1;
                                        float _16054;
                                        for (; _16042 <= 1; _16043 = _16054, _16042++)
                                        {
                                            _16054 = _16043;
                                            for (int _16052 = -1; _16052 <= 1; )
                                            {
                                                float4 _7027 = float4(_6935.xy + (float2(float(_16042), float(_16052)) * _6681), _7000, _6934);
                                                _16054 += _1710.sample_compare(_1710Smplr, _7027.xy, uint(rint(_7027.z)), _6934);
                                                _16052++;
                                                continue;
                                            }
                                        }
                                        float _7041 = _16043 * 0.111111111938953399658203125;
                                        float _16044;
                                        if (((_16034 + 2) == _325._m29[_15933]._m3) && _6836)
                                        {
                                            _16044 = mix(1.0, _7041, fast::clamp(_6952 / _325._m29[_15933]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16044 = _7041;
                                        }
                                        _16048 = mix(_16044, _16037, _6706);
                                    }
                                    else
                                    {
                                        float _16049;
                                        if (_6836)
                                        {
                                            _16049 = mix(1.0, _16037, _6706);
                                        }
                                        else
                                        {
                                            _16049 = _16037;
                                        }
                                        _16048 = _16049;
                                    }
                                    _16047 = _16048;
                                }
                                else
                                {
                                    _16047 = _16037;
                                }
                                _16059 = _16047;
                                _16050 = true;
                                break;
                            }
                            else
                            {
                                _16059 = _16063;
                                _16050 = false;
                                break;
                            }
                        }
                        if (_16050)
                        {
                            _16058 = _16059;
                            break;
                        }
                        _16058 = 1.0;
                        break;
                    } while(false);
                    float _6556 = _16077 * _16058;
                    if (_6556 <= 0.0)
                    {
                        _16833 = _16058;
                        _16688 = _15935;
                        _16687 = _15934;
                        continue;
                    }
                    float3 _7061 = (_325._m29[_15933]._m1.xyz * _325._m29[_15933]._m1.w) * _325._m13;
                    float3 _7074 = powr(fast::max(mix(float3(dot(_7061, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7061, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _16833 = _16058;
                    _16688 = _15935 + ((_7074 * _16031) * _6556);
                    _16687 = _15934 + (((_7074 * _6556) * _14447.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6510 + _3303), _15865)), _15864.w));
                }
                _15942 = _15934;
                _15937 = _15935;
                _15936 = _4345;
            }
            else
            {
                _15942 = float3(0.0);
                _15937 = float3(0.0);
                _15936 = float3(0.0);
            }
            float3 _15951;
            float3 _15952;
            float3 _15953;
            if (_3894 > 0.0)
            {
                float3 _3932 = float3(_3894);
                bool _7126;
                if (_3318)
                {
                    _7126 = (_1000._m7 & 120) == 0;
                }
                else
                {
                    _7126 = _3318;
                }
                float3 _7129 = fast::normalize(_3298._m1);
                float3 _15939;
                _15939 = float3(0.0);
                float3 _16689;
                for (int _15938 = 0; _15938 < _325._m27; _15939 = _16689, _15938++)
                {
                    float _7142 = dot(_325._m29[_15938]._m0.xyz, _7129);
                    float _16009;
                    if (_7126)
                    {
                        _16009 = fast::max(0.0, _7142);
                    }
                    else
                    {
                        _16009 = abs(_7142);
                    }
                    if (_16009 <= 0.0)
                    {
                        _16689 = _15939;
                        continue;
                    }
                    float _16011;
                    if (_325._m29[_15938]._m5 > 0.0)
                    {
                        _16011 = mix(1.0, _1595.sample(_1595Smplr, (((_3298._m0.xy + (_325._m41.xy * (_325._m41.z - _3298._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15938]._m5 * fast::clamp(1.0 - ((_3298._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16011 = 1.0;
                    }
                    float _16024;
                    if (_16011 > 0.0)
                    {
                        float _16014;
                        do
                        {
                            int _7258 = _325._m29[_15938]._m3 - 1;
                            if (_7258 < 0)
                            {
                                _16014 = 1.0;
                                break;
                            }
                            float4 _7339 = _325._m29[_15938]._m7[_7258] * float4(_3298._m0 + (_7129 * _325._m29[_15938]._m2[_7258 / 4][spvSMod(_7258, 4)]), 1.0);
                            float _7342 = _7339.x * 0.5;
                            float _7343 = _7342 + 0.5;
                            float _7346 = _7339.y * 0.5;
                            float _7347 = 0.5 - _7346;
                            float _7349 = _7339.z;
                            float _7367 = fast::min(fast::min(_7343, _7347), fast::min(0.5 - _7342, _7346 + 0.5)) - ((float2(1.0) / float2(int3(_1710.get_width(), _1710.get_height(), _1710.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7367, 0.0) || _7367 < 0.0))
                            {
                                _16014 = 1.0;
                                break;
                            }
                            float4 _7294 = float4(_7343, _7347, float(_325._m29[_15938]._m4 + _7258), _7349);
                            float _7296 = _1710.sample_compare(_1710Smplr, _7294.xy, uint(rint(_7294.z)), _7349);
                            float _16013;
                            if (_325._m29[_15938]._m6 > 0.0)
                            {
                                _16013 = mix(1.0, _7296, fast::clamp(_7367 / _325._m29[_15938]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16013 = _7296;
                            }
                            _16014 = _16013;
                            break;
                        } while(false);
                        _16024 = _16011 * _16014;
                    }
                    else
                    {
                        _16024 = _16011;
                    }
                    float3 _7389 = (_325._m29[_15938]._m1.xyz * _325._m29[_15938]._m1.w) * _325._m13;
                    _16689 = _15939 + ((powr(fast::max(mix(float3(dot(_7389, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7389, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16009) * _16024);
                }
                _15953 = mix(_15936, _3298._m9, _3932);
                _15952 = mix(_15937, _3298._m10 + _15939, _3932);
                _15951 = _15942 * (1.0 - _3894);
            }
            else
            {
                _15953 = _15936;
                _15952 = _15937;
                _15951 = _15942;
            }
            float4 _3453 = out.m_3292;
            float3 _7423 = powr(fast::max((powr(fast::max(_3453.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15953 * (1.0 - (in.m_3240 * _325._m16))) + _15952)) + _15951, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3292.x = _7423.x;
            out.m_3292.y = _7423.y;
            out.m_3292.z = _7423.z;
            float4 _3466 = out.m_3292;
            float _7431 = _325._m6.w * _325._m34;
            float3 _7505 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
            float3 _7506 = -_7505;
            float _7458 = _7506.z;
            float _7462 = fast::min(_7458, _3298._m0.z);
            float _7466 = fast::max(_7458, _3298._m0.z);
            float _7469 = _7466 - _7462;
            float _16000;
            if (_7469 > 1.0)
            {
                _16000 = ((fast::min(_7466, _325._m35) - fast::min(_7462, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_7462, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_7466, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _7469;
            }
            else
            {
                _16000 = exp((-fast::max((0.5 * (_7462 + _7466)) - _325._m35, 0.0)) / _325._m37);
            }
            float3 _3479 = mix(_3466.xyz, _325._m6.xyz, float3(_7431 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3308 * mix(_16000, 1.0, _325._m36))));
            out.m_3292.x = _3479.x;
            out.m_3292.y = _3479.y;
            out.m_3292.z = _3479.z;
            float _16005;
            do
            {
                if (_325._m6.w <= 0.0)
                {
                    _16005 = 0.0;
                    break;
                }
                float _16001;
                do
                {
                    if (_325._m28.y <= 0.0)
                    {
                        _16001 = 0.0;
                        break;
                    }
                    _16001 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_7506, _3298._m0));
                    break;
                } while(false);
                float _16004;
                do
                {
                    if (_325._m7.w <= 0.0)
                    {
                        _16004 = 0.0;
                        break;
                    }
                    float _16003;
                    _16003 = 0.0;
                    for (int _16002 = 0; _16002 < 16; )
                    {
                        float2 _7673 = mix(_7506.xy, _3298._m0.xy, float2((float(_16002) + 0.5) * 0.0625));
                        float2 _7684 = fast::min(_7673 - _325._m8.xy, _325._m8.zw - _7673);
                        _16003 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_7684.x, _7684.y)));
                        _16002++;
                        continue;
                    }
                    _16004 = 1.0 - exp(-(((_16003 * 0.375) * distance(_7506.xy, _3298._m0.xy)) / _325._m7.w));
                    break;
                } while(false);
                _16005 = _325._m6.w * fast::max(_16001, _16004);
                break;
            } while(false);
            if (_16005 > 0.0)
            {
                float4 _3495 = out.m_3292;
                float3 _7724 = fast::normalize(_3298._m0 + _7505);
                float4 _7758 = _898.sample(_898Smplr, float3(-_7724.x, _7724.yz));
                float _7781 = fast::max(dot(_7724, _325._m31.xyz), 0.0);
                float _7785 = 1.0 - abs(_7724.z);
                float _16007;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _16007 = 0.0;
                        break;
                    }
                    float3 _7840 = fast::normalize(_7724);
                    float _7842 = _7840.z;
                    float _16006;
                    if (_7842 > 0.0)
                    {
                        _16006 = fast::clamp((fast::max(_325._m35 - _7458, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_7458, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_7842 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16006 = 1.0;
                    }
                    _16007 = (_7431 * (1.0 - smoothstep(0.0, _325._m7.z, _7842))) * mix(_16006, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _3503 = mix(_3495.xyz, mix((_7758.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_7781 * _7781) * _7781) * _7781) * _7785) * _7785) + (0.5 * powr(_7781, 64.0)))), _325._m6.xyz, float3(fast::max(_16007, _325._m6.w * _325._m30.w))), float3(_16005));
                out.m_3292.x = _3503.x;
                out.m_3292.y = _3503.y;
                out.m_3292.z = _3503.z;
            }
        }
        else
        {
            float4 _14997;
            if ((_1000._m14 & 33554432) == 33554432)
            {
                float3 _7972 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _7973 = -_7972;
                float3 _7928 = fast::normalize(_3298._m0 + _7972);
                float3 _7933 = faceforward(fast::normalize(_3298._m1), _7928, _3298._m1);
                float _7938 = fast::clamp(1.0 + dot(_7933, _7928), 0.0, 1.0);
                float3 _7941 = reflect(_7928, _7933);
                float4 _7989 = _898.sample(_898Smplr, float3(-_7941.x, _7941.yz));
                float _8012 = fast::max(dot(_7941, _325._m31.xyz), 0.0);
                float _8016 = 1.0 - abs(_7941.z);
                float _14996;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _14996 = 0.0;
                        break;
                    }
                    float3 _8071 = fast::normalize(_7941);
                    float _8073 = _8071.z;
                    float _14995;
                    if (_8073 > 0.0)
                    {
                        float _8077 = _7973.z;
                        _14995 = fast::clamp((fast::max(_325._m35 - _8077, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_8077, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_8073 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14995 = 1.0;
                    }
                    _14996 = ((_325._m6.w * _325._m34) * (1.0 - smoothstep(0.0, _325._m7.z, _8073))) * mix(_14995, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _8000 = mix((_7989.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_8012 * _8012) * _8012) * _8012) * _8016) * _8016) + (0.5 * powr(_8012, 64.0)))), _325._m6.xyz, float3(fast::max(_14996, _325._m6.w * _325._m30.w)));
                _14997 = float4(_8000, mix(0.07999999821186065673828125, 1.0, (((_7938 * _7938) * _7938) * _7938) * _7938)) * _3298._m8;
            }
            else
            {
                float4 _14994;
                do
                {
                    if ((_1000._m14 & 2048) == 2048)
                    {
                        _14994 = mix(_1115.sample(_1115Smplr, _3298._m6), _1119.sample(_1119Smplr, _3298._m6), float4(_1000._m21));
                        break;
                    }
                    _14994 = _1115.sample(_1115Smplr, _3298._m6);
                    break;
                } while(false);
                _14997 = _14994 * _3298._m8;
            }
            float4 _15000;
            if (_325._m26 == 2)
            {
                float3 _14998;
                do
                {
                    int3 _8235 = clamp(int3(floor(((_3298._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _8262 = (((((_8235.z * int(_325._m5._m3.y)) + _8235.y) * int(_325._m5._m3.x)) + _8235.x) * 2) + 1;
                    if (_1328._m0[_8262] < 3)
                    {
                        _14998 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1328._m0[_8262] < 6)
                        {
                            _14998 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1328._m0[_8262] < 9)
                            {
                                _14998 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14998 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8184 = _14998 * (0.5 + dot(_14997.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14700 = _14997;
                _14700.x = _8184.x;
                _14700.y = _8184.y;
                _14700.z = _8184.z;
                _15000 = _14700;
            }
            else
            {
                _15000 = _14997;
            }
            out.m_3292 = _15000;
            if ((_1000._m14 & 65536) == 65536)
            {
                float _8299 = fast::clamp((_3308 - _325._m17) * 0.0078125, 0.0, 1.0);
                float3 _15200;
                float3 _15201;
                float3 _15206;
                if (_8299 < 1.0)
                {
                    float4 _15128;
                    float3 _15129;
                    if ((_1000._m14 & 131072) == 131072)
                    {
                        _15129 = fast::normalize(_3298._m3);
                        _15128 = float4(_15000.xyz, powr(1.0 + _1000._m11, 4.0));
                    }
                    else
                    {
                        float3 _8431 = float3(_3298._m6, 1.0);
                        float3 _8442 = float3(_1000._m9, _1000._m9, 1.0);
                        float3 _8466 = float3(_3298._m6, 2.0);
                        float4 _8467 = _975.sample(_975Smplr, _8466.xy, uint(rint(_8466.z)));
                        float2 _8499;
                        _8499.x = _975.calculate_clamped_lod(_975Smplr, _3298._m6);
                        _8499.y = _975.calculate_unclamped_lod(_975Smplr, _3298._m6);
                        float _8521 = powr(1.0 + (_1000._m11 * _8467.w), 4.0);
                        _15129 = fast::normalize(float3x3(_3298._m4, _3298._m5, _3298._m3) * (((_975.sample(_975Smplr, _8431.xy, uint(rint(_8431.z))).xyz * 2.0) - float3(1.0)) * _8442));
                        _15128 = float4(_8467.xyz * _1000._m10, _8521 * fast::min(1.0 / (1.0 + (_8521 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8431.xy, uint(rint(_8431.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8442), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8521 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8431.xy, uint(rint(_8431.z)), level(fast::max(1.0, _8499.x))).xyz * 2.0) - float3(1.0)) * _8442), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8573 = powr(fast::max(_15128.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _14715;
                    _14715.x = _8573.x;
                    _14715.y = _8573.y;
                    _14715.z = _8573.z;
                    float _8581 = fract(sin(dot(_3298._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8311 = sin(_8581);
                    float _8313 = cos(_8581);
                    float3 _8696 = fast::normalize(_3298._m1);
                    float _8717 = 0.5 * _8696.z;
                    float4 _8755 = _1417.sample(_1417Smplr, _3298._m7);
                    float4 _8762 = _1417.sample(_1417Smplr, _3298._m7);
                    float _8727 = fast::max(0.25, _8755.y) * (1.0 - (_8762.x * _325._m16));
                    float3 _15131;
                    _15131 = float3(0.0);
                    for (int _15130 = 0; _15130 < _325._m27; )
                    {
                        float3 _8815 = (_325._m29[_15130]._m1.xyz * _325._m29[_15130]._m1.w) * _325._m13;
                        _15131 += (powr(fast::max(mix(float3(dot(_8815, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8815, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15130]._m0.z, 0.0));
                        _15130++;
                        continue;
                    }
                    float3 _8750 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _8696, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _8727, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8717)) + (((_15131 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8727), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8717));
                    float3 _15143;
                    float3 _15146;
                    if (_325._m23 == 0)
                    {
                        int3 _8856 = clamp(int3(floor(((_3298._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                        int _8877 = ((((_8856.z * int(_325._m5._m3.y)) + _8856.y) * int(_325._m5._m3.x)) + _8856.x) * 2;
                        int _8883 = _8877 + 1;
                        float3 _15144;
                        float3 _15147;
                        _15147 = float3(0.0);
                        _15144 = float3(0.0);
                        float3 _15765;
                        float3 _15766;
                        for (int _15132 = 0; _15132 < _1328._m0[_8883]; _15147 = _15766, _15144 = _15765, _15132++)
                        {
                            int _8626 = _1328._m0[_8877] + _15132;
                            do
                            {
                                float3 _8920 = _2792._m1[_1345._m0[_8626]]._m0.xyz - _3298._m0;
                                float _8929 = fast::clamp(1.0 - (length(_8920) / _2792._m1[_1345._m0[_8626]]._m0.w), 0.0, 1.0);
                                if (_8929 <= 0.0)
                                {
                                    _15766 = _15147;
                                    _15765 = _15144;
                                    break;
                                }
                                float3 _8943 = fast::normalize(_325._m2 * float4(_8920, 0.0)).xyz;
                                float _8958 = dot(_8943, _15129);
                                float _15613;
                                if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                                {
                                    _15613 = abs(_8958);
                                }
                                else
                                {
                                    _15613 = fast::max(0.0, _8958);
                                }
                                if ((_8929 * _15613) <= 0.0)
                                {
                                    _15766 = _15147;
                                    _15765 = _15144;
                                    break;
                                }
                                float3 _9030 = (_2792._m1[_1345._m0[_8626]]._m1.xyz * _2792._m1[_1345._m0[_8626]]._m1.w) * _325._m13;
                                float3 _9043 = powr(fast::max(mix(float3(dot(_9030, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9030, float3(_325._m14)) * _8929, float3(0.0)), float3(2.2000000476837158203125));
                                float _15671;
                                do
                                {
                                    if (_2792._m1[_1345._m0[_8626]]._m2.x < 0.0)
                                    {
                                        _15671 = 1.0;
                                        break;
                                    }
                                    float2 _9106 = float2(int2(_2140.get_width(), _2140.get_height()));
                                    float2 _9113 = _2792._m1[_1345._m0[_8626]]._m2 / _9106;
                                    float3 _9123 = _3298._m0 - _2792._m1[_1345._m0[_8626]]._m0.xyz;
                                    float _9135 = ((_2792._m1[_1345._m0[_8626]]._m0.w * 3.0) * (length(_9123) / _2792._m1[_1345._m0[_8626]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9157 = (_3298._m0 + ((_3298._m1 * _9135) * (1.0 - fast::max(dot(_3298._m1, fast::normalize(-_9123)), 0.0)))) - _2792._m1[_1345._m0[_8626]]._m0.xyz;
                                    float _9163 = length(_9157) / _2792._m1[_1345._m0[_8626]]._m0.w;
                                    float3 _9294 = abs(_9157);
                                    float _9296 = _9294.x;
                                    float _9298 = _9294.y;
                                    bool _9299 = _9296 >= _9298;
                                    bool _9307;
                                    if (_9299)
                                    {
                                        _9307 = _9296 >= _9294.z;
                                    }
                                    else
                                    {
                                        _9307 = _9299;
                                    }
                                    int _15616;
                                    if (_9307)
                                    {
                                        _15616 = (_9157.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9333 = _9298 >= _9296;
                                        bool _9341;
                                        if (_9333)
                                        {
                                            _9341 = _9298 >= _9294.z;
                                        }
                                        else
                                        {
                                            _9341 = _9333;
                                        }
                                        int _15618;
                                        if (_9341)
                                        {
                                            _15618 = (_9157.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15618 = (_9157.z > 0.0) ? 4 : 5;
                                        }
                                        _15616 = _15618;
                                    }
                                    float3 _15621;
                                    float3 _15626;
                                    if (_15616 == 0)
                                    {
                                        _15626 = float3(0.0, -1.0, 0.0);
                                        _15621 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15622;
                                        float3 _15627;
                                        if (_15616 == 1)
                                        {
                                            _15627 = float3(0.0, -1.0, 0.0);
                                            _15622 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15623;
                                            float3 _15628;
                                            if (_15616 == 2)
                                            {
                                                _15628 = float3(0.0, 0.0, 1.0);
                                                _15623 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9405 = _15616 == 3;
                                                float3 _15624;
                                                if (_9405)
                                                {
                                                    _15624 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15624 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15616 == 4));
                                                }
                                                _15628 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9405));
                                                _15623 = _15624;
                                            }
                                            _15627 = _15628;
                                            _15622 = _15623;
                                        }
                                        _15626 = _15627;
                                        _15621 = _15622;
                                    }
                                    float2 _9175 = float2(0.5) / _9106;
                                    float2 _9178 = _9113 + _9175;
                                    float2 _9184 = (_9113 + float2(0.03125)) - _9175;
                                    float _9191 = _8929 * fast::clamp(1.0 - (_3308 * 0.00048828125), 0.0, 1.0);
                                    int _15631;
                                    if (_9191 > 0.300000011920928955078125)
                                    {
                                        _15631 = 1;
                                    }
                                    else
                                    {
                                        _15631 = (_9191 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9204 = max(1, (_325._m18 / _15631));
                                    float _15633;
                                    _15633 = 0.0;
                                    float _9278;
                                    for (int _15632 = 0; _15632 < _9204; _15633 = _9278, _15632++)
                                    {
                                        float3 _9250 = _9157 + (((_15621 * ((_8313 * _2407[_15632].x) - (_8311 * _2407[_15632].y))) - (_15626 * ((_8311 * _2407[_15632].x) + (_8313 * _2407[_15632].y)))) * _9135);
                                        float3 _9422 = abs(_9250);
                                        float _9424 = _9422.x;
                                        float _9426 = _9422.y;
                                        bool _9427 = _9424 >= _9426;
                                        bool _9435;
                                        if (_9427)
                                        {
                                            _9435 = _9424 >= _9422.z;
                                        }
                                        else
                                        {
                                            _9435 = _9427;
                                        }
                                        float _15634;
                                        float _15639;
                                        float _15644;
                                        int _15649;
                                        if (_9435)
                                        {
                                            bool _9441 = _9250.x > 0.0;
                                            float _15635;
                                            if (_9441)
                                            {
                                                _15635 = -_9250.z;
                                            }
                                            else
                                            {
                                                _15635 = _9250.z;
                                            }
                                            _15649 = _9441 ? 0 : 1;
                                            _15644 = _9424;
                                            _15639 = -_9250.y;
                                            _15634 = _15635;
                                        }
                                        else
                                        {
                                            bool _9461 = _9426 >= _9424;
                                            bool _9469;
                                            if (_9461)
                                            {
                                                _9469 = _9426 >= _9422.z;
                                            }
                                            else
                                            {
                                                _9469 = _9461;
                                            }
                                            float _15636;
                                            float _15641;
                                            float _15646;
                                            int _15651;
                                            if (_9469)
                                            {
                                                bool _9475 = _9250.y > 0.0;
                                                float _15642;
                                                if (_9475)
                                                {
                                                    _15642 = _9250.z;
                                                }
                                                else
                                                {
                                                    _15642 = -_9250.z;
                                                }
                                                _15651 = _9475 ? 2 : 3;
                                                _15646 = _9426;
                                                _15641 = _15642;
                                                _15636 = _9250.x;
                                            }
                                            else
                                            {
                                                bool _9493 = _9250.z > 0.0;
                                                float _15638;
                                                if (_9493)
                                                {
                                                    _15638 = _9250.x;
                                                }
                                                else
                                                {
                                                    _15638 = -_9250.x;
                                                }
                                                _15651 = _9493 ? 4 : 5;
                                                _15646 = _9422.z;
                                                _15641 = -_9250.y;
                                                _15636 = _15638;
                                            }
                                            _15649 = _15651;
                                            _15644 = _15646;
                                            _15639 = _15641;
                                            _15634 = _15636;
                                        }
                                        float2 _9518 = (float2(_15634, _15639) / float2(2.0 * _15644)) + float2(0.5);
                                        _9518.y = 1.0 - _9518.y;
                                        float3 _9274 = float3(fast::clamp(_9113 + (_9518 * float2(0.03125)), _9178, _9184), _9163);
                                        float _15654;
                                        do
                                        {
                                            if (_15649 == 0)
                                            {
                                                _15654 = _2140.sample_compare(_2140Smplr, _9274.xy, _9163);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15649 == 1)
                                                {
                                                    _15654 = _2151.sample_compare(_2151Smplr, _9274.xy, _9163);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15649 == 2)
                                                    {
                                                        _15654 = _2162.sample_compare(_2162Smplr, _9274.xy, _9163);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15649 == 3)
                                                        {
                                                            _15654 = _2173.sample_compare(_2173Smplr, _9274.xy, _9163);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15649 == 4)
                                                            {
                                                                _15654 = _2184.sample_compare(_2184Smplr, _9274.xy, _9163);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15654 = _2191.sample_compare(_2191Smplr, _9274.xy, _9163);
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
                                        _9278 = _15633 + _15654;
                                    }
                                    _15671 = _15633 / float(_9204);
                                    break;
                                } while(false);
                                if (_15671 <= 0.0)
                                {
                                    _15766 = _15147;
                                    _15765 = _15144;
                                    break;
                                }
                                _15766 = _15147 + ((_9043 * _15613) * _15671);
                                _15765 = _15144 + (((_9043 * _15671) * _14715.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8943 + _3303), _15129)), _15128.w));
                                break;
                            } while(false);
                        }
                        _15146 = _15147;
                        _15143 = _15144;
                    }
                    else
                    {
                        _15146 = float3(0.0);
                        _15143 = float3(0.0);
                    }
                    float3 _15142;
                    float3 _15145;
                    _15145 = _15146;
                    _15142 = _15143;
                    spvUnsafeArray<uint4, 4> _8594;
                    float3 _16509;
                    float3 _16510;
                    for (int _15133 = 0; _15133 < _2822._m0; _15145 = _16510, _15142 = _16509, _15133++)
                    {
                        _8594[0] = _2829._m0[0u];
                        _8594[1] = _2829._m0[1u];
                        _8594[2] = _2829._m0[2u];
                        _8594[3] = _2829._m0[3u];
                        if ((_8594[_15133 >> 7][(_15133 >> 5) & 3] & (1u << uint(_15133 & 31))) != 0u)
                        {
                            float3 _15585;
                            float3 _15586;
                            do
                            {
                                float3 _9644 = _2822._m1[_15133]._m0.xyz - _3298._m0;
                                float _9653 = fast::clamp(1.0 - (length(_9644) / _2822._m1[_15133]._m0.w), 0.0, 1.0);
                                if (_9653 <= 0.0)
                                {
                                    _15586 = _15145;
                                    _15585 = _15142;
                                    break;
                                }
                                float3 _9667 = fast::normalize(_325._m2 * float4(_9644, 0.0)).xyz;
                                float _9682 = dot(_9667, _15129);
                                float _15433;
                                if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                                {
                                    _15433 = abs(_9682);
                                }
                                else
                                {
                                    _15433 = fast::max(0.0, _9682);
                                }
                                if ((_9653 * _15433) <= 0.0)
                                {
                                    _15586 = _15145;
                                    _15585 = _15142;
                                    break;
                                }
                                float3 _9754 = (_2822._m1[_15133]._m1.xyz * _2822._m1[_15133]._m1.w) * _325._m13;
                                float3 _9767 = powr(fast::max(mix(float3(dot(_9754, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9754, float3(_325._m14)) * _9653, float3(0.0)), float3(2.2000000476837158203125));
                                float _15491;
                                do
                                {
                                    if (_2822._m1[_15133]._m2.x < 0.0)
                                    {
                                        _15491 = 1.0;
                                        break;
                                    }
                                    float2 _9830 = float2(int2(_2140.get_width(), _2140.get_height()));
                                    float2 _9837 = _2822._m1[_15133]._m2 / _9830;
                                    float3 _9847 = _3298._m0 - _2822._m1[_15133]._m0.xyz;
                                    float _9859 = ((_2822._m1[_15133]._m0.w * 3.0) * (length(_9847) / _2822._m1[_15133]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9881 = (_3298._m0 + ((_3298._m1 * _9859) * (1.0 - fast::max(dot(_3298._m1, fast::normalize(-_9847)), 0.0)))) - _2822._m1[_15133]._m0.xyz;
                                    float _9887 = length(_9881) / _2822._m1[_15133]._m0.w;
                                    float3 _10018 = abs(_9881);
                                    float _10020 = _10018.x;
                                    float _10022 = _10018.y;
                                    bool _10023 = _10020 >= _10022;
                                    bool _10031;
                                    if (_10023)
                                    {
                                        _10031 = _10020 >= _10018.z;
                                    }
                                    else
                                    {
                                        _10031 = _10023;
                                    }
                                    int _15436;
                                    if (_10031)
                                    {
                                        _15436 = (_9881.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10057 = _10022 >= _10020;
                                        bool _10065;
                                        if (_10057)
                                        {
                                            _10065 = _10022 >= _10018.z;
                                        }
                                        else
                                        {
                                            _10065 = _10057;
                                        }
                                        int _15438;
                                        if (_10065)
                                        {
                                            _15438 = (_9881.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15438 = (_9881.z > 0.0) ? 4 : 5;
                                        }
                                        _15436 = _15438;
                                    }
                                    float3 _15441;
                                    float3 _15446;
                                    if (_15436 == 0)
                                    {
                                        _15446 = float3(0.0, -1.0, 0.0);
                                        _15441 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15442;
                                        float3 _15447;
                                        if (_15436 == 1)
                                        {
                                            _15447 = float3(0.0, -1.0, 0.0);
                                            _15442 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15443;
                                            float3 _15448;
                                            if (_15436 == 2)
                                            {
                                                _15448 = float3(0.0, 0.0, 1.0);
                                                _15443 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10129 = _15436 == 3;
                                                float3 _15444;
                                                if (_10129)
                                                {
                                                    _15444 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15444 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15436 == 4));
                                                }
                                                _15448 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10129));
                                                _15443 = _15444;
                                            }
                                            _15447 = _15448;
                                            _15442 = _15443;
                                        }
                                        _15446 = _15447;
                                        _15441 = _15442;
                                    }
                                    float2 _9899 = float2(0.5) / _9830;
                                    float2 _9902 = _9837 + _9899;
                                    float2 _9908 = (_9837 + float2(0.03125)) - _9899;
                                    float _9915 = _9653 * fast::clamp(1.0 - (_3308 * 0.00048828125), 0.0, 1.0);
                                    int _15451;
                                    if (_9915 > 0.300000011920928955078125)
                                    {
                                        _15451 = 1;
                                    }
                                    else
                                    {
                                        _15451 = (_9915 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9928 = max(1, (_325._m18 / _15451));
                                    float _15453;
                                    _15453 = 0.0;
                                    float _10002;
                                    for (int _15452 = 0; _15452 < _9928; _15453 = _10002, _15452++)
                                    {
                                        float3 _9974 = _9881 + (((_15441 * ((_8313 * _2407[_15452].x) - (_8311 * _2407[_15452].y))) - (_15446 * ((_8311 * _2407[_15452].x) + (_8313 * _2407[_15452].y)))) * _9859);
                                        float3 _10146 = abs(_9974);
                                        float _10148 = _10146.x;
                                        float _10150 = _10146.y;
                                        bool _10151 = _10148 >= _10150;
                                        bool _10159;
                                        if (_10151)
                                        {
                                            _10159 = _10148 >= _10146.z;
                                        }
                                        else
                                        {
                                            _10159 = _10151;
                                        }
                                        float _15454;
                                        float _15459;
                                        float _15464;
                                        int _15469;
                                        if (_10159)
                                        {
                                            bool _10165 = _9974.x > 0.0;
                                            float _15455;
                                            if (_10165)
                                            {
                                                _15455 = -_9974.z;
                                            }
                                            else
                                            {
                                                _15455 = _9974.z;
                                            }
                                            _15469 = _10165 ? 0 : 1;
                                            _15464 = _10148;
                                            _15459 = -_9974.y;
                                            _15454 = _15455;
                                        }
                                        else
                                        {
                                            bool _10185 = _10150 >= _10148;
                                            bool _10193;
                                            if (_10185)
                                            {
                                                _10193 = _10150 >= _10146.z;
                                            }
                                            else
                                            {
                                                _10193 = _10185;
                                            }
                                            float _15456;
                                            float _15461;
                                            float _15466;
                                            int _15471;
                                            if (_10193)
                                            {
                                                bool _10199 = _9974.y > 0.0;
                                                float _15462;
                                                if (_10199)
                                                {
                                                    _15462 = _9974.z;
                                                }
                                                else
                                                {
                                                    _15462 = -_9974.z;
                                                }
                                                _15471 = _10199 ? 2 : 3;
                                                _15466 = _10150;
                                                _15461 = _15462;
                                                _15456 = _9974.x;
                                            }
                                            else
                                            {
                                                bool _10217 = _9974.z > 0.0;
                                                float _15458;
                                                if (_10217)
                                                {
                                                    _15458 = _9974.x;
                                                }
                                                else
                                                {
                                                    _15458 = -_9974.x;
                                                }
                                                _15471 = _10217 ? 4 : 5;
                                                _15466 = _10146.z;
                                                _15461 = -_9974.y;
                                                _15456 = _15458;
                                            }
                                            _15469 = _15471;
                                            _15464 = _15466;
                                            _15459 = _15461;
                                            _15454 = _15456;
                                        }
                                        float2 _10242 = (float2(_15454, _15459) / float2(2.0 * _15464)) + float2(0.5);
                                        _10242.y = 1.0 - _10242.y;
                                        float3 _9998 = float3(fast::clamp(_9837 + (_10242 * float2(0.03125)), _9902, _9908), _9887);
                                        float _15474;
                                        do
                                        {
                                            if (_15469 == 0)
                                            {
                                                _15474 = _2140.sample_compare(_2140Smplr, _9998.xy, _9887);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15469 == 1)
                                                {
                                                    _15474 = _2151.sample_compare(_2151Smplr, _9998.xy, _9887);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15469 == 2)
                                                    {
                                                        _15474 = _2162.sample_compare(_2162Smplr, _9998.xy, _9887);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15469 == 3)
                                                        {
                                                            _15474 = _2173.sample_compare(_2173Smplr, _9998.xy, _9887);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15469 == 4)
                                                            {
                                                                _15474 = _2184.sample_compare(_2184Smplr, _9998.xy, _9887);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15474 = _2191.sample_compare(_2191Smplr, _9998.xy, _9887);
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
                                        _10002 = _15453 + _15474;
                                    }
                                    _15491 = _15453 / float(_9928);
                                    break;
                                } while(false);
                                if (_15491 <= 0.0)
                                {
                                    _15586 = _15145;
                                    _15585 = _15142;
                                    break;
                                }
                                _15586 = _15145 + ((_9767 * _15433) * _15491);
                                _15585 = _15142 + (((_9767 * _15491) * _14715.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9667 + _3303), _15129)), _15128.w));
                                break;
                            } while(false);
                            _16510 = _15586;
                            _16509 = _15585;
                        }
                        else
                        {
                            _16510 = _15145;
                            _16509 = _15142;
                        }
                    }
                    float3 _15196;
                    do
                    {
                        float4 _10418 = _1402.sample(_1402Smplr, _3298._m7);
                        float3 _10426 = ((_10418.xyz * 2.0) - float3(1.0)) * _325._m15;
                        float _10344 = length(_10426);
                        if (_10344 == 0.0)
                        {
                            _15196 = _15145;
                            break;
                        }
                        float _10370 = _10344 * ((dot(_3298._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _10426)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10370 == 0.0)
                        {
                            _15196 = _15145;
                            break;
                        }
                        float3 _10386 = (_3298._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                        float3 _10441 = floor(_10386);
                        float3 _10444 = _10386 - _10441;
                        float3 _10452 = (_10444 * _10444) * (float3(3.0) - (_10444 * 2.0));
                        float3 _10526 = fract(_10441 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10535 = _10526 + float3(dot(_10526, _10526.yxz + float3(19.1900005340576171875)));
                        float _10537 = _10535.x;
                        float _10539 = _10535.y;
                        float _10542 = _10535.z;
                        float3 _10569 = fract((_10441 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10578 = _10569 + float3(dot(_10569, _10569.yxz + float3(19.1900005340576171875)));
                        float _10580 = _10578.x;
                        float _10582 = _10578.y;
                        float _10585 = _10578.z;
                        float _10466 = _10452.x;
                        float3 _10612 = fract((_10441 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10621 = _10612 + float3(dot(_10612, _10612.yxz + float3(19.1900005340576171875)));
                        float _10623 = _10621.x;
                        float _10625 = _10621.y;
                        float _10628 = _10621.z;
                        float3 _10655 = fract((_10441 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10664 = _10655 + float3(dot(_10655, _10655.yxz + float3(19.1900005340576171875)));
                        float _10666 = _10664.x;
                        float _10668 = _10664.y;
                        float _10671 = _10664.z;
                        float _10484 = _10452.z;
                        float3 _10698 = fract((_10441 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10707 = _10698 + float3(dot(_10698, _10698.yxz + float3(19.1900005340576171875)));
                        float _10709 = _10707.x;
                        float _10711 = _10707.y;
                        float _10714 = _10707.z;
                        float3 _10741 = fract((_10441 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10750 = _10741 + float3(dot(_10741, _10741.yxz + float3(19.1900005340576171875)));
                        float _10752 = _10750.x;
                        float _10754 = _10750.y;
                        float _10757 = _10750.z;
                        float3 _10784 = fract((_10441 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10793 = _10784 + float3(dot(_10784, _10784.yxz + float3(19.1900005340576171875)));
                        float _10795 = _10793.x;
                        float _10797 = _10793.y;
                        float _10800 = _10793.z;
                        float3 _10827 = fract((_10441 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10836 = _10827 + float3(dot(_10827, _10827.yxz + float3(19.1900005340576171875)));
                        float _10838 = _10836.x;
                        float _10840 = _10836.y;
                        float _10843 = _10836.z;
                        float _10521 = mix(mix(mix(dot(_10444, float3(-1.0) + (fract(float3((_10537 + _10539) * _10542, (_10537 + _10542) * _10539, (_10539 + _10542) * _10537)) * 2.0)), dot(_10444 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10580 + _10582) * _10585, (_10580 + _10585) * _10582, (_10582 + _10585) * _10580)) * 2.0)), _10466), mix(dot(_10444 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10623 + _10625) * _10628, (_10623 + _10628) * _10625, (_10625 + _10628) * _10623)) * 2.0)), dot(_10444 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10666 + _10668) * _10671, (_10666 + _10671) * _10668, (_10668 + _10671) * _10666)) * 2.0)), _10466), _10484), mix(mix(dot(_10444 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10709 + _10711) * _10714, (_10709 + _10714) * _10711, (_10711 + _10714) * _10709)) * 2.0)), dot(_10444 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10752 + _10754) * _10757, (_10752 + _10757) * _10754, (_10754 + _10757) * _10752)) * 2.0)), _10466), mix(dot(_10444 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10795 + _10797) * _10800, (_10795 + _10800) * _10797, (_10797 + _10800) * _10795)) * 2.0)), dot(_10444 - float3(1.0), float3(-1.0) + (fract(float3((_10838 + _10840) * _10843, (_10838 + _10843) * _10840, (_10840 + _10843) * _10838)) * 2.0)), _10466), _10484), _10452.y);
                        _15196 = _15145 + fast::max(float3(0.0), ((_8750 + _15145) * _10370) * fast::clamp(powr(1.019999980926513671875 - abs(_10521), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _10888 = (_1000._m7 & 112) != int(0u);
                    bool _10892 = (_1000._m7 & 8) != int(0u);
                    bool _10895 = _1000._m14 != 0;
                    float3 _15198;
                    float3 _15199;
                    _15199 = _15196;
                    _15198 = _15142;
                    float3 _16523;
                    float3 _16524;
                    float _16669;
                    float _15346;
                    for (int _15197 = 0; _15197 < _325._m27; _15346 = _16669, _15199 = _16524, _15198 = _16523, _15197++)
                    {
                        float3 _10915 = fast::normalize(_325._m2 * float4(_325._m29[_15197]._m0.xyz, 0.0)).xyz;
                        float _10919 = dot(_10915, _15129);
                        float _15314;
                        if ((_10888 || _10892) || _10895)
                        {
                            _15314 = abs(_10919);
                        }
                        else
                        {
                            _15314 = fast::max(0.0, _10919);
                        }
                        if (_15314 <= 0.0)
                        {
                            _16669 = _15346;
                            _16524 = _15199;
                            _16523 = _15198;
                            continue;
                        }
                        float _15362;
                        if (_325._m29[_15197]._m5 > 0.0)
                        {
                            float _11034 = mix(1.0, _1595.sample(_1595Smplr, (((_3298._m0.xy + (_325._m41.xy * (_325._m41.z - _3298._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15197]._m5 * fast::clamp(1.0 - ((_3298._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                            if (_11034 <= 0.0)
                            {
                                _16669 = _15346;
                                _16524 = _15199;
                                _16523 = _15198;
                                continue;
                            }
                            _15362 = _11034;
                        }
                        else
                        {
                            _15362 = 1.0;
                        }
                        float _15341;
                        do
                        {
                            if (_325._m29[_15197]._m3 == 0)
                            {
                                _15341 = 1.0;
                                break;
                            }
                            float2 _11086 = float2(1.0) / float2(int3(_1710.get_width(), _1710.get_height(), _1710.get_array_size()).xy);
                            bool _15333;
                            float _15342;
                            int _15317 = 0;
                            for (;;)
                            {
                                if (_15317 < _325._m29[_15197]._m3)
                                {
                                    int _11169 = _15317 / 4;
                                    int _11171 = spvSMod(_15317, 4);
                                    float4 _11187 = _325._m29[_15197]._m7[_15317] * float4(_3298._m0 + (_8696 * _325._m29[_15197]._m2[_11169][_11171]), 1.0);
                                    float _11190 = _11187.x * 0.5;
                                    float _11191 = _11190 + 0.5;
                                    float _11194 = _11187.y * 0.5;
                                    float _11195 = 0.5 - _11194;
                                    float _11197 = _11187.z;
                                    float3 _11198 = float3(_11191, _11195, _11197);
                                    float _11214 = _11086.x * 2.0;
                                    float _11215 = fast::min(fast::min(_11191, _11195), fast::min(0.5 - _11190, _11194 + 0.5)) - _11214;
                                    if ((isunordered(_11215, 0.0) || _11215 < 0.0))
                                    {
                                        _15317++;
                                        continue;
                                    }
                                    float _11263 = float(_325._m29[_15197]._m4 + _15317);
                                    int _15318;
                                    float _15319;
                                    _15319 = 0.0;
                                    _15318 = -1;
                                    float _15340;
                                    for (; _15318 <= 1; _15319 = _15340, _15318++)
                                    {
                                        _15340 = _15319;
                                        for (int _15338 = -1; _15338 <= 1; )
                                        {
                                            float4 _11290 = float4(_11198.xy + (float2(float(_15318), float(_15338)) * _11086), _11263, _11197);
                                            _15340 += _1710.sample_compare(_1710Smplr, _11290.xy, uint(rint(_11290.z)), _11197);
                                            _15338++;
                                            continue;
                                        }
                                    }
                                    float _11304 = _15319 * 0.111111111938953399658203125;
                                    int _11235 = _15317 + 1;
                                    bool _11241 = _325._m29[_15197]._m6 > 0.0;
                                    float _15320;
                                    if ((_11235 == _325._m29[_15197]._m3) && _11241)
                                    {
                                        _15320 = mix(1.0, _11304, fast::clamp(_11215 / _325._m29[_15197]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15320 = _11304;
                                    }
                                    float _11111 = _11215 * 10.0;
                                    bool _11113 = _11111 < 1.0;
                                    bool _11120;
                                    if (_11113)
                                    {
                                        _11120 = _11235 < _325._m29[_15197]._m3;
                                    }
                                    else
                                    {
                                        _11120 = _11113;
                                    }
                                    float _15330;
                                    if (_11120)
                                    {
                                        float4 _11329 = _325._m29[_15197]._m7[_11235] * float4(_3298._m0 + (_8696 * _325._m29[_15197]._m2[_11235 / 4][spvSMod(_11235, 4)]), 1.0);
                                        float _11332 = _11329.x * 0.5;
                                        float _11333 = _11332 + 0.5;
                                        float _11336 = _11329.y * 0.5;
                                        float _11337 = 0.5 - _11336;
                                        float _11339 = _11329.z;
                                        float3 _11340 = float3(_11333, _11337, _11339);
                                        float _11357 = fast::min(fast::min(_11333, _11337), fast::min(0.5 - _11332, _11336 + 0.5)) - _11214;
                                        float _15331;
                                        if (_11357 >= 0.0)
                                        {
                                            float _11405 = float(_325._m29[_15197]._m4 + _11235);
                                            int _15325;
                                            float _15326;
                                            _15326 = 0.0;
                                            _15325 = -1;
                                            float _15337;
                                            for (; _15325 <= 1; _15326 = _15337, _15325++)
                                            {
                                                _15337 = _15326;
                                                for (int _15335 = -1; _15335 <= 1; )
                                                {
                                                    float4 _11432 = float4(_11340.xy + (float2(float(_15325), float(_15335)) * _11086), _11405, _11339);
                                                    _15337 += _1710.sample_compare(_1710Smplr, _11432.xy, uint(rint(_11432.z)), _11339);
                                                    _15335++;
                                                    continue;
                                                }
                                            }
                                            float _11446 = _15326 * 0.111111111938953399658203125;
                                            float _15327;
                                            if (((_15317 + 2) == _325._m29[_15197]._m3) && _11241)
                                            {
                                                _15327 = mix(1.0, _11446, fast::clamp(_11357 / _325._m29[_15197]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15327 = _11446;
                                            }
                                            _15331 = mix(_15327, _15320, _11111);
                                        }
                                        else
                                        {
                                            float _15332;
                                            if (_11241)
                                            {
                                                _15332 = mix(1.0, _15320, _11111);
                                            }
                                            else
                                            {
                                                _15332 = _15320;
                                            }
                                            _15331 = _15332;
                                        }
                                        _15330 = _15331;
                                    }
                                    else
                                    {
                                        _15330 = _15320;
                                    }
                                    _15342 = _15330;
                                    _15333 = true;
                                    break;
                                }
                                else
                                {
                                    _15342 = _15346;
                                    _15333 = false;
                                    break;
                                }
                            }
                            if (_15333)
                            {
                                _15341 = _15342;
                                break;
                            }
                            _15341 = 1.0;
                            break;
                        } while(false);
                        float _10961 = _15362 * _15341;
                        if (_10961 <= 0.0)
                        {
                            _16669 = _15341;
                            _16524 = _15199;
                            _16523 = _15198;
                            continue;
                        }
                        float3 _11466 = (_325._m29[_15197]._m1.xyz * _325._m29[_15197]._m1.w) * _325._m13;
                        float3 _11479 = powr(fast::max(mix(float3(dot(_11466, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11466, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _16669 = _15341;
                        _16524 = _15199 + ((_11479 * _15314) * _10961);
                        _16523 = _15198 + (((_11479 * _10961) * _14715.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10915 + _3303), _15129)), _15128.w));
                    }
                    _15206 = _15198;
                    _15201 = _15199;
                    _15200 = _8750;
                }
                else
                {
                    _15206 = float3(0.0);
                    _15201 = float3(0.0);
                    _15200 = float3(0.0);
                }
                float3 _15215;
                float3 _15216;
                float3 _15217;
                if (_8299 > 0.0)
                {
                    float3 _8337 = float3(_8299);
                    bool _11531;
                    if (_3318)
                    {
                        _11531 = (_1000._m7 & 120) == 0;
                    }
                    else
                    {
                        _11531 = _3318;
                    }
                    float3 _11534 = fast::normalize(_3298._m1);
                    float3 _15203;
                    _15203 = float3(0.0);
                    float3 _16525;
                    for (int _15202 = 0; _15202 < _325._m27; _15203 = _16525, _15202++)
                    {
                        float _11547 = dot(_325._m29[_15202]._m0.xyz, _11534);
                        float _15292;
                        if (_11531)
                        {
                            _15292 = fast::max(0.0, _11547);
                        }
                        else
                        {
                            _15292 = abs(_11547);
                        }
                        if (_15292 <= 0.0)
                        {
                            _16525 = _15203;
                            continue;
                        }
                        float _15294;
                        if (_325._m29[_15202]._m5 > 0.0)
                        {
                            _15294 = mix(1.0, _1595.sample(_1595Smplr, (((_3298._m0.xy + (_325._m41.xy * (_325._m41.z - _3298._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15202]._m5 * fast::clamp(1.0 - ((_3298._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15294 = 1.0;
                        }
                        float _15307;
                        if (_15294 > 0.0)
                        {
                            float _15297;
                            do
                            {
                                int _11663 = _325._m29[_15202]._m3 - 1;
                                if (_11663 < 0)
                                {
                                    _15297 = 1.0;
                                    break;
                                }
                                float4 _11744 = _325._m29[_15202]._m7[_11663] * float4(_3298._m0 + (_11534 * _325._m29[_15202]._m2[_11663 / 4][spvSMod(_11663, 4)]), 1.0);
                                float _11747 = _11744.x * 0.5;
                                float _11748 = _11747 + 0.5;
                                float _11751 = _11744.y * 0.5;
                                float _11752 = 0.5 - _11751;
                                float _11754 = _11744.z;
                                float _11772 = fast::min(fast::min(_11748, _11752), fast::min(0.5 - _11747, _11751 + 0.5)) - ((float2(1.0) / float2(int3(_1710.get_width(), _1710.get_height(), _1710.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_11772, 0.0) || _11772 < 0.0))
                                {
                                    _15297 = 1.0;
                                    break;
                                }
                                float4 _11699 = float4(_11748, _11752, float(_325._m29[_15202]._m4 + _11663), _11754);
                                float _11701 = _1710.sample_compare(_1710Smplr, _11699.xy, uint(rint(_11699.z)), _11754);
                                float _15296;
                                if (_325._m29[_15202]._m6 > 0.0)
                                {
                                    _15296 = mix(1.0, _11701, fast::clamp(_11772 / _325._m29[_15202]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15296 = _11701;
                                }
                                _15297 = _15296;
                                break;
                            } while(false);
                            _15307 = _15294 * _15297;
                        }
                        else
                        {
                            _15307 = _15294;
                        }
                        float3 _11794 = (_325._m29[_15202]._m1.xyz * _325._m29[_15202]._m1.w) * _325._m13;
                        _16525 = _15203 + ((powr(fast::max(mix(float3(dot(_11794, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11794, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15292) * _15307);
                    }
                    _15217 = mix(_15200, _3298._m9, _8337);
                    _15216 = mix(_15201, _3298._m10 + _15203, _8337);
                    _15215 = _15206 * (1.0 - _8299);
                }
                else
                {
                    _15217 = _15200;
                    _15216 = _15201;
                    _15215 = _15206;
                }
                float4 _3589 = out.m_3292;
                float3 _11828 = powr(fast::max((powr(fast::max(_3589.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15217 * (1.0 - (in.m_3240 * _325._m16))) + _15216, float3(_1000._m19))) + (_15215 * _1000._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3292.x = _11828.x;
                out.m_3292.y = _11828.y;
                out.m_3292.z = _11828.z;
            }
            if ((_1000._m14 & 262144) == 262144)
            {
                float4 _3615 = out.m_3292;
                float3 _3617 = _3615.xyz + (_15000.xyz * _1000._m20);
                out.m_3292.x = _3617.x;
                out.m_3292.y = _3617.y;
                out.m_3292.z = _3617.z;
            }
            float4 _3625 = out.m_3292;
            float4 _15290;
            do
            {
                float _11961 = _325._m6.w * _325._m34;
                float3 _12035 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _12036 = -_12035;
                float _11988 = _12036.z;
                float _11992 = fast::min(_11988, _3298._m0.z);
                float _11996 = fast::max(_11988, _3298._m0.z);
                float _11999 = _11996 - _11992;
                float _15267;
                if (_11999 > 1.0)
                {
                    _15267 = ((fast::min(_11996, _325._m35) - fast::min(_11992, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_11992, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_11996, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _11999;
                }
                else
                {
                    _15267 = exp((-fast::max((0.5 * (_11992 + _11996)) - _325._m35, 0.0)) / _325._m37);
                }
                float _11975 = _11961 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3308 * mix(_15267, 1.0, _325._m36));
                float _15272;
                do
                {
                    if (_325._m6.w <= 0.0)
                    {
                        _15272 = 0.0;
                        break;
                    }
                    float _15268;
                    do
                    {
                        if (_325._m28.y <= 0.0)
                        {
                            _15268 = 0.0;
                            break;
                        }
                        _15268 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_12036, _3298._m0));
                        break;
                    } while(false);
                    float _15271;
                    do
                    {
                        if (_325._m7.w <= 0.0)
                        {
                            _15271 = 0.0;
                            break;
                        }
                        float _15270;
                        _15270 = 0.0;
                        for (int _15269 = 0; _15269 < 16; )
                        {
                            float2 _12203 = mix(_12036.xy, _3298._m0.xy, float2((float(_15269) + 0.5) * 0.0625));
                            float2 _12214 = fast::min(_12203 - _325._m8.xy, _325._m8.zw - _12203);
                            _15270 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_12214.x, _12214.y)));
                            _15269++;
                            continue;
                        }
                        _15271 = 1.0 - exp(-(((_15270 * 0.375) * distance(_12036.xy, _3298._m0.xy)) / _325._m7.w));
                        break;
                    } while(false);
                    _15272 = _325._m6.w * fast::max(_15268, _15271);
                    break;
                } while(false);
                float _15279;
                if ((_1000._m14 & 16777216) == 16777216)
                {
                    _15279 = 1.0 - smoothstep(_1000._m24, _1000._m25, _3308);
                }
                else
                {
                    _15279 = 1.0;
                }
                if ((_1000._m14 & 67108864) == 67108864)
                {
                    float3 _11870 = mix(_3625.xyz, _325._m6.xyz, float3(_11975));
                    float4 _14951;
                    _14951.x = _11870.x;
                    _14951.y = _11870.y;
                    _14951.z = _11870.z;
                    float3 _12254 = fast::normalize(_3298._m0 + _12035);
                    float4 _12288 = _898.sample(_898Smplr, float3(-_12254.x, _12254.yz));
                    float _12311 = fast::max(dot(_12254, _325._m31.xyz), 0.0);
                    float _12315 = 1.0 - abs(_12254.z);
                    float _15285;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15285 = 0.0;
                            break;
                        }
                        float3 _12370 = fast::normalize(_12254);
                        float _12372 = _12370.z;
                        float _15284;
                        if (_12372 > 0.0)
                        {
                            _15284 = fast::clamp((fast::max(_325._m35 - _11988, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11988, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12372 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15284 = 1.0;
                        }
                        _15285 = (_11961 * (1.0 - smoothstep(0.0, _325._m7.z, _12372))) * mix(_15284, 1.0, _325._m36);
                        break;
                    } while(false);
                    _15290 = float4(mix(_14951.xyz, mix((_12288.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12311 * _12311) * _12311) * _12311) * _12315) * _12315) + (0.5 * powr(_12311, 64.0)))), _325._m6.xyz, float3(fast::max(_15285, _325._m6.w * _325._m30.w))), float3(_15272)), _3625.w * _15279);
                    break;
                }
                float4 _15291;
                if (_1000._m26 < 0.0)
                {
                    if (_15279 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _11911 = mix(_3625.xyz, _325._m6.xyz, float3(_11975));
                    float4 _14973 = _3625;
                    _14973.x = _11911.x;
                    _14973.y = _11911.y;
                    _14973.z = _11911.z;
                    float3 _12455 = fast::normalize(_3298._m0 + _12035);
                    float4 _12489 = _898.sample(_898Smplr, float3(-_12455.x, _12455.yz));
                    float _12512 = fast::max(dot(_12455, _325._m31.xyz), 0.0);
                    float _12516 = 1.0 - abs(_12455.z);
                    float _15281;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15281 = 0.0;
                            break;
                        }
                        float3 _12571 = fast::normalize(_12455);
                        float _12573 = _12571.z;
                        float _15280;
                        if (_12573 > 0.0)
                        {
                            _15280 = fast::clamp((fast::max(_325._m35 - _11988, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11988, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12573 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15280 = 1.0;
                        }
                        _15281 = (_11961 * (1.0 - smoothstep(0.0, _325._m7.z, _12573))) * mix(_15280, 1.0, _325._m36);
                        break;
                    } while(false);
                    float3 _11924 = mix(_14973.xyz, mix((_12489.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12512 * _12512) * _12512) * _12512) * _12516) * _12516) + (0.5 * powr(_12512, 64.0)))), _325._m6.xyz, float3(fast::max(_15281, _325._m6.w * _325._m30.w))), float3(_15272));
                    float4 _14986 = _14973;
                    _14986.x = _11924.x;
                    _14986.y = _11924.y;
                    _14986.z = _11924.z;
                    _15291 = _14986;
                }
                else
                {
                    _15291 = mix(float4(_1000._m26, _1000._m26, _1000._m26, _1000._m27), _3625, float4(((1.0 - _11975) * (1.0 - _15272)) * _15279));
                }
                _15290 = _15291;
                break;
            } while(false);
            out.m_3292 = _15290;
        }
        if (_325._m26 == 1)
        {
            float3 _16008;
            do
            {
                int3 _12700 = clamp(int3(floor(((_3298._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                int _12727 = (((((_12700.z * int(_325._m5._m3.y)) + _12700.y) * int(_325._m5._m3.x)) + _12700.x) * 2) + 1;
                if (_1328._m0[_12727] < 3)
                {
                    _16008 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1328._m0[_12727] < 6)
                    {
                        _16008 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1328._m0[_12727] < 9)
                        {
                            _16008 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16008 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3292.x = _16008.x;
            out.m_3292.y = _16008.y;
            out.m_3292.z = _16008.z;
        }
        break;
    } while(false);
    return out;
}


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

struct _323
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _328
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

struct _330
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _323 _m5;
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
    _328 _m29[2];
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

struct _1033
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

struct _1352
{
    int _m0[1];
};

struct _1369
{
    int _m0[1];
};

struct _2862
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2864
{
    int _m0;
    _2862 _m1[1];
};

struct _2894
{
    int _m0;
    _2862 _m1[1];
};

struct _2901
{
    uint4 _m0[4];
    float _m1;
};

constant float _15900 = {};
constant float3 _15909 = {};
constant float4 _15934 = {};
constant float4 _17821 = {};

constant spvUnsafeArray<float2, 16> _2434 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3492 [[color(0)]];
    float m_3451 [[color(1)]];
};

struct main0_in
{
    float3 m_3498_m0 [[user(locn0)]];
    float3 m_3498_m1 [[user(locn1)]];
    float3 m_3498_m2 [[user(locn2)]];
    float3 m_3498_m3 [[user(locn3)]];
    float3 m_3498_m4 [[user(locn4)]];
    float3 m_3498_m5 [[user(locn5)]];
    float2 m_3498_m6 [[user(locn6)]];
    float3 m_3498_m7 [[user(locn7)]];
    float4 m_3498_m8 [[user(locn8)]];
    float3 m_3498_m9 [[user(locn9)]];
    float3 m_3498_m10 [[user(locn10)]];
    float m_3498_m11 [[user(locn11)]];
    float m_3456 [[user(locn12), flat]];
    float m_3440 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _330& _332 [[buffer(0)]], constant _2901& _2903 [[buffer(1)]], constant _1033& _1035 [[buffer(2)]], const device _2864& _2866 [[buffer(3)]], const device _2894& _2896 [[buffer(4)]], const device _1352& _1354 [[buffer(5)]], const device _1369& _1371 [[buffer(6)]], texture2d_array<float> _1010 [[texture(0)]], depth2d<float> _2167 [[texture(1)]], depth2d<float> _2178 [[texture(2)]], depth2d<float> _2189 [[texture(3)]], depth2d<float> _2200 [[texture(4)]], depth2d<float> _2211 [[texture(5)]], depth2d<float> _2218 [[texture(6)]], texture3d<float> _1428 [[texture(7)]], texture3d<float> _1443 [[texture(8)]], texturecube<float> _905 [[texture(9)]], texture2d<float> _1141 [[texture(10)]], texture2d<float> _1145 [[texture(11)]], depth2d_array<float> _1737 [[texture(12)]], texture2d<float> _1622 [[texture(13)]], sampler _1010Smplr [[sampler(0)]], sampler _2167Smplr [[sampler(1)]], sampler _2178Smplr [[sampler(2)]], sampler _2189Smplr [[sampler(3)]], sampler _2200Smplr [[sampler(4)]], sampler _2211Smplr [[sampler(5)]], sampler _2218Smplr [[sampler(6)]], sampler _1428Smplr [[sampler(7)]], sampler _1443Smplr [[sampler(8)]], sampler _905Smplr [[sampler(9)]], sampler _1141Smplr [[sampler(10)]], sampler _1145Smplr [[sampler(11)]], sampler _1737Smplr [[sampler(12)]], sampler _1622Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3498 = {};
    _3498._m0 = in.m_3498_m0;
    _3498._m1 = in.m_3498_m1;
    _3498._m2 = in.m_3498_m2;
    _3498._m3 = in.m_3498_m3;
    _3498._m4 = in.m_3498_m4;
    _3498._m5 = in.m_3498_m5;
    _3498._m6 = in.m_3498_m6;
    _3498._m7 = in.m_3498_m7;
    _3498._m8 = in.m_3498_m8;
    _3498._m9 = in.m_3498_m9;
    _3498._m10 = in.m_3498_m10;
    _3498._m11 = in.m_3498_m11;
    do
    {
        out.m_3451 = gl_FragCoord.z;
        bool _3458 = in.m_3456 > 0.0;
        bool _3467;
        if (_3458)
        {
            _3467 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3456;
        }
        else
        {
            _3467 = _3458;
        }
        if (_3467)
        {
            discard_fragment();
        }
        bool _3472 = in.m_3456 < 0.0;
        bool _3482;
        if (_3472)
        {
            _3482 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3456);
        }
        else
        {
            _3482 = _3472;
        }
        if (_3482)
        {
            discard_fragment();
        }
        if (_332._m25 != 0)
        {
            out.m_3492 = float4(1.0);
            break;
        }
        float3 _3503 = fast::normalize(-_3498._m2);
        float _3508 = length(_3498._m2);
        bool _3518 = _1035._m13 == 0;
        if (_3518)
        {
            float3 _3974 = float3(_3498._m6, 0.0);
            float4 _3975 = _1010.sample(_1010Smplr, _3974.xy, uint(rint(_3974.z)));
            if ((_1035._m7 & 1024) == 1024)
            {
                if (_3975.w < _1035._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16670;
            do
            {
                if (int3(_1010.get_width(), _1010.get_height(), _1010.get_array_size()).z < 4)
                {
                    _16670 = float4(0.0);
                    break;
                }
                float3 _3992 = float3(_3498._m6, 3.0);
                _16670 = _1010.sample(_1010Smplr, _3992.xy, uint(rint(_3992.z)));
                break;
            } while(false);
            float3 _3553 = _3975.xyz * (1.0 - _16670.w);
            _3975.x = _3553.x;
            _3975.y = _3553.y;
            _3975.z = _3553.z;
            float3 _3573 = _3975.xyz + ((_1035._m32[0] * _16670.x).xyz * _16670.w);
            float4 _15280 = _3975;
            _15280.x = _3573.x;
            _15280.y = _3573.y;
            _15280.z = _3573.z;
            float3 _3592 = _15280.xyz + ((_1035._m32[1] * _16670.y).xyz * _16670.w);
            float4 _15288 = _15280;
            _15288.x = _3592.x;
            _15288.y = _3592.y;
            _15288.z = _3592.z;
            float3 _3611 = _15288.xyz + ((_1035._m32[2] * _16670.z).xyz * _16670.w);
            float4 _15296 = _15288;
            _15296.x = _3611.x;
            _15296.y = _3611.y;
            _15296.z = _3611.z;
            float4 _16675;
            if (_332._m26 == 2)
            {
                float3 _16673;
                do
                {
                    int3 _4055 = clamp(int3(floor(((_3498._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _4082 = (((((_4055.z * int(_332._m5._m3.y)) + _4055.y) * int(_332._m5._m3.x)) + _4055.x) * 2) + 1;
                    if (_1354._m0[_4082] < 3)
                    {
                        _16673 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1354._m0[_4082] < 6)
                        {
                            _16673 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1354._m0[_4082] < 9)
                            {
                                _16673 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16673 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4004 = _16673 * (0.5 + dot(_15296.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15305 = _15296;
                _15305.x = _4004.x;
                _15305.y = _4004.y;
                _15305.z = _4004.z;
                _16675 = _15305;
            }
            else
            {
                _16675 = _15296;
            }
            out.m_3492 = _16675 * _3498._m8;
            float _4119 = fast::clamp((_3508 - _332._m17) * 0.0078125, 0.0, 1.0);
            float3 _16807;
            float3 _16808;
            float3 _16813;
            float4 _16828;
            float3 _16832;
            if (_4119 < 1.0)
            {
                float4 _16735;
                float3 _16736;
                if ((_1035._m13 & 131072) == 131072)
                {
                    _16736 = fast::normalize(_3498._m3);
                    _16735 = float4(_16675.xyz, powr(1.0 + _1035._m10, 4.0));
                }
                else
                {
                    float3 _4251 = float3(_3498._m6, 1.0);
                    float3 _4262 = float3(_1035._m9, _1035._m9, 1.0);
                    float3 _4285 = float3(_3498._m6, 2.0);
                    float4 _4286 = _1010.sample(_1010Smplr, _4285.xy, uint(rint(_4285.z)));
                    float2 _4307;
                    _4307.x = _1010.calculate_clamped_lod(_1010Smplr, _3498._m6);
                    _4307.y = _1010.calculate_unclamped_lod(_1010Smplr, _3498._m6);
                    float _4329 = powr(1.0 + (_1035._m10 * _4286.w), 4.0);
                    _16736 = fast::normalize(float3x3(_3498._m4, _3498._m5, _3498._m3) * (((_1010.sample(_1010Smplr, _4251.xy, uint(rint(_4251.z))).xyz * 2.0) - float3(1.0)) * _4262));
                    _16735 = float4(_4286.xyz, _4329 * fast::min(1.0 / (1.0 + (_4329 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _4251.xy, uint(rint(_4251.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4262), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4329 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _4251.xy, uint(rint(_4251.z)), level(fast::max(1.0, _4307.x))).xyz * 2.0) - float3(1.0)) * _4262), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4385 = powr(fast::max(_16735.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4238 = _4385.x;
                float4 _15312 = _16735;
                _15312.x = _4238;
                float _4240 = _4385.y;
                _15312.y = _4240;
                float _4242 = _4385.z;
                _15312.z = _4242;
                float _4393 = fract(sin(dot(_3498._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4131 = sin(_4393);
                float _4133 = cos(_4393);
                float3 _4508 = fast::normalize(_3498._m1);
                float _4529 = 0.5 * _4508.z;
                float4 _4567 = _1443.sample(_1443Smplr, _3498._m7);
                float4 _4574 = _1443.sample(_1443Smplr, _3498._m7);
                float _4539 = fast::max(0.25, _4567.y) * (1.0 - (_4574.x * _332._m16));
                float3 _16738;
                _16738 = float3(0.0);
                for (int _16737 = 0; _16737 < _332._m27; )
                {
                    float3 _4627 = (_332._m29[_16737]._m1.xyz * _332._m29[_16737]._m1.w) * _332._m13;
                    _16738 += (powr(fast::max(mix(float3(dot(_4627, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4627, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16737]._m0.z, 0.0));
                    _16737++;
                    continue;
                }
                float3 _4562 = (powr(fast::max((powr(float3(2.0) + _905.sample(_905Smplr, _4508, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _4539, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4529)) + (((_16738 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4539), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4529));
                float3 _16750;
                float3 _16753;
                if (_332._m23 == 0)
                {
                    int3 _4668 = clamp(int3(floor(((_3498._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _4689 = ((((_4668.z * int(_332._m5._m3.y)) + _4668.y) * int(_332._m5._m3.x)) + _4668.x) * 2;
                    int _4695 = _4689 + 1;
                    float3 _16751;
                    float3 _16754;
                    _16754 = float3(0.0);
                    _16751 = float3(0.0);
                    float3 _17361;
                    float3 _17362;
                    for (int _16739 = 0; _16739 < _1354._m0[_4695]; _16754 = _17362, _16751 = _17361, _16739++)
                    {
                        int _4438 = _1354._m0[_4689] + _16739;
                        do
                        {
                            float3 _4733 = _2866._m1[_1371._m0[_4438]]._m0.xyz - _3498._m0;
                            float _4742 = fast::clamp(1.0 - (length(_4733) / _2866._m1[_1371._m0[_4438]]._m0.w), 0.0, 1.0);
                            if (_4742 <= 0.0)
                            {
                                _17362 = _16754;
                                _17361 = _16751;
                                break;
                            }
                            float3 _4756 = fast::normalize(_332._m2 * float4(_4733, 0.0)).xyz;
                            float _4771 = dot(_4756, _16736);
                            float _17209;
                            if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                            {
                                _17209 = abs(_4771);
                            }
                            else
                            {
                                _17209 = fast::max(0.0, _4771);
                            }
                            if ((_4742 * _17209) <= 0.0)
                            {
                                _17362 = _16754;
                                _17361 = _16751;
                                break;
                            }
                            float3 _4844 = (_2866._m1[_1371._m0[_4438]]._m1.xyz * _2866._m1[_1371._m0[_4438]]._m1.w) * _332._m13;
                            float3 _4857 = powr(fast::max(mix(float3(dot(_4844, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4844, float3(_332._m14)) * _4742, float3(0.0)), float3(2.2000000476837158203125));
                            float _17267;
                            do
                            {
                                if (_2866._m1[_1371._m0[_4438]]._m2.x < 0.0)
                                {
                                    _17267 = 1.0;
                                    break;
                                }
                                float2 _4920 = float2(int2(_2167.get_width(), _2167.get_height()));
                                float2 _4927 = _2866._m1[_1371._m0[_4438]]._m2 / _4920;
                                float3 _4937 = _3498._m0 - _2866._m1[_1371._m0[_4438]]._m0.xyz;
                                float _4949 = ((_2866._m1[_1371._m0[_4438]]._m0.w * 3.0) * (length(_4937) / _2866._m1[_1371._m0[_4438]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4971 = (_3498._m0 + ((_3498._m1 * _4949) * (1.0 - fast::max(dot(_3498._m1, fast::normalize(-_4937)), 0.0)))) - _2866._m1[_1371._m0[_4438]]._m0.xyz;
                                float _4977 = length(_4971) / _2866._m1[_1371._m0[_4438]]._m0.w;
                                float3 _5108 = abs(_4971);
                                float _5110 = _5108.x;
                                float _5112 = _5108.y;
                                bool _5113 = _5110 >= _5112;
                                bool _5121;
                                if (_5113)
                                {
                                    _5121 = _5110 >= _5108.z;
                                }
                                else
                                {
                                    _5121 = _5113;
                                }
                                int _17212;
                                if (_5121)
                                {
                                    _17212 = (_4971.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5147 = _5112 >= _5110;
                                    bool _5155;
                                    if (_5147)
                                    {
                                        _5155 = _5112 >= _5108.z;
                                    }
                                    else
                                    {
                                        _5155 = _5147;
                                    }
                                    int _17214;
                                    if (_5155)
                                    {
                                        _17214 = (_4971.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17214 = (_4971.z > 0.0) ? 4 : 5;
                                    }
                                    _17212 = _17214;
                                }
                                float3 _17217;
                                float3 _17222;
                                if (_17212 == 0)
                                {
                                    _17222 = float3(0.0, -1.0, 0.0);
                                    _17217 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17218;
                                    float3 _17223;
                                    if (_17212 == 1)
                                    {
                                        _17223 = float3(0.0, -1.0, 0.0);
                                        _17218 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17219;
                                        float3 _17224;
                                        if (_17212 == 2)
                                        {
                                            _17224 = float3(0.0, 0.0, 1.0);
                                            _17219 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5219 = _17212 == 3;
                                            float3 _17220;
                                            if (_5219)
                                            {
                                                _17220 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17220 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17212 == 4));
                                            }
                                            _17224 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5219));
                                            _17219 = _17220;
                                        }
                                        _17223 = _17224;
                                        _17218 = _17219;
                                    }
                                    _17222 = _17223;
                                    _17217 = _17218;
                                }
                                float2 _4989 = float2(0.5) / _4920;
                                float2 _4992 = _4927 + _4989;
                                float2 _4998 = (_4927 + float2(0.03125)) - _4989;
                                float _5005 = _4742 * fast::clamp(1.0 - (_3508 * 0.00048828125), 0.0, 1.0);
                                int _17227;
                                if (_5005 > 0.300000011920928955078125)
                                {
                                    _17227 = 1;
                                }
                                else
                                {
                                    _17227 = (_5005 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5018 = max(1, (_332._m18 / _17227));
                                float _17229;
                                _17229 = 0.0;
                                float _5092;
                                for (int _17228 = 0; _17228 < _5018; _17229 = _5092, _17228++)
                                {
                                    float3 _5064 = _4971 + (((_17217 * ((_4133 * _2434[_17228].x) - (_4131 * _2434[_17228].y))) - (_17222 * ((_4131 * _2434[_17228].x) + (_4133 * _2434[_17228].y)))) * _4949);
                                    float3 _5236 = abs(_5064);
                                    float _5238 = _5236.x;
                                    float _5240 = _5236.y;
                                    bool _5241 = _5238 >= _5240;
                                    bool _5249;
                                    if (_5241)
                                    {
                                        _5249 = _5238 >= _5236.z;
                                    }
                                    else
                                    {
                                        _5249 = _5241;
                                    }
                                    float _17230;
                                    float _17235;
                                    float _17240;
                                    int _17245;
                                    if (_5249)
                                    {
                                        bool _5255 = _5064.x > 0.0;
                                        float _17231;
                                        if (_5255)
                                        {
                                            _17231 = -_5064.z;
                                        }
                                        else
                                        {
                                            _17231 = _5064.z;
                                        }
                                        _17245 = _5255 ? 0 : 1;
                                        _17240 = _5238;
                                        _17235 = -_5064.y;
                                        _17230 = _17231;
                                    }
                                    else
                                    {
                                        bool _5275 = _5240 >= _5238;
                                        bool _5283;
                                        if (_5275)
                                        {
                                            _5283 = _5240 >= _5236.z;
                                        }
                                        else
                                        {
                                            _5283 = _5275;
                                        }
                                        float _17232;
                                        float _17237;
                                        float _17242;
                                        int _17247;
                                        if (_5283)
                                        {
                                            bool _5289 = _5064.y > 0.0;
                                            float _17238;
                                            if (_5289)
                                            {
                                                _17238 = _5064.z;
                                            }
                                            else
                                            {
                                                _17238 = -_5064.z;
                                            }
                                            _17247 = _5289 ? 2 : 3;
                                            _17242 = _5240;
                                            _17237 = _17238;
                                            _17232 = _5064.x;
                                        }
                                        else
                                        {
                                            bool _5307 = _5064.z > 0.0;
                                            float _17234;
                                            if (_5307)
                                            {
                                                _17234 = _5064.x;
                                            }
                                            else
                                            {
                                                _17234 = -_5064.x;
                                            }
                                            _17247 = _5307 ? 4 : 5;
                                            _17242 = _5236.z;
                                            _17237 = -_5064.y;
                                            _17232 = _17234;
                                        }
                                        _17245 = _17247;
                                        _17240 = _17242;
                                        _17235 = _17237;
                                        _17230 = _17232;
                                    }
                                    float2 _5332 = (float2(_17230, _17235) / float2(2.0 * _17240)) + float2(0.5);
                                    _5332.y = 1.0 - _5332.y;
                                    float3 _5088 = float3(fast::clamp(_4927 + (_5332 * float2(0.03125)), _4992, _4998), _4977);
                                    float _17250;
                                    do
                                    {
                                        if (_17245 == 0)
                                        {
                                            _17250 = _2167.sample_compare(_2167Smplr, _5088.xy, _4977);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17245 == 1)
                                            {
                                                _17250 = _2178.sample_compare(_2178Smplr, _5088.xy, _4977);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17245 == 2)
                                                {
                                                    _17250 = _2189.sample_compare(_2189Smplr, _5088.xy, _4977);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17245 == 3)
                                                    {
                                                        _17250 = _2200.sample_compare(_2200Smplr, _5088.xy, _4977);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17245 == 4)
                                                        {
                                                            _17250 = _2211.sample_compare(_2211Smplr, _5088.xy, _4977);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17250 = _2218.sample_compare(_2218Smplr, _5088.xy, _4977);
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
                                    _5092 = _17229 + _17250;
                                }
                                _17267 = _17229 / float(_5018);
                                break;
                            } while(false);
                            if (_17267 <= 0.0)
                            {
                                _17362 = _16754;
                                _17361 = _16751;
                                break;
                            }
                            float3 _5403 = fast::normalize(_4756 + _3503);
                            float _5414 = 1.0 - fast::clamp(dot(_5403, _3503), 0.0, 1.0);
                            float _5417 = _5414 * _5414;
                            _17362 = _16754 + ((_4857 * _17209) * _17267);
                            _17361 = _16751 + (((_4857 * _17267) * (_15312.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4238, fast::max(_4240, _4242)), 0.0, 1.0)) - _15312.xyz) * ((_5417 * _5417) * _5414)))) * ((((_16735.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_5403, _16736)), _16735.w)) * _17209));
                            break;
                        } while(false);
                    }
                    _16753 = _16754;
                    _16750 = _16751;
                }
                else
                {
                    _16753 = float3(0.0);
                    _16750 = float3(0.0);
                }
                float3 _16749;
                float3 _16752;
                _16752 = _16753;
                _16749 = _16750;
                spvUnsafeArray<uint4, 4> _4406;
                float3 _17554;
                float3 _17555;
                for (int _16740 = 0; _16740 < _2896._m0; _16752 = _17555, _16749 = _17554, _16740++)
                {
                    _4406[0] = _2903._m0[0u];
                    _4406[1] = _2903._m0[1u];
                    _4406[2] = _2903._m0[2u];
                    _4406[3] = _2903._m0[3u];
                    if ((_4406[_16740 >> 7][(_16740 >> 5) & 3] & (1u << uint(_16740 & 31))) != 0u)
                    {
                        float3 _17181;
                        float3 _17182;
                        do
                        {
                            float3 _5502 = _2896._m1[_16740]._m0.xyz - _3498._m0;
                            float _5511 = fast::clamp(1.0 - (length(_5502) / _2896._m1[_16740]._m0.w), 0.0, 1.0);
                            if (_5511 <= 0.0)
                            {
                                _17182 = _16752;
                                _17181 = _16749;
                                break;
                            }
                            float3 _5525 = fast::normalize(_332._m2 * float4(_5502, 0.0)).xyz;
                            float _5540 = dot(_5525, _16736);
                            float _17029;
                            if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                            {
                                _17029 = abs(_5540);
                            }
                            else
                            {
                                _17029 = fast::max(0.0, _5540);
                            }
                            if ((_5511 * _17029) <= 0.0)
                            {
                                _17182 = _16752;
                                _17181 = _16749;
                                break;
                            }
                            float3 _5613 = (_2896._m1[_16740]._m1.xyz * _2896._m1[_16740]._m1.w) * _332._m13;
                            float3 _5626 = powr(fast::max(mix(float3(dot(_5613, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5613, float3(_332._m14)) * _5511, float3(0.0)), float3(2.2000000476837158203125));
                            float _17087;
                            do
                            {
                                if (_2896._m1[_16740]._m2.x < 0.0)
                                {
                                    _17087 = 1.0;
                                    break;
                                }
                                float2 _5689 = float2(int2(_2167.get_width(), _2167.get_height()));
                                float2 _5696 = _2896._m1[_16740]._m2 / _5689;
                                float3 _5706 = _3498._m0 - _2896._m1[_16740]._m0.xyz;
                                float _5718 = ((_2896._m1[_16740]._m0.w * 3.0) * (length(_5706) / _2896._m1[_16740]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5740 = (_3498._m0 + ((_3498._m1 * _5718) * (1.0 - fast::max(dot(_3498._m1, fast::normalize(-_5706)), 0.0)))) - _2896._m1[_16740]._m0.xyz;
                                float _5746 = length(_5740) / _2896._m1[_16740]._m0.w;
                                float3 _5877 = abs(_5740);
                                float _5879 = _5877.x;
                                float _5881 = _5877.y;
                                bool _5882 = _5879 >= _5881;
                                bool _5890;
                                if (_5882)
                                {
                                    _5890 = _5879 >= _5877.z;
                                }
                                else
                                {
                                    _5890 = _5882;
                                }
                                int _17032;
                                if (_5890)
                                {
                                    _17032 = (_5740.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5916 = _5881 >= _5879;
                                    bool _5924;
                                    if (_5916)
                                    {
                                        _5924 = _5881 >= _5877.z;
                                    }
                                    else
                                    {
                                        _5924 = _5916;
                                    }
                                    int _17034;
                                    if (_5924)
                                    {
                                        _17034 = (_5740.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17034 = (_5740.z > 0.0) ? 4 : 5;
                                    }
                                    _17032 = _17034;
                                }
                                float3 _17037;
                                float3 _17042;
                                if (_17032 == 0)
                                {
                                    _17042 = float3(0.0, -1.0, 0.0);
                                    _17037 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17038;
                                    float3 _17043;
                                    if (_17032 == 1)
                                    {
                                        _17043 = float3(0.0, -1.0, 0.0);
                                        _17038 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17039;
                                        float3 _17044;
                                        if (_17032 == 2)
                                        {
                                            _17044 = float3(0.0, 0.0, 1.0);
                                            _17039 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5988 = _17032 == 3;
                                            float3 _17040;
                                            if (_5988)
                                            {
                                                _17040 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17040 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17032 == 4));
                                            }
                                            _17044 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5988));
                                            _17039 = _17040;
                                        }
                                        _17043 = _17044;
                                        _17038 = _17039;
                                    }
                                    _17042 = _17043;
                                    _17037 = _17038;
                                }
                                float2 _5758 = float2(0.5) / _5689;
                                float2 _5761 = _5696 + _5758;
                                float2 _5767 = (_5696 + float2(0.03125)) - _5758;
                                float _5774 = _5511 * fast::clamp(1.0 - (_3508 * 0.00048828125), 0.0, 1.0);
                                int _17047;
                                if (_5774 > 0.300000011920928955078125)
                                {
                                    _17047 = 1;
                                }
                                else
                                {
                                    _17047 = (_5774 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5787 = max(1, (_332._m18 / _17047));
                                float _17049;
                                _17049 = 0.0;
                                float _5861;
                                for (int _17048 = 0; _17048 < _5787; _17049 = _5861, _17048++)
                                {
                                    float3 _5833 = _5740 + (((_17037 * ((_4133 * _2434[_17048].x) - (_4131 * _2434[_17048].y))) - (_17042 * ((_4131 * _2434[_17048].x) + (_4133 * _2434[_17048].y)))) * _5718);
                                    float3 _6005 = abs(_5833);
                                    float _6007 = _6005.x;
                                    float _6009 = _6005.y;
                                    bool _6010 = _6007 >= _6009;
                                    bool _6018;
                                    if (_6010)
                                    {
                                        _6018 = _6007 >= _6005.z;
                                    }
                                    else
                                    {
                                        _6018 = _6010;
                                    }
                                    float _17050;
                                    float _17055;
                                    float _17060;
                                    int _17065;
                                    if (_6018)
                                    {
                                        bool _6024 = _5833.x > 0.0;
                                        float _17051;
                                        if (_6024)
                                        {
                                            _17051 = -_5833.z;
                                        }
                                        else
                                        {
                                            _17051 = _5833.z;
                                        }
                                        _17065 = _6024 ? 0 : 1;
                                        _17060 = _6007;
                                        _17055 = -_5833.y;
                                        _17050 = _17051;
                                    }
                                    else
                                    {
                                        bool _6044 = _6009 >= _6007;
                                        bool _6052;
                                        if (_6044)
                                        {
                                            _6052 = _6009 >= _6005.z;
                                        }
                                        else
                                        {
                                            _6052 = _6044;
                                        }
                                        float _17052;
                                        float _17057;
                                        float _17062;
                                        int _17067;
                                        if (_6052)
                                        {
                                            bool _6058 = _5833.y > 0.0;
                                            float _17058;
                                            if (_6058)
                                            {
                                                _17058 = _5833.z;
                                            }
                                            else
                                            {
                                                _17058 = -_5833.z;
                                            }
                                            _17067 = _6058 ? 2 : 3;
                                            _17062 = _6009;
                                            _17057 = _17058;
                                            _17052 = _5833.x;
                                        }
                                        else
                                        {
                                            bool _6076 = _5833.z > 0.0;
                                            float _17054;
                                            if (_6076)
                                            {
                                                _17054 = _5833.x;
                                            }
                                            else
                                            {
                                                _17054 = -_5833.x;
                                            }
                                            _17067 = _6076 ? 4 : 5;
                                            _17062 = _6005.z;
                                            _17057 = -_5833.y;
                                            _17052 = _17054;
                                        }
                                        _17065 = _17067;
                                        _17060 = _17062;
                                        _17055 = _17057;
                                        _17050 = _17052;
                                    }
                                    float2 _6101 = (float2(_17050, _17055) / float2(2.0 * _17060)) + float2(0.5);
                                    _6101.y = 1.0 - _6101.y;
                                    float3 _5857 = float3(fast::clamp(_5696 + (_6101 * float2(0.03125)), _5761, _5767), _5746);
                                    float _17070;
                                    do
                                    {
                                        if (_17065 == 0)
                                        {
                                            _17070 = _2167.sample_compare(_2167Smplr, _5857.xy, _5746);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17065 == 1)
                                            {
                                                _17070 = _2178.sample_compare(_2178Smplr, _5857.xy, _5746);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17065 == 2)
                                                {
                                                    _17070 = _2189.sample_compare(_2189Smplr, _5857.xy, _5746);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17065 == 3)
                                                    {
                                                        _17070 = _2200.sample_compare(_2200Smplr, _5857.xy, _5746);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17065 == 4)
                                                        {
                                                            _17070 = _2211.sample_compare(_2211Smplr, _5857.xy, _5746);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17070 = _2218.sample_compare(_2218Smplr, _5857.xy, _5746);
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
                                    _5861 = _17049 + _17070;
                                }
                                _17087 = _17049 / float(_5787);
                                break;
                            } while(false);
                            if (_17087 <= 0.0)
                            {
                                _17182 = _16752;
                                _17181 = _16749;
                                break;
                            }
                            float3 _6172 = fast::normalize(_5525 + _3503);
                            float _6183 = 1.0 - fast::clamp(dot(_6172, _3503), 0.0, 1.0);
                            float _6186 = _6183 * _6183;
                            _17182 = _16752 + ((_5626 * _17029) * _17087);
                            _17181 = _16749 + (((_5626 * _17087) * (_15312.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4238, fast::max(_4240, _4242)), 0.0, 1.0)) - _15312.xyz) * ((_6186 * _6186) * _6183)))) * ((((_16735.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_6172, _16736)), _16735.w)) * _17029));
                            break;
                        } while(false);
                        _17555 = _17182;
                        _17554 = _17181;
                    }
                    else
                    {
                        _17555 = _16752;
                        _17554 = _16749;
                    }
                }
                float3 _16803;
                do
                {
                    float4 _6320 = _1428.sample(_1428Smplr, _3498._m7);
                    float3 _6328 = ((_6320.xyz * 2.0) - float3(1.0)) * _332._m15;
                    float _6246 = length(_6328);
                    if (_6246 == 0.0)
                    {
                        _16803 = _16752;
                        break;
                    }
                    float _6272 = _6246 * ((dot(_3498._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _6328)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6272 == 0.0)
                    {
                        _16803 = _16752;
                        break;
                    }
                    float3 _6288 = (_3498._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                    float3 _6343 = floor(_6288);
                    float3 _6346 = _6288 - _6343;
                    float3 _6354 = (_6346 * _6346) * (float3(3.0) - (_6346 * 2.0));
                    float3 _6428 = fract(_6343 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6437 = _6428 + float3(dot(_6428, _6428.yxz + float3(19.1900005340576171875)));
                    float _6439 = _6437.x;
                    float _6441 = _6437.y;
                    float _6444 = _6437.z;
                    float3 _6471 = fract((_6343 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6480 = _6471 + float3(dot(_6471, _6471.yxz + float3(19.1900005340576171875)));
                    float _6482 = _6480.x;
                    float _6484 = _6480.y;
                    float _6487 = _6480.z;
                    float _6368 = _6354.x;
                    float3 _6514 = fract((_6343 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6523 = _6514 + float3(dot(_6514, _6514.yxz + float3(19.1900005340576171875)));
                    float _6525 = _6523.x;
                    float _6527 = _6523.y;
                    float _6530 = _6523.z;
                    float3 _6557 = fract((_6343 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6566 = _6557 + float3(dot(_6557, _6557.yxz + float3(19.1900005340576171875)));
                    float _6568 = _6566.x;
                    float _6570 = _6566.y;
                    float _6573 = _6566.z;
                    float _6386 = _6354.z;
                    float3 _6600 = fract((_6343 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6609 = _6600 + float3(dot(_6600, _6600.yxz + float3(19.1900005340576171875)));
                    float _6611 = _6609.x;
                    float _6613 = _6609.y;
                    float _6616 = _6609.z;
                    float3 _6643 = fract((_6343 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6652 = _6643 + float3(dot(_6643, _6643.yxz + float3(19.1900005340576171875)));
                    float _6654 = _6652.x;
                    float _6656 = _6652.y;
                    float _6659 = _6652.z;
                    float3 _6686 = fract((_6343 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6695 = _6686 + float3(dot(_6686, _6686.yxz + float3(19.1900005340576171875)));
                    float _6697 = _6695.x;
                    float _6699 = _6695.y;
                    float _6702 = _6695.z;
                    float3 _6729 = fract((_6343 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6738 = _6729 + float3(dot(_6729, _6729.yxz + float3(19.1900005340576171875)));
                    float _6740 = _6738.x;
                    float _6742 = _6738.y;
                    float _6745 = _6738.z;
                    float _6423 = mix(mix(mix(dot(_6346, float3(-1.0) + (fract(float3((_6439 + _6441) * _6444, (_6439 + _6444) * _6441, (_6441 + _6444) * _6439)) * 2.0)), dot(_6346 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6482 + _6484) * _6487, (_6482 + _6487) * _6484, (_6484 + _6487) * _6482)) * 2.0)), _6368), mix(dot(_6346 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6525 + _6527) * _6530, (_6525 + _6530) * _6527, (_6527 + _6530) * _6525)) * 2.0)), dot(_6346 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6568 + _6570) * _6573, (_6568 + _6573) * _6570, (_6570 + _6573) * _6568)) * 2.0)), _6368), _6386), mix(mix(dot(_6346 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6611 + _6613) * _6616, (_6611 + _6616) * _6613, (_6613 + _6616) * _6611)) * 2.0)), dot(_6346 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6654 + _6656) * _6659, (_6654 + _6659) * _6656, (_6656 + _6659) * _6654)) * 2.0)), _6368), mix(dot(_6346 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6697 + _6699) * _6702, (_6697 + _6702) * _6699, (_6699 + _6702) * _6697)) * 2.0)), dot(_6346 - float3(1.0), float3(-1.0) + (fract(float3((_6740 + _6742) * _6745, (_6740 + _6745) * _6742, (_6742 + _6745) * _6740)) * 2.0)), _6368), _6386), _6354.y);
                    _16803 = _16752 + fast::max(float3(0.0), ((_4562 + _16752) * _6272) * fast::clamp(powr(1.019999980926513671875 - abs(_6423), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6791 = (_1035._m7 & 112) != int(0u);
                bool _6795 = (_1035._m7 & 8) != int(0u);
                bool _6798 = _1035._m13 != 0;
                float3 _16805;
                float3 _16806;
                _16806 = _16803;
                _16805 = _16749;
                float3 _17568;
                float3 _17569;
                float _17714;
                float _16944;
                for (int _16804 = 0; _16804 < _332._m27; _16944 = _17714, _16806 = _17569, _16805 = _17568, _16804++)
                {
                    float3 _6818 = fast::normalize(_332._m2 * float4(_332._m29[_16804]._m0.xyz, 0.0)).xyz;
                    float _6822 = dot(_6818, _16736);
                    float _16912;
                    if ((_6791 || _6795) || _6798)
                    {
                        _16912 = abs(_6822);
                    }
                    else
                    {
                        _16912 = fast::max(0.0, _6822);
                    }
                    if (_16912 <= 0.0)
                    {
                        _17714 = _16944;
                        _17569 = _16806;
                        _17568 = _16805;
                        continue;
                    }
                    float _16958;
                    if (_332._m29[_16804]._m5 > 0.0)
                    {
                        float _6938 = mix(1.0, _1622.sample(_1622Smplr, (((_3498._m0.xy + (_332._m41.xy * (_332._m41.z - _3498._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16804]._m5 * fast::clamp(1.0 - ((_3498._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        if (_6938 <= 0.0)
                        {
                            _17714 = _16944;
                            _17569 = _16806;
                            _17568 = _16805;
                            continue;
                        }
                        _16958 = _6938;
                    }
                    else
                    {
                        _16958 = 1.0;
                    }
                    float _16939;
                    do
                    {
                        if (_332._m29[_16804]._m3 == 0)
                        {
                            _16939 = 1.0;
                            break;
                        }
                        float2 _6990 = float2(1.0) / float2(int3(_1737.get_width(), _1737.get_height(), _1737.get_array_size()).xy);
                        bool _16931;
                        float _16940;
                        int _16915 = 0;
                        for (;;)
                        {
                            if (_16915 < _332._m29[_16804]._m3)
                            {
                                int _7073 = _16915 / 4;
                                int _7075 = spvSMod(_16915, 4);
                                float4 _7091 = _332._m29[_16804]._m7[_16915] * float4(_3498._m0 + (_4508 * _332._m29[_16804]._m2[_7073][_7075]), 1.0);
                                float _7094 = _7091.x * 0.5;
                                float _7095 = _7094 + 0.5;
                                float _7098 = _7091.y * 0.5;
                                float _7099 = 0.5 - _7098;
                                float _7101 = _7091.z;
                                float3 _7102 = float3(_7095, _7099, _7101);
                                float _7118 = _6990.x * 2.0;
                                float _7119 = fast::min(fast::min(_7095, _7099), fast::min(0.5 - _7094, _7098 + 0.5)) - _7118;
                                if ((isunordered(_7119, 0.0) || _7119 < 0.0))
                                {
                                    _16915++;
                                    continue;
                                }
                                float _7167 = float(_332._m29[_16804]._m4 + _16915);
                                int _16916;
                                float _16917;
                                _16917 = 0.0;
                                _16916 = -1;
                                float _16938;
                                for (; _16916 <= 1; _16917 = _16938, _16916++)
                                {
                                    _16938 = _16917;
                                    for (int _16936 = -1; _16936 <= 1; )
                                    {
                                        float4 _7194 = float4(_7102.xy + (float2(float(_16916), float(_16936)) * _6990), _7167, _7101);
                                        _16938 += _1737.sample_compare(_1737Smplr, _7194.xy, uint(rint(_7194.z)), _7101);
                                        _16936++;
                                        continue;
                                    }
                                }
                                float _7208 = _16917 * 0.111111111938953399658203125;
                                int _7139 = _16915 + 1;
                                bool _7145 = _332._m29[_16804]._m6 > 0.0;
                                float _16918;
                                if ((_7139 == _332._m29[_16804]._m3) && _7145)
                                {
                                    _16918 = mix(1.0, _7208, fast::clamp(_7119 / _332._m29[_16804]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16918 = _7208;
                                }
                                float _7015 = _7119 * 10.0;
                                bool _7017 = _7015 < 1.0;
                                bool _7024;
                                if (_7017)
                                {
                                    _7024 = _7139 < _332._m29[_16804]._m3;
                                }
                                else
                                {
                                    _7024 = _7017;
                                }
                                float _16928;
                                if (_7024)
                                {
                                    float4 _7233 = _332._m29[_16804]._m7[_7139] * float4(_3498._m0 + (_4508 * _332._m29[_16804]._m2[_7139 / 4][spvSMod(_7139, 4)]), 1.0);
                                    float _7236 = _7233.x * 0.5;
                                    float _7237 = _7236 + 0.5;
                                    float _7240 = _7233.y * 0.5;
                                    float _7241 = 0.5 - _7240;
                                    float _7243 = _7233.z;
                                    float3 _7244 = float3(_7237, _7241, _7243);
                                    float _7261 = fast::min(fast::min(_7237, _7241), fast::min(0.5 - _7236, _7240 + 0.5)) - _7118;
                                    float _16929;
                                    if (_7261 >= 0.0)
                                    {
                                        float _7309 = float(_332._m29[_16804]._m4 + _7139);
                                        int _16923;
                                        float _16924;
                                        _16924 = 0.0;
                                        _16923 = -1;
                                        float _16935;
                                        for (; _16923 <= 1; _16924 = _16935, _16923++)
                                        {
                                            _16935 = _16924;
                                            for (int _16933 = -1; _16933 <= 1; )
                                            {
                                                float4 _7336 = float4(_7244.xy + (float2(float(_16923), float(_16933)) * _6990), _7309, _7243);
                                                _16935 += _1737.sample_compare(_1737Smplr, _7336.xy, uint(rint(_7336.z)), _7243);
                                                _16933++;
                                                continue;
                                            }
                                        }
                                        float _7350 = _16924 * 0.111111111938953399658203125;
                                        float _16925;
                                        if (((_16915 + 2) == _332._m29[_16804]._m3) && _7145)
                                        {
                                            _16925 = mix(1.0, _7350, fast::clamp(_7261 / _332._m29[_16804]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16925 = _7350;
                                        }
                                        _16929 = mix(_16925, _16918, _7015);
                                    }
                                    else
                                    {
                                        float _16930;
                                        if (_7145)
                                        {
                                            _16930 = mix(1.0, _16918, _7015);
                                        }
                                        else
                                        {
                                            _16930 = _16918;
                                        }
                                        _16929 = _16930;
                                    }
                                    _16928 = _16929;
                                }
                                else
                                {
                                    _16928 = _16918;
                                }
                                _16940 = _16928;
                                _16931 = true;
                                break;
                            }
                            else
                            {
                                _16940 = _16944;
                                _16931 = false;
                                break;
                            }
                        }
                        if (_16931)
                        {
                            _16939 = _16940;
                            break;
                        }
                        _16939 = 1.0;
                        break;
                    } while(false);
                    float _6864 = _16958 * _16939;
                    if (_6864 <= 0.0)
                    {
                        _17714 = _16939;
                        _17569 = _16806;
                        _17568 = _16805;
                        continue;
                    }
                    float3 _7370 = (_332._m29[_16804]._m1.xyz * _332._m29[_16804]._m1.w) * _332._m13;
                    float3 _7383 = powr(fast::max(mix(float3(dot(_7370, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7370, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _7398 = fast::normalize(_6818 + _3503);
                    float _7409 = 1.0 - fast::clamp(dot(_7398, _3503), 0.0, 1.0);
                    float _7412 = _7409 * _7409;
                    _17714 = _16939;
                    _17569 = _16806 + ((_7383 * _16912) * _6864);
                    _17568 = _16805 + (((_7383 * _6864) * (_15312.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4238, fast::max(_4240, _4242)), 0.0, 1.0)) - _15312.xyz) * ((_7412 * _7412) * _7409)))) * ((((_16735.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_7398, _16736)), _16735.w)) * _16912));
                }
                _16832 = _16736;
                _16828 = _15312;
                _16813 = _16805;
                _16808 = _16806;
                _16807 = _4562;
            }
            else
            {
                _16832 = _15909;
                _16828 = _15934;
                _16813 = float3(0.0);
                _16808 = float3(0.0);
                _16807 = float3(0.0);
            }
            float3 _16822;
            float3 _16823;
            float3 _16824;
            if (_4119 > 0.0)
            {
                float3 _4157 = float3(_4119);
                bool _7478;
                if (_3518)
                {
                    _7478 = (_1035._m7 & 120) == 0;
                }
                else
                {
                    _7478 = _3518;
                }
                float3 _7481 = fast::normalize(_3498._m1);
                float3 _16810;
                _16810 = float3(0.0);
                float3 _17570;
                for (int _16809 = 0; _16809 < _332._m27; _16810 = _17570, _16809++)
                {
                    float _7494 = dot(_332._m29[_16809]._m0.xyz, _7481);
                    float _16890;
                    if (_7478)
                    {
                        _16890 = fast::max(0.0, _7494);
                    }
                    else
                    {
                        _16890 = abs(_7494);
                    }
                    if (_16890 <= 0.0)
                    {
                        _17570 = _16810;
                        continue;
                    }
                    float _16892;
                    if (_332._m29[_16809]._m5 > 0.0)
                    {
                        _16892 = mix(1.0, _1622.sample(_1622Smplr, (((_3498._m0.xy + (_332._m41.xy * (_332._m41.z - _3498._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16809]._m5 * fast::clamp(1.0 - ((_3498._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16892 = 1.0;
                    }
                    float _16905;
                    if (_16892 > 0.0)
                    {
                        float _16895;
                        do
                        {
                            int _7610 = _332._m29[_16809]._m3 - 1;
                            if (_7610 < 0)
                            {
                                _16895 = 1.0;
                                break;
                            }
                            float4 _7691 = _332._m29[_16809]._m7[_7610] * float4(_3498._m0 + (_7481 * _332._m29[_16809]._m2[_7610 / 4][spvSMod(_7610, 4)]), 1.0);
                            float _7694 = _7691.x * 0.5;
                            float _7695 = _7694 + 0.5;
                            float _7698 = _7691.y * 0.5;
                            float _7699 = 0.5 - _7698;
                            float _7701 = _7691.z;
                            float _7719 = fast::min(fast::min(_7695, _7699), fast::min(0.5 - _7694, _7698 + 0.5)) - ((float2(1.0) / float2(int3(_1737.get_width(), _1737.get_height(), _1737.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7719, 0.0) || _7719 < 0.0))
                            {
                                _16895 = 1.0;
                                break;
                            }
                            float4 _7646 = float4(_7695, _7699, float(_332._m29[_16809]._m4 + _7610), _7701);
                            float _7648 = _1737.sample_compare(_1737Smplr, _7646.xy, uint(rint(_7646.z)), _7701);
                            float _16894;
                            if (_332._m29[_16809]._m6 > 0.0)
                            {
                                _16894 = mix(1.0, _7648, fast::clamp(_7719 / _332._m29[_16809]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16894 = _7648;
                            }
                            _16895 = _16894;
                            break;
                        } while(false);
                        _16905 = _16892 * _16895;
                    }
                    else
                    {
                        _16905 = _16892;
                    }
                    float3 _7741 = (_332._m29[_16809]._m1.xyz * _332._m29[_16809]._m1.w) * _332._m13;
                    _17570 = _16810 + ((powr(fast::max(mix(float3(dot(_7741, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7741, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16890) * _16905);
                }
                _16824 = mix(_16807, _3498._m9, _4157);
                _16823 = mix(_16808, _3498._m10 + _16810, _4157);
                _16822 = _16813 * (1.0 - _4119);
            }
            else
            {
                _16824 = _16807;
                _16823 = _16808;
                _16822 = _16813;
            }
            float _4097 = 1.0 - (in.m_3440 * _332._m16);
            float4 _3654 = out.m_3492;
            float3 _7775 = powr(fast::max((powr(fast::max(_3654.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16824 * _4097) + _16823)) + _16822, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3492.x = _7775.x;
            out.m_3492.y = _7775.y;
            out.m_3492.z = _7775.z;
            if ((_1035._m7 & 65536) != int(0u))
            {
                float3 _16875;
                do
                {
                    float _7804 = 1.0 - _4119;
                    if (_7804 <= 0.0)
                    {
                        _16875 = out.m_3492.xyz;
                        break;
                    }
                    float3 _7815 = float3(_3498._m6, 2.0);
                    float4 _7816 = _1010.sample(_1010Smplr, _7815.xy, uint(rint(_7815.z)));
                    float3x3 _7828 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz));
                    float3 _7835 = _7828 * reflect(-_3503, _16832);
                    float _7915 = _7835.z;
                    float _7941 = fast::max(dot(_7835, _332._m31.xyz), 0.0);
                    float _7945 = 1.0 - abs(_7915);
                    float _16872;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16872 = 0.0;
                            break;
                        }
                        float3 _8000 = fast::normalize(_7835);
                        float _8002 = _8000.z;
                        float _16871;
                        if (_8002 > 0.0)
                        {
                            float3 _8066 = -(_7828 * _332._m2[3].xyz);
                            float _8006 = _8066.z;
                            _16871 = fast::clamp((fast::max(_332._m35 - _8006, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8006, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8002 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16871 = 1.0;
                        }
                        _16872 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _8002))) * mix(_16871, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _16874;
                    _16874 = float3(0.0);
                    for (int _16873 = 0; _16873 < _332._m27; )
                    {
                        float3 _8130 = (_332._m29[_16873]._m1.xyz * _332._m29[_16873]._m1.w) * _332._m13;
                        _16874 += (powr(fast::max(mix(float3(dot(_8130, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8130, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16873]._m0.z, 0.0));
                        _16873++;
                        continue;
                    }
                    float3 _7852 = mix(_16874 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_905.sample(_905Smplr, float3(-_7835.x, _7835.y, _7915), level(fast::clamp(7.0 - log2(_16828.w + 1.0), 0.0, 6.0))).xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_7941 * _7941) * _7941) * _7941) * _7945) * _7945) + (0.5 * powr(_7941, 64.0)))), _332._m6.xyz, float3(fast::max(_16872, _332._m6.w * _332._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7915)));
                    float _7865 = 1.0 - fast::clamp(dot(_16832, _3503), 0.0, 1.0);
                    float _7868 = _7865 * _7865;
                    _16875 = powr(fast::max(powr(fast::max(out.m_3492.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_16828.xyz + ((float3(1.0) - _16828.xyz) * ((_7868 * _7868) * _7865))) * mix(float3(dot(_7852, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7852, float3(0.1500000059604644775390625))) * powr(_7816.w, 4.0)) * _4097) * _7804), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3492.x = _16875.x;
                out.m_3492.y = _16875.y;
                out.m_3492.z = _16875.z;
            }
            float4 _3688 = out.m_3492;
            float _8161 = _332._m6.w * _332._m34;
            float3 _8235 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
            float3 _8236 = -_8235;
            float _8188 = _8236.z;
            float _8192 = fast::min(_8188, _3498._m0.z);
            float _8196 = fast::max(_8188, _3498._m0.z);
            float _8199 = _8196 - _8192;
            float _16881;
            if (_8199 > 1.0)
            {
                _16881 = ((fast::min(_8196, _332._m35) - fast::min(_8192, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_8192, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_8196, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _8199;
            }
            else
            {
                _16881 = exp((-fast::max((0.5 * (_8192 + _8196)) - _332._m35, 0.0)) / _332._m37);
            }
            float3 _3701 = mix(_3688.xyz, _332._m6.xyz, float3(_8161 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3508 * mix(_16881, 1.0, _332._m36))));
            out.m_3492.x = _3701.x;
            out.m_3492.y = _3701.y;
            out.m_3492.z = _3701.z;
            float _16886;
            do
            {
                if (_332._m6.w <= 0.0)
                {
                    _16886 = 0.0;
                    break;
                }
                float _16882;
                do
                {
                    if (_332._m28.y <= 0.0)
                    {
                        _16882 = 0.0;
                        break;
                    }
                    _16882 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_8236, _3498._m0));
                    break;
                } while(false);
                float _16885;
                do
                {
                    if (_332._m7.w <= 0.0)
                    {
                        _16885 = 0.0;
                        break;
                    }
                    float _16884;
                    _16884 = 0.0;
                    for (int _16883 = 0; _16883 < 16; )
                    {
                        float2 _8403 = mix(_8236.xy, _3498._m0.xy, float2((float(_16883) + 0.5) * 0.0625));
                        float2 _8414 = fast::min(_8403 - _332._m8.xy, _332._m8.zw - _8403);
                        _16884 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_8414.x, _8414.y)));
                        _16883++;
                        continue;
                    }
                    _16885 = 1.0 - exp(-(((_16884 * 0.375) * distance(_8236.xy, _3498._m0.xy)) / _332._m7.w));
                    break;
                } while(false);
                _16886 = _332._m6.w * fast::max(_16882, _16885);
                break;
            } while(false);
            if (_16886 > 0.0)
            {
                float4 _3717 = out.m_3492;
                float3 _8454 = fast::normalize(_3498._m0 + _8235);
                float4 _8488 = _905.sample(_905Smplr, float3(-_8454.x, _8454.yz));
                float _8511 = fast::max(dot(_8454, _332._m31.xyz), 0.0);
                float _8515 = 1.0 - abs(_8454.z);
                float _16888;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _16888 = 0.0;
                        break;
                    }
                    float3 _8570 = fast::normalize(_8454);
                    float _8572 = _8570.z;
                    float _16887;
                    if (_8572 > 0.0)
                    {
                        _16887 = fast::clamp((fast::max(_332._m35 - _8188, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8188, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8572 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16887 = 1.0;
                    }
                    _16888 = (_8161 * (1.0 - smoothstep(0.0, _332._m7.z, _8572))) * mix(_16887, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _3725 = mix(_3717.xyz, mix((_8488.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8511 * _8511) * _8511) * _8511) * _8515) * _8515) + (0.5 * powr(_8511, 64.0)))), _332._m6.xyz, float3(fast::max(_16888, _332._m6.w * _332._m30.w))), float3(_16886));
                out.m_3492.x = _3725.x;
                out.m_3492.y = _3725.y;
                out.m_3492.z = _3725.z;
            }
        }
        else
        {
            float4 _15882;
            if ((_1035._m13 & 33554432) == 33554432)
            {
                float3 _8702 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _8703 = -_8702;
                float3 _8658 = fast::normalize(_3498._m0 + _8702);
                float3 _8663 = faceforward(fast::normalize(_3498._m1), _8658, _3498._m1);
                float _8668 = fast::clamp(1.0 + dot(_8663, _8658), 0.0, 1.0);
                float3 _8671 = reflect(_8658, _8663);
                float4 _8719 = _905.sample(_905Smplr, float3(-_8671.x, _8671.yz));
                float _8742 = fast::max(dot(_8671, _332._m31.xyz), 0.0);
                float _8746 = 1.0 - abs(_8671.z);
                float _15881;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _15881 = 0.0;
                        break;
                    }
                    float3 _8801 = fast::normalize(_8671);
                    float _8803 = _8801.z;
                    float _15880;
                    if (_8803 > 0.0)
                    {
                        float _8807 = _8703.z;
                        _15880 = fast::clamp((fast::max(_332._m35 - _8807, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8807, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8803 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15880 = 1.0;
                    }
                    _15881 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _8803))) * mix(_15880, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _8730 = mix((_8719.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8742 * _8742) * _8742) * _8742) * _8746) * _8746) + (0.5 * powr(_8742, 64.0)))), _332._m6.xyz, float3(fast::max(_15881, _332._m6.w * _332._m30.w)));
                _15882 = float4(_8730, mix(0.07999999821186065673828125, 1.0, (((_8668 * _8668) * _8668) * _8668) * _8668)) * _3498._m8;
            }
            else
            {
                float4 _15879;
                do
                {
                    if ((_1035._m13 & 2048) == 2048)
                    {
                        _15879 = mix(_1141.sample(_1141Smplr, _3498._m6), _1145.sample(_1145Smplr, _3498._m6), float4(_1035._m20));
                        break;
                    }
                    _15879 = _1141.sample(_1141Smplr, _3498._m6);
                    break;
                } while(false);
                _15882 = _15879 * _3498._m8;
            }
            float4 _15885;
            if (_332._m26 == 2)
            {
                float3 _15883;
                do
                {
                    int3 _8965 = clamp(int3(floor(((_3498._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _8992 = (((((_8965.z * int(_332._m5._m3.y)) + _8965.y) * int(_332._m5._m3.x)) + _8965.x) * 2) + 1;
                    if (_1354._m0[_8992] < 3)
                    {
                        _15883 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1354._m0[_8992] < 6)
                        {
                            _15883 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1354._m0[_8992] < 9)
                            {
                                _15883 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15883 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8914 = _15883 * (0.5 + dot(_15882.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15584 = _15882;
                _15584.x = _8914.x;
                _15584.y = _8914.y;
                _15584.z = _8914.z;
                _15885 = _15584;
            }
            else
            {
                _15885 = _15882;
            }
            out.m_3492 = _15885;
            if ((_1035._m13 & 65536) == 65536)
            {
                float _9029 = fast::clamp((_3508 - _332._m17) * 0.0078125, 0.0, 1.0);
                float3 _16077;
                float3 _16078;
                float3 _16083;
                if (_9029 < 1.0)
                {
                    float4 _16005;
                    float3 _16006;
                    if ((_1035._m13 & 131072) == 131072)
                    {
                        _16006 = fast::normalize(_3498._m3);
                        _16005 = float4(_15885.xyz, powr(1.0 + _1035._m10, 4.0));
                    }
                    else
                    {
                        float3 _9161 = float3(_3498._m6, 1.0);
                        float3 _9172 = float3(_1035._m9, _1035._m9, 1.0);
                        float3 _9195 = float3(_3498._m6, 2.0);
                        float4 _9196 = _1010.sample(_1010Smplr, _9195.xy, uint(rint(_9195.z)));
                        float2 _9217;
                        _9217.x = _1010.calculate_clamped_lod(_1010Smplr, _3498._m6);
                        _9217.y = _1010.calculate_unclamped_lod(_1010Smplr, _3498._m6);
                        float _9239 = powr(1.0 + (_1035._m10 * _9196.w), 4.0);
                        _16006 = fast::normalize(float3x3(_3498._m4, _3498._m5, _3498._m3) * (((_1010.sample(_1010Smplr, _9161.xy, uint(rint(_9161.z))).xyz * 2.0) - float3(1.0)) * _9172));
                        _16005 = float4(_9196.xyz, _9239 * fast::min(1.0 / (1.0 + (_9239 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _9161.xy, uint(rint(_9161.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9172), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9239 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _9161.xy, uint(rint(_9161.z)), level(fast::max(1.0, _9217.x))).xyz * 2.0) - float3(1.0)) * _9172), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9295 = powr(fast::max(_16005.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9148 = _9295.x;
                    float4 _15591;
                    _15591.x = _9148;
                    float _9150 = _9295.y;
                    _15591.y = _9150;
                    float _9152 = _9295.z;
                    _15591.z = _9152;
                    float _9303 = fract(sin(dot(_3498._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9041 = sin(_9303);
                    float _9043 = cos(_9303);
                    float3 _9418 = fast::normalize(_3498._m1);
                    float _9439 = 0.5 * _9418.z;
                    float4 _9477 = _1443.sample(_1443Smplr, _3498._m7);
                    float4 _9484 = _1443.sample(_1443Smplr, _3498._m7);
                    float _9449 = fast::max(0.25, _9477.y) * (1.0 - (_9484.x * _332._m16));
                    float3 _16008;
                    _16008 = float3(0.0);
                    for (int _16007 = 0; _16007 < _332._m27; )
                    {
                        float3 _9537 = (_332._m29[_16007]._m1.xyz * _332._m29[_16007]._m1.w) * _332._m13;
                        _16008 += (powr(fast::max(mix(float3(dot(_9537, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9537, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16007]._m0.z, 0.0));
                        _16007++;
                        continue;
                    }
                    float3 _9472 = (powr(fast::max((powr(float3(2.0) + _905.sample(_905Smplr, _9418, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _9449, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9439)) + (((_16008 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9449), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9439));
                    float3 _16020;
                    float3 _16023;
                    if (_332._m23 == 0)
                    {
                        int3 _9578 = clamp(int3(floor(((_3498._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                        int _9599 = ((((_9578.z * int(_332._m5._m3.y)) + _9578.y) * int(_332._m5._m3.x)) + _9578.x) * 2;
                        int _9605 = _9599 + 1;
                        float3 _16021;
                        float3 _16024;
                        _16024 = float3(0.0);
                        _16021 = float3(0.0);
                        float3 _16642;
                        float3 _16643;
                        for (int _16009 = 0; _16009 < _1354._m0[_9605]; _16024 = _16643, _16021 = _16642, _16009++)
                        {
                            int _9348 = _1354._m0[_9599] + _16009;
                            do
                            {
                                float3 _9643 = _2866._m1[_1371._m0[_9348]]._m0.xyz - _3498._m0;
                                float _9652 = fast::clamp(1.0 - (length(_9643) / _2866._m1[_1371._m0[_9348]]._m0.w), 0.0, 1.0);
                                if (_9652 <= 0.0)
                                {
                                    _16643 = _16024;
                                    _16642 = _16021;
                                    break;
                                }
                                float3 _9666 = fast::normalize(_332._m2 * float4(_9643, 0.0)).xyz;
                                float _9681 = dot(_9666, _16006);
                                float _16490;
                                if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                                {
                                    _16490 = abs(_9681);
                                }
                                else
                                {
                                    _16490 = fast::max(0.0, _9681);
                                }
                                if ((_9652 * _16490) <= 0.0)
                                {
                                    _16643 = _16024;
                                    _16642 = _16021;
                                    break;
                                }
                                float3 _9754 = (_2866._m1[_1371._m0[_9348]]._m1.xyz * _2866._m1[_1371._m0[_9348]]._m1.w) * _332._m13;
                                float3 _9767 = powr(fast::max(mix(float3(dot(_9754, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9754, float3(_332._m14)) * _9652, float3(0.0)), float3(2.2000000476837158203125));
                                float _16548;
                                do
                                {
                                    if (_2866._m1[_1371._m0[_9348]]._m2.x < 0.0)
                                    {
                                        _16548 = 1.0;
                                        break;
                                    }
                                    float2 _9830 = float2(int2(_2167.get_width(), _2167.get_height()));
                                    float2 _9837 = _2866._m1[_1371._m0[_9348]]._m2 / _9830;
                                    float3 _9847 = _3498._m0 - _2866._m1[_1371._m0[_9348]]._m0.xyz;
                                    float _9859 = ((_2866._m1[_1371._m0[_9348]]._m0.w * 3.0) * (length(_9847) / _2866._m1[_1371._m0[_9348]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9881 = (_3498._m0 + ((_3498._m1 * _9859) * (1.0 - fast::max(dot(_3498._m1, fast::normalize(-_9847)), 0.0)))) - _2866._m1[_1371._m0[_9348]]._m0.xyz;
                                    float _9887 = length(_9881) / _2866._m1[_1371._m0[_9348]]._m0.w;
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
                                    int _16493;
                                    if (_10031)
                                    {
                                        _16493 = (_9881.x > 0.0) ? 0 : 1;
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
                                        int _16495;
                                        if (_10065)
                                        {
                                            _16495 = (_9881.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16495 = (_9881.z > 0.0) ? 4 : 5;
                                        }
                                        _16493 = _16495;
                                    }
                                    float3 _16498;
                                    float3 _16503;
                                    if (_16493 == 0)
                                    {
                                        _16503 = float3(0.0, -1.0, 0.0);
                                        _16498 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16499;
                                        float3 _16504;
                                        if (_16493 == 1)
                                        {
                                            _16504 = float3(0.0, -1.0, 0.0);
                                            _16499 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16500;
                                            float3 _16505;
                                            if (_16493 == 2)
                                            {
                                                _16505 = float3(0.0, 0.0, 1.0);
                                                _16500 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10129 = _16493 == 3;
                                                float3 _16501;
                                                if (_10129)
                                                {
                                                    _16501 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16501 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16493 == 4));
                                                }
                                                _16505 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10129));
                                                _16500 = _16501;
                                            }
                                            _16504 = _16505;
                                            _16499 = _16500;
                                        }
                                        _16503 = _16504;
                                        _16498 = _16499;
                                    }
                                    float2 _9899 = float2(0.5) / _9830;
                                    float2 _9902 = _9837 + _9899;
                                    float2 _9908 = (_9837 + float2(0.03125)) - _9899;
                                    float _9915 = _9652 * fast::clamp(1.0 - (_3508 * 0.00048828125), 0.0, 1.0);
                                    int _16508;
                                    if (_9915 > 0.300000011920928955078125)
                                    {
                                        _16508 = 1;
                                    }
                                    else
                                    {
                                        _16508 = (_9915 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9928 = max(1, (_332._m18 / _16508));
                                    float _16510;
                                    _16510 = 0.0;
                                    float _10002;
                                    for (int _16509 = 0; _16509 < _9928; _16510 = _10002, _16509++)
                                    {
                                        float3 _9974 = _9881 + (((_16498 * ((_9043 * _2434[_16509].x) - (_9041 * _2434[_16509].y))) - (_16503 * ((_9041 * _2434[_16509].x) + (_9043 * _2434[_16509].y)))) * _9859);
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
                                        float _16511;
                                        float _16516;
                                        float _16521;
                                        int _16526;
                                        if (_10159)
                                        {
                                            bool _10165 = _9974.x > 0.0;
                                            float _16512;
                                            if (_10165)
                                            {
                                                _16512 = -_9974.z;
                                            }
                                            else
                                            {
                                                _16512 = _9974.z;
                                            }
                                            _16526 = _10165 ? 0 : 1;
                                            _16521 = _10148;
                                            _16516 = -_9974.y;
                                            _16511 = _16512;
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
                                            float _16513;
                                            float _16518;
                                            float _16523;
                                            int _16528;
                                            if (_10193)
                                            {
                                                bool _10199 = _9974.y > 0.0;
                                                float _16519;
                                                if (_10199)
                                                {
                                                    _16519 = _9974.z;
                                                }
                                                else
                                                {
                                                    _16519 = -_9974.z;
                                                }
                                                _16528 = _10199 ? 2 : 3;
                                                _16523 = _10150;
                                                _16518 = _16519;
                                                _16513 = _9974.x;
                                            }
                                            else
                                            {
                                                bool _10217 = _9974.z > 0.0;
                                                float _16515;
                                                if (_10217)
                                                {
                                                    _16515 = _9974.x;
                                                }
                                                else
                                                {
                                                    _16515 = -_9974.x;
                                                }
                                                _16528 = _10217 ? 4 : 5;
                                                _16523 = _10146.z;
                                                _16518 = -_9974.y;
                                                _16513 = _16515;
                                            }
                                            _16526 = _16528;
                                            _16521 = _16523;
                                            _16516 = _16518;
                                            _16511 = _16513;
                                        }
                                        float2 _10242 = (float2(_16511, _16516) / float2(2.0 * _16521)) + float2(0.5);
                                        _10242.y = 1.0 - _10242.y;
                                        float3 _9998 = float3(fast::clamp(_9837 + (_10242 * float2(0.03125)), _9902, _9908), _9887);
                                        float _16531;
                                        do
                                        {
                                            if (_16526 == 0)
                                            {
                                                _16531 = _2167.sample_compare(_2167Smplr, _9998.xy, _9887);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16526 == 1)
                                                {
                                                    _16531 = _2178.sample_compare(_2178Smplr, _9998.xy, _9887);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16526 == 2)
                                                    {
                                                        _16531 = _2189.sample_compare(_2189Smplr, _9998.xy, _9887);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16526 == 3)
                                                        {
                                                            _16531 = _2200.sample_compare(_2200Smplr, _9998.xy, _9887);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16526 == 4)
                                                            {
                                                                _16531 = _2211.sample_compare(_2211Smplr, _9998.xy, _9887);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16531 = _2218.sample_compare(_2218Smplr, _9998.xy, _9887);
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
                                        _10002 = _16510 + _16531;
                                    }
                                    _16548 = _16510 / float(_9928);
                                    break;
                                } while(false);
                                if (_16548 <= 0.0)
                                {
                                    _16643 = _16024;
                                    _16642 = _16021;
                                    break;
                                }
                                float3 _10313 = fast::normalize(_9666 + _3503);
                                float _10324 = 1.0 - fast::clamp(dot(_10313, _3503), 0.0, 1.0);
                                float _10327 = _10324 * _10324;
                                _16643 = _16024 + ((_9767 * _16490) * _16548);
                                _16642 = _16021 + (((_9767 * _16548) * (_15591.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9148, fast::max(_9150, _9152)), 0.0, 1.0)) - _15591.xyz) * ((_10327 * _10327) * _10324)))) * ((((_16005.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_10313, _16006)), _16005.w)) * _16490));
                                break;
                            } while(false);
                        }
                        _16023 = _16024;
                        _16020 = _16021;
                    }
                    else
                    {
                        _16023 = float3(0.0);
                        _16020 = float3(0.0);
                    }
                    float3 _16019;
                    float3 _16022;
                    _16022 = _16023;
                    _16019 = _16020;
                    spvUnsafeArray<uint4, 4> _9316;
                    float3 _17390;
                    float3 _17391;
                    for (int _16010 = 0; _16010 < _2896._m0; _16022 = _17391, _16019 = _17390, _16010++)
                    {
                        _9316[0] = _2903._m0[0u];
                        _9316[1] = _2903._m0[1u];
                        _9316[2] = _2903._m0[2u];
                        _9316[3] = _2903._m0[3u];
                        if ((_9316[_16010 >> 7][(_16010 >> 5) & 3] & (1u << uint(_16010 & 31))) != 0u)
                        {
                            float3 _16462;
                            float3 _16463;
                            do
                            {
                                float3 _10412 = _2896._m1[_16010]._m0.xyz - _3498._m0;
                                float _10421 = fast::clamp(1.0 - (length(_10412) / _2896._m1[_16010]._m0.w), 0.0, 1.0);
                                if (_10421 <= 0.0)
                                {
                                    _16463 = _16022;
                                    _16462 = _16019;
                                    break;
                                }
                                float3 _10435 = fast::normalize(_332._m2 * float4(_10412, 0.0)).xyz;
                                float _10450 = dot(_10435, _16006);
                                float _16310;
                                if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                                {
                                    _16310 = abs(_10450);
                                }
                                else
                                {
                                    _16310 = fast::max(0.0, _10450);
                                }
                                if ((_10421 * _16310) <= 0.0)
                                {
                                    _16463 = _16022;
                                    _16462 = _16019;
                                    break;
                                }
                                float3 _10523 = (_2896._m1[_16010]._m1.xyz * _2896._m1[_16010]._m1.w) * _332._m13;
                                float3 _10536 = powr(fast::max(mix(float3(dot(_10523, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10523, float3(_332._m14)) * _10421, float3(0.0)), float3(2.2000000476837158203125));
                                float _16368;
                                do
                                {
                                    if (_2896._m1[_16010]._m2.x < 0.0)
                                    {
                                        _16368 = 1.0;
                                        break;
                                    }
                                    float2 _10599 = float2(int2(_2167.get_width(), _2167.get_height()));
                                    float2 _10606 = _2896._m1[_16010]._m2 / _10599;
                                    float3 _10616 = _3498._m0 - _2896._m1[_16010]._m0.xyz;
                                    float _10628 = ((_2896._m1[_16010]._m0.w * 3.0) * (length(_10616) / _2896._m1[_16010]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10650 = (_3498._m0 + ((_3498._m1 * _10628) * (1.0 - fast::max(dot(_3498._m1, fast::normalize(-_10616)), 0.0)))) - _2896._m1[_16010]._m0.xyz;
                                    float _10656 = length(_10650) / _2896._m1[_16010]._m0.w;
                                    float3 _10787 = abs(_10650);
                                    float _10789 = _10787.x;
                                    float _10791 = _10787.y;
                                    bool _10792 = _10789 >= _10791;
                                    bool _10800;
                                    if (_10792)
                                    {
                                        _10800 = _10789 >= _10787.z;
                                    }
                                    else
                                    {
                                        _10800 = _10792;
                                    }
                                    int _16313;
                                    if (_10800)
                                    {
                                        _16313 = (_10650.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10826 = _10791 >= _10789;
                                        bool _10834;
                                        if (_10826)
                                        {
                                            _10834 = _10791 >= _10787.z;
                                        }
                                        else
                                        {
                                            _10834 = _10826;
                                        }
                                        int _16315;
                                        if (_10834)
                                        {
                                            _16315 = (_10650.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16315 = (_10650.z > 0.0) ? 4 : 5;
                                        }
                                        _16313 = _16315;
                                    }
                                    float3 _16318;
                                    float3 _16323;
                                    if (_16313 == 0)
                                    {
                                        _16323 = float3(0.0, -1.0, 0.0);
                                        _16318 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16319;
                                        float3 _16324;
                                        if (_16313 == 1)
                                        {
                                            _16324 = float3(0.0, -1.0, 0.0);
                                            _16319 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16320;
                                            float3 _16325;
                                            if (_16313 == 2)
                                            {
                                                _16325 = float3(0.0, 0.0, 1.0);
                                                _16320 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10898 = _16313 == 3;
                                                float3 _16321;
                                                if (_10898)
                                                {
                                                    _16321 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16321 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16313 == 4));
                                                }
                                                _16325 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10898));
                                                _16320 = _16321;
                                            }
                                            _16324 = _16325;
                                            _16319 = _16320;
                                        }
                                        _16323 = _16324;
                                        _16318 = _16319;
                                    }
                                    float2 _10668 = float2(0.5) / _10599;
                                    float2 _10671 = _10606 + _10668;
                                    float2 _10677 = (_10606 + float2(0.03125)) - _10668;
                                    float _10684 = _10421 * fast::clamp(1.0 - (_3508 * 0.00048828125), 0.0, 1.0);
                                    int _16328;
                                    if (_10684 > 0.300000011920928955078125)
                                    {
                                        _16328 = 1;
                                    }
                                    else
                                    {
                                        _16328 = (_10684 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10697 = max(1, (_332._m18 / _16328));
                                    float _16330;
                                    _16330 = 0.0;
                                    float _10771;
                                    for (int _16329 = 0; _16329 < _10697; _16330 = _10771, _16329++)
                                    {
                                        float3 _10743 = _10650 + (((_16318 * ((_9043 * _2434[_16329].x) - (_9041 * _2434[_16329].y))) - (_16323 * ((_9041 * _2434[_16329].x) + (_9043 * _2434[_16329].y)))) * _10628);
                                        float3 _10915 = abs(_10743);
                                        float _10917 = _10915.x;
                                        float _10919 = _10915.y;
                                        bool _10920 = _10917 >= _10919;
                                        bool _10928;
                                        if (_10920)
                                        {
                                            _10928 = _10917 >= _10915.z;
                                        }
                                        else
                                        {
                                            _10928 = _10920;
                                        }
                                        float _16331;
                                        float _16336;
                                        float _16341;
                                        int _16346;
                                        if (_10928)
                                        {
                                            bool _10934 = _10743.x > 0.0;
                                            float _16332;
                                            if (_10934)
                                            {
                                                _16332 = -_10743.z;
                                            }
                                            else
                                            {
                                                _16332 = _10743.z;
                                            }
                                            _16346 = _10934 ? 0 : 1;
                                            _16341 = _10917;
                                            _16336 = -_10743.y;
                                            _16331 = _16332;
                                        }
                                        else
                                        {
                                            bool _10954 = _10919 >= _10917;
                                            bool _10962;
                                            if (_10954)
                                            {
                                                _10962 = _10919 >= _10915.z;
                                            }
                                            else
                                            {
                                                _10962 = _10954;
                                            }
                                            float _16333;
                                            float _16338;
                                            float _16343;
                                            int _16348;
                                            if (_10962)
                                            {
                                                bool _10968 = _10743.y > 0.0;
                                                float _16339;
                                                if (_10968)
                                                {
                                                    _16339 = _10743.z;
                                                }
                                                else
                                                {
                                                    _16339 = -_10743.z;
                                                }
                                                _16348 = _10968 ? 2 : 3;
                                                _16343 = _10919;
                                                _16338 = _16339;
                                                _16333 = _10743.x;
                                            }
                                            else
                                            {
                                                bool _10986 = _10743.z > 0.0;
                                                float _16335;
                                                if (_10986)
                                                {
                                                    _16335 = _10743.x;
                                                }
                                                else
                                                {
                                                    _16335 = -_10743.x;
                                                }
                                                _16348 = _10986 ? 4 : 5;
                                                _16343 = _10915.z;
                                                _16338 = -_10743.y;
                                                _16333 = _16335;
                                            }
                                            _16346 = _16348;
                                            _16341 = _16343;
                                            _16336 = _16338;
                                            _16331 = _16333;
                                        }
                                        float2 _11011 = (float2(_16331, _16336) / float2(2.0 * _16341)) + float2(0.5);
                                        _11011.y = 1.0 - _11011.y;
                                        float3 _10767 = float3(fast::clamp(_10606 + (_11011 * float2(0.03125)), _10671, _10677), _10656);
                                        float _16351;
                                        do
                                        {
                                            if (_16346 == 0)
                                            {
                                                _16351 = _2167.sample_compare(_2167Smplr, _10767.xy, _10656);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16346 == 1)
                                                {
                                                    _16351 = _2178.sample_compare(_2178Smplr, _10767.xy, _10656);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16346 == 2)
                                                    {
                                                        _16351 = _2189.sample_compare(_2189Smplr, _10767.xy, _10656);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16346 == 3)
                                                        {
                                                            _16351 = _2200.sample_compare(_2200Smplr, _10767.xy, _10656);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16346 == 4)
                                                            {
                                                                _16351 = _2211.sample_compare(_2211Smplr, _10767.xy, _10656);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16351 = _2218.sample_compare(_2218Smplr, _10767.xy, _10656);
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
                                        _10771 = _16330 + _16351;
                                    }
                                    _16368 = _16330 / float(_10697);
                                    break;
                                } while(false);
                                if (_16368 <= 0.0)
                                {
                                    _16463 = _16022;
                                    _16462 = _16019;
                                    break;
                                }
                                float3 _11082 = fast::normalize(_10435 + _3503);
                                float _11093 = 1.0 - fast::clamp(dot(_11082, _3503), 0.0, 1.0);
                                float _11096 = _11093 * _11093;
                                _16463 = _16022 + ((_10536 * _16310) * _16368);
                                _16462 = _16019 + (((_10536 * _16368) * (_15591.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9148, fast::max(_9150, _9152)), 0.0, 1.0)) - _15591.xyz) * ((_11096 * _11096) * _11093)))) * ((((_16005.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_11082, _16006)), _16005.w)) * _16310));
                                break;
                            } while(false);
                            _17391 = _16463;
                            _17390 = _16462;
                        }
                        else
                        {
                            _17391 = _16022;
                            _17390 = _16019;
                        }
                    }
                    float3 _16073;
                    do
                    {
                        float4 _11230 = _1428.sample(_1428Smplr, _3498._m7);
                        float3 _11238 = ((_11230.xyz * 2.0) - float3(1.0)) * _332._m15;
                        float _11156 = length(_11238);
                        if (_11156 == 0.0)
                        {
                            _16073 = _16022;
                            break;
                        }
                        float _11182 = _11156 * ((dot(_3498._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _11238)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11182 == 0.0)
                        {
                            _16073 = _16022;
                            break;
                        }
                        float3 _11198 = (_3498._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                        float3 _11253 = floor(_11198);
                        float3 _11256 = _11198 - _11253;
                        float3 _11264 = (_11256 * _11256) * (float3(3.0) - (_11256 * 2.0));
                        float3 _11338 = fract(_11253 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11347 = _11338 + float3(dot(_11338, _11338.yxz + float3(19.1900005340576171875)));
                        float _11349 = _11347.x;
                        float _11351 = _11347.y;
                        float _11354 = _11347.z;
                        float3 _11381 = fract((_11253 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11390 = _11381 + float3(dot(_11381, _11381.yxz + float3(19.1900005340576171875)));
                        float _11392 = _11390.x;
                        float _11394 = _11390.y;
                        float _11397 = _11390.z;
                        float _11278 = _11264.x;
                        float3 _11424 = fract((_11253 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11433 = _11424 + float3(dot(_11424, _11424.yxz + float3(19.1900005340576171875)));
                        float _11435 = _11433.x;
                        float _11437 = _11433.y;
                        float _11440 = _11433.z;
                        float3 _11467 = fract((_11253 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11476 = _11467 + float3(dot(_11467, _11467.yxz + float3(19.1900005340576171875)));
                        float _11478 = _11476.x;
                        float _11480 = _11476.y;
                        float _11483 = _11476.z;
                        float _11296 = _11264.z;
                        float3 _11510 = fract((_11253 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11519 = _11510 + float3(dot(_11510, _11510.yxz + float3(19.1900005340576171875)));
                        float _11521 = _11519.x;
                        float _11523 = _11519.y;
                        float _11526 = _11519.z;
                        float3 _11553 = fract((_11253 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11562 = _11553 + float3(dot(_11553, _11553.yxz + float3(19.1900005340576171875)));
                        float _11564 = _11562.x;
                        float _11566 = _11562.y;
                        float _11569 = _11562.z;
                        float3 _11596 = fract((_11253 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11605 = _11596 + float3(dot(_11596, _11596.yxz + float3(19.1900005340576171875)));
                        float _11607 = _11605.x;
                        float _11609 = _11605.y;
                        float _11612 = _11605.z;
                        float3 _11639 = fract((_11253 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11648 = _11639 + float3(dot(_11639, _11639.yxz + float3(19.1900005340576171875)));
                        float _11650 = _11648.x;
                        float _11652 = _11648.y;
                        float _11655 = _11648.z;
                        float _11333 = mix(mix(mix(dot(_11256, float3(-1.0) + (fract(float3((_11349 + _11351) * _11354, (_11349 + _11354) * _11351, (_11351 + _11354) * _11349)) * 2.0)), dot(_11256 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11392 + _11394) * _11397, (_11392 + _11397) * _11394, (_11394 + _11397) * _11392)) * 2.0)), _11278), mix(dot(_11256 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11435 + _11437) * _11440, (_11435 + _11440) * _11437, (_11437 + _11440) * _11435)) * 2.0)), dot(_11256 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11478 + _11480) * _11483, (_11478 + _11483) * _11480, (_11480 + _11483) * _11478)) * 2.0)), _11278), _11296), mix(mix(dot(_11256 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11521 + _11523) * _11526, (_11521 + _11526) * _11523, (_11523 + _11526) * _11521)) * 2.0)), dot(_11256 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11564 + _11566) * _11569, (_11564 + _11569) * _11566, (_11566 + _11569) * _11564)) * 2.0)), _11278), mix(dot(_11256 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11607 + _11609) * _11612, (_11607 + _11612) * _11609, (_11609 + _11612) * _11607)) * 2.0)), dot(_11256 - float3(1.0), float3(-1.0) + (fract(float3((_11650 + _11652) * _11655, (_11650 + _11655) * _11652, (_11652 + _11655) * _11650)) * 2.0)), _11278), _11296), _11264.y);
                        _16073 = _16022 + fast::max(float3(0.0), ((_9472 + _16022) * _11182) * fast::clamp(powr(1.019999980926513671875 - abs(_11333), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11701 = (_1035._m7 & 112) != int(0u);
                    bool _11705 = (_1035._m7 & 8) != int(0u);
                    bool _11708 = _1035._m13 != 0;
                    float3 _16075;
                    float3 _16076;
                    _16076 = _16073;
                    _16075 = _16019;
                    float3 _17404;
                    float3 _17405;
                    float _17550;
                    float _16223;
                    for (int _16074 = 0; _16074 < _332._m27; _16223 = _17550, _16076 = _17405, _16075 = _17404, _16074++)
                    {
                        float3 _11728 = fast::normalize(_332._m2 * float4(_332._m29[_16074]._m0.xyz, 0.0)).xyz;
                        float _11732 = dot(_11728, _16006);
                        float _16191;
                        if ((_11701 || _11705) || _11708)
                        {
                            _16191 = abs(_11732);
                        }
                        else
                        {
                            _16191 = fast::max(0.0, _11732);
                        }
                        if (_16191 <= 0.0)
                        {
                            _17550 = _16223;
                            _17405 = _16076;
                            _17404 = _16075;
                            continue;
                        }
                        float _16239;
                        if (_332._m29[_16074]._m5 > 0.0)
                        {
                            float _11848 = mix(1.0, _1622.sample(_1622Smplr, (((_3498._m0.xy + (_332._m41.xy * (_332._m41.z - _3498._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16074]._m5 * fast::clamp(1.0 - ((_3498._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                            if (_11848 <= 0.0)
                            {
                                _17550 = _16223;
                                _17405 = _16076;
                                _17404 = _16075;
                                continue;
                            }
                            _16239 = _11848;
                        }
                        else
                        {
                            _16239 = 1.0;
                        }
                        float _16218;
                        do
                        {
                            if (_332._m29[_16074]._m3 == 0)
                            {
                                _16218 = 1.0;
                                break;
                            }
                            float2 _11900 = float2(1.0) / float2(int3(_1737.get_width(), _1737.get_height(), _1737.get_array_size()).xy);
                            bool _16210;
                            float _16219;
                            int _16194 = 0;
                            for (;;)
                            {
                                if (_16194 < _332._m29[_16074]._m3)
                                {
                                    int _11983 = _16194 / 4;
                                    int _11985 = spvSMod(_16194, 4);
                                    float4 _12001 = _332._m29[_16074]._m7[_16194] * float4(_3498._m0 + (_9418 * _332._m29[_16074]._m2[_11983][_11985]), 1.0);
                                    float _12004 = _12001.x * 0.5;
                                    float _12005 = _12004 + 0.5;
                                    float _12008 = _12001.y * 0.5;
                                    float _12009 = 0.5 - _12008;
                                    float _12011 = _12001.z;
                                    float3 _12012 = float3(_12005, _12009, _12011);
                                    float _12028 = _11900.x * 2.0;
                                    float _12029 = fast::min(fast::min(_12005, _12009), fast::min(0.5 - _12004, _12008 + 0.5)) - _12028;
                                    if ((isunordered(_12029, 0.0) || _12029 < 0.0))
                                    {
                                        _16194++;
                                        continue;
                                    }
                                    float _12077 = float(_332._m29[_16074]._m4 + _16194);
                                    int _16195;
                                    float _16196;
                                    _16196 = 0.0;
                                    _16195 = -1;
                                    float _16217;
                                    for (; _16195 <= 1; _16196 = _16217, _16195++)
                                    {
                                        _16217 = _16196;
                                        for (int _16215 = -1; _16215 <= 1; )
                                        {
                                            float4 _12104 = float4(_12012.xy + (float2(float(_16195), float(_16215)) * _11900), _12077, _12011);
                                            _16217 += _1737.sample_compare(_1737Smplr, _12104.xy, uint(rint(_12104.z)), _12011);
                                            _16215++;
                                            continue;
                                        }
                                    }
                                    float _12118 = _16196 * 0.111111111938953399658203125;
                                    int _12049 = _16194 + 1;
                                    bool _12055 = _332._m29[_16074]._m6 > 0.0;
                                    float _16197;
                                    if ((_12049 == _332._m29[_16074]._m3) && _12055)
                                    {
                                        _16197 = mix(1.0, _12118, fast::clamp(_12029 / _332._m29[_16074]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16197 = _12118;
                                    }
                                    float _11925 = _12029 * 10.0;
                                    bool _11927 = _11925 < 1.0;
                                    bool _11934;
                                    if (_11927)
                                    {
                                        _11934 = _12049 < _332._m29[_16074]._m3;
                                    }
                                    else
                                    {
                                        _11934 = _11927;
                                    }
                                    float _16207;
                                    if (_11934)
                                    {
                                        float4 _12143 = _332._m29[_16074]._m7[_12049] * float4(_3498._m0 + (_9418 * _332._m29[_16074]._m2[_12049 / 4][spvSMod(_12049, 4)]), 1.0);
                                        float _12146 = _12143.x * 0.5;
                                        float _12147 = _12146 + 0.5;
                                        float _12150 = _12143.y * 0.5;
                                        float _12151 = 0.5 - _12150;
                                        float _12153 = _12143.z;
                                        float3 _12154 = float3(_12147, _12151, _12153);
                                        float _12171 = fast::min(fast::min(_12147, _12151), fast::min(0.5 - _12146, _12150 + 0.5)) - _12028;
                                        float _16208;
                                        if (_12171 >= 0.0)
                                        {
                                            float _12219 = float(_332._m29[_16074]._m4 + _12049);
                                            int _16202;
                                            float _16203;
                                            _16203 = 0.0;
                                            _16202 = -1;
                                            float _16214;
                                            for (; _16202 <= 1; _16203 = _16214, _16202++)
                                            {
                                                _16214 = _16203;
                                                for (int _16212 = -1; _16212 <= 1; )
                                                {
                                                    float4 _12246 = float4(_12154.xy + (float2(float(_16202), float(_16212)) * _11900), _12219, _12153);
                                                    _16214 += _1737.sample_compare(_1737Smplr, _12246.xy, uint(rint(_12246.z)), _12153);
                                                    _16212++;
                                                    continue;
                                                }
                                            }
                                            float _12260 = _16203 * 0.111111111938953399658203125;
                                            float _16204;
                                            if (((_16194 + 2) == _332._m29[_16074]._m3) && _12055)
                                            {
                                                _16204 = mix(1.0, _12260, fast::clamp(_12171 / _332._m29[_16074]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16204 = _12260;
                                            }
                                            _16208 = mix(_16204, _16197, _11925);
                                        }
                                        else
                                        {
                                            float _16209;
                                            if (_12055)
                                            {
                                                _16209 = mix(1.0, _16197, _11925);
                                            }
                                            else
                                            {
                                                _16209 = _16197;
                                            }
                                            _16208 = _16209;
                                        }
                                        _16207 = _16208;
                                    }
                                    else
                                    {
                                        _16207 = _16197;
                                    }
                                    _16219 = _16207;
                                    _16210 = true;
                                    break;
                                }
                                else
                                {
                                    _16219 = _16223;
                                    _16210 = false;
                                    break;
                                }
                            }
                            if (_16210)
                            {
                                _16218 = _16219;
                                break;
                            }
                            _16218 = 1.0;
                            break;
                        } while(false);
                        float _11774 = _16239 * _16218;
                        if (_11774 <= 0.0)
                        {
                            _17550 = _16218;
                            _17405 = _16076;
                            _17404 = _16075;
                            continue;
                        }
                        float3 _12280 = (_332._m29[_16074]._m1.xyz * _332._m29[_16074]._m1.w) * _332._m13;
                        float3 _12293 = powr(fast::max(mix(float3(dot(_12280, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12280, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _12308 = fast::normalize(_11728 + _3503);
                        float _12319 = 1.0 - fast::clamp(dot(_12308, _3503), 0.0, 1.0);
                        float _12322 = _12319 * _12319;
                        _17550 = _16218;
                        _17405 = _16076 + ((_12293 * _16191) * _11774);
                        _17404 = _16075 + (((_12293 * _11774) * (_15591.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9148, fast::max(_9150, _9152)), 0.0, 1.0)) - _15591.xyz) * ((_12322 * _12322) * _12319)))) * ((((_16005.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_12308, _16006)), _16005.w)) * _16191));
                    }
                    _16083 = _16075;
                    _16078 = _16076;
                    _16077 = _9472;
                }
                else
                {
                    _16083 = float3(0.0);
                    _16078 = float3(0.0);
                    _16077 = float3(0.0);
                }
                float3 _16092;
                float3 _16093;
                float3 _16094;
                if (_9029 > 0.0)
                {
                    float3 _9067 = float3(_9029);
                    bool _12388;
                    if (_3518)
                    {
                        _12388 = (_1035._m7 & 120) == 0;
                    }
                    else
                    {
                        _12388 = _3518;
                    }
                    float3 _12391 = fast::normalize(_3498._m1);
                    float3 _16080;
                    _16080 = float3(0.0);
                    float3 _17406;
                    for (int _16079 = 0; _16079 < _332._m27; _16080 = _17406, _16079++)
                    {
                        float _12404 = dot(_332._m29[_16079]._m0.xyz, _12391);
                        float _16169;
                        if (_12388)
                        {
                            _16169 = fast::max(0.0, _12404);
                        }
                        else
                        {
                            _16169 = abs(_12404);
                        }
                        if (_16169 <= 0.0)
                        {
                            _17406 = _16080;
                            continue;
                        }
                        float _16171;
                        if (_332._m29[_16079]._m5 > 0.0)
                        {
                            _16171 = mix(1.0, _1622.sample(_1622Smplr, (((_3498._m0.xy + (_332._m41.xy * (_332._m41.z - _3498._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16079]._m5 * fast::clamp(1.0 - ((_3498._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16171 = 1.0;
                        }
                        float _16184;
                        if (_16171 > 0.0)
                        {
                            float _16174;
                            do
                            {
                                int _12520 = _332._m29[_16079]._m3 - 1;
                                if (_12520 < 0)
                                {
                                    _16174 = 1.0;
                                    break;
                                }
                                float4 _12601 = _332._m29[_16079]._m7[_12520] * float4(_3498._m0 + (_12391 * _332._m29[_16079]._m2[_12520 / 4][spvSMod(_12520, 4)]), 1.0);
                                float _12604 = _12601.x * 0.5;
                                float _12605 = _12604 + 0.5;
                                float _12608 = _12601.y * 0.5;
                                float _12609 = 0.5 - _12608;
                                float _12611 = _12601.z;
                                float _12629 = fast::min(fast::min(_12605, _12609), fast::min(0.5 - _12604, _12608 + 0.5)) - ((float2(1.0) / float2(int3(_1737.get_width(), _1737.get_height(), _1737.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12629, 0.0) || _12629 < 0.0))
                                {
                                    _16174 = 1.0;
                                    break;
                                }
                                float4 _12556 = float4(_12605, _12609, float(_332._m29[_16079]._m4 + _12520), _12611);
                                float _12558 = _1737.sample_compare(_1737Smplr, _12556.xy, uint(rint(_12556.z)), _12611);
                                float _16173;
                                if (_332._m29[_16079]._m6 > 0.0)
                                {
                                    _16173 = mix(1.0, _12558, fast::clamp(_12629 / _332._m29[_16079]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16173 = _12558;
                                }
                                _16174 = _16173;
                                break;
                            } while(false);
                            _16184 = _16171 * _16174;
                        }
                        else
                        {
                            _16184 = _16171;
                        }
                        float3 _12651 = (_332._m29[_16079]._m1.xyz * _332._m29[_16079]._m1.w) * _332._m13;
                        _17406 = _16080 + ((powr(fast::max(mix(float3(dot(_12651, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12651, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16169) * _16184);
                    }
                    _16094 = mix(_16077, _3498._m9, _9067);
                    _16093 = mix(_16078, _3498._m10 + _16080, _9067);
                    _16092 = _16083 * (1.0 - _9029);
                }
                else
                {
                    _16094 = _16077;
                    _16093 = _16078;
                    _16092 = _16083;
                }
                float4 _3809 = out.m_3492;
                float3 _12685 = powr(fast::max((powr(fast::max(_3809.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16094 * (1.0 - (in.m_3440 * _332._m16))) + _16093, float3(_1035._m18))) + (_16092 * _1035._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3492.x = _12685.x;
                out.m_3492.y = _12685.y;
                out.m_3492.z = _12685.z;
            }
            if ((_1035._m13 & 262144) == 262144)
            {
                float4 _3835 = out.m_3492;
                float3 _3837 = _3835.xyz + (_15885.xyz * _1035._m19);
                out.m_3492.x = _3837.x;
                out.m_3492.y = _3837.y;
                out.m_3492.z = _3837.z;
            }
            float4 _3845 = out.m_3492;
            float4 _16167;
            do
            {
                float _12818 = _332._m6.w * _332._m34;
                float3 _12892 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _12893 = -_12892;
                float _12845 = _12893.z;
                float _12849 = fast::min(_12845, _3498._m0.z);
                float _12853 = fast::max(_12845, _3498._m0.z);
                float _12856 = _12853 - _12849;
                float _16144;
                if (_12856 > 1.0)
                {
                    _16144 = ((fast::min(_12853, _332._m35) - fast::min(_12849, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_12849, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_12853, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _12856;
                }
                else
                {
                    _16144 = exp((-fast::max((0.5 * (_12849 + _12853)) - _332._m35, 0.0)) / _332._m37);
                }
                float _12832 = _12818 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3508 * mix(_16144, 1.0, _332._m36));
                float _16149;
                do
                {
                    if (_332._m6.w <= 0.0)
                    {
                        _16149 = 0.0;
                        break;
                    }
                    float _16145;
                    do
                    {
                        if (_332._m28.y <= 0.0)
                        {
                            _16145 = 0.0;
                            break;
                        }
                        _16145 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_12893, _3498._m0));
                        break;
                    } while(false);
                    float _16148;
                    do
                    {
                        if (_332._m7.w <= 0.0)
                        {
                            _16148 = 0.0;
                            break;
                        }
                        float _16147;
                        _16147 = 0.0;
                        for (int _16146 = 0; _16146 < 16; )
                        {
                            float2 _13060 = mix(_12893.xy, _3498._m0.xy, float2((float(_16146) + 0.5) * 0.0625));
                            float2 _13071 = fast::min(_13060 - _332._m8.xy, _332._m8.zw - _13060);
                            _16147 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_13071.x, _13071.y)));
                            _16146++;
                            continue;
                        }
                        _16148 = 1.0 - exp(-(((_16147 * 0.375) * distance(_12893.xy, _3498._m0.xy)) / _332._m7.w));
                        break;
                    } while(false);
                    _16149 = _332._m6.w * fast::max(_16145, _16148);
                    break;
                } while(false);
                float _16156;
                if ((_1035._m13 & 16777216) == 16777216)
                {
                    _16156 = 1.0 - smoothstep(_1035._m23, _1035._m24, _3508);
                }
                else
                {
                    _16156 = 1.0;
                }
                if ((_1035._m13 & 67108864) == 67108864)
                {
                    float3 _12727 = mix(_3845.xyz, _332._m6.xyz, float3(_12832));
                    float4 _15836;
                    _15836.x = _12727.x;
                    _15836.y = _12727.y;
                    _15836.z = _12727.z;
                    float3 _13111 = fast::normalize(_3498._m0 + _12892);
                    float4 _13145 = _905.sample(_905Smplr, float3(-_13111.x, _13111.yz));
                    float _13168 = fast::max(dot(_13111, _332._m31.xyz), 0.0);
                    float _13172 = 1.0 - abs(_13111.z);
                    float _16162;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16162 = 0.0;
                            break;
                        }
                        float3 _13227 = fast::normalize(_13111);
                        float _13229 = _13227.z;
                        float _16161;
                        if (_13229 > 0.0)
                        {
                            _16161 = fast::clamp((fast::max(_332._m35 - _12845, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12845, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_13229 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16161 = 1.0;
                        }
                        _16162 = (_12818 * (1.0 - smoothstep(0.0, _332._m7.z, _13229))) * mix(_16161, 1.0, _332._m36);
                        break;
                    } while(false);
                    _16167 = float4(mix(_15836.xyz, mix((_13145.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_13168 * _13168) * _13168) * _13168) * _13172) * _13172) + (0.5 * powr(_13168, 64.0)))), _332._m6.xyz, float3(fast::max(_16162, _332._m6.w * _332._m30.w))), float3(_16149)), _3845.w * _16156);
                    break;
                }
                float4 _16168;
                if (_1035._m25 < 0.0)
                {
                    if (_16156 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12768 = mix(_3845.xyz, _332._m6.xyz, float3(_12832));
                    float4 _15858 = _3845;
                    _15858.x = _12768.x;
                    _15858.y = _12768.y;
                    _15858.z = _12768.z;
                    float3 _13312 = fast::normalize(_3498._m0 + _12892);
                    float4 _13346 = _905.sample(_905Smplr, float3(-_13312.x, _13312.yz));
                    float _13369 = fast::max(dot(_13312, _332._m31.xyz), 0.0);
                    float _13373 = 1.0 - abs(_13312.z);
                    float _16158;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16158 = 0.0;
                            break;
                        }
                        float3 _13428 = fast::normalize(_13312);
                        float _13430 = _13428.z;
                        float _16157;
                        if (_13430 > 0.0)
                        {
                            _16157 = fast::clamp((fast::max(_332._m35 - _12845, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12845, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_13430 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16157 = 1.0;
                        }
                        _16158 = (_12818 * (1.0 - smoothstep(0.0, _332._m7.z, _13430))) * mix(_16157, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _12781 = mix(_15858.xyz, mix((_13346.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_13369 * _13369) * _13369) * _13369) * _13373) * _13373) + (0.5 * powr(_13369, 64.0)))), _332._m6.xyz, float3(fast::max(_16158, _332._m6.w * _332._m30.w))), float3(_16149));
                    float4 _15871 = _15858;
                    _15871.x = _12781.x;
                    _15871.y = _12781.y;
                    _15871.z = _12781.z;
                    _16168 = _15871;
                }
                else
                {
                    _16168 = mix(float4(_1035._m25, _1035._m25, _1035._m25, _1035._m26), _3845, float4(((1.0 - _12832) * (1.0 - _16149)) * _16156));
                }
                _16167 = _16168;
                break;
            } while(false);
            out.m_3492 = _16167;
        }
        if (_332._m26 == 1)
        {
            float3 _16889;
            do
            {
                int3 _13557 = clamp(int3(floor(((_3498._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                int _13584 = (((((_13557.z * int(_332._m5._m3.y)) + _13557.y) * int(_332._m5._m3.x)) + _13557.x) * 2) + 1;
                if (_1354._m0[_13584] < 3)
                {
                    _16889 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1354._m0[_13584] < 6)
                    {
                        _16889 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1354._m0[_13584] < 9)
                        {
                            _16889 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16889 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3492.x = _16889.x;
            out.m_3492.y = _16889.y;
            out.m_3492.z = _16889.z;
        }
        break;
    } while(false);
    return out;
}


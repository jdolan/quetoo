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

constant float _15017 = {};
constant float4 _16942 = {};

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
            float3 _3751 = float3(_3300._m6, 0.0);
            float4 _3752 = _975.sample(_975Smplr, _3751.xy, uint(rint(_3751.z)));
            if ((_999._m7 & 1024) == 1024)
            {
                if (_3752.w < _999._m8)
                {
                    discard_fragment();
                }
            }
            float4 _15795;
            do
            {
                if (int3(_975.get_width(), _975.get_height(), _975.get_array_size()).z < 4)
                {
                    _15795 = float4(0.0);
                    break;
                }
                float3 _3769 = float3(_3300._m6, 3.0);
                _15795 = _975.sample(_975Smplr, _3769.xy, uint(rint(_3769.z)));
                break;
            } while(false);
            float3 _3355 = _3752.xyz * (1.0 - _15795.w);
            _3752.x = _3355.x;
            _3752.y = _3355.y;
            _3752.z = _3355.z;
            float3 _3374 = _3752.xyz + ((_999._m31[0] * _15795.x).xyz * _15795.w);
            float4 _14409 = _3752;
            _14409.x = _3374.x;
            _14409.y = _3374.y;
            _14409.z = _3374.z;
            float3 _3393 = _14409.xyz + ((_999._m31[1] * _15795.y).xyz * _15795.w);
            float4 _14417 = _14409;
            _14417.x = _3393.x;
            _14417.y = _3393.y;
            _14417.z = _3393.z;
            float3 _3412 = _14417.xyz + ((_999._m31[2] * _15795.z).xyz * _15795.w);
            float4 _14425 = _14417;
            _14425.x = _3412.x;
            _14425.y = _3412.y;
            _14425.z = _3412.z;
            float4 _15800;
            if (_325._m26 == 2)
            {
                float3 _15798;
                do
                {
                    int3 _3832 = clamp(int3(floor(((_3300._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _3859 = (((((_3832.z * int(_325._m5._m3.y)) + _3832.y) * int(_325._m5._m3.x)) + _3832.x) * 2) + 1;
                    if (_1327._m0[_3859] < 3)
                    {
                        _15798 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_3859] < 6)
                        {
                            _15798 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1327._m0[_3859] < 9)
                            {
                                _15798 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15798 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3781 = _15798 * (0.5 + dot(_14425.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14434 = _14425;
                _14434.x = _3781.x;
                _14434.y = _3781.y;
                _14434.z = _3781.z;
                _15800 = _14434;
            }
            else
            {
                _15800 = _14425;
            }
            out.m_3294 = _15800 * _3300._m8;
            float _3896 = fast::clamp((_3310 - _325._m17) * 0.0078125, 0.0, 1.0);
            float3 _15938;
            float3 _15939;
            float3 _15944;
            if (_3896 < 1.0)
            {
                float4 _15866;
                float3 _15867;
                if ((_999._m14 & 131072) == 131072)
                {
                    _15867 = fast::normalize(_3300._m3);
                    _15866 = float4(_15800.xyz, powr(1.0 + _999._m11, 4.0));
                }
                else
                {
                    float3 _4028 = float3(_3300._m6, 1.0);
                    float3 _4039 = float3(_999._m9, _999._m9, 1.0);
                    float3 _4063 = float3(_3300._m6, 2.0);
                    float4 _4064 = _975.sample(_975Smplr, _4063.xy, uint(rint(_4063.z)));
                    float2 _4096;
                    _4096.x = _975.calculate_clamped_lod(_975Smplr, _3300._m6);
                    _4096.y = _975.calculate_unclamped_lod(_975Smplr, _3300._m6);
                    float _4118 = powr(1.0 + (_999._m11 * _4064.w), 4.0);
                    _15867 = fast::normalize(float3x3(_3300._m4, _3300._m5, _3300._m3) * (((_975.sample(_975Smplr, _4028.xy, uint(rint(_4028.z))).xyz * 2.0) - float3(1.0)) * _4039));
                    _15866 = float4(_4064.xyz * _999._m10, _4118 * fast::min(1.0 / (1.0 + (_4118 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4028.xy, uint(rint(_4028.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4039), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4118 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4028.xy, uint(rint(_4028.z)), level(fast::max(1.0, _4096.x))).xyz * 2.0) - float3(1.0)) * _4039), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4170 = powr(fast::max(_15866.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14449;
                _14449.x = _4170.x;
                _14449.y = _4170.y;
                _14449.z = _4170.z;
                float _4178 = fract(sin(dot(_3300._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3908 = sin(_4178);
                float _3910 = cos(_4178);
                float3 _4293 = fast::normalize(_3300._m1);
                float _4314 = 0.5 * _4293.z;
                float4 _4352 = _1416.sample(_1416Smplr, _3300._m7);
                float4 _4359 = _1416.sample(_1416Smplr, _3300._m7);
                float _4324 = fast::max(0.25, _4352.y) * (1.0 - (_4359.x * _325._m16));
                float3 _15869;
                _15869 = float3(0.0);
                for (int _15868 = 0; _15868 < _325._m27; )
                {
                    float3 _4412 = (_325._m29[_15868]._m1.xyz * _325._m29[_15868]._m1.w) * _325._m13;
                    _15869 += (powr(fast::max(mix(float3(dot(_4412, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4412, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15868]._m0.z, 0.0));
                    _15868++;
                    continue;
                }
                float3 _4347 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _4293, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _4324, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4314)) + (((_15869 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4324), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4314));
                float3 _15881;
                float3 _15884;
                if (_325._m23 == 0)
                {
                    int3 _4453 = clamp(int3(floor(((_3300._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _4474 = ((((_4453.z * int(_325._m5._m3.y)) + _4453.y) * int(_325._m5._m3.x)) + _4453.x) * 2;
                    int _4480 = _4474 + 1;
                    float3 _15882;
                    float3 _15885;
                    _15885 = float3(0.0);
                    _15882 = float3(0.0);
                    float3 _16482;
                    float3 _16483;
                    for (int _15870 = 0; _15870 < _1327._m0[_4480]; _15885 = _16483, _15882 = _16482, _15870++)
                    {
                        int _4223 = _1327._m0[_4474] + _15870;
                        do
                        {
                            float3 _4517 = _2791._m1[_1344._m0[_4223]]._m0.xyz - _3300._m0;
                            float _4526 = fast::clamp(1.0 - (length(_4517) / _2791._m1[_1344._m0[_4223]]._m0.w), 0.0, 1.0);
                            if (_4526 <= 0.0)
                            {
                                _16483 = _15885;
                                _16482 = _15882;
                                break;
                            }
                            float3 _4540 = fast::normalize(_325._m2 * float4(_4517, 0.0)).xyz;
                            float _4555 = dot(_4540, _15867);
                            float _16330;
                            if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                            {
                                _16330 = abs(_4555);
                            }
                            else
                            {
                                _16330 = fast::max(0.0, _4555);
                            }
                            if ((_4526 * _16330) <= 0.0)
                            {
                                _16483 = _15885;
                                _16482 = _15882;
                                break;
                            }
                            float3 _4627 = (_2791._m1[_1344._m0[_4223]]._m1.xyz * _2791._m1[_1344._m0[_4223]]._m1.w) * _325._m13;
                            float3 _4640 = powr(fast::max(mix(float3(dot(_4627, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4627, float3(_325._m14)) * _4526, float3(0.0)), float3(2.2000000476837158203125));
                            float _16388;
                            do
                            {
                                if (_2791._m1[_1344._m0[_4223]]._m2.x < 0.0)
                                {
                                    _16388 = 1.0;
                                    break;
                                }
                                float2 _4703 = float2(int2(_2139.get_width(), _2139.get_height()));
                                float2 _4710 = _2791._m1[_1344._m0[_4223]]._m2 / _4703;
                                float3 _4720 = _3300._m0 - _2791._m1[_1344._m0[_4223]]._m0.xyz;
                                float _4732 = ((_2791._m1[_1344._m0[_4223]]._m0.w * 3.0) * (length(_4720) / _2791._m1[_1344._m0[_4223]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4754 = (_3300._m0 + ((_3300._m1 * _4732) * (1.0 - fast::max(dot(_3300._m1, fast::normalize(-_4720)), 0.0)))) - _2791._m1[_1344._m0[_4223]]._m0.xyz;
                                float _4760 = length(_4754) / _2791._m1[_1344._m0[_4223]]._m0.w;
                                float3 _4891 = abs(_4754);
                                float _4893 = _4891.x;
                                float _4895 = _4891.y;
                                bool _4896 = _4893 >= _4895;
                                bool _4904;
                                if (_4896)
                                {
                                    _4904 = _4893 >= _4891.z;
                                }
                                else
                                {
                                    _4904 = _4896;
                                }
                                int _16333;
                                if (_4904)
                                {
                                    _16333 = (_4754.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4930 = _4895 >= _4893;
                                    bool _4938;
                                    if (_4930)
                                    {
                                        _4938 = _4895 >= _4891.z;
                                    }
                                    else
                                    {
                                        _4938 = _4930;
                                    }
                                    int _16335;
                                    if (_4938)
                                    {
                                        _16335 = (_4754.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16335 = (_4754.z > 0.0) ? 4 : 5;
                                    }
                                    _16333 = _16335;
                                }
                                float3 _16338;
                                float3 _16343;
                                if (_16333 == 0)
                                {
                                    _16343 = float3(0.0, -1.0, 0.0);
                                    _16338 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16339;
                                    float3 _16344;
                                    if (_16333 == 1)
                                    {
                                        _16344 = float3(0.0, -1.0, 0.0);
                                        _16339 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16340;
                                        float3 _16345;
                                        if (_16333 == 2)
                                        {
                                            _16345 = float3(0.0, 0.0, 1.0);
                                            _16340 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5002 = _16333 == 3;
                                            float3 _16341;
                                            if (_5002)
                                            {
                                                _16341 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16341 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16333 == 4));
                                            }
                                            _16345 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5002));
                                            _16340 = _16341;
                                        }
                                        _16344 = _16345;
                                        _16339 = _16340;
                                    }
                                    _16343 = _16344;
                                    _16338 = _16339;
                                }
                                float2 _4772 = float2(0.5) / _4703;
                                float2 _4775 = _4710 + _4772;
                                float2 _4781 = (_4710 + float2(0.03125)) - _4772;
                                float _4788 = _4526 * fast::clamp(1.0 - (_3310 * 0.00048828125), 0.0, 1.0);
                                int _16348;
                                if (_4788 > 0.300000011920928955078125)
                                {
                                    _16348 = 1;
                                }
                                else
                                {
                                    _16348 = (_4788 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4801 = max(1, (_325._m18 / _16348));
                                float _16350;
                                _16350 = 0.0;
                                float _4875;
                                for (int _16349 = 0; _16349 < _4801; _16350 = _4875, _16349++)
                                {
                                    float3 _4847 = _4754 + (((_16338 * ((_3910 * _2406[_16349].x) - (_3908 * _2406[_16349].y))) - (_16343 * ((_3908 * _2406[_16349].x) + (_3910 * _2406[_16349].y)))) * _4732);
                                    float3 _5019 = abs(_4847);
                                    float _5021 = _5019.x;
                                    float _5023 = _5019.y;
                                    bool _5024 = _5021 >= _5023;
                                    bool _5032;
                                    if (_5024)
                                    {
                                        _5032 = _5021 >= _5019.z;
                                    }
                                    else
                                    {
                                        _5032 = _5024;
                                    }
                                    float _16351;
                                    float _16356;
                                    float _16361;
                                    int _16366;
                                    if (_5032)
                                    {
                                        bool _5038 = _4847.x > 0.0;
                                        float _16352;
                                        if (_5038)
                                        {
                                            _16352 = -_4847.z;
                                        }
                                        else
                                        {
                                            _16352 = _4847.z;
                                        }
                                        _16366 = _5038 ? 0 : 1;
                                        _16361 = _5021;
                                        _16356 = -_4847.y;
                                        _16351 = _16352;
                                    }
                                    else
                                    {
                                        bool _5058 = _5023 >= _5021;
                                        bool _5066;
                                        if (_5058)
                                        {
                                            _5066 = _5023 >= _5019.z;
                                        }
                                        else
                                        {
                                            _5066 = _5058;
                                        }
                                        float _16353;
                                        float _16358;
                                        float _16363;
                                        int _16368;
                                        if (_5066)
                                        {
                                            bool _5072 = _4847.y > 0.0;
                                            float _16359;
                                            if (_5072)
                                            {
                                                _16359 = _4847.z;
                                            }
                                            else
                                            {
                                                _16359 = -_4847.z;
                                            }
                                            _16368 = _5072 ? 2 : 3;
                                            _16363 = _5023;
                                            _16358 = _16359;
                                            _16353 = _4847.x;
                                        }
                                        else
                                        {
                                            bool _5090 = _4847.z > 0.0;
                                            float _16355;
                                            if (_5090)
                                            {
                                                _16355 = _4847.x;
                                            }
                                            else
                                            {
                                                _16355 = -_4847.x;
                                            }
                                            _16368 = _5090 ? 4 : 5;
                                            _16363 = _5019.z;
                                            _16358 = -_4847.y;
                                            _16353 = _16355;
                                        }
                                        _16366 = _16368;
                                        _16361 = _16363;
                                        _16356 = _16358;
                                        _16351 = _16353;
                                    }
                                    float2 _5115 = (float2(_16351, _16356) / float2(2.0 * _16361)) + float2(0.5);
                                    _5115.y = 1.0 - _5115.y;
                                    float3 _4871 = float3(fast::clamp(_4710 + (_5115 * float2(0.03125)), _4775, _4781), _4760);
                                    float _16371;
                                    do
                                    {
                                        if (_16366 == 0)
                                        {
                                            _16371 = _2139.sample_compare(_2139Smplr, _4871.xy, _4760);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16366 == 1)
                                            {
                                                _16371 = _2150.sample_compare(_2150Smplr, _4871.xy, _4760);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16366 == 2)
                                                {
                                                    _16371 = _2161.sample_compare(_2161Smplr, _4871.xy, _4760);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16366 == 3)
                                                    {
                                                        _16371 = _2172.sample_compare(_2172Smplr, _4871.xy, _4760);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16366 == 4)
                                                        {
                                                            _16371 = _2183.sample_compare(_2183Smplr, _4871.xy, _4760);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16371 = _2190.sample_compare(_2190Smplr, _4871.xy, _4760);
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
                                    _4875 = _16350 + _16371;
                                }
                                _16388 = _16350 / float(_4801);
                                break;
                            } while(false);
                            if (_16388 <= 0.0)
                            {
                                _16483 = _15885;
                                _16482 = _15882;
                                break;
                            }
                            _16483 = _15885 + ((_4640 * _16330) * _16388);
                            _16482 = _15882 + (((_4640 * _16388) * _14449.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4540 + _3305), _15867)), _15866.w));
                            break;
                        } while(false);
                    }
                    _15884 = _15885;
                    _15881 = _15882;
                }
                else
                {
                    _15884 = float3(0.0);
                    _15881 = float3(0.0);
                }
                float3 _15880;
                float3 _15883;
                _15883 = _15884;
                _15880 = _15881;
                spvUnsafeArray<uint4, 4> _4191;
                float3 _16675;
                float3 _16676;
                for (int _15871 = 0; _15871 < _2821._m0; _15883 = _16676, _15880 = _16675, _15871++)
                {
                    _4191[0] = _2828._m0[0u];
                    _4191[1] = _2828._m0[1u];
                    _4191[2] = _2828._m0[2u];
                    _4191[3] = _2828._m0[3u];
                    if ((_4191[_15871 >> 7][(_15871 >> 5) & 3] & (1u << uint(_15871 & 31))) != 0u)
                    {
                        float3 _16302;
                        float3 _16303;
                        do
                        {
                            float3 _5241 = _2821._m1[_15871]._m0.xyz - _3300._m0;
                            float _5250 = fast::clamp(1.0 - (length(_5241) / _2821._m1[_15871]._m0.w), 0.0, 1.0);
                            if (_5250 <= 0.0)
                            {
                                _16303 = _15883;
                                _16302 = _15880;
                                break;
                            }
                            float3 _5264 = fast::normalize(_325._m2 * float4(_5241, 0.0)).xyz;
                            float _5279 = dot(_5264, _15867);
                            float _16150;
                            if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                            {
                                _16150 = abs(_5279);
                            }
                            else
                            {
                                _16150 = fast::max(0.0, _5279);
                            }
                            if ((_5250 * _16150) <= 0.0)
                            {
                                _16303 = _15883;
                                _16302 = _15880;
                                break;
                            }
                            float3 _5351 = (_2821._m1[_15871]._m1.xyz * _2821._m1[_15871]._m1.w) * _325._m13;
                            float3 _5364 = powr(fast::max(mix(float3(dot(_5351, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5351, float3(_325._m14)) * _5250, float3(0.0)), float3(2.2000000476837158203125));
                            float _16208;
                            do
                            {
                                if (_2821._m1[_15871]._m2.x < 0.0)
                                {
                                    _16208 = 1.0;
                                    break;
                                }
                                float2 _5427 = float2(int2(_2139.get_width(), _2139.get_height()));
                                float2 _5434 = _2821._m1[_15871]._m2 / _5427;
                                float3 _5444 = _3300._m0 - _2821._m1[_15871]._m0.xyz;
                                float _5456 = ((_2821._m1[_15871]._m0.w * 3.0) * (length(_5444) / _2821._m1[_15871]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5478 = (_3300._m0 + ((_3300._m1 * _5456) * (1.0 - fast::max(dot(_3300._m1, fast::normalize(-_5444)), 0.0)))) - _2821._m1[_15871]._m0.xyz;
                                float _5484 = length(_5478) / _2821._m1[_15871]._m0.w;
                                float3 _5615 = abs(_5478);
                                float _5617 = _5615.x;
                                float _5619 = _5615.y;
                                bool _5620 = _5617 >= _5619;
                                bool _5628;
                                if (_5620)
                                {
                                    _5628 = _5617 >= _5615.z;
                                }
                                else
                                {
                                    _5628 = _5620;
                                }
                                int _16153;
                                if (_5628)
                                {
                                    _16153 = (_5478.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5654 = _5619 >= _5617;
                                    bool _5662;
                                    if (_5654)
                                    {
                                        _5662 = _5619 >= _5615.z;
                                    }
                                    else
                                    {
                                        _5662 = _5654;
                                    }
                                    int _16155;
                                    if (_5662)
                                    {
                                        _16155 = (_5478.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16155 = (_5478.z > 0.0) ? 4 : 5;
                                    }
                                    _16153 = _16155;
                                }
                                float3 _16158;
                                float3 _16163;
                                if (_16153 == 0)
                                {
                                    _16163 = float3(0.0, -1.0, 0.0);
                                    _16158 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16159;
                                    float3 _16164;
                                    if (_16153 == 1)
                                    {
                                        _16164 = float3(0.0, -1.0, 0.0);
                                        _16159 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16160;
                                        float3 _16165;
                                        if (_16153 == 2)
                                        {
                                            _16165 = float3(0.0, 0.0, 1.0);
                                            _16160 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5726 = _16153 == 3;
                                            float3 _16161;
                                            if (_5726)
                                            {
                                                _16161 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16161 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16153 == 4));
                                            }
                                            _16165 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5726));
                                            _16160 = _16161;
                                        }
                                        _16164 = _16165;
                                        _16159 = _16160;
                                    }
                                    _16163 = _16164;
                                    _16158 = _16159;
                                }
                                float2 _5496 = float2(0.5) / _5427;
                                float2 _5499 = _5434 + _5496;
                                float2 _5505 = (_5434 + float2(0.03125)) - _5496;
                                float _5512 = _5250 * fast::clamp(1.0 - (_3310 * 0.00048828125), 0.0, 1.0);
                                int _16168;
                                if (_5512 > 0.300000011920928955078125)
                                {
                                    _16168 = 1;
                                }
                                else
                                {
                                    _16168 = (_5512 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5525 = max(1, (_325._m18 / _16168));
                                float _16170;
                                _16170 = 0.0;
                                float _5599;
                                for (int _16169 = 0; _16169 < _5525; _16170 = _5599, _16169++)
                                {
                                    float3 _5571 = _5478 + (((_16158 * ((_3910 * _2406[_16169].x) - (_3908 * _2406[_16169].y))) - (_16163 * ((_3908 * _2406[_16169].x) + (_3910 * _2406[_16169].y)))) * _5456);
                                    float3 _5743 = abs(_5571);
                                    float _5745 = _5743.x;
                                    float _5747 = _5743.y;
                                    bool _5748 = _5745 >= _5747;
                                    bool _5756;
                                    if (_5748)
                                    {
                                        _5756 = _5745 >= _5743.z;
                                    }
                                    else
                                    {
                                        _5756 = _5748;
                                    }
                                    float _16171;
                                    float _16176;
                                    float _16181;
                                    int _16186;
                                    if (_5756)
                                    {
                                        bool _5762 = _5571.x > 0.0;
                                        float _16172;
                                        if (_5762)
                                        {
                                            _16172 = -_5571.z;
                                        }
                                        else
                                        {
                                            _16172 = _5571.z;
                                        }
                                        _16186 = _5762 ? 0 : 1;
                                        _16181 = _5745;
                                        _16176 = -_5571.y;
                                        _16171 = _16172;
                                    }
                                    else
                                    {
                                        bool _5782 = _5747 >= _5745;
                                        bool _5790;
                                        if (_5782)
                                        {
                                            _5790 = _5747 >= _5743.z;
                                        }
                                        else
                                        {
                                            _5790 = _5782;
                                        }
                                        float _16173;
                                        float _16178;
                                        float _16183;
                                        int _16188;
                                        if (_5790)
                                        {
                                            bool _5796 = _5571.y > 0.0;
                                            float _16179;
                                            if (_5796)
                                            {
                                                _16179 = _5571.z;
                                            }
                                            else
                                            {
                                                _16179 = -_5571.z;
                                            }
                                            _16188 = _5796 ? 2 : 3;
                                            _16183 = _5747;
                                            _16178 = _16179;
                                            _16173 = _5571.x;
                                        }
                                        else
                                        {
                                            bool _5814 = _5571.z > 0.0;
                                            float _16175;
                                            if (_5814)
                                            {
                                                _16175 = _5571.x;
                                            }
                                            else
                                            {
                                                _16175 = -_5571.x;
                                            }
                                            _16188 = _5814 ? 4 : 5;
                                            _16183 = _5743.z;
                                            _16178 = -_5571.y;
                                            _16173 = _16175;
                                        }
                                        _16186 = _16188;
                                        _16181 = _16183;
                                        _16176 = _16178;
                                        _16171 = _16173;
                                    }
                                    float2 _5839 = (float2(_16171, _16176) / float2(2.0 * _16181)) + float2(0.5);
                                    _5839.y = 1.0 - _5839.y;
                                    float3 _5595 = float3(fast::clamp(_5434 + (_5839 * float2(0.03125)), _5499, _5505), _5484);
                                    float _16191;
                                    do
                                    {
                                        if (_16186 == 0)
                                        {
                                            _16191 = _2139.sample_compare(_2139Smplr, _5595.xy, _5484);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16186 == 1)
                                            {
                                                _16191 = _2150.sample_compare(_2150Smplr, _5595.xy, _5484);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16186 == 2)
                                                {
                                                    _16191 = _2161.sample_compare(_2161Smplr, _5595.xy, _5484);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16186 == 3)
                                                    {
                                                        _16191 = _2172.sample_compare(_2172Smplr, _5595.xy, _5484);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16186 == 4)
                                                        {
                                                            _16191 = _2183.sample_compare(_2183Smplr, _5595.xy, _5484);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16191 = _2190.sample_compare(_2190Smplr, _5595.xy, _5484);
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
                                    _5599 = _16170 + _16191;
                                }
                                _16208 = _16170 / float(_5525);
                                break;
                            } while(false);
                            if (_16208 <= 0.0)
                            {
                                _16303 = _15883;
                                _16302 = _15880;
                                break;
                            }
                            _16303 = _15883 + ((_5364 * _16150) * _16208);
                            _16302 = _15880 + (((_5364 * _16208) * _14449.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5264 + _3305), _15867)), _15866.w));
                            break;
                        } while(false);
                        _16676 = _16303;
                        _16675 = _16302;
                    }
                    else
                    {
                        _16676 = _15883;
                        _16675 = _15880;
                    }
                }
                float3 _15934;
                do
                {
                    float4 _6015 = _1401.sample(_1401Smplr, _3300._m7);
                    float3 _6023 = ((_6015.xyz * 2.0) - float3(1.0)) * _325._m15;
                    float _5941 = length(_6023);
                    if (_5941 == 0.0)
                    {
                        _15934 = _15883;
                        break;
                    }
                    float _5967 = _5941 * ((dot(_3300._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _6023)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5967 == 0.0)
                    {
                        _15934 = _15883;
                        break;
                    }
                    float3 _5983 = (_3300._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                    float3 _6038 = floor(_5983);
                    float3 _6041 = _5983 - _6038;
                    float3 _6049 = (_6041 * _6041) * (float3(3.0) - (_6041 * 2.0));
                    float3 _6123 = fract(_6038 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6132 = _6123 + float3(dot(_6123, _6123.yxz + float3(19.1900005340576171875)));
                    float _6134 = _6132.x;
                    float _6136 = _6132.y;
                    float _6139 = _6132.z;
                    float3 _6166 = fract((_6038 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6175 = _6166 + float3(dot(_6166, _6166.yxz + float3(19.1900005340576171875)));
                    float _6177 = _6175.x;
                    float _6179 = _6175.y;
                    float _6182 = _6175.z;
                    float _6063 = _6049.x;
                    float3 _6209 = fract((_6038 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6218 = _6209 + float3(dot(_6209, _6209.yxz + float3(19.1900005340576171875)));
                    float _6220 = _6218.x;
                    float _6222 = _6218.y;
                    float _6225 = _6218.z;
                    float3 _6252 = fract((_6038 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6261 = _6252 + float3(dot(_6252, _6252.yxz + float3(19.1900005340576171875)));
                    float _6263 = _6261.x;
                    float _6265 = _6261.y;
                    float _6268 = _6261.z;
                    float _6081 = _6049.z;
                    float3 _6295 = fract((_6038 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6304 = _6295 + float3(dot(_6295, _6295.yxz + float3(19.1900005340576171875)));
                    float _6306 = _6304.x;
                    float _6308 = _6304.y;
                    float _6311 = _6304.z;
                    float3 _6338 = fract((_6038 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6347 = _6338 + float3(dot(_6338, _6338.yxz + float3(19.1900005340576171875)));
                    float _6349 = _6347.x;
                    float _6351 = _6347.y;
                    float _6354 = _6347.z;
                    float3 _6381 = fract((_6038 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6390 = _6381 + float3(dot(_6381, _6381.yxz + float3(19.1900005340576171875)));
                    float _6392 = _6390.x;
                    float _6394 = _6390.y;
                    float _6397 = _6390.z;
                    float3 _6424 = fract((_6038 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6433 = _6424 + float3(dot(_6424, _6424.yxz + float3(19.1900005340576171875)));
                    float _6435 = _6433.x;
                    float _6437 = _6433.y;
                    float _6440 = _6433.z;
                    float _6118 = mix(mix(mix(dot(_6041, float3(-1.0) + (fract(float3((_6134 + _6136) * _6139, (_6134 + _6139) * _6136, (_6136 + _6139) * _6134)) * 2.0)), dot(_6041 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6177 + _6179) * _6182, (_6177 + _6182) * _6179, (_6179 + _6182) * _6177)) * 2.0)), _6063), mix(dot(_6041 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6220 + _6222) * _6225, (_6220 + _6225) * _6222, (_6222 + _6225) * _6220)) * 2.0)), dot(_6041 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6263 + _6265) * _6268, (_6263 + _6268) * _6265, (_6265 + _6268) * _6263)) * 2.0)), _6063), _6081), mix(mix(dot(_6041 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6306 + _6308) * _6311, (_6306 + _6311) * _6308, (_6308 + _6311) * _6306)) * 2.0)), dot(_6041 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6349 + _6351) * _6354, (_6349 + _6354) * _6351, (_6351 + _6354) * _6349)) * 2.0)), _6063), mix(dot(_6041 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6392 + _6394) * _6397, (_6392 + _6397) * _6394, (_6394 + _6397) * _6392)) * 2.0)), dot(_6041 - float3(1.0), float3(-1.0) + (fract(float3((_6435 + _6437) * _6440, (_6435 + _6440) * _6437, (_6437 + _6440) * _6435)) * 2.0)), _6063), _6081), _6049.y);
                    _15934 = _15883 + fast::max(float3(0.0), ((_4347 + _15883) * _5967) * fast::clamp(powr(1.019999980926513671875 - abs(_6118), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6485 = (_999._m7 & 112) != int(0u);
                bool _6489 = (_999._m7 & 8) != int(0u);
                bool _6492 = _999._m14 != 0;
                float3 _15936;
                float3 _15937;
                _15937 = _15934;
                _15936 = _15880;
                float3 _16689;
                float3 _16690;
                float _16835;
                float _16065;
                for (int _15935 = 0; _15935 < _325._m27; _16065 = _16835, _15937 = _16690, _15936 = _16689, _15935++)
                {
                    float3 _6512 = fast::normalize(_325._m2 * float4(_325._m29[_15935]._m0.xyz, 0.0)).xyz;
                    float _6516 = dot(_6512, _15867);
                    float _16033;
                    if ((_6485 || _6489) || _6492)
                    {
                        _16033 = abs(_6516);
                    }
                    else
                    {
                        _16033 = fast::max(0.0, _6516);
                    }
                    if (_16033 <= 0.0)
                    {
                        _16835 = _16065;
                        _16690 = _15937;
                        _16689 = _15936;
                        continue;
                    }
                    float _16079;
                    if (_325._m29[_15935]._m5 > 0.0)
                    {
                        float _6631 = mix(1.0, _1594.sample(_1594Smplr, (((_3300._m0.xy + (_325._m41.xy * (_325._m41.z - _3300._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15935]._m5 * fast::clamp(1.0 - ((_3300._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        if (_6631 <= 0.0)
                        {
                            _16835 = _16065;
                            _16690 = _15937;
                            _16689 = _15936;
                            continue;
                        }
                        _16079 = _6631;
                    }
                    else
                    {
                        _16079 = 1.0;
                    }
                    float _16060;
                    do
                    {
                        if (_325._m29[_15935]._m3 == 0)
                        {
                            _16060 = 1.0;
                            break;
                        }
                        float2 _6683 = float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy);
                        bool _16052;
                        float _16061;
                        int _16036 = 0;
                        for (;;)
                        {
                            if (_16036 < _325._m29[_15935]._m3)
                            {
                                int _6766 = _16036 / 4;
                                int _6768 = spvSMod(_16036, 4);
                                float4 _6784 = _325._m29[_15935]._m7[_16036] * float4(_3300._m0 + (_4293 * _325._m29[_15935]._m2[_6766][_6768]), 1.0);
                                float _6787 = _6784.x * 0.5;
                                float _6788 = _6787 + 0.5;
                                float _6791 = _6784.y * 0.5;
                                float _6792 = 0.5 - _6791;
                                float _6794 = _6784.z;
                                float3 _6795 = float3(_6788, _6792, _6794);
                                float _6811 = _6683.x * 2.0;
                                float _6812 = fast::min(fast::min(_6788, _6792), fast::min(0.5 - _6787, _6791 + 0.5)) - _6811;
                                if ((isunordered(_6812, 0.0) || _6812 < 0.0))
                                {
                                    _16036++;
                                    continue;
                                }
                                float _6860 = float(_325._m29[_15935]._m4 + _16036);
                                int _16037;
                                float _16038;
                                _16038 = 0.0;
                                _16037 = -1;
                                float _16059;
                                for (; _16037 <= 1; _16038 = _16059, _16037++)
                                {
                                    _16059 = _16038;
                                    for (int _16057 = -1; _16057 <= 1; )
                                    {
                                        float4 _6887 = float4(_6795.xy + (float2(float(_16037), float(_16057)) * _6683), _6860, _6794);
                                        _16059 += _1709.sample_compare(_1709Smplr, _6887.xy, uint(rint(_6887.z)), _6794);
                                        _16057++;
                                        continue;
                                    }
                                }
                                float _6901 = _16038 * 0.111111111938953399658203125;
                                int _6832 = _16036 + 1;
                                bool _6838 = _325._m29[_15935]._m6 > 0.0;
                                float _16039;
                                if ((_6832 == _325._m29[_15935]._m3) && _6838)
                                {
                                    _16039 = mix(1.0, _6901, fast::clamp(_6812 / _325._m29[_15935]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16039 = _6901;
                                }
                                float _6708 = _6812 * 10.0;
                                bool _6710 = _6708 < 1.0;
                                bool _6717;
                                if (_6710)
                                {
                                    _6717 = _6832 < _325._m29[_15935]._m3;
                                }
                                else
                                {
                                    _6717 = _6710;
                                }
                                float _16049;
                                if (_6717)
                                {
                                    float4 _6926 = _325._m29[_15935]._m7[_6832] * float4(_3300._m0 + (_4293 * _325._m29[_15935]._m2[_6832 / 4][spvSMod(_6832, 4)]), 1.0);
                                    float _6929 = _6926.x * 0.5;
                                    float _6930 = _6929 + 0.5;
                                    float _6933 = _6926.y * 0.5;
                                    float _6934 = 0.5 - _6933;
                                    float _6936 = _6926.z;
                                    float3 _6937 = float3(_6930, _6934, _6936);
                                    float _6954 = fast::min(fast::min(_6930, _6934), fast::min(0.5 - _6929, _6933 + 0.5)) - _6811;
                                    float _16050;
                                    if (_6954 >= 0.0)
                                    {
                                        float _7002 = float(_325._m29[_15935]._m4 + _6832);
                                        int _16044;
                                        float _16045;
                                        _16045 = 0.0;
                                        _16044 = -1;
                                        float _16056;
                                        for (; _16044 <= 1; _16045 = _16056, _16044++)
                                        {
                                            _16056 = _16045;
                                            for (int _16054 = -1; _16054 <= 1; )
                                            {
                                                float4 _7029 = float4(_6937.xy + (float2(float(_16044), float(_16054)) * _6683), _7002, _6936);
                                                _16056 += _1709.sample_compare(_1709Smplr, _7029.xy, uint(rint(_7029.z)), _6936);
                                                _16054++;
                                                continue;
                                            }
                                        }
                                        float _7043 = _16045 * 0.111111111938953399658203125;
                                        float _16046;
                                        if (((_16036 + 2) == _325._m29[_15935]._m3) && _6838)
                                        {
                                            _16046 = mix(1.0, _7043, fast::clamp(_6954 / _325._m29[_15935]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16046 = _7043;
                                        }
                                        _16050 = mix(_16046, _16039, _6708);
                                    }
                                    else
                                    {
                                        float _16051;
                                        if (_6838)
                                        {
                                            _16051 = mix(1.0, _16039, _6708);
                                        }
                                        else
                                        {
                                            _16051 = _16039;
                                        }
                                        _16050 = _16051;
                                    }
                                    _16049 = _16050;
                                }
                                else
                                {
                                    _16049 = _16039;
                                }
                                _16061 = _16049;
                                _16052 = true;
                                break;
                            }
                            else
                            {
                                _16061 = _16065;
                                _16052 = false;
                                break;
                            }
                        }
                        if (_16052)
                        {
                            _16060 = _16061;
                            break;
                        }
                        _16060 = 1.0;
                        break;
                    } while(false);
                    float _6558 = _16079 * _16060;
                    if (_6558 <= 0.0)
                    {
                        _16835 = _16060;
                        _16690 = _15937;
                        _16689 = _15936;
                        continue;
                    }
                    float3 _7063 = (_325._m29[_15935]._m1.xyz * _325._m29[_15935]._m1.w) * _325._m13;
                    float3 _7076 = powr(fast::max(mix(float3(dot(_7063, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7063, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _16835 = _16060;
                    _16690 = _15937 + ((_7076 * _16033) * _6558);
                    _16689 = _15936 + (((_7076 * _6558) * _14449.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6512 + _3305), _15867)), _15866.w));
                }
                _15944 = _15936;
                _15939 = _15937;
                _15938 = _4347;
            }
            else
            {
                _15944 = float3(0.0);
                _15939 = float3(0.0);
                _15938 = float3(0.0);
            }
            float3 _15953;
            float3 _15954;
            float3 _15955;
            if (_3896 > 0.0)
            {
                float3 _3934 = float3(_3896);
                bool _7128;
                if (_3320)
                {
                    _7128 = (_999._m7 & 120) == 0;
                }
                else
                {
                    _7128 = _3320;
                }
                float3 _7131 = fast::normalize(_3300._m1);
                float3 _15941;
                _15941 = float3(0.0);
                float3 _16691;
                for (int _15940 = 0; _15940 < _325._m27; _15941 = _16691, _15940++)
                {
                    float _7144 = dot(_325._m29[_15940]._m0.xyz, _7131);
                    float _16011;
                    if (_7128)
                    {
                        _16011 = fast::max(0.0, _7144);
                    }
                    else
                    {
                        _16011 = abs(_7144);
                    }
                    if (_16011 <= 0.0)
                    {
                        _16691 = _15941;
                        continue;
                    }
                    float _16013;
                    if (_325._m29[_15940]._m5 > 0.0)
                    {
                        _16013 = mix(1.0, _1594.sample(_1594Smplr, (((_3300._m0.xy + (_325._m41.xy * (_325._m41.z - _3300._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15940]._m5 * fast::clamp(1.0 - ((_3300._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16013 = 1.0;
                    }
                    float _16026;
                    if (_16013 > 0.0)
                    {
                        float _16016;
                        do
                        {
                            int _7260 = _325._m29[_15940]._m3 - 1;
                            if (_7260 < 0)
                            {
                                _16016 = 1.0;
                                break;
                            }
                            float4 _7341 = _325._m29[_15940]._m7[_7260] * float4(_3300._m0 + (_7131 * _325._m29[_15940]._m2[_7260 / 4][spvSMod(_7260, 4)]), 1.0);
                            float _7344 = _7341.x * 0.5;
                            float _7345 = _7344 + 0.5;
                            float _7348 = _7341.y * 0.5;
                            float _7349 = 0.5 - _7348;
                            float _7351 = _7341.z;
                            float _7369 = fast::min(fast::min(_7345, _7349), fast::min(0.5 - _7344, _7348 + 0.5)) - ((float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7369, 0.0) || _7369 < 0.0))
                            {
                                _16016 = 1.0;
                                break;
                            }
                            float4 _7296 = float4(_7345, _7349, float(_325._m29[_15940]._m4 + _7260), _7351);
                            float _7298 = _1709.sample_compare(_1709Smplr, _7296.xy, uint(rint(_7296.z)), _7351);
                            float _16015;
                            if (_325._m29[_15940]._m6 > 0.0)
                            {
                                _16015 = mix(1.0, _7298, fast::clamp(_7369 / _325._m29[_15940]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16015 = _7298;
                            }
                            _16016 = _16015;
                            break;
                        } while(false);
                        _16026 = _16013 * _16016;
                    }
                    else
                    {
                        _16026 = _16013;
                    }
                    float3 _7391 = (_325._m29[_15940]._m1.xyz * _325._m29[_15940]._m1.w) * _325._m13;
                    _16691 = _15941 + ((powr(fast::max(mix(float3(dot(_7391, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7391, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16011) * _16026);
                }
                _15955 = mix(_15938, _3300._m9, _3934);
                _15954 = mix(_15939, _3300._m10 + _15941, _3934);
                _15953 = _15944 * (1.0 - _3896);
            }
            else
            {
                _15955 = _15938;
                _15954 = _15939;
                _15953 = _15944;
            }
            float4 _3455 = out.m_3294;
            float3 _7425 = powr(fast::max((powr(fast::max(_3455.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15955 * (1.0 - (in.m_3239 * _325._m16))) + _15954)) + _15953, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3294.x = _7425.x;
            out.m_3294.y = _7425.y;
            out.m_3294.z = _7425.z;
            float4 _3468 = out.m_3294;
            float _7433 = _325._m6.w * _325._m34;
            float3 _7507 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
            float3 _7508 = -_7507;
            float _7460 = _7508.z;
            float _7464 = fast::min(_7460, _3300._m0.z);
            float _7468 = fast::max(_7460, _3300._m0.z);
            float _7471 = _7468 - _7464;
            float _16002;
            if (_7471 > 1.0)
            {
                _16002 = ((fast::min(_7468, _325._m35) - fast::min(_7464, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_7464, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_7468, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _7471;
            }
            else
            {
                _16002 = exp((-fast::max((0.5 * (_7464 + _7468)) - _325._m35, 0.0)) / _325._m37);
            }
            float3 _3481 = mix(_3468.xyz, _325._m6.xyz, float3(_7433 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3310 * mix(_16002, 1.0, _325._m36))));
            out.m_3294.x = _3481.x;
            out.m_3294.y = _3481.y;
            out.m_3294.z = _3481.z;
            float _16007;
            do
            {
                if (_325._m6.w <= 0.0)
                {
                    _16007 = 0.0;
                    break;
                }
                float _16003;
                do
                {
                    if (_325._m28.y <= 0.0)
                    {
                        _16003 = 0.0;
                        break;
                    }
                    _16003 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_7508, _3300._m0));
                    break;
                } while(false);
                float _16006;
                do
                {
                    if (_325._m7.w <= 0.0)
                    {
                        _16006 = 0.0;
                        break;
                    }
                    float _16005;
                    _16005 = 0.0;
                    for (int _16004 = 0; _16004 < 16; )
                    {
                        float2 _7675 = mix(_7508.xy, _3300._m0.xy, float2((float(_16004) + 0.5) * 0.0625));
                        float2 _7686 = fast::min(_7675 - _325._m8.xy, _325._m8.zw - _7675);
                        _16005 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_7686.x, _7686.y)));
                        _16004++;
                        continue;
                    }
                    _16006 = 1.0 - exp(-(((_16005 * 0.375) * distance(_7508.xy, _3300._m0.xy)) / _325._m7.w));
                    break;
                } while(false);
                _16007 = _325._m6.w * fast::max(_16003, _16006);
                break;
            } while(false);
            if (_16007 > 0.0)
            {
                float4 _3497 = out.m_3294;
                float3 _7726 = fast::normalize(_3300._m0 + _7507);
                float4 _7760 = _898.sample(_898Smplr, float3(-_7726.x, _7726.yz));
                float _7783 = fast::max(dot(_7726, _325._m31.xyz), 0.0);
                float _7787 = 1.0 - abs(_7726.z);
                float _16009;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _16009 = 0.0;
                        break;
                    }
                    float3 _7842 = fast::normalize(_7726);
                    float _7844 = _7842.z;
                    float _16008;
                    if (_7844 > 0.0)
                    {
                        _16008 = fast::clamp((fast::max(_325._m35 - _7460, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_7460, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_7844 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16008 = 1.0;
                    }
                    _16009 = (_7433 * (1.0 - smoothstep(0.0, _325._m7.z, _7844))) * mix(_16008, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _3505 = mix(_3497.xyz, mix((_7760.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_7783 * _7783) * _7783) * _7783) * _7787) * _7787) + (0.5 * powr(_7783, 64.0)))), _325._m6.xyz, float3(fast::max(_16009, _325._m6.w * _325._m30.w))), float3(_16007));
                out.m_3294.x = _3505.x;
                out.m_3294.y = _3505.y;
                out.m_3294.z = _3505.z;
            }
        }
        else
        {
            float4 _14999;
            if ((_999._m14 & 33554432) == 33554432)
            {
                float3 _7974 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _7975 = -_7974;
                float3 _7930 = fast::normalize(_3300._m0 + _7974);
                float3 _7935 = faceforward(fast::normalize(_3300._m1), _7930, _3300._m1);
                float _7940 = fast::clamp(1.0 + dot(_7935, _7930), 0.0, 1.0);
                float3 _7943 = reflect(_7930, _7935);
                float4 _7991 = _898.sample(_898Smplr, float3(-_7943.x, _7943.yz));
                float _8014 = fast::max(dot(_7943, _325._m31.xyz), 0.0);
                float _8018 = 1.0 - abs(_7943.z);
                float _14998;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _14998 = 0.0;
                        break;
                    }
                    float3 _8073 = fast::normalize(_7943);
                    float _8075 = _8073.z;
                    float _14997;
                    if (_8075 > 0.0)
                    {
                        float _8079 = _7975.z;
                        _14997 = fast::clamp((fast::max(_325._m35 - _8079, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_8079, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_8075 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14997 = 1.0;
                    }
                    _14998 = ((_325._m6.w * _325._m34) * (1.0 - smoothstep(0.0, _325._m7.z, _8075))) * mix(_14997, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _8002 = mix((_7991.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_8014 * _8014) * _8014) * _8014) * _8018) * _8018) + (0.5 * powr(_8014, 64.0)))), _325._m6.xyz, float3(fast::max(_14998, _325._m6.w * _325._m30.w)));
                _14999 = float4(_8002, mix(0.07999999821186065673828125, 1.0, (((_7940 * _7940) * _7940) * _7940) * _7940)) * _3300._m8;
            }
            else
            {
                float4 _14996;
                do
                {
                    if ((_999._m14 & 2048) == 2048)
                    {
                        _14996 = mix(_1114.sample(_1114Smplr, _3300._m6), _1118.sample(_1118Smplr, _3300._m6), float4(_999._m21));
                        break;
                    }
                    _14996 = _1114.sample(_1114Smplr, _3300._m6);
                    break;
                } while(false);
                _14999 = _14996 * _3300._m8;
            }
            float4 _15002;
            if (_325._m26 == 2)
            {
                float3 _15000;
                do
                {
                    int3 _8237 = clamp(int3(floor(((_3300._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _8264 = (((((_8237.z * int(_325._m5._m3.y)) + _8237.y) * int(_325._m5._m3.x)) + _8237.x) * 2) + 1;
                    if (_1327._m0[_8264] < 3)
                    {
                        _15000 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_8264] < 6)
                        {
                            _15000 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1327._m0[_8264] < 9)
                            {
                                _15000 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15000 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8186 = _15000 * (0.5 + dot(_14999.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14702 = _14999;
                _14702.x = _8186.x;
                _14702.y = _8186.y;
                _14702.z = _8186.z;
                _15002 = _14702;
            }
            else
            {
                _15002 = _14999;
            }
            out.m_3294 = _15002;
            if ((_999._m14 & 65536) == 65536)
            {
                float _8301 = fast::clamp((_3310 - _325._m17) * 0.0078125, 0.0, 1.0);
                float3 _15202;
                float3 _15203;
                float3 _15208;
                if (_8301 < 1.0)
                {
                    float4 _15130;
                    float3 _15131;
                    if ((_999._m14 & 131072) == 131072)
                    {
                        _15131 = fast::normalize(_3300._m3);
                        _15130 = float4(_15002.xyz, powr(1.0 + _999._m11, 4.0));
                    }
                    else
                    {
                        float3 _8433 = float3(_3300._m6, 1.0);
                        float3 _8444 = float3(_999._m9, _999._m9, 1.0);
                        float3 _8468 = float3(_3300._m6, 2.0);
                        float4 _8469 = _975.sample(_975Smplr, _8468.xy, uint(rint(_8468.z)));
                        float2 _8501;
                        _8501.x = _975.calculate_clamped_lod(_975Smplr, _3300._m6);
                        _8501.y = _975.calculate_unclamped_lod(_975Smplr, _3300._m6);
                        float _8523 = powr(1.0 + (_999._m11 * _8469.w), 4.0);
                        _15131 = fast::normalize(float3x3(_3300._m4, _3300._m5, _3300._m3) * (((_975.sample(_975Smplr, _8433.xy, uint(rint(_8433.z))).xyz * 2.0) - float3(1.0)) * _8444));
                        _15130 = float4(_8469.xyz * _999._m10, _8523 * fast::min(1.0 / (1.0 + (_8523 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8433.xy, uint(rint(_8433.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8444), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8523 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8433.xy, uint(rint(_8433.z)), level(fast::max(1.0, _8501.x))).xyz * 2.0) - float3(1.0)) * _8444), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8575 = powr(fast::max(_15130.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _14717;
                    _14717.x = _8575.x;
                    _14717.y = _8575.y;
                    _14717.z = _8575.z;
                    float _8583 = fract(sin(dot(_3300._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8313 = sin(_8583);
                    float _8315 = cos(_8583);
                    float3 _8698 = fast::normalize(_3300._m1);
                    float _8719 = 0.5 * _8698.z;
                    float4 _8757 = _1416.sample(_1416Smplr, _3300._m7);
                    float4 _8764 = _1416.sample(_1416Smplr, _3300._m7);
                    float _8729 = fast::max(0.25, _8757.y) * (1.0 - (_8764.x * _325._m16));
                    float3 _15133;
                    _15133 = float3(0.0);
                    for (int _15132 = 0; _15132 < _325._m27; )
                    {
                        float3 _8817 = (_325._m29[_15132]._m1.xyz * _325._m29[_15132]._m1.w) * _325._m13;
                        _15133 += (powr(fast::max(mix(float3(dot(_8817, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8817, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15132]._m0.z, 0.0));
                        _15132++;
                        continue;
                    }
                    float3 _8752 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _8698, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _8729, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8719)) + (((_15133 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8729), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8719));
                    float3 _15145;
                    float3 _15148;
                    if (_325._m23 == 0)
                    {
                        int3 _8858 = clamp(int3(floor(((_3300._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                        int _8879 = ((((_8858.z * int(_325._m5._m3.y)) + _8858.y) * int(_325._m5._m3.x)) + _8858.x) * 2;
                        int _8885 = _8879 + 1;
                        float3 _15146;
                        float3 _15149;
                        _15149 = float3(0.0);
                        _15146 = float3(0.0);
                        float3 _15767;
                        float3 _15768;
                        for (int _15134 = 0; _15134 < _1327._m0[_8885]; _15149 = _15768, _15146 = _15767, _15134++)
                        {
                            int _8628 = _1327._m0[_8879] + _15134;
                            do
                            {
                                float3 _8922 = _2791._m1[_1344._m0[_8628]]._m0.xyz - _3300._m0;
                                float _8931 = fast::clamp(1.0 - (length(_8922) / _2791._m1[_1344._m0[_8628]]._m0.w), 0.0, 1.0);
                                if (_8931 <= 0.0)
                                {
                                    _15768 = _15149;
                                    _15767 = _15146;
                                    break;
                                }
                                float3 _8945 = fast::normalize(_325._m2 * float4(_8922, 0.0)).xyz;
                                float _8960 = dot(_8945, _15131);
                                float _15615;
                                if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                                {
                                    _15615 = abs(_8960);
                                }
                                else
                                {
                                    _15615 = fast::max(0.0, _8960);
                                }
                                if ((_8931 * _15615) <= 0.0)
                                {
                                    _15768 = _15149;
                                    _15767 = _15146;
                                    break;
                                }
                                float3 _9032 = (_2791._m1[_1344._m0[_8628]]._m1.xyz * _2791._m1[_1344._m0[_8628]]._m1.w) * _325._m13;
                                float3 _9045 = powr(fast::max(mix(float3(dot(_9032, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9032, float3(_325._m14)) * _8931, float3(0.0)), float3(2.2000000476837158203125));
                                float _15673;
                                do
                                {
                                    if (_2791._m1[_1344._m0[_8628]]._m2.x < 0.0)
                                    {
                                        _15673 = 1.0;
                                        break;
                                    }
                                    float2 _9108 = float2(int2(_2139.get_width(), _2139.get_height()));
                                    float2 _9115 = _2791._m1[_1344._m0[_8628]]._m2 / _9108;
                                    float3 _9125 = _3300._m0 - _2791._m1[_1344._m0[_8628]]._m0.xyz;
                                    float _9137 = ((_2791._m1[_1344._m0[_8628]]._m0.w * 3.0) * (length(_9125) / _2791._m1[_1344._m0[_8628]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9159 = (_3300._m0 + ((_3300._m1 * _9137) * (1.0 - fast::max(dot(_3300._m1, fast::normalize(-_9125)), 0.0)))) - _2791._m1[_1344._m0[_8628]]._m0.xyz;
                                    float _9165 = length(_9159) / _2791._m1[_1344._m0[_8628]]._m0.w;
                                    float3 _9296 = abs(_9159);
                                    float _9298 = _9296.x;
                                    float _9300 = _9296.y;
                                    bool _9301 = _9298 >= _9300;
                                    bool _9309;
                                    if (_9301)
                                    {
                                        _9309 = _9298 >= _9296.z;
                                    }
                                    else
                                    {
                                        _9309 = _9301;
                                    }
                                    int _15618;
                                    if (_9309)
                                    {
                                        _15618 = (_9159.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9335 = _9300 >= _9298;
                                        bool _9343;
                                        if (_9335)
                                        {
                                            _9343 = _9300 >= _9296.z;
                                        }
                                        else
                                        {
                                            _9343 = _9335;
                                        }
                                        int _15620;
                                        if (_9343)
                                        {
                                            _15620 = (_9159.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15620 = (_9159.z > 0.0) ? 4 : 5;
                                        }
                                        _15618 = _15620;
                                    }
                                    float3 _15623;
                                    float3 _15628;
                                    if (_15618 == 0)
                                    {
                                        _15628 = float3(0.0, -1.0, 0.0);
                                        _15623 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15624;
                                        float3 _15629;
                                        if (_15618 == 1)
                                        {
                                            _15629 = float3(0.0, -1.0, 0.0);
                                            _15624 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15625;
                                            float3 _15630;
                                            if (_15618 == 2)
                                            {
                                                _15630 = float3(0.0, 0.0, 1.0);
                                                _15625 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9407 = _15618 == 3;
                                                float3 _15626;
                                                if (_9407)
                                                {
                                                    _15626 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15626 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15618 == 4));
                                                }
                                                _15630 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9407));
                                                _15625 = _15626;
                                            }
                                            _15629 = _15630;
                                            _15624 = _15625;
                                        }
                                        _15628 = _15629;
                                        _15623 = _15624;
                                    }
                                    float2 _9177 = float2(0.5) / _9108;
                                    float2 _9180 = _9115 + _9177;
                                    float2 _9186 = (_9115 + float2(0.03125)) - _9177;
                                    float _9193 = _8931 * fast::clamp(1.0 - (_3310 * 0.00048828125), 0.0, 1.0);
                                    int _15633;
                                    if (_9193 > 0.300000011920928955078125)
                                    {
                                        _15633 = 1;
                                    }
                                    else
                                    {
                                        _15633 = (_9193 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9206 = max(1, (_325._m18 / _15633));
                                    float _15635;
                                    _15635 = 0.0;
                                    float _9280;
                                    for (int _15634 = 0; _15634 < _9206; _15635 = _9280, _15634++)
                                    {
                                        float3 _9252 = _9159 + (((_15623 * ((_8315 * _2406[_15634].x) - (_8313 * _2406[_15634].y))) - (_15628 * ((_8313 * _2406[_15634].x) + (_8315 * _2406[_15634].y)))) * _9137);
                                        float3 _9424 = abs(_9252);
                                        float _9426 = _9424.x;
                                        float _9428 = _9424.y;
                                        bool _9429 = _9426 >= _9428;
                                        bool _9437;
                                        if (_9429)
                                        {
                                            _9437 = _9426 >= _9424.z;
                                        }
                                        else
                                        {
                                            _9437 = _9429;
                                        }
                                        float _15636;
                                        float _15641;
                                        float _15646;
                                        int _15651;
                                        if (_9437)
                                        {
                                            bool _9443 = _9252.x > 0.0;
                                            float _15637;
                                            if (_9443)
                                            {
                                                _15637 = -_9252.z;
                                            }
                                            else
                                            {
                                                _15637 = _9252.z;
                                            }
                                            _15651 = _9443 ? 0 : 1;
                                            _15646 = _9426;
                                            _15641 = -_9252.y;
                                            _15636 = _15637;
                                        }
                                        else
                                        {
                                            bool _9463 = _9428 >= _9426;
                                            bool _9471;
                                            if (_9463)
                                            {
                                                _9471 = _9428 >= _9424.z;
                                            }
                                            else
                                            {
                                                _9471 = _9463;
                                            }
                                            float _15638;
                                            float _15643;
                                            float _15648;
                                            int _15653;
                                            if (_9471)
                                            {
                                                bool _9477 = _9252.y > 0.0;
                                                float _15644;
                                                if (_9477)
                                                {
                                                    _15644 = _9252.z;
                                                }
                                                else
                                                {
                                                    _15644 = -_9252.z;
                                                }
                                                _15653 = _9477 ? 2 : 3;
                                                _15648 = _9428;
                                                _15643 = _15644;
                                                _15638 = _9252.x;
                                            }
                                            else
                                            {
                                                bool _9495 = _9252.z > 0.0;
                                                float _15640;
                                                if (_9495)
                                                {
                                                    _15640 = _9252.x;
                                                }
                                                else
                                                {
                                                    _15640 = -_9252.x;
                                                }
                                                _15653 = _9495 ? 4 : 5;
                                                _15648 = _9424.z;
                                                _15643 = -_9252.y;
                                                _15638 = _15640;
                                            }
                                            _15651 = _15653;
                                            _15646 = _15648;
                                            _15641 = _15643;
                                            _15636 = _15638;
                                        }
                                        float2 _9520 = (float2(_15636, _15641) / float2(2.0 * _15646)) + float2(0.5);
                                        _9520.y = 1.0 - _9520.y;
                                        float3 _9276 = float3(fast::clamp(_9115 + (_9520 * float2(0.03125)), _9180, _9186), _9165);
                                        float _15656;
                                        do
                                        {
                                            if (_15651 == 0)
                                            {
                                                _15656 = _2139.sample_compare(_2139Smplr, _9276.xy, _9165);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15651 == 1)
                                                {
                                                    _15656 = _2150.sample_compare(_2150Smplr, _9276.xy, _9165);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15651 == 2)
                                                    {
                                                        _15656 = _2161.sample_compare(_2161Smplr, _9276.xy, _9165);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15651 == 3)
                                                        {
                                                            _15656 = _2172.sample_compare(_2172Smplr, _9276.xy, _9165);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15651 == 4)
                                                            {
                                                                _15656 = _2183.sample_compare(_2183Smplr, _9276.xy, _9165);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15656 = _2190.sample_compare(_2190Smplr, _9276.xy, _9165);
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
                                        _9280 = _15635 + _15656;
                                    }
                                    _15673 = _15635 / float(_9206);
                                    break;
                                } while(false);
                                if (_15673 <= 0.0)
                                {
                                    _15768 = _15149;
                                    _15767 = _15146;
                                    break;
                                }
                                _15768 = _15149 + ((_9045 * _15615) * _15673);
                                _15767 = _15146 + (((_9045 * _15673) * _14717.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8945 + _3305), _15131)), _15130.w));
                                break;
                            } while(false);
                        }
                        _15148 = _15149;
                        _15145 = _15146;
                    }
                    else
                    {
                        _15148 = float3(0.0);
                        _15145 = float3(0.0);
                    }
                    float3 _15144;
                    float3 _15147;
                    _15147 = _15148;
                    _15144 = _15145;
                    spvUnsafeArray<uint4, 4> _8596;
                    float3 _16511;
                    float3 _16512;
                    for (int _15135 = 0; _15135 < _2821._m0; _15147 = _16512, _15144 = _16511, _15135++)
                    {
                        _8596[0] = _2828._m0[0u];
                        _8596[1] = _2828._m0[1u];
                        _8596[2] = _2828._m0[2u];
                        _8596[3] = _2828._m0[3u];
                        if ((_8596[_15135 >> 7][(_15135 >> 5) & 3] & (1u << uint(_15135 & 31))) != 0u)
                        {
                            float3 _15587;
                            float3 _15588;
                            do
                            {
                                float3 _9646 = _2821._m1[_15135]._m0.xyz - _3300._m0;
                                float _9655 = fast::clamp(1.0 - (length(_9646) / _2821._m1[_15135]._m0.w), 0.0, 1.0);
                                if (_9655 <= 0.0)
                                {
                                    _15588 = _15147;
                                    _15587 = _15144;
                                    break;
                                }
                                float3 _9669 = fast::normalize(_325._m2 * float4(_9646, 0.0)).xyz;
                                float _9684 = dot(_9669, _15131);
                                float _15435;
                                if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                                {
                                    _15435 = abs(_9684);
                                }
                                else
                                {
                                    _15435 = fast::max(0.0, _9684);
                                }
                                if ((_9655 * _15435) <= 0.0)
                                {
                                    _15588 = _15147;
                                    _15587 = _15144;
                                    break;
                                }
                                float3 _9756 = (_2821._m1[_15135]._m1.xyz * _2821._m1[_15135]._m1.w) * _325._m13;
                                float3 _9769 = powr(fast::max(mix(float3(dot(_9756, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9756, float3(_325._m14)) * _9655, float3(0.0)), float3(2.2000000476837158203125));
                                float _15493;
                                do
                                {
                                    if (_2821._m1[_15135]._m2.x < 0.0)
                                    {
                                        _15493 = 1.0;
                                        break;
                                    }
                                    float2 _9832 = float2(int2(_2139.get_width(), _2139.get_height()));
                                    float2 _9839 = _2821._m1[_15135]._m2 / _9832;
                                    float3 _9849 = _3300._m0 - _2821._m1[_15135]._m0.xyz;
                                    float _9861 = ((_2821._m1[_15135]._m0.w * 3.0) * (length(_9849) / _2821._m1[_15135]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9883 = (_3300._m0 + ((_3300._m1 * _9861) * (1.0 - fast::max(dot(_3300._m1, fast::normalize(-_9849)), 0.0)))) - _2821._m1[_15135]._m0.xyz;
                                    float _9889 = length(_9883) / _2821._m1[_15135]._m0.w;
                                    float3 _10020 = abs(_9883);
                                    float _10022 = _10020.x;
                                    float _10024 = _10020.y;
                                    bool _10025 = _10022 >= _10024;
                                    bool _10033;
                                    if (_10025)
                                    {
                                        _10033 = _10022 >= _10020.z;
                                    }
                                    else
                                    {
                                        _10033 = _10025;
                                    }
                                    int _15438;
                                    if (_10033)
                                    {
                                        _15438 = (_9883.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10059 = _10024 >= _10022;
                                        bool _10067;
                                        if (_10059)
                                        {
                                            _10067 = _10024 >= _10020.z;
                                        }
                                        else
                                        {
                                            _10067 = _10059;
                                        }
                                        int _15440;
                                        if (_10067)
                                        {
                                            _15440 = (_9883.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15440 = (_9883.z > 0.0) ? 4 : 5;
                                        }
                                        _15438 = _15440;
                                    }
                                    float3 _15443;
                                    float3 _15448;
                                    if (_15438 == 0)
                                    {
                                        _15448 = float3(0.0, -1.0, 0.0);
                                        _15443 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15444;
                                        float3 _15449;
                                        if (_15438 == 1)
                                        {
                                            _15449 = float3(0.0, -1.0, 0.0);
                                            _15444 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15445;
                                            float3 _15450;
                                            if (_15438 == 2)
                                            {
                                                _15450 = float3(0.0, 0.0, 1.0);
                                                _15445 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10131 = _15438 == 3;
                                                float3 _15446;
                                                if (_10131)
                                                {
                                                    _15446 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15446 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15438 == 4));
                                                }
                                                _15450 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10131));
                                                _15445 = _15446;
                                            }
                                            _15449 = _15450;
                                            _15444 = _15445;
                                        }
                                        _15448 = _15449;
                                        _15443 = _15444;
                                    }
                                    float2 _9901 = float2(0.5) / _9832;
                                    float2 _9904 = _9839 + _9901;
                                    float2 _9910 = (_9839 + float2(0.03125)) - _9901;
                                    float _9917 = _9655 * fast::clamp(1.0 - (_3310 * 0.00048828125), 0.0, 1.0);
                                    int _15453;
                                    if (_9917 > 0.300000011920928955078125)
                                    {
                                        _15453 = 1;
                                    }
                                    else
                                    {
                                        _15453 = (_9917 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9930 = max(1, (_325._m18 / _15453));
                                    float _15455;
                                    _15455 = 0.0;
                                    float _10004;
                                    for (int _15454 = 0; _15454 < _9930; _15455 = _10004, _15454++)
                                    {
                                        float3 _9976 = _9883 + (((_15443 * ((_8315 * _2406[_15454].x) - (_8313 * _2406[_15454].y))) - (_15448 * ((_8313 * _2406[_15454].x) + (_8315 * _2406[_15454].y)))) * _9861);
                                        float3 _10148 = abs(_9976);
                                        float _10150 = _10148.x;
                                        float _10152 = _10148.y;
                                        bool _10153 = _10150 >= _10152;
                                        bool _10161;
                                        if (_10153)
                                        {
                                            _10161 = _10150 >= _10148.z;
                                        }
                                        else
                                        {
                                            _10161 = _10153;
                                        }
                                        float _15456;
                                        float _15461;
                                        float _15466;
                                        int _15471;
                                        if (_10161)
                                        {
                                            bool _10167 = _9976.x > 0.0;
                                            float _15457;
                                            if (_10167)
                                            {
                                                _15457 = -_9976.z;
                                            }
                                            else
                                            {
                                                _15457 = _9976.z;
                                            }
                                            _15471 = _10167 ? 0 : 1;
                                            _15466 = _10150;
                                            _15461 = -_9976.y;
                                            _15456 = _15457;
                                        }
                                        else
                                        {
                                            bool _10187 = _10152 >= _10150;
                                            bool _10195;
                                            if (_10187)
                                            {
                                                _10195 = _10152 >= _10148.z;
                                            }
                                            else
                                            {
                                                _10195 = _10187;
                                            }
                                            float _15458;
                                            float _15463;
                                            float _15468;
                                            int _15473;
                                            if (_10195)
                                            {
                                                bool _10201 = _9976.y > 0.0;
                                                float _15464;
                                                if (_10201)
                                                {
                                                    _15464 = _9976.z;
                                                }
                                                else
                                                {
                                                    _15464 = -_9976.z;
                                                }
                                                _15473 = _10201 ? 2 : 3;
                                                _15468 = _10152;
                                                _15463 = _15464;
                                                _15458 = _9976.x;
                                            }
                                            else
                                            {
                                                bool _10219 = _9976.z > 0.0;
                                                float _15460;
                                                if (_10219)
                                                {
                                                    _15460 = _9976.x;
                                                }
                                                else
                                                {
                                                    _15460 = -_9976.x;
                                                }
                                                _15473 = _10219 ? 4 : 5;
                                                _15468 = _10148.z;
                                                _15463 = -_9976.y;
                                                _15458 = _15460;
                                            }
                                            _15471 = _15473;
                                            _15466 = _15468;
                                            _15461 = _15463;
                                            _15456 = _15458;
                                        }
                                        float2 _10244 = (float2(_15456, _15461) / float2(2.0 * _15466)) + float2(0.5);
                                        _10244.y = 1.0 - _10244.y;
                                        float3 _10000 = float3(fast::clamp(_9839 + (_10244 * float2(0.03125)), _9904, _9910), _9889);
                                        float _15476;
                                        do
                                        {
                                            if (_15471 == 0)
                                            {
                                                _15476 = _2139.sample_compare(_2139Smplr, _10000.xy, _9889);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15471 == 1)
                                                {
                                                    _15476 = _2150.sample_compare(_2150Smplr, _10000.xy, _9889);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15471 == 2)
                                                    {
                                                        _15476 = _2161.sample_compare(_2161Smplr, _10000.xy, _9889);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15471 == 3)
                                                        {
                                                            _15476 = _2172.sample_compare(_2172Smplr, _10000.xy, _9889);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15471 == 4)
                                                            {
                                                                _15476 = _2183.sample_compare(_2183Smplr, _10000.xy, _9889);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15476 = _2190.sample_compare(_2190Smplr, _10000.xy, _9889);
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
                                        _10004 = _15455 + _15476;
                                    }
                                    _15493 = _15455 / float(_9930);
                                    break;
                                } while(false);
                                if (_15493 <= 0.0)
                                {
                                    _15588 = _15147;
                                    _15587 = _15144;
                                    break;
                                }
                                _15588 = _15147 + ((_9769 * _15435) * _15493);
                                _15587 = _15144 + (((_9769 * _15493) * _14717.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9669 + _3305), _15131)), _15130.w));
                                break;
                            } while(false);
                            _16512 = _15588;
                            _16511 = _15587;
                        }
                        else
                        {
                            _16512 = _15147;
                            _16511 = _15144;
                        }
                    }
                    float3 _15198;
                    do
                    {
                        float4 _10420 = _1401.sample(_1401Smplr, _3300._m7);
                        float3 _10428 = ((_10420.xyz * 2.0) - float3(1.0)) * _325._m15;
                        float _10346 = length(_10428);
                        if (_10346 == 0.0)
                        {
                            _15198 = _15147;
                            break;
                        }
                        float _10372 = _10346 * ((dot(_3300._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _10428)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10372 == 0.0)
                        {
                            _15198 = _15147;
                            break;
                        }
                        float3 _10388 = (_3300._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                        float3 _10443 = floor(_10388);
                        float3 _10446 = _10388 - _10443;
                        float3 _10454 = (_10446 * _10446) * (float3(3.0) - (_10446 * 2.0));
                        float3 _10528 = fract(_10443 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10537 = _10528 + float3(dot(_10528, _10528.yxz + float3(19.1900005340576171875)));
                        float _10539 = _10537.x;
                        float _10541 = _10537.y;
                        float _10544 = _10537.z;
                        float3 _10571 = fract((_10443 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10580 = _10571 + float3(dot(_10571, _10571.yxz + float3(19.1900005340576171875)));
                        float _10582 = _10580.x;
                        float _10584 = _10580.y;
                        float _10587 = _10580.z;
                        float _10468 = _10454.x;
                        float3 _10614 = fract((_10443 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10623 = _10614 + float3(dot(_10614, _10614.yxz + float3(19.1900005340576171875)));
                        float _10625 = _10623.x;
                        float _10627 = _10623.y;
                        float _10630 = _10623.z;
                        float3 _10657 = fract((_10443 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10666 = _10657 + float3(dot(_10657, _10657.yxz + float3(19.1900005340576171875)));
                        float _10668 = _10666.x;
                        float _10670 = _10666.y;
                        float _10673 = _10666.z;
                        float _10486 = _10454.z;
                        float3 _10700 = fract((_10443 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10709 = _10700 + float3(dot(_10700, _10700.yxz + float3(19.1900005340576171875)));
                        float _10711 = _10709.x;
                        float _10713 = _10709.y;
                        float _10716 = _10709.z;
                        float3 _10743 = fract((_10443 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10752 = _10743 + float3(dot(_10743, _10743.yxz + float3(19.1900005340576171875)));
                        float _10754 = _10752.x;
                        float _10756 = _10752.y;
                        float _10759 = _10752.z;
                        float3 _10786 = fract((_10443 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10795 = _10786 + float3(dot(_10786, _10786.yxz + float3(19.1900005340576171875)));
                        float _10797 = _10795.x;
                        float _10799 = _10795.y;
                        float _10802 = _10795.z;
                        float3 _10829 = fract((_10443 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10838 = _10829 + float3(dot(_10829, _10829.yxz + float3(19.1900005340576171875)));
                        float _10840 = _10838.x;
                        float _10842 = _10838.y;
                        float _10845 = _10838.z;
                        float _10523 = mix(mix(mix(dot(_10446, float3(-1.0) + (fract(float3((_10539 + _10541) * _10544, (_10539 + _10544) * _10541, (_10541 + _10544) * _10539)) * 2.0)), dot(_10446 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10582 + _10584) * _10587, (_10582 + _10587) * _10584, (_10584 + _10587) * _10582)) * 2.0)), _10468), mix(dot(_10446 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10625 + _10627) * _10630, (_10625 + _10630) * _10627, (_10627 + _10630) * _10625)) * 2.0)), dot(_10446 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10668 + _10670) * _10673, (_10668 + _10673) * _10670, (_10670 + _10673) * _10668)) * 2.0)), _10468), _10486), mix(mix(dot(_10446 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10711 + _10713) * _10716, (_10711 + _10716) * _10713, (_10713 + _10716) * _10711)) * 2.0)), dot(_10446 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10754 + _10756) * _10759, (_10754 + _10759) * _10756, (_10756 + _10759) * _10754)) * 2.0)), _10468), mix(dot(_10446 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10797 + _10799) * _10802, (_10797 + _10802) * _10799, (_10799 + _10802) * _10797)) * 2.0)), dot(_10446 - float3(1.0), float3(-1.0) + (fract(float3((_10840 + _10842) * _10845, (_10840 + _10845) * _10842, (_10842 + _10845) * _10840)) * 2.0)), _10468), _10486), _10454.y);
                        _15198 = _15147 + fast::max(float3(0.0), ((_8752 + _15147) * _10372) * fast::clamp(powr(1.019999980926513671875 - abs(_10523), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _10890 = (_999._m7 & 112) != int(0u);
                    bool _10894 = (_999._m7 & 8) != int(0u);
                    bool _10897 = _999._m14 != 0;
                    float3 _15200;
                    float3 _15201;
                    _15201 = _15198;
                    _15200 = _15144;
                    float3 _16525;
                    float3 _16526;
                    float _16671;
                    float _15348;
                    for (int _15199 = 0; _15199 < _325._m27; _15348 = _16671, _15201 = _16526, _15200 = _16525, _15199++)
                    {
                        float3 _10917 = fast::normalize(_325._m2 * float4(_325._m29[_15199]._m0.xyz, 0.0)).xyz;
                        float _10921 = dot(_10917, _15131);
                        float _15316;
                        if ((_10890 || _10894) || _10897)
                        {
                            _15316 = abs(_10921);
                        }
                        else
                        {
                            _15316 = fast::max(0.0, _10921);
                        }
                        if (_15316 <= 0.0)
                        {
                            _16671 = _15348;
                            _16526 = _15201;
                            _16525 = _15200;
                            continue;
                        }
                        float _15364;
                        if (_325._m29[_15199]._m5 > 0.0)
                        {
                            float _11036 = mix(1.0, _1594.sample(_1594Smplr, (((_3300._m0.xy + (_325._m41.xy * (_325._m41.z - _3300._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15199]._m5 * fast::clamp(1.0 - ((_3300._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                            if (_11036 <= 0.0)
                            {
                                _16671 = _15348;
                                _16526 = _15201;
                                _16525 = _15200;
                                continue;
                            }
                            _15364 = _11036;
                        }
                        else
                        {
                            _15364 = 1.0;
                        }
                        float _15343;
                        do
                        {
                            if (_325._m29[_15199]._m3 == 0)
                            {
                                _15343 = 1.0;
                                break;
                            }
                            float2 _11088 = float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy);
                            bool _15335;
                            float _15344;
                            int _15319 = 0;
                            for (;;)
                            {
                                if (_15319 < _325._m29[_15199]._m3)
                                {
                                    int _11171 = _15319 / 4;
                                    int _11173 = spvSMod(_15319, 4);
                                    float4 _11189 = _325._m29[_15199]._m7[_15319] * float4(_3300._m0 + (_8698 * _325._m29[_15199]._m2[_11171][_11173]), 1.0);
                                    float _11192 = _11189.x * 0.5;
                                    float _11193 = _11192 + 0.5;
                                    float _11196 = _11189.y * 0.5;
                                    float _11197 = 0.5 - _11196;
                                    float _11199 = _11189.z;
                                    float3 _11200 = float3(_11193, _11197, _11199);
                                    float _11216 = _11088.x * 2.0;
                                    float _11217 = fast::min(fast::min(_11193, _11197), fast::min(0.5 - _11192, _11196 + 0.5)) - _11216;
                                    if ((isunordered(_11217, 0.0) || _11217 < 0.0))
                                    {
                                        _15319++;
                                        continue;
                                    }
                                    float _11265 = float(_325._m29[_15199]._m4 + _15319);
                                    int _15320;
                                    float _15321;
                                    _15321 = 0.0;
                                    _15320 = -1;
                                    float _15342;
                                    for (; _15320 <= 1; _15321 = _15342, _15320++)
                                    {
                                        _15342 = _15321;
                                        for (int _15340 = -1; _15340 <= 1; )
                                        {
                                            float4 _11292 = float4(_11200.xy + (float2(float(_15320), float(_15340)) * _11088), _11265, _11199);
                                            _15342 += _1709.sample_compare(_1709Smplr, _11292.xy, uint(rint(_11292.z)), _11199);
                                            _15340++;
                                            continue;
                                        }
                                    }
                                    float _11306 = _15321 * 0.111111111938953399658203125;
                                    int _11237 = _15319 + 1;
                                    bool _11243 = _325._m29[_15199]._m6 > 0.0;
                                    float _15322;
                                    if ((_11237 == _325._m29[_15199]._m3) && _11243)
                                    {
                                        _15322 = mix(1.0, _11306, fast::clamp(_11217 / _325._m29[_15199]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15322 = _11306;
                                    }
                                    float _11113 = _11217 * 10.0;
                                    bool _11115 = _11113 < 1.0;
                                    bool _11122;
                                    if (_11115)
                                    {
                                        _11122 = _11237 < _325._m29[_15199]._m3;
                                    }
                                    else
                                    {
                                        _11122 = _11115;
                                    }
                                    float _15332;
                                    if (_11122)
                                    {
                                        float4 _11331 = _325._m29[_15199]._m7[_11237] * float4(_3300._m0 + (_8698 * _325._m29[_15199]._m2[_11237 / 4][spvSMod(_11237, 4)]), 1.0);
                                        float _11334 = _11331.x * 0.5;
                                        float _11335 = _11334 + 0.5;
                                        float _11338 = _11331.y * 0.5;
                                        float _11339 = 0.5 - _11338;
                                        float _11341 = _11331.z;
                                        float3 _11342 = float3(_11335, _11339, _11341);
                                        float _11359 = fast::min(fast::min(_11335, _11339), fast::min(0.5 - _11334, _11338 + 0.5)) - _11216;
                                        float _15333;
                                        if (_11359 >= 0.0)
                                        {
                                            float _11407 = float(_325._m29[_15199]._m4 + _11237);
                                            int _15327;
                                            float _15328;
                                            _15328 = 0.0;
                                            _15327 = -1;
                                            float _15339;
                                            for (; _15327 <= 1; _15328 = _15339, _15327++)
                                            {
                                                _15339 = _15328;
                                                for (int _15337 = -1; _15337 <= 1; )
                                                {
                                                    float4 _11434 = float4(_11342.xy + (float2(float(_15327), float(_15337)) * _11088), _11407, _11341);
                                                    _15339 += _1709.sample_compare(_1709Smplr, _11434.xy, uint(rint(_11434.z)), _11341);
                                                    _15337++;
                                                    continue;
                                                }
                                            }
                                            float _11448 = _15328 * 0.111111111938953399658203125;
                                            float _15329;
                                            if (((_15319 + 2) == _325._m29[_15199]._m3) && _11243)
                                            {
                                                _15329 = mix(1.0, _11448, fast::clamp(_11359 / _325._m29[_15199]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15329 = _11448;
                                            }
                                            _15333 = mix(_15329, _15322, _11113);
                                        }
                                        else
                                        {
                                            float _15334;
                                            if (_11243)
                                            {
                                                _15334 = mix(1.0, _15322, _11113);
                                            }
                                            else
                                            {
                                                _15334 = _15322;
                                            }
                                            _15333 = _15334;
                                        }
                                        _15332 = _15333;
                                    }
                                    else
                                    {
                                        _15332 = _15322;
                                    }
                                    _15344 = _15332;
                                    _15335 = true;
                                    break;
                                }
                                else
                                {
                                    _15344 = _15348;
                                    _15335 = false;
                                    break;
                                }
                            }
                            if (_15335)
                            {
                                _15343 = _15344;
                                break;
                            }
                            _15343 = 1.0;
                            break;
                        } while(false);
                        float _10963 = _15364 * _15343;
                        if (_10963 <= 0.0)
                        {
                            _16671 = _15343;
                            _16526 = _15201;
                            _16525 = _15200;
                            continue;
                        }
                        float3 _11468 = (_325._m29[_15199]._m1.xyz * _325._m29[_15199]._m1.w) * _325._m13;
                        float3 _11481 = powr(fast::max(mix(float3(dot(_11468, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11468, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _16671 = _15343;
                        _16526 = _15201 + ((_11481 * _15316) * _10963);
                        _16525 = _15200 + (((_11481 * _10963) * _14717.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10917 + _3305), _15131)), _15130.w));
                    }
                    _15208 = _15200;
                    _15203 = _15201;
                    _15202 = _8752;
                }
                else
                {
                    _15208 = float3(0.0);
                    _15203 = float3(0.0);
                    _15202 = float3(0.0);
                }
                float3 _15217;
                float3 _15218;
                float3 _15219;
                if (_8301 > 0.0)
                {
                    float3 _8339 = float3(_8301);
                    bool _11533;
                    if (_3320)
                    {
                        _11533 = (_999._m7 & 120) == 0;
                    }
                    else
                    {
                        _11533 = _3320;
                    }
                    float3 _11536 = fast::normalize(_3300._m1);
                    float3 _15205;
                    _15205 = float3(0.0);
                    float3 _16527;
                    for (int _15204 = 0; _15204 < _325._m27; _15205 = _16527, _15204++)
                    {
                        float _11549 = dot(_325._m29[_15204]._m0.xyz, _11536);
                        float _15294;
                        if (_11533)
                        {
                            _15294 = fast::max(0.0, _11549);
                        }
                        else
                        {
                            _15294 = abs(_11549);
                        }
                        if (_15294 <= 0.0)
                        {
                            _16527 = _15205;
                            continue;
                        }
                        float _15296;
                        if (_325._m29[_15204]._m5 > 0.0)
                        {
                            _15296 = mix(1.0, _1594.sample(_1594Smplr, (((_3300._m0.xy + (_325._m41.xy * (_325._m41.z - _3300._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15204]._m5 * fast::clamp(1.0 - ((_3300._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15296 = 1.0;
                        }
                        float _15309;
                        if (_15296 > 0.0)
                        {
                            float _15299;
                            do
                            {
                                int _11665 = _325._m29[_15204]._m3 - 1;
                                if (_11665 < 0)
                                {
                                    _15299 = 1.0;
                                    break;
                                }
                                float4 _11746 = _325._m29[_15204]._m7[_11665] * float4(_3300._m0 + (_11536 * _325._m29[_15204]._m2[_11665 / 4][spvSMod(_11665, 4)]), 1.0);
                                float _11749 = _11746.x * 0.5;
                                float _11750 = _11749 + 0.5;
                                float _11753 = _11746.y * 0.5;
                                float _11754 = 0.5 - _11753;
                                float _11756 = _11746.z;
                                float _11774 = fast::min(fast::min(_11750, _11754), fast::min(0.5 - _11749, _11753 + 0.5)) - ((float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_11774, 0.0) || _11774 < 0.0))
                                {
                                    _15299 = 1.0;
                                    break;
                                }
                                float4 _11701 = float4(_11750, _11754, float(_325._m29[_15204]._m4 + _11665), _11756);
                                float _11703 = _1709.sample_compare(_1709Smplr, _11701.xy, uint(rint(_11701.z)), _11756);
                                float _15298;
                                if (_325._m29[_15204]._m6 > 0.0)
                                {
                                    _15298 = mix(1.0, _11703, fast::clamp(_11774 / _325._m29[_15204]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15298 = _11703;
                                }
                                _15299 = _15298;
                                break;
                            } while(false);
                            _15309 = _15296 * _15299;
                        }
                        else
                        {
                            _15309 = _15296;
                        }
                        float3 _11796 = (_325._m29[_15204]._m1.xyz * _325._m29[_15204]._m1.w) * _325._m13;
                        _16527 = _15205 + ((powr(fast::max(mix(float3(dot(_11796, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11796, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15294) * _15309);
                    }
                    _15219 = mix(_15202, _3300._m9, _8339);
                    _15218 = mix(_15203, _3300._m10 + _15205, _8339);
                    _15217 = _15208 * (1.0 - _8301);
                }
                else
                {
                    _15219 = _15202;
                    _15218 = _15203;
                    _15217 = _15208;
                }
                float4 _3591 = out.m_3294;
                float3 _11830 = powr(fast::max((powr(fast::max(_3591.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15219 * (1.0 - (in.m_3239 * _325._m16))) + _15218, float3(_999._m19))) + (_15217 * _999._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3294.x = _11830.x;
                out.m_3294.y = _11830.y;
                out.m_3294.z = _11830.z;
            }
            if ((_999._m14 & 262144) == 262144)
            {
                float4 _3617 = out.m_3294;
                float3 _3619 = _3617.xyz + (_15002.xyz * _999._m20);
                out.m_3294.x = _3619.x;
                out.m_3294.y = _3619.y;
                out.m_3294.z = _3619.z;
            }
            float4 _3627 = out.m_3294;
            float4 _15292;
            do
            {
                float _11963 = _325._m6.w * _325._m34;
                float3 _12037 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _12038 = -_12037;
                float _11990 = _12038.z;
                float _11994 = fast::min(_11990, _3300._m0.z);
                float _11998 = fast::max(_11990, _3300._m0.z);
                float _12001 = _11998 - _11994;
                float _15269;
                if (_12001 > 1.0)
                {
                    _15269 = ((fast::min(_11998, _325._m35) - fast::min(_11994, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_11994, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_11998, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _12001;
                }
                else
                {
                    _15269 = exp((-fast::max((0.5 * (_11994 + _11998)) - _325._m35, 0.0)) / _325._m37);
                }
                float _11977 = _11963 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3310 * mix(_15269, 1.0, _325._m36));
                float _15274;
                do
                {
                    if (_325._m6.w <= 0.0)
                    {
                        _15274 = 0.0;
                        break;
                    }
                    float _15270;
                    do
                    {
                        if (_325._m28.y <= 0.0)
                        {
                            _15270 = 0.0;
                            break;
                        }
                        _15270 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_12038, _3300._m0));
                        break;
                    } while(false);
                    float _15273;
                    do
                    {
                        if (_325._m7.w <= 0.0)
                        {
                            _15273 = 0.0;
                            break;
                        }
                        float _15272;
                        _15272 = 0.0;
                        for (int _15271 = 0; _15271 < 16; )
                        {
                            float2 _12205 = mix(_12038.xy, _3300._m0.xy, float2((float(_15271) + 0.5) * 0.0625));
                            float2 _12216 = fast::min(_12205 - _325._m8.xy, _325._m8.zw - _12205);
                            _15272 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_12216.x, _12216.y)));
                            _15271++;
                            continue;
                        }
                        _15273 = 1.0 - exp(-(((_15272 * 0.375) * distance(_12038.xy, _3300._m0.xy)) / _325._m7.w));
                        break;
                    } while(false);
                    _15274 = _325._m6.w * fast::max(_15270, _15273);
                    break;
                } while(false);
                float _15281;
                if ((_999._m14 & 16777216) == 16777216)
                {
                    _15281 = 1.0 - smoothstep(_999._m24, _999._m25, _3310);
                }
                else
                {
                    _15281 = 1.0;
                }
                if ((_999._m14 & 67108864) == 67108864)
                {
                    float3 _11872 = mix(_3627.xyz, _325._m6.xyz, float3(_11977));
                    float4 _14953;
                    _14953.x = _11872.x;
                    _14953.y = _11872.y;
                    _14953.z = _11872.z;
                    float3 _12256 = fast::normalize(_3300._m0 + _12037);
                    float4 _12290 = _898.sample(_898Smplr, float3(-_12256.x, _12256.yz));
                    float _12313 = fast::max(dot(_12256, _325._m31.xyz), 0.0);
                    float _12317 = 1.0 - abs(_12256.z);
                    float _15287;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15287 = 0.0;
                            break;
                        }
                        float3 _12372 = fast::normalize(_12256);
                        float _12374 = _12372.z;
                        float _15286;
                        if (_12374 > 0.0)
                        {
                            _15286 = fast::clamp((fast::max(_325._m35 - _11990, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11990, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12374 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15286 = 1.0;
                        }
                        _15287 = (_11963 * (1.0 - smoothstep(0.0, _325._m7.z, _12374))) * mix(_15286, 1.0, _325._m36);
                        break;
                    } while(false);
                    _15292 = float4(mix(_14953.xyz, mix((_12290.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12313 * _12313) * _12313) * _12313) * _12317) * _12317) + (0.5 * powr(_12313, 64.0)))), _325._m6.xyz, float3(fast::max(_15287, _325._m6.w * _325._m30.w))), float3(_15274)), _3627.w * _15281);
                    break;
                }
                float4 _15293;
                if (_999._m26 < 0.0)
                {
                    if (_15281 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _11913 = mix(_3627.xyz, _325._m6.xyz, float3(_11977));
                    float4 _14975 = _3627;
                    _14975.x = _11913.x;
                    _14975.y = _11913.y;
                    _14975.z = _11913.z;
                    float3 _12457 = fast::normalize(_3300._m0 + _12037);
                    float4 _12491 = _898.sample(_898Smplr, float3(-_12457.x, _12457.yz));
                    float _12514 = fast::max(dot(_12457, _325._m31.xyz), 0.0);
                    float _12518 = 1.0 - abs(_12457.z);
                    float _15283;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15283 = 0.0;
                            break;
                        }
                        float3 _12573 = fast::normalize(_12457);
                        float _12575 = _12573.z;
                        float _15282;
                        if (_12575 > 0.0)
                        {
                            _15282 = fast::clamp((fast::max(_325._m35 - _11990, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11990, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12575 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15282 = 1.0;
                        }
                        _15283 = (_11963 * (1.0 - smoothstep(0.0, _325._m7.z, _12575))) * mix(_15282, 1.0, _325._m36);
                        break;
                    } while(false);
                    float3 _11926 = mix(_14975.xyz, mix((_12491.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12514 * _12514) * _12514) * _12514) * _12518) * _12518) + (0.5 * powr(_12514, 64.0)))), _325._m6.xyz, float3(fast::max(_15283, _325._m6.w * _325._m30.w))), float3(_15274));
                    float4 _14988 = _14975;
                    _14988.x = _11926.x;
                    _14988.y = _11926.y;
                    _14988.z = _11926.z;
                    _15293 = _14988;
                }
                else
                {
                    _15293 = mix(float4(_999._m26, _999._m26, _999._m26, _999._m27), _3627, float4(((1.0 - _11977) * (1.0 - _15274)) * _15281));
                }
                _15292 = _15293;
                break;
            } while(false);
            out.m_3294 = _15292;
        }
        if (_325._m26 == 1)
        {
            float3 _16010;
            do
            {
                int3 _12702 = clamp(int3(floor(((_3300._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                int _12729 = (((((_12702.z * int(_325._m5._m3.y)) + _12702.y) * int(_325._m5._m3.x)) + _12702.x) * 2) + 1;
                if (_1327._m0[_12729] < 3)
                {
                    _16010 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1327._m0[_12729] < 6)
                    {
                        _16010 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_12729] < 9)
                        {
                            _16010 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16010 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3294.x = _16010.x;
            out.m_3294.y = _16010.y;
            out.m_3294.z = _16010.z;
        }
        break;
    } while(false);
    return out;
}


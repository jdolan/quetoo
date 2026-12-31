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

struct _257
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

struct _319
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _324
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

struct _326
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _319 _m5;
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
    _324 _m29[2];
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
    float4 _m42;
};

struct _1001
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

struct _1329
{
    int _m0[1];
};

struct _1346
{
    int _m0[1];
};

struct _2946
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2948
{
    int _m0;
    _2946 _m1[1];
};

struct _2978
{
    int _m0;
    _2946 _m1[1];
};

struct _2985
{
    uint4 _m0[4];
    float _m1;
};

constant float _15662 = {};
constant float4 _17698 = {};

constant spvUnsafeArray<float2, 16> _2567 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3455 [[color(0)]];
    float m_3413 [[color(1)]];
};

struct main0_in
{
    float3 m_3461_m0 [[user(locn0)]];
    float3 m_3461_m1 [[user(locn1)]];
    float3 m_3461_m2 [[user(locn2)]];
    float3 m_3461_m3 [[user(locn3)]];
    float3 m_3461_m4 [[user(locn4)]];
    float3 m_3461_m5 [[user(locn5)]];
    float2 m_3461_m6 [[user(locn6)]];
    float3 m_3461_m7 [[user(locn7)]];
    float4 m_3461_m8 [[user(locn8)]];
    float3 m_3461_m9 [[user(locn9)]];
    float3 m_3461_m10 [[user(locn10)]];
    float m_3461_m11 [[user(locn11)]];
    float m_3397 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2985& _2987 [[buffer(1)]], constant _1001& _1003 [[buffer(2)]], const device _2948& _2950 [[buffer(3)]], const device _2978& _2980 [[buffer(4)]], const device _1329& _1331 [[buffer(5)]], const device _1346& _1348 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2300 [[texture(1)]], depth2d<float> _2311 [[texture(2)]], depth2d<float> _2322 [[texture(3)]], depth2d<float> _2333 [[texture(4)]], depth2d<float> _2344 [[texture(5)]], depth2d<float> _2351 [[texture(6)]], texture3d<float> _1405 [[texture(7)]], texture3d<float> _1420 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1118 [[texture(10)]], texture2d<float> _1122 [[texture(11)]], depth2d_array<float> _1870 [[texture(12)]], texture2d<float> _1755 [[texture(13)]], texture2d<float> _1482 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2300Smplr [[sampler(1)]], sampler _2311Smplr [[sampler(2)]], sampler _2322Smplr [[sampler(3)]], sampler _2333Smplr [[sampler(4)]], sampler _2344Smplr [[sampler(5)]], sampler _2351Smplr [[sampler(6)]], sampler _1405Smplr [[sampler(7)]], sampler _1420Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1118Smplr [[sampler(10)]], sampler _1122Smplr [[sampler(11)]], sampler _1870Smplr [[sampler(12)]], sampler _1755Smplr [[sampler(13)]], sampler _1482Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3461 = {};
    _3461._m0 = in.m_3461_m0;
    _3461._m1 = in.m_3461_m1;
    _3461._m2 = in.m_3461_m2;
    _3461._m3 = in.m_3461_m3;
    _3461._m4 = in.m_3461_m4;
    _3461._m5 = in.m_3461_m5;
    _3461._m6 = in.m_3461_m6;
    _3461._m7 = in.m_3461_m7;
    _3461._m8 = in.m_3461_m8;
    _3461._m9 = in.m_3461_m9;
    _3461._m10 = in.m_3461_m10;
    _3461._m11 = in.m_3461_m11;
    do
    {
        out.m_3413 = gl_FragCoord.z;
        bool _3418 = _2987._m1 > 0.0;
        bool _3428;
        if (_3418)
        {
            _3428 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2987._m1;
        }
        else
        {
            _3428 = _3418;
        }
        if (_3428)
        {
            discard_fragment();
        }
        bool _3434 = _2987._m1 < 0.0;
        bool _3445;
        if (_3434)
        {
            _3445 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2987._m1);
        }
        else
        {
            _3445 = _3434;
        }
        if (_3445)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3455 = float4(1.0);
            break;
        }
        float3 _3466 = fast::normalize(-_3461._m2);
        float _3471 = length(_3461._m2);
        bool _3481 = _1003._m14 == 0;
        if (_3481)
        {
            float3 _3930 = float3(_3461._m6, 0.0);
            float4 _3931 = _978.sample(_978Smplr, _3930.xy, uint(rint(_3930.z)));
            if ((_1003._m7 & 1024) == 1024)
            {
                if (_3931.w < _1003._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16493;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16493 = float4(0.0);
                    break;
                }
                float3 _3948 = float3(_3461._m6, 3.0);
                _16493 = _978.sample(_978Smplr, _3948.xy, uint(rint(_3948.z)));
                break;
            } while(false);
            float3 _3516 = _3931.xyz * (1.0 - _16493.w);
            _3931.x = _3516.x;
            _3931.y = _3516.y;
            _3931.z = _3516.z;
            float3 _3535 = _3931.xyz + ((_1003._m33[0] * _16493.x).xyz * _16493.w);
            float4 _15042 = _3931;
            _15042.x = _3535.x;
            _15042.y = _3535.y;
            _15042.z = _3535.z;
            float3 _3554 = _15042.xyz + ((_1003._m33[1] * _16493.y).xyz * _16493.w);
            float4 _15050 = _15042;
            _15050.x = _3554.x;
            _15050.y = _3554.y;
            _15050.z = _3554.z;
            float3 _3573 = _15050.xyz + ((_1003._m33[2] * _16493.z).xyz * _16493.w);
            float4 _15058 = _15050;
            _15058.x = _3573.x;
            _15058.y = _3573.y;
            _15058.z = _3573.z;
            float4 _16498;
            if (_328._m26 == 2)
            {
                float3 _16496;
                do
                {
                    int3 _4011 = clamp(int3(floor(((_3461._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4038 = (((((_4011.z * int(_328._m5._m3.y)) + _4011.y) * int(_328._m5._m3.x)) + _4011.x) * 2) + 1;
                    if (_1331._m0[_4038] < 3)
                    {
                        _16496 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_4038] < 6)
                        {
                            _16496 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_4038] < 9)
                            {
                                _16496 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16496 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3960 = _16496 * (0.5 + dot(_15058.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15067 = _15058;
                _15067.x = _3960.x;
                _15067.y = _3960.y;
                _15067.z = _3960.z;
                _16498 = _15067;
            }
            else
            {
                _16498 = _15058;
            }
            out.m_3455 = _16498 * _3461._m8;
            float _4080 = fast::clamp((_3471 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16636;
            float3 _16637;
            float3 _16642;
            if (_4080 < 1.0)
            {
                float4 _16564;
                float3 _16565;
                if ((_1003._m14 & 131072) == 131072)
                {
                    _16565 = fast::normalize(_3461._m3);
                    _16564 = float4(_16498.xyz, powr(1.0 + _1003._m11, 4.0));
                }
                else
                {
                    float3 _4212 = float3(_3461._m6, 1.0);
                    float3 _4223 = float3(_1003._m9, _1003._m9, 1.0);
                    float3 _4247 = float3(_3461._m6, 2.0);
                    float4 _4248 = _978.sample(_978Smplr, _4247.xy, uint(rint(_4247.z)));
                    float2 _4280;
                    _4280.x = _978.calculate_clamped_lod(_978Smplr, _3461._m6);
                    _4280.y = _978.calculate_unclamped_lod(_978Smplr, _3461._m6);
                    float _4302 = powr(1.0 + (_1003._m11 * _4248.w), 4.0);
                    _16565 = fast::normalize(float3x3(_3461._m4, _3461._m5, _3461._m3) * (((_978.sample(_978Smplr, _4212.xy, uint(rint(_4212.z))).xyz * 2.0) - float3(1.0)) * _4223));
                    _16564 = float4(_4248.xyz * _1003._m10, _4302 * fast::min(1.0 / (1.0 + (_4302 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4212.xy, uint(rint(_4212.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4223), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4302 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4212.xy, uint(rint(_4212.z)), level(fast::max(1.0, _4280.x))).xyz * 2.0) - float3(1.0)) * _4223), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4354 = powr(fast::max(_16564.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15082;
                _15082.x = _4354.x;
                _15082.y = _4354.y;
                _15082.z = _4354.z;
                float _4362 = fract(sin(dot(_3461._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4092 = sin(_4362);
                float _4094 = cos(_4362);
                float3 _4477 = fast::normalize(_3461._m1);
                float _4498 = 0.5 * _4477.z;
                float4 _4536 = _1420.sample(_1420Smplr, _3461._m7);
                float4 _4543 = _1420.sample(_1420Smplr, _3461._m7);
                float _4508 = fast::max(0.25, _4536.y) * (1.0 - (_4543.x * _328._m16));
                float3 _16567;
                _16567 = float3(0.0);
                for (int _16566 = 0; _16566 < _328._m27; )
                {
                    float3 _4596 = (_328._m29[_16566]._m1.xyz * _328._m29[_16566]._m1.w) * _328._m13;
                    _16567 += (powr(fast::max(mix(float3(dot(_4596, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4596, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16566]._m0.z, 0.0));
                    _16566++;
                    continue;
                }
                float3 _4531 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4477, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4508, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4498)) + (((_16567 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4508), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4498));
                float3 _16579;
                float3 _16582;
                if (_328._m23 == 0)
                {
                    int3 _4637 = clamp(int3(floor(((_3461._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4658 = ((((_4637.z * int(_328._m5._m3.y)) + _4637.y) * int(_328._m5._m3.x)) + _4637.x) * 2;
                    int _4664 = _4658 + 1;
                    float3 _16580;
                    float3 _16583;
                    _16583 = float3(0.0);
                    _16580 = float3(0.0);
                    float3 _17238;
                    float3 _17239;
                    for (int _16568 = 0; _16568 < _1331._m0[_4664]; _16583 = _17239, _16580 = _17238, _16568++)
                    {
                        int _4407 = _1331._m0[_4658] + _16568;
                        do
                        {
                            float3 _4701 = _2950._m1[_1348._m0[_4407]]._m0.xyz - _3461._m0;
                            float _4710 = fast::clamp(1.0 - (length(_4701) / _2950._m1[_1348._m0[_4407]]._m0.w), 0.0, 1.0);
                            if (_4710 <= 0.0)
                            {
                                _17239 = _16583;
                                _17238 = _16580;
                                break;
                            }
                            float3 _4724 = fast::normalize(_328._m2 * float4(_4701, 0.0)).xyz;
                            float _4739 = dot(_4724, _16565);
                            float _17086;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _17086 = abs(_4739);
                            }
                            else
                            {
                                _17086 = fast::max(0.0, _4739);
                            }
                            if ((_4710 * _17086) <= 0.0)
                            {
                                _17239 = _16583;
                                _17238 = _16580;
                                break;
                            }
                            float3 _4811 = (_2950._m1[_1348._m0[_4407]]._m1.xyz * _2950._m1[_1348._m0[_4407]]._m1.w) * _328._m13;
                            float3 _4824 = powr(fast::max(mix(float3(dot(_4811, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4811, float3(_328._m14)) * _4710, float3(0.0)), float3(2.2000000476837158203125));
                            float _17144;
                            do
                            {
                                if (_2950._m1[_1348._m0[_4407]]._m2.x < 0.0)
                                {
                                    _17144 = 1.0;
                                    break;
                                }
                                float2 _4887 = float2(int2(_2300.get_width(), _2300.get_height()));
                                float2 _4894 = _2950._m1[_1348._m0[_4407]]._m2 / _4887;
                                float3 _4904 = _3461._m0 - _2950._m1[_1348._m0[_4407]]._m0.xyz;
                                float _4916 = ((_2950._m1[_1348._m0[_4407]]._m0.w * 3.0) * (length(_4904) / _2950._m1[_1348._m0[_4407]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4938 = (_3461._m0 + ((_3461._m1 * _4916) * (1.0 - fast::max(dot(_3461._m1, fast::normalize(-_4904)), 0.0)))) - _2950._m1[_1348._m0[_4407]]._m0.xyz;
                                float _4944 = length(_4938) / _2950._m1[_1348._m0[_4407]]._m0.w;
                                float3 _5075 = abs(_4938);
                                float _5077 = _5075.x;
                                float _5079 = _5075.y;
                                bool _5080 = _5077 >= _5079;
                                bool _5088;
                                if (_5080)
                                {
                                    _5088 = _5077 >= _5075.z;
                                }
                                else
                                {
                                    _5088 = _5080;
                                }
                                int _17089;
                                if (_5088)
                                {
                                    _17089 = (_4938.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5114 = _5079 >= _5077;
                                    bool _5122;
                                    if (_5114)
                                    {
                                        _5122 = _5079 >= _5075.z;
                                    }
                                    else
                                    {
                                        _5122 = _5114;
                                    }
                                    int _17091;
                                    if (_5122)
                                    {
                                        _17091 = (_4938.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17091 = (_4938.z > 0.0) ? 4 : 5;
                                    }
                                    _17089 = _17091;
                                }
                                float3 _17094;
                                float3 _17099;
                                if (_17089 == 0)
                                {
                                    _17099 = float3(0.0, -1.0, 0.0);
                                    _17094 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17095;
                                    float3 _17100;
                                    if (_17089 == 1)
                                    {
                                        _17100 = float3(0.0, -1.0, 0.0);
                                        _17095 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17096;
                                        float3 _17101;
                                        if (_17089 == 2)
                                        {
                                            _17101 = float3(0.0, 0.0, 1.0);
                                            _17096 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5186 = _17089 == 3;
                                            float3 _17097;
                                            if (_5186)
                                            {
                                                _17097 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17097 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17089 == 4));
                                            }
                                            _17101 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5186));
                                            _17096 = _17097;
                                        }
                                        _17100 = _17101;
                                        _17095 = _17096;
                                    }
                                    _17099 = _17100;
                                    _17094 = _17095;
                                }
                                float2 _4956 = float2(0.5) / _4887;
                                float2 _4959 = _4894 + _4956;
                                float2 _4965 = (_4894 + float2(0.03125)) - _4956;
                                float _4972 = _4710 * fast::clamp(1.0 - (_3471 * 0.00048828125), 0.0, 1.0);
                                int _17104;
                                if (_4972 > 0.300000011920928955078125)
                                {
                                    _17104 = 1;
                                }
                                else
                                {
                                    _17104 = (_4972 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4985 = max(1, (_328._m18 / _17104));
                                float _17106;
                                _17106 = 0.0;
                                float _5059;
                                for (int _17105 = 0; _17105 < _4985; _17106 = _5059, _17105++)
                                {
                                    float3 _5031 = _4938 + (((_17094 * ((_4094 * _2567[_17105].x) - (_4092 * _2567[_17105].y))) - (_17099 * ((_4092 * _2567[_17105].x) + (_4094 * _2567[_17105].y)))) * _4916);
                                    float3 _5203 = abs(_5031);
                                    float _5205 = _5203.x;
                                    float _5207 = _5203.y;
                                    bool _5208 = _5205 >= _5207;
                                    bool _5216;
                                    if (_5208)
                                    {
                                        _5216 = _5205 >= _5203.z;
                                    }
                                    else
                                    {
                                        _5216 = _5208;
                                    }
                                    float _17107;
                                    float _17112;
                                    float _17117;
                                    int _17122;
                                    if (_5216)
                                    {
                                        bool _5222 = _5031.x > 0.0;
                                        float _17108;
                                        if (_5222)
                                        {
                                            _17108 = -_5031.z;
                                        }
                                        else
                                        {
                                            _17108 = _5031.z;
                                        }
                                        _17122 = _5222 ? 0 : 1;
                                        _17117 = _5205;
                                        _17112 = -_5031.y;
                                        _17107 = _17108;
                                    }
                                    else
                                    {
                                        bool _5242 = _5207 >= _5205;
                                        bool _5250;
                                        if (_5242)
                                        {
                                            _5250 = _5207 >= _5203.z;
                                        }
                                        else
                                        {
                                            _5250 = _5242;
                                        }
                                        float _17109;
                                        float _17114;
                                        float _17119;
                                        int _17124;
                                        if (_5250)
                                        {
                                            bool _5256 = _5031.y > 0.0;
                                            float _17115;
                                            if (_5256)
                                            {
                                                _17115 = _5031.z;
                                            }
                                            else
                                            {
                                                _17115 = -_5031.z;
                                            }
                                            _17124 = _5256 ? 2 : 3;
                                            _17119 = _5207;
                                            _17114 = _17115;
                                            _17109 = _5031.x;
                                        }
                                        else
                                        {
                                            bool _5274 = _5031.z > 0.0;
                                            float _17111;
                                            if (_5274)
                                            {
                                                _17111 = _5031.x;
                                            }
                                            else
                                            {
                                                _17111 = -_5031.x;
                                            }
                                            _17124 = _5274 ? 4 : 5;
                                            _17119 = _5203.z;
                                            _17114 = -_5031.y;
                                            _17109 = _17111;
                                        }
                                        _17122 = _17124;
                                        _17117 = _17119;
                                        _17112 = _17114;
                                        _17107 = _17109;
                                    }
                                    float2 _5299 = (float2(_17107, _17112) / float2(2.0 * _17117)) + float2(0.5);
                                    _5299.y = 1.0 - _5299.y;
                                    float3 _5055 = float3(fast::clamp(_4894 + (_5299 * float2(0.03125)), _4959, _4965), _4944);
                                    float _17127;
                                    do
                                    {
                                        if (_17122 == 0)
                                        {
                                            _17127 = _2300.sample_compare(_2300Smplr, _5055.xy, _4944);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17122 == 1)
                                            {
                                                _17127 = _2311.sample_compare(_2311Smplr, _5055.xy, _4944);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17122 == 2)
                                                {
                                                    _17127 = _2322.sample_compare(_2322Smplr, _5055.xy, _4944);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17122 == 3)
                                                    {
                                                        _17127 = _2333.sample_compare(_2333Smplr, _5055.xy, _4944);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17122 == 4)
                                                        {
                                                            _17127 = _2344.sample_compare(_2344Smplr, _5055.xy, _4944);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17127 = _2351.sample_compare(_2351Smplr, _5055.xy, _4944);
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
                                    _5059 = _17106 + _17127;
                                }
                                _17144 = _17106 / float(_4985);
                                break;
                            } while(false);
                            if (_17144 <= 0.0)
                            {
                                _17239 = _16583;
                                _17238 = _16580;
                                break;
                            }
                            _17239 = _16583 + ((_4824 * _17086) * _17144);
                            _17238 = _16580 + (((_4824 * _17144) * _15082.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4724 + _3466), _16565)), _16564.w));
                            break;
                        } while(false);
                    }
                    _16582 = _16583;
                    _16579 = _16580;
                }
                else
                {
                    _16582 = float3(0.0);
                    _16579 = float3(0.0);
                }
                float3 _16578;
                float3 _16581;
                _16581 = _16582;
                _16578 = _16579;
                spvUnsafeArray<uint4, 4> _4375;
                float3 _17431;
                float3 _17432;
                for (int _16569 = 0; _16569 < _2980._m0; _16581 = _17432, _16578 = _17431, _16569++)
                {
                    _4375[0] = _2987._m0[0u];
                    _4375[1] = _2987._m0[1u];
                    _4375[2] = _2987._m0[2u];
                    _4375[3] = _2987._m0[3u];
                    if ((_4375[_16569 >> 7][(_16569 >> 5) & 3] & (1u << uint(_16569 & 31))) != 0u)
                    {
                        float3 _17058;
                        float3 _17059;
                        do
                        {
                            float3 _5425 = _2980._m1[_16569]._m0.xyz - _3461._m0;
                            float _5434 = fast::clamp(1.0 - (length(_5425) / _2980._m1[_16569]._m0.w), 0.0, 1.0);
                            if (_5434 <= 0.0)
                            {
                                _17059 = _16581;
                                _17058 = _16578;
                                break;
                            }
                            float3 _5448 = fast::normalize(_328._m2 * float4(_5425, 0.0)).xyz;
                            float _5463 = dot(_5448, _16565);
                            float _16906;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _16906 = abs(_5463);
                            }
                            else
                            {
                                _16906 = fast::max(0.0, _5463);
                            }
                            if ((_5434 * _16906) <= 0.0)
                            {
                                _17059 = _16581;
                                _17058 = _16578;
                                break;
                            }
                            float3 _5535 = (_2980._m1[_16569]._m1.xyz * _2980._m1[_16569]._m1.w) * _328._m13;
                            float3 _5548 = powr(fast::max(mix(float3(dot(_5535, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5535, float3(_328._m14)) * _5434, float3(0.0)), float3(2.2000000476837158203125));
                            float _16964;
                            do
                            {
                                if (_2980._m1[_16569]._m2.x < 0.0)
                                {
                                    _16964 = 1.0;
                                    break;
                                }
                                float2 _5611 = float2(int2(_2300.get_width(), _2300.get_height()));
                                float2 _5618 = _2980._m1[_16569]._m2 / _5611;
                                float3 _5628 = _3461._m0 - _2980._m1[_16569]._m0.xyz;
                                float _5640 = ((_2980._m1[_16569]._m0.w * 3.0) * (length(_5628) / _2980._m1[_16569]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5662 = (_3461._m0 + ((_3461._m1 * _5640) * (1.0 - fast::max(dot(_3461._m1, fast::normalize(-_5628)), 0.0)))) - _2980._m1[_16569]._m0.xyz;
                                float _5668 = length(_5662) / _2980._m1[_16569]._m0.w;
                                float3 _5799 = abs(_5662);
                                float _5801 = _5799.x;
                                float _5803 = _5799.y;
                                bool _5804 = _5801 >= _5803;
                                bool _5812;
                                if (_5804)
                                {
                                    _5812 = _5801 >= _5799.z;
                                }
                                else
                                {
                                    _5812 = _5804;
                                }
                                int _16909;
                                if (_5812)
                                {
                                    _16909 = (_5662.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5838 = _5803 >= _5801;
                                    bool _5846;
                                    if (_5838)
                                    {
                                        _5846 = _5803 >= _5799.z;
                                    }
                                    else
                                    {
                                        _5846 = _5838;
                                    }
                                    int _16911;
                                    if (_5846)
                                    {
                                        _16911 = (_5662.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16911 = (_5662.z > 0.0) ? 4 : 5;
                                    }
                                    _16909 = _16911;
                                }
                                float3 _16914;
                                float3 _16919;
                                if (_16909 == 0)
                                {
                                    _16919 = float3(0.0, -1.0, 0.0);
                                    _16914 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16915;
                                    float3 _16920;
                                    if (_16909 == 1)
                                    {
                                        _16920 = float3(0.0, -1.0, 0.0);
                                        _16915 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16916;
                                        float3 _16921;
                                        if (_16909 == 2)
                                        {
                                            _16921 = float3(0.0, 0.0, 1.0);
                                            _16916 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5910 = _16909 == 3;
                                            float3 _16917;
                                            if (_5910)
                                            {
                                                _16917 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16917 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16909 == 4));
                                            }
                                            _16921 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5910));
                                            _16916 = _16917;
                                        }
                                        _16920 = _16921;
                                        _16915 = _16916;
                                    }
                                    _16919 = _16920;
                                    _16914 = _16915;
                                }
                                float2 _5680 = float2(0.5) / _5611;
                                float2 _5683 = _5618 + _5680;
                                float2 _5689 = (_5618 + float2(0.03125)) - _5680;
                                float _5696 = _5434 * fast::clamp(1.0 - (_3471 * 0.00048828125), 0.0, 1.0);
                                int _16924;
                                if (_5696 > 0.300000011920928955078125)
                                {
                                    _16924 = 1;
                                }
                                else
                                {
                                    _16924 = (_5696 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5709 = max(1, (_328._m18 / _16924));
                                float _16926;
                                _16926 = 0.0;
                                float _5783;
                                for (int _16925 = 0; _16925 < _5709; _16926 = _5783, _16925++)
                                {
                                    float3 _5755 = _5662 + (((_16914 * ((_4094 * _2567[_16925].x) - (_4092 * _2567[_16925].y))) - (_16919 * ((_4092 * _2567[_16925].x) + (_4094 * _2567[_16925].y)))) * _5640);
                                    float3 _5927 = abs(_5755);
                                    float _5929 = _5927.x;
                                    float _5931 = _5927.y;
                                    bool _5932 = _5929 >= _5931;
                                    bool _5940;
                                    if (_5932)
                                    {
                                        _5940 = _5929 >= _5927.z;
                                    }
                                    else
                                    {
                                        _5940 = _5932;
                                    }
                                    float _16927;
                                    float _16932;
                                    float _16937;
                                    int _16942;
                                    if (_5940)
                                    {
                                        bool _5946 = _5755.x > 0.0;
                                        float _16928;
                                        if (_5946)
                                        {
                                            _16928 = -_5755.z;
                                        }
                                        else
                                        {
                                            _16928 = _5755.z;
                                        }
                                        _16942 = _5946 ? 0 : 1;
                                        _16937 = _5929;
                                        _16932 = -_5755.y;
                                        _16927 = _16928;
                                    }
                                    else
                                    {
                                        bool _5966 = _5931 >= _5929;
                                        bool _5974;
                                        if (_5966)
                                        {
                                            _5974 = _5931 >= _5927.z;
                                        }
                                        else
                                        {
                                            _5974 = _5966;
                                        }
                                        float _16929;
                                        float _16934;
                                        float _16939;
                                        int _16944;
                                        if (_5974)
                                        {
                                            bool _5980 = _5755.y > 0.0;
                                            float _16935;
                                            if (_5980)
                                            {
                                                _16935 = _5755.z;
                                            }
                                            else
                                            {
                                                _16935 = -_5755.z;
                                            }
                                            _16944 = _5980 ? 2 : 3;
                                            _16939 = _5931;
                                            _16934 = _16935;
                                            _16929 = _5755.x;
                                        }
                                        else
                                        {
                                            bool _5998 = _5755.z > 0.0;
                                            float _16931;
                                            if (_5998)
                                            {
                                                _16931 = _5755.x;
                                            }
                                            else
                                            {
                                                _16931 = -_5755.x;
                                            }
                                            _16944 = _5998 ? 4 : 5;
                                            _16939 = _5927.z;
                                            _16934 = -_5755.y;
                                            _16929 = _16931;
                                        }
                                        _16942 = _16944;
                                        _16937 = _16939;
                                        _16932 = _16934;
                                        _16927 = _16929;
                                    }
                                    float2 _6023 = (float2(_16927, _16932) / float2(2.0 * _16937)) + float2(0.5);
                                    _6023.y = 1.0 - _6023.y;
                                    float3 _5779 = float3(fast::clamp(_5618 + (_6023 * float2(0.03125)), _5683, _5689), _5668);
                                    float _16947;
                                    do
                                    {
                                        if (_16942 == 0)
                                        {
                                            _16947 = _2300.sample_compare(_2300Smplr, _5779.xy, _5668);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16942 == 1)
                                            {
                                                _16947 = _2311.sample_compare(_2311Smplr, _5779.xy, _5668);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16942 == 2)
                                                {
                                                    _16947 = _2322.sample_compare(_2322Smplr, _5779.xy, _5668);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16942 == 3)
                                                    {
                                                        _16947 = _2333.sample_compare(_2333Smplr, _5779.xy, _5668);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16942 == 4)
                                                        {
                                                            _16947 = _2344.sample_compare(_2344Smplr, _5779.xy, _5668);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16947 = _2351.sample_compare(_2351Smplr, _5779.xy, _5668);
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
                                    _5783 = _16926 + _16947;
                                }
                                _16964 = _16926 / float(_5709);
                                break;
                            } while(false);
                            if (_16964 <= 0.0)
                            {
                                _17059 = _16581;
                                _17058 = _16578;
                                break;
                            }
                            _17059 = _16581 + ((_5548 * _16906) * _16964);
                            _17058 = _16578 + (((_5548 * _16964) * _15082.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5448 + _3466), _16565)), _16564.w));
                            break;
                        } while(false);
                        _17432 = _17059;
                        _17431 = _17058;
                    }
                    else
                    {
                        _17432 = _16581;
                        _17431 = _16578;
                    }
                }
                float3 _16632;
                do
                {
                    float4 _6199 = _1405.sample(_1405Smplr, _3461._m7);
                    float3 _6207 = ((_6199.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6125 = length(_6207);
                    if (_6125 == 0.0)
                    {
                        _16632 = _16581;
                        break;
                    }
                    float _6151 = _6125 * ((dot(_3461._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6207)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6151 == 0.0)
                    {
                        _16632 = _16581;
                        break;
                    }
                    float3 _6167 = (_3461._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6222 = floor(_6167);
                    float3 _6225 = _6167 - _6222;
                    float3 _6233 = (_6225 * _6225) * (float3(3.0) - (_6225 * 2.0));
                    float3 _6307 = fract(_6222 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6316 = _6307 + float3(dot(_6307, _6307.yxz + float3(19.1900005340576171875)));
                    float _6318 = _6316.x;
                    float _6320 = _6316.y;
                    float _6323 = _6316.z;
                    float3 _6350 = fract((_6222 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6359 = _6350 + float3(dot(_6350, _6350.yxz + float3(19.1900005340576171875)));
                    float _6361 = _6359.x;
                    float _6363 = _6359.y;
                    float _6366 = _6359.z;
                    float _6247 = _6233.x;
                    float3 _6393 = fract((_6222 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6402 = _6393 + float3(dot(_6393, _6393.yxz + float3(19.1900005340576171875)));
                    float _6404 = _6402.x;
                    float _6406 = _6402.y;
                    float _6409 = _6402.z;
                    float3 _6436 = fract((_6222 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6445 = _6436 + float3(dot(_6436, _6436.yxz + float3(19.1900005340576171875)));
                    float _6447 = _6445.x;
                    float _6449 = _6445.y;
                    float _6452 = _6445.z;
                    float _6265 = _6233.z;
                    float3 _6479 = fract((_6222 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6488 = _6479 + float3(dot(_6479, _6479.yxz + float3(19.1900005340576171875)));
                    float _6490 = _6488.x;
                    float _6492 = _6488.y;
                    float _6495 = _6488.z;
                    float3 _6522 = fract((_6222 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6531 = _6522 + float3(dot(_6522, _6522.yxz + float3(19.1900005340576171875)));
                    float _6533 = _6531.x;
                    float _6535 = _6531.y;
                    float _6538 = _6531.z;
                    float3 _6565 = fract((_6222 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6574 = _6565 + float3(dot(_6565, _6565.yxz + float3(19.1900005340576171875)));
                    float _6576 = _6574.x;
                    float _6578 = _6574.y;
                    float _6581 = _6574.z;
                    float3 _6608 = fract((_6222 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6617 = _6608 + float3(dot(_6608, _6608.yxz + float3(19.1900005340576171875)));
                    float _6619 = _6617.x;
                    float _6621 = _6617.y;
                    float _6624 = _6617.z;
                    float _6302 = mix(mix(mix(dot(_6225, float3(-1.0) + (fract(float3((_6318 + _6320) * _6323, (_6318 + _6323) * _6320, (_6320 + _6323) * _6318)) * 2.0)), dot(_6225 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6361 + _6363) * _6366, (_6361 + _6366) * _6363, (_6363 + _6366) * _6361)) * 2.0)), _6247), mix(dot(_6225 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6404 + _6406) * _6409, (_6404 + _6409) * _6406, (_6406 + _6409) * _6404)) * 2.0)), dot(_6225 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6447 + _6449) * _6452, (_6447 + _6452) * _6449, (_6449 + _6452) * _6447)) * 2.0)), _6247), _6265), mix(mix(dot(_6225 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6490 + _6492) * _6495, (_6490 + _6495) * _6492, (_6492 + _6495) * _6490)) * 2.0)), dot(_6225 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6533 + _6535) * _6538, (_6533 + _6538) * _6535, (_6535 + _6538) * _6533)) * 2.0)), _6247), mix(dot(_6225 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6576 + _6578) * _6581, (_6576 + _6581) * _6578, (_6578 + _6581) * _6576)) * 2.0)), dot(_6225 - float3(1.0), float3(-1.0) + (fract(float3((_6619 + _6621) * _6624, (_6619 + _6624) * _6621, (_6621 + _6624) * _6619)) * 2.0)), _6247), _6265), _6233.y);
                    _16632 = _16581 + fast::max(float3(0.0), ((_4531 + _16581) * _6151) * fast::clamp(powr(1.019999980926513671875 - abs(_6302), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6669 = (_1003._m7 & 112) != int(0u);
                bool _6673 = (_1003._m7 & 8) != int(0u);
                bool _6676 = _1003._m14 != 0;
                float3 _16634;
                float3 _16635;
                _16635 = _16632;
                _16634 = _16578;
                float3 _17445;
                float3 _17446;
                float _17591;
                float _16821;
                for (int _16633 = 0; _16633 < _328._m27; _16821 = _17591, _16635 = _17446, _16634 = _17445, _16633++)
                {
                    float3 _6696 = fast::normalize(_328._m2 * float4(_328._m29[_16633]._m0.xyz, 0.0)).xyz;
                    float _6700 = dot(_6696, _16565);
                    float _16789;
                    if ((_6669 || _6673) || _6676)
                    {
                        _16789 = abs(_6700);
                    }
                    else
                    {
                        _16789 = fast::max(0.0, _6700);
                    }
                    if (_16789 <= 0.0)
                    {
                        _17591 = _16821;
                        _17446 = _16635;
                        _17445 = _16634;
                        continue;
                    }
                    float _16835;
                    if (_328._m29[_16633]._m5 > 0.0)
                    {
                        float _6815 = mix(1.0, _1755.sample(_1755Smplr, (((_3461._m0.xy + (_328._m41.xy * (_328._m41.z - _3461._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16633]._m5 * fast::clamp(1.0 - ((_3461._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6815 <= 0.0)
                        {
                            _17591 = _16821;
                            _17446 = _16635;
                            _17445 = _16634;
                            continue;
                        }
                        _16835 = _6815;
                    }
                    else
                    {
                        _16835 = 1.0;
                    }
                    float _16816;
                    do
                    {
                        if (_328._m29[_16633]._m3 == 0)
                        {
                            _16816 = 1.0;
                            break;
                        }
                        float2 _6867 = float2(1.0) / float2(int3(_1870.get_width(), _1870.get_height(), _1870.get_array_size()).xy);
                        bool _16808;
                        float _16817;
                        int _16792 = 0;
                        for (;;)
                        {
                            if (_16792 < _328._m29[_16633]._m3)
                            {
                                int _6950 = _16792 / 4;
                                int _6952 = spvSMod(_16792, 4);
                                float4 _6968 = _328._m29[_16633]._m7[_16792] * float4(_3461._m0 + (_4477 * _328._m29[_16633]._m2[_6950][_6952]), 1.0);
                                float _6971 = _6968.x * 0.5;
                                float _6972 = _6971 + 0.5;
                                float _6975 = _6968.y * 0.5;
                                float _6976 = 0.5 - _6975;
                                float _6978 = _6968.z;
                                float3 _6979 = float3(_6972, _6976, _6978);
                                float _6995 = _6867.x * 2.0;
                                float _6996 = fast::min(fast::min(_6972, _6976), fast::min(0.5 - _6971, _6975 + 0.5)) - _6995;
                                if ((isunordered(_6996, 0.0) || _6996 < 0.0))
                                {
                                    _16792++;
                                    continue;
                                }
                                float _7044 = float(_328._m29[_16633]._m4 + _16792);
                                int _16793;
                                float _16794;
                                _16794 = 0.0;
                                _16793 = -1;
                                float _16815;
                                for (; _16793 <= 1; _16794 = _16815, _16793++)
                                {
                                    _16815 = _16794;
                                    for (int _16813 = -1; _16813 <= 1; )
                                    {
                                        float4 _7071 = float4(_6979.xy + (float2(float(_16793), float(_16813)) * _6867), _7044, _6978);
                                        _16815 += _1870.sample_compare(_1870Smplr, _7071.xy, uint(rint(_7071.z)), _6978);
                                        _16813++;
                                        continue;
                                    }
                                }
                                float _7085 = _16794 * 0.111111111938953399658203125;
                                int _7016 = _16792 + 1;
                                bool _7022 = _328._m29[_16633]._m6 > 0.0;
                                float _16795;
                                if ((_7016 == _328._m29[_16633]._m3) && _7022)
                                {
                                    _16795 = mix(1.0, _7085, fast::clamp(_6996 / _328._m29[_16633]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16795 = _7085;
                                }
                                float _6892 = _6996 * 10.0;
                                bool _6894 = _6892 < 1.0;
                                bool _6901;
                                if (_6894)
                                {
                                    _6901 = _7016 < _328._m29[_16633]._m3;
                                }
                                else
                                {
                                    _6901 = _6894;
                                }
                                float _16805;
                                if (_6901)
                                {
                                    float4 _7110 = _328._m29[_16633]._m7[_7016] * float4(_3461._m0 + (_4477 * _328._m29[_16633]._m2[_7016 / 4][spvSMod(_7016, 4)]), 1.0);
                                    float _7113 = _7110.x * 0.5;
                                    float _7114 = _7113 + 0.5;
                                    float _7117 = _7110.y * 0.5;
                                    float _7118 = 0.5 - _7117;
                                    float _7120 = _7110.z;
                                    float3 _7121 = float3(_7114, _7118, _7120);
                                    float _7138 = fast::min(fast::min(_7114, _7118), fast::min(0.5 - _7113, _7117 + 0.5)) - _6995;
                                    float _16806;
                                    if (_7138 >= 0.0)
                                    {
                                        float _7186 = float(_328._m29[_16633]._m4 + _7016);
                                        int _16800;
                                        float _16801;
                                        _16801 = 0.0;
                                        _16800 = -1;
                                        float _16812;
                                        for (; _16800 <= 1; _16801 = _16812, _16800++)
                                        {
                                            _16812 = _16801;
                                            for (int _16810 = -1; _16810 <= 1; )
                                            {
                                                float4 _7213 = float4(_7121.xy + (float2(float(_16800), float(_16810)) * _6867), _7186, _7120);
                                                _16812 += _1870.sample_compare(_1870Smplr, _7213.xy, uint(rint(_7213.z)), _7120);
                                                _16810++;
                                                continue;
                                            }
                                        }
                                        float _7227 = _16801 * 0.111111111938953399658203125;
                                        float _16802;
                                        if (((_16792 + 2) == _328._m29[_16633]._m3) && _7022)
                                        {
                                            _16802 = mix(1.0, _7227, fast::clamp(_7138 / _328._m29[_16633]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16802 = _7227;
                                        }
                                        _16806 = mix(_16802, _16795, _6892);
                                    }
                                    else
                                    {
                                        float _16807;
                                        if (_7022)
                                        {
                                            _16807 = mix(1.0, _16795, _6892);
                                        }
                                        else
                                        {
                                            _16807 = _16795;
                                        }
                                        _16806 = _16807;
                                    }
                                    _16805 = _16806;
                                }
                                else
                                {
                                    _16805 = _16795;
                                }
                                _16817 = _16805;
                                _16808 = true;
                                break;
                            }
                            else
                            {
                                _16817 = _16821;
                                _16808 = false;
                                break;
                            }
                        }
                        if (_16808)
                        {
                            _16816 = _16817;
                            break;
                        }
                        _16816 = 1.0;
                        break;
                    } while(false);
                    float _6742 = _16835 * _16816;
                    if (_6742 <= 0.0)
                    {
                        _17591 = _16816;
                        _17446 = _16635;
                        _17445 = _16634;
                        continue;
                    }
                    float3 _7247 = (_328._m29[_16633]._m1.xyz * _328._m29[_16633]._m1.w) * _328._m13;
                    float3 _7260 = powr(fast::max(mix(float3(dot(_7247, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7247, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17591 = _16816;
                    _17446 = _16635 + ((_7260 * _16789) * _6742);
                    _17445 = _16634 + (((_7260 * _6742) * _15082.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6696 + _3466), _16565)), _16564.w));
                }
                _16642 = _16634;
                _16637 = _16635;
                _16636 = _4531;
            }
            else
            {
                _16642 = float3(0.0);
                _16637 = float3(0.0);
                _16636 = float3(0.0);
            }
            float3 _16651;
            float3 _16652;
            float3 _16653;
            if (_4080 > 0.0)
            {
                float3 _4118 = float3(_4080);
                bool _7312;
                if (_3481)
                {
                    _7312 = (_1003._m7 & 120) == 0;
                }
                else
                {
                    _7312 = _3481;
                }
                float3 _7315 = fast::normalize(_3461._m1);
                float3 _16639;
                _16639 = float3(0.0);
                float3 _17447;
                for (int _16638 = 0; _16638 < _328._m27; _16639 = _17447, _16638++)
                {
                    float _7328 = dot(_328._m29[_16638]._m0.xyz, _7315);
                    float _16767;
                    if (_7312)
                    {
                        _16767 = fast::max(0.0, _7328);
                    }
                    else
                    {
                        _16767 = abs(_7328);
                    }
                    if (_16767 <= 0.0)
                    {
                        _17447 = _16639;
                        continue;
                    }
                    float _16769;
                    if (_328._m29[_16638]._m5 > 0.0)
                    {
                        _16769 = mix(1.0, _1755.sample(_1755Smplr, (((_3461._m0.xy + (_328._m41.xy * (_328._m41.z - _3461._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16638]._m5 * fast::clamp(1.0 - ((_3461._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16769 = 1.0;
                    }
                    float _16782;
                    if (_16769 > 0.0)
                    {
                        float _16772;
                        do
                        {
                            int _7444 = _328._m29[_16638]._m3 - 1;
                            if (_7444 < 0)
                            {
                                _16772 = 1.0;
                                break;
                            }
                            float4 _7525 = _328._m29[_16638]._m7[_7444] * float4(_3461._m0 + (_7315 * _328._m29[_16638]._m2[_7444 / 4][spvSMod(_7444, 4)]), 1.0);
                            float _7528 = _7525.x * 0.5;
                            float _7529 = _7528 + 0.5;
                            float _7532 = _7525.y * 0.5;
                            float _7533 = 0.5 - _7532;
                            float _7535 = _7525.z;
                            float _7553 = fast::min(fast::min(_7529, _7533), fast::min(0.5 - _7528, _7532 + 0.5)) - ((float2(1.0) / float2(int3(_1870.get_width(), _1870.get_height(), _1870.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7553, 0.0) || _7553 < 0.0))
                            {
                                _16772 = 1.0;
                                break;
                            }
                            float4 _7480 = float4(_7529, _7533, float(_328._m29[_16638]._m4 + _7444), _7535);
                            float _7482 = _1870.sample_compare(_1870Smplr, _7480.xy, uint(rint(_7480.z)), _7535);
                            float _16771;
                            if (_328._m29[_16638]._m6 > 0.0)
                            {
                                _16771 = mix(1.0, _7482, fast::clamp(_7553 / _328._m29[_16638]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16771 = _7482;
                            }
                            _16772 = _16771;
                            break;
                        } while(false);
                        _16782 = _16769 * _16772;
                    }
                    else
                    {
                        _16782 = _16769;
                    }
                    float3 _7575 = (_328._m29[_16638]._m1.xyz * _328._m29[_16638]._m1.w) * _328._m13;
                    _17447 = _16639 + ((powr(fast::max(mix(float3(dot(_7575, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7575, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16767) * _16782);
                }
                _16653 = mix(_16636, _3461._m9, _4118);
                _16652 = mix(_16637, _3461._m10 + _16639, _4118);
                _16651 = _16642 * (1.0 - _4080);
            }
            else
            {
                _16653 = _16636;
                _16652 = _16637;
                _16651 = _16642;
            }
            bool _7614;
            float _16704;
            do
            {
                _7614 = _328._m42.x <= 0.0;
                if (_7614)
                {
                    _16704 = 1.0;
                    break;
                }
                float _16700;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16700 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16700 = gl_FragCoord.z;
                }
                float _7644 = (_328._m9.x * _328._m9.y) / ((_16700 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                int2 _7647 = int2(_1482.get_width(), _1482.get_height());
                float2 _7659 = ((gl_FragCoord.xy / float2(_328._m0.zw)) * float2(_7647)) - float2(0.5);
                int2 _7662 = int2(floor(_7659));
                float2 _7666 = _7659 - float2(_7662);
                float _7669 = (0.02999999932944774627685546875 * _7644) + 0.0500000007450580596923828125;
                float _16702;
                float _16703;
                _16703 = 0.0;
                _16702 = 0.0;
                for (int _16701 = 0; _16701 < 4; )
                {
                    int2 _7679 = int2(_16701 & 1, _16701 >> 1);
                    float4 _7689 = _1482.read(uint2(clamp(_7662 + _7679, int2(0), _7647 - int2(1))), 0);
                    float2 _7696 = mix(float2(1.0) - _7666, _7666, float2(_7679));
                    float _7702 = (_7689.y - _7644) / _7669;
                    float _7712 = 1.0 + (_7702 * _7702);
                    float _7718 = ((_7696.x * _7696.y) + 0.001000000047497451305389404296875) / (_7712 * _7712);
                    _16703 += _7718;
                    _16702 += (_7689.x * _7718);
                    _16701++;
                    continue;
                }
                _16704 = _16702 / _16703;
                break;
            } while(false);
            float4 _3616 = out.m_3455;
            float3 _7757 = powr(fast::max((powr(fast::max(_3616.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16653 * (1.0 - (in.m_3397 * _328._m16))) * _16704) + _16652)) + _16651, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3455.x = _7757.x;
            out.m_3455.y = _7757.y;
            out.m_3455.z = _7757.z;
            float4 _3629 = out.m_3455;
            float _7765 = _328._m6.w * _328._m34;
            float3 _7839 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7840 = -_7839;
            float _7792 = _7840.z;
            float _7796 = fast::min(_7792, _3461._m0.z);
            float _7800 = fast::max(_7792, _3461._m0.z);
            float _7803 = _7800 - _7796;
            float _16753;
            if (_7803 > 1.0)
            {
                _16753 = ((fast::min(_7800, _328._m35) - fast::min(_7796, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7796, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7800, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7803;
            }
            else
            {
                _16753 = exp((-fast::max((0.5 * (_7796 + _7800)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3642 = mix(_3629.xyz, _328._m6.xyz, float3(_7765 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3471 * mix(_16753, 1.0, _328._m36))));
            out.m_3455.x = _3642.x;
            out.m_3455.y = _3642.y;
            out.m_3455.z = _3642.z;
            if (_328._m42.z > 0.0)
            {
                float _16758;
                do
                {
                    if (_7614)
                    {
                        _16758 = 1.0;
                        break;
                    }
                    float _16754;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16754 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16754 = gl_FragCoord.z;
                    }
                    float _7964 = (_328._m9.x * _328._m9.y) / ((_16754 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    int2 _7967 = int2(_1482.get_width(), _1482.get_height());
                    float2 _7979 = ((gl_FragCoord.xy / float2(_328._m0.zw)) * float2(_7967)) - float2(0.5);
                    int2 _7982 = int2(floor(_7979));
                    float2 _7986 = _7979 - float2(_7982);
                    float _7989 = (0.02999999932944774627685546875 * _7964) + 0.0500000007450580596923828125;
                    float _16756;
                    float _16757;
                    _16757 = 0.0;
                    _16756 = 0.0;
                    for (int _16755 = 0; _16755 < 4; )
                    {
                        int2 _7999 = int2(_16755 & 1, _16755 >> 1);
                        float4 _8009 = _1482.read(uint2(clamp(_7982 + _7999, int2(0), _7967 - int2(1))), 0);
                        float2 _8016 = mix(float2(1.0) - _7986, _7986, float2(_7999));
                        float _8022 = (_8009.y - _7964) / _7989;
                        float _8032 = 1.0 + (_8022 * _8022);
                        float _8038 = ((_8016.x * _8016.y) + 0.001000000047497451305389404296875) / (_8032 * _8032);
                        _16757 += _8038;
                        _16756 += (_8009.x * _8038);
                        _16755++;
                        continue;
                    }
                    _16758 = _16756 / _16757;
                    break;
                } while(false);
                out.m_3455.x = _16758;
                out.m_3455.y = _16758;
                out.m_3455.z = _16758;
            }
            float _16763;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16763 = 0.0;
                    break;
                }
                float _16759;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16759 = 0.0;
                        break;
                    }
                    _16759 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7840, _3461._m0));
                    break;
                } while(false);
                float _16762;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16762 = 0.0;
                        break;
                    }
                    float _16761;
                    _16761 = 0.0;
                    for (int _16760 = 0; _16760 < 16; )
                    {
                        float2 _8155 = mix(_7840.xy, _3461._m0.xy, float2((float(_16760) + 0.5) * 0.0625));
                        float2 _8166 = fast::min(_8155 - _328._m8.xy, _328._m8.zw - _8155);
                        _16761 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8166.x, _8166.y)));
                        _16760++;
                        continue;
                    }
                    _16762 = 1.0 - exp(-(((_16761 * 0.375) * distance(_7840.xy, _3461._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16763 = _328._m6.w * fast::max(_16759, _16762);
                break;
            } while(false);
            if (_16763 > 0.0)
            {
                float4 _3671 = out.m_3455;
                float3 _8206 = fast::normalize(_3461._m0 + _7839);
                float4 _8240 = _901.sample(_901Smplr, float3(-_8206.x, _8206.yz));
                float _8263 = fast::max(dot(_8206, _328._m31.xyz), 0.0);
                float _8267 = 1.0 - abs(_8206.z);
                float _16765;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16765 = 0.0;
                        break;
                    }
                    float3 _8322 = fast::normalize(_8206);
                    float _8324 = _8322.z;
                    float _16764;
                    if (_8324 > 0.0)
                    {
                        _16764 = fast::clamp((fast::max(_328._m35 - _7792, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7792, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8324 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16764 = 1.0;
                    }
                    _16765 = (_7765 * (1.0 - smoothstep(0.0, _328._m7.z, _8324))) * mix(_16764, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3679 = mix(_3671.xyz, mix((_8240.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8263 * _8263) * _8263) * _8263) * _8267) * _8267) + (0.5 * powr(_8263, 64.0)))), _328._m6.xyz, float3(fast::max(_16765, _328._m6.w * _328._m30.w))), float3(_16763));
                out.m_3455.x = _3679.x;
                out.m_3455.y = _3679.y;
                out.m_3455.z = _3679.z;
            }
        }
        else
        {
            float4 _15644;
            if ((_1003._m14 & 33554432) == 33554432)
            {
                float3 _8454 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8455 = -_8454;
                float3 _8410 = fast::normalize(_3461._m0 + _8454);
                float3 _8415 = faceforward(fast::normalize(_3461._m1), _8410, _3461._m1);
                float _8420 = fast::clamp(1.0 + dot(_8415, _8410), 0.0, 1.0);
                float3 _8423 = reflect(_8410, _8415);
                float4 _8471 = _901.sample(_901Smplr, float3(-_8423.x, _8423.yz));
                float _8494 = fast::max(dot(_8423, _328._m31.xyz), 0.0);
                float _8498 = 1.0 - abs(_8423.z);
                float _15643;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15643 = 0.0;
                        break;
                    }
                    float3 _8553 = fast::normalize(_8423);
                    float _8555 = _8553.z;
                    float _15642;
                    if (_8555 > 0.0)
                    {
                        float _8559 = _8455.z;
                        _15642 = fast::clamp((fast::max(_328._m35 - _8559, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8559, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8555 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15642 = 1.0;
                    }
                    _15643 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8555))) * mix(_15642, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8482 = mix((_8471.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8494 * _8494) * _8494) * _8494) * _8498) * _8498) + (0.5 * powr(_8494, 64.0)))), _328._m6.xyz, float3(fast::max(_15643, _328._m6.w * _328._m30.w)));
                _15644 = float4(_8482, mix(0.07999999821186065673828125, 1.0, (((_8420 * _8420) * _8420) * _8420) * _8420)) * _3461._m8;
            }
            else
            {
                float4 _15641;
                do
                {
                    if ((_1003._m14 & 2048) == 2048)
                    {
                        _15641 = mix(_1118.sample(_1118Smplr, _3461._m6), _1122.sample(_1122Smplr, _3461._m6), float4(_1003._m21));
                        break;
                    }
                    _15641 = _1118.sample(_1118Smplr, _3461._m6);
                    break;
                } while(false);
                _15644 = _15641 * _3461._m8;
            }
            float4 _15647;
            if (_328._m26 == 2)
            {
                float3 _15645;
                do
                {
                    int3 _8717 = clamp(int3(floor(((_3461._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8744 = (((((_8717.z * int(_328._m5._m3.y)) + _8717.y) * int(_328._m5._m3.x)) + _8717.x) * 2) + 1;
                    if (_1331._m0[_8744] < 3)
                    {
                        _15645 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_8744] < 6)
                        {
                            _15645 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_8744] < 9)
                            {
                                _15645 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15645 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8666 = _15645 * (0.5 + dot(_15644.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15343 = _15644;
                _15343.x = _8666.x;
                _15343.y = _8666.y;
                _15343.z = _8666.z;
                _15647 = _15343;
            }
            else
            {
                _15647 = _15644;
            }
            out.m_3455 = _15647;
            if ((_1003._m14 & 65536) == 65536)
            {
                float _8786 = fast::clamp((_3471 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15847;
                float3 _15848;
                float3 _15853;
                if (_8786 < 1.0)
                {
                    float4 _15775;
                    float3 _15776;
                    if ((_1003._m14 & 131072) == 131072)
                    {
                        _15776 = fast::normalize(_3461._m3);
                        _15775 = float4(_15647.xyz, powr(1.0 + _1003._m11, 4.0));
                    }
                    else
                    {
                        float3 _8918 = float3(_3461._m6, 1.0);
                        float3 _8929 = float3(_1003._m9, _1003._m9, 1.0);
                        float3 _8953 = float3(_3461._m6, 2.0);
                        float4 _8954 = _978.sample(_978Smplr, _8953.xy, uint(rint(_8953.z)));
                        float2 _8986;
                        _8986.x = _978.calculate_clamped_lod(_978Smplr, _3461._m6);
                        _8986.y = _978.calculate_unclamped_lod(_978Smplr, _3461._m6);
                        float _9008 = powr(1.0 + (_1003._m11 * _8954.w), 4.0);
                        _15776 = fast::normalize(float3x3(_3461._m4, _3461._m5, _3461._m3) * (((_978.sample(_978Smplr, _8918.xy, uint(rint(_8918.z))).xyz * 2.0) - float3(1.0)) * _8929));
                        _15775 = float4(_8954.xyz * _1003._m10, _9008 * fast::min(1.0 / (1.0 + (_9008 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8918.xy, uint(rint(_8918.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8929), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9008 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8918.xy, uint(rint(_8918.z)), level(fast::max(1.0, _8986.x))).xyz * 2.0) - float3(1.0)) * _8929), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9060 = powr(fast::max(_15775.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15358;
                    _15358.x = _9060.x;
                    _15358.y = _9060.y;
                    _15358.z = _9060.z;
                    float _9068 = fract(sin(dot(_3461._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8798 = sin(_9068);
                    float _8800 = cos(_9068);
                    float3 _9183 = fast::normalize(_3461._m1);
                    float _9204 = 0.5 * _9183.z;
                    float4 _9242 = _1420.sample(_1420Smplr, _3461._m7);
                    float4 _9249 = _1420.sample(_1420Smplr, _3461._m7);
                    float _9214 = fast::max(0.25, _9242.y) * (1.0 - (_9249.x * _328._m16));
                    float3 _15778;
                    _15778 = float3(0.0);
                    for (int _15777 = 0; _15777 < _328._m27; )
                    {
                        float3 _9302 = (_328._m29[_15777]._m1.xyz * _328._m29[_15777]._m1.w) * _328._m13;
                        _15778 += (powr(fast::max(mix(float3(dot(_9302, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9302, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15777]._m0.z, 0.0));
                        _15777++;
                        continue;
                    }
                    float3 _9237 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9183, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9214, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9204)) + (((_15778 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9214), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9204));
                    float3 _15790;
                    float3 _15793;
                    if (_328._m23 == 0)
                    {
                        int3 _9343 = clamp(int3(floor(((_3461._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9364 = ((((_9343.z * int(_328._m5._m3.y)) + _9343.y) * int(_328._m5._m3.x)) + _9343.x) * 2;
                        int _9370 = _9364 + 1;
                        float3 _15791;
                        float3 _15794;
                        _15794 = float3(0.0);
                        _15791 = float3(0.0);
                        float3 _16465;
                        float3 _16466;
                        for (int _15779 = 0; _15779 < _1331._m0[_9370]; _15794 = _16466, _15791 = _16465, _15779++)
                        {
                            int _9113 = _1331._m0[_9364] + _15779;
                            do
                            {
                                float3 _9407 = _2950._m1[_1348._m0[_9113]]._m0.xyz - _3461._m0;
                                float _9416 = fast::clamp(1.0 - (length(_9407) / _2950._m1[_1348._m0[_9113]]._m0.w), 0.0, 1.0);
                                if (_9416 <= 0.0)
                                {
                                    _16466 = _15794;
                                    _16465 = _15791;
                                    break;
                                }
                                float3 _9430 = fast::normalize(_328._m2 * float4(_9407, 0.0)).xyz;
                                float _9445 = dot(_9430, _15776);
                                float _16313;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16313 = abs(_9445);
                                }
                                else
                                {
                                    _16313 = fast::max(0.0, _9445);
                                }
                                if ((_9416 * _16313) <= 0.0)
                                {
                                    _16466 = _15794;
                                    _16465 = _15791;
                                    break;
                                }
                                float3 _9517 = (_2950._m1[_1348._m0[_9113]]._m1.xyz * _2950._m1[_1348._m0[_9113]]._m1.w) * _328._m13;
                                float3 _9530 = powr(fast::max(mix(float3(dot(_9517, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9517, float3(_328._m14)) * _9416, float3(0.0)), float3(2.2000000476837158203125));
                                float _16371;
                                do
                                {
                                    if (_2950._m1[_1348._m0[_9113]]._m2.x < 0.0)
                                    {
                                        _16371 = 1.0;
                                        break;
                                    }
                                    float2 _9593 = float2(int2(_2300.get_width(), _2300.get_height()));
                                    float2 _9600 = _2950._m1[_1348._m0[_9113]]._m2 / _9593;
                                    float3 _9610 = _3461._m0 - _2950._m1[_1348._m0[_9113]]._m0.xyz;
                                    float _9622 = ((_2950._m1[_1348._m0[_9113]]._m0.w * 3.0) * (length(_9610) / _2950._m1[_1348._m0[_9113]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9644 = (_3461._m0 + ((_3461._m1 * _9622) * (1.0 - fast::max(dot(_3461._m1, fast::normalize(-_9610)), 0.0)))) - _2950._m1[_1348._m0[_9113]]._m0.xyz;
                                    float _9650 = length(_9644) / _2950._m1[_1348._m0[_9113]]._m0.w;
                                    float3 _9781 = abs(_9644);
                                    float _9783 = _9781.x;
                                    float _9785 = _9781.y;
                                    bool _9786 = _9783 >= _9785;
                                    bool _9794;
                                    if (_9786)
                                    {
                                        _9794 = _9783 >= _9781.z;
                                    }
                                    else
                                    {
                                        _9794 = _9786;
                                    }
                                    int _16316;
                                    if (_9794)
                                    {
                                        _16316 = (_9644.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9820 = _9785 >= _9783;
                                        bool _9828;
                                        if (_9820)
                                        {
                                            _9828 = _9785 >= _9781.z;
                                        }
                                        else
                                        {
                                            _9828 = _9820;
                                        }
                                        int _16318;
                                        if (_9828)
                                        {
                                            _16318 = (_9644.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16318 = (_9644.z > 0.0) ? 4 : 5;
                                        }
                                        _16316 = _16318;
                                    }
                                    float3 _16321;
                                    float3 _16326;
                                    if (_16316 == 0)
                                    {
                                        _16326 = float3(0.0, -1.0, 0.0);
                                        _16321 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16322;
                                        float3 _16327;
                                        if (_16316 == 1)
                                        {
                                            _16327 = float3(0.0, -1.0, 0.0);
                                            _16322 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16323;
                                            float3 _16328;
                                            if (_16316 == 2)
                                            {
                                                _16328 = float3(0.0, 0.0, 1.0);
                                                _16323 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9892 = _16316 == 3;
                                                float3 _16324;
                                                if (_9892)
                                                {
                                                    _16324 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16324 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16316 == 4));
                                                }
                                                _16328 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9892));
                                                _16323 = _16324;
                                            }
                                            _16327 = _16328;
                                            _16322 = _16323;
                                        }
                                        _16326 = _16327;
                                        _16321 = _16322;
                                    }
                                    float2 _9662 = float2(0.5) / _9593;
                                    float2 _9665 = _9600 + _9662;
                                    float2 _9671 = (_9600 + float2(0.03125)) - _9662;
                                    float _9678 = _9416 * fast::clamp(1.0 - (_3471 * 0.00048828125), 0.0, 1.0);
                                    int _16331;
                                    if (_9678 > 0.300000011920928955078125)
                                    {
                                        _16331 = 1;
                                    }
                                    else
                                    {
                                        _16331 = (_9678 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9691 = max(1, (_328._m18 / _16331));
                                    float _16333;
                                    _16333 = 0.0;
                                    float _9765;
                                    for (int _16332 = 0; _16332 < _9691; _16333 = _9765, _16332++)
                                    {
                                        float3 _9737 = _9644 + (((_16321 * ((_8800 * _2567[_16332].x) - (_8798 * _2567[_16332].y))) - (_16326 * ((_8798 * _2567[_16332].x) + (_8800 * _2567[_16332].y)))) * _9622);
                                        float3 _9909 = abs(_9737);
                                        float _9911 = _9909.x;
                                        float _9913 = _9909.y;
                                        bool _9914 = _9911 >= _9913;
                                        bool _9922;
                                        if (_9914)
                                        {
                                            _9922 = _9911 >= _9909.z;
                                        }
                                        else
                                        {
                                            _9922 = _9914;
                                        }
                                        float _16334;
                                        float _16339;
                                        float _16344;
                                        int _16349;
                                        if (_9922)
                                        {
                                            bool _9928 = _9737.x > 0.0;
                                            float _16335;
                                            if (_9928)
                                            {
                                                _16335 = -_9737.z;
                                            }
                                            else
                                            {
                                                _16335 = _9737.z;
                                            }
                                            _16349 = _9928 ? 0 : 1;
                                            _16344 = _9911;
                                            _16339 = -_9737.y;
                                            _16334 = _16335;
                                        }
                                        else
                                        {
                                            bool _9948 = _9913 >= _9911;
                                            bool _9956;
                                            if (_9948)
                                            {
                                                _9956 = _9913 >= _9909.z;
                                            }
                                            else
                                            {
                                                _9956 = _9948;
                                            }
                                            float _16336;
                                            float _16341;
                                            float _16346;
                                            int _16351;
                                            if (_9956)
                                            {
                                                bool _9962 = _9737.y > 0.0;
                                                float _16342;
                                                if (_9962)
                                                {
                                                    _16342 = _9737.z;
                                                }
                                                else
                                                {
                                                    _16342 = -_9737.z;
                                                }
                                                _16351 = _9962 ? 2 : 3;
                                                _16346 = _9913;
                                                _16341 = _16342;
                                                _16336 = _9737.x;
                                            }
                                            else
                                            {
                                                bool _9980 = _9737.z > 0.0;
                                                float _16338;
                                                if (_9980)
                                                {
                                                    _16338 = _9737.x;
                                                }
                                                else
                                                {
                                                    _16338 = -_9737.x;
                                                }
                                                _16351 = _9980 ? 4 : 5;
                                                _16346 = _9909.z;
                                                _16341 = -_9737.y;
                                                _16336 = _16338;
                                            }
                                            _16349 = _16351;
                                            _16344 = _16346;
                                            _16339 = _16341;
                                            _16334 = _16336;
                                        }
                                        float2 _10005 = (float2(_16334, _16339) / float2(2.0 * _16344)) + float2(0.5);
                                        _10005.y = 1.0 - _10005.y;
                                        float3 _9761 = float3(fast::clamp(_9600 + (_10005 * float2(0.03125)), _9665, _9671), _9650);
                                        float _16354;
                                        do
                                        {
                                            if (_16349 == 0)
                                            {
                                                _16354 = _2300.sample_compare(_2300Smplr, _9761.xy, _9650);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16349 == 1)
                                                {
                                                    _16354 = _2311.sample_compare(_2311Smplr, _9761.xy, _9650);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16349 == 2)
                                                    {
                                                        _16354 = _2322.sample_compare(_2322Smplr, _9761.xy, _9650);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16349 == 3)
                                                        {
                                                            _16354 = _2333.sample_compare(_2333Smplr, _9761.xy, _9650);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16349 == 4)
                                                            {
                                                                _16354 = _2344.sample_compare(_2344Smplr, _9761.xy, _9650);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16354 = _2351.sample_compare(_2351Smplr, _9761.xy, _9650);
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
                                        _9765 = _16333 + _16354;
                                    }
                                    _16371 = _16333 / float(_9691);
                                    break;
                                } while(false);
                                if (_16371 <= 0.0)
                                {
                                    _16466 = _15794;
                                    _16465 = _15791;
                                    break;
                                }
                                _16466 = _15794 + ((_9530 * _16313) * _16371);
                                _16465 = _15791 + (((_9530 * _16371) * _15358.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9430 + _3466), _15776)), _15775.w));
                                break;
                            } while(false);
                        }
                        _15793 = _15794;
                        _15790 = _15791;
                    }
                    else
                    {
                        _15793 = float3(0.0);
                        _15790 = float3(0.0);
                    }
                    float3 _15789;
                    float3 _15792;
                    _15792 = _15793;
                    _15789 = _15790;
                    spvUnsafeArray<uint4, 4> _9081;
                    float3 _17267;
                    float3 _17268;
                    for (int _15780 = 0; _15780 < _2980._m0; _15792 = _17268, _15789 = _17267, _15780++)
                    {
                        _9081[0] = _2987._m0[0u];
                        _9081[1] = _2987._m0[1u];
                        _9081[2] = _2987._m0[2u];
                        _9081[3] = _2987._m0[3u];
                        if ((_9081[_15780 >> 7][(_15780 >> 5) & 3] & (1u << uint(_15780 & 31))) != 0u)
                        {
                            float3 _16285;
                            float3 _16286;
                            do
                            {
                                float3 _10131 = _2980._m1[_15780]._m0.xyz - _3461._m0;
                                float _10140 = fast::clamp(1.0 - (length(_10131) / _2980._m1[_15780]._m0.w), 0.0, 1.0);
                                if (_10140 <= 0.0)
                                {
                                    _16286 = _15792;
                                    _16285 = _15789;
                                    break;
                                }
                                float3 _10154 = fast::normalize(_328._m2 * float4(_10131, 0.0)).xyz;
                                float _10169 = dot(_10154, _15776);
                                float _16133;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16133 = abs(_10169);
                                }
                                else
                                {
                                    _16133 = fast::max(0.0, _10169);
                                }
                                if ((_10140 * _16133) <= 0.0)
                                {
                                    _16286 = _15792;
                                    _16285 = _15789;
                                    break;
                                }
                                float3 _10241 = (_2980._m1[_15780]._m1.xyz * _2980._m1[_15780]._m1.w) * _328._m13;
                                float3 _10254 = powr(fast::max(mix(float3(dot(_10241, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10241, float3(_328._m14)) * _10140, float3(0.0)), float3(2.2000000476837158203125));
                                float _16191;
                                do
                                {
                                    if (_2980._m1[_15780]._m2.x < 0.0)
                                    {
                                        _16191 = 1.0;
                                        break;
                                    }
                                    float2 _10317 = float2(int2(_2300.get_width(), _2300.get_height()));
                                    float2 _10324 = _2980._m1[_15780]._m2 / _10317;
                                    float3 _10334 = _3461._m0 - _2980._m1[_15780]._m0.xyz;
                                    float _10346 = ((_2980._m1[_15780]._m0.w * 3.0) * (length(_10334) / _2980._m1[_15780]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10368 = (_3461._m0 + ((_3461._m1 * _10346) * (1.0 - fast::max(dot(_3461._m1, fast::normalize(-_10334)), 0.0)))) - _2980._m1[_15780]._m0.xyz;
                                    float _10374 = length(_10368) / _2980._m1[_15780]._m0.w;
                                    float3 _10505 = abs(_10368);
                                    float _10507 = _10505.x;
                                    float _10509 = _10505.y;
                                    bool _10510 = _10507 >= _10509;
                                    bool _10518;
                                    if (_10510)
                                    {
                                        _10518 = _10507 >= _10505.z;
                                    }
                                    else
                                    {
                                        _10518 = _10510;
                                    }
                                    int _16136;
                                    if (_10518)
                                    {
                                        _16136 = (_10368.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10544 = _10509 >= _10507;
                                        bool _10552;
                                        if (_10544)
                                        {
                                            _10552 = _10509 >= _10505.z;
                                        }
                                        else
                                        {
                                            _10552 = _10544;
                                        }
                                        int _16138;
                                        if (_10552)
                                        {
                                            _16138 = (_10368.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16138 = (_10368.z > 0.0) ? 4 : 5;
                                        }
                                        _16136 = _16138;
                                    }
                                    float3 _16141;
                                    float3 _16146;
                                    if (_16136 == 0)
                                    {
                                        _16146 = float3(0.0, -1.0, 0.0);
                                        _16141 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16142;
                                        float3 _16147;
                                        if (_16136 == 1)
                                        {
                                            _16147 = float3(0.0, -1.0, 0.0);
                                            _16142 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16143;
                                            float3 _16148;
                                            if (_16136 == 2)
                                            {
                                                _16148 = float3(0.0, 0.0, 1.0);
                                                _16143 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10616 = _16136 == 3;
                                                float3 _16144;
                                                if (_10616)
                                                {
                                                    _16144 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16144 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16136 == 4));
                                                }
                                                _16148 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10616));
                                                _16143 = _16144;
                                            }
                                            _16147 = _16148;
                                            _16142 = _16143;
                                        }
                                        _16146 = _16147;
                                        _16141 = _16142;
                                    }
                                    float2 _10386 = float2(0.5) / _10317;
                                    float2 _10389 = _10324 + _10386;
                                    float2 _10395 = (_10324 + float2(0.03125)) - _10386;
                                    float _10402 = _10140 * fast::clamp(1.0 - (_3471 * 0.00048828125), 0.0, 1.0);
                                    int _16151;
                                    if (_10402 > 0.300000011920928955078125)
                                    {
                                        _16151 = 1;
                                    }
                                    else
                                    {
                                        _16151 = (_10402 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10415 = max(1, (_328._m18 / _16151));
                                    float _16153;
                                    _16153 = 0.0;
                                    float _10489;
                                    for (int _16152 = 0; _16152 < _10415; _16153 = _10489, _16152++)
                                    {
                                        float3 _10461 = _10368 + (((_16141 * ((_8800 * _2567[_16152].x) - (_8798 * _2567[_16152].y))) - (_16146 * ((_8798 * _2567[_16152].x) + (_8800 * _2567[_16152].y)))) * _10346);
                                        float3 _10633 = abs(_10461);
                                        float _10635 = _10633.x;
                                        float _10637 = _10633.y;
                                        bool _10638 = _10635 >= _10637;
                                        bool _10646;
                                        if (_10638)
                                        {
                                            _10646 = _10635 >= _10633.z;
                                        }
                                        else
                                        {
                                            _10646 = _10638;
                                        }
                                        float _16154;
                                        float _16159;
                                        float _16164;
                                        int _16169;
                                        if (_10646)
                                        {
                                            bool _10652 = _10461.x > 0.0;
                                            float _16155;
                                            if (_10652)
                                            {
                                                _16155 = -_10461.z;
                                            }
                                            else
                                            {
                                                _16155 = _10461.z;
                                            }
                                            _16169 = _10652 ? 0 : 1;
                                            _16164 = _10635;
                                            _16159 = -_10461.y;
                                            _16154 = _16155;
                                        }
                                        else
                                        {
                                            bool _10672 = _10637 >= _10635;
                                            bool _10680;
                                            if (_10672)
                                            {
                                                _10680 = _10637 >= _10633.z;
                                            }
                                            else
                                            {
                                                _10680 = _10672;
                                            }
                                            float _16156;
                                            float _16161;
                                            float _16166;
                                            int _16171;
                                            if (_10680)
                                            {
                                                bool _10686 = _10461.y > 0.0;
                                                float _16162;
                                                if (_10686)
                                                {
                                                    _16162 = _10461.z;
                                                }
                                                else
                                                {
                                                    _16162 = -_10461.z;
                                                }
                                                _16171 = _10686 ? 2 : 3;
                                                _16166 = _10637;
                                                _16161 = _16162;
                                                _16156 = _10461.x;
                                            }
                                            else
                                            {
                                                bool _10704 = _10461.z > 0.0;
                                                float _16158;
                                                if (_10704)
                                                {
                                                    _16158 = _10461.x;
                                                }
                                                else
                                                {
                                                    _16158 = -_10461.x;
                                                }
                                                _16171 = _10704 ? 4 : 5;
                                                _16166 = _10633.z;
                                                _16161 = -_10461.y;
                                                _16156 = _16158;
                                            }
                                            _16169 = _16171;
                                            _16164 = _16166;
                                            _16159 = _16161;
                                            _16154 = _16156;
                                        }
                                        float2 _10729 = (float2(_16154, _16159) / float2(2.0 * _16164)) + float2(0.5);
                                        _10729.y = 1.0 - _10729.y;
                                        float3 _10485 = float3(fast::clamp(_10324 + (_10729 * float2(0.03125)), _10389, _10395), _10374);
                                        float _16174;
                                        do
                                        {
                                            if (_16169 == 0)
                                            {
                                                _16174 = _2300.sample_compare(_2300Smplr, _10485.xy, _10374);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16169 == 1)
                                                {
                                                    _16174 = _2311.sample_compare(_2311Smplr, _10485.xy, _10374);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16169 == 2)
                                                    {
                                                        _16174 = _2322.sample_compare(_2322Smplr, _10485.xy, _10374);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16169 == 3)
                                                        {
                                                            _16174 = _2333.sample_compare(_2333Smplr, _10485.xy, _10374);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16169 == 4)
                                                            {
                                                                _16174 = _2344.sample_compare(_2344Smplr, _10485.xy, _10374);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16174 = _2351.sample_compare(_2351Smplr, _10485.xy, _10374);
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
                                        _10489 = _16153 + _16174;
                                    }
                                    _16191 = _16153 / float(_10415);
                                    break;
                                } while(false);
                                if (_16191 <= 0.0)
                                {
                                    _16286 = _15792;
                                    _16285 = _15789;
                                    break;
                                }
                                _16286 = _15792 + ((_10254 * _16133) * _16191);
                                _16285 = _15789 + (((_10254 * _16191) * _15358.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10154 + _3466), _15776)), _15775.w));
                                break;
                            } while(false);
                            _17268 = _16286;
                            _17267 = _16285;
                        }
                        else
                        {
                            _17268 = _15792;
                            _17267 = _15789;
                        }
                    }
                    float3 _15843;
                    do
                    {
                        float4 _10905 = _1405.sample(_1405Smplr, _3461._m7);
                        float3 _10913 = ((_10905.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10831 = length(_10913);
                        if (_10831 == 0.0)
                        {
                            _15843 = _15792;
                            break;
                        }
                        float _10857 = _10831 * ((dot(_3461._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10913)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10857 == 0.0)
                        {
                            _15843 = _15792;
                            break;
                        }
                        float3 _10873 = (_3461._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10928 = floor(_10873);
                        float3 _10931 = _10873 - _10928;
                        float3 _10939 = (_10931 * _10931) * (float3(3.0) - (_10931 * 2.0));
                        float3 _11013 = fract(_10928 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11022 = _11013 + float3(dot(_11013, _11013.yxz + float3(19.1900005340576171875)));
                        float _11024 = _11022.x;
                        float _11026 = _11022.y;
                        float _11029 = _11022.z;
                        float3 _11056 = fract((_10928 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11065 = _11056 + float3(dot(_11056, _11056.yxz + float3(19.1900005340576171875)));
                        float _11067 = _11065.x;
                        float _11069 = _11065.y;
                        float _11072 = _11065.z;
                        float _10953 = _10939.x;
                        float3 _11099 = fract((_10928 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11108 = _11099 + float3(dot(_11099, _11099.yxz + float3(19.1900005340576171875)));
                        float _11110 = _11108.x;
                        float _11112 = _11108.y;
                        float _11115 = _11108.z;
                        float3 _11142 = fract((_10928 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11151 = _11142 + float3(dot(_11142, _11142.yxz + float3(19.1900005340576171875)));
                        float _11153 = _11151.x;
                        float _11155 = _11151.y;
                        float _11158 = _11151.z;
                        float _10971 = _10939.z;
                        float3 _11185 = fract((_10928 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11194 = _11185 + float3(dot(_11185, _11185.yxz + float3(19.1900005340576171875)));
                        float _11196 = _11194.x;
                        float _11198 = _11194.y;
                        float _11201 = _11194.z;
                        float3 _11228 = fract((_10928 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11237 = _11228 + float3(dot(_11228, _11228.yxz + float3(19.1900005340576171875)));
                        float _11239 = _11237.x;
                        float _11241 = _11237.y;
                        float _11244 = _11237.z;
                        float3 _11271 = fract((_10928 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11280 = _11271 + float3(dot(_11271, _11271.yxz + float3(19.1900005340576171875)));
                        float _11282 = _11280.x;
                        float _11284 = _11280.y;
                        float _11287 = _11280.z;
                        float3 _11314 = fract((_10928 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11323 = _11314 + float3(dot(_11314, _11314.yxz + float3(19.1900005340576171875)));
                        float _11325 = _11323.x;
                        float _11327 = _11323.y;
                        float _11330 = _11323.z;
                        float _11008 = mix(mix(mix(dot(_10931, float3(-1.0) + (fract(float3((_11024 + _11026) * _11029, (_11024 + _11029) * _11026, (_11026 + _11029) * _11024)) * 2.0)), dot(_10931 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11067 + _11069) * _11072, (_11067 + _11072) * _11069, (_11069 + _11072) * _11067)) * 2.0)), _10953), mix(dot(_10931 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11110 + _11112) * _11115, (_11110 + _11115) * _11112, (_11112 + _11115) * _11110)) * 2.0)), dot(_10931 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11153 + _11155) * _11158, (_11153 + _11158) * _11155, (_11155 + _11158) * _11153)) * 2.0)), _10953), _10971), mix(mix(dot(_10931 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11196 + _11198) * _11201, (_11196 + _11201) * _11198, (_11198 + _11201) * _11196)) * 2.0)), dot(_10931 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11239 + _11241) * _11244, (_11239 + _11244) * _11241, (_11241 + _11244) * _11239)) * 2.0)), _10953), mix(dot(_10931 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11282 + _11284) * _11287, (_11282 + _11287) * _11284, (_11284 + _11287) * _11282)) * 2.0)), dot(_10931 - float3(1.0), float3(-1.0) + (fract(float3((_11325 + _11327) * _11330, (_11325 + _11330) * _11327, (_11327 + _11330) * _11325)) * 2.0)), _10953), _10971), _10939.y);
                        _15843 = _15792 + fast::max(float3(0.0), ((_9237 + _15792) * _10857) * fast::clamp(powr(1.019999980926513671875 - abs(_11008), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11375 = (_1003._m7 & 112) != int(0u);
                    bool _11379 = (_1003._m7 & 8) != int(0u);
                    bool _11382 = _1003._m14 != 0;
                    float3 _15845;
                    float3 _15846;
                    _15846 = _15843;
                    _15845 = _15789;
                    float3 _17281;
                    float3 _17282;
                    float _17427;
                    float _16046;
                    for (int _15844 = 0; _15844 < _328._m27; _16046 = _17427, _15846 = _17282, _15845 = _17281, _15844++)
                    {
                        float3 _11402 = fast::normalize(_328._m2 * float4(_328._m29[_15844]._m0.xyz, 0.0)).xyz;
                        float _11406 = dot(_11402, _15776);
                        float _16014;
                        if ((_11375 || _11379) || _11382)
                        {
                            _16014 = abs(_11406);
                        }
                        else
                        {
                            _16014 = fast::max(0.0, _11406);
                        }
                        if (_16014 <= 0.0)
                        {
                            _17427 = _16046;
                            _17282 = _15846;
                            _17281 = _15845;
                            continue;
                        }
                        float _16062;
                        if (_328._m29[_15844]._m5 > 0.0)
                        {
                            float _11521 = mix(1.0, _1755.sample(_1755Smplr, (((_3461._m0.xy + (_328._m41.xy * (_328._m41.z - _3461._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15844]._m5 * fast::clamp(1.0 - ((_3461._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11521 <= 0.0)
                            {
                                _17427 = _16046;
                                _17282 = _15846;
                                _17281 = _15845;
                                continue;
                            }
                            _16062 = _11521;
                        }
                        else
                        {
                            _16062 = 1.0;
                        }
                        float _16041;
                        do
                        {
                            if (_328._m29[_15844]._m3 == 0)
                            {
                                _16041 = 1.0;
                                break;
                            }
                            float2 _11573 = float2(1.0) / float2(int3(_1870.get_width(), _1870.get_height(), _1870.get_array_size()).xy);
                            bool _16033;
                            float _16042;
                            int _16017 = 0;
                            for (;;)
                            {
                                if (_16017 < _328._m29[_15844]._m3)
                                {
                                    int _11656 = _16017 / 4;
                                    int _11658 = spvSMod(_16017, 4);
                                    float4 _11674 = _328._m29[_15844]._m7[_16017] * float4(_3461._m0 + (_9183 * _328._m29[_15844]._m2[_11656][_11658]), 1.0);
                                    float _11677 = _11674.x * 0.5;
                                    float _11678 = _11677 + 0.5;
                                    float _11681 = _11674.y * 0.5;
                                    float _11682 = 0.5 - _11681;
                                    float _11684 = _11674.z;
                                    float3 _11685 = float3(_11678, _11682, _11684);
                                    float _11701 = _11573.x * 2.0;
                                    float _11702 = fast::min(fast::min(_11678, _11682), fast::min(0.5 - _11677, _11681 + 0.5)) - _11701;
                                    if ((isunordered(_11702, 0.0) || _11702 < 0.0))
                                    {
                                        _16017++;
                                        continue;
                                    }
                                    float _11750 = float(_328._m29[_15844]._m4 + _16017);
                                    int _16018;
                                    float _16019;
                                    _16019 = 0.0;
                                    _16018 = -1;
                                    float _16040;
                                    for (; _16018 <= 1; _16019 = _16040, _16018++)
                                    {
                                        _16040 = _16019;
                                        for (int _16038 = -1; _16038 <= 1; )
                                        {
                                            float4 _11777 = float4(_11685.xy + (float2(float(_16018), float(_16038)) * _11573), _11750, _11684);
                                            _16040 += _1870.sample_compare(_1870Smplr, _11777.xy, uint(rint(_11777.z)), _11684);
                                            _16038++;
                                            continue;
                                        }
                                    }
                                    float _11791 = _16019 * 0.111111111938953399658203125;
                                    int _11722 = _16017 + 1;
                                    bool _11728 = _328._m29[_15844]._m6 > 0.0;
                                    float _16020;
                                    if ((_11722 == _328._m29[_15844]._m3) && _11728)
                                    {
                                        _16020 = mix(1.0, _11791, fast::clamp(_11702 / _328._m29[_15844]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16020 = _11791;
                                    }
                                    float _11598 = _11702 * 10.0;
                                    bool _11600 = _11598 < 1.0;
                                    bool _11607;
                                    if (_11600)
                                    {
                                        _11607 = _11722 < _328._m29[_15844]._m3;
                                    }
                                    else
                                    {
                                        _11607 = _11600;
                                    }
                                    float _16030;
                                    if (_11607)
                                    {
                                        float4 _11816 = _328._m29[_15844]._m7[_11722] * float4(_3461._m0 + (_9183 * _328._m29[_15844]._m2[_11722 / 4][spvSMod(_11722, 4)]), 1.0);
                                        float _11819 = _11816.x * 0.5;
                                        float _11820 = _11819 + 0.5;
                                        float _11823 = _11816.y * 0.5;
                                        float _11824 = 0.5 - _11823;
                                        float _11826 = _11816.z;
                                        float3 _11827 = float3(_11820, _11824, _11826);
                                        float _11844 = fast::min(fast::min(_11820, _11824), fast::min(0.5 - _11819, _11823 + 0.5)) - _11701;
                                        float _16031;
                                        if (_11844 >= 0.0)
                                        {
                                            float _11892 = float(_328._m29[_15844]._m4 + _11722);
                                            int _16025;
                                            float _16026;
                                            _16026 = 0.0;
                                            _16025 = -1;
                                            float _16037;
                                            for (; _16025 <= 1; _16026 = _16037, _16025++)
                                            {
                                                _16037 = _16026;
                                                for (int _16035 = -1; _16035 <= 1; )
                                                {
                                                    float4 _11919 = float4(_11827.xy + (float2(float(_16025), float(_16035)) * _11573), _11892, _11826);
                                                    _16037 += _1870.sample_compare(_1870Smplr, _11919.xy, uint(rint(_11919.z)), _11826);
                                                    _16035++;
                                                    continue;
                                                }
                                            }
                                            float _11933 = _16026 * 0.111111111938953399658203125;
                                            float _16027;
                                            if (((_16017 + 2) == _328._m29[_15844]._m3) && _11728)
                                            {
                                                _16027 = mix(1.0, _11933, fast::clamp(_11844 / _328._m29[_15844]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16027 = _11933;
                                            }
                                            _16031 = mix(_16027, _16020, _11598);
                                        }
                                        else
                                        {
                                            float _16032;
                                            if (_11728)
                                            {
                                                _16032 = mix(1.0, _16020, _11598);
                                            }
                                            else
                                            {
                                                _16032 = _16020;
                                            }
                                            _16031 = _16032;
                                        }
                                        _16030 = _16031;
                                    }
                                    else
                                    {
                                        _16030 = _16020;
                                    }
                                    _16042 = _16030;
                                    _16033 = true;
                                    break;
                                }
                                else
                                {
                                    _16042 = _16046;
                                    _16033 = false;
                                    break;
                                }
                            }
                            if (_16033)
                            {
                                _16041 = _16042;
                                break;
                            }
                            _16041 = 1.0;
                            break;
                        } while(false);
                        float _11448 = _16062 * _16041;
                        if (_11448 <= 0.0)
                        {
                            _17427 = _16041;
                            _17282 = _15846;
                            _17281 = _15845;
                            continue;
                        }
                        float3 _11953 = (_328._m29[_15844]._m1.xyz * _328._m29[_15844]._m1.w) * _328._m13;
                        float3 _11966 = powr(fast::max(mix(float3(dot(_11953, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11953, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17427 = _16041;
                        _17282 = _15846 + ((_11966 * _16014) * _11448);
                        _17281 = _15845 + (((_11966 * _11448) * _15358.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11402 + _3466), _15776)), _15775.w));
                    }
                    _15853 = _15845;
                    _15848 = _15846;
                    _15847 = _9237;
                }
                else
                {
                    _15853 = float3(0.0);
                    _15848 = float3(0.0);
                    _15847 = float3(0.0);
                }
                float3 _15862;
                float3 _15863;
                float3 _15864;
                if (_8786 > 0.0)
                {
                    float3 _8824 = float3(_8786);
                    bool _12018;
                    if (_3481)
                    {
                        _12018 = (_1003._m7 & 120) == 0;
                    }
                    else
                    {
                        _12018 = _3481;
                    }
                    float3 _12021 = fast::normalize(_3461._m1);
                    float3 _15850;
                    _15850 = float3(0.0);
                    float3 _17283;
                    for (int _15849 = 0; _15849 < _328._m27; _15850 = _17283, _15849++)
                    {
                        float _12034 = dot(_328._m29[_15849]._m0.xyz, _12021);
                        float _15992;
                        if (_12018)
                        {
                            _15992 = fast::max(0.0, _12034);
                        }
                        else
                        {
                            _15992 = abs(_12034);
                        }
                        if (_15992 <= 0.0)
                        {
                            _17283 = _15850;
                            continue;
                        }
                        float _15994;
                        if (_328._m29[_15849]._m5 > 0.0)
                        {
                            _15994 = mix(1.0, _1755.sample(_1755Smplr, (((_3461._m0.xy + (_328._m41.xy * (_328._m41.z - _3461._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15849]._m5 * fast::clamp(1.0 - ((_3461._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15994 = 1.0;
                        }
                        float _16007;
                        if (_15994 > 0.0)
                        {
                            float _15997;
                            do
                            {
                                int _12150 = _328._m29[_15849]._m3 - 1;
                                if (_12150 < 0)
                                {
                                    _15997 = 1.0;
                                    break;
                                }
                                float4 _12231 = _328._m29[_15849]._m7[_12150] * float4(_3461._m0 + (_12021 * _328._m29[_15849]._m2[_12150 / 4][spvSMod(_12150, 4)]), 1.0);
                                float _12234 = _12231.x * 0.5;
                                float _12235 = _12234 + 0.5;
                                float _12238 = _12231.y * 0.5;
                                float _12239 = 0.5 - _12238;
                                float _12241 = _12231.z;
                                float _12259 = fast::min(fast::min(_12235, _12239), fast::min(0.5 - _12234, _12238 + 0.5)) - ((float2(1.0) / float2(int3(_1870.get_width(), _1870.get_height(), _1870.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12259, 0.0) || _12259 < 0.0))
                                {
                                    _15997 = 1.0;
                                    break;
                                }
                                float4 _12186 = float4(_12235, _12239, float(_328._m29[_15849]._m4 + _12150), _12241);
                                float _12188 = _1870.sample_compare(_1870Smplr, _12186.xy, uint(rint(_12186.z)), _12241);
                                float _15996;
                                if (_328._m29[_15849]._m6 > 0.0)
                                {
                                    _15996 = mix(1.0, _12188, fast::clamp(_12259 / _328._m29[_15849]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15996 = _12188;
                                }
                                _15997 = _15996;
                                break;
                            } while(false);
                            _16007 = _15994 * _15997;
                        }
                        else
                        {
                            _16007 = _15994;
                        }
                        float3 _12281 = (_328._m29[_15849]._m1.xyz * _328._m29[_15849]._m1.w) * _328._m13;
                        _17283 = _15850 + ((powr(fast::max(mix(float3(dot(_12281, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12281, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15992) * _16007);
                    }
                    _15864 = mix(_15847, _3461._m9, _8824);
                    _15863 = mix(_15848, _3461._m10 + _15850, _8824);
                    _15862 = _15853 * (1.0 - _8786);
                }
                else
                {
                    _15864 = _15847;
                    _15863 = _15848;
                    _15862 = _15853;
                }
                float _15915;
                do
                {
                    if (_328._m42.x <= 0.0)
                    {
                        _15915 = 1.0;
                        break;
                    }
                    float _15911;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15911 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15911 = gl_FragCoord.z;
                    }
                    float _12350 = (_328._m9.x * _328._m9.y) / ((_15911 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    int2 _12353 = int2(_1482.get_width(), _1482.get_height());
                    float2 _12365 = ((gl_FragCoord.xy / float2(_328._m0.zw)) * float2(_12353)) - float2(0.5);
                    int2 _12368 = int2(floor(_12365));
                    float2 _12372 = _12365 - float2(_12368);
                    float _12375 = (0.02999999932944774627685546875 * _12350) + 0.0500000007450580596923828125;
                    float _15913;
                    float _15914;
                    _15914 = 0.0;
                    _15913 = 0.0;
                    for (int _15912 = 0; _15912 < 4; )
                    {
                        int2 _12385 = int2(_15912 & 1, _15912 >> 1);
                        float4 _12395 = _1482.read(uint2(clamp(_12368 + _12385, int2(0), _12353 - int2(1))), 0);
                        float2 _12402 = mix(float2(1.0) - _12372, _12372, float2(_12385));
                        float _12408 = (_12395.y - _12350) / _12375;
                        float _12418 = 1.0 + (_12408 * _12408);
                        float _12424 = ((_12402.x * _12402.y) + 0.001000000047497451305389404296875) / (_12418 * _12418);
                        _15914 += _12424;
                        _15913 += (_12395.x * _12424);
                        _15912++;
                        continue;
                    }
                    _15915 = _15913 / _15914;
                    break;
                } while(false);
                float4 _3765 = out.m_3455;
                float3 _12463 = powr(fast::max((powr(fast::max(_3765.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15864 * (1.0 - (in.m_3397 * _328._m16))) * _15915) + _15863, float3(_1003._m19))) + (_15862 * _1003._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3455.x = _12463.x;
                out.m_3455.y = _12463.y;
                out.m_3455.z = _12463.z;
            }
            if ((_1003._m14 & 262144) == 262144)
            {
                float4 _3791 = out.m_3455;
                float3 _3793 = _3791.xyz + (_15647.xyz * _1003._m20);
                out.m_3455.x = _3793.x;
                out.m_3455.y = _3793.y;
                out.m_3455.z = _3793.z;
            }
            float4 _3801 = out.m_3455;
            float4 _15990;
            do
            {
                float _12596 = _328._m6.w * _328._m34;
                float3 _12670 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12671 = -_12670;
                float _12623 = _12671.z;
                float _12627 = fast::min(_12623, _3461._m0.z);
                float _12631 = fast::max(_12623, _3461._m0.z);
                float _12634 = _12631 - _12627;
                float _15967;
                if (_12634 > 1.0)
                {
                    _15967 = ((fast::min(_12631, _328._m35) - fast::min(_12627, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12627, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12631, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12634;
                }
                else
                {
                    _15967 = exp((-fast::max((0.5 * (_12627 + _12631)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12610 = _12596 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3471 * mix(_15967, 1.0, _328._m36));
                float _15972;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15972 = 0.0;
                        break;
                    }
                    float _15968;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15968 = 0.0;
                            break;
                        }
                        _15968 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12671, _3461._m0));
                        break;
                    } while(false);
                    float _15971;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15971 = 0.0;
                            break;
                        }
                        float _15970;
                        _15970 = 0.0;
                        for (int _15969 = 0; _15969 < 16; )
                        {
                            float2 _12838 = mix(_12671.xy, _3461._m0.xy, float2((float(_15969) + 0.5) * 0.0625));
                            float2 _12849 = fast::min(_12838 - _328._m8.xy, _328._m8.zw - _12838);
                            _15970 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12849.x, _12849.y)));
                            _15969++;
                            continue;
                        }
                        _15971 = 1.0 - exp(-(((_15970 * 0.375) * distance(_12671.xy, _3461._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15972 = _328._m6.w * fast::max(_15968, _15971);
                    break;
                } while(false);
                float _15979;
                if ((_1003._m14 & 16777216) == 16777216)
                {
                    _15979 = 1.0 - smoothstep(_1003._m24, _1003._m25, _3471);
                }
                else
                {
                    _15979 = 1.0;
                }
                if ((_1003._m14 & 67108864) == 67108864)
                {
                    float3 _12505 = mix(_3801.xyz, _328._m6.xyz, float3(_12610));
                    float4 _15598;
                    _15598.x = _12505.x;
                    _15598.y = _12505.y;
                    _15598.z = _12505.z;
                    float3 _12889 = fast::normalize(_3461._m0 + _12670);
                    float4 _12923 = _901.sample(_901Smplr, float3(-_12889.x, _12889.yz));
                    float _12946 = fast::max(dot(_12889, _328._m31.xyz), 0.0);
                    float _12950 = 1.0 - abs(_12889.z);
                    float _15985;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15985 = 0.0;
                            break;
                        }
                        float3 _13005 = fast::normalize(_12889);
                        float _13007 = _13005.z;
                        float _15984;
                        if (_13007 > 0.0)
                        {
                            _15984 = fast::clamp((fast::max(_328._m35 - _12623, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12623, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13007 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15984 = 1.0;
                        }
                        _15985 = (_12596 * (1.0 - smoothstep(0.0, _328._m7.z, _13007))) * mix(_15984, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15990 = float4(mix(_15598.xyz, mix((_12923.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12946 * _12946) * _12946) * _12946) * _12950) * _12950) + (0.5 * powr(_12946, 64.0)))), _328._m6.xyz, float3(fast::max(_15985, _328._m6.w * _328._m30.w))), float3(_15972)), _3801.w * _15979);
                    break;
                }
                float4 _15991;
                if (_1003._m26 < 0.0)
                {
                    if (_15979 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12546 = mix(_3801.xyz, _328._m6.xyz, float3(_12610));
                    float4 _15620 = _3801;
                    _15620.x = _12546.x;
                    _15620.y = _12546.y;
                    _15620.z = _12546.z;
                    float3 _13090 = fast::normalize(_3461._m0 + _12670);
                    float4 _13124 = _901.sample(_901Smplr, float3(-_13090.x, _13090.yz));
                    float _13147 = fast::max(dot(_13090, _328._m31.xyz), 0.0);
                    float _13151 = 1.0 - abs(_13090.z);
                    float _15981;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15981 = 0.0;
                            break;
                        }
                        float3 _13206 = fast::normalize(_13090);
                        float _13208 = _13206.z;
                        float _15980;
                        if (_13208 > 0.0)
                        {
                            _15980 = fast::clamp((fast::max(_328._m35 - _12623, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12623, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13208 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15980 = 1.0;
                        }
                        _15981 = (_12596 * (1.0 - smoothstep(0.0, _328._m7.z, _13208))) * mix(_15980, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12559 = mix(_15620.xyz, mix((_13124.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13147 * _13147) * _13147) * _13147) * _13151) * _13151) + (0.5 * powr(_13147, 64.0)))), _328._m6.xyz, float3(fast::max(_15981, _328._m6.w * _328._m30.w))), float3(_15972));
                    float4 _15633 = _15620;
                    _15633.x = _12559.x;
                    _15633.y = _12559.y;
                    _15633.z = _12559.z;
                    _15991 = _15633;
                }
                else
                {
                    _15991 = mix(float4(_1003._m26, _1003._m26, _1003._m26, _1003._m27), _3801, float4(((1.0 - _12610) * (1.0 - _15972)) * _15979));
                }
                _15990 = _15991;
                break;
            } while(false);
            out.m_3455 = _15990;
        }
        if (_328._m26 == 1)
        {
            float3 _16766;
            do
            {
                int3 _13335 = clamp(int3(floor(((_3461._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13362 = (((((_13335.z * int(_328._m5._m3.y)) + _13335.y) * int(_328._m5._m3.x)) + _13335.x) * 2) + 1;
                if (_1331._m0[_13362] < 3)
                {
                    _16766 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1331._m0[_13362] < 6)
                    {
                        _16766 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_13362] < 9)
                        {
                            _16766 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16766 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3455.x = _16766.x;
            out.m_3455.y = _16766.y;
            out.m_3455.z = _16766.z;
        }
        break;
    } while(false);
    return out;
}


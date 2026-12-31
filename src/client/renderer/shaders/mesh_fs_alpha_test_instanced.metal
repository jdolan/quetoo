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
    float4x4 _m42;
    float4 _m43;
};

struct _1000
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

struct _1328
{
    int _m0[1];
};

struct _1345
{
    int _m0[1];
};

struct _2931
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2933
{
    int _m0;
    _2931 _m1[1];
};

struct _2963
{
    int _m0;
    _2931 _m1[1];
};

struct _2970
{
    uint4 _m0[4];
    float _m1;
};

constant float _15627 = {};
constant float4 _17716 = {};

constant spvUnsafeArray<float2, 16> _2551 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3440 [[color(0)]];
    float m_3401 [[color(1)]];
};

struct main0_in
{
    float3 m_3446_m0 [[user(locn0)]];
    float3 m_3446_m1 [[user(locn1)]];
    float3 m_3446_m2 [[user(locn2)]];
    float3 m_3446_m3 [[user(locn3)]];
    float3 m_3446_m4 [[user(locn4)]];
    float3 m_3446_m5 [[user(locn5)]];
    float2 m_3446_m6 [[user(locn6)]];
    float3 m_3446_m7 [[user(locn7)]];
    float4 m_3446_m8 [[user(locn8)]];
    float3 m_3446_m9 [[user(locn9)]];
    float3 m_3446_m10 [[user(locn10)]];
    float m_3446_m11 [[user(locn11)]];
    float m_3404 [[user(locn12), flat]];
    float m_3382 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2970& _2972 [[buffer(1)]], constant _1000& _1002 [[buffer(2)]], const device _2933& _2935 [[buffer(3)]], const device _2963& _2965 [[buffer(4)]], const device _1328& _1330 [[buffer(5)]], const device _1345& _1347 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2284 [[texture(1)]], depth2d<float> _2295 [[texture(2)]], depth2d<float> _2306 [[texture(3)]], depth2d<float> _2317 [[texture(4)]], depth2d<float> _2328 [[texture(5)]], depth2d<float> _2335 [[texture(6)]], texture3d<float> _1404 [[texture(7)]], texture3d<float> _1419 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1117 [[texture(10)]], texture2d<float> _1121 [[texture(11)]], depth2d_array<float> _1854 [[texture(12)]], texture2d<float> _1739 [[texture(13)]], texture2d<float> _1487 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2284Smplr [[sampler(1)]], sampler _2295Smplr [[sampler(2)]], sampler _2306Smplr [[sampler(3)]], sampler _2317Smplr [[sampler(4)]], sampler _2328Smplr [[sampler(5)]], sampler _2335Smplr [[sampler(6)]], sampler _1404Smplr [[sampler(7)]], sampler _1419Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1117Smplr [[sampler(10)]], sampler _1121Smplr [[sampler(11)]], sampler _1854Smplr [[sampler(12)]], sampler _1739Smplr [[sampler(13)]], sampler _1487Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3446 = {};
    _3446._m0 = in.m_3446_m0;
    _3446._m1 = in.m_3446_m1;
    _3446._m2 = in.m_3446_m2;
    _3446._m3 = in.m_3446_m3;
    _3446._m4 = in.m_3446_m4;
    _3446._m5 = in.m_3446_m5;
    _3446._m6 = in.m_3446_m6;
    _3446._m7 = in.m_3446_m7;
    _3446._m8 = in.m_3446_m8;
    _3446._m9 = in.m_3446_m9;
    _3446._m10 = in.m_3446_m10;
    _3446._m11 = in.m_3446_m11;
    do
    {
        out.m_3401 = gl_FragCoord.z;
        bool _3406 = in.m_3404 > 0.0;
        bool _3415;
        if (_3406)
        {
            _3415 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3404;
        }
        else
        {
            _3415 = _3406;
        }
        if (_3415)
        {
            discard_fragment();
        }
        bool _3420 = in.m_3404 < 0.0;
        bool _3430;
        if (_3420)
        {
            _3430 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3404);
        }
        else
        {
            _3430 = _3420;
        }
        if (_3430)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3440 = float4(1.0);
            break;
        }
        float3 _3451 = fast::normalize(-_3446._m2);
        float _3456 = length(_3446._m2);
        bool _3466 = _1002._m14 == 0;
        if (_3466)
        {
            float3 _3918 = float3(_3446._m6, 0.0);
            float4 _3919 = _978.sample(_978Smplr, _3918.xy, uint(rint(_3918.z)));
            if ((_1002._m7 & 1024) == 1024)
            {
                if (_3919.w < _1002._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16487;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16487 = float4(0.0);
                    break;
                }
                float3 _3936 = float3(_3446._m6, 3.0);
                _16487 = _978.sample(_978Smplr, _3936.xy, uint(rint(_3936.z)));
                break;
            } while(false);
            float3 _3501 = _3919.xyz * (1.0 - _16487.w);
            _3919.x = _3501.x;
            _3919.y = _3501.y;
            _3919.z = _3501.z;
            float3 _3520 = _3919.xyz + ((_1002._m31[0] * _16487.x).xyz * _16487.w);
            float4 _14986 = _3919;
            _14986.x = _3520.x;
            _14986.y = _3520.y;
            _14986.z = _3520.z;
            float3 _3539 = _14986.xyz + ((_1002._m31[1] * _16487.y).xyz * _16487.w);
            float4 _14994 = _14986;
            _14994.x = _3539.x;
            _14994.y = _3539.y;
            _14994.z = _3539.z;
            float3 _3558 = _14994.xyz + ((_1002._m31[2] * _16487.z).xyz * _16487.w);
            float4 _15002 = _14994;
            _15002.x = _3558.x;
            _15002.y = _3558.y;
            _15002.z = _3558.z;
            float4 _16492;
            if (_328._m26 == 2)
            {
                float3 _16490;
                do
                {
                    int3 _3999 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4026 = (((((_3999.z * int(_328._m5._m3.y)) + _3999.y) * int(_328._m5._m3.x)) + _3999.x) * 2) + 1;
                    if (_1330._m0[_4026] < 3)
                    {
                        _16490 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_4026] < 6)
                        {
                            _16490 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_4026] < 9)
                            {
                                _16490 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16490 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3948 = _16490 * (0.5 + dot(_15002.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15011 = _15002;
                _15011.x = _3948.x;
                _15011.y = _3948.y;
                _15011.z = _3948.z;
                _16492 = _15011;
            }
            else
            {
                _16492 = _15002;
            }
            out.m_3440 = _16492 * _3446._m8;
            float _4071 = fast::clamp((_3456 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16630;
            float3 _16631;
            float3 _16636;
            if (_4071 < 1.0)
            {
                float4 _16558;
                float3 _16559;
                if ((_1002._m14 & 131072) == 131072)
                {
                    _16559 = fast::normalize(_3446._m3);
                    _16558 = float4(_16492.xyz, powr(1.0 + _1002._m11, 4.0));
                }
                else
                {
                    float3 _4203 = float3(_3446._m6, 1.0);
                    float3 _4214 = float3(_1002._m9, _1002._m9, 1.0);
                    float3 _4238 = float3(_3446._m6, 2.0);
                    float4 _4239 = _978.sample(_978Smplr, _4238.xy, uint(rint(_4238.z)));
                    float2 _4271;
                    _4271.x = _978.calculate_clamped_lod(_978Smplr, _3446._m6);
                    _4271.y = _978.calculate_unclamped_lod(_978Smplr, _3446._m6);
                    float _4293 = powr(1.0 + (_1002._m11 * _4239.w), 4.0);
                    _16559 = fast::normalize(float3x3(_3446._m4, _3446._m5, _3446._m3) * (((_978.sample(_978Smplr, _4203.xy, uint(rint(_4203.z))).xyz * 2.0) - float3(1.0)) * _4214));
                    _16558 = float4(_4239.xyz * _1002._m10, _4293 * fast::min(1.0 / (1.0 + (_4293 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4203.xy, uint(rint(_4203.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4214), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4293 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4203.xy, uint(rint(_4203.z)), level(fast::max(1.0, _4271.x))).xyz * 2.0) - float3(1.0)) * _4214), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4345 = powr(fast::max(_16558.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15026;
                _15026.x = _4345.x;
                _15026.y = _4345.y;
                _15026.z = _4345.z;
                float _4353 = fract(sin(dot(_3446._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4083 = sin(_4353);
                float _4085 = cos(_4353);
                float3 _4468 = fast::normalize(_3446._m1);
                float _4489 = 0.5 * _4468.z;
                float4 _4527 = _1419.sample(_1419Smplr, _3446._m7);
                float4 _4534 = _1419.sample(_1419Smplr, _3446._m7);
                float _4499 = fast::max(0.25, _4527.y) * (1.0 - (_4534.x * _328._m16));
                float3 _16561;
                _16561 = float3(0.0);
                for (int _16560 = 0; _16560 < _328._m27; )
                {
                    float3 _4587 = (_328._m29[_16560]._m1.xyz * _328._m29[_16560]._m1.w) * _328._m13;
                    _16561 += (powr(fast::max(mix(float3(dot(_4587, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4587, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16560]._m0.z, 0.0));
                    _16560++;
                    continue;
                }
                float3 _4522 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4468, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4499, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4489)) + (((_16561 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4499), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4489));
                float3 _16573;
                float3 _16576;
                if (_328._m23 == 0)
                {
                    int3 _4628 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4649 = ((((_4628.z * int(_328._m5._m3.y)) + _4628.y) * int(_328._m5._m3.x)) + _4628.x) * 2;
                    int _4655 = _4649 + 1;
                    float3 _16574;
                    float3 _16577;
                    _16577 = float3(0.0);
                    _16574 = float3(0.0);
                    float3 _17258;
                    float3 _17259;
                    for (int _16562 = 0; _16562 < _1330._m0[_4655]; _16577 = _17259, _16574 = _17258, _16562++)
                    {
                        int _4398 = _1330._m0[_4649] + _16562;
                        do
                        {
                            float3 _4692 = _2935._m1[_1347._m0[_4398]]._m0.xyz - _3446._m0;
                            float _4701 = fast::clamp(1.0 - (length(_4692) / _2935._m1[_1347._m0[_4398]]._m0.w), 0.0, 1.0);
                            if (_4701 <= 0.0)
                            {
                                _17259 = _16577;
                                _17258 = _16574;
                                break;
                            }
                            float3 _4715 = fast::normalize(_328._m2 * float4(_4692, 0.0)).xyz;
                            float _4730 = dot(_4715, _16559);
                            float _17106;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _17106 = abs(_4730);
                            }
                            else
                            {
                                _17106 = fast::max(0.0, _4730);
                            }
                            if ((_4701 * _17106) <= 0.0)
                            {
                                _17259 = _16577;
                                _17258 = _16574;
                                break;
                            }
                            float3 _4802 = (_2935._m1[_1347._m0[_4398]]._m1.xyz * _2935._m1[_1347._m0[_4398]]._m1.w) * _328._m13;
                            float3 _4815 = powr(fast::max(mix(float3(dot(_4802, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4802, float3(_328._m14)) * _4701, float3(0.0)), float3(2.2000000476837158203125));
                            float _17164;
                            do
                            {
                                if (_2935._m1[_1347._m0[_4398]]._m2.x < 0.0)
                                {
                                    _17164 = 1.0;
                                    break;
                                }
                                float2 _4878 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _4885 = _2935._m1[_1347._m0[_4398]]._m2 / _4878;
                                float3 _4895 = _3446._m0 - _2935._m1[_1347._m0[_4398]]._m0.xyz;
                                float _4907 = ((_2935._m1[_1347._m0[_4398]]._m0.w * 3.0) * (length(_4895) / _2935._m1[_1347._m0[_4398]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4929 = (_3446._m0 + ((_3446._m1 * _4907) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_4895)), 0.0)))) - _2935._m1[_1347._m0[_4398]]._m0.xyz;
                                float _4935 = length(_4929) / _2935._m1[_1347._m0[_4398]]._m0.w;
                                float3 _5066 = abs(_4929);
                                float _5068 = _5066.x;
                                float _5070 = _5066.y;
                                bool _5071 = _5068 >= _5070;
                                bool _5079;
                                if (_5071)
                                {
                                    _5079 = _5068 >= _5066.z;
                                }
                                else
                                {
                                    _5079 = _5071;
                                }
                                int _17109;
                                if (_5079)
                                {
                                    _17109 = (_4929.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5105 = _5070 >= _5068;
                                    bool _5113;
                                    if (_5105)
                                    {
                                        _5113 = _5070 >= _5066.z;
                                    }
                                    else
                                    {
                                        _5113 = _5105;
                                    }
                                    int _17111;
                                    if (_5113)
                                    {
                                        _17111 = (_4929.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17111 = (_4929.z > 0.0) ? 4 : 5;
                                    }
                                    _17109 = _17111;
                                }
                                float3 _17114;
                                float3 _17119;
                                if (_17109 == 0)
                                {
                                    _17119 = float3(0.0, -1.0, 0.0);
                                    _17114 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17115;
                                    float3 _17120;
                                    if (_17109 == 1)
                                    {
                                        _17120 = float3(0.0, -1.0, 0.0);
                                        _17115 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17116;
                                        float3 _17121;
                                        if (_17109 == 2)
                                        {
                                            _17121 = float3(0.0, 0.0, 1.0);
                                            _17116 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5177 = _17109 == 3;
                                            float3 _17117;
                                            if (_5177)
                                            {
                                                _17117 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17117 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17109 == 4));
                                            }
                                            _17121 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5177));
                                            _17116 = _17117;
                                        }
                                        _17120 = _17121;
                                        _17115 = _17116;
                                    }
                                    _17119 = _17120;
                                    _17114 = _17115;
                                }
                                float2 _4947 = float2(0.5) / _4878;
                                float2 _4950 = _4885 + _4947;
                                float2 _4956 = (_4885 + float2(0.03125)) - _4947;
                                float _4963 = _4701 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                int _17124;
                                if (_4963 > 0.300000011920928955078125)
                                {
                                    _17124 = 1;
                                }
                                else
                                {
                                    _17124 = (_4963 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4976 = max(1, (_328._m18 / _17124));
                                float _17126;
                                _17126 = 0.0;
                                float _5050;
                                for (int _17125 = 0; _17125 < _4976; _17126 = _5050, _17125++)
                                {
                                    float3 _5022 = _4929 + (((_17114 * ((_4085 * _2551[_17125].x) - (_4083 * _2551[_17125].y))) - (_17119 * ((_4083 * _2551[_17125].x) + (_4085 * _2551[_17125].y)))) * _4907);
                                    float3 _5194 = abs(_5022);
                                    float _5196 = _5194.x;
                                    float _5198 = _5194.y;
                                    bool _5199 = _5196 >= _5198;
                                    bool _5207;
                                    if (_5199)
                                    {
                                        _5207 = _5196 >= _5194.z;
                                    }
                                    else
                                    {
                                        _5207 = _5199;
                                    }
                                    float _17127;
                                    float _17132;
                                    float _17137;
                                    int _17142;
                                    if (_5207)
                                    {
                                        bool _5213 = _5022.x > 0.0;
                                        float _17128;
                                        if (_5213)
                                        {
                                            _17128 = -_5022.z;
                                        }
                                        else
                                        {
                                            _17128 = _5022.z;
                                        }
                                        _17142 = _5213 ? 0 : 1;
                                        _17137 = _5196;
                                        _17132 = -_5022.y;
                                        _17127 = _17128;
                                    }
                                    else
                                    {
                                        bool _5233 = _5198 >= _5196;
                                        bool _5241;
                                        if (_5233)
                                        {
                                            _5241 = _5198 >= _5194.z;
                                        }
                                        else
                                        {
                                            _5241 = _5233;
                                        }
                                        float _17129;
                                        float _17134;
                                        float _17139;
                                        int _17144;
                                        if (_5241)
                                        {
                                            bool _5247 = _5022.y > 0.0;
                                            float _17135;
                                            if (_5247)
                                            {
                                                _17135 = _5022.z;
                                            }
                                            else
                                            {
                                                _17135 = -_5022.z;
                                            }
                                            _17144 = _5247 ? 2 : 3;
                                            _17139 = _5198;
                                            _17134 = _17135;
                                            _17129 = _5022.x;
                                        }
                                        else
                                        {
                                            bool _5265 = _5022.z > 0.0;
                                            float _17131;
                                            if (_5265)
                                            {
                                                _17131 = _5022.x;
                                            }
                                            else
                                            {
                                                _17131 = -_5022.x;
                                            }
                                            _17144 = _5265 ? 4 : 5;
                                            _17139 = _5194.z;
                                            _17134 = -_5022.y;
                                            _17129 = _17131;
                                        }
                                        _17142 = _17144;
                                        _17137 = _17139;
                                        _17132 = _17134;
                                        _17127 = _17129;
                                    }
                                    float2 _5290 = (float2(_17127, _17132) / float2(2.0 * _17137)) + float2(0.5);
                                    _5290.y = 1.0 - _5290.y;
                                    float3 _5046 = float3(fast::clamp(_4885 + (_5290 * float2(0.03125)), _4950, _4956), _4935);
                                    float _17147;
                                    do
                                    {
                                        if (_17142 == 0)
                                        {
                                            _17147 = _2284.sample_compare(_2284Smplr, _5046.xy, _4935);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17142 == 1)
                                            {
                                                _17147 = _2295.sample_compare(_2295Smplr, _5046.xy, _4935);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17142 == 2)
                                                {
                                                    _17147 = _2306.sample_compare(_2306Smplr, _5046.xy, _4935);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17142 == 3)
                                                    {
                                                        _17147 = _2317.sample_compare(_2317Smplr, _5046.xy, _4935);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17142 == 4)
                                                        {
                                                            _17147 = _2328.sample_compare(_2328Smplr, _5046.xy, _4935);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17147 = _2335.sample_compare(_2335Smplr, _5046.xy, _4935);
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
                                    _5050 = _17126 + _17147;
                                }
                                _17164 = _17126 / float(_4976);
                                break;
                            } while(false);
                            if (_17164 <= 0.0)
                            {
                                _17259 = _16577;
                                _17258 = _16574;
                                break;
                            }
                            _17259 = _16577 + ((_4815 * _17106) * _17164);
                            _17258 = _16574 + (((_4815 * _17164) * _15026.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4715 + _3451), _16559)), _16558.w));
                            break;
                        } while(false);
                    }
                    _16576 = _16577;
                    _16573 = _16574;
                }
                else
                {
                    _16576 = float3(0.0);
                    _16573 = float3(0.0);
                }
                float3 _16572;
                float3 _16575;
                _16575 = _16576;
                _16572 = _16573;
                spvUnsafeArray<uint4, 4> _4366;
                float3 _17451;
                float3 _17452;
                for (int _16563 = 0; _16563 < _2965._m0; _16575 = _17452, _16572 = _17451, _16563++)
                {
                    _4366[0] = _2972._m0[0u];
                    _4366[1] = _2972._m0[1u];
                    _4366[2] = _2972._m0[2u];
                    _4366[3] = _2972._m0[3u];
                    if ((_4366[_16563 >> 7][(_16563 >> 5) & 3] & (1u << uint(_16563 & 31))) != 0u)
                    {
                        float3 _17078;
                        float3 _17079;
                        do
                        {
                            float3 _5416 = _2965._m1[_16563]._m0.xyz - _3446._m0;
                            float _5425 = fast::clamp(1.0 - (length(_5416) / _2965._m1[_16563]._m0.w), 0.0, 1.0);
                            if (_5425 <= 0.0)
                            {
                                _17079 = _16575;
                                _17078 = _16572;
                                break;
                            }
                            float3 _5439 = fast::normalize(_328._m2 * float4(_5416, 0.0)).xyz;
                            float _5454 = dot(_5439, _16559);
                            float _16926;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16926 = abs(_5454);
                            }
                            else
                            {
                                _16926 = fast::max(0.0, _5454);
                            }
                            if ((_5425 * _16926) <= 0.0)
                            {
                                _17079 = _16575;
                                _17078 = _16572;
                                break;
                            }
                            float3 _5526 = (_2965._m1[_16563]._m1.xyz * _2965._m1[_16563]._m1.w) * _328._m13;
                            float3 _5539 = powr(fast::max(mix(float3(dot(_5526, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5526, float3(_328._m14)) * _5425, float3(0.0)), float3(2.2000000476837158203125));
                            float _16984;
                            do
                            {
                                if (_2965._m1[_16563]._m2.x < 0.0)
                                {
                                    _16984 = 1.0;
                                    break;
                                }
                                float2 _5602 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _5609 = _2965._m1[_16563]._m2 / _5602;
                                float3 _5619 = _3446._m0 - _2965._m1[_16563]._m0.xyz;
                                float _5631 = ((_2965._m1[_16563]._m0.w * 3.0) * (length(_5619) / _2965._m1[_16563]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5653 = (_3446._m0 + ((_3446._m1 * _5631) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_5619)), 0.0)))) - _2965._m1[_16563]._m0.xyz;
                                float _5659 = length(_5653) / _2965._m1[_16563]._m0.w;
                                float3 _5790 = abs(_5653);
                                float _5792 = _5790.x;
                                float _5794 = _5790.y;
                                bool _5795 = _5792 >= _5794;
                                bool _5803;
                                if (_5795)
                                {
                                    _5803 = _5792 >= _5790.z;
                                }
                                else
                                {
                                    _5803 = _5795;
                                }
                                int _16929;
                                if (_5803)
                                {
                                    _16929 = (_5653.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5829 = _5794 >= _5792;
                                    bool _5837;
                                    if (_5829)
                                    {
                                        _5837 = _5794 >= _5790.z;
                                    }
                                    else
                                    {
                                        _5837 = _5829;
                                    }
                                    int _16931;
                                    if (_5837)
                                    {
                                        _16931 = (_5653.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16931 = (_5653.z > 0.0) ? 4 : 5;
                                    }
                                    _16929 = _16931;
                                }
                                float3 _16934;
                                float3 _16939;
                                if (_16929 == 0)
                                {
                                    _16939 = float3(0.0, -1.0, 0.0);
                                    _16934 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16935;
                                    float3 _16940;
                                    if (_16929 == 1)
                                    {
                                        _16940 = float3(0.0, -1.0, 0.0);
                                        _16935 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16936;
                                        float3 _16941;
                                        if (_16929 == 2)
                                        {
                                            _16941 = float3(0.0, 0.0, 1.0);
                                            _16936 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5901 = _16929 == 3;
                                            float3 _16937;
                                            if (_5901)
                                            {
                                                _16937 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16937 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16929 == 4));
                                            }
                                            _16941 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5901));
                                            _16936 = _16937;
                                        }
                                        _16940 = _16941;
                                        _16935 = _16936;
                                    }
                                    _16939 = _16940;
                                    _16934 = _16935;
                                }
                                float2 _5671 = float2(0.5) / _5602;
                                float2 _5674 = _5609 + _5671;
                                float2 _5680 = (_5609 + float2(0.03125)) - _5671;
                                float _5687 = _5425 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                int _16944;
                                if (_5687 > 0.300000011920928955078125)
                                {
                                    _16944 = 1;
                                }
                                else
                                {
                                    _16944 = (_5687 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5700 = max(1, (_328._m18 / _16944));
                                float _16946;
                                _16946 = 0.0;
                                float _5774;
                                for (int _16945 = 0; _16945 < _5700; _16946 = _5774, _16945++)
                                {
                                    float3 _5746 = _5653 + (((_16934 * ((_4085 * _2551[_16945].x) - (_4083 * _2551[_16945].y))) - (_16939 * ((_4083 * _2551[_16945].x) + (_4085 * _2551[_16945].y)))) * _5631);
                                    float3 _5918 = abs(_5746);
                                    float _5920 = _5918.x;
                                    float _5922 = _5918.y;
                                    bool _5923 = _5920 >= _5922;
                                    bool _5931;
                                    if (_5923)
                                    {
                                        _5931 = _5920 >= _5918.z;
                                    }
                                    else
                                    {
                                        _5931 = _5923;
                                    }
                                    float _16947;
                                    float _16952;
                                    float _16957;
                                    int _16962;
                                    if (_5931)
                                    {
                                        bool _5937 = _5746.x > 0.0;
                                        float _16948;
                                        if (_5937)
                                        {
                                            _16948 = -_5746.z;
                                        }
                                        else
                                        {
                                            _16948 = _5746.z;
                                        }
                                        _16962 = _5937 ? 0 : 1;
                                        _16957 = _5920;
                                        _16952 = -_5746.y;
                                        _16947 = _16948;
                                    }
                                    else
                                    {
                                        bool _5957 = _5922 >= _5920;
                                        bool _5965;
                                        if (_5957)
                                        {
                                            _5965 = _5922 >= _5918.z;
                                        }
                                        else
                                        {
                                            _5965 = _5957;
                                        }
                                        float _16949;
                                        float _16954;
                                        float _16959;
                                        int _16964;
                                        if (_5965)
                                        {
                                            bool _5971 = _5746.y > 0.0;
                                            float _16955;
                                            if (_5971)
                                            {
                                                _16955 = _5746.z;
                                            }
                                            else
                                            {
                                                _16955 = -_5746.z;
                                            }
                                            _16964 = _5971 ? 2 : 3;
                                            _16959 = _5922;
                                            _16954 = _16955;
                                            _16949 = _5746.x;
                                        }
                                        else
                                        {
                                            bool _5989 = _5746.z > 0.0;
                                            float _16951;
                                            if (_5989)
                                            {
                                                _16951 = _5746.x;
                                            }
                                            else
                                            {
                                                _16951 = -_5746.x;
                                            }
                                            _16964 = _5989 ? 4 : 5;
                                            _16959 = _5918.z;
                                            _16954 = -_5746.y;
                                            _16949 = _16951;
                                        }
                                        _16962 = _16964;
                                        _16957 = _16959;
                                        _16952 = _16954;
                                        _16947 = _16949;
                                    }
                                    float2 _6014 = (float2(_16947, _16952) / float2(2.0 * _16957)) + float2(0.5);
                                    _6014.y = 1.0 - _6014.y;
                                    float3 _5770 = float3(fast::clamp(_5609 + (_6014 * float2(0.03125)), _5674, _5680), _5659);
                                    float _16967;
                                    do
                                    {
                                        if (_16962 == 0)
                                        {
                                            _16967 = _2284.sample_compare(_2284Smplr, _5770.xy, _5659);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16962 == 1)
                                            {
                                                _16967 = _2295.sample_compare(_2295Smplr, _5770.xy, _5659);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16962 == 2)
                                                {
                                                    _16967 = _2306.sample_compare(_2306Smplr, _5770.xy, _5659);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16962 == 3)
                                                    {
                                                        _16967 = _2317.sample_compare(_2317Smplr, _5770.xy, _5659);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16962 == 4)
                                                        {
                                                            _16967 = _2328.sample_compare(_2328Smplr, _5770.xy, _5659);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16967 = _2335.sample_compare(_2335Smplr, _5770.xy, _5659);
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
                                    _5774 = _16946 + _16967;
                                }
                                _16984 = _16946 / float(_5700);
                                break;
                            } while(false);
                            if (_16984 <= 0.0)
                            {
                                _17079 = _16575;
                                _17078 = _16572;
                                break;
                            }
                            _17079 = _16575 + ((_5539 * _16926) * _16984);
                            _17078 = _16572 + (((_5539 * _16984) * _15026.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5439 + _3451), _16559)), _16558.w));
                            break;
                        } while(false);
                        _17452 = _17079;
                        _17451 = _17078;
                    }
                    else
                    {
                        _17452 = _16575;
                        _17451 = _16572;
                    }
                }
                float3 _16626;
                do
                {
                    float4 _6190 = _1404.sample(_1404Smplr, _3446._m7);
                    float3 _6198 = ((_6190.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6116 = length(_6198);
                    if (_6116 == 0.0)
                    {
                        _16626 = _16575;
                        break;
                    }
                    float _6142 = _6116 * ((dot(_3446._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6198)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6142 == 0.0)
                    {
                        _16626 = _16575;
                        break;
                    }
                    float3 _6158 = (_3446._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6213 = floor(_6158);
                    float3 _6216 = _6158 - _6213;
                    float3 _6224 = (_6216 * _6216) * (float3(3.0) - (_6216 * 2.0));
                    float3 _6298 = fract(_6213 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6307 = _6298 + float3(dot(_6298, _6298.yxz + float3(19.1900005340576171875)));
                    float _6309 = _6307.x;
                    float _6311 = _6307.y;
                    float _6314 = _6307.z;
                    float3 _6341 = fract((_6213 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6350 = _6341 + float3(dot(_6341, _6341.yxz + float3(19.1900005340576171875)));
                    float _6352 = _6350.x;
                    float _6354 = _6350.y;
                    float _6357 = _6350.z;
                    float _6238 = _6224.x;
                    float3 _6384 = fract((_6213 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6393 = _6384 + float3(dot(_6384, _6384.yxz + float3(19.1900005340576171875)));
                    float _6395 = _6393.x;
                    float _6397 = _6393.y;
                    float _6400 = _6393.z;
                    float3 _6427 = fract((_6213 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6436 = _6427 + float3(dot(_6427, _6427.yxz + float3(19.1900005340576171875)));
                    float _6438 = _6436.x;
                    float _6440 = _6436.y;
                    float _6443 = _6436.z;
                    float _6256 = _6224.z;
                    float3 _6470 = fract((_6213 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6479 = _6470 + float3(dot(_6470, _6470.yxz + float3(19.1900005340576171875)));
                    float _6481 = _6479.x;
                    float _6483 = _6479.y;
                    float _6486 = _6479.z;
                    float3 _6513 = fract((_6213 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6522 = _6513 + float3(dot(_6513, _6513.yxz + float3(19.1900005340576171875)));
                    float _6524 = _6522.x;
                    float _6526 = _6522.y;
                    float _6529 = _6522.z;
                    float3 _6556 = fract((_6213 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6565 = _6556 + float3(dot(_6556, _6556.yxz + float3(19.1900005340576171875)));
                    float _6567 = _6565.x;
                    float _6569 = _6565.y;
                    float _6572 = _6565.z;
                    float3 _6599 = fract((_6213 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6608 = _6599 + float3(dot(_6599, _6599.yxz + float3(19.1900005340576171875)));
                    float _6610 = _6608.x;
                    float _6612 = _6608.y;
                    float _6615 = _6608.z;
                    float _6293 = mix(mix(mix(dot(_6216, float3(-1.0) + (fract(float3((_6309 + _6311) * _6314, (_6309 + _6314) * _6311, (_6311 + _6314) * _6309)) * 2.0)), dot(_6216 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6352 + _6354) * _6357, (_6352 + _6357) * _6354, (_6354 + _6357) * _6352)) * 2.0)), _6238), mix(dot(_6216 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6395 + _6397) * _6400, (_6395 + _6400) * _6397, (_6397 + _6400) * _6395)) * 2.0)), dot(_6216 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6438 + _6440) * _6443, (_6438 + _6443) * _6440, (_6440 + _6443) * _6438)) * 2.0)), _6238), _6256), mix(mix(dot(_6216 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6481 + _6483) * _6486, (_6481 + _6486) * _6483, (_6483 + _6486) * _6481)) * 2.0)), dot(_6216 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6524 + _6526) * _6529, (_6524 + _6529) * _6526, (_6526 + _6529) * _6524)) * 2.0)), _6238), mix(dot(_6216 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6567 + _6569) * _6572, (_6567 + _6572) * _6569, (_6569 + _6572) * _6567)) * 2.0)), dot(_6216 - float3(1.0), float3(-1.0) + (fract(float3((_6610 + _6612) * _6615, (_6610 + _6615) * _6612, (_6612 + _6615) * _6610)) * 2.0)), _6238), _6256), _6224.y);
                    _16626 = _16575 + fast::max(float3(0.0), ((_4522 + _16575) * _6142) * fast::clamp(powr(1.019999980926513671875 - abs(_6293), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6660 = (_1002._m7 & 112) != int(0u);
                bool _6664 = (_1002._m7 & 8) != int(0u);
                bool _6667 = _1002._m14 != 0;
                float3 _16628;
                float3 _16629;
                _16629 = _16626;
                _16628 = _16572;
                float3 _17465;
                float3 _17466;
                float _17611;
                float _16841;
                for (int _16627 = 0; _16627 < _328._m27; _16841 = _17611, _16629 = _17466, _16628 = _17465, _16627++)
                {
                    float3 _6687 = fast::normalize(_328._m2 * float4(_328._m29[_16627]._m0.xyz, 0.0)).xyz;
                    float _6691 = dot(_6687, _16559);
                    float _16809;
                    if ((_6660 || _6664) || _6667)
                    {
                        _16809 = abs(_6691);
                    }
                    else
                    {
                        _16809 = fast::max(0.0, _6691);
                    }
                    if (_16809 <= 0.0)
                    {
                        _17611 = _16841;
                        _17466 = _16629;
                        _17465 = _16628;
                        continue;
                    }
                    float _16855;
                    if (_328._m29[_16627]._m5 > 0.0)
                    {
                        float _6806 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16627]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6806 <= 0.0)
                        {
                            _17611 = _16841;
                            _17466 = _16629;
                            _17465 = _16628;
                            continue;
                        }
                        _16855 = _6806;
                    }
                    else
                    {
                        _16855 = 1.0;
                    }
                    float _16836;
                    do
                    {
                        if (_328._m29[_16627]._m3 == 0)
                        {
                            _16836 = 1.0;
                            break;
                        }
                        float2 _6858 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                        bool _16828;
                        float _16837;
                        int _16812 = 0;
                        for (;;)
                        {
                            if (_16812 < _328._m29[_16627]._m3)
                            {
                                int _6941 = _16812 / 4;
                                int _6943 = spvSMod(_16812, 4);
                                float4 _6959 = _328._m29[_16627]._m7[_16812] * float4(_3446._m0 + (_4468 * _328._m29[_16627]._m2[_6941][_6943]), 1.0);
                                float _6962 = _6959.x * 0.5;
                                float _6963 = _6962 + 0.5;
                                float _6966 = _6959.y * 0.5;
                                float _6967 = 0.5 - _6966;
                                float _6969 = _6959.z;
                                float3 _6970 = float3(_6963, _6967, _6969);
                                float _6986 = _6858.x * 2.0;
                                float _6987 = fast::min(fast::min(_6963, _6967), fast::min(0.5 - _6962, _6966 + 0.5)) - _6986;
                                if ((isunordered(_6987, 0.0) || _6987 < 0.0))
                                {
                                    _16812++;
                                    continue;
                                }
                                float _7035 = float(_328._m29[_16627]._m4 + _16812);
                                int _16813;
                                float _16814;
                                _16814 = 0.0;
                                _16813 = -1;
                                float _16835;
                                for (; _16813 <= 1; _16814 = _16835, _16813++)
                                {
                                    _16835 = _16814;
                                    for (int _16833 = -1; _16833 <= 1; )
                                    {
                                        float4 _7062 = float4(_6970.xy + (float2(float(_16813), float(_16833)) * _6858), _7035, _6969);
                                        _16835 += _1854.sample_compare(_1854Smplr, _7062.xy, uint(rint(_7062.z)), _6969);
                                        _16833++;
                                        continue;
                                    }
                                }
                                float _7076 = _16814 * 0.111111111938953399658203125;
                                int _7007 = _16812 + 1;
                                bool _7013 = _328._m29[_16627]._m6 > 0.0;
                                float _16815;
                                if ((_7007 == _328._m29[_16627]._m3) && _7013)
                                {
                                    _16815 = mix(1.0, _7076, fast::clamp(_6987 / _328._m29[_16627]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16815 = _7076;
                                }
                                float _6883 = _6987 * 10.0;
                                bool _6885 = _6883 < 1.0;
                                bool _6892;
                                if (_6885)
                                {
                                    _6892 = _7007 < _328._m29[_16627]._m3;
                                }
                                else
                                {
                                    _6892 = _6885;
                                }
                                float _16825;
                                if (_6892)
                                {
                                    float4 _7101 = _328._m29[_16627]._m7[_7007] * float4(_3446._m0 + (_4468 * _328._m29[_16627]._m2[_7007 / 4][spvSMod(_7007, 4)]), 1.0);
                                    float _7104 = _7101.x * 0.5;
                                    float _7105 = _7104 + 0.5;
                                    float _7108 = _7101.y * 0.5;
                                    float _7109 = 0.5 - _7108;
                                    float _7111 = _7101.z;
                                    float3 _7112 = float3(_7105, _7109, _7111);
                                    float _7129 = fast::min(fast::min(_7105, _7109), fast::min(0.5 - _7104, _7108 + 0.5)) - _6986;
                                    float _16826;
                                    if (_7129 >= 0.0)
                                    {
                                        float _7177 = float(_328._m29[_16627]._m4 + _7007);
                                        int _16820;
                                        float _16821;
                                        _16821 = 0.0;
                                        _16820 = -1;
                                        float _16832;
                                        for (; _16820 <= 1; _16821 = _16832, _16820++)
                                        {
                                            _16832 = _16821;
                                            for (int _16830 = -1; _16830 <= 1; )
                                            {
                                                float4 _7204 = float4(_7112.xy + (float2(float(_16820), float(_16830)) * _6858), _7177, _7111);
                                                _16832 += _1854.sample_compare(_1854Smplr, _7204.xy, uint(rint(_7204.z)), _7111);
                                                _16830++;
                                                continue;
                                            }
                                        }
                                        float _7218 = _16821 * 0.111111111938953399658203125;
                                        float _16822;
                                        if (((_16812 + 2) == _328._m29[_16627]._m3) && _7013)
                                        {
                                            _16822 = mix(1.0, _7218, fast::clamp(_7129 / _328._m29[_16627]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16822 = _7218;
                                        }
                                        _16826 = mix(_16822, _16815, _6883);
                                    }
                                    else
                                    {
                                        float _16827;
                                        if (_7013)
                                        {
                                            _16827 = mix(1.0, _16815, _6883);
                                        }
                                        else
                                        {
                                            _16827 = _16815;
                                        }
                                        _16826 = _16827;
                                    }
                                    _16825 = _16826;
                                }
                                else
                                {
                                    _16825 = _16815;
                                }
                                _16837 = _16825;
                                _16828 = true;
                                break;
                            }
                            else
                            {
                                _16837 = _16841;
                                _16828 = false;
                                break;
                            }
                        }
                        if (_16828)
                        {
                            _16836 = _16837;
                            break;
                        }
                        _16836 = 1.0;
                        break;
                    } while(false);
                    float _6733 = _16855 * _16836;
                    if (_6733 <= 0.0)
                    {
                        _17611 = _16836;
                        _17466 = _16629;
                        _17465 = _16628;
                        continue;
                    }
                    float3 _7238 = (_328._m29[_16627]._m1.xyz * _328._m29[_16627]._m1.w) * _328._m13;
                    float3 _7251 = powr(fast::max(mix(float3(dot(_7238, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7238, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17611 = _16836;
                    _17466 = _16629 + ((_7251 * _16809) * _6733);
                    _17465 = _16628 + (((_7251 * _6733) * _15026.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6687 + _3451), _16559)), _16558.w));
                }
                _16636 = _16628;
                _16631 = _16629;
                _16630 = _4522;
            }
            else
            {
                _16636 = float3(0.0);
                _16631 = float3(0.0);
                _16630 = float3(0.0);
            }
            float3 _16645;
            float3 _16646;
            float3 _16647;
            if (_4071 > 0.0)
            {
                float3 _4109 = float3(_4071);
                bool _7303;
                if (_3466)
                {
                    _7303 = (_1002._m7 & 120) == 0;
                }
                else
                {
                    _7303 = _3466;
                }
                float3 _7306 = fast::normalize(_3446._m1);
                float3 _16633;
                _16633 = float3(0.0);
                float3 _17467;
                for (int _16632 = 0; _16632 < _328._m27; _16633 = _17467, _16632++)
                {
                    float _7319 = dot(_328._m29[_16632]._m0.xyz, _7306);
                    float _16787;
                    if (_7303)
                    {
                        _16787 = fast::max(0.0, _7319);
                    }
                    else
                    {
                        _16787 = abs(_7319);
                    }
                    if (_16787 <= 0.0)
                    {
                        _17467 = _16633;
                        continue;
                    }
                    float _16789;
                    if (_328._m29[_16632]._m5 > 0.0)
                    {
                        _16789 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16632]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16789 = 1.0;
                    }
                    float _16802;
                    if (_16789 > 0.0)
                    {
                        float _16792;
                        do
                        {
                            int _7435 = _328._m29[_16632]._m3 - 1;
                            if (_7435 < 0)
                            {
                                _16792 = 1.0;
                                break;
                            }
                            float4 _7516 = _328._m29[_16632]._m7[_7435] * float4(_3446._m0 + (_7306 * _328._m29[_16632]._m2[_7435 / 4][spvSMod(_7435, 4)]), 1.0);
                            float _7519 = _7516.x * 0.5;
                            float _7520 = _7519 + 0.5;
                            float _7523 = _7516.y * 0.5;
                            float _7524 = 0.5 - _7523;
                            float _7526 = _7516.z;
                            float _7544 = fast::min(fast::min(_7520, _7524), fast::min(0.5 - _7519, _7523 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7544, 0.0) || _7544 < 0.0))
                            {
                                _16792 = 1.0;
                                break;
                            }
                            float4 _7471 = float4(_7520, _7524, float(_328._m29[_16632]._m4 + _7435), _7526);
                            float _7473 = _1854.sample_compare(_1854Smplr, _7471.xy, uint(rint(_7471.z)), _7526);
                            float _16791;
                            if (_328._m29[_16632]._m6 > 0.0)
                            {
                                _16791 = mix(1.0, _7473, fast::clamp(_7544 / _328._m29[_16632]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16791 = _7473;
                            }
                            _16792 = _16791;
                            break;
                        } while(false);
                        _16802 = _16789 * _16792;
                    }
                    else
                    {
                        _16802 = _16789;
                    }
                    float3 _7566 = (_328._m29[_16632]._m1.xyz * _328._m29[_16632]._m1.w) * _328._m13;
                    _17467 = _16633 + ((powr(fast::max(mix(float3(dot(_7566, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7566, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16787) * _16802);
                }
                _16647 = mix(_16630, _3446._m9, _4109);
                _16646 = mix(_16631, _3446._m10 + _16633, _4109);
                _16645 = _16636 * (1.0 - _4071);
            }
            else
            {
                _16647 = _16630;
                _16646 = _16631;
                _16645 = _16636;
            }
            bool _7596;
            float _16695;
            do
            {
                _7596 = _328._m43.x <= 0.0;
                if (_7596)
                {
                    _16695 = 1.0;
                    break;
                }
                float4 _7606 = _328._m42 * float4(_3446._m0, 1.0);
                float _7608 = _7606.w;
                if (_7608 > 0.0)
                {
                    float2 _7625 = float2(((_7606.x / _7608) * 0.5) + 0.5, 0.5 - ((_7606.y / _7608) * 0.5));
                    bool _7628 = all(_7625 >= float2(0.0));
                    bool _7634;
                    if (_7628)
                    {
                        _7634 = all(_7625 <= float2(1.0));
                    }
                    else
                    {
                        _7634 = _7628;
                    }
                    if (_7634)
                    {
                        float4 _7638 = _1487.sample(_1487Smplr, _7625, level(0.0));
                        if (abs(_7638.y - _7608) < ((0.02999999932944774627685546875 * _7608) + 0.0500000007450580596923828125))
                        {
                            _16695 = _7638.x;
                            break;
                        }
                    }
                }
                float _16694;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16694 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16694 = gl_FragCoord.z;
                }
                float _7684 = (_328._m9.x * _328._m9.y) / ((_16694 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7693 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7693.y - _7684) < ((0.02999999932944774627685546875 * _7684) + 0.0500000007450580596923828125))
                {
                    _16695 = _7693.x;
                    break;
                }
                _16695 = 1.0;
                break;
            } while(false);
            float4 _3601 = out.m_3440;
            float3 _7730 = powr(fast::max((powr(fast::max(_3601.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16647 * (1.0 - (in.m_3382 * _328._m16))) * _16695) + _16646)) + _16645, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3440.x = _7730.x;
            out.m_3440.y = _7730.y;
            out.m_3440.z = _7730.z;
            float4 _3614 = out.m_3440;
            float _7738 = _328._m6.w * _328._m34;
            float3 _7812 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7813 = -_7812;
            float _7765 = _7813.z;
            float _7769 = fast::min(_7765, _3446._m0.z);
            float _7773 = fast::max(_7765, _3446._m0.z);
            float _7776 = _7773 - _7769;
            float _16776;
            if (_7776 > 1.0)
            {
                _16776 = ((fast::min(_7773, _328._m35) - fast::min(_7769, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7769, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7773, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7776;
            }
            else
            {
                _16776 = exp((-fast::max((0.5 * (_7769 + _7773)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3627 = mix(_3614.xyz, _328._m6.xyz, float3(_7738 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3456 * mix(_16776, 1.0, _328._m36))));
            out.m_3440.x = _3627.x;
            out.m_3440.y = _3627.y;
            out.m_3440.z = _3627.z;
            if (_328._m43.z > 0.0)
            {
                float _16778;
                do
                {
                    if (_7596)
                    {
                        _16778 = 1.0;
                        break;
                    }
                    float4 _7908 = _328._m42 * float4(_3446._m0, 1.0);
                    float _7910 = _7908.w;
                    if (_7910 > 0.0)
                    {
                        float2 _7927 = float2(((_7908.x / _7910) * 0.5) + 0.5, 0.5 - ((_7908.y / _7910) * 0.5));
                        bool _7930 = all(_7927 >= float2(0.0));
                        bool _7936;
                        if (_7930)
                        {
                            _7936 = all(_7927 <= float2(1.0));
                        }
                        else
                        {
                            _7936 = _7930;
                        }
                        if (_7936)
                        {
                            float4 _7940 = _1487.sample(_1487Smplr, _7927, level(0.0));
                            if (abs(_7940.y - _7910) < ((0.02999999932944774627685546875 * _7910) + 0.0500000007450580596923828125))
                            {
                                _16778 = _7940.x;
                                break;
                            }
                        }
                    }
                    float _16777;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16777 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16777 = gl_FragCoord.z;
                    }
                    float _7986 = (_328._m9.x * _328._m9.y) / ((_16777 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _7995 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_7995.y - _7986) < ((0.02999999932944774627685546875 * _7986) + 0.0500000007450580596923828125))
                    {
                        _16778 = _7995.x;
                        break;
                    }
                    _16778 = 1.0;
                    break;
                } while(false);
                out.m_3440.x = _16778;
                out.m_3440.y = _16778;
                out.m_3440.z = _16778;
            }
            float _16783;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16783 = 0.0;
                    break;
                }
                float _16779;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16779 = 0.0;
                        break;
                    }
                    _16779 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7813, _3446._m0));
                    break;
                } while(false);
                float _16782;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16782 = 0.0;
                        break;
                    }
                    float _16781;
                    _16781 = 0.0;
                    for (int _16780 = 0; _16780 < 16; )
                    {
                        float2 _8110 = mix(_7813.xy, _3446._m0.xy, float2((float(_16780) + 0.5) * 0.0625));
                        float2 _8121 = fast::min(_8110 - _328._m8.xy, _328._m8.zw - _8110);
                        _16781 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8121.x, _8121.y)));
                        _16780++;
                        continue;
                    }
                    _16782 = 1.0 - exp(-(((_16781 * 0.375) * distance(_7813.xy, _3446._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16783 = _328._m6.w * fast::max(_16779, _16782);
                break;
            } while(false);
            if (_16783 > 0.0)
            {
                float4 _3659 = out.m_3440;
                float3 _8161 = fast::normalize(_3446._m0 + _7812);
                float4 _8195 = _901.sample(_901Smplr, float3(-_8161.x, _8161.yz));
                float _8218 = fast::max(dot(_8161, _328._m31.xyz), 0.0);
                float _8222 = 1.0 - abs(_8161.z);
                float _16785;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16785 = 0.0;
                        break;
                    }
                    float3 _8277 = fast::normalize(_8161);
                    float _8279 = _8277.z;
                    float _16784;
                    if (_8279 > 0.0)
                    {
                        _16784 = fast::clamp((fast::max(_328._m35 - _7765, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7765, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8279 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16784 = 1.0;
                    }
                    _16785 = (_7738 * (1.0 - smoothstep(0.0, _328._m7.z, _8279))) * mix(_16784, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3667 = mix(_3659.xyz, mix((_8195.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8218 * _8218) * _8218) * _8218) * _8222) * _8222) + (0.5 * powr(_8218, 64.0)))), _328._m6.xyz, float3(fast::max(_16785, _328._m6.w * _328._m30.w))), float3(_16783));
                out.m_3440.x = _3667.x;
                out.m_3440.y = _3667.y;
                out.m_3440.z = _3667.z;
            }
        }
        else
        {
            float4 _15609;
            if ((_1002._m14 & 33554432) == 33554432)
            {
                float3 _8409 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8410 = -_8409;
                float3 _8365 = fast::normalize(_3446._m0 + _8409);
                float3 _8370 = faceforward(fast::normalize(_3446._m1), _8365, _3446._m1);
                float _8375 = fast::clamp(1.0 + dot(_8370, _8365), 0.0, 1.0);
                float3 _8378 = reflect(_8365, _8370);
                float4 _8426 = _901.sample(_901Smplr, float3(-_8378.x, _8378.yz));
                float _8449 = fast::max(dot(_8378, _328._m31.xyz), 0.0);
                float _8453 = 1.0 - abs(_8378.z);
                float _15608;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15608 = 0.0;
                        break;
                    }
                    float3 _8508 = fast::normalize(_8378);
                    float _8510 = _8508.z;
                    float _15607;
                    if (_8510 > 0.0)
                    {
                        float _8514 = _8410.z;
                        _15607 = fast::clamp((fast::max(_328._m35 - _8514, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8514, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8510 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15607 = 1.0;
                    }
                    _15608 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8510))) * mix(_15607, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8437 = mix((_8426.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8449 * _8449) * _8449) * _8449) * _8453) * _8453) + (0.5 * powr(_8449, 64.0)))), _328._m6.xyz, float3(fast::max(_15608, _328._m6.w * _328._m30.w)));
                _15609 = float4(_8437, mix(0.07999999821186065673828125, 1.0, (((_8375 * _8375) * _8375) * _8375) * _8375)) * _3446._m8;
            }
            else
            {
                float4 _15606;
                do
                {
                    if ((_1002._m14 & 2048) == 2048)
                    {
                        _15606 = mix(_1117.sample(_1117Smplr, _3446._m6), _1121.sample(_1121Smplr, _3446._m6), float4(_1002._m21));
                        break;
                    }
                    _15606 = _1117.sample(_1117Smplr, _3446._m6);
                    break;
                } while(false);
                _15609 = _15606 * _3446._m8;
            }
            float4 _15612;
            if (_328._m26 == 2)
            {
                float3 _15610;
                do
                {
                    int3 _8672 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8699 = (((((_8672.z * int(_328._m5._m3.y)) + _8672.y) * int(_328._m5._m3.x)) + _8672.x) * 2) + 1;
                    if (_1330._m0[_8699] < 3)
                    {
                        _15610 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_8699] < 6)
                        {
                            _15610 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_8699] < 9)
                            {
                                _15610 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15610 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8621 = _15610 * (0.5 + dot(_15609.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15301 = _15609;
                _15301.x = _8621.x;
                _15301.y = _8621.y;
                _15301.z = _8621.z;
                _15612 = _15301;
            }
            else
            {
                _15612 = _15609;
            }
            out.m_3440 = _15612;
            if ((_1002._m14 & 65536) == 65536)
            {
                float _8744 = fast::clamp((_3456 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15812;
                float3 _15813;
                float3 _15818;
                if (_8744 < 1.0)
                {
                    float4 _15740;
                    float3 _15741;
                    if ((_1002._m14 & 131072) == 131072)
                    {
                        _15741 = fast::normalize(_3446._m3);
                        _15740 = float4(_15612.xyz, powr(1.0 + _1002._m11, 4.0));
                    }
                    else
                    {
                        float3 _8876 = float3(_3446._m6, 1.0);
                        float3 _8887 = float3(_1002._m9, _1002._m9, 1.0);
                        float3 _8911 = float3(_3446._m6, 2.0);
                        float4 _8912 = _978.sample(_978Smplr, _8911.xy, uint(rint(_8911.z)));
                        float2 _8944;
                        _8944.x = _978.calculate_clamped_lod(_978Smplr, _3446._m6);
                        _8944.y = _978.calculate_unclamped_lod(_978Smplr, _3446._m6);
                        float _8966 = powr(1.0 + (_1002._m11 * _8912.w), 4.0);
                        _15741 = fast::normalize(float3x3(_3446._m4, _3446._m5, _3446._m3) * (((_978.sample(_978Smplr, _8876.xy, uint(rint(_8876.z))).xyz * 2.0) - float3(1.0)) * _8887));
                        _15740 = float4(_8912.xyz * _1002._m10, _8966 * fast::min(1.0 / (1.0 + (_8966 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8876.xy, uint(rint(_8876.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8887), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8966 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8876.xy, uint(rint(_8876.z)), level(fast::max(1.0, _8944.x))).xyz * 2.0) - float3(1.0)) * _8887), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9018 = powr(fast::max(_15740.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15316;
                    _15316.x = _9018.x;
                    _15316.y = _9018.y;
                    _15316.z = _9018.z;
                    float _9026 = fract(sin(dot(_3446._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8756 = sin(_9026);
                    float _8758 = cos(_9026);
                    float3 _9141 = fast::normalize(_3446._m1);
                    float _9162 = 0.5 * _9141.z;
                    float4 _9200 = _1419.sample(_1419Smplr, _3446._m7);
                    float4 _9207 = _1419.sample(_1419Smplr, _3446._m7);
                    float _9172 = fast::max(0.25, _9200.y) * (1.0 - (_9207.x * _328._m16));
                    float3 _15743;
                    _15743 = float3(0.0);
                    for (int _15742 = 0; _15742 < _328._m27; )
                    {
                        float3 _9260 = (_328._m29[_15742]._m1.xyz * _328._m29[_15742]._m1.w) * _328._m13;
                        _15743 += (powr(fast::max(mix(float3(dot(_9260, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9260, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15742]._m0.z, 0.0));
                        _15742++;
                        continue;
                    }
                    float3 _9195 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9141, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9172, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9162)) + (((_15743 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9172), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9162));
                    float3 _15755;
                    float3 _15758;
                    if (_328._m23 == 0)
                    {
                        int3 _9301 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9322 = ((((_9301.z * int(_328._m5._m3.y)) + _9301.y) * int(_328._m5._m3.x)) + _9301.x) * 2;
                        int _9328 = _9322 + 1;
                        float3 _15756;
                        float3 _15759;
                        _15759 = float3(0.0);
                        _15756 = float3(0.0);
                        float3 _16459;
                        float3 _16460;
                        for (int _15744 = 0; _15744 < _1330._m0[_9328]; _15759 = _16460, _15756 = _16459, _15744++)
                        {
                            int _9071 = _1330._m0[_9322] + _15744;
                            do
                            {
                                float3 _9365 = _2935._m1[_1347._m0[_9071]]._m0.xyz - _3446._m0;
                                float _9374 = fast::clamp(1.0 - (length(_9365) / _2935._m1[_1347._m0[_9071]]._m0.w), 0.0, 1.0);
                                if (_9374 <= 0.0)
                                {
                                    _16460 = _15759;
                                    _16459 = _15756;
                                    break;
                                }
                                float3 _9388 = fast::normalize(_328._m2 * float4(_9365, 0.0)).xyz;
                                float _9403 = dot(_9388, _15741);
                                float _16307;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16307 = abs(_9403);
                                }
                                else
                                {
                                    _16307 = fast::max(0.0, _9403);
                                }
                                if ((_9374 * _16307) <= 0.0)
                                {
                                    _16460 = _15759;
                                    _16459 = _15756;
                                    break;
                                }
                                float3 _9475 = (_2935._m1[_1347._m0[_9071]]._m1.xyz * _2935._m1[_1347._m0[_9071]]._m1.w) * _328._m13;
                                float3 _9488 = powr(fast::max(mix(float3(dot(_9475, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9475, float3(_328._m14)) * _9374, float3(0.0)), float3(2.2000000476837158203125));
                                float _16365;
                                do
                                {
                                    if (_2935._m1[_1347._m0[_9071]]._m2.x < 0.0)
                                    {
                                        _16365 = 1.0;
                                        break;
                                    }
                                    float2 _9551 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _9558 = _2935._m1[_1347._m0[_9071]]._m2 / _9551;
                                    float3 _9568 = _3446._m0 - _2935._m1[_1347._m0[_9071]]._m0.xyz;
                                    float _9580 = ((_2935._m1[_1347._m0[_9071]]._m0.w * 3.0) * (length(_9568) / _2935._m1[_1347._m0[_9071]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9602 = (_3446._m0 + ((_3446._m1 * _9580) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_9568)), 0.0)))) - _2935._m1[_1347._m0[_9071]]._m0.xyz;
                                    float _9608 = length(_9602) / _2935._m1[_1347._m0[_9071]]._m0.w;
                                    float3 _9739 = abs(_9602);
                                    float _9741 = _9739.x;
                                    float _9743 = _9739.y;
                                    bool _9744 = _9741 >= _9743;
                                    bool _9752;
                                    if (_9744)
                                    {
                                        _9752 = _9741 >= _9739.z;
                                    }
                                    else
                                    {
                                        _9752 = _9744;
                                    }
                                    int _16310;
                                    if (_9752)
                                    {
                                        _16310 = (_9602.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9778 = _9743 >= _9741;
                                        bool _9786;
                                        if (_9778)
                                        {
                                            _9786 = _9743 >= _9739.z;
                                        }
                                        else
                                        {
                                            _9786 = _9778;
                                        }
                                        int _16312;
                                        if (_9786)
                                        {
                                            _16312 = (_9602.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16312 = (_9602.z > 0.0) ? 4 : 5;
                                        }
                                        _16310 = _16312;
                                    }
                                    float3 _16315;
                                    float3 _16320;
                                    if (_16310 == 0)
                                    {
                                        _16320 = float3(0.0, -1.0, 0.0);
                                        _16315 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16316;
                                        float3 _16321;
                                        if (_16310 == 1)
                                        {
                                            _16321 = float3(0.0, -1.0, 0.0);
                                            _16316 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16317;
                                            float3 _16322;
                                            if (_16310 == 2)
                                            {
                                                _16322 = float3(0.0, 0.0, 1.0);
                                                _16317 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9850 = _16310 == 3;
                                                float3 _16318;
                                                if (_9850)
                                                {
                                                    _16318 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16318 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16310 == 4));
                                                }
                                                _16322 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9850));
                                                _16317 = _16318;
                                            }
                                            _16321 = _16322;
                                            _16316 = _16317;
                                        }
                                        _16320 = _16321;
                                        _16315 = _16316;
                                    }
                                    float2 _9620 = float2(0.5) / _9551;
                                    float2 _9623 = _9558 + _9620;
                                    float2 _9629 = (_9558 + float2(0.03125)) - _9620;
                                    float _9636 = _9374 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                    int _16325;
                                    if (_9636 > 0.300000011920928955078125)
                                    {
                                        _16325 = 1;
                                    }
                                    else
                                    {
                                        _16325 = (_9636 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9649 = max(1, (_328._m18 / _16325));
                                    float _16327;
                                    _16327 = 0.0;
                                    float _9723;
                                    for (int _16326 = 0; _16326 < _9649; _16327 = _9723, _16326++)
                                    {
                                        float3 _9695 = _9602 + (((_16315 * ((_8758 * _2551[_16326].x) - (_8756 * _2551[_16326].y))) - (_16320 * ((_8756 * _2551[_16326].x) + (_8758 * _2551[_16326].y)))) * _9580);
                                        float3 _9867 = abs(_9695);
                                        float _9869 = _9867.x;
                                        float _9871 = _9867.y;
                                        bool _9872 = _9869 >= _9871;
                                        bool _9880;
                                        if (_9872)
                                        {
                                            _9880 = _9869 >= _9867.z;
                                        }
                                        else
                                        {
                                            _9880 = _9872;
                                        }
                                        float _16328;
                                        float _16333;
                                        float _16338;
                                        int _16343;
                                        if (_9880)
                                        {
                                            bool _9886 = _9695.x > 0.0;
                                            float _16329;
                                            if (_9886)
                                            {
                                                _16329 = -_9695.z;
                                            }
                                            else
                                            {
                                                _16329 = _9695.z;
                                            }
                                            _16343 = _9886 ? 0 : 1;
                                            _16338 = _9869;
                                            _16333 = -_9695.y;
                                            _16328 = _16329;
                                        }
                                        else
                                        {
                                            bool _9906 = _9871 >= _9869;
                                            bool _9914;
                                            if (_9906)
                                            {
                                                _9914 = _9871 >= _9867.z;
                                            }
                                            else
                                            {
                                                _9914 = _9906;
                                            }
                                            float _16330;
                                            float _16335;
                                            float _16340;
                                            int _16345;
                                            if (_9914)
                                            {
                                                bool _9920 = _9695.y > 0.0;
                                                float _16336;
                                                if (_9920)
                                                {
                                                    _16336 = _9695.z;
                                                }
                                                else
                                                {
                                                    _16336 = -_9695.z;
                                                }
                                                _16345 = _9920 ? 2 : 3;
                                                _16340 = _9871;
                                                _16335 = _16336;
                                                _16330 = _9695.x;
                                            }
                                            else
                                            {
                                                bool _9938 = _9695.z > 0.0;
                                                float _16332;
                                                if (_9938)
                                                {
                                                    _16332 = _9695.x;
                                                }
                                                else
                                                {
                                                    _16332 = -_9695.x;
                                                }
                                                _16345 = _9938 ? 4 : 5;
                                                _16340 = _9867.z;
                                                _16335 = -_9695.y;
                                                _16330 = _16332;
                                            }
                                            _16343 = _16345;
                                            _16338 = _16340;
                                            _16333 = _16335;
                                            _16328 = _16330;
                                        }
                                        float2 _9963 = (float2(_16328, _16333) / float2(2.0 * _16338)) + float2(0.5);
                                        _9963.y = 1.0 - _9963.y;
                                        float3 _9719 = float3(fast::clamp(_9558 + (_9963 * float2(0.03125)), _9623, _9629), _9608);
                                        float _16348;
                                        do
                                        {
                                            if (_16343 == 0)
                                            {
                                                _16348 = _2284.sample_compare(_2284Smplr, _9719.xy, _9608);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16343 == 1)
                                                {
                                                    _16348 = _2295.sample_compare(_2295Smplr, _9719.xy, _9608);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16343 == 2)
                                                    {
                                                        _16348 = _2306.sample_compare(_2306Smplr, _9719.xy, _9608);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16343 == 3)
                                                        {
                                                            _16348 = _2317.sample_compare(_2317Smplr, _9719.xy, _9608);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16343 == 4)
                                                            {
                                                                _16348 = _2328.sample_compare(_2328Smplr, _9719.xy, _9608);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16348 = _2335.sample_compare(_2335Smplr, _9719.xy, _9608);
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
                                        _9723 = _16327 + _16348;
                                    }
                                    _16365 = _16327 / float(_9649);
                                    break;
                                } while(false);
                                if (_16365 <= 0.0)
                                {
                                    _16460 = _15759;
                                    _16459 = _15756;
                                    break;
                                }
                                _16460 = _15759 + ((_9488 * _16307) * _16365);
                                _16459 = _15756 + (((_9488 * _16365) * _15316.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9388 + _3451), _15741)), _15740.w));
                                break;
                            } while(false);
                        }
                        _15758 = _15759;
                        _15755 = _15756;
                    }
                    else
                    {
                        _15758 = float3(0.0);
                        _15755 = float3(0.0);
                    }
                    float3 _15754;
                    float3 _15757;
                    _15757 = _15758;
                    _15754 = _15755;
                    spvUnsafeArray<uint4, 4> _9039;
                    float3 _17287;
                    float3 _17288;
                    for (int _15745 = 0; _15745 < _2965._m0; _15757 = _17288, _15754 = _17287, _15745++)
                    {
                        _9039[0] = _2972._m0[0u];
                        _9039[1] = _2972._m0[1u];
                        _9039[2] = _2972._m0[2u];
                        _9039[3] = _2972._m0[3u];
                        if ((_9039[_15745 >> 7][(_15745 >> 5) & 3] & (1u << uint(_15745 & 31))) != 0u)
                        {
                            float3 _16279;
                            float3 _16280;
                            do
                            {
                                float3 _10089 = _2965._m1[_15745]._m0.xyz - _3446._m0;
                                float _10098 = fast::clamp(1.0 - (length(_10089) / _2965._m1[_15745]._m0.w), 0.0, 1.0);
                                if (_10098 <= 0.0)
                                {
                                    _16280 = _15757;
                                    _16279 = _15754;
                                    break;
                                }
                                float3 _10112 = fast::normalize(_328._m2 * float4(_10089, 0.0)).xyz;
                                float _10127 = dot(_10112, _15741);
                                float _16127;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16127 = abs(_10127);
                                }
                                else
                                {
                                    _16127 = fast::max(0.0, _10127);
                                }
                                if ((_10098 * _16127) <= 0.0)
                                {
                                    _16280 = _15757;
                                    _16279 = _15754;
                                    break;
                                }
                                float3 _10199 = (_2965._m1[_15745]._m1.xyz * _2965._m1[_15745]._m1.w) * _328._m13;
                                float3 _10212 = powr(fast::max(mix(float3(dot(_10199, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10199, float3(_328._m14)) * _10098, float3(0.0)), float3(2.2000000476837158203125));
                                float _16185;
                                do
                                {
                                    if (_2965._m1[_15745]._m2.x < 0.0)
                                    {
                                        _16185 = 1.0;
                                        break;
                                    }
                                    float2 _10275 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _10282 = _2965._m1[_15745]._m2 / _10275;
                                    float3 _10292 = _3446._m0 - _2965._m1[_15745]._m0.xyz;
                                    float _10304 = ((_2965._m1[_15745]._m0.w * 3.0) * (length(_10292) / _2965._m1[_15745]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10326 = (_3446._m0 + ((_3446._m1 * _10304) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_10292)), 0.0)))) - _2965._m1[_15745]._m0.xyz;
                                    float _10332 = length(_10326) / _2965._m1[_15745]._m0.w;
                                    float3 _10463 = abs(_10326);
                                    float _10465 = _10463.x;
                                    float _10467 = _10463.y;
                                    bool _10468 = _10465 >= _10467;
                                    bool _10476;
                                    if (_10468)
                                    {
                                        _10476 = _10465 >= _10463.z;
                                    }
                                    else
                                    {
                                        _10476 = _10468;
                                    }
                                    int _16130;
                                    if (_10476)
                                    {
                                        _16130 = (_10326.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10502 = _10467 >= _10465;
                                        bool _10510;
                                        if (_10502)
                                        {
                                            _10510 = _10467 >= _10463.z;
                                        }
                                        else
                                        {
                                            _10510 = _10502;
                                        }
                                        int _16132;
                                        if (_10510)
                                        {
                                            _16132 = (_10326.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16132 = (_10326.z > 0.0) ? 4 : 5;
                                        }
                                        _16130 = _16132;
                                    }
                                    float3 _16135;
                                    float3 _16140;
                                    if (_16130 == 0)
                                    {
                                        _16140 = float3(0.0, -1.0, 0.0);
                                        _16135 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16136;
                                        float3 _16141;
                                        if (_16130 == 1)
                                        {
                                            _16141 = float3(0.0, -1.0, 0.0);
                                            _16136 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16137;
                                            float3 _16142;
                                            if (_16130 == 2)
                                            {
                                                _16142 = float3(0.0, 0.0, 1.0);
                                                _16137 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10574 = _16130 == 3;
                                                float3 _16138;
                                                if (_10574)
                                                {
                                                    _16138 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16138 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16130 == 4));
                                                }
                                                _16142 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10574));
                                                _16137 = _16138;
                                            }
                                            _16141 = _16142;
                                            _16136 = _16137;
                                        }
                                        _16140 = _16141;
                                        _16135 = _16136;
                                    }
                                    float2 _10344 = float2(0.5) / _10275;
                                    float2 _10347 = _10282 + _10344;
                                    float2 _10353 = (_10282 + float2(0.03125)) - _10344;
                                    float _10360 = _10098 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                    int _16145;
                                    if (_10360 > 0.300000011920928955078125)
                                    {
                                        _16145 = 1;
                                    }
                                    else
                                    {
                                        _16145 = (_10360 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10373 = max(1, (_328._m18 / _16145));
                                    float _16147;
                                    _16147 = 0.0;
                                    float _10447;
                                    for (int _16146 = 0; _16146 < _10373; _16147 = _10447, _16146++)
                                    {
                                        float3 _10419 = _10326 + (((_16135 * ((_8758 * _2551[_16146].x) - (_8756 * _2551[_16146].y))) - (_16140 * ((_8756 * _2551[_16146].x) + (_8758 * _2551[_16146].y)))) * _10304);
                                        float3 _10591 = abs(_10419);
                                        float _10593 = _10591.x;
                                        float _10595 = _10591.y;
                                        bool _10596 = _10593 >= _10595;
                                        bool _10604;
                                        if (_10596)
                                        {
                                            _10604 = _10593 >= _10591.z;
                                        }
                                        else
                                        {
                                            _10604 = _10596;
                                        }
                                        float _16148;
                                        float _16153;
                                        float _16158;
                                        int _16163;
                                        if (_10604)
                                        {
                                            bool _10610 = _10419.x > 0.0;
                                            float _16149;
                                            if (_10610)
                                            {
                                                _16149 = -_10419.z;
                                            }
                                            else
                                            {
                                                _16149 = _10419.z;
                                            }
                                            _16163 = _10610 ? 0 : 1;
                                            _16158 = _10593;
                                            _16153 = -_10419.y;
                                            _16148 = _16149;
                                        }
                                        else
                                        {
                                            bool _10630 = _10595 >= _10593;
                                            bool _10638;
                                            if (_10630)
                                            {
                                                _10638 = _10595 >= _10591.z;
                                            }
                                            else
                                            {
                                                _10638 = _10630;
                                            }
                                            float _16150;
                                            float _16155;
                                            float _16160;
                                            int _16165;
                                            if (_10638)
                                            {
                                                bool _10644 = _10419.y > 0.0;
                                                float _16156;
                                                if (_10644)
                                                {
                                                    _16156 = _10419.z;
                                                }
                                                else
                                                {
                                                    _16156 = -_10419.z;
                                                }
                                                _16165 = _10644 ? 2 : 3;
                                                _16160 = _10595;
                                                _16155 = _16156;
                                                _16150 = _10419.x;
                                            }
                                            else
                                            {
                                                bool _10662 = _10419.z > 0.0;
                                                float _16152;
                                                if (_10662)
                                                {
                                                    _16152 = _10419.x;
                                                }
                                                else
                                                {
                                                    _16152 = -_10419.x;
                                                }
                                                _16165 = _10662 ? 4 : 5;
                                                _16160 = _10591.z;
                                                _16155 = -_10419.y;
                                                _16150 = _16152;
                                            }
                                            _16163 = _16165;
                                            _16158 = _16160;
                                            _16153 = _16155;
                                            _16148 = _16150;
                                        }
                                        float2 _10687 = (float2(_16148, _16153) / float2(2.0 * _16158)) + float2(0.5);
                                        _10687.y = 1.0 - _10687.y;
                                        float3 _10443 = float3(fast::clamp(_10282 + (_10687 * float2(0.03125)), _10347, _10353), _10332);
                                        float _16168;
                                        do
                                        {
                                            if (_16163 == 0)
                                            {
                                                _16168 = _2284.sample_compare(_2284Smplr, _10443.xy, _10332);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16163 == 1)
                                                {
                                                    _16168 = _2295.sample_compare(_2295Smplr, _10443.xy, _10332);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16163 == 2)
                                                    {
                                                        _16168 = _2306.sample_compare(_2306Smplr, _10443.xy, _10332);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16163 == 3)
                                                        {
                                                            _16168 = _2317.sample_compare(_2317Smplr, _10443.xy, _10332);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16163 == 4)
                                                            {
                                                                _16168 = _2328.sample_compare(_2328Smplr, _10443.xy, _10332);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16168 = _2335.sample_compare(_2335Smplr, _10443.xy, _10332);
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
                                        _10447 = _16147 + _16168;
                                    }
                                    _16185 = _16147 / float(_10373);
                                    break;
                                } while(false);
                                if (_16185 <= 0.0)
                                {
                                    _16280 = _15757;
                                    _16279 = _15754;
                                    break;
                                }
                                _16280 = _15757 + ((_10212 * _16127) * _16185);
                                _16279 = _15754 + (((_10212 * _16185) * _15316.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10112 + _3451), _15741)), _15740.w));
                                break;
                            } while(false);
                            _17288 = _16280;
                            _17287 = _16279;
                        }
                        else
                        {
                            _17288 = _15757;
                            _17287 = _15754;
                        }
                    }
                    float3 _15808;
                    do
                    {
                        float4 _10863 = _1404.sample(_1404Smplr, _3446._m7);
                        float3 _10871 = ((_10863.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10789 = length(_10871);
                        if (_10789 == 0.0)
                        {
                            _15808 = _15757;
                            break;
                        }
                        float _10815 = _10789 * ((dot(_3446._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10871)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10815 == 0.0)
                        {
                            _15808 = _15757;
                            break;
                        }
                        float3 _10831 = (_3446._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10886 = floor(_10831);
                        float3 _10889 = _10831 - _10886;
                        float3 _10897 = (_10889 * _10889) * (float3(3.0) - (_10889 * 2.0));
                        float3 _10971 = fract(_10886 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10980 = _10971 + float3(dot(_10971, _10971.yxz + float3(19.1900005340576171875)));
                        float _10982 = _10980.x;
                        float _10984 = _10980.y;
                        float _10987 = _10980.z;
                        float3 _11014 = fract((_10886 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11023 = _11014 + float3(dot(_11014, _11014.yxz + float3(19.1900005340576171875)));
                        float _11025 = _11023.x;
                        float _11027 = _11023.y;
                        float _11030 = _11023.z;
                        float _10911 = _10897.x;
                        float3 _11057 = fract((_10886 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11066 = _11057 + float3(dot(_11057, _11057.yxz + float3(19.1900005340576171875)));
                        float _11068 = _11066.x;
                        float _11070 = _11066.y;
                        float _11073 = _11066.z;
                        float3 _11100 = fract((_10886 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11109 = _11100 + float3(dot(_11100, _11100.yxz + float3(19.1900005340576171875)));
                        float _11111 = _11109.x;
                        float _11113 = _11109.y;
                        float _11116 = _11109.z;
                        float _10929 = _10897.z;
                        float3 _11143 = fract((_10886 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11152 = _11143 + float3(dot(_11143, _11143.yxz + float3(19.1900005340576171875)));
                        float _11154 = _11152.x;
                        float _11156 = _11152.y;
                        float _11159 = _11152.z;
                        float3 _11186 = fract((_10886 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11195 = _11186 + float3(dot(_11186, _11186.yxz + float3(19.1900005340576171875)));
                        float _11197 = _11195.x;
                        float _11199 = _11195.y;
                        float _11202 = _11195.z;
                        float3 _11229 = fract((_10886 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11238 = _11229 + float3(dot(_11229, _11229.yxz + float3(19.1900005340576171875)));
                        float _11240 = _11238.x;
                        float _11242 = _11238.y;
                        float _11245 = _11238.z;
                        float3 _11272 = fract((_10886 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11281 = _11272 + float3(dot(_11272, _11272.yxz + float3(19.1900005340576171875)));
                        float _11283 = _11281.x;
                        float _11285 = _11281.y;
                        float _11288 = _11281.z;
                        float _10966 = mix(mix(mix(dot(_10889, float3(-1.0) + (fract(float3((_10982 + _10984) * _10987, (_10982 + _10987) * _10984, (_10984 + _10987) * _10982)) * 2.0)), dot(_10889 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11025 + _11027) * _11030, (_11025 + _11030) * _11027, (_11027 + _11030) * _11025)) * 2.0)), _10911), mix(dot(_10889 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11068 + _11070) * _11073, (_11068 + _11073) * _11070, (_11070 + _11073) * _11068)) * 2.0)), dot(_10889 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11111 + _11113) * _11116, (_11111 + _11116) * _11113, (_11113 + _11116) * _11111)) * 2.0)), _10911), _10929), mix(mix(dot(_10889 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11154 + _11156) * _11159, (_11154 + _11159) * _11156, (_11156 + _11159) * _11154)) * 2.0)), dot(_10889 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11197 + _11199) * _11202, (_11197 + _11202) * _11199, (_11199 + _11202) * _11197)) * 2.0)), _10911), mix(dot(_10889 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11240 + _11242) * _11245, (_11240 + _11245) * _11242, (_11242 + _11245) * _11240)) * 2.0)), dot(_10889 - float3(1.0), float3(-1.0) + (fract(float3((_11283 + _11285) * _11288, (_11283 + _11288) * _11285, (_11285 + _11288) * _11283)) * 2.0)), _10911), _10929), _10897.y);
                        _15808 = _15757 + fast::max(float3(0.0), ((_9195 + _15757) * _10815) * fast::clamp(powr(1.019999980926513671875 - abs(_10966), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11333 = (_1002._m7 & 112) != int(0u);
                    bool _11337 = (_1002._m7 & 8) != int(0u);
                    bool _11340 = _1002._m14 != 0;
                    float3 _15810;
                    float3 _15811;
                    _15811 = _15808;
                    _15810 = _15754;
                    float3 _17301;
                    float3 _17302;
                    float _17447;
                    float _16040;
                    for (int _15809 = 0; _15809 < _328._m27; _16040 = _17447, _15811 = _17302, _15810 = _17301, _15809++)
                    {
                        float3 _11360 = fast::normalize(_328._m2 * float4(_328._m29[_15809]._m0.xyz, 0.0)).xyz;
                        float _11364 = dot(_11360, _15741);
                        float _16008;
                        if ((_11333 || _11337) || _11340)
                        {
                            _16008 = abs(_11364);
                        }
                        else
                        {
                            _16008 = fast::max(0.0, _11364);
                        }
                        if (_16008 <= 0.0)
                        {
                            _17447 = _16040;
                            _17302 = _15811;
                            _17301 = _15810;
                            continue;
                        }
                        float _16056;
                        if (_328._m29[_15809]._m5 > 0.0)
                        {
                            float _11479 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15809]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11479 <= 0.0)
                            {
                                _17447 = _16040;
                                _17302 = _15811;
                                _17301 = _15810;
                                continue;
                            }
                            _16056 = _11479;
                        }
                        else
                        {
                            _16056 = 1.0;
                        }
                        float _16035;
                        do
                        {
                            if (_328._m29[_15809]._m3 == 0)
                            {
                                _16035 = 1.0;
                                break;
                            }
                            float2 _11531 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                            bool _16027;
                            float _16036;
                            int _16011 = 0;
                            for (;;)
                            {
                                if (_16011 < _328._m29[_15809]._m3)
                                {
                                    int _11614 = _16011 / 4;
                                    int _11616 = spvSMod(_16011, 4);
                                    float4 _11632 = _328._m29[_15809]._m7[_16011] * float4(_3446._m0 + (_9141 * _328._m29[_15809]._m2[_11614][_11616]), 1.0);
                                    float _11635 = _11632.x * 0.5;
                                    float _11636 = _11635 + 0.5;
                                    float _11639 = _11632.y * 0.5;
                                    float _11640 = 0.5 - _11639;
                                    float _11642 = _11632.z;
                                    float3 _11643 = float3(_11636, _11640, _11642);
                                    float _11659 = _11531.x * 2.0;
                                    float _11660 = fast::min(fast::min(_11636, _11640), fast::min(0.5 - _11635, _11639 + 0.5)) - _11659;
                                    if ((isunordered(_11660, 0.0) || _11660 < 0.0))
                                    {
                                        _16011++;
                                        continue;
                                    }
                                    float _11708 = float(_328._m29[_15809]._m4 + _16011);
                                    int _16012;
                                    float _16013;
                                    _16013 = 0.0;
                                    _16012 = -1;
                                    float _16034;
                                    for (; _16012 <= 1; _16013 = _16034, _16012++)
                                    {
                                        _16034 = _16013;
                                        for (int _16032 = -1; _16032 <= 1; )
                                        {
                                            float4 _11735 = float4(_11643.xy + (float2(float(_16012), float(_16032)) * _11531), _11708, _11642);
                                            _16034 += _1854.sample_compare(_1854Smplr, _11735.xy, uint(rint(_11735.z)), _11642);
                                            _16032++;
                                            continue;
                                        }
                                    }
                                    float _11749 = _16013 * 0.111111111938953399658203125;
                                    int _11680 = _16011 + 1;
                                    bool _11686 = _328._m29[_15809]._m6 > 0.0;
                                    float _16014;
                                    if ((_11680 == _328._m29[_15809]._m3) && _11686)
                                    {
                                        _16014 = mix(1.0, _11749, fast::clamp(_11660 / _328._m29[_15809]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16014 = _11749;
                                    }
                                    float _11556 = _11660 * 10.0;
                                    bool _11558 = _11556 < 1.0;
                                    bool _11565;
                                    if (_11558)
                                    {
                                        _11565 = _11680 < _328._m29[_15809]._m3;
                                    }
                                    else
                                    {
                                        _11565 = _11558;
                                    }
                                    float _16024;
                                    if (_11565)
                                    {
                                        float4 _11774 = _328._m29[_15809]._m7[_11680] * float4(_3446._m0 + (_9141 * _328._m29[_15809]._m2[_11680 / 4][spvSMod(_11680, 4)]), 1.0);
                                        float _11777 = _11774.x * 0.5;
                                        float _11778 = _11777 + 0.5;
                                        float _11781 = _11774.y * 0.5;
                                        float _11782 = 0.5 - _11781;
                                        float _11784 = _11774.z;
                                        float3 _11785 = float3(_11778, _11782, _11784);
                                        float _11802 = fast::min(fast::min(_11778, _11782), fast::min(0.5 - _11777, _11781 + 0.5)) - _11659;
                                        float _16025;
                                        if (_11802 >= 0.0)
                                        {
                                            float _11850 = float(_328._m29[_15809]._m4 + _11680);
                                            int _16019;
                                            float _16020;
                                            _16020 = 0.0;
                                            _16019 = -1;
                                            float _16031;
                                            for (; _16019 <= 1; _16020 = _16031, _16019++)
                                            {
                                                _16031 = _16020;
                                                for (int _16029 = -1; _16029 <= 1; )
                                                {
                                                    float4 _11877 = float4(_11785.xy + (float2(float(_16019), float(_16029)) * _11531), _11850, _11784);
                                                    _16031 += _1854.sample_compare(_1854Smplr, _11877.xy, uint(rint(_11877.z)), _11784);
                                                    _16029++;
                                                    continue;
                                                }
                                            }
                                            float _11891 = _16020 * 0.111111111938953399658203125;
                                            float _16021;
                                            if (((_16011 + 2) == _328._m29[_15809]._m3) && _11686)
                                            {
                                                _16021 = mix(1.0, _11891, fast::clamp(_11802 / _328._m29[_15809]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16021 = _11891;
                                            }
                                            _16025 = mix(_16021, _16014, _11556);
                                        }
                                        else
                                        {
                                            float _16026;
                                            if (_11686)
                                            {
                                                _16026 = mix(1.0, _16014, _11556);
                                            }
                                            else
                                            {
                                                _16026 = _16014;
                                            }
                                            _16025 = _16026;
                                        }
                                        _16024 = _16025;
                                    }
                                    else
                                    {
                                        _16024 = _16014;
                                    }
                                    _16036 = _16024;
                                    _16027 = true;
                                    break;
                                }
                                else
                                {
                                    _16036 = _16040;
                                    _16027 = false;
                                    break;
                                }
                            }
                            if (_16027)
                            {
                                _16035 = _16036;
                                break;
                            }
                            _16035 = 1.0;
                            break;
                        } while(false);
                        float _11406 = _16056 * _16035;
                        if (_11406 <= 0.0)
                        {
                            _17447 = _16035;
                            _17302 = _15811;
                            _17301 = _15810;
                            continue;
                        }
                        float3 _11911 = (_328._m29[_15809]._m1.xyz * _328._m29[_15809]._m1.w) * _328._m13;
                        float3 _11924 = powr(fast::max(mix(float3(dot(_11911, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11911, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17447 = _16035;
                        _17302 = _15811 + ((_11924 * _16008) * _11406);
                        _17301 = _15810 + (((_11924 * _11406) * _15316.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11360 + _3451), _15741)), _15740.w));
                    }
                    _15818 = _15810;
                    _15813 = _15811;
                    _15812 = _9195;
                }
                else
                {
                    _15818 = float3(0.0);
                    _15813 = float3(0.0);
                    _15812 = float3(0.0);
                }
                float3 _15827;
                float3 _15828;
                float3 _15829;
                if (_8744 > 0.0)
                {
                    float3 _8782 = float3(_8744);
                    bool _11976;
                    if (_3466)
                    {
                        _11976 = (_1002._m7 & 120) == 0;
                    }
                    else
                    {
                        _11976 = _3466;
                    }
                    float3 _11979 = fast::normalize(_3446._m1);
                    float3 _15815;
                    _15815 = float3(0.0);
                    float3 _17303;
                    for (int _15814 = 0; _15814 < _328._m27; _15815 = _17303, _15814++)
                    {
                        float _11992 = dot(_328._m29[_15814]._m0.xyz, _11979);
                        float _15986;
                        if (_11976)
                        {
                            _15986 = fast::max(0.0, _11992);
                        }
                        else
                        {
                            _15986 = abs(_11992);
                        }
                        if (_15986 <= 0.0)
                        {
                            _17303 = _15815;
                            continue;
                        }
                        float _15988;
                        if (_328._m29[_15814]._m5 > 0.0)
                        {
                            _15988 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15814]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15988 = 1.0;
                        }
                        float _16001;
                        if (_15988 > 0.0)
                        {
                            float _15991;
                            do
                            {
                                int _12108 = _328._m29[_15814]._m3 - 1;
                                if (_12108 < 0)
                                {
                                    _15991 = 1.0;
                                    break;
                                }
                                float4 _12189 = _328._m29[_15814]._m7[_12108] * float4(_3446._m0 + (_11979 * _328._m29[_15814]._m2[_12108 / 4][spvSMod(_12108, 4)]), 1.0);
                                float _12192 = _12189.x * 0.5;
                                float _12193 = _12192 + 0.5;
                                float _12196 = _12189.y * 0.5;
                                float _12197 = 0.5 - _12196;
                                float _12199 = _12189.z;
                                float _12217 = fast::min(fast::min(_12193, _12197), fast::min(0.5 - _12192, _12196 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12217, 0.0) || _12217 < 0.0))
                                {
                                    _15991 = 1.0;
                                    break;
                                }
                                float4 _12144 = float4(_12193, _12197, float(_328._m29[_15814]._m4 + _12108), _12199);
                                float _12146 = _1854.sample_compare(_1854Smplr, _12144.xy, uint(rint(_12144.z)), _12199);
                                float _15990;
                                if (_328._m29[_15814]._m6 > 0.0)
                                {
                                    _15990 = mix(1.0, _12146, fast::clamp(_12217 / _328._m29[_15814]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15990 = _12146;
                                }
                                _15991 = _15990;
                                break;
                            } while(false);
                            _16001 = _15988 * _15991;
                        }
                        else
                        {
                            _16001 = _15988;
                        }
                        float3 _12239 = (_328._m29[_15814]._m1.xyz * _328._m29[_15814]._m1.w) * _328._m13;
                        _17303 = _15815 + ((powr(fast::max(mix(float3(dot(_12239, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12239, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15986) * _16001);
                    }
                    _15829 = mix(_15812, _3446._m9, _8782);
                    _15828 = mix(_15813, _3446._m10 + _15815, _8782);
                    _15827 = _15818 * (1.0 - _8744);
                }
                else
                {
                    _15829 = _15812;
                    _15828 = _15813;
                    _15827 = _15818;
                }
                float _15877;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15877 = 1.0;
                        break;
                    }
                    float4 _12279 = _328._m42 * float4(_3446._m0, 1.0);
                    float _12281 = _12279.w;
                    if (_12281 > 0.0)
                    {
                        float2 _12298 = float2(((_12279.x / _12281) * 0.5) + 0.5, 0.5 - ((_12279.y / _12281) * 0.5));
                        bool _12301 = all(_12298 >= float2(0.0));
                        bool _12307;
                        if (_12301)
                        {
                            _12307 = all(_12298 <= float2(1.0));
                        }
                        else
                        {
                            _12307 = _12301;
                        }
                        if (_12307)
                        {
                            float4 _12311 = _1487.sample(_1487Smplr, _12298, level(0.0));
                            if (abs(_12311.y - _12281) < ((0.02999999932944774627685546875 * _12281) + 0.0500000007450580596923828125))
                            {
                                _15877 = _12311.x;
                                break;
                            }
                        }
                    }
                    float _15876;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15876 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15876 = gl_FragCoord.z;
                    }
                    float _12357 = (_328._m9.x * _328._m9.y) / ((_15876 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12366 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12366.y - _12357) < ((0.02999999932944774627685546875 * _12357) + 0.0500000007450580596923828125))
                    {
                        _15877 = _12366.x;
                        break;
                    }
                    _15877 = 1.0;
                    break;
                } while(false);
                float4 _3753 = out.m_3440;
                float3 _12403 = powr(fast::max((powr(fast::max(_3753.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15829 * (1.0 - (in.m_3382 * _328._m16))) * _15877) + _15828, float3(_1002._m19))) + (_15827 * _1002._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3440.x = _12403.x;
                out.m_3440.y = _12403.y;
                out.m_3440.z = _12403.z;
            }
            if ((_1002._m14 & 262144) == 262144)
            {
                float4 _3779 = out.m_3440;
                float3 _3781 = _3779.xyz + (_15612.xyz * _1002._m20);
                out.m_3440.x = _3781.x;
                out.m_3440.y = _3781.y;
                out.m_3440.z = _3781.z;
            }
            float4 _3789 = out.m_3440;
            float4 _15984;
            do
            {
                float _12536 = _328._m6.w * _328._m34;
                float3 _12610 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12611 = -_12610;
                float _12563 = _12611.z;
                float _12567 = fast::min(_12563, _3446._m0.z);
                float _12571 = fast::max(_12563, _3446._m0.z);
                float _12574 = _12571 - _12567;
                float _15961;
                if (_12574 > 1.0)
                {
                    _15961 = ((fast::min(_12571, _328._m35) - fast::min(_12567, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12567, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12571, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12574;
                }
                else
                {
                    _15961 = exp((-fast::max((0.5 * (_12567 + _12571)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12550 = _12536 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3456 * mix(_15961, 1.0, _328._m36));
                float _15966;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15966 = 0.0;
                        break;
                    }
                    float _15962;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15962 = 0.0;
                            break;
                        }
                        _15962 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12611, _3446._m0));
                        break;
                    } while(false);
                    float _15965;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15965 = 0.0;
                            break;
                        }
                        float _15964;
                        _15964 = 0.0;
                        for (int _15963 = 0; _15963 < 16; )
                        {
                            float2 _12778 = mix(_12611.xy, _3446._m0.xy, float2((float(_15963) + 0.5) * 0.0625));
                            float2 _12789 = fast::min(_12778 - _328._m8.xy, _328._m8.zw - _12778);
                            _15964 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12789.x, _12789.y)));
                            _15963++;
                            continue;
                        }
                        _15965 = 1.0 - exp(-(((_15964 * 0.375) * distance(_12611.xy, _3446._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15966 = _328._m6.w * fast::max(_15962, _15965);
                    break;
                } while(false);
                float _15973;
                if ((_1002._m14 & 16777216) == 16777216)
                {
                    _15973 = 1.0 - smoothstep(_1002._m24, _1002._m25, _3456);
                }
                else
                {
                    _15973 = 1.0;
                }
                if ((_1002._m14 & 67108864) == 67108864)
                {
                    float3 _12445 = mix(_3789.xyz, _328._m6.xyz, float3(_12550));
                    float4 _15563;
                    _15563.x = _12445.x;
                    _15563.y = _12445.y;
                    _15563.z = _12445.z;
                    float3 _12829 = fast::normalize(_3446._m0 + _12610);
                    float4 _12863 = _901.sample(_901Smplr, float3(-_12829.x, _12829.yz));
                    float _12886 = fast::max(dot(_12829, _328._m31.xyz), 0.0);
                    float _12890 = 1.0 - abs(_12829.z);
                    float _15979;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15979 = 0.0;
                            break;
                        }
                        float3 _12945 = fast::normalize(_12829);
                        float _12947 = _12945.z;
                        float _15978;
                        if (_12947 > 0.0)
                        {
                            _15978 = fast::clamp((fast::max(_328._m35 - _12563, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12563, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12947 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15978 = 1.0;
                        }
                        _15979 = (_12536 * (1.0 - smoothstep(0.0, _328._m7.z, _12947))) * mix(_15978, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15984 = float4(mix(_15563.xyz, mix((_12863.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12886 * _12886) * _12886) * _12886) * _12890) * _12890) + (0.5 * powr(_12886, 64.0)))), _328._m6.xyz, float3(fast::max(_15979, _328._m6.w * _328._m30.w))), float3(_15966)), _3789.w * _15973);
                    break;
                }
                float4 _15985;
                if (_1002._m26 < 0.0)
                {
                    if (_15973 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12486 = mix(_3789.xyz, _328._m6.xyz, float3(_12550));
                    float4 _15585 = _3789;
                    _15585.x = _12486.x;
                    _15585.y = _12486.y;
                    _15585.z = _12486.z;
                    float3 _13030 = fast::normalize(_3446._m0 + _12610);
                    float4 _13064 = _901.sample(_901Smplr, float3(-_13030.x, _13030.yz));
                    float _13087 = fast::max(dot(_13030, _328._m31.xyz), 0.0);
                    float _13091 = 1.0 - abs(_13030.z);
                    float _15975;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15975 = 0.0;
                            break;
                        }
                        float3 _13146 = fast::normalize(_13030);
                        float _13148 = _13146.z;
                        float _15974;
                        if (_13148 > 0.0)
                        {
                            _15974 = fast::clamp((fast::max(_328._m35 - _12563, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12563, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13148 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15974 = 1.0;
                        }
                        _15975 = (_12536 * (1.0 - smoothstep(0.0, _328._m7.z, _13148))) * mix(_15974, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12499 = mix(_15585.xyz, mix((_13064.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13087 * _13087) * _13087) * _13087) * _13091) * _13091) + (0.5 * powr(_13087, 64.0)))), _328._m6.xyz, float3(fast::max(_15975, _328._m6.w * _328._m30.w))), float3(_15966));
                    float4 _15598 = _15585;
                    _15598.x = _12499.x;
                    _15598.y = _12499.y;
                    _15598.z = _12499.z;
                    _15985 = _15598;
                }
                else
                {
                    _15985 = mix(float4(_1002._m26, _1002._m26, _1002._m26, _1002._m27), _3789, float4(((1.0 - _12550) * (1.0 - _15966)) * _15973));
                }
                _15984 = _15985;
                break;
            } while(false);
            out.m_3440 = _15984;
        }
        if (_328._m26 == 1)
        {
            float3 _16786;
            do
            {
                int3 _13275 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13302 = (((((_13275.z * int(_328._m5._m3.y)) + _13275.y) * int(_328._m5._m3.x)) + _13275.x) * 2) + 1;
                if (_1330._m0[_13302] < 3)
                {
                    _16786 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1330._m0[_13302] < 6)
                    {
                        _16786 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_13302] < 9)
                        {
                            _16786 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16786 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3440.x = _16786.x;
            out.m_3440.y = _16786.y;
            out.m_3440.z = _16786.z;
        }
        break;
    } while(false);
    return out;
}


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

struct _1347
{
    int _m0[1];
};

struct _1364
{
    int _m0[1];
};

struct _2857
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2859
{
    int _m0;
    _2857 _m1[1];
};

struct _2889
{
    int _m0;
    _2857 _m1[1];
};

struct _2896
{
    uint4 _m0[4];
    float _m1;
};

constant float _15873 = {};
constant float3 _15882 = {};
constant float4 _15907 = {};
constant float4 _17777 = {};

constant spvUnsafeArray<float2, 16> _2429 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3487 [[color(0)]];
    float m_3446 [[color(1)]];
};

struct main0_in
{
    float3 m_3493_m0 [[user(locn0)]];
    float3 m_3493_m1 [[user(locn1)]];
    float3 m_3493_m2 [[user(locn2)]];
    float3 m_3493_m3 [[user(locn3)]];
    float3 m_3493_m4 [[user(locn4)]];
    float3 m_3493_m5 [[user(locn5)]];
    float2 m_3493_m6 [[user(locn6)]];
    float3 m_3493_m7 [[user(locn7)]];
    float4 m_3493_m8 [[user(locn8)]];
    float3 m_3493_m9 [[user(locn9)]];
    float3 m_3493_m10 [[user(locn10)]];
    float m_3493_m11 [[user(locn11)]];
    float m_3451 [[user(locn12), flat]];
    float m_3435 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _330& _332 [[buffer(0)]], constant _2896& _2898 [[buffer(1)]], constant _1033& _1035 [[buffer(2)]], const device _2859& _2861 [[buffer(3)]], const device _2889& _2891 [[buffer(4)]], const device _1347& _1349 [[buffer(5)]], const device _1364& _1366 [[buffer(6)]], texture2d_array<float> _1010 [[texture(0)]], depth2d<float> _2162 [[texture(1)]], depth2d<float> _2173 [[texture(2)]], depth2d<float> _2184 [[texture(3)]], depth2d<float> _2195 [[texture(4)]], depth2d<float> _2206 [[texture(5)]], depth2d<float> _2213 [[texture(6)]], texture3d<float> _1423 [[texture(7)]], texture3d<float> _1438 [[texture(8)]], texturecube<float> _905 [[texture(9)]], texture2d<float> _1141 [[texture(10)]], texture2d<float> _1145 [[texture(11)]], depth2d_array<float> _1732 [[texture(12)]], texture2d<float> _1617 [[texture(13)]], sampler _1010Smplr [[sampler(0)]], sampler _2162Smplr [[sampler(1)]], sampler _2173Smplr [[sampler(2)]], sampler _2184Smplr [[sampler(3)]], sampler _2195Smplr [[sampler(4)]], sampler _2206Smplr [[sampler(5)]], sampler _2213Smplr [[sampler(6)]], sampler _1423Smplr [[sampler(7)]], sampler _1438Smplr [[sampler(8)]], sampler _905Smplr [[sampler(9)]], sampler _1141Smplr [[sampler(10)]], sampler _1145Smplr [[sampler(11)]], sampler _1732Smplr [[sampler(12)]], sampler _1617Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3493 = {};
    _3493._m0 = in.m_3493_m0;
    _3493._m1 = in.m_3493_m1;
    _3493._m2 = in.m_3493_m2;
    _3493._m3 = in.m_3493_m3;
    _3493._m4 = in.m_3493_m4;
    _3493._m5 = in.m_3493_m5;
    _3493._m6 = in.m_3493_m6;
    _3493._m7 = in.m_3493_m7;
    _3493._m8 = in.m_3493_m8;
    _3493._m9 = in.m_3493_m9;
    _3493._m10 = in.m_3493_m10;
    _3493._m11 = in.m_3493_m11;
    do
    {
        out.m_3446 = gl_FragCoord.z;
        bool _3453 = in.m_3451 > 0.0;
        bool _3462;
        if (_3453)
        {
            _3462 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3451;
        }
        else
        {
            _3462 = _3453;
        }
        if (_3462)
        {
            discard_fragment();
        }
        bool _3467 = in.m_3451 < 0.0;
        bool _3477;
        if (_3467)
        {
            _3477 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3451);
        }
        else
        {
            _3477 = _3467;
        }
        if (_3477)
        {
            discard_fragment();
        }
        if (_332._m25 != 0)
        {
            out.m_3487 = float4(1.0);
            break;
        }
        float3 _3498 = fast::normalize(-_3493._m2);
        float _3503 = length(_3493._m2);
        bool _3513 = _1035._m13 == 0;
        if (_3513)
        {
            float3 _3954 = float3(_3493._m6, 0.0);
            float4 _3955 = _1010.sample(_1010Smplr, _3954.xy, uint(rint(_3954.z)));
            float4 _16642;
            do
            {
                if (int3(_1010.get_width(), _1010.get_height(), _1010.get_array_size()).z < 4)
                {
                    _16642 = float4(0.0);
                    break;
                }
                float3 _3972 = float3(_3493._m6, 3.0);
                _16642 = _1010.sample(_1010Smplr, _3972.xy, uint(rint(_3972.z)));
                break;
            } while(false);
            float3 _3533 = _3955.xyz * (1.0 - _16642.w);
            _3955.x = _3533.x;
            _3955.y = _3533.y;
            _3955.z = _3533.z;
            float3 _3553 = _3955.xyz + ((_1035._m32[0] * _16642.x).xyz * _16642.w);
            float4 _15253 = _3955;
            _15253.x = _3553.x;
            _15253.y = _3553.y;
            _15253.z = _3553.z;
            float3 _3572 = _15253.xyz + ((_1035._m32[1] * _16642.y).xyz * _16642.w);
            float4 _15261 = _15253;
            _15261.x = _3572.x;
            _15261.y = _3572.y;
            _15261.z = _3572.z;
            float3 _3591 = _15261.xyz + ((_1035._m32[2] * _16642.z).xyz * _16642.w);
            float4 _15269 = _15261;
            _15269.x = _3591.x;
            _15269.y = _3591.y;
            _15269.z = _3591.z;
            float4 _16646;
            if (_332._m26 == 2)
            {
                float3 _16644;
                do
                {
                    int3 _4035 = clamp(int3(floor(((_3493._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _4062 = (((((_4035.z * int(_332._m5._m3.y)) + _4035.y) * int(_332._m5._m3.x)) + _4035.x) * 2) + 1;
                    if (_1349._m0[_4062] < 3)
                    {
                        _16644 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1349._m0[_4062] < 6)
                        {
                            _16644 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1349._m0[_4062] < 9)
                            {
                                _16644 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16644 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3984 = _16644 * (0.5 + dot(_15269.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15278 = _15269;
                _15278.x = _3984.x;
                _15278.y = _3984.y;
                _15278.z = _3984.z;
                _16646 = _15278;
            }
            else
            {
                _16646 = _15269;
            }
            out.m_3487 = _16646 * _3493._m8;
            float _4099 = fast::clamp((_3503 - _332._m17) * 0.0078125, 0.0, 1.0);
            float3 _16764;
            float3 _16765;
            float3 _16770;
            float4 _16785;
            float3 _16789;
            if (_4099 < 1.0)
            {
                float4 _16692;
                float3 _16693;
                if ((_1035._m13 & 131072) == 131072)
                {
                    _16693 = fast::normalize(_3493._m3);
                    _16692 = float4(_16646.xyz, powr(1.0 + _1035._m10, 4.0));
                }
                else
                {
                    float3 _4231 = float3(_3493._m6, 1.0);
                    float3 _4242 = float3(_1035._m9, _1035._m9, 1.0);
                    float3 _4265 = float3(_3493._m6, 2.0);
                    float4 _4266 = _1010.sample(_1010Smplr, _4265.xy, uint(rint(_4265.z)));
                    float2 _4287;
                    _4287.x = _1010.calculate_clamped_lod(_1010Smplr, _3493._m6);
                    _4287.y = _1010.calculate_unclamped_lod(_1010Smplr, _3493._m6);
                    float _4309 = powr(1.0 + (_1035._m10 * _4266.w), 4.0);
                    _16693 = fast::normalize(float3x3(_3493._m4, _3493._m5, _3493._m3) * (((_1010.sample(_1010Smplr, _4231.xy, uint(rint(_4231.z))).xyz * 2.0) - float3(1.0)) * _4242));
                    _16692 = float4(_4266.xyz, _4309 * fast::min(1.0 / (1.0 + (_4309 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _4231.xy, uint(rint(_4231.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4242), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4309 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _4231.xy, uint(rint(_4231.z)), level(fast::max(1.0, _4287.x))).xyz * 2.0) - float3(1.0)) * _4242), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4365 = powr(fast::max(_16692.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4218 = _4365.x;
                float4 _15285 = _16692;
                _15285.x = _4218;
                float _4220 = _4365.y;
                _15285.y = _4220;
                float _4222 = _4365.z;
                _15285.z = _4222;
                float _4373 = fract(sin(dot(_3493._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4111 = sin(_4373);
                float _4113 = cos(_4373);
                float3 _4488 = fast::normalize(_3493._m1);
                float _4509 = 0.5 * _4488.z;
                float4 _4547 = _1438.sample(_1438Smplr, _3493._m7);
                float4 _4554 = _1438.sample(_1438Smplr, _3493._m7);
                float _4519 = fast::max(0.25, _4547.y) * (1.0 - (_4554.x * _332._m16));
                float3 _16695;
                _16695 = float3(0.0);
                for (int _16694 = 0; _16694 < _332._m27; )
                {
                    float3 _4607 = (_332._m29[_16694]._m1.xyz * _332._m29[_16694]._m1.w) * _332._m13;
                    _16695 += (powr(fast::max(mix(float3(dot(_4607, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4607, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16694]._m0.z, 0.0));
                    _16694++;
                    continue;
                }
                float3 _4542 = (powr(fast::max((powr(float3(2.0) + _905.sample(_905Smplr, _4488, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _4519, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4509)) + (((_16695 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4519), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4509));
                float3 _16707;
                float3 _16710;
                if (_332._m23 == 0)
                {
                    int3 _4648 = clamp(int3(floor(((_3493._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _4669 = ((((_4648.z * int(_332._m5._m3.y)) + _4648.y) * int(_332._m5._m3.x)) + _4648.x) * 2;
                    int _4675 = _4669 + 1;
                    float3 _16708;
                    float3 _16711;
                    _16711 = float3(0.0);
                    _16708 = float3(0.0);
                    float3 _17317;
                    float3 _17318;
                    for (int _16696 = 0; _16696 < _1349._m0[_4675]; _16711 = _17318, _16708 = _17317, _16696++)
                    {
                        int _4418 = _1349._m0[_4669] + _16696;
                        do
                        {
                            float3 _4713 = _2861._m1[_1366._m0[_4418]]._m0.xyz - _3493._m0;
                            float _4722 = fast::clamp(1.0 - (length(_4713) / _2861._m1[_1366._m0[_4418]]._m0.w), 0.0, 1.0);
                            if (_4722 <= 0.0)
                            {
                                _17318 = _16711;
                                _17317 = _16708;
                                break;
                            }
                            float3 _4736 = fast::normalize(_332._m2 * float4(_4713, 0.0)).xyz;
                            float _4751 = dot(_4736, _16693);
                            float _17165;
                            if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                            {
                                _17165 = abs(_4751);
                            }
                            else
                            {
                                _17165 = fast::max(0.0, _4751);
                            }
                            if ((_4722 * _17165) <= 0.0)
                            {
                                _17318 = _16711;
                                _17317 = _16708;
                                break;
                            }
                            float3 _4824 = (_2861._m1[_1366._m0[_4418]]._m1.xyz * _2861._m1[_1366._m0[_4418]]._m1.w) * _332._m13;
                            float3 _4837 = powr(fast::max(mix(float3(dot(_4824, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4824, float3(_332._m14)) * _4722, float3(0.0)), float3(2.2000000476837158203125));
                            float _17223;
                            do
                            {
                                if (_2861._m1[_1366._m0[_4418]]._m2.x < 0.0)
                                {
                                    _17223 = 1.0;
                                    break;
                                }
                                float2 _4900 = float2(int2(_2162.get_width(), _2162.get_height()));
                                float2 _4907 = _2861._m1[_1366._m0[_4418]]._m2 / _4900;
                                float3 _4917 = _3493._m0 - _2861._m1[_1366._m0[_4418]]._m0.xyz;
                                float _4929 = ((_2861._m1[_1366._m0[_4418]]._m0.w * 3.0) * (length(_4917) / _2861._m1[_1366._m0[_4418]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4951 = (_3493._m0 + ((_3493._m1 * _4929) * (1.0 - fast::max(dot(_3493._m1, fast::normalize(-_4917)), 0.0)))) - _2861._m1[_1366._m0[_4418]]._m0.xyz;
                                float _4957 = length(_4951) / _2861._m1[_1366._m0[_4418]]._m0.w;
                                float3 _5088 = abs(_4951);
                                float _5090 = _5088.x;
                                float _5092 = _5088.y;
                                bool _5093 = _5090 >= _5092;
                                bool _5101;
                                if (_5093)
                                {
                                    _5101 = _5090 >= _5088.z;
                                }
                                else
                                {
                                    _5101 = _5093;
                                }
                                int _17168;
                                if (_5101)
                                {
                                    _17168 = (_4951.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5127 = _5092 >= _5090;
                                    bool _5135;
                                    if (_5127)
                                    {
                                        _5135 = _5092 >= _5088.z;
                                    }
                                    else
                                    {
                                        _5135 = _5127;
                                    }
                                    int _17170;
                                    if (_5135)
                                    {
                                        _17170 = (_4951.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17170 = (_4951.z > 0.0) ? 4 : 5;
                                    }
                                    _17168 = _17170;
                                }
                                float3 _17173;
                                float3 _17178;
                                if (_17168 == 0)
                                {
                                    _17178 = float3(0.0, -1.0, 0.0);
                                    _17173 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17174;
                                    float3 _17179;
                                    if (_17168 == 1)
                                    {
                                        _17179 = float3(0.0, -1.0, 0.0);
                                        _17174 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17175;
                                        float3 _17180;
                                        if (_17168 == 2)
                                        {
                                            _17180 = float3(0.0, 0.0, 1.0);
                                            _17175 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5199 = _17168 == 3;
                                            float3 _17176;
                                            if (_5199)
                                            {
                                                _17176 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17176 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17168 == 4));
                                            }
                                            _17180 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5199));
                                            _17175 = _17176;
                                        }
                                        _17179 = _17180;
                                        _17174 = _17175;
                                    }
                                    _17178 = _17179;
                                    _17173 = _17174;
                                }
                                float2 _4969 = float2(0.5) / _4900;
                                float2 _4972 = _4907 + _4969;
                                float2 _4978 = (_4907 + float2(0.03125)) - _4969;
                                float _4985 = _4722 * fast::clamp(1.0 - (_3503 * 0.00048828125), 0.0, 1.0);
                                int _17183;
                                if (_4985 > 0.300000011920928955078125)
                                {
                                    _17183 = 1;
                                }
                                else
                                {
                                    _17183 = (_4985 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4998 = max(1, (_332._m18 / _17183));
                                float _17185;
                                _17185 = 0.0;
                                float _5072;
                                for (int _17184 = 0; _17184 < _4998; _17185 = _5072, _17184++)
                                {
                                    float3 _5044 = _4951 + (((_17173 * ((_4113 * _2429[_17184].x) - (_4111 * _2429[_17184].y))) - (_17178 * ((_4111 * _2429[_17184].x) + (_4113 * _2429[_17184].y)))) * _4929);
                                    float3 _5216 = abs(_5044);
                                    float _5218 = _5216.x;
                                    float _5220 = _5216.y;
                                    bool _5221 = _5218 >= _5220;
                                    bool _5229;
                                    if (_5221)
                                    {
                                        _5229 = _5218 >= _5216.z;
                                    }
                                    else
                                    {
                                        _5229 = _5221;
                                    }
                                    float _17186;
                                    float _17191;
                                    float _17196;
                                    int _17201;
                                    if (_5229)
                                    {
                                        bool _5235 = _5044.x > 0.0;
                                        float _17187;
                                        if (_5235)
                                        {
                                            _17187 = -_5044.z;
                                        }
                                        else
                                        {
                                            _17187 = _5044.z;
                                        }
                                        _17201 = _5235 ? 0 : 1;
                                        _17196 = _5218;
                                        _17191 = -_5044.y;
                                        _17186 = _17187;
                                    }
                                    else
                                    {
                                        bool _5255 = _5220 >= _5218;
                                        bool _5263;
                                        if (_5255)
                                        {
                                            _5263 = _5220 >= _5216.z;
                                        }
                                        else
                                        {
                                            _5263 = _5255;
                                        }
                                        float _17188;
                                        float _17193;
                                        float _17198;
                                        int _17203;
                                        if (_5263)
                                        {
                                            bool _5269 = _5044.y > 0.0;
                                            float _17194;
                                            if (_5269)
                                            {
                                                _17194 = _5044.z;
                                            }
                                            else
                                            {
                                                _17194 = -_5044.z;
                                            }
                                            _17203 = _5269 ? 2 : 3;
                                            _17198 = _5220;
                                            _17193 = _17194;
                                            _17188 = _5044.x;
                                        }
                                        else
                                        {
                                            bool _5287 = _5044.z > 0.0;
                                            float _17190;
                                            if (_5287)
                                            {
                                                _17190 = _5044.x;
                                            }
                                            else
                                            {
                                                _17190 = -_5044.x;
                                            }
                                            _17203 = _5287 ? 4 : 5;
                                            _17198 = _5216.z;
                                            _17193 = -_5044.y;
                                            _17188 = _17190;
                                        }
                                        _17201 = _17203;
                                        _17196 = _17198;
                                        _17191 = _17193;
                                        _17186 = _17188;
                                    }
                                    float2 _5312 = (float2(_17186, _17191) / float2(2.0 * _17196)) + float2(0.5);
                                    _5312.y = 1.0 - _5312.y;
                                    float3 _5068 = float3(fast::clamp(_4907 + (_5312 * float2(0.03125)), _4972, _4978), _4957);
                                    float _17206;
                                    do
                                    {
                                        if (_17201 == 0)
                                        {
                                            _17206 = _2162.sample_compare(_2162Smplr, _5068.xy, _4957);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17201 == 1)
                                            {
                                                _17206 = _2173.sample_compare(_2173Smplr, _5068.xy, _4957);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17201 == 2)
                                                {
                                                    _17206 = _2184.sample_compare(_2184Smplr, _5068.xy, _4957);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17201 == 3)
                                                    {
                                                        _17206 = _2195.sample_compare(_2195Smplr, _5068.xy, _4957);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17201 == 4)
                                                        {
                                                            _17206 = _2206.sample_compare(_2206Smplr, _5068.xy, _4957);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17206 = _2213.sample_compare(_2213Smplr, _5068.xy, _4957);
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
                                    _5072 = _17185 + _17206;
                                }
                                _17223 = _17185 / float(_4998);
                                break;
                            } while(false);
                            if (_17223 <= 0.0)
                            {
                                _17318 = _16711;
                                _17317 = _16708;
                                break;
                            }
                            float3 _5383 = fast::normalize(_4736 + _3498);
                            float _5394 = 1.0 - fast::clamp(dot(_5383, _3498), 0.0, 1.0);
                            float _5397 = _5394 * _5394;
                            _17318 = _16711 + ((_4837 * _17165) * _17223);
                            _17317 = _16708 + (((_4837 * _17223) * (_15285.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4218, fast::max(_4220, _4222)), 0.0, 1.0)) - _15285.xyz) * ((_5397 * _5397) * _5394)))) * ((((_16692.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_5383, _16693)), _16692.w)) * _17165));
                            break;
                        } while(false);
                    }
                    _16710 = _16711;
                    _16707 = _16708;
                }
                else
                {
                    _16710 = float3(0.0);
                    _16707 = float3(0.0);
                }
                float3 _16706;
                float3 _16709;
                _16709 = _16710;
                _16706 = _16707;
                spvUnsafeArray<uint4, 4> _4386;
                float3 _17510;
                float3 _17511;
                for (int _16697 = 0; _16697 < _2891._m0; _16709 = _17511, _16706 = _17510, _16697++)
                {
                    _4386[0] = _2898._m0[0u];
                    _4386[1] = _2898._m0[1u];
                    _4386[2] = _2898._m0[2u];
                    _4386[3] = _2898._m0[3u];
                    if ((_4386[_16697 >> 7][(_16697 >> 5) & 3] & (1u << uint(_16697 & 31))) != 0u)
                    {
                        float3 _17137;
                        float3 _17138;
                        do
                        {
                            float3 _5482 = _2891._m1[_16697]._m0.xyz - _3493._m0;
                            float _5491 = fast::clamp(1.0 - (length(_5482) / _2891._m1[_16697]._m0.w), 0.0, 1.0);
                            if (_5491 <= 0.0)
                            {
                                _17138 = _16709;
                                _17137 = _16706;
                                break;
                            }
                            float3 _5505 = fast::normalize(_332._m2 * float4(_5482, 0.0)).xyz;
                            float _5520 = dot(_5505, _16693);
                            float _16985;
                            if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                            {
                                _16985 = abs(_5520);
                            }
                            else
                            {
                                _16985 = fast::max(0.0, _5520);
                            }
                            if ((_5491 * _16985) <= 0.0)
                            {
                                _17138 = _16709;
                                _17137 = _16706;
                                break;
                            }
                            float3 _5593 = (_2891._m1[_16697]._m1.xyz * _2891._m1[_16697]._m1.w) * _332._m13;
                            float3 _5606 = powr(fast::max(mix(float3(dot(_5593, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5593, float3(_332._m14)) * _5491, float3(0.0)), float3(2.2000000476837158203125));
                            float _17043;
                            do
                            {
                                if (_2891._m1[_16697]._m2.x < 0.0)
                                {
                                    _17043 = 1.0;
                                    break;
                                }
                                float2 _5669 = float2(int2(_2162.get_width(), _2162.get_height()));
                                float2 _5676 = _2891._m1[_16697]._m2 / _5669;
                                float3 _5686 = _3493._m0 - _2891._m1[_16697]._m0.xyz;
                                float _5698 = ((_2891._m1[_16697]._m0.w * 3.0) * (length(_5686) / _2891._m1[_16697]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5720 = (_3493._m0 + ((_3493._m1 * _5698) * (1.0 - fast::max(dot(_3493._m1, fast::normalize(-_5686)), 0.0)))) - _2891._m1[_16697]._m0.xyz;
                                float _5726 = length(_5720) / _2891._m1[_16697]._m0.w;
                                float3 _5857 = abs(_5720);
                                float _5859 = _5857.x;
                                float _5861 = _5857.y;
                                bool _5862 = _5859 >= _5861;
                                bool _5870;
                                if (_5862)
                                {
                                    _5870 = _5859 >= _5857.z;
                                }
                                else
                                {
                                    _5870 = _5862;
                                }
                                int _16988;
                                if (_5870)
                                {
                                    _16988 = (_5720.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5896 = _5861 >= _5859;
                                    bool _5904;
                                    if (_5896)
                                    {
                                        _5904 = _5861 >= _5857.z;
                                    }
                                    else
                                    {
                                        _5904 = _5896;
                                    }
                                    int _16990;
                                    if (_5904)
                                    {
                                        _16990 = (_5720.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16990 = (_5720.z > 0.0) ? 4 : 5;
                                    }
                                    _16988 = _16990;
                                }
                                float3 _16993;
                                float3 _16998;
                                if (_16988 == 0)
                                {
                                    _16998 = float3(0.0, -1.0, 0.0);
                                    _16993 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16994;
                                    float3 _16999;
                                    if (_16988 == 1)
                                    {
                                        _16999 = float3(0.0, -1.0, 0.0);
                                        _16994 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16995;
                                        float3 _17000;
                                        if (_16988 == 2)
                                        {
                                            _17000 = float3(0.0, 0.0, 1.0);
                                            _16995 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5968 = _16988 == 3;
                                            float3 _16996;
                                            if (_5968)
                                            {
                                                _16996 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16996 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16988 == 4));
                                            }
                                            _17000 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5968));
                                            _16995 = _16996;
                                        }
                                        _16999 = _17000;
                                        _16994 = _16995;
                                    }
                                    _16998 = _16999;
                                    _16993 = _16994;
                                }
                                float2 _5738 = float2(0.5) / _5669;
                                float2 _5741 = _5676 + _5738;
                                float2 _5747 = (_5676 + float2(0.03125)) - _5738;
                                float _5754 = _5491 * fast::clamp(1.0 - (_3503 * 0.00048828125), 0.0, 1.0);
                                int _17003;
                                if (_5754 > 0.300000011920928955078125)
                                {
                                    _17003 = 1;
                                }
                                else
                                {
                                    _17003 = (_5754 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5767 = max(1, (_332._m18 / _17003));
                                float _17005;
                                _17005 = 0.0;
                                float _5841;
                                for (int _17004 = 0; _17004 < _5767; _17005 = _5841, _17004++)
                                {
                                    float3 _5813 = _5720 + (((_16993 * ((_4113 * _2429[_17004].x) - (_4111 * _2429[_17004].y))) - (_16998 * ((_4111 * _2429[_17004].x) + (_4113 * _2429[_17004].y)))) * _5698);
                                    float3 _5985 = abs(_5813);
                                    float _5987 = _5985.x;
                                    float _5989 = _5985.y;
                                    bool _5990 = _5987 >= _5989;
                                    bool _5998;
                                    if (_5990)
                                    {
                                        _5998 = _5987 >= _5985.z;
                                    }
                                    else
                                    {
                                        _5998 = _5990;
                                    }
                                    float _17006;
                                    float _17011;
                                    float _17016;
                                    int _17021;
                                    if (_5998)
                                    {
                                        bool _6004 = _5813.x > 0.0;
                                        float _17007;
                                        if (_6004)
                                        {
                                            _17007 = -_5813.z;
                                        }
                                        else
                                        {
                                            _17007 = _5813.z;
                                        }
                                        _17021 = _6004 ? 0 : 1;
                                        _17016 = _5987;
                                        _17011 = -_5813.y;
                                        _17006 = _17007;
                                    }
                                    else
                                    {
                                        bool _6024 = _5989 >= _5987;
                                        bool _6032;
                                        if (_6024)
                                        {
                                            _6032 = _5989 >= _5985.z;
                                        }
                                        else
                                        {
                                            _6032 = _6024;
                                        }
                                        float _17008;
                                        float _17013;
                                        float _17018;
                                        int _17023;
                                        if (_6032)
                                        {
                                            bool _6038 = _5813.y > 0.0;
                                            float _17014;
                                            if (_6038)
                                            {
                                                _17014 = _5813.z;
                                            }
                                            else
                                            {
                                                _17014 = -_5813.z;
                                            }
                                            _17023 = _6038 ? 2 : 3;
                                            _17018 = _5989;
                                            _17013 = _17014;
                                            _17008 = _5813.x;
                                        }
                                        else
                                        {
                                            bool _6056 = _5813.z > 0.0;
                                            float _17010;
                                            if (_6056)
                                            {
                                                _17010 = _5813.x;
                                            }
                                            else
                                            {
                                                _17010 = -_5813.x;
                                            }
                                            _17023 = _6056 ? 4 : 5;
                                            _17018 = _5985.z;
                                            _17013 = -_5813.y;
                                            _17008 = _17010;
                                        }
                                        _17021 = _17023;
                                        _17016 = _17018;
                                        _17011 = _17013;
                                        _17006 = _17008;
                                    }
                                    float2 _6081 = (float2(_17006, _17011) / float2(2.0 * _17016)) + float2(0.5);
                                    _6081.y = 1.0 - _6081.y;
                                    float3 _5837 = float3(fast::clamp(_5676 + (_6081 * float2(0.03125)), _5741, _5747), _5726);
                                    float _17026;
                                    do
                                    {
                                        if (_17021 == 0)
                                        {
                                            _17026 = _2162.sample_compare(_2162Smplr, _5837.xy, _5726);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17021 == 1)
                                            {
                                                _17026 = _2173.sample_compare(_2173Smplr, _5837.xy, _5726);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17021 == 2)
                                                {
                                                    _17026 = _2184.sample_compare(_2184Smplr, _5837.xy, _5726);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17021 == 3)
                                                    {
                                                        _17026 = _2195.sample_compare(_2195Smplr, _5837.xy, _5726);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17021 == 4)
                                                        {
                                                            _17026 = _2206.sample_compare(_2206Smplr, _5837.xy, _5726);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17026 = _2213.sample_compare(_2213Smplr, _5837.xy, _5726);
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
                                    _5841 = _17005 + _17026;
                                }
                                _17043 = _17005 / float(_5767);
                                break;
                            } while(false);
                            if (_17043 <= 0.0)
                            {
                                _17138 = _16709;
                                _17137 = _16706;
                                break;
                            }
                            float3 _6152 = fast::normalize(_5505 + _3498);
                            float _6163 = 1.0 - fast::clamp(dot(_6152, _3498), 0.0, 1.0);
                            float _6166 = _6163 * _6163;
                            _17138 = _16709 + ((_5606 * _16985) * _17043);
                            _17137 = _16706 + (((_5606 * _17043) * (_15285.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4218, fast::max(_4220, _4222)), 0.0, 1.0)) - _15285.xyz) * ((_6166 * _6166) * _6163)))) * ((((_16692.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_6152, _16693)), _16692.w)) * _16985));
                            break;
                        } while(false);
                        _17511 = _17138;
                        _17510 = _17137;
                    }
                    else
                    {
                        _17511 = _16709;
                        _17510 = _16706;
                    }
                }
                float3 _16760;
                do
                {
                    float4 _6300 = _1423.sample(_1423Smplr, _3493._m7);
                    float3 _6308 = ((_6300.xyz * 2.0) - float3(1.0)) * _332._m15;
                    float _6226 = length(_6308);
                    if (_6226 == 0.0)
                    {
                        _16760 = _16709;
                        break;
                    }
                    float _6252 = _6226 * ((dot(_3493._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _6308)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6252 == 0.0)
                    {
                        _16760 = _16709;
                        break;
                    }
                    float3 _6268 = (_3493._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                    float3 _6323 = floor(_6268);
                    float3 _6326 = _6268 - _6323;
                    float3 _6334 = (_6326 * _6326) * (float3(3.0) - (_6326 * 2.0));
                    float3 _6408 = fract(_6323 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6417 = _6408 + float3(dot(_6408, _6408.yxz + float3(19.1900005340576171875)));
                    float _6419 = _6417.x;
                    float _6421 = _6417.y;
                    float _6424 = _6417.z;
                    float3 _6451 = fract((_6323 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6460 = _6451 + float3(dot(_6451, _6451.yxz + float3(19.1900005340576171875)));
                    float _6462 = _6460.x;
                    float _6464 = _6460.y;
                    float _6467 = _6460.z;
                    float _6348 = _6334.x;
                    float3 _6494 = fract((_6323 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6503 = _6494 + float3(dot(_6494, _6494.yxz + float3(19.1900005340576171875)));
                    float _6505 = _6503.x;
                    float _6507 = _6503.y;
                    float _6510 = _6503.z;
                    float3 _6537 = fract((_6323 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6546 = _6537 + float3(dot(_6537, _6537.yxz + float3(19.1900005340576171875)));
                    float _6548 = _6546.x;
                    float _6550 = _6546.y;
                    float _6553 = _6546.z;
                    float _6366 = _6334.z;
                    float3 _6580 = fract((_6323 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6589 = _6580 + float3(dot(_6580, _6580.yxz + float3(19.1900005340576171875)));
                    float _6591 = _6589.x;
                    float _6593 = _6589.y;
                    float _6596 = _6589.z;
                    float3 _6623 = fract((_6323 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6632 = _6623 + float3(dot(_6623, _6623.yxz + float3(19.1900005340576171875)));
                    float _6634 = _6632.x;
                    float _6636 = _6632.y;
                    float _6639 = _6632.z;
                    float3 _6666 = fract((_6323 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6675 = _6666 + float3(dot(_6666, _6666.yxz + float3(19.1900005340576171875)));
                    float _6677 = _6675.x;
                    float _6679 = _6675.y;
                    float _6682 = _6675.z;
                    float3 _6709 = fract((_6323 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6718 = _6709 + float3(dot(_6709, _6709.yxz + float3(19.1900005340576171875)));
                    float _6720 = _6718.x;
                    float _6722 = _6718.y;
                    float _6725 = _6718.z;
                    float _6403 = mix(mix(mix(dot(_6326, float3(-1.0) + (fract(float3((_6419 + _6421) * _6424, (_6419 + _6424) * _6421, (_6421 + _6424) * _6419)) * 2.0)), dot(_6326 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6462 + _6464) * _6467, (_6462 + _6467) * _6464, (_6464 + _6467) * _6462)) * 2.0)), _6348), mix(dot(_6326 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6505 + _6507) * _6510, (_6505 + _6510) * _6507, (_6507 + _6510) * _6505)) * 2.0)), dot(_6326 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6548 + _6550) * _6553, (_6548 + _6553) * _6550, (_6550 + _6553) * _6548)) * 2.0)), _6348), _6366), mix(mix(dot(_6326 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6591 + _6593) * _6596, (_6591 + _6596) * _6593, (_6593 + _6596) * _6591)) * 2.0)), dot(_6326 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6634 + _6636) * _6639, (_6634 + _6639) * _6636, (_6636 + _6639) * _6634)) * 2.0)), _6348), mix(dot(_6326 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6677 + _6679) * _6682, (_6677 + _6682) * _6679, (_6679 + _6682) * _6677)) * 2.0)), dot(_6326 - float3(1.0), float3(-1.0) + (fract(float3((_6720 + _6722) * _6725, (_6720 + _6725) * _6722, (_6722 + _6725) * _6720)) * 2.0)), _6348), _6366), _6334.y);
                    _16760 = _16709 + fast::max(float3(0.0), ((_4542 + _16709) * _6252) * fast::clamp(powr(1.019999980926513671875 - abs(_6403), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6771 = (_1035._m7 & 112) != int(0u);
                bool _6775 = (_1035._m7 & 8) != int(0u);
                bool _6778 = _1035._m13 != 0;
                float3 _16762;
                float3 _16763;
                _16763 = _16760;
                _16762 = _16706;
                float3 _17524;
                float3 _17525;
                float _17670;
                float _16901;
                for (int _16761 = 0; _16761 < _332._m27; _16901 = _17670, _16763 = _17525, _16762 = _17524, _16761++)
                {
                    float3 _6798 = fast::normalize(_332._m2 * float4(_332._m29[_16761]._m0.xyz, 0.0)).xyz;
                    float _6802 = dot(_6798, _16693);
                    float _16869;
                    if ((_6771 || _6775) || _6778)
                    {
                        _16869 = abs(_6802);
                    }
                    else
                    {
                        _16869 = fast::max(0.0, _6802);
                    }
                    if (_16869 <= 0.0)
                    {
                        _17670 = _16901;
                        _17525 = _16763;
                        _17524 = _16762;
                        continue;
                    }
                    float _16914;
                    if (_332._m29[_16761]._m5 > 0.0)
                    {
                        float _6918 = mix(1.0, _1617.sample(_1617Smplr, (((_3493._m0.xy + (_332._m41.xy * (_332._m41.z - _3493._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16761]._m5 * fast::clamp(1.0 - ((_3493._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        if (_6918 <= 0.0)
                        {
                            _17670 = _16901;
                            _17525 = _16763;
                            _17524 = _16762;
                            continue;
                        }
                        _16914 = _6918;
                    }
                    else
                    {
                        _16914 = 1.0;
                    }
                    float _16896;
                    do
                    {
                        if (_332._m29[_16761]._m3 == 0)
                        {
                            _16896 = 1.0;
                            break;
                        }
                        float2 _6970 = float2(1.0) / float2(int3(_1732.get_width(), _1732.get_height(), _1732.get_array_size()).xy);
                        bool _16888;
                        float _16897;
                        int _16872 = 0;
                        for (;;)
                        {
                            if (_16872 < _332._m29[_16761]._m3)
                            {
                                int _7053 = _16872 / 4;
                                int _7055 = spvSMod(_16872, 4);
                                float4 _7071 = _332._m29[_16761]._m7[_16872] * float4(_3493._m0 + (_4488 * _332._m29[_16761]._m2[_7053][_7055]), 1.0);
                                float _7074 = _7071.x * 0.5;
                                float _7075 = _7074 + 0.5;
                                float _7078 = _7071.y * 0.5;
                                float _7079 = 0.5 - _7078;
                                float _7081 = _7071.z;
                                float3 _7082 = float3(_7075, _7079, _7081);
                                float _7098 = _6970.x * 2.0;
                                float _7099 = fast::min(fast::min(_7075, _7079), fast::min(0.5 - _7074, _7078 + 0.5)) - _7098;
                                if ((isunordered(_7099, 0.0) || _7099 < 0.0))
                                {
                                    _16872++;
                                    continue;
                                }
                                float _7147 = float(_332._m29[_16761]._m4 + _16872);
                                int _16873;
                                float _16874;
                                _16874 = 0.0;
                                _16873 = -1;
                                float _16895;
                                for (; _16873 <= 1; _16874 = _16895, _16873++)
                                {
                                    _16895 = _16874;
                                    for (int _16893 = -1; _16893 <= 1; )
                                    {
                                        float4 _7174 = float4(_7082.xy + (float2(float(_16873), float(_16893)) * _6970), _7147, _7081);
                                        _16895 += _1732.sample_compare(_1732Smplr, _7174.xy, uint(rint(_7174.z)), _7081);
                                        _16893++;
                                        continue;
                                    }
                                }
                                float _7188 = _16874 * 0.111111111938953399658203125;
                                int _7119 = _16872 + 1;
                                bool _7125 = _332._m29[_16761]._m6 > 0.0;
                                float _16875;
                                if ((_7119 == _332._m29[_16761]._m3) && _7125)
                                {
                                    _16875 = mix(1.0, _7188, fast::clamp(_7099 / _332._m29[_16761]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16875 = _7188;
                                }
                                float _6995 = _7099 * 10.0;
                                bool _6997 = _6995 < 1.0;
                                bool _7004;
                                if (_6997)
                                {
                                    _7004 = _7119 < _332._m29[_16761]._m3;
                                }
                                else
                                {
                                    _7004 = _6997;
                                }
                                float _16885;
                                if (_7004)
                                {
                                    float4 _7213 = _332._m29[_16761]._m7[_7119] * float4(_3493._m0 + (_4488 * _332._m29[_16761]._m2[_7119 / 4][spvSMod(_7119, 4)]), 1.0);
                                    float _7216 = _7213.x * 0.5;
                                    float _7217 = _7216 + 0.5;
                                    float _7220 = _7213.y * 0.5;
                                    float _7221 = 0.5 - _7220;
                                    float _7223 = _7213.z;
                                    float3 _7224 = float3(_7217, _7221, _7223);
                                    float _7241 = fast::min(fast::min(_7217, _7221), fast::min(0.5 - _7216, _7220 + 0.5)) - _7098;
                                    float _16886;
                                    if (_7241 >= 0.0)
                                    {
                                        float _7289 = float(_332._m29[_16761]._m4 + _7119);
                                        int _16880;
                                        float _16881;
                                        _16881 = 0.0;
                                        _16880 = -1;
                                        float _16892;
                                        for (; _16880 <= 1; _16881 = _16892, _16880++)
                                        {
                                            _16892 = _16881;
                                            for (int _16890 = -1; _16890 <= 1; )
                                            {
                                                float4 _7316 = float4(_7224.xy + (float2(float(_16880), float(_16890)) * _6970), _7289, _7223);
                                                _16892 += _1732.sample_compare(_1732Smplr, _7316.xy, uint(rint(_7316.z)), _7223);
                                                _16890++;
                                                continue;
                                            }
                                        }
                                        float _7330 = _16881 * 0.111111111938953399658203125;
                                        float _16882;
                                        if (((_16872 + 2) == _332._m29[_16761]._m3) && _7125)
                                        {
                                            _16882 = mix(1.0, _7330, fast::clamp(_7241 / _332._m29[_16761]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16882 = _7330;
                                        }
                                        _16886 = mix(_16882, _16875, _6995);
                                    }
                                    else
                                    {
                                        float _16887;
                                        if (_7125)
                                        {
                                            _16887 = mix(1.0, _16875, _6995);
                                        }
                                        else
                                        {
                                            _16887 = _16875;
                                        }
                                        _16886 = _16887;
                                    }
                                    _16885 = _16886;
                                }
                                else
                                {
                                    _16885 = _16875;
                                }
                                _16897 = _16885;
                                _16888 = true;
                                break;
                            }
                            else
                            {
                                _16897 = _16901;
                                _16888 = false;
                                break;
                            }
                        }
                        if (_16888)
                        {
                            _16896 = _16897;
                            break;
                        }
                        _16896 = 1.0;
                        break;
                    } while(false);
                    float _6844 = _16914 * _16896;
                    if (_6844 <= 0.0)
                    {
                        _17670 = _16896;
                        _17525 = _16763;
                        _17524 = _16762;
                        continue;
                    }
                    float3 _7350 = (_332._m29[_16761]._m1.xyz * _332._m29[_16761]._m1.w) * _332._m13;
                    float3 _7363 = powr(fast::max(mix(float3(dot(_7350, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7350, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _7378 = fast::normalize(_6798 + _3498);
                    float _7389 = 1.0 - fast::clamp(dot(_7378, _3498), 0.0, 1.0);
                    float _7392 = _7389 * _7389;
                    _17670 = _16896;
                    _17525 = _16763 + ((_7363 * _16869) * _6844);
                    _17524 = _16762 + (((_7363 * _6844) * (_15285.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4218, fast::max(_4220, _4222)), 0.0, 1.0)) - _15285.xyz) * ((_7392 * _7392) * _7389)))) * ((((_16692.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_7378, _16693)), _16692.w)) * _16869));
                }
                _16789 = _16693;
                _16785 = _15285;
                _16770 = _16762;
                _16765 = _16763;
                _16764 = _4542;
            }
            else
            {
                _16789 = _15882;
                _16785 = _15907;
                _16770 = float3(0.0);
                _16765 = float3(0.0);
                _16764 = float3(0.0);
            }
            float3 _16779;
            float3 _16780;
            float3 _16781;
            if (_4099 > 0.0)
            {
                float3 _4137 = float3(_4099);
                bool _7458;
                if (_3513)
                {
                    _7458 = (_1035._m7 & 120) == 0;
                }
                else
                {
                    _7458 = _3513;
                }
                float3 _7461 = fast::normalize(_3493._m1);
                float3 _16767;
                _16767 = float3(0.0);
                float3 _17526;
                for (int _16766 = 0; _16766 < _332._m27; _16767 = _17526, _16766++)
                {
                    float _7474 = dot(_332._m29[_16766]._m0.xyz, _7461);
                    float _16847;
                    if (_7458)
                    {
                        _16847 = fast::max(0.0, _7474);
                    }
                    else
                    {
                        _16847 = abs(_7474);
                    }
                    if (_16847 <= 0.0)
                    {
                        _17526 = _16767;
                        continue;
                    }
                    float _16849;
                    if (_332._m29[_16766]._m5 > 0.0)
                    {
                        _16849 = mix(1.0, _1617.sample(_1617Smplr, (((_3493._m0.xy + (_332._m41.xy * (_332._m41.z - _3493._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16766]._m5 * fast::clamp(1.0 - ((_3493._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16849 = 1.0;
                    }
                    float _16862;
                    if (_16849 > 0.0)
                    {
                        float _16852;
                        do
                        {
                            int _7590 = _332._m29[_16766]._m3 - 1;
                            if (_7590 < 0)
                            {
                                _16852 = 1.0;
                                break;
                            }
                            float4 _7671 = _332._m29[_16766]._m7[_7590] * float4(_3493._m0 + (_7461 * _332._m29[_16766]._m2[_7590 / 4][spvSMod(_7590, 4)]), 1.0);
                            float _7674 = _7671.x * 0.5;
                            float _7675 = _7674 + 0.5;
                            float _7678 = _7671.y * 0.5;
                            float _7679 = 0.5 - _7678;
                            float _7681 = _7671.z;
                            float _7699 = fast::min(fast::min(_7675, _7679), fast::min(0.5 - _7674, _7678 + 0.5)) - ((float2(1.0) / float2(int3(_1732.get_width(), _1732.get_height(), _1732.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7699, 0.0) || _7699 < 0.0))
                            {
                                _16852 = 1.0;
                                break;
                            }
                            float4 _7626 = float4(_7675, _7679, float(_332._m29[_16766]._m4 + _7590), _7681);
                            float _7628 = _1732.sample_compare(_1732Smplr, _7626.xy, uint(rint(_7626.z)), _7681);
                            float _16851;
                            if (_332._m29[_16766]._m6 > 0.0)
                            {
                                _16851 = mix(1.0, _7628, fast::clamp(_7699 / _332._m29[_16766]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16851 = _7628;
                            }
                            _16852 = _16851;
                            break;
                        } while(false);
                        _16862 = _16849 * _16852;
                    }
                    else
                    {
                        _16862 = _16849;
                    }
                    float3 _7721 = (_332._m29[_16766]._m1.xyz * _332._m29[_16766]._m1.w) * _332._m13;
                    _17526 = _16767 + ((powr(fast::max(mix(float3(dot(_7721, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7721, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16847) * _16862);
                }
                _16781 = mix(_16764, _3493._m9, _4137);
                _16780 = mix(_16765, _3493._m10 + _16767, _4137);
                _16779 = _16770 * (1.0 - _4099);
            }
            else
            {
                _16781 = _16764;
                _16780 = _16765;
                _16779 = _16770;
            }
            float _4077 = 1.0 - (in.m_3435 * _332._m16);
            float4 _3634 = out.m_3487;
            float3 _7755 = powr(fast::max((powr(fast::max(_3634.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16781 * _4077) + _16780)) + _16779, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3487.x = _7755.x;
            out.m_3487.y = _7755.y;
            out.m_3487.z = _7755.z;
            if ((_1035._m7 & 65536) != int(0u))
            {
                float3 _16832;
                do
                {
                    float _7784 = 1.0 - _4099;
                    if (_7784 <= 0.0)
                    {
                        _16832 = out.m_3487.xyz;
                        break;
                    }
                    float3 _7795 = float3(_3493._m6, 2.0);
                    float4 _7796 = _1010.sample(_1010Smplr, _7795.xy, uint(rint(_7795.z)));
                    float3x3 _7808 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz));
                    float3 _7815 = _7808 * reflect(-_3498, _16789);
                    float _7895 = _7815.z;
                    float _7921 = fast::max(dot(_7815, _332._m31.xyz), 0.0);
                    float _7925 = 1.0 - abs(_7895);
                    float _16829;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16829 = 0.0;
                            break;
                        }
                        float3 _7980 = fast::normalize(_7815);
                        float _7982 = _7980.z;
                        float _16828;
                        if (_7982 > 0.0)
                        {
                            float3 _8046 = -(_7808 * _332._m2[3].xyz);
                            float _7986 = _8046.z;
                            _16828 = fast::clamp((fast::max(_332._m35 - _7986, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_7986, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_7982 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16828 = 1.0;
                        }
                        _16829 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _7982))) * mix(_16828, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _16831;
                    _16831 = float3(0.0);
                    for (int _16830 = 0; _16830 < _332._m27; )
                    {
                        float3 _8110 = (_332._m29[_16830]._m1.xyz * _332._m29[_16830]._m1.w) * _332._m13;
                        _16831 += (powr(fast::max(mix(float3(dot(_8110, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8110, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16830]._m0.z, 0.0));
                        _16830++;
                        continue;
                    }
                    float3 _7832 = mix(_16831 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_905.sample(_905Smplr, float3(-_7815.x, _7815.y, _7895), level(fast::clamp(7.0 - log2(_16785.w + 1.0), 0.0, 6.0))).xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_7921 * _7921) * _7921) * _7921) * _7925) * _7925) + (0.5 * powr(_7921, 64.0)))), _332._m6.xyz, float3(fast::max(_16829, _332._m6.w * _332._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7895)));
                    float _7845 = 1.0 - fast::clamp(dot(_16789, _3498), 0.0, 1.0);
                    float _7848 = _7845 * _7845;
                    _16832 = powr(fast::max(powr(fast::max(out.m_3487.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_16785.xyz + ((float3(1.0) - _16785.xyz) * ((_7848 * _7848) * _7845))) * mix(float3(dot(_7832, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7832, float3(0.1500000059604644775390625))) * powr(_7796.w, 4.0)) * _4077) * _7784), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3487.x = _16832.x;
                out.m_3487.y = _16832.y;
                out.m_3487.z = _16832.z;
            }
            float4 _3668 = out.m_3487;
            float _8141 = _332._m6.w * _332._m34;
            float3 _8215 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
            float3 _8216 = -_8215;
            float _8168 = _8216.z;
            float _8172 = fast::min(_8168, _3493._m0.z);
            float _8176 = fast::max(_8168, _3493._m0.z);
            float _8179 = _8176 - _8172;
            float _16838;
            if (_8179 > 1.0)
            {
                _16838 = ((fast::min(_8176, _332._m35) - fast::min(_8172, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_8172, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_8176, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _8179;
            }
            else
            {
                _16838 = exp((-fast::max((0.5 * (_8172 + _8176)) - _332._m35, 0.0)) / _332._m37);
            }
            float3 _3681 = mix(_3668.xyz, _332._m6.xyz, float3(_8141 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3503 * mix(_16838, 1.0, _332._m36))));
            out.m_3487.x = _3681.x;
            out.m_3487.y = _3681.y;
            out.m_3487.z = _3681.z;
            float _16843;
            do
            {
                if (_332._m6.w <= 0.0)
                {
                    _16843 = 0.0;
                    break;
                }
                float _16839;
                do
                {
                    if (_332._m28.y <= 0.0)
                    {
                        _16839 = 0.0;
                        break;
                    }
                    _16839 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_8216, _3493._m0));
                    break;
                } while(false);
                float _16842;
                do
                {
                    if (_332._m7.w <= 0.0)
                    {
                        _16842 = 0.0;
                        break;
                    }
                    float _16841;
                    _16841 = 0.0;
                    for (int _16840 = 0; _16840 < 16; )
                    {
                        float2 _8383 = mix(_8216.xy, _3493._m0.xy, float2((float(_16840) + 0.5) * 0.0625));
                        float2 _8394 = fast::min(_8383 - _332._m8.xy, _332._m8.zw - _8383);
                        _16841 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_8394.x, _8394.y)));
                        _16840++;
                        continue;
                    }
                    _16842 = 1.0 - exp(-(((_16841 * 0.375) * distance(_8216.xy, _3493._m0.xy)) / _332._m7.w));
                    break;
                } while(false);
                _16843 = _332._m6.w * fast::max(_16839, _16842);
                break;
            } while(false);
            if (_16843 > 0.0)
            {
                float4 _3697 = out.m_3487;
                float3 _8434 = fast::normalize(_3493._m0 + _8215);
                float4 _8468 = _905.sample(_905Smplr, float3(-_8434.x, _8434.yz));
                float _8491 = fast::max(dot(_8434, _332._m31.xyz), 0.0);
                float _8495 = 1.0 - abs(_8434.z);
                float _16845;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _16845 = 0.0;
                        break;
                    }
                    float3 _8550 = fast::normalize(_8434);
                    float _8552 = _8550.z;
                    float _16844;
                    if (_8552 > 0.0)
                    {
                        _16844 = fast::clamp((fast::max(_332._m35 - _8168, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8168, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8552 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16844 = 1.0;
                    }
                    _16845 = (_8141 * (1.0 - smoothstep(0.0, _332._m7.z, _8552))) * mix(_16844, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _3705 = mix(_3697.xyz, mix((_8468.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8491 * _8491) * _8491) * _8491) * _8495) * _8495) + (0.5 * powr(_8491, 64.0)))), _332._m6.xyz, float3(fast::max(_16845, _332._m6.w * _332._m30.w))), float3(_16843));
                out.m_3487.x = _3705.x;
                out.m_3487.y = _3705.y;
                out.m_3487.z = _3705.z;
            }
        }
        else
        {
            float4 _15855;
            if ((_1035._m13 & 33554432) == 33554432)
            {
                float3 _8682 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _8683 = -_8682;
                float3 _8638 = fast::normalize(_3493._m0 + _8682);
                float3 _8643 = faceforward(fast::normalize(_3493._m1), _8638, _3493._m1);
                float _8648 = fast::clamp(1.0 + dot(_8643, _8638), 0.0, 1.0);
                float3 _8651 = reflect(_8638, _8643);
                float4 _8699 = _905.sample(_905Smplr, float3(-_8651.x, _8651.yz));
                float _8722 = fast::max(dot(_8651, _332._m31.xyz), 0.0);
                float _8726 = 1.0 - abs(_8651.z);
                float _15854;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _15854 = 0.0;
                        break;
                    }
                    float3 _8781 = fast::normalize(_8651);
                    float _8783 = _8781.z;
                    float _15853;
                    if (_8783 > 0.0)
                    {
                        float _8787 = _8683.z;
                        _15853 = fast::clamp((fast::max(_332._m35 - _8787, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8787, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8783 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15853 = 1.0;
                    }
                    _15854 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _8783))) * mix(_15853, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _8710 = mix((_8699.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8722 * _8722) * _8722) * _8722) * _8726) * _8726) + (0.5 * powr(_8722, 64.0)))), _332._m6.xyz, float3(fast::max(_15854, _332._m6.w * _332._m30.w)));
                _15855 = float4(_8710, mix(0.07999999821186065673828125, 1.0, (((_8648 * _8648) * _8648) * _8648) * _8648)) * _3493._m8;
            }
            else
            {
                float4 _15852;
                do
                {
                    if ((_1035._m13 & 2048) == 2048)
                    {
                        _15852 = mix(_1141.sample(_1141Smplr, _3493._m6), _1145.sample(_1145Smplr, _3493._m6), float4(_1035._m20));
                        break;
                    }
                    _15852 = _1141.sample(_1141Smplr, _3493._m6);
                    break;
                } while(false);
                _15855 = _15852 * _3493._m8;
            }
            float4 _15858;
            if (_332._m26 == 2)
            {
                float3 _15856;
                do
                {
                    int3 _8945 = clamp(int3(floor(((_3493._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _8972 = (((((_8945.z * int(_332._m5._m3.y)) + _8945.y) * int(_332._m5._m3.x)) + _8945.x) * 2) + 1;
                    if (_1349._m0[_8972] < 3)
                    {
                        _15856 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1349._m0[_8972] < 6)
                        {
                            _15856 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1349._m0[_8972] < 9)
                            {
                                _15856 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15856 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8894 = _15856 * (0.5 + dot(_15855.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15557 = _15855;
                _15557.x = _8894.x;
                _15557.y = _8894.y;
                _15557.z = _8894.z;
                _15858 = _15557;
            }
            else
            {
                _15858 = _15855;
            }
            out.m_3487 = _15858;
            if ((_1035._m13 & 65536) == 65536)
            {
                float _9009 = fast::clamp((_3503 - _332._m17) * 0.0078125, 0.0, 1.0);
                float3 _16050;
                float3 _16051;
                float3 _16056;
                if (_9009 < 1.0)
                {
                    float4 _15978;
                    float3 _15979;
                    if ((_1035._m13 & 131072) == 131072)
                    {
                        _15979 = fast::normalize(_3493._m3);
                        _15978 = float4(_15858.xyz, powr(1.0 + _1035._m10, 4.0));
                    }
                    else
                    {
                        float3 _9141 = float3(_3493._m6, 1.0);
                        float3 _9152 = float3(_1035._m9, _1035._m9, 1.0);
                        float3 _9175 = float3(_3493._m6, 2.0);
                        float4 _9176 = _1010.sample(_1010Smplr, _9175.xy, uint(rint(_9175.z)));
                        float2 _9197;
                        _9197.x = _1010.calculate_clamped_lod(_1010Smplr, _3493._m6);
                        _9197.y = _1010.calculate_unclamped_lod(_1010Smplr, _3493._m6);
                        float _9219 = powr(1.0 + (_1035._m10 * _9176.w), 4.0);
                        _15979 = fast::normalize(float3x3(_3493._m4, _3493._m5, _3493._m3) * (((_1010.sample(_1010Smplr, _9141.xy, uint(rint(_9141.z))).xyz * 2.0) - float3(1.0)) * _9152));
                        _15978 = float4(_9176.xyz, _9219 * fast::min(1.0 / (1.0 + (_9219 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _9141.xy, uint(rint(_9141.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9152), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9219 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _9141.xy, uint(rint(_9141.z)), level(fast::max(1.0, _9197.x))).xyz * 2.0) - float3(1.0)) * _9152), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9275 = powr(fast::max(_15978.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9128 = _9275.x;
                    float4 _15564;
                    _15564.x = _9128;
                    float _9130 = _9275.y;
                    _15564.y = _9130;
                    float _9132 = _9275.z;
                    _15564.z = _9132;
                    float _9283 = fract(sin(dot(_3493._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9021 = sin(_9283);
                    float _9023 = cos(_9283);
                    float3 _9398 = fast::normalize(_3493._m1);
                    float _9419 = 0.5 * _9398.z;
                    float4 _9457 = _1438.sample(_1438Smplr, _3493._m7);
                    float4 _9464 = _1438.sample(_1438Smplr, _3493._m7);
                    float _9429 = fast::max(0.25, _9457.y) * (1.0 - (_9464.x * _332._m16));
                    float3 _15981;
                    _15981 = float3(0.0);
                    for (int _15980 = 0; _15980 < _332._m27; )
                    {
                        float3 _9517 = (_332._m29[_15980]._m1.xyz * _332._m29[_15980]._m1.w) * _332._m13;
                        _15981 += (powr(fast::max(mix(float3(dot(_9517, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9517, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_15980]._m0.z, 0.0));
                        _15980++;
                        continue;
                    }
                    float3 _9452 = (powr(fast::max((powr(float3(2.0) + _905.sample(_905Smplr, _9398, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _9429, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9419)) + (((_15981 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9429), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9419));
                    float3 _15993;
                    float3 _15996;
                    if (_332._m23 == 0)
                    {
                        int3 _9558 = clamp(int3(floor(((_3493._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                        int _9579 = ((((_9558.z * int(_332._m5._m3.y)) + _9558.y) * int(_332._m5._m3.x)) + _9558.x) * 2;
                        int _9585 = _9579 + 1;
                        float3 _15994;
                        float3 _15997;
                        _15997 = float3(0.0);
                        _15994 = float3(0.0);
                        float3 _16615;
                        float3 _16616;
                        for (int _15982 = 0; _15982 < _1349._m0[_9585]; _15997 = _16616, _15994 = _16615, _15982++)
                        {
                            int _9328 = _1349._m0[_9579] + _15982;
                            do
                            {
                                float3 _9623 = _2861._m1[_1366._m0[_9328]]._m0.xyz - _3493._m0;
                                float _9632 = fast::clamp(1.0 - (length(_9623) / _2861._m1[_1366._m0[_9328]]._m0.w), 0.0, 1.0);
                                if (_9632 <= 0.0)
                                {
                                    _16616 = _15997;
                                    _16615 = _15994;
                                    break;
                                }
                                float3 _9646 = fast::normalize(_332._m2 * float4(_9623, 0.0)).xyz;
                                float _9661 = dot(_9646, _15979);
                                float _16463;
                                if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                                {
                                    _16463 = abs(_9661);
                                }
                                else
                                {
                                    _16463 = fast::max(0.0, _9661);
                                }
                                if ((_9632 * _16463) <= 0.0)
                                {
                                    _16616 = _15997;
                                    _16615 = _15994;
                                    break;
                                }
                                float3 _9734 = (_2861._m1[_1366._m0[_9328]]._m1.xyz * _2861._m1[_1366._m0[_9328]]._m1.w) * _332._m13;
                                float3 _9747 = powr(fast::max(mix(float3(dot(_9734, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9734, float3(_332._m14)) * _9632, float3(0.0)), float3(2.2000000476837158203125));
                                float _16521;
                                do
                                {
                                    if (_2861._m1[_1366._m0[_9328]]._m2.x < 0.0)
                                    {
                                        _16521 = 1.0;
                                        break;
                                    }
                                    float2 _9810 = float2(int2(_2162.get_width(), _2162.get_height()));
                                    float2 _9817 = _2861._m1[_1366._m0[_9328]]._m2 / _9810;
                                    float3 _9827 = _3493._m0 - _2861._m1[_1366._m0[_9328]]._m0.xyz;
                                    float _9839 = ((_2861._m1[_1366._m0[_9328]]._m0.w * 3.0) * (length(_9827) / _2861._m1[_1366._m0[_9328]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9861 = (_3493._m0 + ((_3493._m1 * _9839) * (1.0 - fast::max(dot(_3493._m1, fast::normalize(-_9827)), 0.0)))) - _2861._m1[_1366._m0[_9328]]._m0.xyz;
                                    float _9867 = length(_9861) / _2861._m1[_1366._m0[_9328]]._m0.w;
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
                                    int _16466;
                                    if (_10011)
                                    {
                                        _16466 = (_9861.x > 0.0) ? 0 : 1;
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
                                        int _16468;
                                        if (_10045)
                                        {
                                            _16468 = (_9861.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16468 = (_9861.z > 0.0) ? 4 : 5;
                                        }
                                        _16466 = _16468;
                                    }
                                    float3 _16471;
                                    float3 _16476;
                                    if (_16466 == 0)
                                    {
                                        _16476 = float3(0.0, -1.0, 0.0);
                                        _16471 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16472;
                                        float3 _16477;
                                        if (_16466 == 1)
                                        {
                                            _16477 = float3(0.0, -1.0, 0.0);
                                            _16472 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16473;
                                            float3 _16478;
                                            if (_16466 == 2)
                                            {
                                                _16478 = float3(0.0, 0.0, 1.0);
                                                _16473 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10109 = _16466 == 3;
                                                float3 _16474;
                                                if (_10109)
                                                {
                                                    _16474 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16474 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16466 == 4));
                                                }
                                                _16478 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10109));
                                                _16473 = _16474;
                                            }
                                            _16477 = _16478;
                                            _16472 = _16473;
                                        }
                                        _16476 = _16477;
                                        _16471 = _16472;
                                    }
                                    float2 _9879 = float2(0.5) / _9810;
                                    float2 _9882 = _9817 + _9879;
                                    float2 _9888 = (_9817 + float2(0.03125)) - _9879;
                                    float _9895 = _9632 * fast::clamp(1.0 - (_3503 * 0.00048828125), 0.0, 1.0);
                                    int _16481;
                                    if (_9895 > 0.300000011920928955078125)
                                    {
                                        _16481 = 1;
                                    }
                                    else
                                    {
                                        _16481 = (_9895 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9908 = max(1, (_332._m18 / _16481));
                                    float _16483;
                                    _16483 = 0.0;
                                    float _9982;
                                    for (int _16482 = 0; _16482 < _9908; _16483 = _9982, _16482++)
                                    {
                                        float3 _9954 = _9861 + (((_16471 * ((_9023 * _2429[_16482].x) - (_9021 * _2429[_16482].y))) - (_16476 * ((_9021 * _2429[_16482].x) + (_9023 * _2429[_16482].y)))) * _9839);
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
                                        float _16484;
                                        float _16489;
                                        float _16494;
                                        int _16499;
                                        if (_10139)
                                        {
                                            bool _10145 = _9954.x > 0.0;
                                            float _16485;
                                            if (_10145)
                                            {
                                                _16485 = -_9954.z;
                                            }
                                            else
                                            {
                                                _16485 = _9954.z;
                                            }
                                            _16499 = _10145 ? 0 : 1;
                                            _16494 = _10128;
                                            _16489 = -_9954.y;
                                            _16484 = _16485;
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
                                            float _16486;
                                            float _16491;
                                            float _16496;
                                            int _16501;
                                            if (_10173)
                                            {
                                                bool _10179 = _9954.y > 0.0;
                                                float _16492;
                                                if (_10179)
                                                {
                                                    _16492 = _9954.z;
                                                }
                                                else
                                                {
                                                    _16492 = -_9954.z;
                                                }
                                                _16501 = _10179 ? 2 : 3;
                                                _16496 = _10130;
                                                _16491 = _16492;
                                                _16486 = _9954.x;
                                            }
                                            else
                                            {
                                                bool _10197 = _9954.z > 0.0;
                                                float _16488;
                                                if (_10197)
                                                {
                                                    _16488 = _9954.x;
                                                }
                                                else
                                                {
                                                    _16488 = -_9954.x;
                                                }
                                                _16501 = _10197 ? 4 : 5;
                                                _16496 = _10126.z;
                                                _16491 = -_9954.y;
                                                _16486 = _16488;
                                            }
                                            _16499 = _16501;
                                            _16494 = _16496;
                                            _16489 = _16491;
                                            _16484 = _16486;
                                        }
                                        float2 _10222 = (float2(_16484, _16489) / float2(2.0 * _16494)) + float2(0.5);
                                        _10222.y = 1.0 - _10222.y;
                                        float3 _9978 = float3(fast::clamp(_9817 + (_10222 * float2(0.03125)), _9882, _9888), _9867);
                                        float _16504;
                                        do
                                        {
                                            if (_16499 == 0)
                                            {
                                                _16504 = _2162.sample_compare(_2162Smplr, _9978.xy, _9867);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16499 == 1)
                                                {
                                                    _16504 = _2173.sample_compare(_2173Smplr, _9978.xy, _9867);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16499 == 2)
                                                    {
                                                        _16504 = _2184.sample_compare(_2184Smplr, _9978.xy, _9867);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16499 == 3)
                                                        {
                                                            _16504 = _2195.sample_compare(_2195Smplr, _9978.xy, _9867);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16499 == 4)
                                                            {
                                                                _16504 = _2206.sample_compare(_2206Smplr, _9978.xy, _9867);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16504 = _2213.sample_compare(_2213Smplr, _9978.xy, _9867);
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
                                        _9982 = _16483 + _16504;
                                    }
                                    _16521 = _16483 / float(_9908);
                                    break;
                                } while(false);
                                if (_16521 <= 0.0)
                                {
                                    _16616 = _15997;
                                    _16615 = _15994;
                                    break;
                                }
                                float3 _10293 = fast::normalize(_9646 + _3498);
                                float _10304 = 1.0 - fast::clamp(dot(_10293, _3498), 0.0, 1.0);
                                float _10307 = _10304 * _10304;
                                _16616 = _15997 + ((_9747 * _16463) * _16521);
                                _16615 = _15994 + (((_9747 * _16521) * (_15564.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9128, fast::max(_9130, _9132)), 0.0, 1.0)) - _15564.xyz) * ((_10307 * _10307) * _10304)))) * ((((_15978.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_10293, _15979)), _15978.w)) * _16463));
                                break;
                            } while(false);
                        }
                        _15996 = _15997;
                        _15993 = _15994;
                    }
                    else
                    {
                        _15996 = float3(0.0);
                        _15993 = float3(0.0);
                    }
                    float3 _15992;
                    float3 _15995;
                    _15995 = _15996;
                    _15992 = _15993;
                    spvUnsafeArray<uint4, 4> _9296;
                    float3 _17346;
                    float3 _17347;
                    for (int _15983 = 0; _15983 < _2891._m0; _15995 = _17347, _15992 = _17346, _15983++)
                    {
                        _9296[0] = _2898._m0[0u];
                        _9296[1] = _2898._m0[1u];
                        _9296[2] = _2898._m0[2u];
                        _9296[3] = _2898._m0[3u];
                        if ((_9296[_15983 >> 7][(_15983 >> 5) & 3] & (1u << uint(_15983 & 31))) != 0u)
                        {
                            float3 _16435;
                            float3 _16436;
                            do
                            {
                                float3 _10392 = _2891._m1[_15983]._m0.xyz - _3493._m0;
                                float _10401 = fast::clamp(1.0 - (length(_10392) / _2891._m1[_15983]._m0.w), 0.0, 1.0);
                                if (_10401 <= 0.0)
                                {
                                    _16436 = _15995;
                                    _16435 = _15992;
                                    break;
                                }
                                float3 _10415 = fast::normalize(_332._m2 * float4(_10392, 0.0)).xyz;
                                float _10430 = dot(_10415, _15979);
                                float _16283;
                                if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                                {
                                    _16283 = abs(_10430);
                                }
                                else
                                {
                                    _16283 = fast::max(0.0, _10430);
                                }
                                if ((_10401 * _16283) <= 0.0)
                                {
                                    _16436 = _15995;
                                    _16435 = _15992;
                                    break;
                                }
                                float3 _10503 = (_2891._m1[_15983]._m1.xyz * _2891._m1[_15983]._m1.w) * _332._m13;
                                float3 _10516 = powr(fast::max(mix(float3(dot(_10503, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10503, float3(_332._m14)) * _10401, float3(0.0)), float3(2.2000000476837158203125));
                                float _16341;
                                do
                                {
                                    if (_2891._m1[_15983]._m2.x < 0.0)
                                    {
                                        _16341 = 1.0;
                                        break;
                                    }
                                    float2 _10579 = float2(int2(_2162.get_width(), _2162.get_height()));
                                    float2 _10586 = _2891._m1[_15983]._m2 / _10579;
                                    float3 _10596 = _3493._m0 - _2891._m1[_15983]._m0.xyz;
                                    float _10608 = ((_2891._m1[_15983]._m0.w * 3.0) * (length(_10596) / _2891._m1[_15983]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10630 = (_3493._m0 + ((_3493._m1 * _10608) * (1.0 - fast::max(dot(_3493._m1, fast::normalize(-_10596)), 0.0)))) - _2891._m1[_15983]._m0.xyz;
                                    float _10636 = length(_10630) / _2891._m1[_15983]._m0.w;
                                    float3 _10767 = abs(_10630);
                                    float _10769 = _10767.x;
                                    float _10771 = _10767.y;
                                    bool _10772 = _10769 >= _10771;
                                    bool _10780;
                                    if (_10772)
                                    {
                                        _10780 = _10769 >= _10767.z;
                                    }
                                    else
                                    {
                                        _10780 = _10772;
                                    }
                                    int _16286;
                                    if (_10780)
                                    {
                                        _16286 = (_10630.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10806 = _10771 >= _10769;
                                        bool _10814;
                                        if (_10806)
                                        {
                                            _10814 = _10771 >= _10767.z;
                                        }
                                        else
                                        {
                                            _10814 = _10806;
                                        }
                                        int _16288;
                                        if (_10814)
                                        {
                                            _16288 = (_10630.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16288 = (_10630.z > 0.0) ? 4 : 5;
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
                                                bool _10878 = _16286 == 3;
                                                float3 _16294;
                                                if (_10878)
                                                {
                                                    _16294 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16294 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16286 == 4));
                                                }
                                                _16298 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10878));
                                                _16293 = _16294;
                                            }
                                            _16297 = _16298;
                                            _16292 = _16293;
                                        }
                                        _16296 = _16297;
                                        _16291 = _16292;
                                    }
                                    float2 _10648 = float2(0.5) / _10579;
                                    float2 _10651 = _10586 + _10648;
                                    float2 _10657 = (_10586 + float2(0.03125)) - _10648;
                                    float _10664 = _10401 * fast::clamp(1.0 - (_3503 * 0.00048828125), 0.0, 1.0);
                                    int _16301;
                                    if (_10664 > 0.300000011920928955078125)
                                    {
                                        _16301 = 1;
                                    }
                                    else
                                    {
                                        _16301 = (_10664 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10677 = max(1, (_332._m18 / _16301));
                                    float _16303;
                                    _16303 = 0.0;
                                    float _10751;
                                    for (int _16302 = 0; _16302 < _10677; _16303 = _10751, _16302++)
                                    {
                                        float3 _10723 = _10630 + (((_16291 * ((_9023 * _2429[_16302].x) - (_9021 * _2429[_16302].y))) - (_16296 * ((_9021 * _2429[_16302].x) + (_9023 * _2429[_16302].y)))) * _10608);
                                        float3 _10895 = abs(_10723);
                                        float _10897 = _10895.x;
                                        float _10899 = _10895.y;
                                        bool _10900 = _10897 >= _10899;
                                        bool _10908;
                                        if (_10900)
                                        {
                                            _10908 = _10897 >= _10895.z;
                                        }
                                        else
                                        {
                                            _10908 = _10900;
                                        }
                                        float _16304;
                                        float _16309;
                                        float _16314;
                                        int _16319;
                                        if (_10908)
                                        {
                                            bool _10914 = _10723.x > 0.0;
                                            float _16305;
                                            if (_10914)
                                            {
                                                _16305 = -_10723.z;
                                            }
                                            else
                                            {
                                                _16305 = _10723.z;
                                            }
                                            _16319 = _10914 ? 0 : 1;
                                            _16314 = _10897;
                                            _16309 = -_10723.y;
                                            _16304 = _16305;
                                        }
                                        else
                                        {
                                            bool _10934 = _10899 >= _10897;
                                            bool _10942;
                                            if (_10934)
                                            {
                                                _10942 = _10899 >= _10895.z;
                                            }
                                            else
                                            {
                                                _10942 = _10934;
                                            }
                                            float _16306;
                                            float _16311;
                                            float _16316;
                                            int _16321;
                                            if (_10942)
                                            {
                                                bool _10948 = _10723.y > 0.0;
                                                float _16312;
                                                if (_10948)
                                                {
                                                    _16312 = _10723.z;
                                                }
                                                else
                                                {
                                                    _16312 = -_10723.z;
                                                }
                                                _16321 = _10948 ? 2 : 3;
                                                _16316 = _10899;
                                                _16311 = _16312;
                                                _16306 = _10723.x;
                                            }
                                            else
                                            {
                                                bool _10966 = _10723.z > 0.0;
                                                float _16308;
                                                if (_10966)
                                                {
                                                    _16308 = _10723.x;
                                                }
                                                else
                                                {
                                                    _16308 = -_10723.x;
                                                }
                                                _16321 = _10966 ? 4 : 5;
                                                _16316 = _10895.z;
                                                _16311 = -_10723.y;
                                                _16306 = _16308;
                                            }
                                            _16319 = _16321;
                                            _16314 = _16316;
                                            _16309 = _16311;
                                            _16304 = _16306;
                                        }
                                        float2 _10991 = (float2(_16304, _16309) / float2(2.0 * _16314)) + float2(0.5);
                                        _10991.y = 1.0 - _10991.y;
                                        float3 _10747 = float3(fast::clamp(_10586 + (_10991 * float2(0.03125)), _10651, _10657), _10636);
                                        float _16324;
                                        do
                                        {
                                            if (_16319 == 0)
                                            {
                                                _16324 = _2162.sample_compare(_2162Smplr, _10747.xy, _10636);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16319 == 1)
                                                {
                                                    _16324 = _2173.sample_compare(_2173Smplr, _10747.xy, _10636);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16319 == 2)
                                                    {
                                                        _16324 = _2184.sample_compare(_2184Smplr, _10747.xy, _10636);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16319 == 3)
                                                        {
                                                            _16324 = _2195.sample_compare(_2195Smplr, _10747.xy, _10636);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16319 == 4)
                                                            {
                                                                _16324 = _2206.sample_compare(_2206Smplr, _10747.xy, _10636);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16324 = _2213.sample_compare(_2213Smplr, _10747.xy, _10636);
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
                                        _10751 = _16303 + _16324;
                                    }
                                    _16341 = _16303 / float(_10677);
                                    break;
                                } while(false);
                                if (_16341 <= 0.0)
                                {
                                    _16436 = _15995;
                                    _16435 = _15992;
                                    break;
                                }
                                float3 _11062 = fast::normalize(_10415 + _3498);
                                float _11073 = 1.0 - fast::clamp(dot(_11062, _3498), 0.0, 1.0);
                                float _11076 = _11073 * _11073;
                                _16436 = _15995 + ((_10516 * _16283) * _16341);
                                _16435 = _15992 + (((_10516 * _16341) * (_15564.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9128, fast::max(_9130, _9132)), 0.0, 1.0)) - _15564.xyz) * ((_11076 * _11076) * _11073)))) * ((((_15978.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_11062, _15979)), _15978.w)) * _16283));
                                break;
                            } while(false);
                            _17347 = _16436;
                            _17346 = _16435;
                        }
                        else
                        {
                            _17347 = _15995;
                            _17346 = _15992;
                        }
                    }
                    float3 _16046;
                    do
                    {
                        float4 _11210 = _1423.sample(_1423Smplr, _3493._m7);
                        float3 _11218 = ((_11210.xyz * 2.0) - float3(1.0)) * _332._m15;
                        float _11136 = length(_11218);
                        if (_11136 == 0.0)
                        {
                            _16046 = _15995;
                            break;
                        }
                        float _11162 = _11136 * ((dot(_3493._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _11218)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11162 == 0.0)
                        {
                            _16046 = _15995;
                            break;
                        }
                        float3 _11178 = (_3493._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                        float3 _11233 = floor(_11178);
                        float3 _11236 = _11178 - _11233;
                        float3 _11244 = (_11236 * _11236) * (float3(3.0) - (_11236 * 2.0));
                        float3 _11318 = fract(_11233 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11327 = _11318 + float3(dot(_11318, _11318.yxz + float3(19.1900005340576171875)));
                        float _11329 = _11327.x;
                        float _11331 = _11327.y;
                        float _11334 = _11327.z;
                        float3 _11361 = fract((_11233 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11370 = _11361 + float3(dot(_11361, _11361.yxz + float3(19.1900005340576171875)));
                        float _11372 = _11370.x;
                        float _11374 = _11370.y;
                        float _11377 = _11370.z;
                        float _11258 = _11244.x;
                        float3 _11404 = fract((_11233 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11413 = _11404 + float3(dot(_11404, _11404.yxz + float3(19.1900005340576171875)));
                        float _11415 = _11413.x;
                        float _11417 = _11413.y;
                        float _11420 = _11413.z;
                        float3 _11447 = fract((_11233 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11456 = _11447 + float3(dot(_11447, _11447.yxz + float3(19.1900005340576171875)));
                        float _11458 = _11456.x;
                        float _11460 = _11456.y;
                        float _11463 = _11456.z;
                        float _11276 = _11244.z;
                        float3 _11490 = fract((_11233 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11499 = _11490 + float3(dot(_11490, _11490.yxz + float3(19.1900005340576171875)));
                        float _11501 = _11499.x;
                        float _11503 = _11499.y;
                        float _11506 = _11499.z;
                        float3 _11533 = fract((_11233 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11542 = _11533 + float3(dot(_11533, _11533.yxz + float3(19.1900005340576171875)));
                        float _11544 = _11542.x;
                        float _11546 = _11542.y;
                        float _11549 = _11542.z;
                        float3 _11576 = fract((_11233 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11585 = _11576 + float3(dot(_11576, _11576.yxz + float3(19.1900005340576171875)));
                        float _11587 = _11585.x;
                        float _11589 = _11585.y;
                        float _11592 = _11585.z;
                        float3 _11619 = fract((_11233 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11628 = _11619 + float3(dot(_11619, _11619.yxz + float3(19.1900005340576171875)));
                        float _11630 = _11628.x;
                        float _11632 = _11628.y;
                        float _11635 = _11628.z;
                        float _11313 = mix(mix(mix(dot(_11236, float3(-1.0) + (fract(float3((_11329 + _11331) * _11334, (_11329 + _11334) * _11331, (_11331 + _11334) * _11329)) * 2.0)), dot(_11236 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11372 + _11374) * _11377, (_11372 + _11377) * _11374, (_11374 + _11377) * _11372)) * 2.0)), _11258), mix(dot(_11236 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11415 + _11417) * _11420, (_11415 + _11420) * _11417, (_11417 + _11420) * _11415)) * 2.0)), dot(_11236 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11458 + _11460) * _11463, (_11458 + _11463) * _11460, (_11460 + _11463) * _11458)) * 2.0)), _11258), _11276), mix(mix(dot(_11236 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11501 + _11503) * _11506, (_11501 + _11506) * _11503, (_11503 + _11506) * _11501)) * 2.0)), dot(_11236 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11544 + _11546) * _11549, (_11544 + _11549) * _11546, (_11546 + _11549) * _11544)) * 2.0)), _11258), mix(dot(_11236 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11587 + _11589) * _11592, (_11587 + _11592) * _11589, (_11589 + _11592) * _11587)) * 2.0)), dot(_11236 - float3(1.0), float3(-1.0) + (fract(float3((_11630 + _11632) * _11635, (_11630 + _11635) * _11632, (_11632 + _11635) * _11630)) * 2.0)), _11258), _11276), _11244.y);
                        _16046 = _15995 + fast::max(float3(0.0), ((_9452 + _15995) * _11162) * fast::clamp(powr(1.019999980926513671875 - abs(_11313), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11681 = (_1035._m7 & 112) != int(0u);
                    bool _11685 = (_1035._m7 & 8) != int(0u);
                    bool _11688 = _1035._m13 != 0;
                    float3 _16048;
                    float3 _16049;
                    _16049 = _16046;
                    _16048 = _15992;
                    float3 _17360;
                    float3 _17361;
                    float _17506;
                    float _16196;
                    for (int _16047 = 0; _16047 < _332._m27; _16196 = _17506, _16049 = _17361, _16048 = _17360, _16047++)
                    {
                        float3 _11708 = fast::normalize(_332._m2 * float4(_332._m29[_16047]._m0.xyz, 0.0)).xyz;
                        float _11712 = dot(_11708, _15979);
                        float _16164;
                        if ((_11681 || _11685) || _11688)
                        {
                            _16164 = abs(_11712);
                        }
                        else
                        {
                            _16164 = fast::max(0.0, _11712);
                        }
                        if (_16164 <= 0.0)
                        {
                            _17506 = _16196;
                            _17361 = _16049;
                            _17360 = _16048;
                            continue;
                        }
                        float _16212;
                        if (_332._m29[_16047]._m5 > 0.0)
                        {
                            float _11828 = mix(1.0, _1617.sample(_1617Smplr, (((_3493._m0.xy + (_332._m41.xy * (_332._m41.z - _3493._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16047]._m5 * fast::clamp(1.0 - ((_3493._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                            if (_11828 <= 0.0)
                            {
                                _17506 = _16196;
                                _17361 = _16049;
                                _17360 = _16048;
                                continue;
                            }
                            _16212 = _11828;
                        }
                        else
                        {
                            _16212 = 1.0;
                        }
                        float _16191;
                        do
                        {
                            if (_332._m29[_16047]._m3 == 0)
                            {
                                _16191 = 1.0;
                                break;
                            }
                            float2 _11880 = float2(1.0) / float2(int3(_1732.get_width(), _1732.get_height(), _1732.get_array_size()).xy);
                            bool _16183;
                            float _16192;
                            int _16167 = 0;
                            for (;;)
                            {
                                if (_16167 < _332._m29[_16047]._m3)
                                {
                                    int _11963 = _16167 / 4;
                                    int _11965 = spvSMod(_16167, 4);
                                    float4 _11981 = _332._m29[_16047]._m7[_16167] * float4(_3493._m0 + (_9398 * _332._m29[_16047]._m2[_11963][_11965]), 1.0);
                                    float _11984 = _11981.x * 0.5;
                                    float _11985 = _11984 + 0.5;
                                    float _11988 = _11981.y * 0.5;
                                    float _11989 = 0.5 - _11988;
                                    float _11991 = _11981.z;
                                    float3 _11992 = float3(_11985, _11989, _11991);
                                    float _12008 = _11880.x * 2.0;
                                    float _12009 = fast::min(fast::min(_11985, _11989), fast::min(0.5 - _11984, _11988 + 0.5)) - _12008;
                                    if ((isunordered(_12009, 0.0) || _12009 < 0.0))
                                    {
                                        _16167++;
                                        continue;
                                    }
                                    float _12057 = float(_332._m29[_16047]._m4 + _16167);
                                    int _16168;
                                    float _16169;
                                    _16169 = 0.0;
                                    _16168 = -1;
                                    float _16190;
                                    for (; _16168 <= 1; _16169 = _16190, _16168++)
                                    {
                                        _16190 = _16169;
                                        for (int _16188 = -1; _16188 <= 1; )
                                        {
                                            float4 _12084 = float4(_11992.xy + (float2(float(_16168), float(_16188)) * _11880), _12057, _11991);
                                            _16190 += _1732.sample_compare(_1732Smplr, _12084.xy, uint(rint(_12084.z)), _11991);
                                            _16188++;
                                            continue;
                                        }
                                    }
                                    float _12098 = _16169 * 0.111111111938953399658203125;
                                    int _12029 = _16167 + 1;
                                    bool _12035 = _332._m29[_16047]._m6 > 0.0;
                                    float _16170;
                                    if ((_12029 == _332._m29[_16047]._m3) && _12035)
                                    {
                                        _16170 = mix(1.0, _12098, fast::clamp(_12009 / _332._m29[_16047]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16170 = _12098;
                                    }
                                    float _11905 = _12009 * 10.0;
                                    bool _11907 = _11905 < 1.0;
                                    bool _11914;
                                    if (_11907)
                                    {
                                        _11914 = _12029 < _332._m29[_16047]._m3;
                                    }
                                    else
                                    {
                                        _11914 = _11907;
                                    }
                                    float _16180;
                                    if (_11914)
                                    {
                                        float4 _12123 = _332._m29[_16047]._m7[_12029] * float4(_3493._m0 + (_9398 * _332._m29[_16047]._m2[_12029 / 4][spvSMod(_12029, 4)]), 1.0);
                                        float _12126 = _12123.x * 0.5;
                                        float _12127 = _12126 + 0.5;
                                        float _12130 = _12123.y * 0.5;
                                        float _12131 = 0.5 - _12130;
                                        float _12133 = _12123.z;
                                        float3 _12134 = float3(_12127, _12131, _12133);
                                        float _12151 = fast::min(fast::min(_12127, _12131), fast::min(0.5 - _12126, _12130 + 0.5)) - _12008;
                                        float _16181;
                                        if (_12151 >= 0.0)
                                        {
                                            float _12199 = float(_332._m29[_16047]._m4 + _12029);
                                            int _16175;
                                            float _16176;
                                            _16176 = 0.0;
                                            _16175 = -1;
                                            float _16187;
                                            for (; _16175 <= 1; _16176 = _16187, _16175++)
                                            {
                                                _16187 = _16176;
                                                for (int _16185 = -1; _16185 <= 1; )
                                                {
                                                    float4 _12226 = float4(_12134.xy + (float2(float(_16175), float(_16185)) * _11880), _12199, _12133);
                                                    _16187 += _1732.sample_compare(_1732Smplr, _12226.xy, uint(rint(_12226.z)), _12133);
                                                    _16185++;
                                                    continue;
                                                }
                                            }
                                            float _12240 = _16176 * 0.111111111938953399658203125;
                                            float _16177;
                                            if (((_16167 + 2) == _332._m29[_16047]._m3) && _12035)
                                            {
                                                _16177 = mix(1.0, _12240, fast::clamp(_12151 / _332._m29[_16047]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16177 = _12240;
                                            }
                                            _16181 = mix(_16177, _16170, _11905);
                                        }
                                        else
                                        {
                                            float _16182;
                                            if (_12035)
                                            {
                                                _16182 = mix(1.0, _16170, _11905);
                                            }
                                            else
                                            {
                                                _16182 = _16170;
                                            }
                                            _16181 = _16182;
                                        }
                                        _16180 = _16181;
                                    }
                                    else
                                    {
                                        _16180 = _16170;
                                    }
                                    _16192 = _16180;
                                    _16183 = true;
                                    break;
                                }
                                else
                                {
                                    _16192 = _16196;
                                    _16183 = false;
                                    break;
                                }
                            }
                            if (_16183)
                            {
                                _16191 = _16192;
                                break;
                            }
                            _16191 = 1.0;
                            break;
                        } while(false);
                        float _11754 = _16212 * _16191;
                        if (_11754 <= 0.0)
                        {
                            _17506 = _16191;
                            _17361 = _16049;
                            _17360 = _16048;
                            continue;
                        }
                        float3 _12260 = (_332._m29[_16047]._m1.xyz * _332._m29[_16047]._m1.w) * _332._m13;
                        float3 _12273 = powr(fast::max(mix(float3(dot(_12260, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12260, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _12288 = fast::normalize(_11708 + _3498);
                        float _12299 = 1.0 - fast::clamp(dot(_12288, _3498), 0.0, 1.0);
                        float _12302 = _12299 * _12299;
                        _17506 = _16191;
                        _17361 = _16049 + ((_12273 * _16164) * _11754);
                        _17360 = _16048 + (((_12273 * _11754) * (_15564.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9128, fast::max(_9130, _9132)), 0.0, 1.0)) - _15564.xyz) * ((_12302 * _12302) * _12299)))) * ((((_15978.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_12288, _15979)), _15978.w)) * _16164));
                    }
                    _16056 = _16048;
                    _16051 = _16049;
                    _16050 = _9452;
                }
                else
                {
                    _16056 = float3(0.0);
                    _16051 = float3(0.0);
                    _16050 = float3(0.0);
                }
                float3 _16065;
                float3 _16066;
                float3 _16067;
                if (_9009 > 0.0)
                {
                    float3 _9047 = float3(_9009);
                    bool _12368;
                    if (_3513)
                    {
                        _12368 = (_1035._m7 & 120) == 0;
                    }
                    else
                    {
                        _12368 = _3513;
                    }
                    float3 _12371 = fast::normalize(_3493._m1);
                    float3 _16053;
                    _16053 = float3(0.0);
                    float3 _17362;
                    for (int _16052 = 0; _16052 < _332._m27; _16053 = _17362, _16052++)
                    {
                        float _12384 = dot(_332._m29[_16052]._m0.xyz, _12371);
                        float _16142;
                        if (_12368)
                        {
                            _16142 = fast::max(0.0, _12384);
                        }
                        else
                        {
                            _16142 = abs(_12384);
                        }
                        if (_16142 <= 0.0)
                        {
                            _17362 = _16053;
                            continue;
                        }
                        float _16144;
                        if (_332._m29[_16052]._m5 > 0.0)
                        {
                            _16144 = mix(1.0, _1617.sample(_1617Smplr, (((_3493._m0.xy + (_332._m41.xy * (_332._m41.z - _3493._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16052]._m5 * fast::clamp(1.0 - ((_3493._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16144 = 1.0;
                        }
                        float _16157;
                        if (_16144 > 0.0)
                        {
                            float _16147;
                            do
                            {
                                int _12500 = _332._m29[_16052]._m3 - 1;
                                if (_12500 < 0)
                                {
                                    _16147 = 1.0;
                                    break;
                                }
                                float4 _12581 = _332._m29[_16052]._m7[_12500] * float4(_3493._m0 + (_12371 * _332._m29[_16052]._m2[_12500 / 4][spvSMod(_12500, 4)]), 1.0);
                                float _12584 = _12581.x * 0.5;
                                float _12585 = _12584 + 0.5;
                                float _12588 = _12581.y * 0.5;
                                float _12589 = 0.5 - _12588;
                                float _12591 = _12581.z;
                                float _12609 = fast::min(fast::min(_12585, _12589), fast::min(0.5 - _12584, _12588 + 0.5)) - ((float2(1.0) / float2(int3(_1732.get_width(), _1732.get_height(), _1732.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12609, 0.0) || _12609 < 0.0))
                                {
                                    _16147 = 1.0;
                                    break;
                                }
                                float4 _12536 = float4(_12585, _12589, float(_332._m29[_16052]._m4 + _12500), _12591);
                                float _12538 = _1732.sample_compare(_1732Smplr, _12536.xy, uint(rint(_12536.z)), _12591);
                                float _16146;
                                if (_332._m29[_16052]._m6 > 0.0)
                                {
                                    _16146 = mix(1.0, _12538, fast::clamp(_12609 / _332._m29[_16052]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16146 = _12538;
                                }
                                _16147 = _16146;
                                break;
                            } while(false);
                            _16157 = _16144 * _16147;
                        }
                        else
                        {
                            _16157 = _16144;
                        }
                        float3 _12631 = (_332._m29[_16052]._m1.xyz * _332._m29[_16052]._m1.w) * _332._m13;
                        _17362 = _16053 + ((powr(fast::max(mix(float3(dot(_12631, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12631, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16142) * _16157);
                    }
                    _16067 = mix(_16050, _3493._m9, _9047);
                    _16066 = mix(_16051, _3493._m10 + _16053, _9047);
                    _16065 = _16056 * (1.0 - _9009);
                }
                else
                {
                    _16067 = _16050;
                    _16066 = _16051;
                    _16065 = _16056;
                }
                float4 _3789 = out.m_3487;
                float3 _12665 = powr(fast::max((powr(fast::max(_3789.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16067 * (1.0 - (in.m_3435 * _332._m16))) + _16066, float3(_1035._m18))) + (_16065 * _1035._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3487.x = _12665.x;
                out.m_3487.y = _12665.y;
                out.m_3487.z = _12665.z;
            }
            if ((_1035._m13 & 262144) == 262144)
            {
                float4 _3815 = out.m_3487;
                float3 _3817 = _3815.xyz + (_15858.xyz * _1035._m19);
                out.m_3487.x = _3817.x;
                out.m_3487.y = _3817.y;
                out.m_3487.z = _3817.z;
            }
            float4 _3825 = out.m_3487;
            float4 _16140;
            do
            {
                float _12793 = _332._m6.w * _332._m34;
                float3 _12867 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _12868 = -_12867;
                float _12820 = _12868.z;
                float _12824 = fast::min(_12820, _3493._m0.z);
                float _12828 = fast::max(_12820, _3493._m0.z);
                float _12831 = _12828 - _12824;
                float _16117;
                if (_12831 > 1.0)
                {
                    _16117 = ((fast::min(_12828, _332._m35) - fast::min(_12824, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_12824, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_12828, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _12831;
                }
                else
                {
                    _16117 = exp((-fast::max((0.5 * (_12824 + _12828)) - _332._m35, 0.0)) / _332._m37);
                }
                float _12807 = _12793 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3503 * mix(_16117, 1.0, _332._m36));
                float _16122;
                do
                {
                    if (_332._m6.w <= 0.0)
                    {
                        _16122 = 0.0;
                        break;
                    }
                    float _16118;
                    do
                    {
                        if (_332._m28.y <= 0.0)
                        {
                            _16118 = 0.0;
                            break;
                        }
                        _16118 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_12868, _3493._m0));
                        break;
                    } while(false);
                    float _16121;
                    do
                    {
                        if (_332._m7.w <= 0.0)
                        {
                            _16121 = 0.0;
                            break;
                        }
                        float _16120;
                        _16120 = 0.0;
                        for (int _16119 = 0; _16119 < 16; )
                        {
                            float2 _13035 = mix(_12868.xy, _3493._m0.xy, float2((float(_16119) + 0.5) * 0.0625));
                            float2 _13046 = fast::min(_13035 - _332._m8.xy, _332._m8.zw - _13035);
                            _16120 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_13046.x, _13046.y)));
                            _16119++;
                            continue;
                        }
                        _16121 = 1.0 - exp(-(((_16120 * 0.375) * distance(_12868.xy, _3493._m0.xy)) / _332._m7.w));
                        break;
                    } while(false);
                    _16122 = _332._m6.w * fast::max(_16118, _16121);
                    break;
                } while(false);
                float _16129;
                if ((_1035._m13 & 16777216) == 16777216)
                {
                    _16129 = 1.0 - smoothstep(_1035._m23, _1035._m24, _3503);
                }
                else
                {
                    _16129 = 1.0;
                }
                if ((_1035._m13 & 67108864) == 67108864)
                {
                    float3 _12707 = mix(_3825.xyz, _332._m6.xyz, float3(_12807));
                    float4 _15809;
                    _15809.x = _12707.x;
                    _15809.y = _12707.y;
                    _15809.z = _12707.z;
                    float3 _13086 = fast::normalize(_3493._m0 + _12867);
                    float4 _13120 = _905.sample(_905Smplr, float3(-_13086.x, _13086.yz));
                    float _13143 = fast::max(dot(_13086, _332._m31.xyz), 0.0);
                    float _13147 = 1.0 - abs(_13086.z);
                    float _16135;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16135 = 0.0;
                            break;
                        }
                        float3 _13202 = fast::normalize(_13086);
                        float _13204 = _13202.z;
                        float _16134;
                        if (_13204 > 0.0)
                        {
                            _16134 = fast::clamp((fast::max(_332._m35 - _12820, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12820, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_13204 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16134 = 1.0;
                        }
                        _16135 = (_12793 * (1.0 - smoothstep(0.0, _332._m7.z, _13204))) * mix(_16134, 1.0, _332._m36);
                        break;
                    } while(false);
                    _16140 = float4(mix(_15809.xyz, mix((_13120.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_13143 * _13143) * _13143) * _13143) * _13147) * _13147) + (0.5 * powr(_13143, 64.0)))), _332._m6.xyz, float3(fast::max(_16135, _332._m6.w * _332._m30.w))), float3(_16122)), _3825.w * _16129);
                    break;
                }
                float4 _16141;
                if (_1035._m25 < 0.0)
                {
                    float3 _12744 = mix(_3825.xyz, _332._m6.xyz, float3(_12807));
                    float4 _15831 = _3825;
                    _15831.x = _12744.x;
                    _15831.y = _12744.y;
                    _15831.z = _12744.z;
                    float3 _13287 = fast::normalize(_3493._m0 + _12867);
                    float4 _13321 = _905.sample(_905Smplr, float3(-_13287.x, _13287.yz));
                    float _13344 = fast::max(dot(_13287, _332._m31.xyz), 0.0);
                    float _13348 = 1.0 - abs(_13287.z);
                    float _16131;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16131 = 0.0;
                            break;
                        }
                        float3 _13403 = fast::normalize(_13287);
                        float _13405 = _13403.z;
                        float _16130;
                        if (_13405 > 0.0)
                        {
                            _16130 = fast::clamp((fast::max(_332._m35 - _12820, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12820, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_13405 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16130 = 1.0;
                        }
                        _16131 = (_12793 * (1.0 - smoothstep(0.0, _332._m7.z, _13405))) * mix(_16130, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _12757 = mix(_15831.xyz, mix((_13321.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_13344 * _13344) * _13344) * _13344) * _13348) * _13348) + (0.5 * powr(_13344, 64.0)))), _332._m6.xyz, float3(fast::max(_16131, _332._m6.w * _332._m30.w))), float3(_16122));
                    float4 _15844 = _15831;
                    _15844.x = _12757.x;
                    _15844.y = _12757.y;
                    _15844.z = _12757.z;
                    _16141 = _15844;
                }
                else
                {
                    _16141 = mix(float4(_1035._m25, _1035._m25, _1035._m25, _1035._m26), _3825, float4(((1.0 - _12807) * (1.0 - _16122)) * _16129));
                }
                _16140 = _16141;
                break;
            } while(false);
            out.m_3487 = _16140;
        }
        if (_332._m26 == 1)
        {
            float3 _16846;
            do
            {
                int3 _13532 = clamp(int3(floor(((_3493._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                int _13559 = (((((_13532.z * int(_332._m5._m3.y)) + _13532.y) * int(_332._m5._m3.x)) + _13532.x) * 2) + 1;
                if (_1349._m0[_13559] < 3)
                {
                    _16846 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1349._m0[_13559] < 6)
                    {
                        _16846 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1349._m0[_13559] < 9)
                        {
                            _16846 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16846 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3487.x = _16846.x;
            out.m_3487.y = _16846.y;
            out.m_3487.z = _16846.z;
        }
        break;
    } while(false);
    return out;
}


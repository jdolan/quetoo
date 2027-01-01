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

struct _326
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _331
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

struct _333
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _326 _m5;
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
    _331 _m29[2];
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

struct _1045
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

struct _1369
{
    int _m0[1];
};

struct _1386
{
    int _m0[1];
};

struct _2932
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2934
{
    int _m0;
    _2932 _m1[1];
};

struct _2964
{
    int _m0;
    _2932 _m1[1];
};

struct _2971
{
    uint4 _m0[4];
    float _m1;
};

constant float _16357 = {};
constant float3 _16364 = {};
constant float4 _16383 = {};
constant float4 _18236 = {};

constant spvUnsafeArray<float2, 16> _2451 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3523 [[color(0)]];
    float m_3512 [[color(1)]];
};

struct main0_in
{
    float3 m_3529_m0 [[user(locn0)]];
    float3 m_3529_m1 [[user(locn1)]];
    float3 m_3529_m2 [[user(locn2)]];
    float3 m_3529_m3 [[user(locn3)]];
    float3 m_3529_m4 [[user(locn4)]];
    float3 m_3529_m5 [[user(locn5)]];
    float2 m_3529_m6 [[user(locn6)]];
    float3 m_3529_m7 [[user(locn7)]];
    float4 m_3529_m8 [[user(locn8)]];
    float3 m_3529_m9 [[user(locn9)]];
    float3 m_3529_m10 [[user(locn10)]];
    float m_3529_m11 [[user(locn11)]];
    float m_3501 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2971& _2973 [[buffer(1)]], constant _1045& _1047 [[buffer(2)]], const device _2934& _2936 [[buffer(3)]], const device _2964& _2966 [[buffer(4)]], const device _1369& _1371 [[buffer(5)]], const device _1386& _1388 [[buffer(6)]], texture2d_array<float> _1022 [[texture(0)]], depth2d<float> _2184 [[texture(1)]], depth2d<float> _2195 [[texture(2)]], depth2d<float> _2206 [[texture(3)]], depth2d<float> _2217 [[texture(4)]], depth2d<float> _2228 [[texture(5)]], depth2d<float> _2235 [[texture(6)]], texture3d<float> _1445 [[texture(7)]], texture3d<float> _1460 [[texture(8)]], texturecube<float> _917 [[texture(9)]], texture2d<float> _1163 [[texture(10)]], texture2d<float> _1167 [[texture(11)]], depth2d_array<float> _1754 [[texture(12)]], texture2d<float> _1639 [[texture(13)]], sampler _1022Smplr [[sampler(0)]], sampler _2184Smplr [[sampler(1)]], sampler _2195Smplr [[sampler(2)]], sampler _2206Smplr [[sampler(3)]], sampler _2217Smplr [[sampler(4)]], sampler _2228Smplr [[sampler(5)]], sampler _2235Smplr [[sampler(6)]], sampler _1445Smplr [[sampler(7)]], sampler _1460Smplr [[sampler(8)]], sampler _917Smplr [[sampler(9)]], sampler _1163Smplr [[sampler(10)]], sampler _1167Smplr [[sampler(11)]], sampler _1754Smplr [[sampler(12)]], sampler _1639Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3529 = {};
    _3529._m0 = in.m_3529_m0;
    _3529._m1 = in.m_3529_m1;
    _3529._m2 = in.m_3529_m2;
    _3529._m3 = in.m_3529_m3;
    _3529._m4 = in.m_3529_m4;
    _3529._m5 = in.m_3529_m5;
    _3529._m6 = in.m_3529_m6;
    _3529._m7 = in.m_3529_m7;
    _3529._m8 = in.m_3529_m8;
    _3529._m9 = in.m_3529_m9;
    _3529._m10 = in.m_3529_m10;
    _3529._m11 = in.m_3529_m11;
    do
    {
        out.m_3512 = gl_FragCoord.z;
        if (_335._m25 != 0)
        {
            out.m_3523 = float4(1.0);
            break;
        }
        float3 _3534 = fast::normalize(-_3529._m2);
        float _3539 = length(_3529._m2);
        bool _3549 = _1047._m13 == 0;
        if (_3549)
        {
            float3 _3976 = float3(_3529._m6, 0.0);
            float4 _3977 = _1022.sample(_1022Smplr, _3976.xy, uint(rint(_3976.z)));
            float4 _17104;
            do
            {
                if (int3(_1022.get_width(), _1022.get_height(), _1022.get_array_size()).z < 4)
                {
                    _17104 = float4(0.0);
                    break;
                }
                float3 _3994 = float3(_3529._m6, 3.0);
                _17104 = _1022.sample(_1022Smplr, _3994.xy, uint(rint(_3994.z)));
                break;
            } while(false);
            float3 _3569 = _3977.xyz * (1.0 - _17104.w);
            _3977.x = _3569.x;
            _3977.y = _3569.y;
            _3977.z = _3569.z;
            float3 _3589 = _3977.xyz + ((_1047._m32[0] * _17104.x).xyz * _17104.w);
            float4 _15738 = _3977;
            _15738.x = _3589.x;
            _15738.y = _3589.y;
            _15738.z = _3589.z;
            float3 _3608 = _15738.xyz + ((_1047._m32[1] * _17104.y).xyz * _17104.w);
            float4 _15746 = _15738;
            _15746.x = _3608.x;
            _15746.y = _3608.y;
            _15746.z = _3608.z;
            float3 _3627 = _15746.xyz + ((_1047._m32[2] * _17104.z).xyz * _17104.w);
            float4 _15754 = _15746;
            _15754.x = _3627.x;
            _15754.y = _3627.y;
            _15754.z = _3627.z;
            float4 _17108;
            if (_335._m26 == 2)
            {
                float3 _17106;
                do
                {
                    int3 _4057 = clamp(int3(floor(((_3529._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4084 = (((((_4057.z * int(_335._m5._m3.y)) + _4057.y) * int(_335._m5._m3.x)) + _4057.x) * 2) + 1;
                    if (_1371._m0[_4084] < 3)
                    {
                        _17106 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1371._m0[_4084] < 6)
                        {
                            _17106 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1371._m0[_4084] < 9)
                            {
                                _17106 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17106 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4006 = _17106 * (0.5 + dot(_15754.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15763 = _15754;
                _15763.x = _4006.x;
                _15763.y = _4006.y;
                _15763.z = _4006.z;
                _17108 = _15763;
            }
            else
            {
                _17108 = _15754;
            }
            out.m_3523 = _17108 * _3529._m8;
            float _4121 = fast::clamp((_3539 - _335._m17) * 0.0078125, 0.0, 1.0);
            float3 _17226;
            float3 _17227;
            float3 _17232;
            float4 _17247;
            float3 _17251;
            if (_4121 < 1.0)
            {
                float4 _17154;
                float3 _17155;
                if ((_1047._m13 & 131072) == 131072)
                {
                    float _4198 = powr(1.0 + _1047._m10, 4.0);
                    _17155 = fast::normalize(_3529._m3);
                    _17154 = float4(_17108.xyz * powr(8.0 / (_4198 + 2.0), 0.4545454680919647216796875), _4198);
                }
                else
                {
                    float3 _4260 = float3(_3529._m6, 1.0);
                    float3 _4271 = float3(_1047._m9, _1047._m9, 1.0);
                    float3 _4298 = float3(_3529._m6, 2.0);
                    float4 _4299 = _1022.sample(_1022Smplr, _4298.xy, uint(rint(_4298.z)));
                    float2 _4308;
                    _4308.x = _1022.calculate_clamped_lod(_1022Smplr, _3529._m6);
                    _4308.y = _1022.calculate_unclamped_lod(_1022Smplr, _3529._m6);
                    float3 _4319 = (_1022.sample(_1022Smplr, _4260.xy, uint(rint(_4260.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _4331 = (_1022.sample(_1022Smplr, _4260.xy, uint(rint(_4260.z)), level(fast::max(1.0, _4308.x))).xyz * 2.0) - float3(1.0);
                    float _4369 = length(_4319);
                    float _4375 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _4308.x, 0.0, 1.0);
                    float _4392 = length(_4331);
                    float _4348 = powr(1.0 + (_1047._m10 * _4299.w), 4.0);
                    _17155 = fast::normalize(float3x3(_3529._m4, _3529._m5, _3529._m3) * (((_1022.sample(_1022Smplr, _4260.xy, uint(rint(_4260.z))).xyz * 2.0) - float3(1.0)) * _4271));
                    _17154 = float4(_4299.xyz, _4348 * fast::min(1.0 / (1.0 + (_4348 * ((1.0 / fast::clamp(length((_4319 * (fast::min(_4369 + _4375, fast::max(_4369, 1.0)) / _4369)) * _4271), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4348 * ((1.0 / fast::clamp(length((_4331 * (fast::min(_4392 + _4375, fast::max(_4392, 1.0)) / _4392)) * _4271), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4450 = powr(fast::max(_17154.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4247 = _4450.x;
                float4 _15770 = _17154;
                _15770.x = _4247;
                float _4249 = _4450.y;
                _15770.y = _4249;
                float _4251 = _4450.z;
                _15770.z = _4251;
                float _4458 = fract(sin(dot(_3529._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4133 = sin(_4458);
                float _4135 = cos(_4458);
                float3 _4573 = fast::normalize(_3529._m1);
                float _4594 = 0.5 * _4573.z;
                float4 _4632 = _1460.sample(_1460Smplr, _3529._m7);
                float4 _4639 = _1460.sample(_1460Smplr, _3529._m7);
                float _4604 = fast::max(0.25, _4632.y) * (1.0 - (_4639.x * _335._m16));
                float3 _17157;
                _17157 = float3(0.0);
                for (int _17156 = 0; _17156 < _335._m27; )
                {
                    float3 _4692 = (_335._m29[_17156]._m1.xyz * _335._m29[_17156]._m1.w) * _335._m13;
                    _17157 += (powr(fast::max(mix(float3(dot(_4692, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4692, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17156]._m0.z, 0.0));
                    _17156++;
                    continue;
                }
                float3 _4627 = (powr(fast::max((powr(float3(2.0) + _917.sample(_917Smplr, _4573, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4604, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4594)) + (((_17157 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4604), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4594));
                float3 _17169;
                float3 _17172;
                if (_335._m23 == 0)
                {
                    int3 _4733 = clamp(int3(floor(((_3529._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4754 = ((((_4733.z * int(_335._m5._m3.y)) + _4733.y) * int(_335._m5._m3.x)) + _4733.x) * 2;
                    int _4760 = _4754 + 1;
                    float3 _17170;
                    float3 _17173;
                    _17173 = float3(0.0);
                    _17170 = float3(0.0);
                    float3 _17777;
                    float3 _17778;
                    for (int _17158 = 0; _17158 < _1371._m0[_4760]; _17173 = _17778, _17170 = _17777, _17158++)
                    {
                        int _4503 = _1371._m0[_4754] + _17158;
                        do
                        {
                            float3 _4797 = _2936._m1[_1388._m0[_4503]]._m0.xyz - _3529._m0;
                            float _4806 = fast::clamp(1.0 - (length(_4797) / _2936._m1[_1388._m0[_4503]]._m0.w), 0.0, 1.0);
                            if (_4806 <= 0.0)
                            {
                                _17778 = _17173;
                                _17777 = _17170;
                                break;
                            }
                            float3 _4820 = fast::normalize(_335._m2 * float4(_4797, 0.0)).xyz;
                            float _4835 = dot(_4820, _17155);
                            float _17625;
                            if ((((_1047._m7 & 112) != int(0u)) || ((_1047._m7 & 8) != int(0u))) || (_1047._m13 != 0))
                            {
                                _17625 = abs(_4835);
                            }
                            else
                            {
                                _17625 = fast::max(0.0, _4835);
                            }
                            if ((_4806 * _17625) <= 0.0)
                            {
                                _17778 = _17173;
                                _17777 = _17170;
                                break;
                            }
                            float3 _4907 = (_2936._m1[_1388._m0[_4503]]._m1.xyz * _2936._m1[_1388._m0[_4503]]._m1.w) * _335._m13;
                            float3 _4920 = powr(fast::max(mix(float3(dot(_4907, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4907, float3(_335._m14)) * _4806, float3(0.0)), float3(2.2000000476837158203125));
                            float _17683;
                            do
                            {
                                if (_2936._m1[_1388._m0[_4503]]._m2.x < 0.0)
                                {
                                    _17683 = 1.0;
                                    break;
                                }
                                float2 _4983 = float2(int2(_2184.get_width(), _2184.get_height()));
                                float2 _4990 = _2936._m1[_1388._m0[_4503]]._m2 / _4983;
                                float3 _5000 = _3529._m0 - _2936._m1[_1388._m0[_4503]]._m0.xyz;
                                float _5012 = ((_2936._m1[_1388._m0[_4503]]._m0.w * 3.0) * (length(_5000) / _2936._m1[_1388._m0[_4503]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5034 = (_3529._m0 + ((_3529._m1 * _5012) * (1.0 - fast::max(dot(_3529._m1, fast::normalize(-_5000)), 0.0)))) - _2936._m1[_1388._m0[_4503]]._m0.xyz;
                                float _5040 = length(_5034) / _2936._m1[_1388._m0[_4503]]._m0.w;
                                float3 _5171 = abs(_5034);
                                float _5173 = _5171.x;
                                float _5175 = _5171.y;
                                bool _5176 = _5173 >= _5175;
                                bool _5184;
                                if (_5176)
                                {
                                    _5184 = _5173 >= _5171.z;
                                }
                                else
                                {
                                    _5184 = _5176;
                                }
                                int _17628;
                                if (_5184)
                                {
                                    _17628 = (_5034.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5210 = _5175 >= _5173;
                                    bool _5218;
                                    if (_5210)
                                    {
                                        _5218 = _5175 >= _5171.z;
                                    }
                                    else
                                    {
                                        _5218 = _5210;
                                    }
                                    int _17630;
                                    if (_5218)
                                    {
                                        _17630 = (_5034.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17630 = (_5034.z > 0.0) ? 4 : 5;
                                    }
                                    _17628 = _17630;
                                }
                                float3 _17633;
                                float3 _17638;
                                if (_17628 == 0)
                                {
                                    _17638 = float3(0.0, -1.0, 0.0);
                                    _17633 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17634;
                                    float3 _17639;
                                    if (_17628 == 1)
                                    {
                                        _17639 = float3(0.0, -1.0, 0.0);
                                        _17634 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17635;
                                        float3 _17640;
                                        if (_17628 == 2)
                                        {
                                            _17640 = float3(0.0, 0.0, 1.0);
                                            _17635 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5282 = _17628 == 3;
                                            float3 _17636;
                                            if (_5282)
                                            {
                                                _17636 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17636 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17628 == 4));
                                            }
                                            _17640 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5282));
                                            _17635 = _17636;
                                        }
                                        _17639 = _17640;
                                        _17634 = _17635;
                                    }
                                    _17638 = _17639;
                                    _17633 = _17634;
                                }
                                float2 _5052 = float2(0.5) / _4983;
                                float2 _5055 = _4990 + _5052;
                                float2 _5061 = (_4990 + float2(0.03125)) - _5052;
                                float _5068 = _4806 * fast::clamp(1.0 - (_3539 * 0.00048828125), 0.0, 1.0);
                                int _17643;
                                if (_5068 > 0.300000011920928955078125)
                                {
                                    _17643 = 1;
                                }
                                else
                                {
                                    _17643 = (_5068 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5081 = max(1, (_335._m18 / _17643));
                                float _17645;
                                _17645 = 0.0;
                                float _5155;
                                for (int _17644 = 0; _17644 < _5081; _17645 = _5155, _17644++)
                                {
                                    float3 _5127 = _5034 + (((_17633 * ((_4135 * _2451[_17644].x) - (_4133 * _2451[_17644].y))) - (_17638 * ((_4133 * _2451[_17644].x) + (_4135 * _2451[_17644].y)))) * _5012);
                                    float3 _5299 = abs(_5127);
                                    float _5301 = _5299.x;
                                    float _5303 = _5299.y;
                                    bool _5304 = _5301 >= _5303;
                                    bool _5312;
                                    if (_5304)
                                    {
                                        _5312 = _5301 >= _5299.z;
                                    }
                                    else
                                    {
                                        _5312 = _5304;
                                    }
                                    float _17646;
                                    float _17651;
                                    float _17656;
                                    int _17661;
                                    if (_5312)
                                    {
                                        bool _5318 = _5127.x > 0.0;
                                        float _17647;
                                        if (_5318)
                                        {
                                            _17647 = -_5127.z;
                                        }
                                        else
                                        {
                                            _17647 = _5127.z;
                                        }
                                        _17661 = _5318 ? 0 : 1;
                                        _17656 = _5301;
                                        _17651 = -_5127.y;
                                        _17646 = _17647;
                                    }
                                    else
                                    {
                                        bool _5338 = _5303 >= _5301;
                                        bool _5346;
                                        if (_5338)
                                        {
                                            _5346 = _5303 >= _5299.z;
                                        }
                                        else
                                        {
                                            _5346 = _5338;
                                        }
                                        float _17648;
                                        float _17653;
                                        float _17658;
                                        int _17663;
                                        if (_5346)
                                        {
                                            bool _5352 = _5127.y > 0.0;
                                            float _17654;
                                            if (_5352)
                                            {
                                                _17654 = _5127.z;
                                            }
                                            else
                                            {
                                                _17654 = -_5127.z;
                                            }
                                            _17663 = _5352 ? 2 : 3;
                                            _17658 = _5303;
                                            _17653 = _17654;
                                            _17648 = _5127.x;
                                        }
                                        else
                                        {
                                            bool _5370 = _5127.z > 0.0;
                                            float _17650;
                                            if (_5370)
                                            {
                                                _17650 = _5127.x;
                                            }
                                            else
                                            {
                                                _17650 = -_5127.x;
                                            }
                                            _17663 = _5370 ? 4 : 5;
                                            _17658 = _5299.z;
                                            _17653 = -_5127.y;
                                            _17648 = _17650;
                                        }
                                        _17661 = _17663;
                                        _17656 = _17658;
                                        _17651 = _17653;
                                        _17646 = _17648;
                                    }
                                    float2 _5395 = (float2(_17646, _17651) / float2(2.0 * _17656)) + float2(0.5);
                                    _5395.y = 1.0 - _5395.y;
                                    float3 _5151 = float3(fast::clamp(_4990 + (_5395 * float2(0.03125)), _5055, _5061), _5040);
                                    float _17666;
                                    do
                                    {
                                        if (_17661 == 0)
                                        {
                                            _17666 = _2184.sample_compare(_2184Smplr, _5151.xy, _5040);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17661 == 1)
                                            {
                                                _17666 = _2195.sample_compare(_2195Smplr, _5151.xy, _5040);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17661 == 2)
                                                {
                                                    _17666 = _2206.sample_compare(_2206Smplr, _5151.xy, _5040);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17661 == 3)
                                                    {
                                                        _17666 = _2217.sample_compare(_2217Smplr, _5151.xy, _5040);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17661 == 4)
                                                        {
                                                            _17666 = _2228.sample_compare(_2228Smplr, _5151.xy, _5040);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17666 = _2235.sample_compare(_2235Smplr, _5151.xy, _5040);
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
                                    _5155 = _17645 + _17666;
                                }
                                _17683 = _17645 / float(_5081);
                                break;
                            } while(false);
                            if (_17683 <= 0.0)
                            {
                                _17778 = _17173;
                                _17777 = _17170;
                                break;
                            }
                            float _5470 = fast::max(0.0, _4835);
                            float3 _5475 = fast::normalize(_4820 + _3534);
                            float _5488 = fast::max(0.0, dot(_3534, _17155));
                            float _5490 = _17154.w + 2.0;
                            float _5491 = 2.0 / _5490;
                            float _5497 = 1.0 - _5491;
                            float _5550 = 1.0 - fast::clamp(fast::max(0.0, dot(_5475, _3534)), 0.0, 1.0);
                            float _5553 = _5550 * _5550;
                            _17778 = _17173 + ((_4920 * _17625) * _17683);
                            _17777 = _17170 + (((_4920 * _17683) * (_15770.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4247, fast::max(_4249, _4251)), 0.0, 1.0)) - _15770.xyz) * ((_5553 * _5553) * _5550)))) * ((((_5490 * 0.5) * powr(fast::max(0.0, dot(_5475, _17155)), _17154.w)) * (0.5 / fast::max((_5488 * sqrt(((_5470 * _5470) * _5497) + _5491)) + (_5470 * sqrt(((_5488 * _5488) * _5497) + _5491)), 9.9999997473787516355514526367188e-05))) * _5470));
                            break;
                        } while(false);
                    }
                    _17172 = _17173;
                    _17169 = _17170;
                }
                else
                {
                    _17172 = float3(0.0);
                    _17169 = float3(0.0);
                }
                float3 _17168;
                float3 _17171;
                _17171 = _17172;
                _17168 = _17169;
                spvUnsafeArray<uint4, 4> _4471;
                float3 _17970;
                float3 _17971;
                for (int _17159 = 0; _17159 < _2966._m0; _17171 = _17971, _17168 = _17970, _17159++)
                {
                    _4471[0] = _2973._m0[0u];
                    _4471[1] = _2973._m0[1u];
                    _4471[2] = _2973._m0[2u];
                    _4471[3] = _2973._m0[3u];
                    if ((_4471[_17159 >> 7][(_17159 >> 5) & 3] & (1u << uint(_17159 & 31))) != 0u)
                    {
                        float3 _17597;
                        float3 _17598;
                        do
                        {
                            float3 _5619 = _2966._m1[_17159]._m0.xyz - _3529._m0;
                            float _5628 = fast::clamp(1.0 - (length(_5619) / _2966._m1[_17159]._m0.w), 0.0, 1.0);
                            if (_5628 <= 0.0)
                            {
                                _17598 = _17171;
                                _17597 = _17168;
                                break;
                            }
                            float3 _5642 = fast::normalize(_335._m2 * float4(_5619, 0.0)).xyz;
                            float _5657 = dot(_5642, _17155);
                            float _17445;
                            if ((((_1047._m7 & 112) != int(0u)) || ((_1047._m7 & 8) != int(0u))) || (_1047._m13 != 0))
                            {
                                _17445 = abs(_5657);
                            }
                            else
                            {
                                _17445 = fast::max(0.0, _5657);
                            }
                            if ((_5628 * _17445) <= 0.0)
                            {
                                _17598 = _17171;
                                _17597 = _17168;
                                break;
                            }
                            float3 _5729 = (_2966._m1[_17159]._m1.xyz * _2966._m1[_17159]._m1.w) * _335._m13;
                            float3 _5742 = powr(fast::max(mix(float3(dot(_5729, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5729, float3(_335._m14)) * _5628, float3(0.0)), float3(2.2000000476837158203125));
                            float _17503;
                            do
                            {
                                if (_2966._m1[_17159]._m2.x < 0.0)
                                {
                                    _17503 = 1.0;
                                    break;
                                }
                                float2 _5805 = float2(int2(_2184.get_width(), _2184.get_height()));
                                float2 _5812 = _2966._m1[_17159]._m2 / _5805;
                                float3 _5822 = _3529._m0 - _2966._m1[_17159]._m0.xyz;
                                float _5834 = ((_2966._m1[_17159]._m0.w * 3.0) * (length(_5822) / _2966._m1[_17159]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5856 = (_3529._m0 + ((_3529._m1 * _5834) * (1.0 - fast::max(dot(_3529._m1, fast::normalize(-_5822)), 0.0)))) - _2966._m1[_17159]._m0.xyz;
                                float _5862 = length(_5856) / _2966._m1[_17159]._m0.w;
                                float3 _5993 = abs(_5856);
                                float _5995 = _5993.x;
                                float _5997 = _5993.y;
                                bool _5998 = _5995 >= _5997;
                                bool _6006;
                                if (_5998)
                                {
                                    _6006 = _5995 >= _5993.z;
                                }
                                else
                                {
                                    _6006 = _5998;
                                }
                                int _17448;
                                if (_6006)
                                {
                                    _17448 = (_5856.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6032 = _5997 >= _5995;
                                    bool _6040;
                                    if (_6032)
                                    {
                                        _6040 = _5997 >= _5993.z;
                                    }
                                    else
                                    {
                                        _6040 = _6032;
                                    }
                                    int _17450;
                                    if (_6040)
                                    {
                                        _17450 = (_5856.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17450 = (_5856.z > 0.0) ? 4 : 5;
                                    }
                                    _17448 = _17450;
                                }
                                float3 _17453;
                                float3 _17458;
                                if (_17448 == 0)
                                {
                                    _17458 = float3(0.0, -1.0, 0.0);
                                    _17453 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17454;
                                    float3 _17459;
                                    if (_17448 == 1)
                                    {
                                        _17459 = float3(0.0, -1.0, 0.0);
                                        _17454 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17455;
                                        float3 _17460;
                                        if (_17448 == 2)
                                        {
                                            _17460 = float3(0.0, 0.0, 1.0);
                                            _17455 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6104 = _17448 == 3;
                                            float3 _17456;
                                            if (_6104)
                                            {
                                                _17456 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17456 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17448 == 4));
                                            }
                                            _17460 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6104));
                                            _17455 = _17456;
                                        }
                                        _17459 = _17460;
                                        _17454 = _17455;
                                    }
                                    _17458 = _17459;
                                    _17453 = _17454;
                                }
                                float2 _5874 = float2(0.5) / _5805;
                                float2 _5877 = _5812 + _5874;
                                float2 _5883 = (_5812 + float2(0.03125)) - _5874;
                                float _5890 = _5628 * fast::clamp(1.0 - (_3539 * 0.00048828125), 0.0, 1.0);
                                int _17463;
                                if (_5890 > 0.300000011920928955078125)
                                {
                                    _17463 = 1;
                                }
                                else
                                {
                                    _17463 = (_5890 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5903 = max(1, (_335._m18 / _17463));
                                float _17465;
                                _17465 = 0.0;
                                float _5977;
                                for (int _17464 = 0; _17464 < _5903; _17465 = _5977, _17464++)
                                {
                                    float3 _5949 = _5856 + (((_17453 * ((_4135 * _2451[_17464].x) - (_4133 * _2451[_17464].y))) - (_17458 * ((_4133 * _2451[_17464].x) + (_4135 * _2451[_17464].y)))) * _5834);
                                    float3 _6121 = abs(_5949);
                                    float _6123 = _6121.x;
                                    float _6125 = _6121.y;
                                    bool _6126 = _6123 >= _6125;
                                    bool _6134;
                                    if (_6126)
                                    {
                                        _6134 = _6123 >= _6121.z;
                                    }
                                    else
                                    {
                                        _6134 = _6126;
                                    }
                                    float _17466;
                                    float _17471;
                                    float _17476;
                                    int _17481;
                                    if (_6134)
                                    {
                                        bool _6140 = _5949.x > 0.0;
                                        float _17467;
                                        if (_6140)
                                        {
                                            _17467 = -_5949.z;
                                        }
                                        else
                                        {
                                            _17467 = _5949.z;
                                        }
                                        _17481 = _6140 ? 0 : 1;
                                        _17476 = _6123;
                                        _17471 = -_5949.y;
                                        _17466 = _17467;
                                    }
                                    else
                                    {
                                        bool _6160 = _6125 >= _6123;
                                        bool _6168;
                                        if (_6160)
                                        {
                                            _6168 = _6125 >= _6121.z;
                                        }
                                        else
                                        {
                                            _6168 = _6160;
                                        }
                                        float _17468;
                                        float _17473;
                                        float _17478;
                                        int _17483;
                                        if (_6168)
                                        {
                                            bool _6174 = _5949.y > 0.0;
                                            float _17474;
                                            if (_6174)
                                            {
                                                _17474 = _5949.z;
                                            }
                                            else
                                            {
                                                _17474 = -_5949.z;
                                            }
                                            _17483 = _6174 ? 2 : 3;
                                            _17478 = _6125;
                                            _17473 = _17474;
                                            _17468 = _5949.x;
                                        }
                                        else
                                        {
                                            bool _6192 = _5949.z > 0.0;
                                            float _17470;
                                            if (_6192)
                                            {
                                                _17470 = _5949.x;
                                            }
                                            else
                                            {
                                                _17470 = -_5949.x;
                                            }
                                            _17483 = _6192 ? 4 : 5;
                                            _17478 = _6121.z;
                                            _17473 = -_5949.y;
                                            _17468 = _17470;
                                        }
                                        _17481 = _17483;
                                        _17476 = _17478;
                                        _17471 = _17473;
                                        _17466 = _17468;
                                    }
                                    float2 _6217 = (float2(_17466, _17471) / float2(2.0 * _17476)) + float2(0.5);
                                    _6217.y = 1.0 - _6217.y;
                                    float3 _5973 = float3(fast::clamp(_5812 + (_6217 * float2(0.03125)), _5877, _5883), _5862);
                                    float _17486;
                                    do
                                    {
                                        if (_17481 == 0)
                                        {
                                            _17486 = _2184.sample_compare(_2184Smplr, _5973.xy, _5862);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17481 == 1)
                                            {
                                                _17486 = _2195.sample_compare(_2195Smplr, _5973.xy, _5862);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17481 == 2)
                                                {
                                                    _17486 = _2206.sample_compare(_2206Smplr, _5973.xy, _5862);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17481 == 3)
                                                    {
                                                        _17486 = _2217.sample_compare(_2217Smplr, _5973.xy, _5862);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17481 == 4)
                                                        {
                                                            _17486 = _2228.sample_compare(_2228Smplr, _5973.xy, _5862);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17486 = _2235.sample_compare(_2235Smplr, _5973.xy, _5862);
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
                                    _5977 = _17465 + _17486;
                                }
                                _17503 = _17465 / float(_5903);
                                break;
                            } while(false);
                            if (_17503 <= 0.0)
                            {
                                _17598 = _17171;
                                _17597 = _17168;
                                break;
                            }
                            float _6292 = fast::max(0.0, _5657);
                            float3 _6297 = fast::normalize(_5642 + _3534);
                            float _6310 = fast::max(0.0, dot(_3534, _17155));
                            float _6312 = _17154.w + 2.0;
                            float _6313 = 2.0 / _6312;
                            float _6319 = 1.0 - _6313;
                            float _6372 = 1.0 - fast::clamp(fast::max(0.0, dot(_6297, _3534)), 0.0, 1.0);
                            float _6375 = _6372 * _6372;
                            _17598 = _17171 + ((_5742 * _17445) * _17503);
                            _17597 = _17168 + (((_5742 * _17503) * (_15770.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4247, fast::max(_4249, _4251)), 0.0, 1.0)) - _15770.xyz) * ((_6375 * _6375) * _6372)))) * ((((_6312 * 0.5) * powr(fast::max(0.0, dot(_6297, _17155)), _17154.w)) * (0.5 / fast::max((_6310 * sqrt(((_6292 * _6292) * _6319) + _6313)) + (_6292 * sqrt(((_6310 * _6310) * _6319) + _6313)), 9.9999997473787516355514526367188e-05))) * _6292));
                            break;
                        } while(false);
                        _17971 = _17598;
                        _17970 = _17597;
                    }
                    else
                    {
                        _17971 = _17171;
                        _17970 = _17168;
                    }
                }
                float3 _17222;
                do
                {
                    float4 _6491 = _1445.sample(_1445Smplr, _3529._m7);
                    float3 _6499 = ((_6491.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _6417 = length(_6499);
                    if (_6417 == 0.0)
                    {
                        _17222 = _17171;
                        break;
                    }
                    float _6443 = _6417 * ((dot(_3529._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _6499)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6443 == 0.0)
                    {
                        _17222 = _17171;
                        break;
                    }
                    float3 _6459 = (_3529._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _6514 = floor(_6459);
                    float3 _6517 = _6459 - _6514;
                    float3 _6525 = (_6517 * _6517) * (float3(3.0) - (_6517 * 2.0));
                    float3 _6599 = fract(_6514 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6608 = _6599 + float3(dot(_6599, _6599.yxz + float3(19.1900005340576171875)));
                    float _6610 = _6608.x;
                    float _6612 = _6608.y;
                    float _6615 = _6608.z;
                    float3 _6642 = fract((_6514 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6651 = _6642 + float3(dot(_6642, _6642.yxz + float3(19.1900005340576171875)));
                    float _6653 = _6651.x;
                    float _6655 = _6651.y;
                    float _6658 = _6651.z;
                    float _6539 = _6525.x;
                    float3 _6685 = fract((_6514 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6694 = _6685 + float3(dot(_6685, _6685.yxz + float3(19.1900005340576171875)));
                    float _6696 = _6694.x;
                    float _6698 = _6694.y;
                    float _6701 = _6694.z;
                    float3 _6728 = fract((_6514 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6737 = _6728 + float3(dot(_6728, _6728.yxz + float3(19.1900005340576171875)));
                    float _6739 = _6737.x;
                    float _6741 = _6737.y;
                    float _6744 = _6737.z;
                    float _6557 = _6525.z;
                    float3 _6771 = fract((_6514 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6780 = _6771 + float3(dot(_6771, _6771.yxz + float3(19.1900005340576171875)));
                    float _6782 = _6780.x;
                    float _6784 = _6780.y;
                    float _6787 = _6780.z;
                    float3 _6814 = fract((_6514 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6823 = _6814 + float3(dot(_6814, _6814.yxz + float3(19.1900005340576171875)));
                    float _6825 = _6823.x;
                    float _6827 = _6823.y;
                    float _6830 = _6823.z;
                    float3 _6857 = fract((_6514 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6866 = _6857 + float3(dot(_6857, _6857.yxz + float3(19.1900005340576171875)));
                    float _6868 = _6866.x;
                    float _6870 = _6866.y;
                    float _6873 = _6866.z;
                    float3 _6900 = fract((_6514 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6909 = _6900 + float3(dot(_6900, _6900.yxz + float3(19.1900005340576171875)));
                    float _6911 = _6909.x;
                    float _6913 = _6909.y;
                    float _6916 = _6909.z;
                    float _6594 = mix(mix(mix(dot(_6517, float3(-1.0) + (fract(float3((_6610 + _6612) * _6615, (_6610 + _6615) * _6612, (_6612 + _6615) * _6610)) * 2.0)), dot(_6517 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6653 + _6655) * _6658, (_6653 + _6658) * _6655, (_6655 + _6658) * _6653)) * 2.0)), _6539), mix(dot(_6517 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6696 + _6698) * _6701, (_6696 + _6701) * _6698, (_6698 + _6701) * _6696)) * 2.0)), dot(_6517 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6739 + _6741) * _6744, (_6739 + _6744) * _6741, (_6741 + _6744) * _6739)) * 2.0)), _6539), _6557), mix(mix(dot(_6517 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6782 + _6784) * _6787, (_6782 + _6787) * _6784, (_6784 + _6787) * _6782)) * 2.0)), dot(_6517 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6825 + _6827) * _6830, (_6825 + _6830) * _6827, (_6827 + _6830) * _6825)) * 2.0)), _6539), mix(dot(_6517 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6868 + _6870) * _6873, (_6868 + _6873) * _6870, (_6870 + _6873) * _6868)) * 2.0)), dot(_6517 - float3(1.0), float3(-1.0) + (fract(float3((_6911 + _6913) * _6916, (_6911 + _6916) * _6913, (_6913 + _6916) * _6911)) * 2.0)), _6539), _6557), _6525.y);
                    _17222 = _17171 + fast::max(float3(0.0), ((_4627 + _17171) * _6443) * fast::clamp(powr(1.019999980926513671875 - abs(_6594), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6961 = (_1047._m7 & 112) != int(0u);
                bool _6965 = (_1047._m7 & 8) != int(0u);
                bool _6968 = _1047._m13 != 0;
                float3 _17224;
                float3 _17225;
                _17225 = _17222;
                _17224 = _17168;
                float3 _17984;
                float3 _17985;
                float _18130;
                float _17363;
                for (int _17223 = 0; _17223 < _335._m27; _17363 = _18130, _17225 = _17985, _17224 = _17984, _17223++)
                {
                    float3 _6988 = fast::normalize(_335._m2 * float4(_335._m29[_17223]._m0.xyz, 0.0)).xyz;
                    float _6992 = dot(_6988, _17155);
                    float _17331;
                    if ((_6961 || _6965) || _6968)
                    {
                        _17331 = abs(_6992);
                    }
                    else
                    {
                        _17331 = fast::max(0.0, _6992);
                    }
                    if (_17331 <= 0.0)
                    {
                        _18130 = _17363;
                        _17985 = _17225;
                        _17984 = _17224;
                        continue;
                    }
                    float _17374;
                    if (_335._m29[_17223]._m5 > 0.0)
                    {
                        float _7107 = mix(1.0, _1639.sample(_1639Smplr, (((_3529._m0.xy + (_335._m41.xy * (_335._m41.z - _3529._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17223]._m5 * fast::clamp(1.0 - ((_3529._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_7107 <= 0.0)
                        {
                            _18130 = _17363;
                            _17985 = _17225;
                            _17984 = _17224;
                            continue;
                        }
                        _17374 = _7107;
                    }
                    else
                    {
                        _17374 = 1.0;
                    }
                    float _17358;
                    do
                    {
                        if (_335._m29[_17223]._m3 == 0)
                        {
                            _17358 = 1.0;
                            break;
                        }
                        float2 _7159 = float2(1.0) / float2(int3(_1754.get_width(), _1754.get_height(), _1754.get_array_size()).xy);
                        bool _17350;
                        float _17359;
                        int _17334 = 0;
                        for (;;)
                        {
                            if (_17334 < _335._m29[_17223]._m3)
                            {
                                int _7242 = _17334 / 4;
                                int _7244 = spvSMod(_17334, 4);
                                float4 _7260 = _335._m29[_17223]._m7[_17334] * float4(_3529._m0 + (_4573 * _335._m29[_17223]._m2[_7242][_7244]), 1.0);
                                float _7263 = _7260.x * 0.5;
                                float _7264 = _7263 + 0.5;
                                float _7267 = _7260.y * 0.5;
                                float _7268 = 0.5 - _7267;
                                float _7270 = _7260.z;
                                float3 _7271 = float3(_7264, _7268, _7270);
                                float _7287 = _7159.x * 2.0;
                                float _7288 = fast::min(fast::min(_7264, _7268), fast::min(0.5 - _7263, _7267 + 0.5)) - _7287;
                                if ((isunordered(_7288, 0.0) || _7288 < 0.0))
                                {
                                    _17334++;
                                    continue;
                                }
                                float _7336 = float(_335._m29[_17223]._m4 + _17334);
                                int _17335;
                                float _17336;
                                _17336 = 0.0;
                                _17335 = -1;
                                float _17357;
                                for (; _17335 <= 1; _17336 = _17357, _17335++)
                                {
                                    _17357 = _17336;
                                    for (int _17355 = -1; _17355 <= 1; )
                                    {
                                        float4 _7363 = float4(_7271.xy + (float2(float(_17335), float(_17355)) * _7159), _7336, _7270);
                                        _17357 += _1754.sample_compare(_1754Smplr, _7363.xy, uint(rint(_7363.z)), _7270);
                                        _17355++;
                                        continue;
                                    }
                                }
                                float _7377 = _17336 * 0.111111111938953399658203125;
                                int _7308 = _17334 + 1;
                                bool _7314 = _335._m29[_17223]._m6 > 0.0;
                                float _17337;
                                if ((_7308 == _335._m29[_17223]._m3) && _7314)
                                {
                                    _17337 = mix(1.0, _7377, fast::clamp(_7288 / _335._m29[_17223]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17337 = _7377;
                                }
                                float _7184 = _7288 * 10.0;
                                bool _7186 = _7184 < 1.0;
                                bool _7193;
                                if (_7186)
                                {
                                    _7193 = _7308 < _335._m29[_17223]._m3;
                                }
                                else
                                {
                                    _7193 = _7186;
                                }
                                float _17347;
                                if (_7193)
                                {
                                    float4 _7402 = _335._m29[_17223]._m7[_7308] * float4(_3529._m0 + (_4573 * _335._m29[_17223]._m2[_7308 / 4][spvSMod(_7308, 4)]), 1.0);
                                    float _7405 = _7402.x * 0.5;
                                    float _7406 = _7405 + 0.5;
                                    float _7409 = _7402.y * 0.5;
                                    float _7410 = 0.5 - _7409;
                                    float _7412 = _7402.z;
                                    float3 _7413 = float3(_7406, _7410, _7412);
                                    float _7430 = fast::min(fast::min(_7406, _7410), fast::min(0.5 - _7405, _7409 + 0.5)) - _7287;
                                    float _17348;
                                    if (_7430 >= 0.0)
                                    {
                                        float _7478 = float(_335._m29[_17223]._m4 + _7308);
                                        int _17342;
                                        float _17343;
                                        _17343 = 0.0;
                                        _17342 = -1;
                                        float _17354;
                                        for (; _17342 <= 1; _17343 = _17354, _17342++)
                                        {
                                            _17354 = _17343;
                                            for (int _17352 = -1; _17352 <= 1; )
                                            {
                                                float4 _7505 = float4(_7413.xy + (float2(float(_17342), float(_17352)) * _7159), _7478, _7412);
                                                _17354 += _1754.sample_compare(_1754Smplr, _7505.xy, uint(rint(_7505.z)), _7412);
                                                _17352++;
                                                continue;
                                            }
                                        }
                                        float _7519 = _17343 * 0.111111111938953399658203125;
                                        float _17344;
                                        if (((_17334 + 2) == _335._m29[_17223]._m3) && _7314)
                                        {
                                            _17344 = mix(1.0, _7519, fast::clamp(_7430 / _335._m29[_17223]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17344 = _7519;
                                        }
                                        _17348 = mix(_17344, _17337, _7184);
                                    }
                                    else
                                    {
                                        float _17349;
                                        if (_7314)
                                        {
                                            _17349 = mix(1.0, _17337, _7184);
                                        }
                                        else
                                        {
                                            _17349 = _17337;
                                        }
                                        _17348 = _17349;
                                    }
                                    _17347 = _17348;
                                }
                                else
                                {
                                    _17347 = _17337;
                                }
                                _17359 = _17347;
                                _17350 = true;
                                break;
                            }
                            else
                            {
                                _17359 = _17363;
                                _17350 = false;
                                break;
                            }
                        }
                        if (_17350)
                        {
                            _17358 = _17359;
                            break;
                        }
                        _17358 = 1.0;
                        break;
                    } while(false);
                    float _7034 = _17374 * _17358;
                    if (_7034 <= 0.0)
                    {
                        _18130 = _17358;
                        _17985 = _17225;
                        _17984 = _17224;
                        continue;
                    }
                    float3 _7539 = (_335._m29[_17223]._m1.xyz * _335._m29[_17223]._m1.w) * _335._m13;
                    float3 _7552 = powr(fast::max(mix(float3(dot(_7539, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7539, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7571 = fast::max(0.0, _6992);
                    float3 _7576 = fast::normalize(_6988 + _3534);
                    float _7589 = fast::max(0.0, dot(_3534, _17155));
                    float _7591 = _17154.w + 2.0;
                    float _7592 = 2.0 / _7591;
                    float _7598 = 1.0 - _7592;
                    float _7651 = 1.0 - fast::clamp(fast::max(0.0, dot(_7576, _3534)), 0.0, 1.0);
                    float _7654 = _7651 * _7651;
                    _18130 = _17358;
                    _17985 = _17225 + ((_7552 * _17331) * _7034);
                    _17984 = _17224 + (((_7552 * _7034) * (_15770.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4247, fast::max(_4249, _4251)), 0.0, 1.0)) - _15770.xyz) * ((_7654 * _7654) * _7651)))) * ((((_7591 * 0.5) * powr(fast::max(0.0, dot(_7576, _17155)), _17154.w)) * (0.5 / fast::max((_7589 * sqrt(((_7571 * _7571) * _7598) + _7592)) + (_7571 * sqrt(((_7589 * _7589) * _7598) + _7592)), 9.9999997473787516355514526367188e-05))) * _7571));
                }
                _17251 = _17155;
                _17247 = _15770;
                _17232 = _17224;
                _17227 = _17225;
                _17226 = _4627;
            }
            else
            {
                _17251 = _16364;
                _17247 = _16383;
                _17232 = float3(0.0);
                _17227 = float3(0.0);
                _17226 = float3(0.0);
            }
            float3 _17241;
            float3 _17242;
            float3 _17243;
            if (_4121 > 0.0)
            {
                float3 _4159 = float3(_4121);
                bool _7702;
                if (_3549)
                {
                    _7702 = (_1047._m7 & 120) == 0;
                }
                else
                {
                    _7702 = _3549;
                }
                float3 _7705 = fast::normalize(_3529._m1);
                float3 _17229;
                _17229 = float3(0.0);
                float3 _17986;
                for (int _17228 = 0; _17228 < _335._m27; _17229 = _17986, _17228++)
                {
                    float _7718 = dot(_335._m29[_17228]._m0.xyz, _7705);
                    float _17309;
                    if (_7702)
                    {
                        _17309 = fast::max(0.0, _7718);
                    }
                    else
                    {
                        _17309 = abs(_7718);
                    }
                    if (_17309 <= 0.0)
                    {
                        _17986 = _17229;
                        continue;
                    }
                    float _17311;
                    if (_335._m29[_17228]._m5 > 0.0)
                    {
                        _17311 = mix(1.0, _1639.sample(_1639Smplr, (((_3529._m0.xy + (_335._m41.xy * (_335._m41.z - _3529._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17228]._m5 * fast::clamp(1.0 - ((_3529._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17311 = 1.0;
                    }
                    float _17324;
                    if (_17311 > 0.0)
                    {
                        float _17314;
                        do
                        {
                            int _7834 = _335._m29[_17228]._m3 - 1;
                            if (_7834 < 0)
                            {
                                _17314 = 1.0;
                                break;
                            }
                            float4 _7915 = _335._m29[_17228]._m7[_7834] * float4(_3529._m0 + (_7705 * _335._m29[_17228]._m2[_7834 / 4][spvSMod(_7834, 4)]), 1.0);
                            float _7918 = _7915.x * 0.5;
                            float _7919 = _7918 + 0.5;
                            float _7922 = _7915.y * 0.5;
                            float _7923 = 0.5 - _7922;
                            float _7925 = _7915.z;
                            float _7943 = fast::min(fast::min(_7919, _7923), fast::min(0.5 - _7918, _7922 + 0.5)) - ((float2(1.0) / float2(int3(_1754.get_width(), _1754.get_height(), _1754.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7943, 0.0) || _7943 < 0.0))
                            {
                                _17314 = 1.0;
                                break;
                            }
                            float4 _7870 = float4(_7919, _7923, float(_335._m29[_17228]._m4 + _7834), _7925);
                            float _7872 = _1754.sample_compare(_1754Smplr, _7870.xy, uint(rint(_7870.z)), _7925);
                            float _17313;
                            if (_335._m29[_17228]._m6 > 0.0)
                            {
                                _17313 = mix(1.0, _7872, fast::clamp(_7943 / _335._m29[_17228]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17313 = _7872;
                            }
                            _17314 = _17313;
                            break;
                        } while(false);
                        _17324 = _17311 * _17314;
                    }
                    else
                    {
                        _17324 = _17311;
                    }
                    float3 _7965 = (_335._m29[_17228]._m1.xyz * _335._m29[_17228]._m1.w) * _335._m13;
                    _17986 = _17229 + ((powr(fast::max(mix(float3(dot(_7965, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7965, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17309) * _17324);
                }
                _17243 = mix(_17226, _3529._m9, _4159);
                _17242 = mix(_17227, _3529._m10 + _17229, _4159);
                _17241 = _17232 * (1.0 - _4121);
            }
            else
            {
                _17243 = _17226;
                _17242 = _17227;
                _17241 = _17232;
            }
            float _4099 = 1.0 - (in.m_3501 * _335._m16);
            float4 _3670 = out.m_3523;
            float3 _7999 = powr(fast::max((powr(fast::max(_3670.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17243 * _4099) + _17242)) + _17241, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3523.x = _7999.x;
            out.m_3523.y = _7999.y;
            out.m_3523.z = _7999.z;
            if ((_1047._m7 & 65536) != int(0u))
            {
                float3 _17294;
                do
                {
                    float _8027 = 1.0 - _4121;
                    if (_8027 <= 0.0)
                    {
                        _17294 = out.m_3523.xyz;
                        break;
                    }
                    float3 _8038 = float3(_3529._m6, 2.0);
                    float4 _8039 = _1022.sample(_1022Smplr, _8038.xy, uint(rint(_8038.z)));
                    float3x3 _8051 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz));
                    float3 _8058 = _8051 * reflect(-_3534, _17251);
                    float _8124 = _8058.z;
                    float _8150 = fast::max(dot(_8058, _335._m31.xyz), 0.0);
                    float _8154 = 1.0 - abs(_8124);
                    float _17291;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _17291 = 0.0;
                            break;
                        }
                        float3 _8209 = fast::normalize(_8058);
                        float _8211 = _8209.z;
                        float _17290;
                        if (_8211 > 0.0)
                        {
                            float3 _8275 = -(_8051 * _335._m2[3].xyz);
                            float _8215 = _8275.z;
                            _17290 = fast::clamp((fast::max(_335._m35 - _8215, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8215, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8211 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17290 = 1.0;
                        }
                        _17291 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8211))) * mix(_17290, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _17293;
                    _17293 = float3(0.0);
                    for (int _17292 = 0; _17292 < _335._m27; )
                    {
                        float3 _8339 = (_335._m29[_17292]._m1.xyz * _335._m29[_17292]._m1.w) * _335._m13;
                        _17293 += (powr(fast::max(mix(float3(dot(_8339, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8339, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17292]._m0.z, 0.0));
                        _17292++;
                        continue;
                    }
                    float3 _8075 = mix(_17293 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_917.sample(_917Smplr, float3(-_8058.x, _8058.y, _8124), level(fast::clamp(7.0 - log2(_17247.w + 1.0), 0.0, 6.0))).xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8150 * _8150) * _8150) * _8150) * _8154) * _8154) + (0.5 * powr(_8150, 64.0)))), _335._m6.xyz, float3(fast::max(_17291, _335._m6.w * _335._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8124)));
                    float _8360 = 1.0 - fast::clamp(dot(_17251, _3534), 0.0, 1.0);
                    float _8363 = _8360 * _8360;
                    _17294 = powr(fast::max(powr(fast::max(out.m_3523.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_17247.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17247.x, fast::max(_17247.y, _17247.z)), 0.0, 1.0)) - _17247.xyz) * ((_8363 * _8363) * _8360))) * mix(float3(dot(_8075, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8075, float3(0.1500000059604644775390625))) * powr(_8039.w, 4.0)) * _4099) * _8027), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3523.x = _17294.x;
                out.m_3523.y = _17294.y;
                out.m_3523.z = _17294.z;
            }
            float4 _3704 = out.m_3523;
            float _8404 = _335._m6.w * _335._m34;
            float3 _8478 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8479 = -_8478;
            float _8431 = _8479.z;
            float _8435 = fast::min(_8431, _3529._m0.z);
            float _8439 = fast::max(_8431, _3529._m0.z);
            float _8442 = _8439 - _8435;
            float _17300;
            if (_8442 > 1.0)
            {
                _17300 = ((fast::min(_8439, _335._m35) - fast::min(_8435, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8435, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8439, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8442;
            }
            else
            {
                _17300 = exp((-fast::max((0.5 * (_8435 + _8439)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3717 = mix(_3704.xyz, _335._m6.xyz, float3(_8404 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3539 * mix(_17300, 1.0, _335._m36))));
            out.m_3523.x = _3717.x;
            out.m_3523.y = _3717.y;
            out.m_3523.z = _3717.z;
            float _17305;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _17305 = 0.0;
                    break;
                }
                float _17301;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _17301 = 0.0;
                        break;
                    }
                    _17301 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8479, _3529._m0));
                    break;
                } while(false);
                float _17304;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _17304 = 0.0;
                        break;
                    }
                    float _17303;
                    _17303 = 0.0;
                    for (int _17302 = 0; _17302 < 16; )
                    {
                        float2 _8646 = mix(_8479.xy, _3529._m0.xy, float2((float(_17302) + 0.5) * 0.0625));
                        float2 _8657 = fast::min(_8646 - _335._m8.xy, _335._m8.zw - _8646);
                        _17303 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8657.x, _8657.y)));
                        _17302++;
                        continue;
                    }
                    _17304 = 1.0 - exp(-(((_17303 * 0.375) * distance(_8479.xy, _3529._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _17305 = _335._m6.w * fast::max(_17301, _17304);
                break;
            } while(false);
            if (_17305 > 0.0)
            {
                float4 _3733 = out.m_3523;
                float3 _8697 = fast::normalize(_3529._m0 + _8478);
                float4 _8731 = _917.sample(_917Smplr, float3(-_8697.x, _8697.yz));
                float _8754 = fast::max(dot(_8697, _335._m31.xyz), 0.0);
                float _8758 = 1.0 - abs(_8697.z);
                float _17307;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _17307 = 0.0;
                        break;
                    }
                    float3 _8813 = fast::normalize(_8697);
                    float _8815 = _8813.z;
                    float _17306;
                    if (_8815 > 0.0)
                    {
                        _17306 = fast::clamp((fast::max(_335._m35 - _8431, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8431, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8815 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17306 = 1.0;
                    }
                    _17307 = (_8404 * (1.0 - smoothstep(0.0, _335._m7.z, _8815))) * mix(_17306, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3741 = mix(_3733.xyz, mix((_8731.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8754 * _8754) * _8754) * _8754) * _8758) * _8758) + (0.5 * powr(_8754, 64.0)))), _335._m6.xyz, float3(fast::max(_17307, _335._m6.w * _335._m30.w))), float3(_17305));
                out.m_3523.x = _3741.x;
                out.m_3523.y = _3741.y;
                out.m_3523.z = _3741.z;
            }
        }
        else
        {
            float4 _16343;
            if ((_1047._m13 & 33554432) == 33554432)
            {
                float3 _8945 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _8946 = -_8945;
                float3 _8901 = fast::normalize(_3529._m0 + _8945);
                float3 _8906 = faceforward(fast::normalize(_3529._m1), _8901, _3529._m1);
                float _8911 = fast::clamp(1.0 + dot(_8906, _8901), 0.0, 1.0);
                float3 _8914 = reflect(_8901, _8906);
                float4 _8962 = _917.sample(_917Smplr, float3(-_8914.x, _8914.yz));
                float _8985 = fast::max(dot(_8914, _335._m31.xyz), 0.0);
                float _8989 = 1.0 - abs(_8914.z);
                float _16342;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16342 = 0.0;
                        break;
                    }
                    float3 _9044 = fast::normalize(_8914);
                    float _9046 = _9044.z;
                    float _16341;
                    if (_9046 > 0.0)
                    {
                        float _9050 = _8946.z;
                        _16341 = fast::clamp((fast::max(_335._m35 - _9050, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_9050, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_9046 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16341 = 1.0;
                    }
                    _16342 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _9046))) * mix(_16341, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _8973 = mix((_8962.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8985 * _8985) * _8985) * _8985) * _8989) * _8989) + (0.5 * powr(_8985, 64.0)))), _335._m6.xyz, float3(fast::max(_16342, _335._m6.w * _335._m30.w)));
                _16343 = float4(_8973, mix(0.07999999821186065673828125, 1.0, (((_8911 * _8911) * _8911) * _8911) * _8911)) * _3529._m8;
            }
            else
            {
                float4 _16340;
                do
                {
                    if ((_1047._m13 & 2048) == 2048)
                    {
                        _16340 = mix(_1163.sample(_1163Smplr, _3529._m6), _1167.sample(_1167Smplr, _3529._m6), float4(_1047._m20));
                        break;
                    }
                    _16340 = _1163.sample(_1163Smplr, _3529._m6);
                    break;
                } while(false);
                _16343 = _16340 * _3529._m8;
            }
            float4 _16346;
            if (_335._m26 == 2)
            {
                float3 _16344;
                do
                {
                    int3 _9208 = clamp(int3(floor(((_3529._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9235 = (((((_9208.z * int(_335._m5._m3.y)) + _9208.y) * int(_335._m5._m3.x)) + _9208.x) * 2) + 1;
                    if (_1371._m0[_9235] < 3)
                    {
                        _16344 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1371._m0[_9235] < 6)
                        {
                            _16344 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1371._m0[_9235] < 9)
                            {
                                _16344 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16344 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9157 = _16344 * (0.5 + dot(_16343.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16045 = _16343;
                _16045.x = _9157.x;
                _16045.y = _9157.y;
                _16045.z = _9157.z;
                _16346 = _16045;
            }
            else
            {
                _16346 = _16343;
            }
            out.m_3523 = _16346;
            if ((_1047._m13 & 65536) == 65536)
            {
                float _9272 = fast::clamp((_3539 - _335._m17) * 0.0078125, 0.0, 1.0);
                float3 _16514;
                float3 _16515;
                float3 _16520;
                if (_9272 < 1.0)
                {
                    float4 _16442;
                    float3 _16443;
                    if ((_1047._m13 & 131072) == 131072)
                    {
                        float _9349 = powr(1.0 + _1047._m10, 4.0);
                        _16443 = fast::normalize(_3529._m3);
                        _16442 = float4(_16346.xyz * powr(8.0 / (_9349 + 2.0), 0.4545454680919647216796875), _9349);
                    }
                    else
                    {
                        float3 _9411 = float3(_3529._m6, 1.0);
                        float3 _9422 = float3(_1047._m9, _1047._m9, 1.0);
                        float3 _9449 = float3(_3529._m6, 2.0);
                        float4 _9450 = _1022.sample(_1022Smplr, _9449.xy, uint(rint(_9449.z)));
                        float2 _9459;
                        _9459.x = _1022.calculate_clamped_lod(_1022Smplr, _3529._m6);
                        _9459.y = _1022.calculate_unclamped_lod(_1022Smplr, _3529._m6);
                        float3 _9470 = (_1022.sample(_1022Smplr, _9411.xy, uint(rint(_9411.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _9482 = (_1022.sample(_1022Smplr, _9411.xy, uint(rint(_9411.z)), level(fast::max(1.0, _9459.x))).xyz * 2.0) - float3(1.0);
                        float _9520 = length(_9470);
                        float _9526 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _9459.x, 0.0, 1.0);
                        float _9543 = length(_9482);
                        float _9499 = powr(1.0 + (_1047._m10 * _9450.w), 4.0);
                        _16443 = fast::normalize(float3x3(_3529._m4, _3529._m5, _3529._m3) * (((_1022.sample(_1022Smplr, _9411.xy, uint(rint(_9411.z))).xyz * 2.0) - float3(1.0)) * _9422));
                        _16442 = float4(_9450.xyz, _9499 * fast::min(1.0 / (1.0 + (_9499 * ((1.0 / fast::clamp(length((_9470 * (fast::min(_9520 + _9526, fast::max(_9520, 1.0)) / _9520)) * _9422), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9499 * ((1.0 / fast::clamp(length((_9482 * (fast::min(_9543 + _9526, fast::max(_9543, 1.0)) / _9543)) * _9422), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9601 = powr(fast::max(_16442.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9398 = _9601.x;
                    float4 _16052;
                    _16052.x = _9398;
                    float _9400 = _9601.y;
                    _16052.y = _9400;
                    float _9402 = _9601.z;
                    _16052.z = _9402;
                    float _9609 = fract(sin(dot(_3529._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9284 = sin(_9609);
                    float _9286 = cos(_9609);
                    float3 _9724 = fast::normalize(_3529._m1);
                    float _9745 = 0.5 * _9724.z;
                    float4 _9783 = _1460.sample(_1460Smplr, _3529._m7);
                    float4 _9790 = _1460.sample(_1460Smplr, _3529._m7);
                    float _9755 = fast::max(0.25, _9783.y) * (1.0 - (_9790.x * _335._m16));
                    float3 _16445;
                    _16445 = float3(0.0);
                    for (int _16444 = 0; _16444 < _335._m27; )
                    {
                        float3 _9843 = (_335._m29[_16444]._m1.xyz * _335._m29[_16444]._m1.w) * _335._m13;
                        _16445 += (powr(fast::max(mix(float3(dot(_9843, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9843, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16444]._m0.z, 0.0));
                        _16444++;
                        continue;
                    }
                    float3 _9778 = (powr(fast::max((powr(float3(2.0) + _917.sample(_917Smplr, _9724, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9755, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9745)) + (((_16445 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9755), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9745));
                    float3 _16457;
                    float3 _16460;
                    if (_335._m23 == 0)
                    {
                        int3 _9884 = clamp(int3(floor(((_3529._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9905 = ((((_9884.z * int(_335._m5._m3.y)) + _9884.y) * int(_335._m5._m3.x)) + _9884.x) * 2;
                        int _9911 = _9905 + 1;
                        float3 _16458;
                        float3 _16461;
                        _16461 = float3(0.0);
                        _16458 = float3(0.0);
                        float3 _17077;
                        float3 _17078;
                        for (int _16446 = 0; _16446 < _1371._m0[_9911]; _16461 = _17078, _16458 = _17077, _16446++)
                        {
                            int _9654 = _1371._m0[_9905] + _16446;
                            do
                            {
                                float3 _9948 = _2936._m1[_1388._m0[_9654]]._m0.xyz - _3529._m0;
                                float _9957 = fast::clamp(1.0 - (length(_9948) / _2936._m1[_1388._m0[_9654]]._m0.w), 0.0, 1.0);
                                if (_9957 <= 0.0)
                                {
                                    _17078 = _16461;
                                    _17077 = _16458;
                                    break;
                                }
                                float3 _9971 = fast::normalize(_335._m2 * float4(_9948, 0.0)).xyz;
                                float _9986 = dot(_9971, _16443);
                                float _16925;
                                if ((((_1047._m7 & 112) != int(0u)) || ((_1047._m7 & 8) != int(0u))) || (_1047._m13 != 0))
                                {
                                    _16925 = abs(_9986);
                                }
                                else
                                {
                                    _16925 = fast::max(0.0, _9986);
                                }
                                if ((_9957 * _16925) <= 0.0)
                                {
                                    _17078 = _16461;
                                    _17077 = _16458;
                                    break;
                                }
                                float3 _10058 = (_2936._m1[_1388._m0[_9654]]._m1.xyz * _2936._m1[_1388._m0[_9654]]._m1.w) * _335._m13;
                                float3 _10071 = powr(fast::max(mix(float3(dot(_10058, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10058, float3(_335._m14)) * _9957, float3(0.0)), float3(2.2000000476837158203125));
                                float _16983;
                                do
                                {
                                    if (_2936._m1[_1388._m0[_9654]]._m2.x < 0.0)
                                    {
                                        _16983 = 1.0;
                                        break;
                                    }
                                    float2 _10134 = float2(int2(_2184.get_width(), _2184.get_height()));
                                    float2 _10141 = _2936._m1[_1388._m0[_9654]]._m2 / _10134;
                                    float3 _10151 = _3529._m0 - _2936._m1[_1388._m0[_9654]]._m0.xyz;
                                    float _10163 = ((_2936._m1[_1388._m0[_9654]]._m0.w * 3.0) * (length(_10151) / _2936._m1[_1388._m0[_9654]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10185 = (_3529._m0 + ((_3529._m1 * _10163) * (1.0 - fast::max(dot(_3529._m1, fast::normalize(-_10151)), 0.0)))) - _2936._m1[_1388._m0[_9654]]._m0.xyz;
                                    float _10191 = length(_10185) / _2936._m1[_1388._m0[_9654]]._m0.w;
                                    float3 _10322 = abs(_10185);
                                    float _10324 = _10322.x;
                                    float _10326 = _10322.y;
                                    bool _10327 = _10324 >= _10326;
                                    bool _10335;
                                    if (_10327)
                                    {
                                        _10335 = _10324 >= _10322.z;
                                    }
                                    else
                                    {
                                        _10335 = _10327;
                                    }
                                    int _16928;
                                    if (_10335)
                                    {
                                        _16928 = (_10185.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10361 = _10326 >= _10324;
                                        bool _10369;
                                        if (_10361)
                                        {
                                            _10369 = _10326 >= _10322.z;
                                        }
                                        else
                                        {
                                            _10369 = _10361;
                                        }
                                        int _16930;
                                        if (_10369)
                                        {
                                            _16930 = (_10185.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16930 = (_10185.z > 0.0) ? 4 : 5;
                                        }
                                        _16928 = _16930;
                                    }
                                    float3 _16933;
                                    float3 _16938;
                                    if (_16928 == 0)
                                    {
                                        _16938 = float3(0.0, -1.0, 0.0);
                                        _16933 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16934;
                                        float3 _16939;
                                        if (_16928 == 1)
                                        {
                                            _16939 = float3(0.0, -1.0, 0.0);
                                            _16934 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16935;
                                            float3 _16940;
                                            if (_16928 == 2)
                                            {
                                                _16940 = float3(0.0, 0.0, 1.0);
                                                _16935 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10433 = _16928 == 3;
                                                float3 _16936;
                                                if (_10433)
                                                {
                                                    _16936 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16936 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16928 == 4));
                                                }
                                                _16940 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10433));
                                                _16935 = _16936;
                                            }
                                            _16939 = _16940;
                                            _16934 = _16935;
                                        }
                                        _16938 = _16939;
                                        _16933 = _16934;
                                    }
                                    float2 _10203 = float2(0.5) / _10134;
                                    float2 _10206 = _10141 + _10203;
                                    float2 _10212 = (_10141 + float2(0.03125)) - _10203;
                                    float _10219 = _9957 * fast::clamp(1.0 - (_3539 * 0.00048828125), 0.0, 1.0);
                                    int _16943;
                                    if (_10219 > 0.300000011920928955078125)
                                    {
                                        _16943 = 1;
                                    }
                                    else
                                    {
                                        _16943 = (_10219 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10232 = max(1, (_335._m18 / _16943));
                                    float _16945;
                                    _16945 = 0.0;
                                    float _10306;
                                    for (int _16944 = 0; _16944 < _10232; _16945 = _10306, _16944++)
                                    {
                                        float3 _10278 = _10185 + (((_16933 * ((_9286 * _2451[_16944].x) - (_9284 * _2451[_16944].y))) - (_16938 * ((_9284 * _2451[_16944].x) + (_9286 * _2451[_16944].y)))) * _10163);
                                        float3 _10450 = abs(_10278);
                                        float _10452 = _10450.x;
                                        float _10454 = _10450.y;
                                        bool _10455 = _10452 >= _10454;
                                        bool _10463;
                                        if (_10455)
                                        {
                                            _10463 = _10452 >= _10450.z;
                                        }
                                        else
                                        {
                                            _10463 = _10455;
                                        }
                                        float _16946;
                                        float _16951;
                                        float _16956;
                                        int _16961;
                                        if (_10463)
                                        {
                                            bool _10469 = _10278.x > 0.0;
                                            float _16947;
                                            if (_10469)
                                            {
                                                _16947 = -_10278.z;
                                            }
                                            else
                                            {
                                                _16947 = _10278.z;
                                            }
                                            _16961 = _10469 ? 0 : 1;
                                            _16956 = _10452;
                                            _16951 = -_10278.y;
                                            _16946 = _16947;
                                        }
                                        else
                                        {
                                            bool _10489 = _10454 >= _10452;
                                            bool _10497;
                                            if (_10489)
                                            {
                                                _10497 = _10454 >= _10450.z;
                                            }
                                            else
                                            {
                                                _10497 = _10489;
                                            }
                                            float _16948;
                                            float _16953;
                                            float _16958;
                                            int _16963;
                                            if (_10497)
                                            {
                                                bool _10503 = _10278.y > 0.0;
                                                float _16954;
                                                if (_10503)
                                                {
                                                    _16954 = _10278.z;
                                                }
                                                else
                                                {
                                                    _16954 = -_10278.z;
                                                }
                                                _16963 = _10503 ? 2 : 3;
                                                _16958 = _10454;
                                                _16953 = _16954;
                                                _16948 = _10278.x;
                                            }
                                            else
                                            {
                                                bool _10521 = _10278.z > 0.0;
                                                float _16950;
                                                if (_10521)
                                                {
                                                    _16950 = _10278.x;
                                                }
                                                else
                                                {
                                                    _16950 = -_10278.x;
                                                }
                                                _16963 = _10521 ? 4 : 5;
                                                _16958 = _10450.z;
                                                _16953 = -_10278.y;
                                                _16948 = _16950;
                                            }
                                            _16961 = _16963;
                                            _16956 = _16958;
                                            _16951 = _16953;
                                            _16946 = _16948;
                                        }
                                        float2 _10546 = (float2(_16946, _16951) / float2(2.0 * _16956)) + float2(0.5);
                                        _10546.y = 1.0 - _10546.y;
                                        float3 _10302 = float3(fast::clamp(_10141 + (_10546 * float2(0.03125)), _10206, _10212), _10191);
                                        float _16966;
                                        do
                                        {
                                            if (_16961 == 0)
                                            {
                                                _16966 = _2184.sample_compare(_2184Smplr, _10302.xy, _10191);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16961 == 1)
                                                {
                                                    _16966 = _2195.sample_compare(_2195Smplr, _10302.xy, _10191);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16961 == 2)
                                                    {
                                                        _16966 = _2206.sample_compare(_2206Smplr, _10302.xy, _10191);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16961 == 3)
                                                        {
                                                            _16966 = _2217.sample_compare(_2217Smplr, _10302.xy, _10191);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16961 == 4)
                                                            {
                                                                _16966 = _2228.sample_compare(_2228Smplr, _10302.xy, _10191);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16966 = _2235.sample_compare(_2235Smplr, _10302.xy, _10191);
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
                                        _10306 = _16945 + _16966;
                                    }
                                    _16983 = _16945 / float(_10232);
                                    break;
                                } while(false);
                                if (_16983 <= 0.0)
                                {
                                    _17078 = _16461;
                                    _17077 = _16458;
                                    break;
                                }
                                float _10621 = fast::max(0.0, _9986);
                                float3 _10626 = fast::normalize(_9971 + _3534);
                                float _10639 = fast::max(0.0, dot(_3534, _16443));
                                float _10641 = _16442.w + 2.0;
                                float _10642 = 2.0 / _10641;
                                float _10648 = 1.0 - _10642;
                                float _10701 = 1.0 - fast::clamp(fast::max(0.0, dot(_10626, _3534)), 0.0, 1.0);
                                float _10704 = _10701 * _10701;
                                _17078 = _16461 + ((_10071 * _16925) * _16983);
                                _17077 = _16458 + (((_10071 * _16983) * (_16052.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9398, fast::max(_9400, _9402)), 0.0, 1.0)) - _16052.xyz) * ((_10704 * _10704) * _10701)))) * ((((_10641 * 0.5) * powr(fast::max(0.0, dot(_10626, _16443)), _16442.w)) * (0.5 / fast::max((_10639 * sqrt(((_10621 * _10621) * _10648) + _10642)) + (_10621 * sqrt(((_10639 * _10639) * _10648) + _10642)), 9.9999997473787516355514526367188e-05))) * _10621));
                                break;
                            } while(false);
                        }
                        _16460 = _16461;
                        _16457 = _16458;
                    }
                    else
                    {
                        _16460 = float3(0.0);
                        _16457 = float3(0.0);
                    }
                    float3 _16456;
                    float3 _16459;
                    _16459 = _16460;
                    _16456 = _16457;
                    spvUnsafeArray<uint4, 4> _9622;
                    float3 _17806;
                    float3 _17807;
                    for (int _16447 = 0; _16447 < _2966._m0; _16459 = _17807, _16456 = _17806, _16447++)
                    {
                        _9622[0] = _2973._m0[0u];
                        _9622[1] = _2973._m0[1u];
                        _9622[2] = _2973._m0[2u];
                        _9622[3] = _2973._m0[3u];
                        if ((_9622[_16447 >> 7][(_16447 >> 5) & 3] & (1u << uint(_16447 & 31))) != 0u)
                        {
                            float3 _16897;
                            float3 _16898;
                            do
                            {
                                float3 _10770 = _2966._m1[_16447]._m0.xyz - _3529._m0;
                                float _10779 = fast::clamp(1.0 - (length(_10770) / _2966._m1[_16447]._m0.w), 0.0, 1.0);
                                if (_10779 <= 0.0)
                                {
                                    _16898 = _16459;
                                    _16897 = _16456;
                                    break;
                                }
                                float3 _10793 = fast::normalize(_335._m2 * float4(_10770, 0.0)).xyz;
                                float _10808 = dot(_10793, _16443);
                                float _16745;
                                if ((((_1047._m7 & 112) != int(0u)) || ((_1047._m7 & 8) != int(0u))) || (_1047._m13 != 0))
                                {
                                    _16745 = abs(_10808);
                                }
                                else
                                {
                                    _16745 = fast::max(0.0, _10808);
                                }
                                if ((_10779 * _16745) <= 0.0)
                                {
                                    _16898 = _16459;
                                    _16897 = _16456;
                                    break;
                                }
                                float3 _10880 = (_2966._m1[_16447]._m1.xyz * _2966._m1[_16447]._m1.w) * _335._m13;
                                float3 _10893 = powr(fast::max(mix(float3(dot(_10880, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10880, float3(_335._m14)) * _10779, float3(0.0)), float3(2.2000000476837158203125));
                                float _16803;
                                do
                                {
                                    if (_2966._m1[_16447]._m2.x < 0.0)
                                    {
                                        _16803 = 1.0;
                                        break;
                                    }
                                    float2 _10956 = float2(int2(_2184.get_width(), _2184.get_height()));
                                    float2 _10963 = _2966._m1[_16447]._m2 / _10956;
                                    float3 _10973 = _3529._m0 - _2966._m1[_16447]._m0.xyz;
                                    float _10985 = ((_2966._m1[_16447]._m0.w * 3.0) * (length(_10973) / _2966._m1[_16447]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11007 = (_3529._m0 + ((_3529._m1 * _10985) * (1.0 - fast::max(dot(_3529._m1, fast::normalize(-_10973)), 0.0)))) - _2966._m1[_16447]._m0.xyz;
                                    float _11013 = length(_11007) / _2966._m1[_16447]._m0.w;
                                    float3 _11144 = abs(_11007);
                                    float _11146 = _11144.x;
                                    float _11148 = _11144.y;
                                    bool _11149 = _11146 >= _11148;
                                    bool _11157;
                                    if (_11149)
                                    {
                                        _11157 = _11146 >= _11144.z;
                                    }
                                    else
                                    {
                                        _11157 = _11149;
                                    }
                                    int _16748;
                                    if (_11157)
                                    {
                                        _16748 = (_11007.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11183 = _11148 >= _11146;
                                        bool _11191;
                                        if (_11183)
                                        {
                                            _11191 = _11148 >= _11144.z;
                                        }
                                        else
                                        {
                                            _11191 = _11183;
                                        }
                                        int _16750;
                                        if (_11191)
                                        {
                                            _16750 = (_11007.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16750 = (_11007.z > 0.0) ? 4 : 5;
                                        }
                                        _16748 = _16750;
                                    }
                                    float3 _16753;
                                    float3 _16758;
                                    if (_16748 == 0)
                                    {
                                        _16758 = float3(0.0, -1.0, 0.0);
                                        _16753 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16754;
                                        float3 _16759;
                                        if (_16748 == 1)
                                        {
                                            _16759 = float3(0.0, -1.0, 0.0);
                                            _16754 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16755;
                                            float3 _16760;
                                            if (_16748 == 2)
                                            {
                                                _16760 = float3(0.0, 0.0, 1.0);
                                                _16755 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11255 = _16748 == 3;
                                                float3 _16756;
                                                if (_11255)
                                                {
                                                    _16756 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16756 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16748 == 4));
                                                }
                                                _16760 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11255));
                                                _16755 = _16756;
                                            }
                                            _16759 = _16760;
                                            _16754 = _16755;
                                        }
                                        _16758 = _16759;
                                        _16753 = _16754;
                                    }
                                    float2 _11025 = float2(0.5) / _10956;
                                    float2 _11028 = _10963 + _11025;
                                    float2 _11034 = (_10963 + float2(0.03125)) - _11025;
                                    float _11041 = _10779 * fast::clamp(1.0 - (_3539 * 0.00048828125), 0.0, 1.0);
                                    int _16763;
                                    if (_11041 > 0.300000011920928955078125)
                                    {
                                        _16763 = 1;
                                    }
                                    else
                                    {
                                        _16763 = (_11041 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11054 = max(1, (_335._m18 / _16763));
                                    float _16765;
                                    _16765 = 0.0;
                                    float _11128;
                                    for (int _16764 = 0; _16764 < _11054; _16765 = _11128, _16764++)
                                    {
                                        float3 _11100 = _11007 + (((_16753 * ((_9286 * _2451[_16764].x) - (_9284 * _2451[_16764].y))) - (_16758 * ((_9284 * _2451[_16764].x) + (_9286 * _2451[_16764].y)))) * _10985);
                                        float3 _11272 = abs(_11100);
                                        float _11274 = _11272.x;
                                        float _11276 = _11272.y;
                                        bool _11277 = _11274 >= _11276;
                                        bool _11285;
                                        if (_11277)
                                        {
                                            _11285 = _11274 >= _11272.z;
                                        }
                                        else
                                        {
                                            _11285 = _11277;
                                        }
                                        float _16766;
                                        float _16771;
                                        float _16776;
                                        int _16781;
                                        if (_11285)
                                        {
                                            bool _11291 = _11100.x > 0.0;
                                            float _16767;
                                            if (_11291)
                                            {
                                                _16767 = -_11100.z;
                                            }
                                            else
                                            {
                                                _16767 = _11100.z;
                                            }
                                            _16781 = _11291 ? 0 : 1;
                                            _16776 = _11274;
                                            _16771 = -_11100.y;
                                            _16766 = _16767;
                                        }
                                        else
                                        {
                                            bool _11311 = _11276 >= _11274;
                                            bool _11319;
                                            if (_11311)
                                            {
                                                _11319 = _11276 >= _11272.z;
                                            }
                                            else
                                            {
                                                _11319 = _11311;
                                            }
                                            float _16768;
                                            float _16773;
                                            float _16778;
                                            int _16783;
                                            if (_11319)
                                            {
                                                bool _11325 = _11100.y > 0.0;
                                                float _16774;
                                                if (_11325)
                                                {
                                                    _16774 = _11100.z;
                                                }
                                                else
                                                {
                                                    _16774 = -_11100.z;
                                                }
                                                _16783 = _11325 ? 2 : 3;
                                                _16778 = _11276;
                                                _16773 = _16774;
                                                _16768 = _11100.x;
                                            }
                                            else
                                            {
                                                bool _11343 = _11100.z > 0.0;
                                                float _16770;
                                                if (_11343)
                                                {
                                                    _16770 = _11100.x;
                                                }
                                                else
                                                {
                                                    _16770 = -_11100.x;
                                                }
                                                _16783 = _11343 ? 4 : 5;
                                                _16778 = _11272.z;
                                                _16773 = -_11100.y;
                                                _16768 = _16770;
                                            }
                                            _16781 = _16783;
                                            _16776 = _16778;
                                            _16771 = _16773;
                                            _16766 = _16768;
                                        }
                                        float2 _11368 = (float2(_16766, _16771) / float2(2.0 * _16776)) + float2(0.5);
                                        _11368.y = 1.0 - _11368.y;
                                        float3 _11124 = float3(fast::clamp(_10963 + (_11368 * float2(0.03125)), _11028, _11034), _11013);
                                        float _16786;
                                        do
                                        {
                                            if (_16781 == 0)
                                            {
                                                _16786 = _2184.sample_compare(_2184Smplr, _11124.xy, _11013);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16781 == 1)
                                                {
                                                    _16786 = _2195.sample_compare(_2195Smplr, _11124.xy, _11013);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16781 == 2)
                                                    {
                                                        _16786 = _2206.sample_compare(_2206Smplr, _11124.xy, _11013);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16781 == 3)
                                                        {
                                                            _16786 = _2217.sample_compare(_2217Smplr, _11124.xy, _11013);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16781 == 4)
                                                            {
                                                                _16786 = _2228.sample_compare(_2228Smplr, _11124.xy, _11013);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16786 = _2235.sample_compare(_2235Smplr, _11124.xy, _11013);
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
                                        _11128 = _16765 + _16786;
                                    }
                                    _16803 = _16765 / float(_11054);
                                    break;
                                } while(false);
                                if (_16803 <= 0.0)
                                {
                                    _16898 = _16459;
                                    _16897 = _16456;
                                    break;
                                }
                                float _11443 = fast::max(0.0, _10808);
                                float3 _11448 = fast::normalize(_10793 + _3534);
                                float _11461 = fast::max(0.0, dot(_3534, _16443));
                                float _11463 = _16442.w + 2.0;
                                float _11464 = 2.0 / _11463;
                                float _11470 = 1.0 - _11464;
                                float _11523 = 1.0 - fast::clamp(fast::max(0.0, dot(_11448, _3534)), 0.0, 1.0);
                                float _11526 = _11523 * _11523;
                                _16898 = _16459 + ((_10893 * _16745) * _16803);
                                _16897 = _16456 + (((_10893 * _16803) * (_16052.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9398, fast::max(_9400, _9402)), 0.0, 1.0)) - _16052.xyz) * ((_11526 * _11526) * _11523)))) * ((((_11463 * 0.5) * powr(fast::max(0.0, dot(_11448, _16443)), _16442.w)) * (0.5 / fast::max((_11461 * sqrt(((_11443 * _11443) * _11470) + _11464)) + (_11443 * sqrt(((_11461 * _11461) * _11470) + _11464)), 9.9999997473787516355514526367188e-05))) * _11443));
                                break;
                            } while(false);
                            _17807 = _16898;
                            _17806 = _16897;
                        }
                        else
                        {
                            _17807 = _16459;
                            _17806 = _16456;
                        }
                    }
                    float3 _16510;
                    do
                    {
                        float4 _11642 = _1445.sample(_1445Smplr, _3529._m7);
                        float3 _11650 = ((_11642.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11568 = length(_11650);
                        if (_11568 == 0.0)
                        {
                            _16510 = _16459;
                            break;
                        }
                        float _11594 = _11568 * ((dot(_3529._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11650)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11594 == 0.0)
                        {
                            _16510 = _16459;
                            break;
                        }
                        float3 _11610 = (_3529._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11665 = floor(_11610);
                        float3 _11668 = _11610 - _11665;
                        float3 _11676 = (_11668 * _11668) * (float3(3.0) - (_11668 * 2.0));
                        float3 _11750 = fract(_11665 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11759 = _11750 + float3(dot(_11750, _11750.yxz + float3(19.1900005340576171875)));
                        float _11761 = _11759.x;
                        float _11763 = _11759.y;
                        float _11766 = _11759.z;
                        float3 _11793 = fract((_11665 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11802 = _11793 + float3(dot(_11793, _11793.yxz + float3(19.1900005340576171875)));
                        float _11804 = _11802.x;
                        float _11806 = _11802.y;
                        float _11809 = _11802.z;
                        float _11690 = _11676.x;
                        float3 _11836 = fract((_11665 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11845 = _11836 + float3(dot(_11836, _11836.yxz + float3(19.1900005340576171875)));
                        float _11847 = _11845.x;
                        float _11849 = _11845.y;
                        float _11852 = _11845.z;
                        float3 _11879 = fract((_11665 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11888 = _11879 + float3(dot(_11879, _11879.yxz + float3(19.1900005340576171875)));
                        float _11890 = _11888.x;
                        float _11892 = _11888.y;
                        float _11895 = _11888.z;
                        float _11708 = _11676.z;
                        float3 _11922 = fract((_11665 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11931 = _11922 + float3(dot(_11922, _11922.yxz + float3(19.1900005340576171875)));
                        float _11933 = _11931.x;
                        float _11935 = _11931.y;
                        float _11938 = _11931.z;
                        float3 _11965 = fract((_11665 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11974 = _11965 + float3(dot(_11965, _11965.yxz + float3(19.1900005340576171875)));
                        float _11976 = _11974.x;
                        float _11978 = _11974.y;
                        float _11981 = _11974.z;
                        float3 _12008 = fract((_11665 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12017 = _12008 + float3(dot(_12008, _12008.yxz + float3(19.1900005340576171875)));
                        float _12019 = _12017.x;
                        float _12021 = _12017.y;
                        float _12024 = _12017.z;
                        float3 _12051 = fract((_11665 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12060 = _12051 + float3(dot(_12051, _12051.yxz + float3(19.1900005340576171875)));
                        float _12062 = _12060.x;
                        float _12064 = _12060.y;
                        float _12067 = _12060.z;
                        float _11745 = mix(mix(mix(dot(_11668, float3(-1.0) + (fract(float3((_11761 + _11763) * _11766, (_11761 + _11766) * _11763, (_11763 + _11766) * _11761)) * 2.0)), dot(_11668 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11804 + _11806) * _11809, (_11804 + _11809) * _11806, (_11806 + _11809) * _11804)) * 2.0)), _11690), mix(dot(_11668 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11847 + _11849) * _11852, (_11847 + _11852) * _11849, (_11849 + _11852) * _11847)) * 2.0)), dot(_11668 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11890 + _11892) * _11895, (_11890 + _11895) * _11892, (_11892 + _11895) * _11890)) * 2.0)), _11690), _11708), mix(mix(dot(_11668 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11933 + _11935) * _11938, (_11933 + _11938) * _11935, (_11935 + _11938) * _11933)) * 2.0)), dot(_11668 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11976 + _11978) * _11981, (_11976 + _11981) * _11978, (_11978 + _11981) * _11976)) * 2.0)), _11690), mix(dot(_11668 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12019 + _12021) * _12024, (_12019 + _12024) * _12021, (_12021 + _12024) * _12019)) * 2.0)), dot(_11668 - float3(1.0), float3(-1.0) + (fract(float3((_12062 + _12064) * _12067, (_12062 + _12067) * _12064, (_12064 + _12067) * _12062)) * 2.0)), _11690), _11708), _11676.y);
                        _16510 = _16459 + fast::max(float3(0.0), ((_9778 + _16459) * _11594) * fast::clamp(powr(1.019999980926513671875 - abs(_11745), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12112 = (_1047._m7 & 112) != int(0u);
                    bool _12116 = (_1047._m7 & 8) != int(0u);
                    bool _12119 = _1047._m13 != 0;
                    float3 _16512;
                    float3 _16513;
                    _16513 = _16510;
                    _16512 = _16456;
                    float3 _17820;
                    float3 _17821;
                    float _17966;
                    float _16660;
                    for (int _16511 = 0; _16511 < _335._m27; _16660 = _17966, _16513 = _17821, _16512 = _17820, _16511++)
                    {
                        float3 _12139 = fast::normalize(_335._m2 * float4(_335._m29[_16511]._m0.xyz, 0.0)).xyz;
                        float _12143 = dot(_12139, _16443);
                        float _16628;
                        if ((_12112 || _12116) || _12119)
                        {
                            _16628 = abs(_12143);
                        }
                        else
                        {
                            _16628 = fast::max(0.0, _12143);
                        }
                        if (_16628 <= 0.0)
                        {
                            _17966 = _16660;
                            _17821 = _16513;
                            _17820 = _16512;
                            continue;
                        }
                        float _16674;
                        if (_335._m29[_16511]._m5 > 0.0)
                        {
                            float _12258 = mix(1.0, _1639.sample(_1639Smplr, (((_3529._m0.xy + (_335._m41.xy * (_335._m41.z - _3529._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16511]._m5 * fast::clamp(1.0 - ((_3529._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                            if (_12258 <= 0.0)
                            {
                                _17966 = _16660;
                                _17821 = _16513;
                                _17820 = _16512;
                                continue;
                            }
                            _16674 = _12258;
                        }
                        else
                        {
                            _16674 = 1.0;
                        }
                        float _16655;
                        do
                        {
                            if (_335._m29[_16511]._m3 == 0)
                            {
                                _16655 = 1.0;
                                break;
                            }
                            float2 _12310 = float2(1.0) / float2(int3(_1754.get_width(), _1754.get_height(), _1754.get_array_size()).xy);
                            bool _16647;
                            float _16656;
                            int _16631 = 0;
                            for (;;)
                            {
                                if (_16631 < _335._m29[_16511]._m3)
                                {
                                    int _12393 = _16631 / 4;
                                    int _12395 = spvSMod(_16631, 4);
                                    float4 _12411 = _335._m29[_16511]._m7[_16631] * float4(_3529._m0 + (_9724 * _335._m29[_16511]._m2[_12393][_12395]), 1.0);
                                    float _12414 = _12411.x * 0.5;
                                    float _12415 = _12414 + 0.5;
                                    float _12418 = _12411.y * 0.5;
                                    float _12419 = 0.5 - _12418;
                                    float _12421 = _12411.z;
                                    float3 _12422 = float3(_12415, _12419, _12421);
                                    float _12438 = _12310.x * 2.0;
                                    float _12439 = fast::min(fast::min(_12415, _12419), fast::min(0.5 - _12414, _12418 + 0.5)) - _12438;
                                    if ((isunordered(_12439, 0.0) || _12439 < 0.0))
                                    {
                                        _16631++;
                                        continue;
                                    }
                                    float _12487 = float(_335._m29[_16511]._m4 + _16631);
                                    int _16632;
                                    float _16633;
                                    _16633 = 0.0;
                                    _16632 = -1;
                                    float _16654;
                                    for (; _16632 <= 1; _16633 = _16654, _16632++)
                                    {
                                        _16654 = _16633;
                                        for (int _16652 = -1; _16652 <= 1; )
                                        {
                                            float4 _12514 = float4(_12422.xy + (float2(float(_16632), float(_16652)) * _12310), _12487, _12421);
                                            _16654 += _1754.sample_compare(_1754Smplr, _12514.xy, uint(rint(_12514.z)), _12421);
                                            _16652++;
                                            continue;
                                        }
                                    }
                                    float _12528 = _16633 * 0.111111111938953399658203125;
                                    int _12459 = _16631 + 1;
                                    bool _12465 = _335._m29[_16511]._m6 > 0.0;
                                    float _16634;
                                    if ((_12459 == _335._m29[_16511]._m3) && _12465)
                                    {
                                        _16634 = mix(1.0, _12528, fast::clamp(_12439 / _335._m29[_16511]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16634 = _12528;
                                    }
                                    float _12335 = _12439 * 10.0;
                                    bool _12337 = _12335 < 1.0;
                                    bool _12344;
                                    if (_12337)
                                    {
                                        _12344 = _12459 < _335._m29[_16511]._m3;
                                    }
                                    else
                                    {
                                        _12344 = _12337;
                                    }
                                    float _16644;
                                    if (_12344)
                                    {
                                        float4 _12553 = _335._m29[_16511]._m7[_12459] * float4(_3529._m0 + (_9724 * _335._m29[_16511]._m2[_12459 / 4][spvSMod(_12459, 4)]), 1.0);
                                        float _12556 = _12553.x * 0.5;
                                        float _12557 = _12556 + 0.5;
                                        float _12560 = _12553.y * 0.5;
                                        float _12561 = 0.5 - _12560;
                                        float _12563 = _12553.z;
                                        float3 _12564 = float3(_12557, _12561, _12563);
                                        float _12581 = fast::min(fast::min(_12557, _12561), fast::min(0.5 - _12556, _12560 + 0.5)) - _12438;
                                        float _16645;
                                        if (_12581 >= 0.0)
                                        {
                                            float _12629 = float(_335._m29[_16511]._m4 + _12459);
                                            int _16639;
                                            float _16640;
                                            _16640 = 0.0;
                                            _16639 = -1;
                                            float _16651;
                                            for (; _16639 <= 1; _16640 = _16651, _16639++)
                                            {
                                                _16651 = _16640;
                                                for (int _16649 = -1; _16649 <= 1; )
                                                {
                                                    float4 _12656 = float4(_12564.xy + (float2(float(_16639), float(_16649)) * _12310), _12629, _12563);
                                                    _16651 += _1754.sample_compare(_1754Smplr, _12656.xy, uint(rint(_12656.z)), _12563);
                                                    _16649++;
                                                    continue;
                                                }
                                            }
                                            float _12670 = _16640 * 0.111111111938953399658203125;
                                            float _16641;
                                            if (((_16631 + 2) == _335._m29[_16511]._m3) && _12465)
                                            {
                                                _16641 = mix(1.0, _12670, fast::clamp(_12581 / _335._m29[_16511]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16641 = _12670;
                                            }
                                            _16645 = mix(_16641, _16634, _12335);
                                        }
                                        else
                                        {
                                            float _16646;
                                            if (_12465)
                                            {
                                                _16646 = mix(1.0, _16634, _12335);
                                            }
                                            else
                                            {
                                                _16646 = _16634;
                                            }
                                            _16645 = _16646;
                                        }
                                        _16644 = _16645;
                                    }
                                    else
                                    {
                                        _16644 = _16634;
                                    }
                                    _16656 = _16644;
                                    _16647 = true;
                                    break;
                                }
                                else
                                {
                                    _16656 = _16660;
                                    _16647 = false;
                                    break;
                                }
                            }
                            if (_16647)
                            {
                                _16655 = _16656;
                                break;
                            }
                            _16655 = 1.0;
                            break;
                        } while(false);
                        float _12185 = _16674 * _16655;
                        if (_12185 <= 0.0)
                        {
                            _17966 = _16655;
                            _17821 = _16513;
                            _17820 = _16512;
                            continue;
                        }
                        float3 _12690 = (_335._m29[_16511]._m1.xyz * _335._m29[_16511]._m1.w) * _335._m13;
                        float3 _12703 = powr(fast::max(mix(float3(dot(_12690, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12690, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12722 = fast::max(0.0, _12143);
                        float3 _12727 = fast::normalize(_12139 + _3534);
                        float _12740 = fast::max(0.0, dot(_3534, _16443));
                        float _12742 = _16442.w + 2.0;
                        float _12743 = 2.0 / _12742;
                        float _12749 = 1.0 - _12743;
                        float _12802 = 1.0 - fast::clamp(fast::max(0.0, dot(_12727, _3534)), 0.0, 1.0);
                        float _12805 = _12802 * _12802;
                        _17966 = _16655;
                        _17821 = _16513 + ((_12703 * _16628) * _12185);
                        _17820 = _16512 + (((_12703 * _12185) * (_16052.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9398, fast::max(_9400, _9402)), 0.0, 1.0)) - _16052.xyz) * ((_12805 * _12805) * _12802)))) * ((((_12742 * 0.5) * powr(fast::max(0.0, dot(_12727, _16443)), _16442.w)) * (0.5 / fast::max((_12740 * sqrt(((_12722 * _12722) * _12749) + _12743)) + (_12722 * sqrt(((_12740 * _12740) * _12749) + _12743)), 9.9999997473787516355514526367188e-05))) * _12722));
                    }
                    _16520 = _16512;
                    _16515 = _16513;
                    _16514 = _9778;
                }
                else
                {
                    _16520 = float3(0.0);
                    _16515 = float3(0.0);
                    _16514 = float3(0.0);
                }
                float3 _16529;
                float3 _16530;
                float3 _16531;
                if (_9272 > 0.0)
                {
                    float3 _9310 = float3(_9272);
                    bool _12853;
                    if (_3549)
                    {
                        _12853 = (_1047._m7 & 120) == 0;
                    }
                    else
                    {
                        _12853 = _3549;
                    }
                    float3 _12856 = fast::normalize(_3529._m1);
                    float3 _16517;
                    _16517 = float3(0.0);
                    float3 _17822;
                    for (int _16516 = 0; _16516 < _335._m27; _16517 = _17822, _16516++)
                    {
                        float _12869 = dot(_335._m29[_16516]._m0.xyz, _12856);
                        float _16606;
                        if (_12853)
                        {
                            _16606 = fast::max(0.0, _12869);
                        }
                        else
                        {
                            _16606 = abs(_12869);
                        }
                        if (_16606 <= 0.0)
                        {
                            _17822 = _16517;
                            continue;
                        }
                        float _16608;
                        if (_335._m29[_16516]._m5 > 0.0)
                        {
                            _16608 = mix(1.0, _1639.sample(_1639Smplr, (((_3529._m0.xy + (_335._m41.xy * (_335._m41.z - _3529._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16516]._m5 * fast::clamp(1.0 - ((_3529._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16608 = 1.0;
                        }
                        float _16621;
                        if (_16608 > 0.0)
                        {
                            float _16611;
                            do
                            {
                                int _12985 = _335._m29[_16516]._m3 - 1;
                                if (_12985 < 0)
                                {
                                    _16611 = 1.0;
                                    break;
                                }
                                float4 _13066 = _335._m29[_16516]._m7[_12985] * float4(_3529._m0 + (_12856 * _335._m29[_16516]._m2[_12985 / 4][spvSMod(_12985, 4)]), 1.0);
                                float _13069 = _13066.x * 0.5;
                                float _13070 = _13069 + 0.5;
                                float _13073 = _13066.y * 0.5;
                                float _13074 = 0.5 - _13073;
                                float _13076 = _13066.z;
                                float _13094 = fast::min(fast::min(_13070, _13074), fast::min(0.5 - _13069, _13073 + 0.5)) - ((float2(1.0) / float2(int3(_1754.get_width(), _1754.get_height(), _1754.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13094, 0.0) || _13094 < 0.0))
                                {
                                    _16611 = 1.0;
                                    break;
                                }
                                float4 _13021 = float4(_13070, _13074, float(_335._m29[_16516]._m4 + _12985), _13076);
                                float _13023 = _1754.sample_compare(_1754Smplr, _13021.xy, uint(rint(_13021.z)), _13076);
                                float _16610;
                                if (_335._m29[_16516]._m6 > 0.0)
                                {
                                    _16610 = mix(1.0, _13023, fast::clamp(_13094 / _335._m29[_16516]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16610 = _13023;
                                }
                                _16611 = _16610;
                                break;
                            } while(false);
                            _16621 = _16608 * _16611;
                        }
                        else
                        {
                            _16621 = _16608;
                        }
                        float3 _13116 = (_335._m29[_16516]._m1.xyz * _335._m29[_16516]._m1.w) * _335._m13;
                        _17822 = _16517 + ((powr(fast::max(mix(float3(dot(_13116, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13116, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16606) * _16621);
                    }
                    _16531 = mix(_16514, _3529._m9, _9310);
                    _16530 = mix(_16515, _3529._m10 + _16517, _9310);
                    _16529 = _16520 * (1.0 - _9272);
                }
                else
                {
                    _16531 = _16514;
                    _16530 = _16515;
                    _16529 = _16520;
                }
                float4 _3825 = out.m_3523;
                float3 _13150 = powr(fast::max((powr(fast::max(_3825.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16531 * (1.0 - (in.m_3501 * _335._m16))) + _16530, float3(_1047._m18))) + (_16529 * _1047._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3523.x = _13150.x;
                out.m_3523.y = _13150.y;
                out.m_3523.z = _13150.z;
            }
            if ((_1047._m13 & 262144) == 262144)
            {
                float4 _3851 = out.m_3523;
                float3 _3853 = _3851.xyz + (_16346.xyz * _1047._m19);
                out.m_3523.x = _3853.x;
                out.m_3523.y = _3853.y;
                out.m_3523.z = _3853.z;
            }
            float4 _3861 = out.m_3523;
            float4 _16604;
            do
            {
                float _13278 = _335._m6.w * _335._m34;
                float3 _13352 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _13353 = -_13352;
                float _13305 = _13353.z;
                float _13309 = fast::min(_13305, _3529._m0.z);
                float _13313 = fast::max(_13305, _3529._m0.z);
                float _13316 = _13313 - _13309;
                float _16581;
                if (_13316 > 1.0)
                {
                    _16581 = ((fast::min(_13313, _335._m35) - fast::min(_13309, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_13309, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_13313, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _13316;
                }
                else
                {
                    _16581 = exp((-fast::max((0.5 * (_13309 + _13313)) - _335._m35, 0.0)) / _335._m37);
                }
                float _13292 = _13278 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3539 * mix(_16581, 1.0, _335._m36));
                float _16586;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _16586 = 0.0;
                        break;
                    }
                    float _16582;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _16582 = 0.0;
                            break;
                        }
                        _16582 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_13353, _3529._m0));
                        break;
                    } while(false);
                    float _16585;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _16585 = 0.0;
                            break;
                        }
                        float _16584;
                        _16584 = 0.0;
                        for (int _16583 = 0; _16583 < 16; )
                        {
                            float2 _13520 = mix(_13353.xy, _3529._m0.xy, float2((float(_16583) + 0.5) * 0.0625));
                            float2 _13531 = fast::min(_13520 - _335._m8.xy, _335._m8.zw - _13520);
                            _16584 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13531.x, _13531.y)));
                            _16583++;
                            continue;
                        }
                        _16585 = 1.0 - exp(-(((_16584 * 0.375) * distance(_13353.xy, _3529._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _16586 = _335._m6.w * fast::max(_16582, _16585);
                    break;
                } while(false);
                float _16593;
                if ((_1047._m13 & 16777216) == 16777216)
                {
                    _16593 = 1.0 - smoothstep(_1047._m23, _1047._m24, _3539);
                }
                else
                {
                    _16593 = 1.0;
                }
                if ((_1047._m13 & 67108864) == 67108864)
                {
                    float3 _13192 = mix(_3861.xyz, _335._m6.xyz, float3(_13292));
                    float4 _16297;
                    _16297.x = _13192.x;
                    _16297.y = _13192.y;
                    _16297.z = _13192.z;
                    float3 _13571 = fast::normalize(_3529._m0 + _13352);
                    float4 _13605 = _917.sample(_917Smplr, float3(-_13571.x, _13571.yz));
                    float _13628 = fast::max(dot(_13571, _335._m31.xyz), 0.0);
                    float _13632 = 1.0 - abs(_13571.z);
                    float _16599;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16599 = 0.0;
                            break;
                        }
                        float3 _13687 = fast::normalize(_13571);
                        float _13689 = _13687.z;
                        float _16598;
                        if (_13689 > 0.0)
                        {
                            _16598 = fast::clamp((fast::max(_335._m35 - _13305, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13305, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13689 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16598 = 1.0;
                        }
                        _16599 = (_13278 * (1.0 - smoothstep(0.0, _335._m7.z, _13689))) * mix(_16598, 1.0, _335._m36);
                        break;
                    } while(false);
                    _16604 = float4(mix(_16297.xyz, mix((_13605.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13628 * _13628) * _13628) * _13628) * _13632) * _13632) + (0.5 * powr(_13628, 64.0)))), _335._m6.xyz, float3(fast::max(_16599, _335._m6.w * _335._m30.w))), float3(_16586)), _3861.w * _16593);
                    break;
                }
                float4 _16605;
                if (_1047._m25 < 0.0)
                {
                    float3 _13229 = mix(_3861.xyz, _335._m6.xyz, float3(_13292));
                    float4 _16319 = _3861;
                    _16319.x = _13229.x;
                    _16319.y = _13229.y;
                    _16319.z = _13229.z;
                    float3 _13772 = fast::normalize(_3529._m0 + _13352);
                    float4 _13806 = _917.sample(_917Smplr, float3(-_13772.x, _13772.yz));
                    float _13829 = fast::max(dot(_13772, _335._m31.xyz), 0.0);
                    float _13833 = 1.0 - abs(_13772.z);
                    float _16595;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16595 = 0.0;
                            break;
                        }
                        float3 _13888 = fast::normalize(_13772);
                        float _13890 = _13888.z;
                        float _16594;
                        if (_13890 > 0.0)
                        {
                            _16594 = fast::clamp((fast::max(_335._m35 - _13305, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13305, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13890 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16594 = 1.0;
                        }
                        _16595 = (_13278 * (1.0 - smoothstep(0.0, _335._m7.z, _13890))) * mix(_16594, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _13242 = mix(_16319.xyz, mix((_13806.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13829 * _13829) * _13829) * _13829) * _13833) * _13833) + (0.5 * powr(_13829, 64.0)))), _335._m6.xyz, float3(fast::max(_16595, _335._m6.w * _335._m30.w))), float3(_16586));
                    float4 _16332 = _16319;
                    _16332.x = _13242.x;
                    _16332.y = _13242.y;
                    _16332.z = _13242.z;
                    _16605 = _16332;
                }
                else
                {
                    _16605 = mix(float4(_1047._m25, _1047._m25, _1047._m25, _1047._m26), _3861, float4(((1.0 - _13292) * (1.0 - _16586)) * _16593));
                }
                _16604 = _16605;
                break;
            } while(false);
            out.m_3523 = _16604;
        }
        if (_335._m26 == 1)
        {
            float3 _17308;
            do
            {
                int3 _14017 = clamp(int3(floor(((_3529._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _14044 = (((((_14017.z * int(_335._m5._m3.y)) + _14017.y) * int(_335._m5._m3.x)) + _14017.x) * 2) + 1;
                if (_1371._m0[_14044] < 3)
                {
                    _17308 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1371._m0[_14044] < 6)
                    {
                        _17308 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1371._m0[_14044] < 9)
                        {
                            _17308 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17308 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3523.x = _17308.x;
            out.m_3523.y = _17308.y;
            out.m_3523.z = _17308.z;
        }
        break;
    } while(false);
    return out;
}


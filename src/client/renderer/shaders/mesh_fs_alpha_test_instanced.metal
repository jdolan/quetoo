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

struct _263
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

struct _330
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _335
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

struct _337
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _330 _m5;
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
    _335 _m29[2];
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

struct _1060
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

struct _1389
{
    int _m0[1];
};

struct _1406
{
    int _m0[1];
};

struct _2952
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2954
{
    int _m0;
    _2952 _m1[1];
};

struct _2984
{
    int _m0;
    _2952 _m1[1];
};

struct _2991
{
    uint4 _m0[4];
    float _m1;
};

constant float _16447 = {};
constant float3 _16456 = {};
constant float4 _16481 = {};
constant float4 _18367 = {};

constant spvUnsafeArray<float2, 16> _2471 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3573 [[color(0)]];
    float m_3532 [[color(1)]];
};

struct main0_in
{
    float3 m_3579_m0 [[user(locn0)]];
    float3 m_3579_m1 [[user(locn1)]];
    float3 m_3579_m2 [[user(locn2)]];
    float3 m_3579_m3 [[user(locn3)]];
    float3 m_3579_m4 [[user(locn4)]];
    float3 m_3579_m5 [[user(locn5)]];
    float2 m_3579_m6 [[user(locn6)]];
    float3 m_3579_m7 [[user(locn7)]];
    float4 m_3579_m8 [[user(locn8)]];
    float3 m_3579_m9 [[user(locn9)]];
    float3 m_3579_m10 [[user(locn10)]];
    float m_3579_m11 [[user(locn11)]];
    float m_3537 [[user(locn12), flat]];
    float m_3521 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _337& _339 [[buffer(0)]], constant _2991& _2993 [[buffer(1)]], constant _1060& _1062 [[buffer(2)]], const device _2954& _2956 [[buffer(3)]], const device _2984& _2986 [[buffer(4)]], const device _1389& _1391 [[buffer(5)]], const device _1406& _1408 [[buffer(6)]], texture2d_array<float> _1037 [[texture(0)]], depth2d<float> _2204 [[texture(1)]], depth2d<float> _2215 [[texture(2)]], depth2d<float> _2226 [[texture(3)]], depth2d<float> _2237 [[texture(4)]], depth2d<float> _2248 [[texture(5)]], depth2d<float> _2255 [[texture(6)]], texture3d<float> _1465 [[texture(7)]], texture3d<float> _1480 [[texture(8)]], texturecube<float> _932 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], depth2d_array<float> _1774 [[texture(12)]], texture2d<float> _1659 [[texture(13)]], sampler _1037Smplr [[sampler(0)]], sampler _2204Smplr [[sampler(1)]], sampler _2215Smplr [[sampler(2)]], sampler _2226Smplr [[sampler(3)]], sampler _2237Smplr [[sampler(4)]], sampler _2248Smplr [[sampler(5)]], sampler _2255Smplr [[sampler(6)]], sampler _1465Smplr [[sampler(7)]], sampler _1480Smplr [[sampler(8)]], sampler _932Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _1774Smplr [[sampler(12)]], sampler _1659Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _263 _3579 = {};
    _3579._m0 = in.m_3579_m0;
    _3579._m1 = in.m_3579_m1;
    _3579._m2 = in.m_3579_m2;
    _3579._m3 = in.m_3579_m3;
    _3579._m4 = in.m_3579_m4;
    _3579._m5 = in.m_3579_m5;
    _3579._m6 = in.m_3579_m6;
    _3579._m7 = in.m_3579_m7;
    _3579._m8 = in.m_3579_m8;
    _3579._m9 = in.m_3579_m9;
    _3579._m10 = in.m_3579_m10;
    _3579._m11 = in.m_3579_m11;
    do
    {
        out.m_3532 = gl_FragCoord.z;
        bool _3539 = in.m_3537 > 0.0;
        bool _3548;
        if (_3539)
        {
            _3548 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3537;
        }
        else
        {
            _3548 = _3539;
        }
        if (_3548)
        {
            discard_fragment();
        }
        bool _3553 = in.m_3537 < 0.0;
        bool _3563;
        if (_3553)
        {
            _3563 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3537);
        }
        else
        {
            _3563 = _3553;
        }
        if (_3563)
        {
            discard_fragment();
        }
        if (_339._m25 != 0)
        {
            out.m_3573 = float4(1.0);
            break;
        }
        float3 _3584 = fast::normalize(-_3579._m2);
        float _3589 = length(_3579._m2);
        bool _3599 = _1062._m13 == 0;
        if (_3599)
        {
            float3 _4055 = float3(_3579._m6, 0.0);
            float4 _4056 = _1037.sample(_1037Smplr, _4055.xy, uint(rint(_4055.z)));
            if ((_1062._m7 & 1024) == 1024)
            {
                if (_4056.w < _1062._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17217;
            do
            {
                if (int3(_1037.get_width(), _1037.get_height(), _1037.get_array_size()).z < 4)
                {
                    _17217 = float4(0.0);
                    break;
                }
                float3 _4073 = float3(_3579._m6, 3.0);
                _17217 = _1037.sample(_1037Smplr, _4073.xy, uint(rint(_4073.z)));
                break;
            } while(false);
            float3 _3634 = _4056.xyz * (1.0 - _17217.w);
            _4056.x = _3634.x;
            _4056.y = _3634.y;
            _4056.z = _3634.z;
            float3 _3654 = _4056.xyz + ((_1062._m32[0] * _17217.x).xyz * _17217.w);
            float4 _15824 = _4056;
            _15824.x = _3654.x;
            _15824.y = _3654.y;
            _15824.z = _3654.z;
            float3 _3673 = _15824.xyz + ((_1062._m32[1] * _17217.y).xyz * _17217.w);
            float4 _15832 = _15824;
            _15832.x = _3673.x;
            _15832.y = _3673.y;
            _15832.z = _3673.z;
            float3 _3692 = _15832.xyz + ((_1062._m32[2] * _17217.z).xyz * _17217.w);
            float4 _15840 = _15832;
            _15840.x = _3692.x;
            _15840.y = _3692.y;
            _15840.z = _3692.z;
            float4 _17222;
            if (_339._m26 == 2)
            {
                float3 _17220;
                do
                {
                    int3 _4136 = clamp(int3(floor(((_3579._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                    int _4163 = (((((_4136.z * int(_339._m5._m3.y)) + _4136.y) * int(_339._m5._m3.x)) + _4136.x) * 2) + 1;
                    if (_1391._m0[_4163] < 3)
                    {
                        _17220 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_4163] < 6)
                        {
                            _17220 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_4163] < 9)
                            {
                                _17220 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17220 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4085 = _17220 * (0.5 + dot(_15840.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15849 = _15840;
                _15849.x = _4085.x;
                _15849.y = _4085.y;
                _15849.z = _4085.z;
                _17222 = _15849;
            }
            else
            {
                _17222 = _15840;
            }
            out.m_3573 = _17222 * _3579._m8;
            float _4200 = fast::clamp((_3589 - _339._m17) * 0.0078125, 0.0, 1.0);
            float3 _17354;
            float3 _17355;
            float3 _17360;
            float4 _17375;
            float3 _17379;
            if (_4200 < 1.0)
            {
                float4 _17282;
                float3 _17283;
                if ((_1062._m13 & 131072) == 131072)
                {
                    float _4277 = powr(1.0 + _1062._m10, 4.0);
                    _17283 = fast::normalize(_3579._m3);
                    _17282 = float4(_17222.xyz * powr(8.0 / (_4277 + 2.0), 0.4545454680919647216796875), _4277);
                }
                else
                {
                    float3 _4339 = float3(_3579._m6, 1.0);
                    float3 _4350 = float3(_1062._m9, _1062._m9, 1.0);
                    float3 _4377 = float3(_3579._m6, 2.0);
                    float4 _4378 = _1037.sample(_1037Smplr, _4377.xy, uint(rint(_4377.z)));
                    float2 _4387;
                    _4387.x = _1037.calculate_clamped_lod(_1037Smplr, _3579._m6);
                    _4387.y = _1037.calculate_unclamped_lod(_1037Smplr, _3579._m6);
                    float3 _4398 = (_1037.sample(_1037Smplr, _4339.xy, uint(rint(_4339.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _4410 = (_1037.sample(_1037Smplr, _4339.xy, uint(rint(_4339.z)), level(fast::max(1.0, _4387.x))).xyz * 2.0) - float3(1.0);
                    float _4448 = length(_4398);
                    float _4454 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _4387.x, 0.0, 1.0);
                    float _4471 = length(_4410);
                    float _4427 = powr(1.0 + (_1062._m10 * _4378.w), 4.0);
                    _17283 = fast::normalize(float3x3(_3579._m4, _3579._m5, _3579._m3) * (((_1037.sample(_1037Smplr, _4339.xy, uint(rint(_4339.z))).xyz * 2.0) - float3(1.0)) * _4350));
                    _17282 = float4(_4378.xyz, _4427 * fast::min(1.0 / (1.0 + (_4427 * ((1.0 / fast::clamp(length((_4398 * (fast::min(_4448 + _4454, fast::max(_4448, 1.0)) / _4448)) * _4350), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4427 * ((1.0 / fast::clamp(length((_4410 * (fast::min(_4471 + _4454, fast::max(_4471, 1.0)) / _4471)) * _4350), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4529 = powr(fast::max(_17282.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4326 = _4529.x;
                float4 _15856 = _17282;
                _15856.x = _4326;
                float _4328 = _4529.y;
                _15856.y = _4328;
                float _4330 = _4529.z;
                _15856.z = _4330;
                float _4537 = fract(sin(dot(_3579._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4212 = sin(_4537);
                float _4214 = cos(_4537);
                float3 _4652 = fast::normalize(_3579._m1);
                float _4673 = 0.5 * _4652.z;
                float4 _4711 = _1480.sample(_1480Smplr, _3579._m7);
                float4 _4718 = _1480.sample(_1480Smplr, _3579._m7);
                float _4683 = fast::max(0.25, _4711.y) * (1.0 - (_4718.x * _339._m16));
                float3 _17285;
                _17285 = float3(0.0);
                for (int _17284 = 0; _17284 < _339._m27; )
                {
                    float3 _4771 = (_339._m29[_17284]._m1.xyz * _339._m29[_17284]._m1.w) * _339._m13;
                    _17285 += (powr(fast::max(mix(float3(dot(_4771, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4771, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_339._m29[_17284]._m0.z, 0.0));
                    _17284++;
                    continue;
                }
                float3 _4706 = (powr(fast::max((powr(float3(2.0) + _932.sample(_932Smplr, _4652, level(6.0)).xyz, float3(2.0)) * float3(_339._m12)) * _4683, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4673)) + (((_17285 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4683), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4673));
                float3 _17297;
                float3 _17300;
                if (_339._m23 == 0)
                {
                    int3 _4812 = clamp(int3(floor(((_3579._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                    int _4833 = ((((_4812.z * int(_339._m5._m3.y)) + _4812.y) * int(_339._m5._m3.x)) + _4812.x) * 2;
                    int _4839 = _4833 + 1;
                    float3 _17298;
                    float3 _17301;
                    _17301 = float3(0.0);
                    _17298 = float3(0.0);
                    float3 _17908;
                    float3 _17909;
                    for (int _17286 = 0; _17286 < _1391._m0[_4839]; _17301 = _17909, _17298 = _17908, _17286++)
                    {
                        int _4582 = _1391._m0[_4833] + _17286;
                        do
                        {
                            float3 _4876 = _2956._m1[_1408._m0[_4582]]._m0.xyz - _3579._m0;
                            float _4885 = fast::clamp(1.0 - (length(_4876) / _2956._m1[_1408._m0[_4582]]._m0.w), 0.0, 1.0);
                            if (_4885 <= 0.0)
                            {
                                _17909 = _17301;
                                _17908 = _17298;
                                break;
                            }
                            float3 _4899 = fast::normalize(_339._m2 * float4(_4876, 0.0)).xyz;
                            float _4914 = dot(_4899, _17283);
                            float _17756;
                            if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                            {
                                _17756 = abs(_4914);
                            }
                            else
                            {
                                _17756 = fast::max(0.0, _4914);
                            }
                            if ((_4885 * _17756) <= 0.0)
                            {
                                _17909 = _17301;
                                _17908 = _17298;
                                break;
                            }
                            float3 _4986 = (_2956._m1[_1408._m0[_4582]]._m1.xyz * _2956._m1[_1408._m0[_4582]]._m1.w) * _339._m13;
                            float3 _4999 = powr(fast::max(mix(float3(dot(_4986, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4986, float3(_339._m14)) * _4885, float3(0.0)), float3(2.2000000476837158203125));
                            float _17814;
                            do
                            {
                                if (_2956._m1[_1408._m0[_4582]]._m2.x < 0.0)
                                {
                                    _17814 = 1.0;
                                    break;
                                }
                                float2 _5062 = float2(int2(_2204.get_width(), _2204.get_height()));
                                float2 _5069 = _2956._m1[_1408._m0[_4582]]._m2 / _5062;
                                float3 _5079 = _3579._m0 - _2956._m1[_1408._m0[_4582]]._m0.xyz;
                                float _5091 = ((_2956._m1[_1408._m0[_4582]]._m0.w * 3.0) * (length(_5079) / _2956._m1[_1408._m0[_4582]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5113 = (_3579._m0 + ((_3579._m1 * _5091) * (1.0 - fast::max(dot(_3579._m1, fast::normalize(-_5079)), 0.0)))) - _2956._m1[_1408._m0[_4582]]._m0.xyz;
                                float _5119 = length(_5113) / _2956._m1[_1408._m0[_4582]]._m0.w;
                                float3 _5250 = abs(_5113);
                                float _5252 = _5250.x;
                                float _5254 = _5250.y;
                                bool _5255 = _5252 >= _5254;
                                bool _5263;
                                if (_5255)
                                {
                                    _5263 = _5252 >= _5250.z;
                                }
                                else
                                {
                                    _5263 = _5255;
                                }
                                int _17759;
                                if (_5263)
                                {
                                    _17759 = (_5113.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5289 = _5254 >= _5252;
                                    bool _5297;
                                    if (_5289)
                                    {
                                        _5297 = _5254 >= _5250.z;
                                    }
                                    else
                                    {
                                        _5297 = _5289;
                                    }
                                    int _17761;
                                    if (_5297)
                                    {
                                        _17761 = (_5113.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17761 = (_5113.z > 0.0) ? 4 : 5;
                                    }
                                    _17759 = _17761;
                                }
                                float3 _17764;
                                float3 _17769;
                                if (_17759 == 0)
                                {
                                    _17769 = float3(0.0, -1.0, 0.0);
                                    _17764 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17765;
                                    float3 _17770;
                                    if (_17759 == 1)
                                    {
                                        _17770 = float3(0.0, -1.0, 0.0);
                                        _17765 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17766;
                                        float3 _17771;
                                        if (_17759 == 2)
                                        {
                                            _17771 = float3(0.0, 0.0, 1.0);
                                            _17766 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5361 = _17759 == 3;
                                            float3 _17767;
                                            if (_5361)
                                            {
                                                _17767 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17767 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17759 == 4));
                                            }
                                            _17771 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5361));
                                            _17766 = _17767;
                                        }
                                        _17770 = _17771;
                                        _17765 = _17766;
                                    }
                                    _17769 = _17770;
                                    _17764 = _17765;
                                }
                                float2 _5131 = float2(0.5) / _5062;
                                float2 _5134 = _5069 + _5131;
                                float2 _5140 = (_5069 + float2(0.03125)) - _5131;
                                float _5147 = _4885 * fast::clamp(1.0 - (_3589 * 0.00048828125), 0.0, 1.0);
                                int _17774;
                                if (_5147 > 0.300000011920928955078125)
                                {
                                    _17774 = 1;
                                }
                                else
                                {
                                    _17774 = (_5147 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5160 = max(1, (_339._m18 / _17774));
                                float _17776;
                                _17776 = 0.0;
                                float _5234;
                                for (int _17775 = 0; _17775 < _5160; _17776 = _5234, _17775++)
                                {
                                    float3 _5206 = _5113 + (((_17764 * ((_4214 * _2471[_17775].x) - (_4212 * _2471[_17775].y))) - (_17769 * ((_4212 * _2471[_17775].x) + (_4214 * _2471[_17775].y)))) * _5091);
                                    float3 _5378 = abs(_5206);
                                    float _5380 = _5378.x;
                                    float _5382 = _5378.y;
                                    bool _5383 = _5380 >= _5382;
                                    bool _5391;
                                    if (_5383)
                                    {
                                        _5391 = _5380 >= _5378.z;
                                    }
                                    else
                                    {
                                        _5391 = _5383;
                                    }
                                    float _17777;
                                    float _17782;
                                    float _17787;
                                    int _17792;
                                    if (_5391)
                                    {
                                        bool _5397 = _5206.x > 0.0;
                                        float _17778;
                                        if (_5397)
                                        {
                                            _17778 = -_5206.z;
                                        }
                                        else
                                        {
                                            _17778 = _5206.z;
                                        }
                                        _17792 = _5397 ? 0 : 1;
                                        _17787 = _5380;
                                        _17782 = -_5206.y;
                                        _17777 = _17778;
                                    }
                                    else
                                    {
                                        bool _5417 = _5382 >= _5380;
                                        bool _5425;
                                        if (_5417)
                                        {
                                            _5425 = _5382 >= _5378.z;
                                        }
                                        else
                                        {
                                            _5425 = _5417;
                                        }
                                        float _17779;
                                        float _17784;
                                        float _17789;
                                        int _17794;
                                        if (_5425)
                                        {
                                            bool _5431 = _5206.y > 0.0;
                                            float _17785;
                                            if (_5431)
                                            {
                                                _17785 = _5206.z;
                                            }
                                            else
                                            {
                                                _17785 = -_5206.z;
                                            }
                                            _17794 = _5431 ? 2 : 3;
                                            _17789 = _5382;
                                            _17784 = _17785;
                                            _17779 = _5206.x;
                                        }
                                        else
                                        {
                                            bool _5449 = _5206.z > 0.0;
                                            float _17781;
                                            if (_5449)
                                            {
                                                _17781 = _5206.x;
                                            }
                                            else
                                            {
                                                _17781 = -_5206.x;
                                            }
                                            _17794 = _5449 ? 4 : 5;
                                            _17789 = _5378.z;
                                            _17784 = -_5206.y;
                                            _17779 = _17781;
                                        }
                                        _17792 = _17794;
                                        _17787 = _17789;
                                        _17782 = _17784;
                                        _17777 = _17779;
                                    }
                                    float2 _5474 = (float2(_17777, _17782) / float2(2.0 * _17787)) + float2(0.5);
                                    _5474.y = 1.0 - _5474.y;
                                    float3 _5230 = float3(fast::clamp(_5069 + (_5474 * float2(0.03125)), _5134, _5140), _5119);
                                    float _17797;
                                    do
                                    {
                                        if (_17792 == 0)
                                        {
                                            _17797 = _2204.sample_compare(_2204Smplr, _5230.xy, _5119);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17792 == 1)
                                            {
                                                _17797 = _2215.sample_compare(_2215Smplr, _5230.xy, _5119);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17792 == 2)
                                                {
                                                    _17797 = _2226.sample_compare(_2226Smplr, _5230.xy, _5119);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17792 == 3)
                                                    {
                                                        _17797 = _2237.sample_compare(_2237Smplr, _5230.xy, _5119);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17792 == 4)
                                                        {
                                                            _17797 = _2248.sample_compare(_2248Smplr, _5230.xy, _5119);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17797 = _2255.sample_compare(_2255Smplr, _5230.xy, _5119);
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
                                    _5234 = _17776 + _17797;
                                }
                                _17814 = _17776 / float(_5160);
                                break;
                            } while(false);
                            if (_17814 <= 0.0)
                            {
                                _17909 = _17301;
                                _17908 = _17298;
                                break;
                            }
                            float _5549 = fast::max(0.0, _4914);
                            float3 _5554 = fast::normalize(_4899 + _3584);
                            float _5567 = fast::max(0.0, dot(_3584, _17283));
                            float _5569 = _17282.w + 2.0;
                            float _5570 = 2.0 / _5569;
                            float _5576 = 1.0 - _5570;
                            float _5629 = 1.0 - fast::clamp(fast::max(0.0, dot(_5554, _3584)), 0.0, 1.0);
                            float _5632 = _5629 * _5629;
                            _17909 = _17301 + ((_4999 * _17756) * _17814);
                            _17908 = _17298 + (((_4999 * _17814) * (_15856.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4326, fast::max(_4328, _4330)), 0.0, 1.0)) - _15856.xyz) * ((_5632 * _5632) * _5629)))) * ((((_5569 * 0.5) * powr(fast::max(0.0, dot(_5554, _17283)), _17282.w)) * (0.5 / fast::max((_5567 * sqrt(((_5549 * _5549) * _5576) + _5570)) + (_5549 * sqrt(((_5567 * _5567) * _5576) + _5570)), 9.9999997473787516355514526367188e-05))) * _5549));
                            break;
                        } while(false);
                    }
                    _17300 = _17301;
                    _17297 = _17298;
                }
                else
                {
                    _17300 = float3(0.0);
                    _17297 = float3(0.0);
                }
                float3 _17296;
                float3 _17299;
                _17299 = _17300;
                _17296 = _17297;
                spvUnsafeArray<uint4, 4> _4550;
                float3 _18101;
                float3 _18102;
                for (int _17287 = 0; _17287 < _2986._m0; _17299 = _18102, _17296 = _18101, _17287++)
                {
                    _4550[0] = _2993._m0[0u];
                    _4550[1] = _2993._m0[1u];
                    _4550[2] = _2993._m0[2u];
                    _4550[3] = _2993._m0[3u];
                    if ((_4550[_17287 >> 7][(_17287 >> 5) & 3] & (1u << uint(_17287 & 31))) != 0u)
                    {
                        float3 _17728;
                        float3 _17729;
                        do
                        {
                            float3 _5698 = _2986._m1[_17287]._m0.xyz - _3579._m0;
                            float _5707 = fast::clamp(1.0 - (length(_5698) / _2986._m1[_17287]._m0.w), 0.0, 1.0);
                            if (_5707 <= 0.0)
                            {
                                _17729 = _17299;
                                _17728 = _17296;
                                break;
                            }
                            float3 _5721 = fast::normalize(_339._m2 * float4(_5698, 0.0)).xyz;
                            float _5736 = dot(_5721, _17283);
                            float _17576;
                            if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                            {
                                _17576 = abs(_5736);
                            }
                            else
                            {
                                _17576 = fast::max(0.0, _5736);
                            }
                            if ((_5707 * _17576) <= 0.0)
                            {
                                _17729 = _17299;
                                _17728 = _17296;
                                break;
                            }
                            float3 _5808 = (_2986._m1[_17287]._m1.xyz * _2986._m1[_17287]._m1.w) * _339._m13;
                            float3 _5821 = powr(fast::max(mix(float3(dot(_5808, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5808, float3(_339._m14)) * _5707, float3(0.0)), float3(2.2000000476837158203125));
                            float _17634;
                            do
                            {
                                if (_2986._m1[_17287]._m2.x < 0.0)
                                {
                                    _17634 = 1.0;
                                    break;
                                }
                                float2 _5884 = float2(int2(_2204.get_width(), _2204.get_height()));
                                float2 _5891 = _2986._m1[_17287]._m2 / _5884;
                                float3 _5901 = _3579._m0 - _2986._m1[_17287]._m0.xyz;
                                float _5913 = ((_2986._m1[_17287]._m0.w * 3.0) * (length(_5901) / _2986._m1[_17287]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5935 = (_3579._m0 + ((_3579._m1 * _5913) * (1.0 - fast::max(dot(_3579._m1, fast::normalize(-_5901)), 0.0)))) - _2986._m1[_17287]._m0.xyz;
                                float _5941 = length(_5935) / _2986._m1[_17287]._m0.w;
                                float3 _6072 = abs(_5935);
                                float _6074 = _6072.x;
                                float _6076 = _6072.y;
                                bool _6077 = _6074 >= _6076;
                                bool _6085;
                                if (_6077)
                                {
                                    _6085 = _6074 >= _6072.z;
                                }
                                else
                                {
                                    _6085 = _6077;
                                }
                                int _17579;
                                if (_6085)
                                {
                                    _17579 = (_5935.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6111 = _6076 >= _6074;
                                    bool _6119;
                                    if (_6111)
                                    {
                                        _6119 = _6076 >= _6072.z;
                                    }
                                    else
                                    {
                                        _6119 = _6111;
                                    }
                                    int _17581;
                                    if (_6119)
                                    {
                                        _17581 = (_5935.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17581 = (_5935.z > 0.0) ? 4 : 5;
                                    }
                                    _17579 = _17581;
                                }
                                float3 _17584;
                                float3 _17589;
                                if (_17579 == 0)
                                {
                                    _17589 = float3(0.0, -1.0, 0.0);
                                    _17584 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17585;
                                    float3 _17590;
                                    if (_17579 == 1)
                                    {
                                        _17590 = float3(0.0, -1.0, 0.0);
                                        _17585 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17586;
                                        float3 _17591;
                                        if (_17579 == 2)
                                        {
                                            _17591 = float3(0.0, 0.0, 1.0);
                                            _17586 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6183 = _17579 == 3;
                                            float3 _17587;
                                            if (_6183)
                                            {
                                                _17587 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17587 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17579 == 4));
                                            }
                                            _17591 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6183));
                                            _17586 = _17587;
                                        }
                                        _17590 = _17591;
                                        _17585 = _17586;
                                    }
                                    _17589 = _17590;
                                    _17584 = _17585;
                                }
                                float2 _5953 = float2(0.5) / _5884;
                                float2 _5956 = _5891 + _5953;
                                float2 _5962 = (_5891 + float2(0.03125)) - _5953;
                                float _5969 = _5707 * fast::clamp(1.0 - (_3589 * 0.00048828125), 0.0, 1.0);
                                int _17594;
                                if (_5969 > 0.300000011920928955078125)
                                {
                                    _17594 = 1;
                                }
                                else
                                {
                                    _17594 = (_5969 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5982 = max(1, (_339._m18 / _17594));
                                float _17596;
                                _17596 = 0.0;
                                float _6056;
                                for (int _17595 = 0; _17595 < _5982; _17596 = _6056, _17595++)
                                {
                                    float3 _6028 = _5935 + (((_17584 * ((_4214 * _2471[_17595].x) - (_4212 * _2471[_17595].y))) - (_17589 * ((_4212 * _2471[_17595].x) + (_4214 * _2471[_17595].y)))) * _5913);
                                    float3 _6200 = abs(_6028);
                                    float _6202 = _6200.x;
                                    float _6204 = _6200.y;
                                    bool _6205 = _6202 >= _6204;
                                    bool _6213;
                                    if (_6205)
                                    {
                                        _6213 = _6202 >= _6200.z;
                                    }
                                    else
                                    {
                                        _6213 = _6205;
                                    }
                                    float _17597;
                                    float _17602;
                                    float _17607;
                                    int _17612;
                                    if (_6213)
                                    {
                                        bool _6219 = _6028.x > 0.0;
                                        float _17598;
                                        if (_6219)
                                        {
                                            _17598 = -_6028.z;
                                        }
                                        else
                                        {
                                            _17598 = _6028.z;
                                        }
                                        _17612 = _6219 ? 0 : 1;
                                        _17607 = _6202;
                                        _17602 = -_6028.y;
                                        _17597 = _17598;
                                    }
                                    else
                                    {
                                        bool _6239 = _6204 >= _6202;
                                        bool _6247;
                                        if (_6239)
                                        {
                                            _6247 = _6204 >= _6200.z;
                                        }
                                        else
                                        {
                                            _6247 = _6239;
                                        }
                                        float _17599;
                                        float _17604;
                                        float _17609;
                                        int _17614;
                                        if (_6247)
                                        {
                                            bool _6253 = _6028.y > 0.0;
                                            float _17605;
                                            if (_6253)
                                            {
                                                _17605 = _6028.z;
                                            }
                                            else
                                            {
                                                _17605 = -_6028.z;
                                            }
                                            _17614 = _6253 ? 2 : 3;
                                            _17609 = _6204;
                                            _17604 = _17605;
                                            _17599 = _6028.x;
                                        }
                                        else
                                        {
                                            bool _6271 = _6028.z > 0.0;
                                            float _17601;
                                            if (_6271)
                                            {
                                                _17601 = _6028.x;
                                            }
                                            else
                                            {
                                                _17601 = -_6028.x;
                                            }
                                            _17614 = _6271 ? 4 : 5;
                                            _17609 = _6200.z;
                                            _17604 = -_6028.y;
                                            _17599 = _17601;
                                        }
                                        _17612 = _17614;
                                        _17607 = _17609;
                                        _17602 = _17604;
                                        _17597 = _17599;
                                    }
                                    float2 _6296 = (float2(_17597, _17602) / float2(2.0 * _17607)) + float2(0.5);
                                    _6296.y = 1.0 - _6296.y;
                                    float3 _6052 = float3(fast::clamp(_5891 + (_6296 * float2(0.03125)), _5956, _5962), _5941);
                                    float _17617;
                                    do
                                    {
                                        if (_17612 == 0)
                                        {
                                            _17617 = _2204.sample_compare(_2204Smplr, _6052.xy, _5941);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17612 == 1)
                                            {
                                                _17617 = _2215.sample_compare(_2215Smplr, _6052.xy, _5941);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17612 == 2)
                                                {
                                                    _17617 = _2226.sample_compare(_2226Smplr, _6052.xy, _5941);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17612 == 3)
                                                    {
                                                        _17617 = _2237.sample_compare(_2237Smplr, _6052.xy, _5941);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17612 == 4)
                                                        {
                                                            _17617 = _2248.sample_compare(_2248Smplr, _6052.xy, _5941);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17617 = _2255.sample_compare(_2255Smplr, _6052.xy, _5941);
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
                                    _6056 = _17596 + _17617;
                                }
                                _17634 = _17596 / float(_5982);
                                break;
                            } while(false);
                            if (_17634 <= 0.0)
                            {
                                _17729 = _17299;
                                _17728 = _17296;
                                break;
                            }
                            float _6371 = fast::max(0.0, _5736);
                            float3 _6376 = fast::normalize(_5721 + _3584);
                            float _6389 = fast::max(0.0, dot(_3584, _17283));
                            float _6391 = _17282.w + 2.0;
                            float _6392 = 2.0 / _6391;
                            float _6398 = 1.0 - _6392;
                            float _6451 = 1.0 - fast::clamp(fast::max(0.0, dot(_6376, _3584)), 0.0, 1.0);
                            float _6454 = _6451 * _6451;
                            _17729 = _17299 + ((_5821 * _17576) * _17634);
                            _17728 = _17296 + (((_5821 * _17634) * (_15856.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4326, fast::max(_4328, _4330)), 0.0, 1.0)) - _15856.xyz) * ((_6454 * _6454) * _6451)))) * ((((_6391 * 0.5) * powr(fast::max(0.0, dot(_6376, _17283)), _17282.w)) * (0.5 / fast::max((_6389 * sqrt(((_6371 * _6371) * _6398) + _6392)) + (_6371 * sqrt(((_6389 * _6389) * _6398) + _6392)), 9.9999997473787516355514526367188e-05))) * _6371));
                            break;
                        } while(false);
                        _18102 = _17729;
                        _18101 = _17728;
                    }
                    else
                    {
                        _18102 = _17299;
                        _18101 = _17296;
                    }
                }
                float3 _17350;
                do
                {
                    float4 _6570 = _1465.sample(_1465Smplr, _3579._m7);
                    float3 _6578 = ((_6570.xyz * 2.0) - float3(1.0)) * _339._m15;
                    float _6496 = length(_6578);
                    if (_6496 == 0.0)
                    {
                        _17350 = _17299;
                        break;
                    }
                    float _6522 = _6496 * ((dot(_3579._m3, fast::normalize(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz) * _6578)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6522 == 0.0)
                    {
                        _17350 = _17299;
                        break;
                    }
                    float3 _6538 = (_3579._m0 * 0.0500000007450580596923828125) + float3(float(_339._m11) * 0.0005000000237487256526947021484375);
                    float3 _6593 = floor(_6538);
                    float3 _6596 = _6538 - _6593;
                    float3 _6604 = (_6596 * _6596) * (float3(3.0) - (_6596 * 2.0));
                    float3 _6678 = fract(_6593 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6687 = _6678 + float3(dot(_6678, _6678.yxz + float3(19.1900005340576171875)));
                    float _6689 = _6687.x;
                    float _6691 = _6687.y;
                    float _6694 = _6687.z;
                    float3 _6721 = fract((_6593 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6730 = _6721 + float3(dot(_6721, _6721.yxz + float3(19.1900005340576171875)));
                    float _6732 = _6730.x;
                    float _6734 = _6730.y;
                    float _6737 = _6730.z;
                    float _6618 = _6604.x;
                    float3 _6764 = fract((_6593 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6773 = _6764 + float3(dot(_6764, _6764.yxz + float3(19.1900005340576171875)));
                    float _6775 = _6773.x;
                    float _6777 = _6773.y;
                    float _6780 = _6773.z;
                    float3 _6807 = fract((_6593 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6816 = _6807 + float3(dot(_6807, _6807.yxz + float3(19.1900005340576171875)));
                    float _6818 = _6816.x;
                    float _6820 = _6816.y;
                    float _6823 = _6816.z;
                    float _6636 = _6604.z;
                    float3 _6850 = fract((_6593 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6859 = _6850 + float3(dot(_6850, _6850.yxz + float3(19.1900005340576171875)));
                    float _6861 = _6859.x;
                    float _6863 = _6859.y;
                    float _6866 = _6859.z;
                    float3 _6893 = fract((_6593 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6902 = _6893 + float3(dot(_6893, _6893.yxz + float3(19.1900005340576171875)));
                    float _6904 = _6902.x;
                    float _6906 = _6902.y;
                    float _6909 = _6902.z;
                    float3 _6936 = fract((_6593 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6945 = _6936 + float3(dot(_6936, _6936.yxz + float3(19.1900005340576171875)));
                    float _6947 = _6945.x;
                    float _6949 = _6945.y;
                    float _6952 = _6945.z;
                    float3 _6979 = fract((_6593 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6988 = _6979 + float3(dot(_6979, _6979.yxz + float3(19.1900005340576171875)));
                    float _6990 = _6988.x;
                    float _6992 = _6988.y;
                    float _6995 = _6988.z;
                    float _6673 = mix(mix(mix(dot(_6596, float3(-1.0) + (fract(float3((_6689 + _6691) * _6694, (_6689 + _6694) * _6691, (_6691 + _6694) * _6689)) * 2.0)), dot(_6596 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6732 + _6734) * _6737, (_6732 + _6737) * _6734, (_6734 + _6737) * _6732)) * 2.0)), _6618), mix(dot(_6596 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6775 + _6777) * _6780, (_6775 + _6780) * _6777, (_6777 + _6780) * _6775)) * 2.0)), dot(_6596 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6818 + _6820) * _6823, (_6818 + _6823) * _6820, (_6820 + _6823) * _6818)) * 2.0)), _6618), _6636), mix(mix(dot(_6596 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6861 + _6863) * _6866, (_6861 + _6866) * _6863, (_6863 + _6866) * _6861)) * 2.0)), dot(_6596 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6904 + _6906) * _6909, (_6904 + _6909) * _6906, (_6906 + _6909) * _6904)) * 2.0)), _6618), mix(dot(_6596 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6947 + _6949) * _6952, (_6947 + _6952) * _6949, (_6949 + _6952) * _6947)) * 2.0)), dot(_6596 - float3(1.0), float3(-1.0) + (fract(float3((_6990 + _6992) * _6995, (_6990 + _6995) * _6992, (_6992 + _6995) * _6990)) * 2.0)), _6618), _6636), _6604.y);
                    _17350 = _17299 + fast::max(float3(0.0), ((_4706 + _17299) * _6522) * fast::clamp(powr(1.019999980926513671875 - abs(_6673), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7040 = (_1062._m7 & 112) != int(0u);
                bool _7044 = (_1062._m7 & 8) != int(0u);
                bool _7047 = _1062._m13 != 0;
                float3 _17352;
                float3 _17353;
                _17353 = _17350;
                _17352 = _17296;
                float3 _18115;
                float3 _18116;
                float _18261;
                float _17491;
                for (int _17351 = 0; _17351 < _339._m27; _17491 = _18261, _17353 = _18116, _17352 = _18115, _17351++)
                {
                    float3 _7067 = fast::normalize(_339._m2 * float4(_339._m29[_17351]._m0.xyz, 0.0)).xyz;
                    float _7071 = dot(_7067, _17283);
                    float _17459;
                    if ((_7040 || _7044) || _7047)
                    {
                        _17459 = abs(_7071);
                    }
                    else
                    {
                        _17459 = fast::max(0.0, _7071);
                    }
                    if (_17459 <= 0.0)
                    {
                        _18261 = _17491;
                        _18116 = _17353;
                        _18115 = _17352;
                        continue;
                    }
                    float _17505;
                    if (_339._m29[_17351]._m5 > 0.0)
                    {
                        float _7186 = mix(1.0, _1659.sample(_1659Smplr, (((_3579._m0.xy + (_339._m41.xy * (_339._m41.z - _3579._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_17351]._m5 * fast::clamp(1.0 - ((_3579._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                        if (_7186 <= 0.0)
                        {
                            _18261 = _17491;
                            _18116 = _17353;
                            _18115 = _17352;
                            continue;
                        }
                        _17505 = _7186;
                    }
                    else
                    {
                        _17505 = 1.0;
                    }
                    float _17486;
                    do
                    {
                        if (_339._m29[_17351]._m3 == 0)
                        {
                            _17486 = 1.0;
                            break;
                        }
                        float2 _7238 = float2(1.0) / float2(int3(_1774.get_width(), _1774.get_height(), _1774.get_array_size()).xy);
                        bool _17478;
                        float _17487;
                        int _17462 = 0;
                        for (;;)
                        {
                            if (_17462 < _339._m29[_17351]._m3)
                            {
                                int _7321 = _17462 / 4;
                                int _7323 = spvSMod(_17462, 4);
                                float4 _7339 = _339._m29[_17351]._m7[_17462] * float4(_3579._m0 + (_4652 * _339._m29[_17351]._m2[_7321][_7323]), 1.0);
                                float _7342 = _7339.x * 0.5;
                                float _7343 = _7342 + 0.5;
                                float _7346 = _7339.y * 0.5;
                                float _7347 = 0.5 - _7346;
                                float _7349 = _7339.z;
                                float3 _7350 = float3(_7343, _7347, _7349);
                                float _7366 = _7238.x * 2.0;
                                float _7367 = fast::min(fast::min(_7343, _7347), fast::min(0.5 - _7342, _7346 + 0.5)) - _7366;
                                if ((isunordered(_7367, 0.0) || _7367 < 0.0))
                                {
                                    _17462++;
                                    continue;
                                }
                                float _7415 = float(_339._m29[_17351]._m4 + _17462);
                                int _17463;
                                float _17464;
                                _17464 = 0.0;
                                _17463 = -1;
                                float _17485;
                                for (; _17463 <= 1; _17464 = _17485, _17463++)
                                {
                                    _17485 = _17464;
                                    for (int _17483 = -1; _17483 <= 1; )
                                    {
                                        float4 _7442 = float4(_7350.xy + (float2(float(_17463), float(_17483)) * _7238), _7415, _7349);
                                        _17485 += _1774.sample_compare(_1774Smplr, _7442.xy, uint(rint(_7442.z)), _7349);
                                        _17483++;
                                        continue;
                                    }
                                }
                                float _7456 = _17464 * 0.111111111938953399658203125;
                                int _7387 = _17462 + 1;
                                bool _7393 = _339._m29[_17351]._m6 > 0.0;
                                float _17465;
                                if ((_7387 == _339._m29[_17351]._m3) && _7393)
                                {
                                    _17465 = mix(1.0, _7456, fast::clamp(_7367 / _339._m29[_17351]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17465 = _7456;
                                }
                                float _7263 = _7367 * 10.0;
                                bool _7265 = _7263 < 1.0;
                                bool _7272;
                                if (_7265)
                                {
                                    _7272 = _7387 < _339._m29[_17351]._m3;
                                }
                                else
                                {
                                    _7272 = _7265;
                                }
                                float _17475;
                                if (_7272)
                                {
                                    float4 _7481 = _339._m29[_17351]._m7[_7387] * float4(_3579._m0 + (_4652 * _339._m29[_17351]._m2[_7387 / 4][spvSMod(_7387, 4)]), 1.0);
                                    float _7484 = _7481.x * 0.5;
                                    float _7485 = _7484 + 0.5;
                                    float _7488 = _7481.y * 0.5;
                                    float _7489 = 0.5 - _7488;
                                    float _7491 = _7481.z;
                                    float3 _7492 = float3(_7485, _7489, _7491);
                                    float _7509 = fast::min(fast::min(_7485, _7489), fast::min(0.5 - _7484, _7488 + 0.5)) - _7366;
                                    float _17476;
                                    if (_7509 >= 0.0)
                                    {
                                        float _7557 = float(_339._m29[_17351]._m4 + _7387);
                                        int _17470;
                                        float _17471;
                                        _17471 = 0.0;
                                        _17470 = -1;
                                        float _17482;
                                        for (; _17470 <= 1; _17471 = _17482, _17470++)
                                        {
                                            _17482 = _17471;
                                            for (int _17480 = -1; _17480 <= 1; )
                                            {
                                                float4 _7584 = float4(_7492.xy + (float2(float(_17470), float(_17480)) * _7238), _7557, _7491);
                                                _17482 += _1774.sample_compare(_1774Smplr, _7584.xy, uint(rint(_7584.z)), _7491);
                                                _17480++;
                                                continue;
                                            }
                                        }
                                        float _7598 = _17471 * 0.111111111938953399658203125;
                                        float _17472;
                                        if (((_17462 + 2) == _339._m29[_17351]._m3) && _7393)
                                        {
                                            _17472 = mix(1.0, _7598, fast::clamp(_7509 / _339._m29[_17351]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17472 = _7598;
                                        }
                                        _17476 = mix(_17472, _17465, _7263);
                                    }
                                    else
                                    {
                                        float _17477;
                                        if (_7393)
                                        {
                                            _17477 = mix(1.0, _17465, _7263);
                                        }
                                        else
                                        {
                                            _17477 = _17465;
                                        }
                                        _17476 = _17477;
                                    }
                                    _17475 = _17476;
                                }
                                else
                                {
                                    _17475 = _17465;
                                }
                                _17487 = _17475;
                                _17478 = true;
                                break;
                            }
                            else
                            {
                                _17487 = _17491;
                                _17478 = false;
                                break;
                            }
                        }
                        if (_17478)
                        {
                            _17486 = _17487;
                            break;
                        }
                        _17486 = 1.0;
                        break;
                    } while(false);
                    float _7113 = _17505 * _17486;
                    if (_7113 <= 0.0)
                    {
                        _18261 = _17486;
                        _18116 = _17353;
                        _18115 = _17352;
                        continue;
                    }
                    float3 _7618 = (_339._m29[_17351]._m1.xyz * _339._m29[_17351]._m1.w) * _339._m13;
                    float3 _7631 = powr(fast::max(mix(float3(dot(_7618, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7618, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7650 = fast::max(0.0, _7071);
                    float3 _7655 = fast::normalize(_7067 + _3584);
                    float _7668 = fast::max(0.0, dot(_3584, _17283));
                    float _7670 = _17282.w + 2.0;
                    float _7671 = 2.0 / _7670;
                    float _7677 = 1.0 - _7671;
                    float _7730 = 1.0 - fast::clamp(fast::max(0.0, dot(_7655, _3584)), 0.0, 1.0);
                    float _7733 = _7730 * _7730;
                    _18261 = _17486;
                    _18116 = _17353 + ((_7631 * _17459) * _7113);
                    _18115 = _17352 + (((_7631 * _7113) * (_15856.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4326, fast::max(_4328, _4330)), 0.0, 1.0)) - _15856.xyz) * ((_7733 * _7733) * _7730)))) * ((((_7670 * 0.5) * powr(fast::max(0.0, dot(_7655, _17283)), _17282.w)) * (0.5 / fast::max((_7668 * sqrt(((_7650 * _7650) * _7677) + _7671)) + (_7650 * sqrt(((_7668 * _7668) * _7677) + _7671)), 9.9999997473787516355514526367188e-05))) * _7650));
                }
                _17379 = _17283;
                _17375 = _15856;
                _17360 = _17352;
                _17355 = _17353;
                _17354 = _4706;
            }
            else
            {
                _17379 = _16456;
                _17375 = _16481;
                _17360 = float3(0.0);
                _17355 = float3(0.0);
                _17354 = float3(0.0);
            }
            float3 _17369;
            float3 _17370;
            float3 _17371;
            if (_4200 > 0.0)
            {
                float3 _4238 = float3(_4200);
                bool _7781;
                if (_3599)
                {
                    _7781 = (_1062._m7 & 120) == 0;
                }
                else
                {
                    _7781 = _3599;
                }
                float3 _7784 = fast::normalize(_3579._m1);
                float3 _17357;
                _17357 = float3(0.0);
                float3 _18117;
                for (int _17356 = 0; _17356 < _339._m27; _17357 = _18117, _17356++)
                {
                    float _7797 = dot(_339._m29[_17356]._m0.xyz, _7784);
                    float _17437;
                    if (_7781)
                    {
                        _17437 = fast::max(0.0, _7797);
                    }
                    else
                    {
                        _17437 = abs(_7797);
                    }
                    if (_17437 <= 0.0)
                    {
                        _18117 = _17357;
                        continue;
                    }
                    float _17439;
                    if (_339._m29[_17356]._m5 > 0.0)
                    {
                        _17439 = mix(1.0, _1659.sample(_1659Smplr, (((_3579._m0.xy + (_339._m41.xy * (_339._m41.z - _3579._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_17356]._m5 * fast::clamp(1.0 - ((_3579._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17439 = 1.0;
                    }
                    float _17452;
                    if (_17439 > 0.0)
                    {
                        float _17442;
                        do
                        {
                            int _7913 = _339._m29[_17356]._m3 - 1;
                            if (_7913 < 0)
                            {
                                _17442 = 1.0;
                                break;
                            }
                            float4 _7994 = _339._m29[_17356]._m7[_7913] * float4(_3579._m0 + (_7784 * _339._m29[_17356]._m2[_7913 / 4][spvSMod(_7913, 4)]), 1.0);
                            float _7997 = _7994.x * 0.5;
                            float _7998 = _7997 + 0.5;
                            float _8001 = _7994.y * 0.5;
                            float _8002 = 0.5 - _8001;
                            float _8004 = _7994.z;
                            float _8022 = fast::min(fast::min(_7998, _8002), fast::min(0.5 - _7997, _8001 + 0.5)) - ((float2(1.0) / float2(int3(_1774.get_width(), _1774.get_height(), _1774.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8022, 0.0) || _8022 < 0.0))
                            {
                                _17442 = 1.0;
                                break;
                            }
                            float4 _7949 = float4(_7998, _8002, float(_339._m29[_17356]._m4 + _7913), _8004);
                            float _7951 = _1774.sample_compare(_1774Smplr, _7949.xy, uint(rint(_7949.z)), _8004);
                            float _17441;
                            if (_339._m29[_17356]._m6 > 0.0)
                            {
                                _17441 = mix(1.0, _7951, fast::clamp(_8022 / _339._m29[_17356]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17441 = _7951;
                            }
                            _17442 = _17441;
                            break;
                        } while(false);
                        _17452 = _17439 * _17442;
                    }
                    else
                    {
                        _17452 = _17439;
                    }
                    float3 _8044 = (_339._m29[_17356]._m1.xyz * _339._m29[_17356]._m1.w) * _339._m13;
                    _18117 = _17357 + ((powr(fast::max(mix(float3(dot(_8044, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8044, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17437) * _17452);
                }
                _17371 = mix(_17354, _3579._m9, _4238);
                _17370 = mix(_17355, _3579._m10 + _17357, _4238);
                _17369 = _17360 * (1.0 - _4200);
            }
            else
            {
                _17371 = _17354;
                _17370 = _17355;
                _17369 = _17360;
            }
            float _4178 = 1.0 - (in.m_3521 * _339._m16);
            float4 _3735 = out.m_3573;
            float3 _8078 = powr(fast::max((powr(fast::max(_3735.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17371 * _4178) + _17370)) + _17369, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3573.x = _8078.x;
            out.m_3573.y = _8078.y;
            out.m_3573.z = _8078.z;
            if ((_1062._m7 & 65536) != int(0u))
            {
                float3 _17422;
                do
                {
                    float _8106 = 1.0 - _4200;
                    if (_8106 <= 0.0)
                    {
                        _17422 = out.m_3573.xyz;
                        break;
                    }
                    float3 _8117 = float3(_3579._m6, 2.0);
                    float4 _8118 = _1037.sample(_1037Smplr, _8117.xy, uint(rint(_8117.z)));
                    float3x3 _8130 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz));
                    float3 _8137 = _8130 * reflect(-_3584, _17379);
                    float _8203 = _8137.z;
                    float _8229 = fast::max(dot(_8137, _339._m31.xyz), 0.0);
                    float _8233 = 1.0 - abs(_8203);
                    float _17419;
                    do
                    {
                        if (_339._m7.z <= 0.0)
                        {
                            _17419 = 0.0;
                            break;
                        }
                        float3 _8288 = fast::normalize(_8137);
                        float _8290 = _8288.z;
                        float _17418;
                        if (_8290 > 0.0)
                        {
                            float3 _8354 = -(_8130 * _339._m2[3].xyz);
                            float _8294 = _8354.z;
                            _17418 = fast::clamp((fast::max(_339._m35 - _8294, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_8294, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_8290 * _339._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17418 = 1.0;
                        }
                        _17419 = ((_339._m6.w * _339._m34) * (1.0 - smoothstep(0.0, _339._m7.z, _8290))) * mix(_17418, 1.0, _339._m36);
                        break;
                    } while(false);
                    float3 _17421;
                    _17421 = float3(0.0);
                    for (int _17420 = 0; _17420 < _339._m27; )
                    {
                        float3 _8418 = (_339._m29[_17420]._m1.xyz * _339._m29[_17420]._m1.w) * _339._m13;
                        _17421 += (powr(fast::max(mix(float3(dot(_8418, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8418, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_339._m29[_17420]._m0.z, 0.0));
                        _17420++;
                        continue;
                    }
                    float3 _8154 = mix(_17421 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_932.sample(_932Smplr, float3(-_8137.x, _8137.y, _8203), level(fast::clamp(7.0 - log2(_17375.w + 1.0), 0.0, 6.0))).xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_8229 * _8229) * _8229) * _8229) * _8233) * _8233) + (0.5 * powr(_8229, 64.0)))), _339._m6.xyz, float3(fast::max(_17419, _339._m6.w * _339._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8203)));
                    float _8439 = 1.0 - fast::clamp(dot(_17379, _3584), 0.0, 1.0);
                    float _8442 = _8439 * _8439;
                    _17422 = powr(fast::max(powr(fast::max(out.m_3573.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_17375.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17375.x, fast::max(_17375.y, _17375.z)), 0.0, 1.0)) - _17375.xyz) * ((_8442 * _8442) * _8439))) * mix(float3(dot(_8154, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8154, float3(0.1500000059604644775390625))) * powr(_8118.w, 4.0)) * _4178) * _8106), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3573.x = _17422.x;
                out.m_3573.y = _17422.y;
                out.m_3573.z = _17422.z;
            }
            float4 _3769 = out.m_3573;
            float _8483 = _339._m6.w * _339._m34;
            float3 _8557 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz)) * _339._m2[3].xyz;
            float3 _8558 = -_8557;
            float _8510 = _8558.z;
            float _8514 = fast::min(_8510, _3579._m0.z);
            float _8518 = fast::max(_8510, _3579._m0.z);
            float _8521 = _8518 - _8514;
            float _17428;
            if (_8521 > 1.0)
            {
                _17428 = ((fast::min(_8518, _339._m35) - fast::min(_8514, _339._m35)) + (_339._m37 * (exp((-fast::max(fast::max(_8514, _339._m35) - _339._m35, 0.0)) / _339._m37) - exp((-fast::max(fast::max(_8518, _339._m35) - _339._m35, 0.0)) / _339._m37)))) / _8521;
            }
            else
            {
                _17428 = exp((-fast::max((0.5 * (_8514 + _8518)) - _339._m35, 0.0)) / _339._m37);
            }
            float3 _3782 = mix(_3769.xyz, _339._m6.xyz, float3(_8483 * smoothstep(_339._m7.x, fast::max(_339._m7.y, _339._m7.x + 1.0), _3589 * mix(_17428, 1.0, _339._m36))));
            out.m_3573.x = _3782.x;
            out.m_3573.y = _3782.y;
            out.m_3573.z = _3782.z;
            float _17433;
            do
            {
                if (_339._m6.w <= 0.0)
                {
                    _17433 = 0.0;
                    break;
                }
                float _17429;
                do
                {
                    if (_339._m28.y <= 0.0)
                    {
                        _17429 = 0.0;
                        break;
                    }
                    _17429 = smoothstep(_339._m28.x, fast::max(_339._m28.y, _339._m28.x + 1.0), distance(_8558, _3579._m0));
                    break;
                } while(false);
                float _17432;
                do
                {
                    if (_339._m7.w <= 0.0)
                    {
                        _17432 = 0.0;
                        break;
                    }
                    float _17431;
                    _17431 = 0.0;
                    for (int _17430 = 0; _17430 < 16; )
                    {
                        float2 _8725 = mix(_8558.xy, _3579._m0.xy, float2((float(_17430) + 0.5) * 0.0625));
                        float2 _8736 = fast::min(_8725 - _339._m8.xy, _339._m8.zw - _8725);
                        _17431 += (1.0 - smoothstep(0.0, _339._m7.w, fast::min(_8736.x, _8736.y)));
                        _17430++;
                        continue;
                    }
                    _17432 = 1.0 - exp(-(((_17431 * 0.375) * distance(_8558.xy, _3579._m0.xy)) / _339._m7.w));
                    break;
                } while(false);
                _17433 = _339._m6.w * fast::max(_17429, _17432);
                break;
            } while(false);
            if (_17433 > 0.0)
            {
                float4 _3798 = out.m_3573;
                float3 _8776 = fast::normalize(_3579._m0 + _8557);
                float4 _8810 = _932.sample(_932Smplr, float3(-_8776.x, _8776.yz));
                float _8833 = fast::max(dot(_8776, _339._m31.xyz), 0.0);
                float _8837 = 1.0 - abs(_8776.z);
                float _17435;
                do
                {
                    if (_339._m7.z <= 0.0)
                    {
                        _17435 = 0.0;
                        break;
                    }
                    float3 _8892 = fast::normalize(_8776);
                    float _8894 = _8892.z;
                    float _17434;
                    if (_8894 > 0.0)
                    {
                        _17434 = fast::clamp((fast::max(_339._m35 - _8510, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_8510, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_8894 * _339._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17434 = 1.0;
                    }
                    _17435 = (_8483 * (1.0 - smoothstep(0.0, _339._m7.z, _8894))) * mix(_17434, 1.0, _339._m36);
                    break;
                } while(false);
                float3 _3806 = mix(_3798.xyz, mix((_8810.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_8833 * _8833) * _8833) * _8833) * _8837) * _8837) + (0.5 * powr(_8833, 64.0)))), _339._m6.xyz, float3(fast::max(_17435, _339._m6.w * _339._m30.w))), float3(_17433));
                out.m_3573.x = _3806.x;
                out.m_3573.y = _3806.y;
                out.m_3573.z = _3806.z;
            }
        }
        else
        {
            float4 _16429;
            if ((_1062._m13 & 33554432) == 33554432)
            {
                float3 _9024 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz)) * _339._m2[3].xyz;
                float3 _9025 = -_9024;
                float3 _8980 = fast::normalize(_3579._m0 + _9024);
                float3 _8985 = faceforward(fast::normalize(_3579._m1), _8980, _3579._m1);
                float _8990 = fast::clamp(1.0 + dot(_8985, _8980), 0.0, 1.0);
                float3 _8993 = reflect(_8980, _8985);
                float4 _9041 = _932.sample(_932Smplr, float3(-_8993.x, _8993.yz));
                float _9064 = fast::max(dot(_8993, _339._m31.xyz), 0.0);
                float _9068 = 1.0 - abs(_8993.z);
                float _16428;
                do
                {
                    if (_339._m7.z <= 0.0)
                    {
                        _16428 = 0.0;
                        break;
                    }
                    float3 _9123 = fast::normalize(_8993);
                    float _9125 = _9123.z;
                    float _16427;
                    if (_9125 > 0.0)
                    {
                        float _9129 = _9025.z;
                        _16427 = fast::clamp((fast::max(_339._m35 - _9129, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_9129, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_9125 * _339._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16427 = 1.0;
                    }
                    _16428 = ((_339._m6.w * _339._m34) * (1.0 - smoothstep(0.0, _339._m7.z, _9125))) * mix(_16427, 1.0, _339._m36);
                    break;
                } while(false);
                float3 _9052 = mix((_9041.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_9064 * _9064) * _9064) * _9064) * _9068) * _9068) + (0.5 * powr(_9064, 64.0)))), _339._m6.xyz, float3(fast::max(_16428, _339._m6.w * _339._m30.w)));
                _16429 = float4(_9052, mix(0.07999999821186065673828125, 1.0, (((_8990 * _8990) * _8990) * _8990) * _8990)) * _3579._m8;
            }
            else
            {
                float4 _16426;
                do
                {
                    if ((_1062._m13 & 2048) == 2048)
                    {
                        _16426 = mix(_1178.sample(_1178Smplr, _3579._m6), _1182.sample(_1182Smplr, _3579._m6), float4(_1062._m20));
                        break;
                    }
                    _16426 = _1178.sample(_1178Smplr, _3579._m6);
                    break;
                } while(false);
                _16429 = _16426 * _3579._m8;
            }
            float4 _16432;
            if (_339._m26 == 2)
            {
                float3 _16430;
                do
                {
                    int3 _9287 = clamp(int3(floor(((_3579._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                    int _9314 = (((((_9287.z * int(_339._m5._m3.y)) + _9287.y) * int(_339._m5._m3.x)) + _9287.x) * 2) + 1;
                    if (_1391._m0[_9314] < 3)
                    {
                        _16430 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_9314] < 6)
                        {
                            _16430 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_9314] < 9)
                            {
                                _16430 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16430 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9236 = _16430 * (0.5 + dot(_16429.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16131 = _16429;
                _16131.x = _9236.x;
                _16131.y = _9236.y;
                _16131.z = _9236.z;
                _16432 = _16131;
            }
            else
            {
                _16432 = _16429;
            }
            out.m_3573 = _16432;
            if ((_1062._m13 & 65536) == 65536)
            {
                float _9351 = fast::clamp((_3589 - _339._m17) * 0.0078125, 0.0, 1.0);
                float3 _16624;
                float3 _16625;
                float3 _16630;
                if (_9351 < 1.0)
                {
                    float4 _16552;
                    float3 _16553;
                    if ((_1062._m13 & 131072) == 131072)
                    {
                        float _9428 = powr(1.0 + _1062._m10, 4.0);
                        _16553 = fast::normalize(_3579._m3);
                        _16552 = float4(_16432.xyz * powr(8.0 / (_9428 + 2.0), 0.4545454680919647216796875), _9428);
                    }
                    else
                    {
                        float3 _9490 = float3(_3579._m6, 1.0);
                        float3 _9501 = float3(_1062._m9, _1062._m9, 1.0);
                        float3 _9528 = float3(_3579._m6, 2.0);
                        float4 _9529 = _1037.sample(_1037Smplr, _9528.xy, uint(rint(_9528.z)));
                        float2 _9538;
                        _9538.x = _1037.calculate_clamped_lod(_1037Smplr, _3579._m6);
                        _9538.y = _1037.calculate_unclamped_lod(_1037Smplr, _3579._m6);
                        float3 _9549 = (_1037.sample(_1037Smplr, _9490.xy, uint(rint(_9490.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _9561 = (_1037.sample(_1037Smplr, _9490.xy, uint(rint(_9490.z)), level(fast::max(1.0, _9538.x))).xyz * 2.0) - float3(1.0);
                        float _9599 = length(_9549);
                        float _9605 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _9538.x, 0.0, 1.0);
                        float _9622 = length(_9561);
                        float _9578 = powr(1.0 + (_1062._m10 * _9529.w), 4.0);
                        _16553 = fast::normalize(float3x3(_3579._m4, _3579._m5, _3579._m3) * (((_1037.sample(_1037Smplr, _9490.xy, uint(rint(_9490.z))).xyz * 2.0) - float3(1.0)) * _9501));
                        _16552 = float4(_9529.xyz, _9578 * fast::min(1.0 / (1.0 + (_9578 * ((1.0 / fast::clamp(length((_9549 * (fast::min(_9599 + _9605, fast::max(_9599, 1.0)) / _9599)) * _9501), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9578 * ((1.0 / fast::clamp(length((_9561 * (fast::min(_9622 + _9605, fast::max(_9622, 1.0)) / _9622)) * _9501), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9680 = powr(fast::max(_16552.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9477 = _9680.x;
                    float4 _16138;
                    _16138.x = _9477;
                    float _9479 = _9680.y;
                    _16138.y = _9479;
                    float _9481 = _9680.z;
                    _16138.z = _9481;
                    float _9688 = fract(sin(dot(_3579._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9363 = sin(_9688);
                    float _9365 = cos(_9688);
                    float3 _9803 = fast::normalize(_3579._m1);
                    float _9824 = 0.5 * _9803.z;
                    float4 _9862 = _1480.sample(_1480Smplr, _3579._m7);
                    float4 _9869 = _1480.sample(_1480Smplr, _3579._m7);
                    float _9834 = fast::max(0.25, _9862.y) * (1.0 - (_9869.x * _339._m16));
                    float3 _16555;
                    _16555 = float3(0.0);
                    for (int _16554 = 0; _16554 < _339._m27; )
                    {
                        float3 _9922 = (_339._m29[_16554]._m1.xyz * _339._m29[_16554]._m1.w) * _339._m13;
                        _16555 += (powr(fast::max(mix(float3(dot(_9922, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9922, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_339._m29[_16554]._m0.z, 0.0));
                        _16554++;
                        continue;
                    }
                    float3 _9857 = (powr(fast::max((powr(float3(2.0) + _932.sample(_932Smplr, _9803, level(6.0)).xyz, float3(2.0)) * float3(_339._m12)) * _9834, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9824)) + (((_16555 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9834), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9824));
                    float3 _16567;
                    float3 _16570;
                    if (_339._m23 == 0)
                    {
                        int3 _9963 = clamp(int3(floor(((_3579._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                        int _9984 = ((((_9963.z * int(_339._m5._m3.y)) + _9963.y) * int(_339._m5._m3.x)) + _9963.x) * 2;
                        int _9990 = _9984 + 1;
                        float3 _16568;
                        float3 _16571;
                        _16571 = float3(0.0);
                        _16568 = float3(0.0);
                        float3 _17189;
                        float3 _17190;
                        for (int _16556 = 0; _16556 < _1391._m0[_9990]; _16571 = _17190, _16568 = _17189, _16556++)
                        {
                            int _9733 = _1391._m0[_9984] + _16556;
                            do
                            {
                                float3 _10027 = _2956._m1[_1408._m0[_9733]]._m0.xyz - _3579._m0;
                                float _10036 = fast::clamp(1.0 - (length(_10027) / _2956._m1[_1408._m0[_9733]]._m0.w), 0.0, 1.0);
                                if (_10036 <= 0.0)
                                {
                                    _17190 = _16571;
                                    _17189 = _16568;
                                    break;
                                }
                                float3 _10050 = fast::normalize(_339._m2 * float4(_10027, 0.0)).xyz;
                                float _10065 = dot(_10050, _16553);
                                float _17037;
                                if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                                {
                                    _17037 = abs(_10065);
                                }
                                else
                                {
                                    _17037 = fast::max(0.0, _10065);
                                }
                                if ((_10036 * _17037) <= 0.0)
                                {
                                    _17190 = _16571;
                                    _17189 = _16568;
                                    break;
                                }
                                float3 _10137 = (_2956._m1[_1408._m0[_9733]]._m1.xyz * _2956._m1[_1408._m0[_9733]]._m1.w) * _339._m13;
                                float3 _10150 = powr(fast::max(mix(float3(dot(_10137, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10137, float3(_339._m14)) * _10036, float3(0.0)), float3(2.2000000476837158203125));
                                float _17095;
                                do
                                {
                                    if (_2956._m1[_1408._m0[_9733]]._m2.x < 0.0)
                                    {
                                        _17095 = 1.0;
                                        break;
                                    }
                                    float2 _10213 = float2(int2(_2204.get_width(), _2204.get_height()));
                                    float2 _10220 = _2956._m1[_1408._m0[_9733]]._m2 / _10213;
                                    float3 _10230 = _3579._m0 - _2956._m1[_1408._m0[_9733]]._m0.xyz;
                                    float _10242 = ((_2956._m1[_1408._m0[_9733]]._m0.w * 3.0) * (length(_10230) / _2956._m1[_1408._m0[_9733]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10264 = (_3579._m0 + ((_3579._m1 * _10242) * (1.0 - fast::max(dot(_3579._m1, fast::normalize(-_10230)), 0.0)))) - _2956._m1[_1408._m0[_9733]]._m0.xyz;
                                    float _10270 = length(_10264) / _2956._m1[_1408._m0[_9733]]._m0.w;
                                    float3 _10401 = abs(_10264);
                                    float _10403 = _10401.x;
                                    float _10405 = _10401.y;
                                    bool _10406 = _10403 >= _10405;
                                    bool _10414;
                                    if (_10406)
                                    {
                                        _10414 = _10403 >= _10401.z;
                                    }
                                    else
                                    {
                                        _10414 = _10406;
                                    }
                                    int _17040;
                                    if (_10414)
                                    {
                                        _17040 = (_10264.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10440 = _10405 >= _10403;
                                        bool _10448;
                                        if (_10440)
                                        {
                                            _10448 = _10405 >= _10401.z;
                                        }
                                        else
                                        {
                                            _10448 = _10440;
                                        }
                                        int _17042;
                                        if (_10448)
                                        {
                                            _17042 = (_10264.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17042 = (_10264.z > 0.0) ? 4 : 5;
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
                                                bool _10512 = _17040 == 3;
                                                float3 _17048;
                                                if (_10512)
                                                {
                                                    _17048 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17048 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17040 == 4));
                                                }
                                                _17052 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10512));
                                                _17047 = _17048;
                                            }
                                            _17051 = _17052;
                                            _17046 = _17047;
                                        }
                                        _17050 = _17051;
                                        _17045 = _17046;
                                    }
                                    float2 _10282 = float2(0.5) / _10213;
                                    float2 _10285 = _10220 + _10282;
                                    float2 _10291 = (_10220 + float2(0.03125)) - _10282;
                                    float _10298 = _10036 * fast::clamp(1.0 - (_3589 * 0.00048828125), 0.0, 1.0);
                                    int _17055;
                                    if (_10298 > 0.300000011920928955078125)
                                    {
                                        _17055 = 1;
                                    }
                                    else
                                    {
                                        _17055 = (_10298 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10311 = max(1, (_339._m18 / _17055));
                                    float _17057;
                                    _17057 = 0.0;
                                    float _10385;
                                    for (int _17056 = 0; _17056 < _10311; _17057 = _10385, _17056++)
                                    {
                                        float3 _10357 = _10264 + (((_17045 * ((_9365 * _2471[_17056].x) - (_9363 * _2471[_17056].y))) - (_17050 * ((_9363 * _2471[_17056].x) + (_9365 * _2471[_17056].y)))) * _10242);
                                        float3 _10529 = abs(_10357);
                                        float _10531 = _10529.x;
                                        float _10533 = _10529.y;
                                        bool _10534 = _10531 >= _10533;
                                        bool _10542;
                                        if (_10534)
                                        {
                                            _10542 = _10531 >= _10529.z;
                                        }
                                        else
                                        {
                                            _10542 = _10534;
                                        }
                                        float _17058;
                                        float _17063;
                                        float _17068;
                                        int _17073;
                                        if (_10542)
                                        {
                                            bool _10548 = _10357.x > 0.0;
                                            float _17059;
                                            if (_10548)
                                            {
                                                _17059 = -_10357.z;
                                            }
                                            else
                                            {
                                                _17059 = _10357.z;
                                            }
                                            _17073 = _10548 ? 0 : 1;
                                            _17068 = _10531;
                                            _17063 = -_10357.y;
                                            _17058 = _17059;
                                        }
                                        else
                                        {
                                            bool _10568 = _10533 >= _10531;
                                            bool _10576;
                                            if (_10568)
                                            {
                                                _10576 = _10533 >= _10529.z;
                                            }
                                            else
                                            {
                                                _10576 = _10568;
                                            }
                                            float _17060;
                                            float _17065;
                                            float _17070;
                                            int _17075;
                                            if (_10576)
                                            {
                                                bool _10582 = _10357.y > 0.0;
                                                float _17066;
                                                if (_10582)
                                                {
                                                    _17066 = _10357.z;
                                                }
                                                else
                                                {
                                                    _17066 = -_10357.z;
                                                }
                                                _17075 = _10582 ? 2 : 3;
                                                _17070 = _10533;
                                                _17065 = _17066;
                                                _17060 = _10357.x;
                                            }
                                            else
                                            {
                                                bool _10600 = _10357.z > 0.0;
                                                float _17062;
                                                if (_10600)
                                                {
                                                    _17062 = _10357.x;
                                                }
                                                else
                                                {
                                                    _17062 = -_10357.x;
                                                }
                                                _17075 = _10600 ? 4 : 5;
                                                _17070 = _10529.z;
                                                _17065 = -_10357.y;
                                                _17060 = _17062;
                                            }
                                            _17073 = _17075;
                                            _17068 = _17070;
                                            _17063 = _17065;
                                            _17058 = _17060;
                                        }
                                        float2 _10625 = (float2(_17058, _17063) / float2(2.0 * _17068)) + float2(0.5);
                                        _10625.y = 1.0 - _10625.y;
                                        float3 _10381 = float3(fast::clamp(_10220 + (_10625 * float2(0.03125)), _10285, _10291), _10270);
                                        float _17078;
                                        do
                                        {
                                            if (_17073 == 0)
                                            {
                                                _17078 = _2204.sample_compare(_2204Smplr, _10381.xy, _10270);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17073 == 1)
                                                {
                                                    _17078 = _2215.sample_compare(_2215Smplr, _10381.xy, _10270);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17073 == 2)
                                                    {
                                                        _17078 = _2226.sample_compare(_2226Smplr, _10381.xy, _10270);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17073 == 3)
                                                        {
                                                            _17078 = _2237.sample_compare(_2237Smplr, _10381.xy, _10270);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17073 == 4)
                                                            {
                                                                _17078 = _2248.sample_compare(_2248Smplr, _10381.xy, _10270);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17078 = _2255.sample_compare(_2255Smplr, _10381.xy, _10270);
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
                                        _10385 = _17057 + _17078;
                                    }
                                    _17095 = _17057 / float(_10311);
                                    break;
                                } while(false);
                                if (_17095 <= 0.0)
                                {
                                    _17190 = _16571;
                                    _17189 = _16568;
                                    break;
                                }
                                float _10700 = fast::max(0.0, _10065);
                                float3 _10705 = fast::normalize(_10050 + _3584);
                                float _10718 = fast::max(0.0, dot(_3584, _16553));
                                float _10720 = _16552.w + 2.0;
                                float _10721 = 2.0 / _10720;
                                float _10727 = 1.0 - _10721;
                                float _10780 = 1.0 - fast::clamp(fast::max(0.0, dot(_10705, _3584)), 0.0, 1.0);
                                float _10783 = _10780 * _10780;
                                _17190 = _16571 + ((_10150 * _17037) * _17095);
                                _17189 = _16568 + (((_10150 * _17095) * (_16138.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9477, fast::max(_9479, _9481)), 0.0, 1.0)) - _16138.xyz) * ((_10783 * _10783) * _10780)))) * ((((_10720 * 0.5) * powr(fast::max(0.0, dot(_10705, _16553)), _16552.w)) * (0.5 / fast::max((_10718 * sqrt(((_10700 * _10700) * _10727) + _10721)) + (_10700 * sqrt(((_10718 * _10718) * _10727) + _10721)), 9.9999997473787516355514526367188e-05))) * _10700));
                                break;
                            } while(false);
                        }
                        _16570 = _16571;
                        _16567 = _16568;
                    }
                    else
                    {
                        _16570 = float3(0.0);
                        _16567 = float3(0.0);
                    }
                    float3 _16566;
                    float3 _16569;
                    _16569 = _16570;
                    _16566 = _16567;
                    spvUnsafeArray<uint4, 4> _9701;
                    float3 _17937;
                    float3 _17938;
                    for (int _16557 = 0; _16557 < _2986._m0; _16569 = _17938, _16566 = _17937, _16557++)
                    {
                        _9701[0] = _2993._m0[0u];
                        _9701[1] = _2993._m0[1u];
                        _9701[2] = _2993._m0[2u];
                        _9701[3] = _2993._m0[3u];
                        if ((_9701[_16557 >> 7][(_16557 >> 5) & 3] & (1u << uint(_16557 & 31))) != 0u)
                        {
                            float3 _17009;
                            float3 _17010;
                            do
                            {
                                float3 _10849 = _2986._m1[_16557]._m0.xyz - _3579._m0;
                                float _10858 = fast::clamp(1.0 - (length(_10849) / _2986._m1[_16557]._m0.w), 0.0, 1.0);
                                if (_10858 <= 0.0)
                                {
                                    _17010 = _16569;
                                    _17009 = _16566;
                                    break;
                                }
                                float3 _10872 = fast::normalize(_339._m2 * float4(_10849, 0.0)).xyz;
                                float _10887 = dot(_10872, _16553);
                                float _16857;
                                if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                                {
                                    _16857 = abs(_10887);
                                }
                                else
                                {
                                    _16857 = fast::max(0.0, _10887);
                                }
                                if ((_10858 * _16857) <= 0.0)
                                {
                                    _17010 = _16569;
                                    _17009 = _16566;
                                    break;
                                }
                                float3 _10959 = (_2986._m1[_16557]._m1.xyz * _2986._m1[_16557]._m1.w) * _339._m13;
                                float3 _10972 = powr(fast::max(mix(float3(dot(_10959, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10959, float3(_339._m14)) * _10858, float3(0.0)), float3(2.2000000476837158203125));
                                float _16915;
                                do
                                {
                                    if (_2986._m1[_16557]._m2.x < 0.0)
                                    {
                                        _16915 = 1.0;
                                        break;
                                    }
                                    float2 _11035 = float2(int2(_2204.get_width(), _2204.get_height()));
                                    float2 _11042 = _2986._m1[_16557]._m2 / _11035;
                                    float3 _11052 = _3579._m0 - _2986._m1[_16557]._m0.xyz;
                                    float _11064 = ((_2986._m1[_16557]._m0.w * 3.0) * (length(_11052) / _2986._m1[_16557]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11086 = (_3579._m0 + ((_3579._m1 * _11064) * (1.0 - fast::max(dot(_3579._m1, fast::normalize(-_11052)), 0.0)))) - _2986._m1[_16557]._m0.xyz;
                                    float _11092 = length(_11086) / _2986._m1[_16557]._m0.w;
                                    float3 _11223 = abs(_11086);
                                    float _11225 = _11223.x;
                                    float _11227 = _11223.y;
                                    bool _11228 = _11225 >= _11227;
                                    bool _11236;
                                    if (_11228)
                                    {
                                        _11236 = _11225 >= _11223.z;
                                    }
                                    else
                                    {
                                        _11236 = _11228;
                                    }
                                    int _16860;
                                    if (_11236)
                                    {
                                        _16860 = (_11086.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11262 = _11227 >= _11225;
                                        bool _11270;
                                        if (_11262)
                                        {
                                            _11270 = _11227 >= _11223.z;
                                        }
                                        else
                                        {
                                            _11270 = _11262;
                                        }
                                        int _16862;
                                        if (_11270)
                                        {
                                            _16862 = (_11086.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16862 = (_11086.z > 0.0) ? 4 : 5;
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
                                                bool _11334 = _16860 == 3;
                                                float3 _16868;
                                                if (_11334)
                                                {
                                                    _16868 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16868 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16860 == 4));
                                                }
                                                _16872 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11334));
                                                _16867 = _16868;
                                            }
                                            _16871 = _16872;
                                            _16866 = _16867;
                                        }
                                        _16870 = _16871;
                                        _16865 = _16866;
                                    }
                                    float2 _11104 = float2(0.5) / _11035;
                                    float2 _11107 = _11042 + _11104;
                                    float2 _11113 = (_11042 + float2(0.03125)) - _11104;
                                    float _11120 = _10858 * fast::clamp(1.0 - (_3589 * 0.00048828125), 0.0, 1.0);
                                    int _16875;
                                    if (_11120 > 0.300000011920928955078125)
                                    {
                                        _16875 = 1;
                                    }
                                    else
                                    {
                                        _16875 = (_11120 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11133 = max(1, (_339._m18 / _16875));
                                    float _16877;
                                    _16877 = 0.0;
                                    float _11207;
                                    for (int _16876 = 0; _16876 < _11133; _16877 = _11207, _16876++)
                                    {
                                        float3 _11179 = _11086 + (((_16865 * ((_9365 * _2471[_16876].x) - (_9363 * _2471[_16876].y))) - (_16870 * ((_9363 * _2471[_16876].x) + (_9365 * _2471[_16876].y)))) * _11064);
                                        float3 _11351 = abs(_11179);
                                        float _11353 = _11351.x;
                                        float _11355 = _11351.y;
                                        bool _11356 = _11353 >= _11355;
                                        bool _11364;
                                        if (_11356)
                                        {
                                            _11364 = _11353 >= _11351.z;
                                        }
                                        else
                                        {
                                            _11364 = _11356;
                                        }
                                        float _16878;
                                        float _16883;
                                        float _16888;
                                        int _16893;
                                        if (_11364)
                                        {
                                            bool _11370 = _11179.x > 0.0;
                                            float _16879;
                                            if (_11370)
                                            {
                                                _16879 = -_11179.z;
                                            }
                                            else
                                            {
                                                _16879 = _11179.z;
                                            }
                                            _16893 = _11370 ? 0 : 1;
                                            _16888 = _11353;
                                            _16883 = -_11179.y;
                                            _16878 = _16879;
                                        }
                                        else
                                        {
                                            bool _11390 = _11355 >= _11353;
                                            bool _11398;
                                            if (_11390)
                                            {
                                                _11398 = _11355 >= _11351.z;
                                            }
                                            else
                                            {
                                                _11398 = _11390;
                                            }
                                            float _16880;
                                            float _16885;
                                            float _16890;
                                            int _16895;
                                            if (_11398)
                                            {
                                                bool _11404 = _11179.y > 0.0;
                                                float _16886;
                                                if (_11404)
                                                {
                                                    _16886 = _11179.z;
                                                }
                                                else
                                                {
                                                    _16886 = -_11179.z;
                                                }
                                                _16895 = _11404 ? 2 : 3;
                                                _16890 = _11355;
                                                _16885 = _16886;
                                                _16880 = _11179.x;
                                            }
                                            else
                                            {
                                                bool _11422 = _11179.z > 0.0;
                                                float _16882;
                                                if (_11422)
                                                {
                                                    _16882 = _11179.x;
                                                }
                                                else
                                                {
                                                    _16882 = -_11179.x;
                                                }
                                                _16895 = _11422 ? 4 : 5;
                                                _16890 = _11351.z;
                                                _16885 = -_11179.y;
                                                _16880 = _16882;
                                            }
                                            _16893 = _16895;
                                            _16888 = _16890;
                                            _16883 = _16885;
                                            _16878 = _16880;
                                        }
                                        float2 _11447 = (float2(_16878, _16883) / float2(2.0 * _16888)) + float2(0.5);
                                        _11447.y = 1.0 - _11447.y;
                                        float3 _11203 = float3(fast::clamp(_11042 + (_11447 * float2(0.03125)), _11107, _11113), _11092);
                                        float _16898;
                                        do
                                        {
                                            if (_16893 == 0)
                                            {
                                                _16898 = _2204.sample_compare(_2204Smplr, _11203.xy, _11092);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16893 == 1)
                                                {
                                                    _16898 = _2215.sample_compare(_2215Smplr, _11203.xy, _11092);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16893 == 2)
                                                    {
                                                        _16898 = _2226.sample_compare(_2226Smplr, _11203.xy, _11092);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16893 == 3)
                                                        {
                                                            _16898 = _2237.sample_compare(_2237Smplr, _11203.xy, _11092);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16893 == 4)
                                                            {
                                                                _16898 = _2248.sample_compare(_2248Smplr, _11203.xy, _11092);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16898 = _2255.sample_compare(_2255Smplr, _11203.xy, _11092);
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
                                        _11207 = _16877 + _16898;
                                    }
                                    _16915 = _16877 / float(_11133);
                                    break;
                                } while(false);
                                if (_16915 <= 0.0)
                                {
                                    _17010 = _16569;
                                    _17009 = _16566;
                                    break;
                                }
                                float _11522 = fast::max(0.0, _10887);
                                float3 _11527 = fast::normalize(_10872 + _3584);
                                float _11540 = fast::max(0.0, dot(_3584, _16553));
                                float _11542 = _16552.w + 2.0;
                                float _11543 = 2.0 / _11542;
                                float _11549 = 1.0 - _11543;
                                float _11602 = 1.0 - fast::clamp(fast::max(0.0, dot(_11527, _3584)), 0.0, 1.0);
                                float _11605 = _11602 * _11602;
                                _17010 = _16569 + ((_10972 * _16857) * _16915);
                                _17009 = _16566 + (((_10972 * _16915) * (_16138.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9477, fast::max(_9479, _9481)), 0.0, 1.0)) - _16138.xyz) * ((_11605 * _11605) * _11602)))) * ((((_11542 * 0.5) * powr(fast::max(0.0, dot(_11527, _16553)), _16552.w)) * (0.5 / fast::max((_11540 * sqrt(((_11522 * _11522) * _11549) + _11543)) + (_11522 * sqrt(((_11540 * _11540) * _11549) + _11543)), 9.9999997473787516355514526367188e-05))) * _11522));
                                break;
                            } while(false);
                            _17938 = _17010;
                            _17937 = _17009;
                        }
                        else
                        {
                            _17938 = _16569;
                            _17937 = _16566;
                        }
                    }
                    float3 _16620;
                    do
                    {
                        float4 _11721 = _1465.sample(_1465Smplr, _3579._m7);
                        float3 _11729 = ((_11721.xyz * 2.0) - float3(1.0)) * _339._m15;
                        float _11647 = length(_11729);
                        if (_11647 == 0.0)
                        {
                            _16620 = _16569;
                            break;
                        }
                        float _11673 = _11647 * ((dot(_3579._m3, fast::normalize(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz) * _11729)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11673 == 0.0)
                        {
                            _16620 = _16569;
                            break;
                        }
                        float3 _11689 = (_3579._m0 * 0.0500000007450580596923828125) + float3(float(_339._m11) * 0.0005000000237487256526947021484375);
                        float3 _11744 = floor(_11689);
                        float3 _11747 = _11689 - _11744;
                        float3 _11755 = (_11747 * _11747) * (float3(3.0) - (_11747 * 2.0));
                        float3 _11829 = fract(_11744 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11838 = _11829 + float3(dot(_11829, _11829.yxz + float3(19.1900005340576171875)));
                        float _11840 = _11838.x;
                        float _11842 = _11838.y;
                        float _11845 = _11838.z;
                        float3 _11872 = fract((_11744 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11881 = _11872 + float3(dot(_11872, _11872.yxz + float3(19.1900005340576171875)));
                        float _11883 = _11881.x;
                        float _11885 = _11881.y;
                        float _11888 = _11881.z;
                        float _11769 = _11755.x;
                        float3 _11915 = fract((_11744 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11924 = _11915 + float3(dot(_11915, _11915.yxz + float3(19.1900005340576171875)));
                        float _11926 = _11924.x;
                        float _11928 = _11924.y;
                        float _11931 = _11924.z;
                        float3 _11958 = fract((_11744 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11967 = _11958 + float3(dot(_11958, _11958.yxz + float3(19.1900005340576171875)));
                        float _11969 = _11967.x;
                        float _11971 = _11967.y;
                        float _11974 = _11967.z;
                        float _11787 = _11755.z;
                        float3 _12001 = fract((_11744 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12010 = _12001 + float3(dot(_12001, _12001.yxz + float3(19.1900005340576171875)));
                        float _12012 = _12010.x;
                        float _12014 = _12010.y;
                        float _12017 = _12010.z;
                        float3 _12044 = fract((_11744 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12053 = _12044 + float3(dot(_12044, _12044.yxz + float3(19.1900005340576171875)));
                        float _12055 = _12053.x;
                        float _12057 = _12053.y;
                        float _12060 = _12053.z;
                        float3 _12087 = fract((_11744 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12096 = _12087 + float3(dot(_12087, _12087.yxz + float3(19.1900005340576171875)));
                        float _12098 = _12096.x;
                        float _12100 = _12096.y;
                        float _12103 = _12096.z;
                        float3 _12130 = fract((_11744 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12139 = _12130 + float3(dot(_12130, _12130.yxz + float3(19.1900005340576171875)));
                        float _12141 = _12139.x;
                        float _12143 = _12139.y;
                        float _12146 = _12139.z;
                        float _11824 = mix(mix(mix(dot(_11747, float3(-1.0) + (fract(float3((_11840 + _11842) * _11845, (_11840 + _11845) * _11842, (_11842 + _11845) * _11840)) * 2.0)), dot(_11747 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11883 + _11885) * _11888, (_11883 + _11888) * _11885, (_11885 + _11888) * _11883)) * 2.0)), _11769), mix(dot(_11747 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11926 + _11928) * _11931, (_11926 + _11931) * _11928, (_11928 + _11931) * _11926)) * 2.0)), dot(_11747 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11969 + _11971) * _11974, (_11969 + _11974) * _11971, (_11971 + _11974) * _11969)) * 2.0)), _11769), _11787), mix(mix(dot(_11747 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12012 + _12014) * _12017, (_12012 + _12017) * _12014, (_12014 + _12017) * _12012)) * 2.0)), dot(_11747 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12055 + _12057) * _12060, (_12055 + _12060) * _12057, (_12057 + _12060) * _12055)) * 2.0)), _11769), mix(dot(_11747 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12098 + _12100) * _12103, (_12098 + _12103) * _12100, (_12100 + _12103) * _12098)) * 2.0)), dot(_11747 - float3(1.0), float3(-1.0) + (fract(float3((_12141 + _12143) * _12146, (_12141 + _12146) * _12143, (_12143 + _12146) * _12141)) * 2.0)), _11769), _11787), _11755.y);
                        _16620 = _16569 + fast::max(float3(0.0), ((_9857 + _16569) * _11673) * fast::clamp(powr(1.019999980926513671875 - abs(_11824), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12191 = (_1062._m7 & 112) != int(0u);
                    bool _12195 = (_1062._m7 & 8) != int(0u);
                    bool _12198 = _1062._m13 != 0;
                    float3 _16622;
                    float3 _16623;
                    _16623 = _16620;
                    _16622 = _16566;
                    float3 _17951;
                    float3 _17952;
                    float _18097;
                    float _16770;
                    for (int _16621 = 0; _16621 < _339._m27; _16770 = _18097, _16623 = _17952, _16622 = _17951, _16621++)
                    {
                        float3 _12218 = fast::normalize(_339._m2 * float4(_339._m29[_16621]._m0.xyz, 0.0)).xyz;
                        float _12222 = dot(_12218, _16553);
                        float _16738;
                        if ((_12191 || _12195) || _12198)
                        {
                            _16738 = abs(_12222);
                        }
                        else
                        {
                            _16738 = fast::max(0.0, _12222);
                        }
                        if (_16738 <= 0.0)
                        {
                            _18097 = _16770;
                            _17952 = _16623;
                            _17951 = _16622;
                            continue;
                        }
                        float _16786;
                        if (_339._m29[_16621]._m5 > 0.0)
                        {
                            float _12337 = mix(1.0, _1659.sample(_1659Smplr, (((_3579._m0.xy + (_339._m41.xy * (_339._m41.z - _3579._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_16621]._m5 * fast::clamp(1.0 - ((_3579._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                            if (_12337 <= 0.0)
                            {
                                _18097 = _16770;
                                _17952 = _16623;
                                _17951 = _16622;
                                continue;
                            }
                            _16786 = _12337;
                        }
                        else
                        {
                            _16786 = 1.0;
                        }
                        float _16765;
                        do
                        {
                            if (_339._m29[_16621]._m3 == 0)
                            {
                                _16765 = 1.0;
                                break;
                            }
                            float2 _12389 = float2(1.0) / float2(int3(_1774.get_width(), _1774.get_height(), _1774.get_array_size()).xy);
                            bool _16757;
                            float _16766;
                            int _16741 = 0;
                            for (;;)
                            {
                                if (_16741 < _339._m29[_16621]._m3)
                                {
                                    int _12472 = _16741 / 4;
                                    int _12474 = spvSMod(_16741, 4);
                                    float4 _12490 = _339._m29[_16621]._m7[_16741] * float4(_3579._m0 + (_9803 * _339._m29[_16621]._m2[_12472][_12474]), 1.0);
                                    float _12493 = _12490.x * 0.5;
                                    float _12494 = _12493 + 0.5;
                                    float _12497 = _12490.y * 0.5;
                                    float _12498 = 0.5 - _12497;
                                    float _12500 = _12490.z;
                                    float3 _12501 = float3(_12494, _12498, _12500);
                                    float _12517 = _12389.x * 2.0;
                                    float _12518 = fast::min(fast::min(_12494, _12498), fast::min(0.5 - _12493, _12497 + 0.5)) - _12517;
                                    if ((isunordered(_12518, 0.0) || _12518 < 0.0))
                                    {
                                        _16741++;
                                        continue;
                                    }
                                    float _12566 = float(_339._m29[_16621]._m4 + _16741);
                                    int _16742;
                                    float _16743;
                                    _16743 = 0.0;
                                    _16742 = -1;
                                    float _16764;
                                    for (; _16742 <= 1; _16743 = _16764, _16742++)
                                    {
                                        _16764 = _16743;
                                        for (int _16762 = -1; _16762 <= 1; )
                                        {
                                            float4 _12593 = float4(_12501.xy + (float2(float(_16742), float(_16762)) * _12389), _12566, _12500);
                                            _16764 += _1774.sample_compare(_1774Smplr, _12593.xy, uint(rint(_12593.z)), _12500);
                                            _16762++;
                                            continue;
                                        }
                                    }
                                    float _12607 = _16743 * 0.111111111938953399658203125;
                                    int _12538 = _16741 + 1;
                                    bool _12544 = _339._m29[_16621]._m6 > 0.0;
                                    float _16744;
                                    if ((_12538 == _339._m29[_16621]._m3) && _12544)
                                    {
                                        _16744 = mix(1.0, _12607, fast::clamp(_12518 / _339._m29[_16621]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16744 = _12607;
                                    }
                                    float _12414 = _12518 * 10.0;
                                    bool _12416 = _12414 < 1.0;
                                    bool _12423;
                                    if (_12416)
                                    {
                                        _12423 = _12538 < _339._m29[_16621]._m3;
                                    }
                                    else
                                    {
                                        _12423 = _12416;
                                    }
                                    float _16754;
                                    if (_12423)
                                    {
                                        float4 _12632 = _339._m29[_16621]._m7[_12538] * float4(_3579._m0 + (_9803 * _339._m29[_16621]._m2[_12538 / 4][spvSMod(_12538, 4)]), 1.0);
                                        float _12635 = _12632.x * 0.5;
                                        float _12636 = _12635 + 0.5;
                                        float _12639 = _12632.y * 0.5;
                                        float _12640 = 0.5 - _12639;
                                        float _12642 = _12632.z;
                                        float3 _12643 = float3(_12636, _12640, _12642);
                                        float _12660 = fast::min(fast::min(_12636, _12640), fast::min(0.5 - _12635, _12639 + 0.5)) - _12517;
                                        float _16755;
                                        if (_12660 >= 0.0)
                                        {
                                            float _12708 = float(_339._m29[_16621]._m4 + _12538);
                                            int _16749;
                                            float _16750;
                                            _16750 = 0.0;
                                            _16749 = -1;
                                            float _16761;
                                            for (; _16749 <= 1; _16750 = _16761, _16749++)
                                            {
                                                _16761 = _16750;
                                                for (int _16759 = -1; _16759 <= 1; )
                                                {
                                                    float4 _12735 = float4(_12643.xy + (float2(float(_16749), float(_16759)) * _12389), _12708, _12642);
                                                    _16761 += _1774.sample_compare(_1774Smplr, _12735.xy, uint(rint(_12735.z)), _12642);
                                                    _16759++;
                                                    continue;
                                                }
                                            }
                                            float _12749 = _16750 * 0.111111111938953399658203125;
                                            float _16751;
                                            if (((_16741 + 2) == _339._m29[_16621]._m3) && _12544)
                                            {
                                                _16751 = mix(1.0, _12749, fast::clamp(_12660 / _339._m29[_16621]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16751 = _12749;
                                            }
                                            _16755 = mix(_16751, _16744, _12414);
                                        }
                                        else
                                        {
                                            float _16756;
                                            if (_12544)
                                            {
                                                _16756 = mix(1.0, _16744, _12414);
                                            }
                                            else
                                            {
                                                _16756 = _16744;
                                            }
                                            _16755 = _16756;
                                        }
                                        _16754 = _16755;
                                    }
                                    else
                                    {
                                        _16754 = _16744;
                                    }
                                    _16766 = _16754;
                                    _16757 = true;
                                    break;
                                }
                                else
                                {
                                    _16766 = _16770;
                                    _16757 = false;
                                    break;
                                }
                            }
                            if (_16757)
                            {
                                _16765 = _16766;
                                break;
                            }
                            _16765 = 1.0;
                            break;
                        } while(false);
                        float _12264 = _16786 * _16765;
                        if (_12264 <= 0.0)
                        {
                            _18097 = _16765;
                            _17952 = _16623;
                            _17951 = _16622;
                            continue;
                        }
                        float3 _12769 = (_339._m29[_16621]._m1.xyz * _339._m29[_16621]._m1.w) * _339._m13;
                        float3 _12782 = powr(fast::max(mix(float3(dot(_12769, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12769, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12801 = fast::max(0.0, _12222);
                        float3 _12806 = fast::normalize(_12218 + _3584);
                        float _12819 = fast::max(0.0, dot(_3584, _16553));
                        float _12821 = _16552.w + 2.0;
                        float _12822 = 2.0 / _12821;
                        float _12828 = 1.0 - _12822;
                        float _12881 = 1.0 - fast::clamp(fast::max(0.0, dot(_12806, _3584)), 0.0, 1.0);
                        float _12884 = _12881 * _12881;
                        _18097 = _16765;
                        _17952 = _16623 + ((_12782 * _16738) * _12264);
                        _17951 = _16622 + (((_12782 * _12264) * (_16138.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9477, fast::max(_9479, _9481)), 0.0, 1.0)) - _16138.xyz) * ((_12884 * _12884) * _12881)))) * ((((_12821 * 0.5) * powr(fast::max(0.0, dot(_12806, _16553)), _16552.w)) * (0.5 / fast::max((_12819 * sqrt(((_12801 * _12801) * _12828) + _12822)) + (_12801 * sqrt(((_12819 * _12819) * _12828) + _12822)), 9.9999997473787516355514526367188e-05))) * _12801));
                    }
                    _16630 = _16622;
                    _16625 = _16623;
                    _16624 = _9857;
                }
                else
                {
                    _16630 = float3(0.0);
                    _16625 = float3(0.0);
                    _16624 = float3(0.0);
                }
                float3 _16639;
                float3 _16640;
                float3 _16641;
                if (_9351 > 0.0)
                {
                    float3 _9389 = float3(_9351);
                    bool _12932;
                    if (_3599)
                    {
                        _12932 = (_1062._m7 & 120) == 0;
                    }
                    else
                    {
                        _12932 = _3599;
                    }
                    float3 _12935 = fast::normalize(_3579._m1);
                    float3 _16627;
                    _16627 = float3(0.0);
                    float3 _17953;
                    for (int _16626 = 0; _16626 < _339._m27; _16627 = _17953, _16626++)
                    {
                        float _12948 = dot(_339._m29[_16626]._m0.xyz, _12935);
                        float _16716;
                        if (_12932)
                        {
                            _16716 = fast::max(0.0, _12948);
                        }
                        else
                        {
                            _16716 = abs(_12948);
                        }
                        if (_16716 <= 0.0)
                        {
                            _17953 = _16627;
                            continue;
                        }
                        float _16718;
                        if (_339._m29[_16626]._m5 > 0.0)
                        {
                            _16718 = mix(1.0, _1659.sample(_1659Smplr, (((_3579._m0.xy + (_339._m41.xy * (_339._m41.z - _3579._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_16626]._m5 * fast::clamp(1.0 - ((_3579._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16718 = 1.0;
                        }
                        float _16731;
                        if (_16718 > 0.0)
                        {
                            float _16721;
                            do
                            {
                                int _13064 = _339._m29[_16626]._m3 - 1;
                                if (_13064 < 0)
                                {
                                    _16721 = 1.0;
                                    break;
                                }
                                float4 _13145 = _339._m29[_16626]._m7[_13064] * float4(_3579._m0 + (_12935 * _339._m29[_16626]._m2[_13064 / 4][spvSMod(_13064, 4)]), 1.0);
                                float _13148 = _13145.x * 0.5;
                                float _13149 = _13148 + 0.5;
                                float _13152 = _13145.y * 0.5;
                                float _13153 = 0.5 - _13152;
                                float _13155 = _13145.z;
                                float _13173 = fast::min(fast::min(_13149, _13153), fast::min(0.5 - _13148, _13152 + 0.5)) - ((float2(1.0) / float2(int3(_1774.get_width(), _1774.get_height(), _1774.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13173, 0.0) || _13173 < 0.0))
                                {
                                    _16721 = 1.0;
                                    break;
                                }
                                float4 _13100 = float4(_13149, _13153, float(_339._m29[_16626]._m4 + _13064), _13155);
                                float _13102 = _1774.sample_compare(_1774Smplr, _13100.xy, uint(rint(_13100.z)), _13155);
                                float _16720;
                                if (_339._m29[_16626]._m6 > 0.0)
                                {
                                    _16720 = mix(1.0, _13102, fast::clamp(_13173 / _339._m29[_16626]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16720 = _13102;
                                }
                                _16721 = _16720;
                                break;
                            } while(false);
                            _16731 = _16718 * _16721;
                        }
                        else
                        {
                            _16731 = _16718;
                        }
                        float3 _13195 = (_339._m29[_16626]._m1.xyz * _339._m29[_16626]._m1.w) * _339._m13;
                        _17953 = _16627 + ((powr(fast::max(mix(float3(dot(_13195, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13195, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16716) * _16731);
                    }
                    _16641 = mix(_16624, _3579._m9, _9389);
                    _16640 = mix(_16625, _3579._m10 + _16627, _9389);
                    _16639 = _16630 * (1.0 - _9351);
                }
                else
                {
                    _16641 = _16624;
                    _16640 = _16625;
                    _16639 = _16630;
                }
                float4 _3890 = out.m_3573;
                float3 _13229 = powr(fast::max((powr(fast::max(_3890.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16641 * (1.0 - (in.m_3521 * _339._m16))) + _16640, float3(_1062._m18))) + (_16639 * _1062._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3573.x = _13229.x;
                out.m_3573.y = _13229.y;
                out.m_3573.z = _13229.z;
            }
            if ((_1062._m13 & 262144) == 262144)
            {
                float4 _3916 = out.m_3573;
                float3 _3918 = _3916.xyz + (_16432.xyz * _1062._m19);
                out.m_3573.x = _3918.x;
                out.m_3573.y = _3918.y;
                out.m_3573.z = _3918.z;
            }
            float4 _3926 = out.m_3573;
            float4 _16714;
            do
            {
                float _13362 = _339._m6.w * _339._m34;
                float3 _13436 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz)) * _339._m2[3].xyz;
                float3 _13437 = -_13436;
                float _13389 = _13437.z;
                float _13393 = fast::min(_13389, _3579._m0.z);
                float _13397 = fast::max(_13389, _3579._m0.z);
                float _13400 = _13397 - _13393;
                float _16691;
                if (_13400 > 1.0)
                {
                    _16691 = ((fast::min(_13397, _339._m35) - fast::min(_13393, _339._m35)) + (_339._m37 * (exp((-fast::max(fast::max(_13393, _339._m35) - _339._m35, 0.0)) / _339._m37) - exp((-fast::max(fast::max(_13397, _339._m35) - _339._m35, 0.0)) / _339._m37)))) / _13400;
                }
                else
                {
                    _16691 = exp((-fast::max((0.5 * (_13393 + _13397)) - _339._m35, 0.0)) / _339._m37);
                }
                float _13376 = _13362 * smoothstep(_339._m7.x, fast::max(_339._m7.y, _339._m7.x + 1.0), _3589 * mix(_16691, 1.0, _339._m36));
                float _16696;
                do
                {
                    if (_339._m6.w <= 0.0)
                    {
                        _16696 = 0.0;
                        break;
                    }
                    float _16692;
                    do
                    {
                        if (_339._m28.y <= 0.0)
                        {
                            _16692 = 0.0;
                            break;
                        }
                        _16692 = smoothstep(_339._m28.x, fast::max(_339._m28.y, _339._m28.x + 1.0), distance(_13437, _3579._m0));
                        break;
                    } while(false);
                    float _16695;
                    do
                    {
                        if (_339._m7.w <= 0.0)
                        {
                            _16695 = 0.0;
                            break;
                        }
                        float _16694;
                        _16694 = 0.0;
                        for (int _16693 = 0; _16693 < 16; )
                        {
                            float2 _13604 = mix(_13437.xy, _3579._m0.xy, float2((float(_16693) + 0.5) * 0.0625));
                            float2 _13615 = fast::min(_13604 - _339._m8.xy, _339._m8.zw - _13604);
                            _16694 += (1.0 - smoothstep(0.0, _339._m7.w, fast::min(_13615.x, _13615.y)));
                            _16693++;
                            continue;
                        }
                        _16695 = 1.0 - exp(-(((_16694 * 0.375) * distance(_13437.xy, _3579._m0.xy)) / _339._m7.w));
                        break;
                    } while(false);
                    _16696 = _339._m6.w * fast::max(_16692, _16695);
                    break;
                } while(false);
                float _16703;
                if ((_1062._m13 & 16777216) == 16777216)
                {
                    _16703 = 1.0 - smoothstep(_1062._m23, _1062._m24, _3589);
                }
                else
                {
                    _16703 = 1.0;
                }
                if ((_1062._m13 & 67108864) == 67108864)
                {
                    float3 _13271 = mix(_3926.xyz, _339._m6.xyz, float3(_13376));
                    float4 _16383;
                    _16383.x = _13271.x;
                    _16383.y = _13271.y;
                    _16383.z = _13271.z;
                    float3 _13655 = fast::normalize(_3579._m0 + _13436);
                    float4 _13689 = _932.sample(_932Smplr, float3(-_13655.x, _13655.yz));
                    float _13712 = fast::max(dot(_13655, _339._m31.xyz), 0.0);
                    float _13716 = 1.0 - abs(_13655.z);
                    float _16709;
                    do
                    {
                        if (_339._m7.z <= 0.0)
                        {
                            _16709 = 0.0;
                            break;
                        }
                        float3 _13771 = fast::normalize(_13655);
                        float _13773 = _13771.z;
                        float _16708;
                        if (_13773 > 0.0)
                        {
                            _16708 = fast::clamp((fast::max(_339._m35 - _13389, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_13389, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_13773 * _339._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16708 = 1.0;
                        }
                        _16709 = (_13362 * (1.0 - smoothstep(0.0, _339._m7.z, _13773))) * mix(_16708, 1.0, _339._m36);
                        break;
                    } while(false);
                    _16714 = float4(mix(_16383.xyz, mix((_13689.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_13712 * _13712) * _13712) * _13712) * _13716) * _13716) + (0.5 * powr(_13712, 64.0)))), _339._m6.xyz, float3(fast::max(_16709, _339._m6.w * _339._m30.w))), float3(_16696)), _3926.w * _16703);
                    break;
                }
                float4 _16715;
                if (_1062._m25 < 0.0)
                {
                    if (_16703 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13312 = mix(_3926.xyz, _339._m6.xyz, float3(_13376));
                    float4 _16405 = _3926;
                    _16405.x = _13312.x;
                    _16405.y = _13312.y;
                    _16405.z = _13312.z;
                    float3 _13856 = fast::normalize(_3579._m0 + _13436);
                    float4 _13890 = _932.sample(_932Smplr, float3(-_13856.x, _13856.yz));
                    float _13913 = fast::max(dot(_13856, _339._m31.xyz), 0.0);
                    float _13917 = 1.0 - abs(_13856.z);
                    float _16705;
                    do
                    {
                        if (_339._m7.z <= 0.0)
                        {
                            _16705 = 0.0;
                            break;
                        }
                        float3 _13972 = fast::normalize(_13856);
                        float _13974 = _13972.z;
                        float _16704;
                        if (_13974 > 0.0)
                        {
                            _16704 = fast::clamp((fast::max(_339._m35 - _13389, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_13389, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_13974 * _339._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16704 = 1.0;
                        }
                        _16705 = (_13362 * (1.0 - smoothstep(0.0, _339._m7.z, _13974))) * mix(_16704, 1.0, _339._m36);
                        break;
                    } while(false);
                    float3 _13325 = mix(_16405.xyz, mix((_13890.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_13913 * _13913) * _13913) * _13913) * _13917) * _13917) + (0.5 * powr(_13913, 64.0)))), _339._m6.xyz, float3(fast::max(_16705, _339._m6.w * _339._m30.w))), float3(_16696));
                    float4 _16418 = _16405;
                    _16418.x = _13325.x;
                    _16418.y = _13325.y;
                    _16418.z = _13325.z;
                    _16715 = _16418;
                }
                else
                {
                    _16715 = mix(float4(_1062._m25, _1062._m25, _1062._m25, _1062._m26), _3926, float4(((1.0 - _13376) * (1.0 - _16696)) * _16703));
                }
                _16714 = _16715;
                break;
            } while(false);
            out.m_3573 = _16714;
        }
        if (_339._m26 == 1)
        {
            float3 _17436;
            do
            {
                int3 _14101 = clamp(int3(floor(((_3579._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                int _14128 = (((((_14101.z * int(_339._m5._m3.y)) + _14101.y) * int(_339._m5._m3.x)) + _14101.x) * 2) + 1;
                if (_1391._m0[_14128] < 3)
                {
                    _17436 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1391._m0[_14128] < 6)
                    {
                        _17436 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_14128] < 9)
                        {
                            _17436 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17436 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3573.x = _17436.x;
            out.m_3573.y = _17436.y;
            out.m_3573.z = _17436.z;
        }
        break;
    } while(false);
    return out;
}


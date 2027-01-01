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

struct _1384
{
    int _m0[1];
};

struct _1401
{
    int _m0[1];
};

struct _2947
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2949
{
    int _m0;
    _2947 _m1[1];
};

struct _2979
{
    int _m0;
    _2947 _m1[1];
};

struct _2986
{
    uint4 _m0[4];
    float _m1;
};

constant float _16420 = {};
constant float3 _16429 = {};
constant float4 _16454 = {};
constant float4 _18323 = {};

constant spvUnsafeArray<float2, 16> _2466 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3568 [[color(0)]];
    float m_3527 [[color(1)]];
};

struct main0_in
{
    float3 m_3574_m0 [[user(locn0)]];
    float3 m_3574_m1 [[user(locn1)]];
    float3 m_3574_m2 [[user(locn2)]];
    float3 m_3574_m3 [[user(locn3)]];
    float3 m_3574_m4 [[user(locn4)]];
    float3 m_3574_m5 [[user(locn5)]];
    float2 m_3574_m6 [[user(locn6)]];
    float3 m_3574_m7 [[user(locn7)]];
    float4 m_3574_m8 [[user(locn8)]];
    float3 m_3574_m9 [[user(locn9)]];
    float3 m_3574_m10 [[user(locn10)]];
    float m_3574_m11 [[user(locn11)]];
    float m_3532 [[user(locn12), flat]];
    float m_3516 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _337& _339 [[buffer(0)]], constant _2986& _2988 [[buffer(1)]], constant _1060& _1062 [[buffer(2)]], const device _2949& _2951 [[buffer(3)]], const device _2979& _2981 [[buffer(4)]], const device _1384& _1386 [[buffer(5)]], const device _1401& _1403 [[buffer(6)]], texture2d_array<float> _1037 [[texture(0)]], depth2d<float> _2199 [[texture(1)]], depth2d<float> _2210 [[texture(2)]], depth2d<float> _2221 [[texture(3)]], depth2d<float> _2232 [[texture(4)]], depth2d<float> _2243 [[texture(5)]], depth2d<float> _2250 [[texture(6)]], texture3d<float> _1460 [[texture(7)]], texture3d<float> _1475 [[texture(8)]], texturecube<float> _932 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], depth2d_array<float> _1769 [[texture(12)]], texture2d<float> _1654 [[texture(13)]], sampler _1037Smplr [[sampler(0)]], sampler _2199Smplr [[sampler(1)]], sampler _2210Smplr [[sampler(2)]], sampler _2221Smplr [[sampler(3)]], sampler _2232Smplr [[sampler(4)]], sampler _2243Smplr [[sampler(5)]], sampler _2250Smplr [[sampler(6)]], sampler _1460Smplr [[sampler(7)]], sampler _1475Smplr [[sampler(8)]], sampler _932Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _1769Smplr [[sampler(12)]], sampler _1654Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _263 _3574 = {};
    _3574._m0 = in.m_3574_m0;
    _3574._m1 = in.m_3574_m1;
    _3574._m2 = in.m_3574_m2;
    _3574._m3 = in.m_3574_m3;
    _3574._m4 = in.m_3574_m4;
    _3574._m5 = in.m_3574_m5;
    _3574._m6 = in.m_3574_m6;
    _3574._m7 = in.m_3574_m7;
    _3574._m8 = in.m_3574_m8;
    _3574._m9 = in.m_3574_m9;
    _3574._m10 = in.m_3574_m10;
    _3574._m11 = in.m_3574_m11;
    do
    {
        out.m_3527 = gl_FragCoord.z;
        bool _3534 = in.m_3532 > 0.0;
        bool _3543;
        if (_3534)
        {
            _3543 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3532;
        }
        else
        {
            _3543 = _3534;
        }
        if (_3543)
        {
            discard_fragment();
        }
        bool _3548 = in.m_3532 < 0.0;
        bool _3558;
        if (_3548)
        {
            _3558 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3532);
        }
        else
        {
            _3558 = _3548;
        }
        if (_3558)
        {
            discard_fragment();
        }
        if (_339._m25 != 0)
        {
            out.m_3568 = float4(1.0);
            break;
        }
        float3 _3579 = fast::normalize(-_3574._m2);
        float _3584 = length(_3574._m2);
        bool _3594 = _1062._m13 == 0;
        if (_3594)
        {
            float3 _4035 = float3(_3574._m6, 0.0);
            float4 _4036 = _1037.sample(_1037Smplr, _4035.xy, uint(rint(_4035.z)));
            float4 _17189;
            do
            {
                if (int3(_1037.get_width(), _1037.get_height(), _1037.get_array_size()).z < 4)
                {
                    _17189 = float4(0.0);
                    break;
                }
                float3 _4053 = float3(_3574._m6, 3.0);
                _17189 = _1037.sample(_1037Smplr, _4053.xy, uint(rint(_4053.z)));
                break;
            } while(false);
            float3 _3614 = _4036.xyz * (1.0 - _17189.w);
            _4036.x = _3614.x;
            _4036.y = _3614.y;
            _4036.z = _3614.z;
            float3 _3634 = _4036.xyz + ((_1062._m32[0] * _17189.x).xyz * _17189.w);
            float4 _15797 = _4036;
            _15797.x = _3634.x;
            _15797.y = _3634.y;
            _15797.z = _3634.z;
            float3 _3653 = _15797.xyz + ((_1062._m32[1] * _17189.y).xyz * _17189.w);
            float4 _15805 = _15797;
            _15805.x = _3653.x;
            _15805.y = _3653.y;
            _15805.z = _3653.z;
            float3 _3672 = _15805.xyz + ((_1062._m32[2] * _17189.z).xyz * _17189.w);
            float4 _15813 = _15805;
            _15813.x = _3672.x;
            _15813.y = _3672.y;
            _15813.z = _3672.z;
            float4 _17193;
            if (_339._m26 == 2)
            {
                float3 _17191;
                do
                {
                    int3 _4116 = clamp(int3(floor(((_3574._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                    int _4143 = (((((_4116.z * int(_339._m5._m3.y)) + _4116.y) * int(_339._m5._m3.x)) + _4116.x) * 2) + 1;
                    if (_1386._m0[_4143] < 3)
                    {
                        _17191 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1386._m0[_4143] < 6)
                        {
                            _17191 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1386._m0[_4143] < 9)
                            {
                                _17191 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17191 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4065 = _17191 * (0.5 + dot(_15813.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15822 = _15813;
                _15822.x = _4065.x;
                _15822.y = _4065.y;
                _15822.z = _4065.z;
                _17193 = _15822;
            }
            else
            {
                _17193 = _15813;
            }
            out.m_3568 = _17193 * _3574._m8;
            float _4180 = fast::clamp((_3584 - _339._m17) * 0.0078125, 0.0, 1.0);
            float3 _17311;
            float3 _17312;
            float3 _17317;
            float4 _17332;
            float3 _17336;
            if (_4180 < 1.0)
            {
                float4 _17239;
                float3 _17240;
                if ((_1062._m13 & 131072) == 131072)
                {
                    float _4257 = powr(1.0 + _1062._m10, 4.0);
                    _17240 = fast::normalize(_3574._m3);
                    _17239 = float4(_17193.xyz * powr(8.0 / (_4257 + 2.0), 0.4545454680919647216796875), _4257);
                }
                else
                {
                    float3 _4319 = float3(_3574._m6, 1.0);
                    float3 _4330 = float3(_1062._m9, _1062._m9, 1.0);
                    float3 _4357 = float3(_3574._m6, 2.0);
                    float4 _4358 = _1037.sample(_1037Smplr, _4357.xy, uint(rint(_4357.z)));
                    float2 _4367;
                    _4367.x = _1037.calculate_clamped_lod(_1037Smplr, _3574._m6);
                    _4367.y = _1037.calculate_unclamped_lod(_1037Smplr, _3574._m6);
                    float3 _4378 = (_1037.sample(_1037Smplr, _4319.xy, uint(rint(_4319.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _4390 = (_1037.sample(_1037Smplr, _4319.xy, uint(rint(_4319.z)), level(fast::max(1.0, _4367.x))).xyz * 2.0) - float3(1.0);
                    float _4428 = length(_4378);
                    float _4434 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _4367.x, 0.0, 1.0);
                    float _4451 = length(_4390);
                    float _4407 = powr(1.0 + (_1062._m10 * _4358.w), 4.0);
                    _17240 = fast::normalize(float3x3(_3574._m4, _3574._m5, _3574._m3) * (((_1037.sample(_1037Smplr, _4319.xy, uint(rint(_4319.z))).xyz * 2.0) - float3(1.0)) * _4330));
                    _17239 = float4(_4358.xyz, _4407 * fast::min(1.0 / (1.0 + (_4407 * ((1.0 / fast::clamp(length((_4378 * (fast::min(_4428 + _4434, fast::max(_4428, 1.0)) / _4428)) * _4330), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4407 * ((1.0 / fast::clamp(length((_4390 * (fast::min(_4451 + _4434, fast::max(_4451, 1.0)) / _4451)) * _4330), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4509 = powr(fast::max(_17239.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4306 = _4509.x;
                float4 _15829 = _17239;
                _15829.x = _4306;
                float _4308 = _4509.y;
                _15829.y = _4308;
                float _4310 = _4509.z;
                _15829.z = _4310;
                float _4517 = fract(sin(dot(_3574._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4192 = sin(_4517);
                float _4194 = cos(_4517);
                float3 _4632 = fast::normalize(_3574._m1);
                float _4653 = 0.5 * _4632.z;
                float4 _4691 = _1475.sample(_1475Smplr, _3574._m7);
                float4 _4698 = _1475.sample(_1475Smplr, _3574._m7);
                float _4663 = fast::max(0.25, _4691.y) * (1.0 - (_4698.x * _339._m16));
                float3 _17242;
                _17242 = float3(0.0);
                for (int _17241 = 0; _17241 < _339._m27; )
                {
                    float3 _4751 = (_339._m29[_17241]._m1.xyz * _339._m29[_17241]._m1.w) * _339._m13;
                    _17242 += (powr(fast::max(mix(float3(dot(_4751, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4751, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_339._m29[_17241]._m0.z, 0.0));
                    _17241++;
                    continue;
                }
                float3 _4686 = (powr(fast::max((powr(float3(2.0) + _932.sample(_932Smplr, _4632, level(6.0)).xyz, float3(2.0)) * float3(_339._m12)) * _4663, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4653)) + (((_17242 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4663), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4653));
                float3 _17254;
                float3 _17257;
                if (_339._m23 == 0)
                {
                    int3 _4792 = clamp(int3(floor(((_3574._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                    int _4813 = ((((_4792.z * int(_339._m5._m3.y)) + _4792.y) * int(_339._m5._m3.x)) + _4792.x) * 2;
                    int _4819 = _4813 + 1;
                    float3 _17255;
                    float3 _17258;
                    _17258 = float3(0.0);
                    _17255 = float3(0.0);
                    float3 _17864;
                    float3 _17865;
                    for (int _17243 = 0; _17243 < _1386._m0[_4819]; _17258 = _17865, _17255 = _17864, _17243++)
                    {
                        int _4562 = _1386._m0[_4813] + _17243;
                        do
                        {
                            float3 _4856 = _2951._m1[_1403._m0[_4562]]._m0.xyz - _3574._m0;
                            float _4865 = fast::clamp(1.0 - (length(_4856) / _2951._m1[_1403._m0[_4562]]._m0.w), 0.0, 1.0);
                            if (_4865 <= 0.0)
                            {
                                _17865 = _17258;
                                _17864 = _17255;
                                break;
                            }
                            float3 _4879 = fast::normalize(_339._m2 * float4(_4856, 0.0)).xyz;
                            float _4894 = dot(_4879, _17240);
                            float _17712;
                            if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                            {
                                _17712 = abs(_4894);
                            }
                            else
                            {
                                _17712 = fast::max(0.0, _4894);
                            }
                            if ((_4865 * _17712) <= 0.0)
                            {
                                _17865 = _17258;
                                _17864 = _17255;
                                break;
                            }
                            float3 _4966 = (_2951._m1[_1403._m0[_4562]]._m1.xyz * _2951._m1[_1403._m0[_4562]]._m1.w) * _339._m13;
                            float3 _4979 = powr(fast::max(mix(float3(dot(_4966, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4966, float3(_339._m14)) * _4865, float3(0.0)), float3(2.2000000476837158203125));
                            float _17770;
                            do
                            {
                                if (_2951._m1[_1403._m0[_4562]]._m2.x < 0.0)
                                {
                                    _17770 = 1.0;
                                    break;
                                }
                                float2 _5042 = float2(int2(_2199.get_width(), _2199.get_height()));
                                float2 _5049 = _2951._m1[_1403._m0[_4562]]._m2 / _5042;
                                float3 _5059 = _3574._m0 - _2951._m1[_1403._m0[_4562]]._m0.xyz;
                                float _5071 = ((_2951._m1[_1403._m0[_4562]]._m0.w * 3.0) * (length(_5059) / _2951._m1[_1403._m0[_4562]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5093 = (_3574._m0 + ((_3574._m1 * _5071) * (1.0 - fast::max(dot(_3574._m1, fast::normalize(-_5059)), 0.0)))) - _2951._m1[_1403._m0[_4562]]._m0.xyz;
                                float _5099 = length(_5093) / _2951._m1[_1403._m0[_4562]]._m0.w;
                                float3 _5230 = abs(_5093);
                                float _5232 = _5230.x;
                                float _5234 = _5230.y;
                                bool _5235 = _5232 >= _5234;
                                bool _5243;
                                if (_5235)
                                {
                                    _5243 = _5232 >= _5230.z;
                                }
                                else
                                {
                                    _5243 = _5235;
                                }
                                int _17715;
                                if (_5243)
                                {
                                    _17715 = (_5093.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5269 = _5234 >= _5232;
                                    bool _5277;
                                    if (_5269)
                                    {
                                        _5277 = _5234 >= _5230.z;
                                    }
                                    else
                                    {
                                        _5277 = _5269;
                                    }
                                    int _17717;
                                    if (_5277)
                                    {
                                        _17717 = (_5093.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17717 = (_5093.z > 0.0) ? 4 : 5;
                                    }
                                    _17715 = _17717;
                                }
                                float3 _17720;
                                float3 _17725;
                                if (_17715 == 0)
                                {
                                    _17725 = float3(0.0, -1.0, 0.0);
                                    _17720 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17721;
                                    float3 _17726;
                                    if (_17715 == 1)
                                    {
                                        _17726 = float3(0.0, -1.0, 0.0);
                                        _17721 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17722;
                                        float3 _17727;
                                        if (_17715 == 2)
                                        {
                                            _17727 = float3(0.0, 0.0, 1.0);
                                            _17722 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5341 = _17715 == 3;
                                            float3 _17723;
                                            if (_5341)
                                            {
                                                _17723 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17723 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17715 == 4));
                                            }
                                            _17727 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5341));
                                            _17722 = _17723;
                                        }
                                        _17726 = _17727;
                                        _17721 = _17722;
                                    }
                                    _17725 = _17726;
                                    _17720 = _17721;
                                }
                                float2 _5111 = float2(0.5) / _5042;
                                float2 _5114 = _5049 + _5111;
                                float2 _5120 = (_5049 + float2(0.03125)) - _5111;
                                float _5127 = _4865 * fast::clamp(1.0 - (_3584 * 0.00048828125), 0.0, 1.0);
                                int _17730;
                                if (_5127 > 0.300000011920928955078125)
                                {
                                    _17730 = 1;
                                }
                                else
                                {
                                    _17730 = (_5127 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5140 = max(1, (_339._m18 / _17730));
                                float _17732;
                                _17732 = 0.0;
                                float _5214;
                                for (int _17731 = 0; _17731 < _5140; _17732 = _5214, _17731++)
                                {
                                    float3 _5186 = _5093 + (((_17720 * ((_4194 * _2466[_17731].x) - (_4192 * _2466[_17731].y))) - (_17725 * ((_4192 * _2466[_17731].x) + (_4194 * _2466[_17731].y)))) * _5071);
                                    float3 _5358 = abs(_5186);
                                    float _5360 = _5358.x;
                                    float _5362 = _5358.y;
                                    bool _5363 = _5360 >= _5362;
                                    bool _5371;
                                    if (_5363)
                                    {
                                        _5371 = _5360 >= _5358.z;
                                    }
                                    else
                                    {
                                        _5371 = _5363;
                                    }
                                    float _17733;
                                    float _17738;
                                    float _17743;
                                    int _17748;
                                    if (_5371)
                                    {
                                        bool _5377 = _5186.x > 0.0;
                                        float _17734;
                                        if (_5377)
                                        {
                                            _17734 = -_5186.z;
                                        }
                                        else
                                        {
                                            _17734 = _5186.z;
                                        }
                                        _17748 = _5377 ? 0 : 1;
                                        _17743 = _5360;
                                        _17738 = -_5186.y;
                                        _17733 = _17734;
                                    }
                                    else
                                    {
                                        bool _5397 = _5362 >= _5360;
                                        bool _5405;
                                        if (_5397)
                                        {
                                            _5405 = _5362 >= _5358.z;
                                        }
                                        else
                                        {
                                            _5405 = _5397;
                                        }
                                        float _17735;
                                        float _17740;
                                        float _17745;
                                        int _17750;
                                        if (_5405)
                                        {
                                            bool _5411 = _5186.y > 0.0;
                                            float _17741;
                                            if (_5411)
                                            {
                                                _17741 = _5186.z;
                                            }
                                            else
                                            {
                                                _17741 = -_5186.z;
                                            }
                                            _17750 = _5411 ? 2 : 3;
                                            _17745 = _5362;
                                            _17740 = _17741;
                                            _17735 = _5186.x;
                                        }
                                        else
                                        {
                                            bool _5429 = _5186.z > 0.0;
                                            float _17737;
                                            if (_5429)
                                            {
                                                _17737 = _5186.x;
                                            }
                                            else
                                            {
                                                _17737 = -_5186.x;
                                            }
                                            _17750 = _5429 ? 4 : 5;
                                            _17745 = _5358.z;
                                            _17740 = -_5186.y;
                                            _17735 = _17737;
                                        }
                                        _17748 = _17750;
                                        _17743 = _17745;
                                        _17738 = _17740;
                                        _17733 = _17735;
                                    }
                                    float2 _5454 = (float2(_17733, _17738) / float2(2.0 * _17743)) + float2(0.5);
                                    _5454.y = 1.0 - _5454.y;
                                    float3 _5210 = float3(fast::clamp(_5049 + (_5454 * float2(0.03125)), _5114, _5120), _5099);
                                    float _17753;
                                    do
                                    {
                                        if (_17748 == 0)
                                        {
                                            _17753 = _2199.sample_compare(_2199Smplr, _5210.xy, _5099);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17748 == 1)
                                            {
                                                _17753 = _2210.sample_compare(_2210Smplr, _5210.xy, _5099);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17748 == 2)
                                                {
                                                    _17753 = _2221.sample_compare(_2221Smplr, _5210.xy, _5099);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17748 == 3)
                                                    {
                                                        _17753 = _2232.sample_compare(_2232Smplr, _5210.xy, _5099);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17748 == 4)
                                                        {
                                                            _17753 = _2243.sample_compare(_2243Smplr, _5210.xy, _5099);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17753 = _2250.sample_compare(_2250Smplr, _5210.xy, _5099);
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
                                    _5214 = _17732 + _17753;
                                }
                                _17770 = _17732 / float(_5140);
                                break;
                            } while(false);
                            if (_17770 <= 0.0)
                            {
                                _17865 = _17258;
                                _17864 = _17255;
                                break;
                            }
                            float _5529 = fast::max(0.0, _4894);
                            float3 _5534 = fast::normalize(_4879 + _3579);
                            float _5547 = fast::max(0.0, dot(_3579, _17240));
                            float _5549 = _17239.w + 2.0;
                            float _5550 = 2.0 / _5549;
                            float _5556 = 1.0 - _5550;
                            float _5609 = 1.0 - fast::clamp(fast::max(0.0, dot(_5534, _3579)), 0.0, 1.0);
                            float _5612 = _5609 * _5609;
                            _17865 = _17258 + ((_4979 * _17712) * _17770);
                            _17864 = _17255 + (((_4979 * _17770) * (_15829.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4306, fast::max(_4308, _4310)), 0.0, 1.0)) - _15829.xyz) * ((_5612 * _5612) * _5609)))) * ((((_5549 * 0.5) * powr(fast::max(0.0, dot(_5534, _17240)), _17239.w)) * (0.5 / fast::max((_5547 * sqrt(((_5529 * _5529) * _5556) + _5550)) + (_5529 * sqrt(((_5547 * _5547) * _5556) + _5550)), 9.9999997473787516355514526367188e-05))) * _5529));
                            break;
                        } while(false);
                    }
                    _17257 = _17258;
                    _17254 = _17255;
                }
                else
                {
                    _17257 = float3(0.0);
                    _17254 = float3(0.0);
                }
                float3 _17253;
                float3 _17256;
                _17256 = _17257;
                _17253 = _17254;
                spvUnsafeArray<uint4, 4> _4530;
                float3 _18057;
                float3 _18058;
                for (int _17244 = 0; _17244 < _2981._m0; _17256 = _18058, _17253 = _18057, _17244++)
                {
                    _4530[0] = _2988._m0[0u];
                    _4530[1] = _2988._m0[1u];
                    _4530[2] = _2988._m0[2u];
                    _4530[3] = _2988._m0[3u];
                    if ((_4530[_17244 >> 7][(_17244 >> 5) & 3] & (1u << uint(_17244 & 31))) != 0u)
                    {
                        float3 _17684;
                        float3 _17685;
                        do
                        {
                            float3 _5678 = _2981._m1[_17244]._m0.xyz - _3574._m0;
                            float _5687 = fast::clamp(1.0 - (length(_5678) / _2981._m1[_17244]._m0.w), 0.0, 1.0);
                            if (_5687 <= 0.0)
                            {
                                _17685 = _17256;
                                _17684 = _17253;
                                break;
                            }
                            float3 _5701 = fast::normalize(_339._m2 * float4(_5678, 0.0)).xyz;
                            float _5716 = dot(_5701, _17240);
                            float _17532;
                            if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                            {
                                _17532 = abs(_5716);
                            }
                            else
                            {
                                _17532 = fast::max(0.0, _5716);
                            }
                            if ((_5687 * _17532) <= 0.0)
                            {
                                _17685 = _17256;
                                _17684 = _17253;
                                break;
                            }
                            float3 _5788 = (_2981._m1[_17244]._m1.xyz * _2981._m1[_17244]._m1.w) * _339._m13;
                            float3 _5801 = powr(fast::max(mix(float3(dot(_5788, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5788, float3(_339._m14)) * _5687, float3(0.0)), float3(2.2000000476837158203125));
                            float _17590;
                            do
                            {
                                if (_2981._m1[_17244]._m2.x < 0.0)
                                {
                                    _17590 = 1.0;
                                    break;
                                }
                                float2 _5864 = float2(int2(_2199.get_width(), _2199.get_height()));
                                float2 _5871 = _2981._m1[_17244]._m2 / _5864;
                                float3 _5881 = _3574._m0 - _2981._m1[_17244]._m0.xyz;
                                float _5893 = ((_2981._m1[_17244]._m0.w * 3.0) * (length(_5881) / _2981._m1[_17244]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5915 = (_3574._m0 + ((_3574._m1 * _5893) * (1.0 - fast::max(dot(_3574._m1, fast::normalize(-_5881)), 0.0)))) - _2981._m1[_17244]._m0.xyz;
                                float _5921 = length(_5915) / _2981._m1[_17244]._m0.w;
                                float3 _6052 = abs(_5915);
                                float _6054 = _6052.x;
                                float _6056 = _6052.y;
                                bool _6057 = _6054 >= _6056;
                                bool _6065;
                                if (_6057)
                                {
                                    _6065 = _6054 >= _6052.z;
                                }
                                else
                                {
                                    _6065 = _6057;
                                }
                                int _17535;
                                if (_6065)
                                {
                                    _17535 = (_5915.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6091 = _6056 >= _6054;
                                    bool _6099;
                                    if (_6091)
                                    {
                                        _6099 = _6056 >= _6052.z;
                                    }
                                    else
                                    {
                                        _6099 = _6091;
                                    }
                                    int _17537;
                                    if (_6099)
                                    {
                                        _17537 = (_5915.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17537 = (_5915.z > 0.0) ? 4 : 5;
                                    }
                                    _17535 = _17537;
                                }
                                float3 _17540;
                                float3 _17545;
                                if (_17535 == 0)
                                {
                                    _17545 = float3(0.0, -1.0, 0.0);
                                    _17540 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17541;
                                    float3 _17546;
                                    if (_17535 == 1)
                                    {
                                        _17546 = float3(0.0, -1.0, 0.0);
                                        _17541 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17542;
                                        float3 _17547;
                                        if (_17535 == 2)
                                        {
                                            _17547 = float3(0.0, 0.0, 1.0);
                                            _17542 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6163 = _17535 == 3;
                                            float3 _17543;
                                            if (_6163)
                                            {
                                                _17543 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17543 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17535 == 4));
                                            }
                                            _17547 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6163));
                                            _17542 = _17543;
                                        }
                                        _17546 = _17547;
                                        _17541 = _17542;
                                    }
                                    _17545 = _17546;
                                    _17540 = _17541;
                                }
                                float2 _5933 = float2(0.5) / _5864;
                                float2 _5936 = _5871 + _5933;
                                float2 _5942 = (_5871 + float2(0.03125)) - _5933;
                                float _5949 = _5687 * fast::clamp(1.0 - (_3584 * 0.00048828125), 0.0, 1.0);
                                int _17550;
                                if (_5949 > 0.300000011920928955078125)
                                {
                                    _17550 = 1;
                                }
                                else
                                {
                                    _17550 = (_5949 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5962 = max(1, (_339._m18 / _17550));
                                float _17552;
                                _17552 = 0.0;
                                float _6036;
                                for (int _17551 = 0; _17551 < _5962; _17552 = _6036, _17551++)
                                {
                                    float3 _6008 = _5915 + (((_17540 * ((_4194 * _2466[_17551].x) - (_4192 * _2466[_17551].y))) - (_17545 * ((_4192 * _2466[_17551].x) + (_4194 * _2466[_17551].y)))) * _5893);
                                    float3 _6180 = abs(_6008);
                                    float _6182 = _6180.x;
                                    float _6184 = _6180.y;
                                    bool _6185 = _6182 >= _6184;
                                    bool _6193;
                                    if (_6185)
                                    {
                                        _6193 = _6182 >= _6180.z;
                                    }
                                    else
                                    {
                                        _6193 = _6185;
                                    }
                                    float _17553;
                                    float _17558;
                                    float _17563;
                                    int _17568;
                                    if (_6193)
                                    {
                                        bool _6199 = _6008.x > 0.0;
                                        float _17554;
                                        if (_6199)
                                        {
                                            _17554 = -_6008.z;
                                        }
                                        else
                                        {
                                            _17554 = _6008.z;
                                        }
                                        _17568 = _6199 ? 0 : 1;
                                        _17563 = _6182;
                                        _17558 = -_6008.y;
                                        _17553 = _17554;
                                    }
                                    else
                                    {
                                        bool _6219 = _6184 >= _6182;
                                        bool _6227;
                                        if (_6219)
                                        {
                                            _6227 = _6184 >= _6180.z;
                                        }
                                        else
                                        {
                                            _6227 = _6219;
                                        }
                                        float _17555;
                                        float _17560;
                                        float _17565;
                                        int _17570;
                                        if (_6227)
                                        {
                                            bool _6233 = _6008.y > 0.0;
                                            float _17561;
                                            if (_6233)
                                            {
                                                _17561 = _6008.z;
                                            }
                                            else
                                            {
                                                _17561 = -_6008.z;
                                            }
                                            _17570 = _6233 ? 2 : 3;
                                            _17565 = _6184;
                                            _17560 = _17561;
                                            _17555 = _6008.x;
                                        }
                                        else
                                        {
                                            bool _6251 = _6008.z > 0.0;
                                            float _17557;
                                            if (_6251)
                                            {
                                                _17557 = _6008.x;
                                            }
                                            else
                                            {
                                                _17557 = -_6008.x;
                                            }
                                            _17570 = _6251 ? 4 : 5;
                                            _17565 = _6180.z;
                                            _17560 = -_6008.y;
                                            _17555 = _17557;
                                        }
                                        _17568 = _17570;
                                        _17563 = _17565;
                                        _17558 = _17560;
                                        _17553 = _17555;
                                    }
                                    float2 _6276 = (float2(_17553, _17558) / float2(2.0 * _17563)) + float2(0.5);
                                    _6276.y = 1.0 - _6276.y;
                                    float3 _6032 = float3(fast::clamp(_5871 + (_6276 * float2(0.03125)), _5936, _5942), _5921);
                                    float _17573;
                                    do
                                    {
                                        if (_17568 == 0)
                                        {
                                            _17573 = _2199.sample_compare(_2199Smplr, _6032.xy, _5921);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17568 == 1)
                                            {
                                                _17573 = _2210.sample_compare(_2210Smplr, _6032.xy, _5921);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17568 == 2)
                                                {
                                                    _17573 = _2221.sample_compare(_2221Smplr, _6032.xy, _5921);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17568 == 3)
                                                    {
                                                        _17573 = _2232.sample_compare(_2232Smplr, _6032.xy, _5921);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17568 == 4)
                                                        {
                                                            _17573 = _2243.sample_compare(_2243Smplr, _6032.xy, _5921);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17573 = _2250.sample_compare(_2250Smplr, _6032.xy, _5921);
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
                                    _6036 = _17552 + _17573;
                                }
                                _17590 = _17552 / float(_5962);
                                break;
                            } while(false);
                            if (_17590 <= 0.0)
                            {
                                _17685 = _17256;
                                _17684 = _17253;
                                break;
                            }
                            float _6351 = fast::max(0.0, _5716);
                            float3 _6356 = fast::normalize(_5701 + _3579);
                            float _6369 = fast::max(0.0, dot(_3579, _17240));
                            float _6371 = _17239.w + 2.0;
                            float _6372 = 2.0 / _6371;
                            float _6378 = 1.0 - _6372;
                            float _6431 = 1.0 - fast::clamp(fast::max(0.0, dot(_6356, _3579)), 0.0, 1.0);
                            float _6434 = _6431 * _6431;
                            _17685 = _17256 + ((_5801 * _17532) * _17590);
                            _17684 = _17253 + (((_5801 * _17590) * (_15829.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4306, fast::max(_4308, _4310)), 0.0, 1.0)) - _15829.xyz) * ((_6434 * _6434) * _6431)))) * ((((_6371 * 0.5) * powr(fast::max(0.0, dot(_6356, _17240)), _17239.w)) * (0.5 / fast::max((_6369 * sqrt(((_6351 * _6351) * _6378) + _6372)) + (_6351 * sqrt(((_6369 * _6369) * _6378) + _6372)), 9.9999997473787516355514526367188e-05))) * _6351));
                            break;
                        } while(false);
                        _18058 = _17685;
                        _18057 = _17684;
                    }
                    else
                    {
                        _18058 = _17256;
                        _18057 = _17253;
                    }
                }
                float3 _17307;
                do
                {
                    float4 _6550 = _1460.sample(_1460Smplr, _3574._m7);
                    float3 _6558 = ((_6550.xyz * 2.0) - float3(1.0)) * _339._m15;
                    float _6476 = length(_6558);
                    if (_6476 == 0.0)
                    {
                        _17307 = _17256;
                        break;
                    }
                    float _6502 = _6476 * ((dot(_3574._m3, fast::normalize(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz) * _6558)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6502 == 0.0)
                    {
                        _17307 = _17256;
                        break;
                    }
                    float3 _6518 = (_3574._m0 * 0.0500000007450580596923828125) + float3(float(_339._m11) * 0.0005000000237487256526947021484375);
                    float3 _6573 = floor(_6518);
                    float3 _6576 = _6518 - _6573;
                    float3 _6584 = (_6576 * _6576) * (float3(3.0) - (_6576 * 2.0));
                    float3 _6658 = fract(_6573 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6667 = _6658 + float3(dot(_6658, _6658.yxz + float3(19.1900005340576171875)));
                    float _6669 = _6667.x;
                    float _6671 = _6667.y;
                    float _6674 = _6667.z;
                    float3 _6701 = fract((_6573 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6710 = _6701 + float3(dot(_6701, _6701.yxz + float3(19.1900005340576171875)));
                    float _6712 = _6710.x;
                    float _6714 = _6710.y;
                    float _6717 = _6710.z;
                    float _6598 = _6584.x;
                    float3 _6744 = fract((_6573 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6753 = _6744 + float3(dot(_6744, _6744.yxz + float3(19.1900005340576171875)));
                    float _6755 = _6753.x;
                    float _6757 = _6753.y;
                    float _6760 = _6753.z;
                    float3 _6787 = fract((_6573 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6796 = _6787 + float3(dot(_6787, _6787.yxz + float3(19.1900005340576171875)));
                    float _6798 = _6796.x;
                    float _6800 = _6796.y;
                    float _6803 = _6796.z;
                    float _6616 = _6584.z;
                    float3 _6830 = fract((_6573 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6839 = _6830 + float3(dot(_6830, _6830.yxz + float3(19.1900005340576171875)));
                    float _6841 = _6839.x;
                    float _6843 = _6839.y;
                    float _6846 = _6839.z;
                    float3 _6873 = fract((_6573 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6882 = _6873 + float3(dot(_6873, _6873.yxz + float3(19.1900005340576171875)));
                    float _6884 = _6882.x;
                    float _6886 = _6882.y;
                    float _6889 = _6882.z;
                    float3 _6916 = fract((_6573 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6925 = _6916 + float3(dot(_6916, _6916.yxz + float3(19.1900005340576171875)));
                    float _6927 = _6925.x;
                    float _6929 = _6925.y;
                    float _6932 = _6925.z;
                    float3 _6959 = fract((_6573 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6968 = _6959 + float3(dot(_6959, _6959.yxz + float3(19.1900005340576171875)));
                    float _6970 = _6968.x;
                    float _6972 = _6968.y;
                    float _6975 = _6968.z;
                    float _6653 = mix(mix(mix(dot(_6576, float3(-1.0) + (fract(float3((_6669 + _6671) * _6674, (_6669 + _6674) * _6671, (_6671 + _6674) * _6669)) * 2.0)), dot(_6576 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6712 + _6714) * _6717, (_6712 + _6717) * _6714, (_6714 + _6717) * _6712)) * 2.0)), _6598), mix(dot(_6576 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6755 + _6757) * _6760, (_6755 + _6760) * _6757, (_6757 + _6760) * _6755)) * 2.0)), dot(_6576 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6798 + _6800) * _6803, (_6798 + _6803) * _6800, (_6800 + _6803) * _6798)) * 2.0)), _6598), _6616), mix(mix(dot(_6576 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6841 + _6843) * _6846, (_6841 + _6846) * _6843, (_6843 + _6846) * _6841)) * 2.0)), dot(_6576 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6884 + _6886) * _6889, (_6884 + _6889) * _6886, (_6886 + _6889) * _6884)) * 2.0)), _6598), mix(dot(_6576 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6927 + _6929) * _6932, (_6927 + _6932) * _6929, (_6929 + _6932) * _6927)) * 2.0)), dot(_6576 - float3(1.0), float3(-1.0) + (fract(float3((_6970 + _6972) * _6975, (_6970 + _6975) * _6972, (_6972 + _6975) * _6970)) * 2.0)), _6598), _6616), _6584.y);
                    _17307 = _17256 + fast::max(float3(0.0), ((_4686 + _17256) * _6502) * fast::clamp(powr(1.019999980926513671875 - abs(_6653), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7020 = (_1062._m7 & 112) != int(0u);
                bool _7024 = (_1062._m7 & 8) != int(0u);
                bool _7027 = _1062._m13 != 0;
                float3 _17309;
                float3 _17310;
                _17310 = _17307;
                _17309 = _17253;
                float3 _18071;
                float3 _18072;
                float _18217;
                float _17448;
                for (int _17308 = 0; _17308 < _339._m27; _17448 = _18217, _17310 = _18072, _17309 = _18071, _17308++)
                {
                    float3 _7047 = fast::normalize(_339._m2 * float4(_339._m29[_17308]._m0.xyz, 0.0)).xyz;
                    float _7051 = dot(_7047, _17240);
                    float _17416;
                    if ((_7020 || _7024) || _7027)
                    {
                        _17416 = abs(_7051);
                    }
                    else
                    {
                        _17416 = fast::max(0.0, _7051);
                    }
                    if (_17416 <= 0.0)
                    {
                        _18217 = _17448;
                        _18072 = _17310;
                        _18071 = _17309;
                        continue;
                    }
                    float _17461;
                    if (_339._m29[_17308]._m5 > 0.0)
                    {
                        float _7166 = mix(1.0, _1654.sample(_1654Smplr, (((_3574._m0.xy + (_339._m41.xy * (_339._m41.z - _3574._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_17308]._m5 * fast::clamp(1.0 - ((_3574._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                        if (_7166 <= 0.0)
                        {
                            _18217 = _17448;
                            _18072 = _17310;
                            _18071 = _17309;
                            continue;
                        }
                        _17461 = _7166;
                    }
                    else
                    {
                        _17461 = 1.0;
                    }
                    float _17443;
                    do
                    {
                        if (_339._m29[_17308]._m3 == 0)
                        {
                            _17443 = 1.0;
                            break;
                        }
                        float2 _7218 = float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy);
                        bool _17435;
                        float _17444;
                        int _17419 = 0;
                        for (;;)
                        {
                            if (_17419 < _339._m29[_17308]._m3)
                            {
                                int _7301 = _17419 / 4;
                                int _7303 = spvSMod(_17419, 4);
                                float4 _7319 = _339._m29[_17308]._m7[_17419] * float4(_3574._m0 + (_4632 * _339._m29[_17308]._m2[_7301][_7303]), 1.0);
                                float _7322 = _7319.x * 0.5;
                                float _7323 = _7322 + 0.5;
                                float _7326 = _7319.y * 0.5;
                                float _7327 = 0.5 - _7326;
                                float _7329 = _7319.z;
                                float3 _7330 = float3(_7323, _7327, _7329);
                                float _7346 = _7218.x * 2.0;
                                float _7347 = fast::min(fast::min(_7323, _7327), fast::min(0.5 - _7322, _7326 + 0.5)) - _7346;
                                if ((isunordered(_7347, 0.0) || _7347 < 0.0))
                                {
                                    _17419++;
                                    continue;
                                }
                                float _7395 = float(_339._m29[_17308]._m4 + _17419);
                                int _17420;
                                float _17421;
                                _17421 = 0.0;
                                _17420 = -1;
                                float _17442;
                                for (; _17420 <= 1; _17421 = _17442, _17420++)
                                {
                                    _17442 = _17421;
                                    for (int _17440 = -1; _17440 <= 1; )
                                    {
                                        float4 _7422 = float4(_7330.xy + (float2(float(_17420), float(_17440)) * _7218), _7395, _7329);
                                        _17442 += _1769.sample_compare(_1769Smplr, _7422.xy, uint(rint(_7422.z)), _7329);
                                        _17440++;
                                        continue;
                                    }
                                }
                                float _7436 = _17421 * 0.111111111938953399658203125;
                                int _7367 = _17419 + 1;
                                bool _7373 = _339._m29[_17308]._m6 > 0.0;
                                float _17422;
                                if ((_7367 == _339._m29[_17308]._m3) && _7373)
                                {
                                    _17422 = mix(1.0, _7436, fast::clamp(_7347 / _339._m29[_17308]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17422 = _7436;
                                }
                                float _7243 = _7347 * 10.0;
                                bool _7245 = _7243 < 1.0;
                                bool _7252;
                                if (_7245)
                                {
                                    _7252 = _7367 < _339._m29[_17308]._m3;
                                }
                                else
                                {
                                    _7252 = _7245;
                                }
                                float _17432;
                                if (_7252)
                                {
                                    float4 _7461 = _339._m29[_17308]._m7[_7367] * float4(_3574._m0 + (_4632 * _339._m29[_17308]._m2[_7367 / 4][spvSMod(_7367, 4)]), 1.0);
                                    float _7464 = _7461.x * 0.5;
                                    float _7465 = _7464 + 0.5;
                                    float _7468 = _7461.y * 0.5;
                                    float _7469 = 0.5 - _7468;
                                    float _7471 = _7461.z;
                                    float3 _7472 = float3(_7465, _7469, _7471);
                                    float _7489 = fast::min(fast::min(_7465, _7469), fast::min(0.5 - _7464, _7468 + 0.5)) - _7346;
                                    float _17433;
                                    if (_7489 >= 0.0)
                                    {
                                        float _7537 = float(_339._m29[_17308]._m4 + _7367);
                                        int _17427;
                                        float _17428;
                                        _17428 = 0.0;
                                        _17427 = -1;
                                        float _17439;
                                        for (; _17427 <= 1; _17428 = _17439, _17427++)
                                        {
                                            _17439 = _17428;
                                            for (int _17437 = -1; _17437 <= 1; )
                                            {
                                                float4 _7564 = float4(_7472.xy + (float2(float(_17427), float(_17437)) * _7218), _7537, _7471);
                                                _17439 += _1769.sample_compare(_1769Smplr, _7564.xy, uint(rint(_7564.z)), _7471);
                                                _17437++;
                                                continue;
                                            }
                                        }
                                        float _7578 = _17428 * 0.111111111938953399658203125;
                                        float _17429;
                                        if (((_17419 + 2) == _339._m29[_17308]._m3) && _7373)
                                        {
                                            _17429 = mix(1.0, _7578, fast::clamp(_7489 / _339._m29[_17308]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17429 = _7578;
                                        }
                                        _17433 = mix(_17429, _17422, _7243);
                                    }
                                    else
                                    {
                                        float _17434;
                                        if (_7373)
                                        {
                                            _17434 = mix(1.0, _17422, _7243);
                                        }
                                        else
                                        {
                                            _17434 = _17422;
                                        }
                                        _17433 = _17434;
                                    }
                                    _17432 = _17433;
                                }
                                else
                                {
                                    _17432 = _17422;
                                }
                                _17444 = _17432;
                                _17435 = true;
                                break;
                            }
                            else
                            {
                                _17444 = _17448;
                                _17435 = false;
                                break;
                            }
                        }
                        if (_17435)
                        {
                            _17443 = _17444;
                            break;
                        }
                        _17443 = 1.0;
                        break;
                    } while(false);
                    float _7093 = _17461 * _17443;
                    if (_7093 <= 0.0)
                    {
                        _18217 = _17443;
                        _18072 = _17310;
                        _18071 = _17309;
                        continue;
                    }
                    float3 _7598 = (_339._m29[_17308]._m1.xyz * _339._m29[_17308]._m1.w) * _339._m13;
                    float3 _7611 = powr(fast::max(mix(float3(dot(_7598, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7598, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7630 = fast::max(0.0, _7051);
                    float3 _7635 = fast::normalize(_7047 + _3579);
                    float _7648 = fast::max(0.0, dot(_3579, _17240));
                    float _7650 = _17239.w + 2.0;
                    float _7651 = 2.0 / _7650;
                    float _7657 = 1.0 - _7651;
                    float _7710 = 1.0 - fast::clamp(fast::max(0.0, dot(_7635, _3579)), 0.0, 1.0);
                    float _7713 = _7710 * _7710;
                    _18217 = _17443;
                    _18072 = _17310 + ((_7611 * _17416) * _7093);
                    _18071 = _17309 + (((_7611 * _7093) * (_15829.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4306, fast::max(_4308, _4310)), 0.0, 1.0)) - _15829.xyz) * ((_7713 * _7713) * _7710)))) * ((((_7650 * 0.5) * powr(fast::max(0.0, dot(_7635, _17240)), _17239.w)) * (0.5 / fast::max((_7648 * sqrt(((_7630 * _7630) * _7657) + _7651)) + (_7630 * sqrt(((_7648 * _7648) * _7657) + _7651)), 9.9999997473787516355514526367188e-05))) * _7630));
                }
                _17336 = _17240;
                _17332 = _15829;
                _17317 = _17309;
                _17312 = _17310;
                _17311 = _4686;
            }
            else
            {
                _17336 = _16429;
                _17332 = _16454;
                _17317 = float3(0.0);
                _17312 = float3(0.0);
                _17311 = float3(0.0);
            }
            float3 _17326;
            float3 _17327;
            float3 _17328;
            if (_4180 > 0.0)
            {
                float3 _4218 = float3(_4180);
                bool _7761;
                if (_3594)
                {
                    _7761 = (_1062._m7 & 120) == 0;
                }
                else
                {
                    _7761 = _3594;
                }
                float3 _7764 = fast::normalize(_3574._m1);
                float3 _17314;
                _17314 = float3(0.0);
                float3 _18073;
                for (int _17313 = 0; _17313 < _339._m27; _17314 = _18073, _17313++)
                {
                    float _7777 = dot(_339._m29[_17313]._m0.xyz, _7764);
                    float _17394;
                    if (_7761)
                    {
                        _17394 = fast::max(0.0, _7777);
                    }
                    else
                    {
                        _17394 = abs(_7777);
                    }
                    if (_17394 <= 0.0)
                    {
                        _18073 = _17314;
                        continue;
                    }
                    float _17396;
                    if (_339._m29[_17313]._m5 > 0.0)
                    {
                        _17396 = mix(1.0, _1654.sample(_1654Smplr, (((_3574._m0.xy + (_339._m41.xy * (_339._m41.z - _3574._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_17313]._m5 * fast::clamp(1.0 - ((_3574._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17396 = 1.0;
                    }
                    float _17409;
                    if (_17396 > 0.0)
                    {
                        float _17399;
                        do
                        {
                            int _7893 = _339._m29[_17313]._m3 - 1;
                            if (_7893 < 0)
                            {
                                _17399 = 1.0;
                                break;
                            }
                            float4 _7974 = _339._m29[_17313]._m7[_7893] * float4(_3574._m0 + (_7764 * _339._m29[_17313]._m2[_7893 / 4][spvSMod(_7893, 4)]), 1.0);
                            float _7977 = _7974.x * 0.5;
                            float _7978 = _7977 + 0.5;
                            float _7981 = _7974.y * 0.5;
                            float _7982 = 0.5 - _7981;
                            float _7984 = _7974.z;
                            float _8002 = fast::min(fast::min(_7978, _7982), fast::min(0.5 - _7977, _7981 + 0.5)) - ((float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8002, 0.0) || _8002 < 0.0))
                            {
                                _17399 = 1.0;
                                break;
                            }
                            float4 _7929 = float4(_7978, _7982, float(_339._m29[_17313]._m4 + _7893), _7984);
                            float _7931 = _1769.sample_compare(_1769Smplr, _7929.xy, uint(rint(_7929.z)), _7984);
                            float _17398;
                            if (_339._m29[_17313]._m6 > 0.0)
                            {
                                _17398 = mix(1.0, _7931, fast::clamp(_8002 / _339._m29[_17313]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17398 = _7931;
                            }
                            _17399 = _17398;
                            break;
                        } while(false);
                        _17409 = _17396 * _17399;
                    }
                    else
                    {
                        _17409 = _17396;
                    }
                    float3 _8024 = (_339._m29[_17313]._m1.xyz * _339._m29[_17313]._m1.w) * _339._m13;
                    _18073 = _17314 + ((powr(fast::max(mix(float3(dot(_8024, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8024, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17394) * _17409);
                }
                _17328 = mix(_17311, _3574._m9, _4218);
                _17327 = mix(_17312, _3574._m10 + _17314, _4218);
                _17326 = _17317 * (1.0 - _4180);
            }
            else
            {
                _17328 = _17311;
                _17327 = _17312;
                _17326 = _17317;
            }
            float _4158 = 1.0 - (in.m_3516 * _339._m16);
            float4 _3715 = out.m_3568;
            float3 _8058 = powr(fast::max((powr(fast::max(_3715.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17328 * _4158) + _17327)) + _17326, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3568.x = _8058.x;
            out.m_3568.y = _8058.y;
            out.m_3568.z = _8058.z;
            if ((_1062._m7 & 65536) != int(0u))
            {
                float3 _17379;
                do
                {
                    float _8086 = 1.0 - _4180;
                    if (_8086 <= 0.0)
                    {
                        _17379 = out.m_3568.xyz;
                        break;
                    }
                    float3 _8097 = float3(_3574._m6, 2.0);
                    float4 _8098 = _1037.sample(_1037Smplr, _8097.xy, uint(rint(_8097.z)));
                    float3x3 _8110 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz));
                    float3 _8117 = _8110 * reflect(-_3579, _17336);
                    float _8183 = _8117.z;
                    float _8209 = fast::max(dot(_8117, _339._m31.xyz), 0.0);
                    float _8213 = 1.0 - abs(_8183);
                    float _17376;
                    do
                    {
                        if (_339._m7.z <= 0.0)
                        {
                            _17376 = 0.0;
                            break;
                        }
                        float3 _8268 = fast::normalize(_8117);
                        float _8270 = _8268.z;
                        float _17375;
                        if (_8270 > 0.0)
                        {
                            float3 _8334 = -(_8110 * _339._m2[3].xyz);
                            float _8274 = _8334.z;
                            _17375 = fast::clamp((fast::max(_339._m35 - _8274, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_8274, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_8270 * _339._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17375 = 1.0;
                        }
                        _17376 = ((_339._m6.w * _339._m34) * (1.0 - smoothstep(0.0, _339._m7.z, _8270))) * mix(_17375, 1.0, _339._m36);
                        break;
                    } while(false);
                    float3 _17378;
                    _17378 = float3(0.0);
                    for (int _17377 = 0; _17377 < _339._m27; )
                    {
                        float3 _8398 = (_339._m29[_17377]._m1.xyz * _339._m29[_17377]._m1.w) * _339._m13;
                        _17378 += (powr(fast::max(mix(float3(dot(_8398, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8398, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_339._m29[_17377]._m0.z, 0.0));
                        _17377++;
                        continue;
                    }
                    float3 _8134 = mix(_17378 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_932.sample(_932Smplr, float3(-_8117.x, _8117.y, _8183), level(fast::clamp(7.0 - log2(_17332.w + 1.0), 0.0, 6.0))).xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_8209 * _8209) * _8209) * _8209) * _8213) * _8213) + (0.5 * powr(_8209, 64.0)))), _339._m6.xyz, float3(fast::max(_17376, _339._m6.w * _339._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8183)));
                    float _8419 = 1.0 - fast::clamp(dot(_17336, _3579), 0.0, 1.0);
                    float _8422 = _8419 * _8419;
                    _17379 = powr(fast::max(powr(fast::max(out.m_3568.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_17332.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17332.x, fast::max(_17332.y, _17332.z)), 0.0, 1.0)) - _17332.xyz) * ((_8422 * _8422) * _8419))) * mix(float3(dot(_8134, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8134, float3(0.1500000059604644775390625))) * powr(_8098.w, 4.0)) * _4158) * _8086), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3568.x = _17379.x;
                out.m_3568.y = _17379.y;
                out.m_3568.z = _17379.z;
            }
            float4 _3749 = out.m_3568;
            float _8463 = _339._m6.w * _339._m34;
            float3 _8537 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz)) * _339._m2[3].xyz;
            float3 _8538 = -_8537;
            float _8490 = _8538.z;
            float _8494 = fast::min(_8490, _3574._m0.z);
            float _8498 = fast::max(_8490, _3574._m0.z);
            float _8501 = _8498 - _8494;
            float _17385;
            if (_8501 > 1.0)
            {
                _17385 = ((fast::min(_8498, _339._m35) - fast::min(_8494, _339._m35)) + (_339._m37 * (exp((-fast::max(fast::max(_8494, _339._m35) - _339._m35, 0.0)) / _339._m37) - exp((-fast::max(fast::max(_8498, _339._m35) - _339._m35, 0.0)) / _339._m37)))) / _8501;
            }
            else
            {
                _17385 = exp((-fast::max((0.5 * (_8494 + _8498)) - _339._m35, 0.0)) / _339._m37);
            }
            float3 _3762 = mix(_3749.xyz, _339._m6.xyz, float3(_8463 * smoothstep(_339._m7.x, fast::max(_339._m7.y, _339._m7.x + 1.0), _3584 * mix(_17385, 1.0, _339._m36))));
            out.m_3568.x = _3762.x;
            out.m_3568.y = _3762.y;
            out.m_3568.z = _3762.z;
            float _17390;
            do
            {
                if (_339._m6.w <= 0.0)
                {
                    _17390 = 0.0;
                    break;
                }
                float _17386;
                do
                {
                    if (_339._m28.y <= 0.0)
                    {
                        _17386 = 0.0;
                        break;
                    }
                    _17386 = smoothstep(_339._m28.x, fast::max(_339._m28.y, _339._m28.x + 1.0), distance(_8538, _3574._m0));
                    break;
                } while(false);
                float _17389;
                do
                {
                    if (_339._m7.w <= 0.0)
                    {
                        _17389 = 0.0;
                        break;
                    }
                    float _17388;
                    _17388 = 0.0;
                    for (int _17387 = 0; _17387 < 16; )
                    {
                        float2 _8705 = mix(_8538.xy, _3574._m0.xy, float2((float(_17387) + 0.5) * 0.0625));
                        float2 _8716 = fast::min(_8705 - _339._m8.xy, _339._m8.zw - _8705);
                        _17388 += (1.0 - smoothstep(0.0, _339._m7.w, fast::min(_8716.x, _8716.y)));
                        _17387++;
                        continue;
                    }
                    _17389 = 1.0 - exp(-(((_17388 * 0.375) * distance(_8538.xy, _3574._m0.xy)) / _339._m7.w));
                    break;
                } while(false);
                _17390 = _339._m6.w * fast::max(_17386, _17389);
                break;
            } while(false);
            if (_17390 > 0.0)
            {
                float4 _3778 = out.m_3568;
                float3 _8756 = fast::normalize(_3574._m0 + _8537);
                float4 _8790 = _932.sample(_932Smplr, float3(-_8756.x, _8756.yz));
                float _8813 = fast::max(dot(_8756, _339._m31.xyz), 0.0);
                float _8817 = 1.0 - abs(_8756.z);
                float _17392;
                do
                {
                    if (_339._m7.z <= 0.0)
                    {
                        _17392 = 0.0;
                        break;
                    }
                    float3 _8872 = fast::normalize(_8756);
                    float _8874 = _8872.z;
                    float _17391;
                    if (_8874 > 0.0)
                    {
                        _17391 = fast::clamp((fast::max(_339._m35 - _8490, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_8490, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_8874 * _339._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17391 = 1.0;
                    }
                    _17392 = (_8463 * (1.0 - smoothstep(0.0, _339._m7.z, _8874))) * mix(_17391, 1.0, _339._m36);
                    break;
                } while(false);
                float3 _3786 = mix(_3778.xyz, mix((_8790.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_8813 * _8813) * _8813) * _8813) * _8817) * _8817) + (0.5 * powr(_8813, 64.0)))), _339._m6.xyz, float3(fast::max(_17392, _339._m6.w * _339._m30.w))), float3(_17390));
                out.m_3568.x = _3786.x;
                out.m_3568.y = _3786.y;
                out.m_3568.z = _3786.z;
            }
        }
        else
        {
            float4 _16402;
            if ((_1062._m13 & 33554432) == 33554432)
            {
                float3 _9004 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz)) * _339._m2[3].xyz;
                float3 _9005 = -_9004;
                float3 _8960 = fast::normalize(_3574._m0 + _9004);
                float3 _8965 = faceforward(fast::normalize(_3574._m1), _8960, _3574._m1);
                float _8970 = fast::clamp(1.0 + dot(_8965, _8960), 0.0, 1.0);
                float3 _8973 = reflect(_8960, _8965);
                float4 _9021 = _932.sample(_932Smplr, float3(-_8973.x, _8973.yz));
                float _9044 = fast::max(dot(_8973, _339._m31.xyz), 0.0);
                float _9048 = 1.0 - abs(_8973.z);
                float _16401;
                do
                {
                    if (_339._m7.z <= 0.0)
                    {
                        _16401 = 0.0;
                        break;
                    }
                    float3 _9103 = fast::normalize(_8973);
                    float _9105 = _9103.z;
                    float _16400;
                    if (_9105 > 0.0)
                    {
                        float _9109 = _9005.z;
                        _16400 = fast::clamp((fast::max(_339._m35 - _9109, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_9109, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_9105 * _339._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16400 = 1.0;
                    }
                    _16401 = ((_339._m6.w * _339._m34) * (1.0 - smoothstep(0.0, _339._m7.z, _9105))) * mix(_16400, 1.0, _339._m36);
                    break;
                } while(false);
                float3 _9032 = mix((_9021.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_9044 * _9044) * _9044) * _9044) * _9048) * _9048) + (0.5 * powr(_9044, 64.0)))), _339._m6.xyz, float3(fast::max(_16401, _339._m6.w * _339._m30.w)));
                _16402 = float4(_9032, mix(0.07999999821186065673828125, 1.0, (((_8970 * _8970) * _8970) * _8970) * _8970)) * _3574._m8;
            }
            else
            {
                float4 _16399;
                do
                {
                    if ((_1062._m13 & 2048) == 2048)
                    {
                        _16399 = mix(_1178.sample(_1178Smplr, _3574._m6), _1182.sample(_1182Smplr, _3574._m6), float4(_1062._m20));
                        break;
                    }
                    _16399 = _1178.sample(_1178Smplr, _3574._m6);
                    break;
                } while(false);
                _16402 = _16399 * _3574._m8;
            }
            float4 _16405;
            if (_339._m26 == 2)
            {
                float3 _16403;
                do
                {
                    int3 _9267 = clamp(int3(floor(((_3574._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                    int _9294 = (((((_9267.z * int(_339._m5._m3.y)) + _9267.y) * int(_339._m5._m3.x)) + _9267.x) * 2) + 1;
                    if (_1386._m0[_9294] < 3)
                    {
                        _16403 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1386._m0[_9294] < 6)
                        {
                            _16403 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1386._m0[_9294] < 9)
                            {
                                _16403 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16403 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9216 = _16403 * (0.5 + dot(_16402.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16104 = _16402;
                _16104.x = _9216.x;
                _16104.y = _9216.y;
                _16104.z = _9216.z;
                _16405 = _16104;
            }
            else
            {
                _16405 = _16402;
            }
            out.m_3568 = _16405;
            if ((_1062._m13 & 65536) == 65536)
            {
                float _9331 = fast::clamp((_3584 - _339._m17) * 0.0078125, 0.0, 1.0);
                float3 _16597;
                float3 _16598;
                float3 _16603;
                if (_9331 < 1.0)
                {
                    float4 _16525;
                    float3 _16526;
                    if ((_1062._m13 & 131072) == 131072)
                    {
                        float _9408 = powr(1.0 + _1062._m10, 4.0);
                        _16526 = fast::normalize(_3574._m3);
                        _16525 = float4(_16405.xyz * powr(8.0 / (_9408 + 2.0), 0.4545454680919647216796875), _9408);
                    }
                    else
                    {
                        float3 _9470 = float3(_3574._m6, 1.0);
                        float3 _9481 = float3(_1062._m9, _1062._m9, 1.0);
                        float3 _9508 = float3(_3574._m6, 2.0);
                        float4 _9509 = _1037.sample(_1037Smplr, _9508.xy, uint(rint(_9508.z)));
                        float2 _9518;
                        _9518.x = _1037.calculate_clamped_lod(_1037Smplr, _3574._m6);
                        _9518.y = _1037.calculate_unclamped_lod(_1037Smplr, _3574._m6);
                        float3 _9529 = (_1037.sample(_1037Smplr, _9470.xy, uint(rint(_9470.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _9541 = (_1037.sample(_1037Smplr, _9470.xy, uint(rint(_9470.z)), level(fast::max(1.0, _9518.x))).xyz * 2.0) - float3(1.0);
                        float _9579 = length(_9529);
                        float _9585 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _9518.x, 0.0, 1.0);
                        float _9602 = length(_9541);
                        float _9558 = powr(1.0 + (_1062._m10 * _9509.w), 4.0);
                        _16526 = fast::normalize(float3x3(_3574._m4, _3574._m5, _3574._m3) * (((_1037.sample(_1037Smplr, _9470.xy, uint(rint(_9470.z))).xyz * 2.0) - float3(1.0)) * _9481));
                        _16525 = float4(_9509.xyz, _9558 * fast::min(1.0 / (1.0 + (_9558 * ((1.0 / fast::clamp(length((_9529 * (fast::min(_9579 + _9585, fast::max(_9579, 1.0)) / _9579)) * _9481), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9558 * ((1.0 / fast::clamp(length((_9541 * (fast::min(_9602 + _9585, fast::max(_9602, 1.0)) / _9602)) * _9481), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9660 = powr(fast::max(_16525.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9457 = _9660.x;
                    float4 _16111;
                    _16111.x = _9457;
                    float _9459 = _9660.y;
                    _16111.y = _9459;
                    float _9461 = _9660.z;
                    _16111.z = _9461;
                    float _9668 = fract(sin(dot(_3574._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9343 = sin(_9668);
                    float _9345 = cos(_9668);
                    float3 _9783 = fast::normalize(_3574._m1);
                    float _9804 = 0.5 * _9783.z;
                    float4 _9842 = _1475.sample(_1475Smplr, _3574._m7);
                    float4 _9849 = _1475.sample(_1475Smplr, _3574._m7);
                    float _9814 = fast::max(0.25, _9842.y) * (1.0 - (_9849.x * _339._m16));
                    float3 _16528;
                    _16528 = float3(0.0);
                    for (int _16527 = 0; _16527 < _339._m27; )
                    {
                        float3 _9902 = (_339._m29[_16527]._m1.xyz * _339._m29[_16527]._m1.w) * _339._m13;
                        _16528 += (powr(fast::max(mix(float3(dot(_9902, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9902, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_339._m29[_16527]._m0.z, 0.0));
                        _16527++;
                        continue;
                    }
                    float3 _9837 = (powr(fast::max((powr(float3(2.0) + _932.sample(_932Smplr, _9783, level(6.0)).xyz, float3(2.0)) * float3(_339._m12)) * _9814, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9804)) + (((_16528 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9814), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9804));
                    float3 _16540;
                    float3 _16543;
                    if (_339._m23 == 0)
                    {
                        int3 _9943 = clamp(int3(floor(((_3574._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                        int _9964 = ((((_9943.z * int(_339._m5._m3.y)) + _9943.y) * int(_339._m5._m3.x)) + _9943.x) * 2;
                        int _9970 = _9964 + 1;
                        float3 _16541;
                        float3 _16544;
                        _16544 = float3(0.0);
                        _16541 = float3(0.0);
                        float3 _17162;
                        float3 _17163;
                        for (int _16529 = 0; _16529 < _1386._m0[_9970]; _16544 = _17163, _16541 = _17162, _16529++)
                        {
                            int _9713 = _1386._m0[_9964] + _16529;
                            do
                            {
                                float3 _10007 = _2951._m1[_1403._m0[_9713]]._m0.xyz - _3574._m0;
                                float _10016 = fast::clamp(1.0 - (length(_10007) / _2951._m1[_1403._m0[_9713]]._m0.w), 0.0, 1.0);
                                if (_10016 <= 0.0)
                                {
                                    _17163 = _16544;
                                    _17162 = _16541;
                                    break;
                                }
                                float3 _10030 = fast::normalize(_339._m2 * float4(_10007, 0.0)).xyz;
                                float _10045 = dot(_10030, _16526);
                                float _17010;
                                if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                                {
                                    _17010 = abs(_10045);
                                }
                                else
                                {
                                    _17010 = fast::max(0.0, _10045);
                                }
                                if ((_10016 * _17010) <= 0.0)
                                {
                                    _17163 = _16544;
                                    _17162 = _16541;
                                    break;
                                }
                                float3 _10117 = (_2951._m1[_1403._m0[_9713]]._m1.xyz * _2951._m1[_1403._m0[_9713]]._m1.w) * _339._m13;
                                float3 _10130 = powr(fast::max(mix(float3(dot(_10117, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10117, float3(_339._m14)) * _10016, float3(0.0)), float3(2.2000000476837158203125));
                                float _17068;
                                do
                                {
                                    if (_2951._m1[_1403._m0[_9713]]._m2.x < 0.0)
                                    {
                                        _17068 = 1.0;
                                        break;
                                    }
                                    float2 _10193 = float2(int2(_2199.get_width(), _2199.get_height()));
                                    float2 _10200 = _2951._m1[_1403._m0[_9713]]._m2 / _10193;
                                    float3 _10210 = _3574._m0 - _2951._m1[_1403._m0[_9713]]._m0.xyz;
                                    float _10222 = ((_2951._m1[_1403._m0[_9713]]._m0.w * 3.0) * (length(_10210) / _2951._m1[_1403._m0[_9713]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10244 = (_3574._m0 + ((_3574._m1 * _10222) * (1.0 - fast::max(dot(_3574._m1, fast::normalize(-_10210)), 0.0)))) - _2951._m1[_1403._m0[_9713]]._m0.xyz;
                                    float _10250 = length(_10244) / _2951._m1[_1403._m0[_9713]]._m0.w;
                                    float3 _10381 = abs(_10244);
                                    float _10383 = _10381.x;
                                    float _10385 = _10381.y;
                                    bool _10386 = _10383 >= _10385;
                                    bool _10394;
                                    if (_10386)
                                    {
                                        _10394 = _10383 >= _10381.z;
                                    }
                                    else
                                    {
                                        _10394 = _10386;
                                    }
                                    int _17013;
                                    if (_10394)
                                    {
                                        _17013 = (_10244.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10420 = _10385 >= _10383;
                                        bool _10428;
                                        if (_10420)
                                        {
                                            _10428 = _10385 >= _10381.z;
                                        }
                                        else
                                        {
                                            _10428 = _10420;
                                        }
                                        int _17015;
                                        if (_10428)
                                        {
                                            _17015 = (_10244.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17015 = (_10244.z > 0.0) ? 4 : 5;
                                        }
                                        _17013 = _17015;
                                    }
                                    float3 _17018;
                                    float3 _17023;
                                    if (_17013 == 0)
                                    {
                                        _17023 = float3(0.0, -1.0, 0.0);
                                        _17018 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17019;
                                        float3 _17024;
                                        if (_17013 == 1)
                                        {
                                            _17024 = float3(0.0, -1.0, 0.0);
                                            _17019 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17020;
                                            float3 _17025;
                                            if (_17013 == 2)
                                            {
                                                _17025 = float3(0.0, 0.0, 1.0);
                                                _17020 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10492 = _17013 == 3;
                                                float3 _17021;
                                                if (_10492)
                                                {
                                                    _17021 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17021 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17013 == 4));
                                                }
                                                _17025 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10492));
                                                _17020 = _17021;
                                            }
                                            _17024 = _17025;
                                            _17019 = _17020;
                                        }
                                        _17023 = _17024;
                                        _17018 = _17019;
                                    }
                                    float2 _10262 = float2(0.5) / _10193;
                                    float2 _10265 = _10200 + _10262;
                                    float2 _10271 = (_10200 + float2(0.03125)) - _10262;
                                    float _10278 = _10016 * fast::clamp(1.0 - (_3584 * 0.00048828125), 0.0, 1.0);
                                    int _17028;
                                    if (_10278 > 0.300000011920928955078125)
                                    {
                                        _17028 = 1;
                                    }
                                    else
                                    {
                                        _17028 = (_10278 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10291 = max(1, (_339._m18 / _17028));
                                    float _17030;
                                    _17030 = 0.0;
                                    float _10365;
                                    for (int _17029 = 0; _17029 < _10291; _17030 = _10365, _17029++)
                                    {
                                        float3 _10337 = _10244 + (((_17018 * ((_9345 * _2466[_17029].x) - (_9343 * _2466[_17029].y))) - (_17023 * ((_9343 * _2466[_17029].x) + (_9345 * _2466[_17029].y)))) * _10222);
                                        float3 _10509 = abs(_10337);
                                        float _10511 = _10509.x;
                                        float _10513 = _10509.y;
                                        bool _10514 = _10511 >= _10513;
                                        bool _10522;
                                        if (_10514)
                                        {
                                            _10522 = _10511 >= _10509.z;
                                        }
                                        else
                                        {
                                            _10522 = _10514;
                                        }
                                        float _17031;
                                        float _17036;
                                        float _17041;
                                        int _17046;
                                        if (_10522)
                                        {
                                            bool _10528 = _10337.x > 0.0;
                                            float _17032;
                                            if (_10528)
                                            {
                                                _17032 = -_10337.z;
                                            }
                                            else
                                            {
                                                _17032 = _10337.z;
                                            }
                                            _17046 = _10528 ? 0 : 1;
                                            _17041 = _10511;
                                            _17036 = -_10337.y;
                                            _17031 = _17032;
                                        }
                                        else
                                        {
                                            bool _10548 = _10513 >= _10511;
                                            bool _10556;
                                            if (_10548)
                                            {
                                                _10556 = _10513 >= _10509.z;
                                            }
                                            else
                                            {
                                                _10556 = _10548;
                                            }
                                            float _17033;
                                            float _17038;
                                            float _17043;
                                            int _17048;
                                            if (_10556)
                                            {
                                                bool _10562 = _10337.y > 0.0;
                                                float _17039;
                                                if (_10562)
                                                {
                                                    _17039 = _10337.z;
                                                }
                                                else
                                                {
                                                    _17039 = -_10337.z;
                                                }
                                                _17048 = _10562 ? 2 : 3;
                                                _17043 = _10513;
                                                _17038 = _17039;
                                                _17033 = _10337.x;
                                            }
                                            else
                                            {
                                                bool _10580 = _10337.z > 0.0;
                                                float _17035;
                                                if (_10580)
                                                {
                                                    _17035 = _10337.x;
                                                }
                                                else
                                                {
                                                    _17035 = -_10337.x;
                                                }
                                                _17048 = _10580 ? 4 : 5;
                                                _17043 = _10509.z;
                                                _17038 = -_10337.y;
                                                _17033 = _17035;
                                            }
                                            _17046 = _17048;
                                            _17041 = _17043;
                                            _17036 = _17038;
                                            _17031 = _17033;
                                        }
                                        float2 _10605 = (float2(_17031, _17036) / float2(2.0 * _17041)) + float2(0.5);
                                        _10605.y = 1.0 - _10605.y;
                                        float3 _10361 = float3(fast::clamp(_10200 + (_10605 * float2(0.03125)), _10265, _10271), _10250);
                                        float _17051;
                                        do
                                        {
                                            if (_17046 == 0)
                                            {
                                                _17051 = _2199.sample_compare(_2199Smplr, _10361.xy, _10250);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17046 == 1)
                                                {
                                                    _17051 = _2210.sample_compare(_2210Smplr, _10361.xy, _10250);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17046 == 2)
                                                    {
                                                        _17051 = _2221.sample_compare(_2221Smplr, _10361.xy, _10250);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17046 == 3)
                                                        {
                                                            _17051 = _2232.sample_compare(_2232Smplr, _10361.xy, _10250);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17046 == 4)
                                                            {
                                                                _17051 = _2243.sample_compare(_2243Smplr, _10361.xy, _10250);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17051 = _2250.sample_compare(_2250Smplr, _10361.xy, _10250);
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
                                        _10365 = _17030 + _17051;
                                    }
                                    _17068 = _17030 / float(_10291);
                                    break;
                                } while(false);
                                if (_17068 <= 0.0)
                                {
                                    _17163 = _16544;
                                    _17162 = _16541;
                                    break;
                                }
                                float _10680 = fast::max(0.0, _10045);
                                float3 _10685 = fast::normalize(_10030 + _3579);
                                float _10698 = fast::max(0.0, dot(_3579, _16526));
                                float _10700 = _16525.w + 2.0;
                                float _10701 = 2.0 / _10700;
                                float _10707 = 1.0 - _10701;
                                float _10760 = 1.0 - fast::clamp(fast::max(0.0, dot(_10685, _3579)), 0.0, 1.0);
                                float _10763 = _10760 * _10760;
                                _17163 = _16544 + ((_10130 * _17010) * _17068);
                                _17162 = _16541 + (((_10130 * _17068) * (_16111.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9457, fast::max(_9459, _9461)), 0.0, 1.0)) - _16111.xyz) * ((_10763 * _10763) * _10760)))) * ((((_10700 * 0.5) * powr(fast::max(0.0, dot(_10685, _16526)), _16525.w)) * (0.5 / fast::max((_10698 * sqrt(((_10680 * _10680) * _10707) + _10701)) + (_10680 * sqrt(((_10698 * _10698) * _10707) + _10701)), 9.9999997473787516355514526367188e-05))) * _10680));
                                break;
                            } while(false);
                        }
                        _16543 = _16544;
                        _16540 = _16541;
                    }
                    else
                    {
                        _16543 = float3(0.0);
                        _16540 = float3(0.0);
                    }
                    float3 _16539;
                    float3 _16542;
                    _16542 = _16543;
                    _16539 = _16540;
                    spvUnsafeArray<uint4, 4> _9681;
                    float3 _17893;
                    float3 _17894;
                    for (int _16530 = 0; _16530 < _2981._m0; _16542 = _17894, _16539 = _17893, _16530++)
                    {
                        _9681[0] = _2988._m0[0u];
                        _9681[1] = _2988._m0[1u];
                        _9681[2] = _2988._m0[2u];
                        _9681[3] = _2988._m0[3u];
                        if ((_9681[_16530 >> 7][(_16530 >> 5) & 3] & (1u << uint(_16530 & 31))) != 0u)
                        {
                            float3 _16982;
                            float3 _16983;
                            do
                            {
                                float3 _10829 = _2981._m1[_16530]._m0.xyz - _3574._m0;
                                float _10838 = fast::clamp(1.0 - (length(_10829) / _2981._m1[_16530]._m0.w), 0.0, 1.0);
                                if (_10838 <= 0.0)
                                {
                                    _16983 = _16542;
                                    _16982 = _16539;
                                    break;
                                }
                                float3 _10852 = fast::normalize(_339._m2 * float4(_10829, 0.0)).xyz;
                                float _10867 = dot(_10852, _16526);
                                float _16830;
                                if ((((_1062._m7 & 112) != int(0u)) || ((_1062._m7 & 8) != int(0u))) || (_1062._m13 != 0))
                                {
                                    _16830 = abs(_10867);
                                }
                                else
                                {
                                    _16830 = fast::max(0.0, _10867);
                                }
                                if ((_10838 * _16830) <= 0.0)
                                {
                                    _16983 = _16542;
                                    _16982 = _16539;
                                    break;
                                }
                                float3 _10939 = (_2981._m1[_16530]._m1.xyz * _2981._m1[_16530]._m1.w) * _339._m13;
                                float3 _10952 = powr(fast::max(mix(float3(dot(_10939, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10939, float3(_339._m14)) * _10838, float3(0.0)), float3(2.2000000476837158203125));
                                float _16888;
                                do
                                {
                                    if (_2981._m1[_16530]._m2.x < 0.0)
                                    {
                                        _16888 = 1.0;
                                        break;
                                    }
                                    float2 _11015 = float2(int2(_2199.get_width(), _2199.get_height()));
                                    float2 _11022 = _2981._m1[_16530]._m2 / _11015;
                                    float3 _11032 = _3574._m0 - _2981._m1[_16530]._m0.xyz;
                                    float _11044 = ((_2981._m1[_16530]._m0.w * 3.0) * (length(_11032) / _2981._m1[_16530]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11066 = (_3574._m0 + ((_3574._m1 * _11044) * (1.0 - fast::max(dot(_3574._m1, fast::normalize(-_11032)), 0.0)))) - _2981._m1[_16530]._m0.xyz;
                                    float _11072 = length(_11066) / _2981._m1[_16530]._m0.w;
                                    float3 _11203 = abs(_11066);
                                    float _11205 = _11203.x;
                                    float _11207 = _11203.y;
                                    bool _11208 = _11205 >= _11207;
                                    bool _11216;
                                    if (_11208)
                                    {
                                        _11216 = _11205 >= _11203.z;
                                    }
                                    else
                                    {
                                        _11216 = _11208;
                                    }
                                    int _16833;
                                    if (_11216)
                                    {
                                        _16833 = (_11066.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11242 = _11207 >= _11205;
                                        bool _11250;
                                        if (_11242)
                                        {
                                            _11250 = _11207 >= _11203.z;
                                        }
                                        else
                                        {
                                            _11250 = _11242;
                                        }
                                        int _16835;
                                        if (_11250)
                                        {
                                            _16835 = (_11066.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16835 = (_11066.z > 0.0) ? 4 : 5;
                                        }
                                        _16833 = _16835;
                                    }
                                    float3 _16838;
                                    float3 _16843;
                                    if (_16833 == 0)
                                    {
                                        _16843 = float3(0.0, -1.0, 0.0);
                                        _16838 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16839;
                                        float3 _16844;
                                        if (_16833 == 1)
                                        {
                                            _16844 = float3(0.0, -1.0, 0.0);
                                            _16839 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16840;
                                            float3 _16845;
                                            if (_16833 == 2)
                                            {
                                                _16845 = float3(0.0, 0.0, 1.0);
                                                _16840 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11314 = _16833 == 3;
                                                float3 _16841;
                                                if (_11314)
                                                {
                                                    _16841 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16841 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16833 == 4));
                                                }
                                                _16845 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11314));
                                                _16840 = _16841;
                                            }
                                            _16844 = _16845;
                                            _16839 = _16840;
                                        }
                                        _16843 = _16844;
                                        _16838 = _16839;
                                    }
                                    float2 _11084 = float2(0.5) / _11015;
                                    float2 _11087 = _11022 + _11084;
                                    float2 _11093 = (_11022 + float2(0.03125)) - _11084;
                                    float _11100 = _10838 * fast::clamp(1.0 - (_3584 * 0.00048828125), 0.0, 1.0);
                                    int _16848;
                                    if (_11100 > 0.300000011920928955078125)
                                    {
                                        _16848 = 1;
                                    }
                                    else
                                    {
                                        _16848 = (_11100 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11113 = max(1, (_339._m18 / _16848));
                                    float _16850;
                                    _16850 = 0.0;
                                    float _11187;
                                    for (int _16849 = 0; _16849 < _11113; _16850 = _11187, _16849++)
                                    {
                                        float3 _11159 = _11066 + (((_16838 * ((_9345 * _2466[_16849].x) - (_9343 * _2466[_16849].y))) - (_16843 * ((_9343 * _2466[_16849].x) + (_9345 * _2466[_16849].y)))) * _11044);
                                        float3 _11331 = abs(_11159);
                                        float _11333 = _11331.x;
                                        float _11335 = _11331.y;
                                        bool _11336 = _11333 >= _11335;
                                        bool _11344;
                                        if (_11336)
                                        {
                                            _11344 = _11333 >= _11331.z;
                                        }
                                        else
                                        {
                                            _11344 = _11336;
                                        }
                                        float _16851;
                                        float _16856;
                                        float _16861;
                                        int _16866;
                                        if (_11344)
                                        {
                                            bool _11350 = _11159.x > 0.0;
                                            float _16852;
                                            if (_11350)
                                            {
                                                _16852 = -_11159.z;
                                            }
                                            else
                                            {
                                                _16852 = _11159.z;
                                            }
                                            _16866 = _11350 ? 0 : 1;
                                            _16861 = _11333;
                                            _16856 = -_11159.y;
                                            _16851 = _16852;
                                        }
                                        else
                                        {
                                            bool _11370 = _11335 >= _11333;
                                            bool _11378;
                                            if (_11370)
                                            {
                                                _11378 = _11335 >= _11331.z;
                                            }
                                            else
                                            {
                                                _11378 = _11370;
                                            }
                                            float _16853;
                                            float _16858;
                                            float _16863;
                                            int _16868;
                                            if (_11378)
                                            {
                                                bool _11384 = _11159.y > 0.0;
                                                float _16859;
                                                if (_11384)
                                                {
                                                    _16859 = _11159.z;
                                                }
                                                else
                                                {
                                                    _16859 = -_11159.z;
                                                }
                                                _16868 = _11384 ? 2 : 3;
                                                _16863 = _11335;
                                                _16858 = _16859;
                                                _16853 = _11159.x;
                                            }
                                            else
                                            {
                                                bool _11402 = _11159.z > 0.0;
                                                float _16855;
                                                if (_11402)
                                                {
                                                    _16855 = _11159.x;
                                                }
                                                else
                                                {
                                                    _16855 = -_11159.x;
                                                }
                                                _16868 = _11402 ? 4 : 5;
                                                _16863 = _11331.z;
                                                _16858 = -_11159.y;
                                                _16853 = _16855;
                                            }
                                            _16866 = _16868;
                                            _16861 = _16863;
                                            _16856 = _16858;
                                            _16851 = _16853;
                                        }
                                        float2 _11427 = (float2(_16851, _16856) / float2(2.0 * _16861)) + float2(0.5);
                                        _11427.y = 1.0 - _11427.y;
                                        float3 _11183 = float3(fast::clamp(_11022 + (_11427 * float2(0.03125)), _11087, _11093), _11072);
                                        float _16871;
                                        do
                                        {
                                            if (_16866 == 0)
                                            {
                                                _16871 = _2199.sample_compare(_2199Smplr, _11183.xy, _11072);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16866 == 1)
                                                {
                                                    _16871 = _2210.sample_compare(_2210Smplr, _11183.xy, _11072);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16866 == 2)
                                                    {
                                                        _16871 = _2221.sample_compare(_2221Smplr, _11183.xy, _11072);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16866 == 3)
                                                        {
                                                            _16871 = _2232.sample_compare(_2232Smplr, _11183.xy, _11072);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16866 == 4)
                                                            {
                                                                _16871 = _2243.sample_compare(_2243Smplr, _11183.xy, _11072);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16871 = _2250.sample_compare(_2250Smplr, _11183.xy, _11072);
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
                                        _11187 = _16850 + _16871;
                                    }
                                    _16888 = _16850 / float(_11113);
                                    break;
                                } while(false);
                                if (_16888 <= 0.0)
                                {
                                    _16983 = _16542;
                                    _16982 = _16539;
                                    break;
                                }
                                float _11502 = fast::max(0.0, _10867);
                                float3 _11507 = fast::normalize(_10852 + _3579);
                                float _11520 = fast::max(0.0, dot(_3579, _16526));
                                float _11522 = _16525.w + 2.0;
                                float _11523 = 2.0 / _11522;
                                float _11529 = 1.0 - _11523;
                                float _11582 = 1.0 - fast::clamp(fast::max(0.0, dot(_11507, _3579)), 0.0, 1.0);
                                float _11585 = _11582 * _11582;
                                _16983 = _16542 + ((_10952 * _16830) * _16888);
                                _16982 = _16539 + (((_10952 * _16888) * (_16111.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9457, fast::max(_9459, _9461)), 0.0, 1.0)) - _16111.xyz) * ((_11585 * _11585) * _11582)))) * ((((_11522 * 0.5) * powr(fast::max(0.0, dot(_11507, _16526)), _16525.w)) * (0.5 / fast::max((_11520 * sqrt(((_11502 * _11502) * _11529) + _11523)) + (_11502 * sqrt(((_11520 * _11520) * _11529) + _11523)), 9.9999997473787516355514526367188e-05))) * _11502));
                                break;
                            } while(false);
                            _17894 = _16983;
                            _17893 = _16982;
                        }
                        else
                        {
                            _17894 = _16542;
                            _17893 = _16539;
                        }
                    }
                    float3 _16593;
                    do
                    {
                        float4 _11701 = _1460.sample(_1460Smplr, _3574._m7);
                        float3 _11709 = ((_11701.xyz * 2.0) - float3(1.0)) * _339._m15;
                        float _11627 = length(_11709);
                        if (_11627 == 0.0)
                        {
                            _16593 = _16542;
                            break;
                        }
                        float _11653 = _11627 * ((dot(_3574._m3, fast::normalize(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz) * _11709)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11653 == 0.0)
                        {
                            _16593 = _16542;
                            break;
                        }
                        float3 _11669 = (_3574._m0 * 0.0500000007450580596923828125) + float3(float(_339._m11) * 0.0005000000237487256526947021484375);
                        float3 _11724 = floor(_11669);
                        float3 _11727 = _11669 - _11724;
                        float3 _11735 = (_11727 * _11727) * (float3(3.0) - (_11727 * 2.0));
                        float3 _11809 = fract(_11724 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11818 = _11809 + float3(dot(_11809, _11809.yxz + float3(19.1900005340576171875)));
                        float _11820 = _11818.x;
                        float _11822 = _11818.y;
                        float _11825 = _11818.z;
                        float3 _11852 = fract((_11724 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11861 = _11852 + float3(dot(_11852, _11852.yxz + float3(19.1900005340576171875)));
                        float _11863 = _11861.x;
                        float _11865 = _11861.y;
                        float _11868 = _11861.z;
                        float _11749 = _11735.x;
                        float3 _11895 = fract((_11724 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11904 = _11895 + float3(dot(_11895, _11895.yxz + float3(19.1900005340576171875)));
                        float _11906 = _11904.x;
                        float _11908 = _11904.y;
                        float _11911 = _11904.z;
                        float3 _11938 = fract((_11724 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11947 = _11938 + float3(dot(_11938, _11938.yxz + float3(19.1900005340576171875)));
                        float _11949 = _11947.x;
                        float _11951 = _11947.y;
                        float _11954 = _11947.z;
                        float _11767 = _11735.z;
                        float3 _11981 = fract((_11724 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11990 = _11981 + float3(dot(_11981, _11981.yxz + float3(19.1900005340576171875)));
                        float _11992 = _11990.x;
                        float _11994 = _11990.y;
                        float _11997 = _11990.z;
                        float3 _12024 = fract((_11724 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12033 = _12024 + float3(dot(_12024, _12024.yxz + float3(19.1900005340576171875)));
                        float _12035 = _12033.x;
                        float _12037 = _12033.y;
                        float _12040 = _12033.z;
                        float3 _12067 = fract((_11724 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12076 = _12067 + float3(dot(_12067, _12067.yxz + float3(19.1900005340576171875)));
                        float _12078 = _12076.x;
                        float _12080 = _12076.y;
                        float _12083 = _12076.z;
                        float3 _12110 = fract((_11724 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12119 = _12110 + float3(dot(_12110, _12110.yxz + float3(19.1900005340576171875)));
                        float _12121 = _12119.x;
                        float _12123 = _12119.y;
                        float _12126 = _12119.z;
                        float _11804 = mix(mix(mix(dot(_11727, float3(-1.0) + (fract(float3((_11820 + _11822) * _11825, (_11820 + _11825) * _11822, (_11822 + _11825) * _11820)) * 2.0)), dot(_11727 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11863 + _11865) * _11868, (_11863 + _11868) * _11865, (_11865 + _11868) * _11863)) * 2.0)), _11749), mix(dot(_11727 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11906 + _11908) * _11911, (_11906 + _11911) * _11908, (_11908 + _11911) * _11906)) * 2.0)), dot(_11727 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11949 + _11951) * _11954, (_11949 + _11954) * _11951, (_11951 + _11954) * _11949)) * 2.0)), _11749), _11767), mix(mix(dot(_11727 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11992 + _11994) * _11997, (_11992 + _11997) * _11994, (_11994 + _11997) * _11992)) * 2.0)), dot(_11727 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12035 + _12037) * _12040, (_12035 + _12040) * _12037, (_12037 + _12040) * _12035)) * 2.0)), _11749), mix(dot(_11727 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12078 + _12080) * _12083, (_12078 + _12083) * _12080, (_12080 + _12083) * _12078)) * 2.0)), dot(_11727 - float3(1.0), float3(-1.0) + (fract(float3((_12121 + _12123) * _12126, (_12121 + _12126) * _12123, (_12123 + _12126) * _12121)) * 2.0)), _11749), _11767), _11735.y);
                        _16593 = _16542 + fast::max(float3(0.0), ((_9837 + _16542) * _11653) * fast::clamp(powr(1.019999980926513671875 - abs(_11804), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12171 = (_1062._m7 & 112) != int(0u);
                    bool _12175 = (_1062._m7 & 8) != int(0u);
                    bool _12178 = _1062._m13 != 0;
                    float3 _16595;
                    float3 _16596;
                    _16596 = _16593;
                    _16595 = _16539;
                    float3 _17907;
                    float3 _17908;
                    float _18053;
                    float _16743;
                    for (int _16594 = 0; _16594 < _339._m27; _16743 = _18053, _16596 = _17908, _16595 = _17907, _16594++)
                    {
                        float3 _12198 = fast::normalize(_339._m2 * float4(_339._m29[_16594]._m0.xyz, 0.0)).xyz;
                        float _12202 = dot(_12198, _16526);
                        float _16711;
                        if ((_12171 || _12175) || _12178)
                        {
                            _16711 = abs(_12202);
                        }
                        else
                        {
                            _16711 = fast::max(0.0, _12202);
                        }
                        if (_16711 <= 0.0)
                        {
                            _18053 = _16743;
                            _17908 = _16596;
                            _17907 = _16595;
                            continue;
                        }
                        float _16759;
                        if (_339._m29[_16594]._m5 > 0.0)
                        {
                            float _12317 = mix(1.0, _1654.sample(_1654Smplr, (((_3574._m0.xy + (_339._m41.xy * (_339._m41.z - _3574._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_16594]._m5 * fast::clamp(1.0 - ((_3574._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                            if (_12317 <= 0.0)
                            {
                                _18053 = _16743;
                                _17908 = _16596;
                                _17907 = _16595;
                                continue;
                            }
                            _16759 = _12317;
                        }
                        else
                        {
                            _16759 = 1.0;
                        }
                        float _16738;
                        do
                        {
                            if (_339._m29[_16594]._m3 == 0)
                            {
                                _16738 = 1.0;
                                break;
                            }
                            float2 _12369 = float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy);
                            bool _16730;
                            float _16739;
                            int _16714 = 0;
                            for (;;)
                            {
                                if (_16714 < _339._m29[_16594]._m3)
                                {
                                    int _12452 = _16714 / 4;
                                    int _12454 = spvSMod(_16714, 4);
                                    float4 _12470 = _339._m29[_16594]._m7[_16714] * float4(_3574._m0 + (_9783 * _339._m29[_16594]._m2[_12452][_12454]), 1.0);
                                    float _12473 = _12470.x * 0.5;
                                    float _12474 = _12473 + 0.5;
                                    float _12477 = _12470.y * 0.5;
                                    float _12478 = 0.5 - _12477;
                                    float _12480 = _12470.z;
                                    float3 _12481 = float3(_12474, _12478, _12480);
                                    float _12497 = _12369.x * 2.0;
                                    float _12498 = fast::min(fast::min(_12474, _12478), fast::min(0.5 - _12473, _12477 + 0.5)) - _12497;
                                    if ((isunordered(_12498, 0.0) || _12498 < 0.0))
                                    {
                                        _16714++;
                                        continue;
                                    }
                                    float _12546 = float(_339._m29[_16594]._m4 + _16714);
                                    int _16715;
                                    float _16716;
                                    _16716 = 0.0;
                                    _16715 = -1;
                                    float _16737;
                                    for (; _16715 <= 1; _16716 = _16737, _16715++)
                                    {
                                        _16737 = _16716;
                                        for (int _16735 = -1; _16735 <= 1; )
                                        {
                                            float4 _12573 = float4(_12481.xy + (float2(float(_16715), float(_16735)) * _12369), _12546, _12480);
                                            _16737 += _1769.sample_compare(_1769Smplr, _12573.xy, uint(rint(_12573.z)), _12480);
                                            _16735++;
                                            continue;
                                        }
                                    }
                                    float _12587 = _16716 * 0.111111111938953399658203125;
                                    int _12518 = _16714 + 1;
                                    bool _12524 = _339._m29[_16594]._m6 > 0.0;
                                    float _16717;
                                    if ((_12518 == _339._m29[_16594]._m3) && _12524)
                                    {
                                        _16717 = mix(1.0, _12587, fast::clamp(_12498 / _339._m29[_16594]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16717 = _12587;
                                    }
                                    float _12394 = _12498 * 10.0;
                                    bool _12396 = _12394 < 1.0;
                                    bool _12403;
                                    if (_12396)
                                    {
                                        _12403 = _12518 < _339._m29[_16594]._m3;
                                    }
                                    else
                                    {
                                        _12403 = _12396;
                                    }
                                    float _16727;
                                    if (_12403)
                                    {
                                        float4 _12612 = _339._m29[_16594]._m7[_12518] * float4(_3574._m0 + (_9783 * _339._m29[_16594]._m2[_12518 / 4][spvSMod(_12518, 4)]), 1.0);
                                        float _12615 = _12612.x * 0.5;
                                        float _12616 = _12615 + 0.5;
                                        float _12619 = _12612.y * 0.5;
                                        float _12620 = 0.5 - _12619;
                                        float _12622 = _12612.z;
                                        float3 _12623 = float3(_12616, _12620, _12622);
                                        float _12640 = fast::min(fast::min(_12616, _12620), fast::min(0.5 - _12615, _12619 + 0.5)) - _12497;
                                        float _16728;
                                        if (_12640 >= 0.0)
                                        {
                                            float _12688 = float(_339._m29[_16594]._m4 + _12518);
                                            int _16722;
                                            float _16723;
                                            _16723 = 0.0;
                                            _16722 = -1;
                                            float _16734;
                                            for (; _16722 <= 1; _16723 = _16734, _16722++)
                                            {
                                                _16734 = _16723;
                                                for (int _16732 = -1; _16732 <= 1; )
                                                {
                                                    float4 _12715 = float4(_12623.xy + (float2(float(_16722), float(_16732)) * _12369), _12688, _12622);
                                                    _16734 += _1769.sample_compare(_1769Smplr, _12715.xy, uint(rint(_12715.z)), _12622);
                                                    _16732++;
                                                    continue;
                                                }
                                            }
                                            float _12729 = _16723 * 0.111111111938953399658203125;
                                            float _16724;
                                            if (((_16714 + 2) == _339._m29[_16594]._m3) && _12524)
                                            {
                                                _16724 = mix(1.0, _12729, fast::clamp(_12640 / _339._m29[_16594]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16724 = _12729;
                                            }
                                            _16728 = mix(_16724, _16717, _12394);
                                        }
                                        else
                                        {
                                            float _16729;
                                            if (_12524)
                                            {
                                                _16729 = mix(1.0, _16717, _12394);
                                            }
                                            else
                                            {
                                                _16729 = _16717;
                                            }
                                            _16728 = _16729;
                                        }
                                        _16727 = _16728;
                                    }
                                    else
                                    {
                                        _16727 = _16717;
                                    }
                                    _16739 = _16727;
                                    _16730 = true;
                                    break;
                                }
                                else
                                {
                                    _16739 = _16743;
                                    _16730 = false;
                                    break;
                                }
                            }
                            if (_16730)
                            {
                                _16738 = _16739;
                                break;
                            }
                            _16738 = 1.0;
                            break;
                        } while(false);
                        float _12244 = _16759 * _16738;
                        if (_12244 <= 0.0)
                        {
                            _18053 = _16738;
                            _17908 = _16596;
                            _17907 = _16595;
                            continue;
                        }
                        float3 _12749 = (_339._m29[_16594]._m1.xyz * _339._m29[_16594]._m1.w) * _339._m13;
                        float3 _12762 = powr(fast::max(mix(float3(dot(_12749, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12749, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12781 = fast::max(0.0, _12202);
                        float3 _12786 = fast::normalize(_12198 + _3579);
                        float _12799 = fast::max(0.0, dot(_3579, _16526));
                        float _12801 = _16525.w + 2.0;
                        float _12802 = 2.0 / _12801;
                        float _12808 = 1.0 - _12802;
                        float _12861 = 1.0 - fast::clamp(fast::max(0.0, dot(_12786, _3579)), 0.0, 1.0);
                        float _12864 = _12861 * _12861;
                        _18053 = _16738;
                        _17908 = _16596 + ((_12762 * _16711) * _12244);
                        _17907 = _16595 + (((_12762 * _12244) * (_16111.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9457, fast::max(_9459, _9461)), 0.0, 1.0)) - _16111.xyz) * ((_12864 * _12864) * _12861)))) * ((((_12801 * 0.5) * powr(fast::max(0.0, dot(_12786, _16526)), _16525.w)) * (0.5 / fast::max((_12799 * sqrt(((_12781 * _12781) * _12808) + _12802)) + (_12781 * sqrt(((_12799 * _12799) * _12808) + _12802)), 9.9999997473787516355514526367188e-05))) * _12781));
                    }
                    _16603 = _16595;
                    _16598 = _16596;
                    _16597 = _9837;
                }
                else
                {
                    _16603 = float3(0.0);
                    _16598 = float3(0.0);
                    _16597 = float3(0.0);
                }
                float3 _16612;
                float3 _16613;
                float3 _16614;
                if (_9331 > 0.0)
                {
                    float3 _9369 = float3(_9331);
                    bool _12912;
                    if (_3594)
                    {
                        _12912 = (_1062._m7 & 120) == 0;
                    }
                    else
                    {
                        _12912 = _3594;
                    }
                    float3 _12915 = fast::normalize(_3574._m1);
                    float3 _16600;
                    _16600 = float3(0.0);
                    float3 _17909;
                    for (int _16599 = 0; _16599 < _339._m27; _16600 = _17909, _16599++)
                    {
                        float _12928 = dot(_339._m29[_16599]._m0.xyz, _12915);
                        float _16689;
                        if (_12912)
                        {
                            _16689 = fast::max(0.0, _12928);
                        }
                        else
                        {
                            _16689 = abs(_12928);
                        }
                        if (_16689 <= 0.0)
                        {
                            _17909 = _16600;
                            continue;
                        }
                        float _16691;
                        if (_339._m29[_16599]._m5 > 0.0)
                        {
                            _16691 = mix(1.0, _1654.sample(_1654Smplr, (((_3574._m0.xy + (_339._m41.xy * (_339._m41.z - _3574._m0.z))) - _339._m40.xy) * _339._m40.zw), level(0.0)).x, _339._m29[_16599]._m5 * fast::clamp(1.0 - ((_3574._m0.z - _339._m41.z) * _339._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16691 = 1.0;
                        }
                        float _16704;
                        if (_16691 > 0.0)
                        {
                            float _16694;
                            do
                            {
                                int _13044 = _339._m29[_16599]._m3 - 1;
                                if (_13044 < 0)
                                {
                                    _16694 = 1.0;
                                    break;
                                }
                                float4 _13125 = _339._m29[_16599]._m7[_13044] * float4(_3574._m0 + (_12915 * _339._m29[_16599]._m2[_13044 / 4][spvSMod(_13044, 4)]), 1.0);
                                float _13128 = _13125.x * 0.5;
                                float _13129 = _13128 + 0.5;
                                float _13132 = _13125.y * 0.5;
                                float _13133 = 0.5 - _13132;
                                float _13135 = _13125.z;
                                float _13153 = fast::min(fast::min(_13129, _13133), fast::min(0.5 - _13128, _13132 + 0.5)) - ((float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13153, 0.0) || _13153 < 0.0))
                                {
                                    _16694 = 1.0;
                                    break;
                                }
                                float4 _13080 = float4(_13129, _13133, float(_339._m29[_16599]._m4 + _13044), _13135);
                                float _13082 = _1769.sample_compare(_1769Smplr, _13080.xy, uint(rint(_13080.z)), _13135);
                                float _16693;
                                if (_339._m29[_16599]._m6 > 0.0)
                                {
                                    _16693 = mix(1.0, _13082, fast::clamp(_13153 / _339._m29[_16599]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16693 = _13082;
                                }
                                _16694 = _16693;
                                break;
                            } while(false);
                            _16704 = _16691 * _16694;
                        }
                        else
                        {
                            _16704 = _16691;
                        }
                        float3 _13175 = (_339._m29[_16599]._m1.xyz * _339._m29[_16599]._m1.w) * _339._m13;
                        _17909 = _16600 + ((powr(fast::max(mix(float3(dot(_13175, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13175, float3(_339._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16689) * _16704);
                    }
                    _16614 = mix(_16597, _3574._m9, _9369);
                    _16613 = mix(_16598, _3574._m10 + _16600, _9369);
                    _16612 = _16603 * (1.0 - _9331);
                }
                else
                {
                    _16614 = _16597;
                    _16613 = _16598;
                    _16612 = _16603;
                }
                float4 _3870 = out.m_3568;
                float3 _13209 = powr(fast::max((powr(fast::max(_3870.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16614 * (1.0 - (in.m_3516 * _339._m16))) + _16613, float3(_1062._m18))) + (_16612 * _1062._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3568.x = _13209.x;
                out.m_3568.y = _13209.y;
                out.m_3568.z = _13209.z;
            }
            if ((_1062._m13 & 262144) == 262144)
            {
                float4 _3896 = out.m_3568;
                float3 _3898 = _3896.xyz + (_16405.xyz * _1062._m19);
                out.m_3568.x = _3898.x;
                out.m_3568.y = _3898.y;
                out.m_3568.z = _3898.z;
            }
            float4 _3906 = out.m_3568;
            float4 _16687;
            do
            {
                float _13337 = _339._m6.w * _339._m34;
                float3 _13411 = transpose(float3x3(_339._m2[0].xyz, _339._m2[1].xyz, _339._m2[2].xyz)) * _339._m2[3].xyz;
                float3 _13412 = -_13411;
                float _13364 = _13412.z;
                float _13368 = fast::min(_13364, _3574._m0.z);
                float _13372 = fast::max(_13364, _3574._m0.z);
                float _13375 = _13372 - _13368;
                float _16664;
                if (_13375 > 1.0)
                {
                    _16664 = ((fast::min(_13372, _339._m35) - fast::min(_13368, _339._m35)) + (_339._m37 * (exp((-fast::max(fast::max(_13368, _339._m35) - _339._m35, 0.0)) / _339._m37) - exp((-fast::max(fast::max(_13372, _339._m35) - _339._m35, 0.0)) / _339._m37)))) / _13375;
                }
                else
                {
                    _16664 = exp((-fast::max((0.5 * (_13368 + _13372)) - _339._m35, 0.0)) / _339._m37);
                }
                float _13351 = _13337 * smoothstep(_339._m7.x, fast::max(_339._m7.y, _339._m7.x + 1.0), _3584 * mix(_16664, 1.0, _339._m36));
                float _16669;
                do
                {
                    if (_339._m6.w <= 0.0)
                    {
                        _16669 = 0.0;
                        break;
                    }
                    float _16665;
                    do
                    {
                        if (_339._m28.y <= 0.0)
                        {
                            _16665 = 0.0;
                            break;
                        }
                        _16665 = smoothstep(_339._m28.x, fast::max(_339._m28.y, _339._m28.x + 1.0), distance(_13412, _3574._m0));
                        break;
                    } while(false);
                    float _16668;
                    do
                    {
                        if (_339._m7.w <= 0.0)
                        {
                            _16668 = 0.0;
                            break;
                        }
                        float _16667;
                        _16667 = 0.0;
                        for (int _16666 = 0; _16666 < 16; )
                        {
                            float2 _13579 = mix(_13412.xy, _3574._m0.xy, float2((float(_16666) + 0.5) * 0.0625));
                            float2 _13590 = fast::min(_13579 - _339._m8.xy, _339._m8.zw - _13579);
                            _16667 += (1.0 - smoothstep(0.0, _339._m7.w, fast::min(_13590.x, _13590.y)));
                            _16666++;
                            continue;
                        }
                        _16668 = 1.0 - exp(-(((_16667 * 0.375) * distance(_13412.xy, _3574._m0.xy)) / _339._m7.w));
                        break;
                    } while(false);
                    _16669 = _339._m6.w * fast::max(_16665, _16668);
                    break;
                } while(false);
                float _16676;
                if ((_1062._m13 & 16777216) == 16777216)
                {
                    _16676 = 1.0 - smoothstep(_1062._m23, _1062._m24, _3584);
                }
                else
                {
                    _16676 = 1.0;
                }
                if ((_1062._m13 & 67108864) == 67108864)
                {
                    float3 _13251 = mix(_3906.xyz, _339._m6.xyz, float3(_13351));
                    float4 _16356;
                    _16356.x = _13251.x;
                    _16356.y = _13251.y;
                    _16356.z = _13251.z;
                    float3 _13630 = fast::normalize(_3574._m0 + _13411);
                    float4 _13664 = _932.sample(_932Smplr, float3(-_13630.x, _13630.yz));
                    float _13687 = fast::max(dot(_13630, _339._m31.xyz), 0.0);
                    float _13691 = 1.0 - abs(_13630.z);
                    float _16682;
                    do
                    {
                        if (_339._m7.z <= 0.0)
                        {
                            _16682 = 0.0;
                            break;
                        }
                        float3 _13746 = fast::normalize(_13630);
                        float _13748 = _13746.z;
                        float _16681;
                        if (_13748 > 0.0)
                        {
                            _16681 = fast::clamp((fast::max(_339._m35 - _13364, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_13364, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_13748 * _339._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16681 = 1.0;
                        }
                        _16682 = (_13337 * (1.0 - smoothstep(0.0, _339._m7.z, _13748))) * mix(_16681, 1.0, _339._m36);
                        break;
                    } while(false);
                    _16687 = float4(mix(_16356.xyz, mix((_13664.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_13687 * _13687) * _13687) * _13687) * _13691) * _13691) + (0.5 * powr(_13687, 64.0)))), _339._m6.xyz, float3(fast::max(_16682, _339._m6.w * _339._m30.w))), float3(_16669)), _3906.w * _16676);
                    break;
                }
                float4 _16688;
                if (_1062._m25 < 0.0)
                {
                    float3 _13288 = mix(_3906.xyz, _339._m6.xyz, float3(_13351));
                    float4 _16378 = _3906;
                    _16378.x = _13288.x;
                    _16378.y = _13288.y;
                    _16378.z = _13288.z;
                    float3 _13831 = fast::normalize(_3574._m0 + _13411);
                    float4 _13865 = _932.sample(_932Smplr, float3(-_13831.x, _13831.yz));
                    float _13888 = fast::max(dot(_13831, _339._m31.xyz), 0.0);
                    float _13892 = 1.0 - abs(_13831.z);
                    float _16678;
                    do
                    {
                        if (_339._m7.z <= 0.0)
                        {
                            _16678 = 0.0;
                            break;
                        }
                        float3 _13947 = fast::normalize(_13831);
                        float _13949 = _13947.z;
                        float _16677;
                        if (_13949 > 0.0)
                        {
                            _16677 = fast::clamp((fast::max(_339._m35 - _13364, 0.0) + (_339._m37 * exp((-fast::max(fast::max(_13364, _339._m35) - _339._m35, 0.0)) / _339._m37))) / (_13949 * _339._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16677 = 1.0;
                        }
                        _16678 = (_13337 * (1.0 - smoothstep(0.0, _339._m7.z, _13949))) * mix(_16677, 1.0, _339._m36);
                        break;
                    } while(false);
                    float3 _13301 = mix(_16378.xyz, mix((_13865.xyz * _339._m30.xyz) + (_339._m33.xyz * ((((((_13888 * _13888) * _13888) * _13888) * _13892) * _13892) + (0.5 * powr(_13888, 64.0)))), _339._m6.xyz, float3(fast::max(_16678, _339._m6.w * _339._m30.w))), float3(_16669));
                    float4 _16391 = _16378;
                    _16391.x = _13301.x;
                    _16391.y = _13301.y;
                    _16391.z = _13301.z;
                    _16688 = _16391;
                }
                else
                {
                    _16688 = mix(float4(_1062._m25, _1062._m25, _1062._m25, _1062._m26), _3906, float4(((1.0 - _13351) * (1.0 - _16669)) * _16676));
                }
                _16687 = _16688;
                break;
            } while(false);
            out.m_3568 = _16687;
        }
        if (_339._m26 == 1)
        {
            float3 _17393;
            do
            {
                int3 _14076 = clamp(int3(floor(((_3574._m0 - _339._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_339._m5._m3.xyz) - int3(1));
                int _14103 = (((((_14076.z * int(_339._m5._m3.y)) + _14076.y) * int(_339._m5._m3.x)) + _14076.x) * 2) + 1;
                if (_1386._m0[_14103] < 3)
                {
                    _17393 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1386._m0[_14103] < 6)
                    {
                        _17393 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1386._m0[_14103] < 9)
                        {
                            _17393 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17393 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3568.x = _17393.x;
            out.m_3568.y = _17393.y;
            out.m_3568.z = _17393.z;
        }
        break;
    } while(false);
    return out;
}


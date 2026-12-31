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

constant float _14997 = {};
constant float4 _16904 = {};

constant spvUnsafeArray<float2, 16> _2406 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3291 [[color(0)]];
    float m_3250 [[color(1)]];
};

struct main0_in
{
    float3 m_3297_m0 [[user(locn0)]];
    float3 m_3297_m1 [[user(locn1)]];
    float3 m_3297_m2 [[user(locn2)]];
    float3 m_3297_m3 [[user(locn3)]];
    float3 m_3297_m4 [[user(locn4)]];
    float3 m_3297_m5 [[user(locn5)]];
    float2 m_3297_m6 [[user(locn6)]];
    float3 m_3297_m7 [[user(locn7)]];
    float4 m_3297_m8 [[user(locn8)]];
    float3 m_3297_m9 [[user(locn9)]];
    float3 m_3297_m10 [[user(locn10)]];
    float m_3297_m11 [[user(locn11)]];
    float m_3255 [[user(locn12), flat]];
    float m_3239 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _323& _325 [[buffer(0)]], constant _2826& _2828 [[buffer(1)]], constant _997& _999 [[buffer(2)]], const device _2789& _2791 [[buffer(3)]], const device _2819& _2821 [[buffer(4)]], const device _1325& _1327 [[buffer(5)]], const device _1342& _1344 [[buffer(6)]], texture2d_array<float> _975 [[texture(0)]], depth2d<float> _2139 [[texture(1)]], depth2d<float> _2150 [[texture(2)]], depth2d<float> _2161 [[texture(3)]], depth2d<float> _2172 [[texture(4)]], depth2d<float> _2183 [[texture(5)]], depth2d<float> _2190 [[texture(6)]], texture3d<float> _1401 [[texture(7)]], texture3d<float> _1416 [[texture(8)]], texturecube<float> _898 [[texture(9)]], texture2d<float> _1114 [[texture(10)]], texture2d<float> _1118 [[texture(11)]], depth2d_array<float> _1709 [[texture(12)]], texture2d<float> _1594 [[texture(13)]], sampler _975Smplr [[sampler(0)]], sampler _2139Smplr [[sampler(1)]], sampler _2150Smplr [[sampler(2)]], sampler _2161Smplr [[sampler(3)]], sampler _2172Smplr [[sampler(4)]], sampler _2183Smplr [[sampler(5)]], sampler _2190Smplr [[sampler(6)]], sampler _1401Smplr [[sampler(7)]], sampler _1416Smplr [[sampler(8)]], sampler _898Smplr [[sampler(9)]], sampler _1114Smplr [[sampler(10)]], sampler _1118Smplr [[sampler(11)]], sampler _1709Smplr [[sampler(12)]], sampler _1594Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _254 _3297 = {};
    _3297._m0 = in.m_3297_m0;
    _3297._m1 = in.m_3297_m1;
    _3297._m2 = in.m_3297_m2;
    _3297._m3 = in.m_3297_m3;
    _3297._m4 = in.m_3297_m4;
    _3297._m5 = in.m_3297_m5;
    _3297._m6 = in.m_3297_m6;
    _3297._m7 = in.m_3297_m7;
    _3297._m8 = in.m_3297_m8;
    _3297._m9 = in.m_3297_m9;
    _3297._m10 = in.m_3297_m10;
    _3297._m11 = in.m_3297_m11;
    do
    {
        out.m_3250 = gl_FragCoord.z;
        bool _3257 = in.m_3255 > 0.0;
        bool _3266;
        if (_3257)
        {
            _3266 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3255;
        }
        else
        {
            _3266 = _3257;
        }
        if (_3266)
        {
            discard_fragment();
        }
        bool _3271 = in.m_3255 < 0.0;
        bool _3281;
        if (_3271)
        {
            _3281 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3255);
        }
        else
        {
            _3281 = _3271;
        }
        if (_3281)
        {
            discard_fragment();
        }
        if (_325._m25 != 0)
        {
            out.m_3291 = float4(1.0);
            break;
        }
        float3 _3302 = fast::normalize(-_3297._m2);
        float _3307 = length(_3297._m2);
        bool _3317 = _999._m14 == 0;
        if (_3317)
        {
            float3 _3733 = float3(_3297._m6, 0.0);
            float4 _3734 = _975.sample(_975Smplr, _3733.xy, uint(rint(_3733.z)));
            float4 _15774;
            do
            {
                if (int3(_975.get_width(), _975.get_height(), _975.get_array_size()).z < 4)
                {
                    _15774 = float4(0.0);
                    break;
                }
                float3 _3751 = float3(_3297._m6, 3.0);
                _15774 = _975.sample(_975Smplr, _3751.xy, uint(rint(_3751.z)));
                break;
            } while(false);
            float3 _3337 = _3734.xyz * (1.0 - _15774.w);
            _3734.x = _3337.x;
            _3734.y = _3337.y;
            _3734.z = _3337.z;
            float3 _3356 = _3734.xyz + ((_999._m31[0] * _15774.x).xyz * _15774.w);
            float4 _14389 = _3734;
            _14389.x = _3356.x;
            _14389.y = _3356.y;
            _14389.z = _3356.z;
            float3 _3375 = _14389.xyz + ((_999._m31[1] * _15774.y).xyz * _15774.w);
            float4 _14397 = _14389;
            _14397.x = _3375.x;
            _14397.y = _3375.y;
            _14397.z = _3375.z;
            float3 _3394 = _14397.xyz + ((_999._m31[2] * _15774.z).xyz * _15774.w);
            float4 _14405 = _14397;
            _14405.x = _3394.x;
            _14405.y = _3394.y;
            _14405.z = _3394.z;
            float4 _15778;
            if (_325._m26 == 2)
            {
                float3 _15776;
                do
                {
                    int3 _3814 = clamp(int3(floor(((_3297._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _3841 = (((((_3814.z * int(_325._m5._m3.y)) + _3814.y) * int(_325._m5._m3.x)) + _3814.x) * 2) + 1;
                    if (_1327._m0[_3841] < 3)
                    {
                        _15776 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_3841] < 6)
                        {
                            _15776 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1327._m0[_3841] < 9)
                            {
                                _15776 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15776 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3763 = _15776 * (0.5 + dot(_14405.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14414 = _14405;
                _14414.x = _3763.x;
                _14414.y = _3763.y;
                _14414.z = _3763.z;
                _15778 = _14414;
            }
            else
            {
                _15778 = _14405;
            }
            out.m_3291 = _15778 * _3297._m8;
            float _3878 = fast::clamp((_3307 - _325._m17) * 0.0078125, 0.0, 1.0);
            float3 _15901;
            float3 _15902;
            float3 _15907;
            if (_3878 < 1.0)
            {
                float4 _15829;
                float3 _15830;
                if ((_999._m14 & 131072) == 131072)
                {
                    _15830 = fast::normalize(_3297._m3);
                    _15829 = float4(_15778.xyz, powr(1.0 + _999._m11, 4.0));
                }
                else
                {
                    float3 _4010 = float3(_3297._m6, 1.0);
                    float3 _4021 = float3(_999._m9, _999._m9, 1.0);
                    float3 _4045 = float3(_3297._m6, 2.0);
                    float4 _4046 = _975.sample(_975Smplr, _4045.xy, uint(rint(_4045.z)));
                    float2 _4078;
                    _4078.x = _975.calculate_clamped_lod(_975Smplr, _3297._m6);
                    _4078.y = _975.calculate_unclamped_lod(_975Smplr, _3297._m6);
                    float _4100 = powr(1.0 + (_999._m11 * _4046.w), 4.0);
                    _15830 = fast::normalize(float3x3(_3297._m4, _3297._m5, _3297._m3) * (((_975.sample(_975Smplr, _4010.xy, uint(rint(_4010.z))).xyz * 2.0) - float3(1.0)) * _4021));
                    _15829 = float4(_4046.xyz * _999._m10, _4100 * fast::min(1.0 / (1.0 + (_4100 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4010.xy, uint(rint(_4010.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4021), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4100 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4010.xy, uint(rint(_4010.z)), level(fast::max(1.0, _4078.x))).xyz * 2.0) - float3(1.0)) * _4021), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4152 = powr(fast::max(_15829.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14429;
                _14429.x = _4152.x;
                _14429.y = _4152.y;
                _14429.z = _4152.z;
                float _4160 = fract(sin(dot(_3297._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3890 = sin(_4160);
                float _3892 = cos(_4160);
                float3 _4275 = fast::normalize(_3297._m1);
                float _4296 = 0.5 * _4275.z;
                float4 _4334 = _1416.sample(_1416Smplr, _3297._m7);
                float4 _4341 = _1416.sample(_1416Smplr, _3297._m7);
                float _4306 = fast::max(0.25, _4334.y) * (1.0 - (_4341.x * _325._m16));
                float3 _15832;
                _15832 = float3(0.0);
                for (int _15831 = 0; _15831 < _325._m27; )
                {
                    float3 _4394 = (_325._m29[_15831]._m1.xyz * _325._m29[_15831]._m1.w) * _325._m13;
                    _15832 += (powr(fast::max(mix(float3(dot(_4394, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4394, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15831]._m0.z, 0.0));
                    _15831++;
                    continue;
                }
                float3 _4329 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _4275, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _4306, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4296)) + (((_15832 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4306), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4296));
                float3 _15844;
                float3 _15847;
                if (_325._m23 == 0)
                {
                    int3 _4435 = clamp(int3(floor(((_3297._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _4456 = ((((_4435.z * int(_325._m5._m3.y)) + _4435.y) * int(_325._m5._m3.x)) + _4435.x) * 2;
                    int _4462 = _4456 + 1;
                    float3 _15845;
                    float3 _15848;
                    _15848 = float3(0.0);
                    _15845 = float3(0.0);
                    float3 _16444;
                    float3 _16445;
                    for (int _15833 = 0; _15833 < _1327._m0[_4462]; _15848 = _16445, _15845 = _16444, _15833++)
                    {
                        int _4205 = _1327._m0[_4456] + _15833;
                        do
                        {
                            float3 _4499 = _2791._m1[_1344._m0[_4205]]._m0.xyz - _3297._m0;
                            float _4508 = fast::clamp(1.0 - (length(_4499) / _2791._m1[_1344._m0[_4205]]._m0.w), 0.0, 1.0);
                            if (_4508 <= 0.0)
                            {
                                _16445 = _15848;
                                _16444 = _15845;
                                break;
                            }
                            float3 _4522 = fast::normalize(_325._m2 * float4(_4499, 0.0)).xyz;
                            float _4537 = dot(_4522, _15830);
                            float _16292;
                            if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                            {
                                _16292 = abs(_4537);
                            }
                            else
                            {
                                _16292 = fast::max(0.0, _4537);
                            }
                            if ((_4508 * _16292) <= 0.0)
                            {
                                _16445 = _15848;
                                _16444 = _15845;
                                break;
                            }
                            float3 _4609 = (_2791._m1[_1344._m0[_4205]]._m1.xyz * _2791._m1[_1344._m0[_4205]]._m1.w) * _325._m13;
                            float3 _4622 = powr(fast::max(mix(float3(dot(_4609, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4609, float3(_325._m14)) * _4508, float3(0.0)), float3(2.2000000476837158203125));
                            float _16350;
                            do
                            {
                                if (_2791._m1[_1344._m0[_4205]]._m2.x < 0.0)
                                {
                                    _16350 = 1.0;
                                    break;
                                }
                                float2 _4685 = float2(int2(_2139.get_width(), _2139.get_height()));
                                float2 _4692 = _2791._m1[_1344._m0[_4205]]._m2 / _4685;
                                float3 _4702 = _3297._m0 - _2791._m1[_1344._m0[_4205]]._m0.xyz;
                                float _4714 = ((_2791._m1[_1344._m0[_4205]]._m0.w * 3.0) * (length(_4702) / _2791._m1[_1344._m0[_4205]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4736 = (_3297._m0 + ((_3297._m1 * _4714) * (1.0 - fast::max(dot(_3297._m1, fast::normalize(-_4702)), 0.0)))) - _2791._m1[_1344._m0[_4205]]._m0.xyz;
                                float _4742 = length(_4736) / _2791._m1[_1344._m0[_4205]]._m0.w;
                                float3 _4873 = abs(_4736);
                                float _4875 = _4873.x;
                                float _4877 = _4873.y;
                                bool _4878 = _4875 >= _4877;
                                bool _4886;
                                if (_4878)
                                {
                                    _4886 = _4875 >= _4873.z;
                                }
                                else
                                {
                                    _4886 = _4878;
                                }
                                int _16295;
                                if (_4886)
                                {
                                    _16295 = (_4736.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4912 = _4877 >= _4875;
                                    bool _4920;
                                    if (_4912)
                                    {
                                        _4920 = _4877 >= _4873.z;
                                    }
                                    else
                                    {
                                        _4920 = _4912;
                                    }
                                    int _16297;
                                    if (_4920)
                                    {
                                        _16297 = (_4736.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16297 = (_4736.z > 0.0) ? 4 : 5;
                                    }
                                    _16295 = _16297;
                                }
                                float3 _16300;
                                float3 _16305;
                                if (_16295 == 0)
                                {
                                    _16305 = float3(0.0, -1.0, 0.0);
                                    _16300 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16301;
                                    float3 _16306;
                                    if (_16295 == 1)
                                    {
                                        _16306 = float3(0.0, -1.0, 0.0);
                                        _16301 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16302;
                                        float3 _16307;
                                        if (_16295 == 2)
                                        {
                                            _16307 = float3(0.0, 0.0, 1.0);
                                            _16302 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4984 = _16295 == 3;
                                            float3 _16303;
                                            if (_4984)
                                            {
                                                _16303 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16303 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16295 == 4));
                                            }
                                            _16307 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4984));
                                            _16302 = _16303;
                                        }
                                        _16306 = _16307;
                                        _16301 = _16302;
                                    }
                                    _16305 = _16306;
                                    _16300 = _16301;
                                }
                                float2 _4754 = float2(0.5) / _4685;
                                float2 _4757 = _4692 + _4754;
                                float2 _4763 = (_4692 + float2(0.03125)) - _4754;
                                float _4770 = _4508 * fast::clamp(1.0 - (_3307 * 0.00048828125), 0.0, 1.0);
                                int _16310;
                                if (_4770 > 0.300000011920928955078125)
                                {
                                    _16310 = 1;
                                }
                                else
                                {
                                    _16310 = (_4770 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4783 = max(1, (_325._m18 / _16310));
                                float _16312;
                                _16312 = 0.0;
                                float _4857;
                                for (int _16311 = 0; _16311 < _4783; _16312 = _4857, _16311++)
                                {
                                    float3 _4829 = _4736 + (((_16300 * ((_3892 * _2406[_16311].x) - (_3890 * _2406[_16311].y))) - (_16305 * ((_3890 * _2406[_16311].x) + (_3892 * _2406[_16311].y)))) * _4714);
                                    float3 _5001 = abs(_4829);
                                    float _5003 = _5001.x;
                                    float _5005 = _5001.y;
                                    bool _5006 = _5003 >= _5005;
                                    bool _5014;
                                    if (_5006)
                                    {
                                        _5014 = _5003 >= _5001.z;
                                    }
                                    else
                                    {
                                        _5014 = _5006;
                                    }
                                    float _16313;
                                    float _16318;
                                    float _16323;
                                    int _16328;
                                    if (_5014)
                                    {
                                        bool _5020 = _4829.x > 0.0;
                                        float _16314;
                                        if (_5020)
                                        {
                                            _16314 = -_4829.z;
                                        }
                                        else
                                        {
                                            _16314 = _4829.z;
                                        }
                                        _16328 = _5020 ? 0 : 1;
                                        _16323 = _5003;
                                        _16318 = -_4829.y;
                                        _16313 = _16314;
                                    }
                                    else
                                    {
                                        bool _5040 = _5005 >= _5003;
                                        bool _5048;
                                        if (_5040)
                                        {
                                            _5048 = _5005 >= _5001.z;
                                        }
                                        else
                                        {
                                            _5048 = _5040;
                                        }
                                        float _16315;
                                        float _16320;
                                        float _16325;
                                        int _16330;
                                        if (_5048)
                                        {
                                            bool _5054 = _4829.y > 0.0;
                                            float _16321;
                                            if (_5054)
                                            {
                                                _16321 = _4829.z;
                                            }
                                            else
                                            {
                                                _16321 = -_4829.z;
                                            }
                                            _16330 = _5054 ? 2 : 3;
                                            _16325 = _5005;
                                            _16320 = _16321;
                                            _16315 = _4829.x;
                                        }
                                        else
                                        {
                                            bool _5072 = _4829.z > 0.0;
                                            float _16317;
                                            if (_5072)
                                            {
                                                _16317 = _4829.x;
                                            }
                                            else
                                            {
                                                _16317 = -_4829.x;
                                            }
                                            _16330 = _5072 ? 4 : 5;
                                            _16325 = _5001.z;
                                            _16320 = -_4829.y;
                                            _16315 = _16317;
                                        }
                                        _16328 = _16330;
                                        _16323 = _16325;
                                        _16318 = _16320;
                                        _16313 = _16315;
                                    }
                                    float2 _5097 = (float2(_16313, _16318) / float2(2.0 * _16323)) + float2(0.5);
                                    _5097.y = 1.0 - _5097.y;
                                    float3 _4853 = float3(fast::clamp(_4692 + (_5097 * float2(0.03125)), _4757, _4763), _4742);
                                    float _16333;
                                    do
                                    {
                                        if (_16328 == 0)
                                        {
                                            _16333 = _2139.sample_compare(_2139Smplr, _4853.xy, _4742);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16328 == 1)
                                            {
                                                _16333 = _2150.sample_compare(_2150Smplr, _4853.xy, _4742);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16328 == 2)
                                                {
                                                    _16333 = _2161.sample_compare(_2161Smplr, _4853.xy, _4742);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16328 == 3)
                                                    {
                                                        _16333 = _2172.sample_compare(_2172Smplr, _4853.xy, _4742);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16328 == 4)
                                                        {
                                                            _16333 = _2183.sample_compare(_2183Smplr, _4853.xy, _4742);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16333 = _2190.sample_compare(_2190Smplr, _4853.xy, _4742);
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
                                    _4857 = _16312 + _16333;
                                }
                                _16350 = _16312 / float(_4783);
                                break;
                            } while(false);
                            if (_16350 <= 0.0)
                            {
                                _16445 = _15848;
                                _16444 = _15845;
                                break;
                            }
                            _16445 = _15848 + ((_4622 * _16292) * _16350);
                            _16444 = _15845 + (((_4622 * _16350) * _14429.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4522 + _3302), _15830)), _15829.w));
                            break;
                        } while(false);
                    }
                    _15847 = _15848;
                    _15844 = _15845;
                }
                else
                {
                    _15847 = float3(0.0);
                    _15844 = float3(0.0);
                }
                float3 _15843;
                float3 _15846;
                _15846 = _15847;
                _15843 = _15844;
                spvUnsafeArray<uint4, 4> _4173;
                float3 _16637;
                float3 _16638;
                for (int _15834 = 0; _15834 < _2821._m0; _15846 = _16638, _15843 = _16637, _15834++)
                {
                    _4173[0] = _2828._m0[0u];
                    _4173[1] = _2828._m0[1u];
                    _4173[2] = _2828._m0[2u];
                    _4173[3] = _2828._m0[3u];
                    if ((_4173[_15834 >> 7][(_15834 >> 5) & 3] & (1u << uint(_15834 & 31))) != 0u)
                    {
                        float3 _16264;
                        float3 _16265;
                        do
                        {
                            float3 _5223 = _2821._m1[_15834]._m0.xyz - _3297._m0;
                            float _5232 = fast::clamp(1.0 - (length(_5223) / _2821._m1[_15834]._m0.w), 0.0, 1.0);
                            if (_5232 <= 0.0)
                            {
                                _16265 = _15846;
                                _16264 = _15843;
                                break;
                            }
                            float3 _5246 = fast::normalize(_325._m2 * float4(_5223, 0.0)).xyz;
                            float _5261 = dot(_5246, _15830);
                            float _16112;
                            if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                            {
                                _16112 = abs(_5261);
                            }
                            else
                            {
                                _16112 = fast::max(0.0, _5261);
                            }
                            if ((_5232 * _16112) <= 0.0)
                            {
                                _16265 = _15846;
                                _16264 = _15843;
                                break;
                            }
                            float3 _5333 = (_2821._m1[_15834]._m1.xyz * _2821._m1[_15834]._m1.w) * _325._m13;
                            float3 _5346 = powr(fast::max(mix(float3(dot(_5333, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5333, float3(_325._m14)) * _5232, float3(0.0)), float3(2.2000000476837158203125));
                            float _16170;
                            do
                            {
                                if (_2821._m1[_15834]._m2.x < 0.0)
                                {
                                    _16170 = 1.0;
                                    break;
                                }
                                float2 _5409 = float2(int2(_2139.get_width(), _2139.get_height()));
                                float2 _5416 = _2821._m1[_15834]._m2 / _5409;
                                float3 _5426 = _3297._m0 - _2821._m1[_15834]._m0.xyz;
                                float _5438 = ((_2821._m1[_15834]._m0.w * 3.0) * (length(_5426) / _2821._m1[_15834]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5460 = (_3297._m0 + ((_3297._m1 * _5438) * (1.0 - fast::max(dot(_3297._m1, fast::normalize(-_5426)), 0.0)))) - _2821._m1[_15834]._m0.xyz;
                                float _5466 = length(_5460) / _2821._m1[_15834]._m0.w;
                                float3 _5597 = abs(_5460);
                                float _5599 = _5597.x;
                                float _5601 = _5597.y;
                                bool _5602 = _5599 >= _5601;
                                bool _5610;
                                if (_5602)
                                {
                                    _5610 = _5599 >= _5597.z;
                                }
                                else
                                {
                                    _5610 = _5602;
                                }
                                int _16115;
                                if (_5610)
                                {
                                    _16115 = (_5460.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5636 = _5601 >= _5599;
                                    bool _5644;
                                    if (_5636)
                                    {
                                        _5644 = _5601 >= _5597.z;
                                    }
                                    else
                                    {
                                        _5644 = _5636;
                                    }
                                    int _16117;
                                    if (_5644)
                                    {
                                        _16117 = (_5460.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16117 = (_5460.z > 0.0) ? 4 : 5;
                                    }
                                    _16115 = _16117;
                                }
                                float3 _16120;
                                float3 _16125;
                                if (_16115 == 0)
                                {
                                    _16125 = float3(0.0, -1.0, 0.0);
                                    _16120 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16121;
                                    float3 _16126;
                                    if (_16115 == 1)
                                    {
                                        _16126 = float3(0.0, -1.0, 0.0);
                                        _16121 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16122;
                                        float3 _16127;
                                        if (_16115 == 2)
                                        {
                                            _16127 = float3(0.0, 0.0, 1.0);
                                            _16122 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5708 = _16115 == 3;
                                            float3 _16123;
                                            if (_5708)
                                            {
                                                _16123 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16123 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16115 == 4));
                                            }
                                            _16127 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5708));
                                            _16122 = _16123;
                                        }
                                        _16126 = _16127;
                                        _16121 = _16122;
                                    }
                                    _16125 = _16126;
                                    _16120 = _16121;
                                }
                                float2 _5478 = float2(0.5) / _5409;
                                float2 _5481 = _5416 + _5478;
                                float2 _5487 = (_5416 + float2(0.03125)) - _5478;
                                float _5494 = _5232 * fast::clamp(1.0 - (_3307 * 0.00048828125), 0.0, 1.0);
                                int _16130;
                                if (_5494 > 0.300000011920928955078125)
                                {
                                    _16130 = 1;
                                }
                                else
                                {
                                    _16130 = (_5494 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5507 = max(1, (_325._m18 / _16130));
                                float _16132;
                                _16132 = 0.0;
                                float _5581;
                                for (int _16131 = 0; _16131 < _5507; _16132 = _5581, _16131++)
                                {
                                    float3 _5553 = _5460 + (((_16120 * ((_3892 * _2406[_16131].x) - (_3890 * _2406[_16131].y))) - (_16125 * ((_3890 * _2406[_16131].x) + (_3892 * _2406[_16131].y)))) * _5438);
                                    float3 _5725 = abs(_5553);
                                    float _5727 = _5725.x;
                                    float _5729 = _5725.y;
                                    bool _5730 = _5727 >= _5729;
                                    bool _5738;
                                    if (_5730)
                                    {
                                        _5738 = _5727 >= _5725.z;
                                    }
                                    else
                                    {
                                        _5738 = _5730;
                                    }
                                    float _16133;
                                    float _16138;
                                    float _16143;
                                    int _16148;
                                    if (_5738)
                                    {
                                        bool _5744 = _5553.x > 0.0;
                                        float _16134;
                                        if (_5744)
                                        {
                                            _16134 = -_5553.z;
                                        }
                                        else
                                        {
                                            _16134 = _5553.z;
                                        }
                                        _16148 = _5744 ? 0 : 1;
                                        _16143 = _5727;
                                        _16138 = -_5553.y;
                                        _16133 = _16134;
                                    }
                                    else
                                    {
                                        bool _5764 = _5729 >= _5727;
                                        bool _5772;
                                        if (_5764)
                                        {
                                            _5772 = _5729 >= _5725.z;
                                        }
                                        else
                                        {
                                            _5772 = _5764;
                                        }
                                        float _16135;
                                        float _16140;
                                        float _16145;
                                        int _16150;
                                        if (_5772)
                                        {
                                            bool _5778 = _5553.y > 0.0;
                                            float _16141;
                                            if (_5778)
                                            {
                                                _16141 = _5553.z;
                                            }
                                            else
                                            {
                                                _16141 = -_5553.z;
                                            }
                                            _16150 = _5778 ? 2 : 3;
                                            _16145 = _5729;
                                            _16140 = _16141;
                                            _16135 = _5553.x;
                                        }
                                        else
                                        {
                                            bool _5796 = _5553.z > 0.0;
                                            float _16137;
                                            if (_5796)
                                            {
                                                _16137 = _5553.x;
                                            }
                                            else
                                            {
                                                _16137 = -_5553.x;
                                            }
                                            _16150 = _5796 ? 4 : 5;
                                            _16145 = _5725.z;
                                            _16140 = -_5553.y;
                                            _16135 = _16137;
                                        }
                                        _16148 = _16150;
                                        _16143 = _16145;
                                        _16138 = _16140;
                                        _16133 = _16135;
                                    }
                                    float2 _5821 = (float2(_16133, _16138) / float2(2.0 * _16143)) + float2(0.5);
                                    _5821.y = 1.0 - _5821.y;
                                    float3 _5577 = float3(fast::clamp(_5416 + (_5821 * float2(0.03125)), _5481, _5487), _5466);
                                    float _16153;
                                    do
                                    {
                                        if (_16148 == 0)
                                        {
                                            _16153 = _2139.sample_compare(_2139Smplr, _5577.xy, _5466);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16148 == 1)
                                            {
                                                _16153 = _2150.sample_compare(_2150Smplr, _5577.xy, _5466);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16148 == 2)
                                                {
                                                    _16153 = _2161.sample_compare(_2161Smplr, _5577.xy, _5466);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16148 == 3)
                                                    {
                                                        _16153 = _2172.sample_compare(_2172Smplr, _5577.xy, _5466);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16148 == 4)
                                                        {
                                                            _16153 = _2183.sample_compare(_2183Smplr, _5577.xy, _5466);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16153 = _2190.sample_compare(_2190Smplr, _5577.xy, _5466);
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
                                    _5581 = _16132 + _16153;
                                }
                                _16170 = _16132 / float(_5507);
                                break;
                            } while(false);
                            if (_16170 <= 0.0)
                            {
                                _16265 = _15846;
                                _16264 = _15843;
                                break;
                            }
                            _16265 = _15846 + ((_5346 * _16112) * _16170);
                            _16264 = _15843 + (((_5346 * _16170) * _14429.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5246 + _3302), _15830)), _15829.w));
                            break;
                        } while(false);
                        _16638 = _16265;
                        _16637 = _16264;
                    }
                    else
                    {
                        _16638 = _15846;
                        _16637 = _15843;
                    }
                }
                float3 _15897;
                do
                {
                    float4 _5997 = _1401.sample(_1401Smplr, _3297._m7);
                    float3 _6005 = ((_5997.xyz * 2.0) - float3(1.0)) * _325._m15;
                    float _5923 = length(_6005);
                    if (_5923 == 0.0)
                    {
                        _15897 = _15846;
                        break;
                    }
                    float _5949 = _5923 * ((dot(_3297._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _6005)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5949 == 0.0)
                    {
                        _15897 = _15846;
                        break;
                    }
                    float3 _5965 = (_3297._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                    float3 _6020 = floor(_5965);
                    float3 _6023 = _5965 - _6020;
                    float3 _6031 = (_6023 * _6023) * (float3(3.0) - (_6023 * 2.0));
                    float3 _6105 = fract(_6020 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6114 = _6105 + float3(dot(_6105, _6105.yxz + float3(19.1900005340576171875)));
                    float _6116 = _6114.x;
                    float _6118 = _6114.y;
                    float _6121 = _6114.z;
                    float3 _6148 = fract((_6020 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6157 = _6148 + float3(dot(_6148, _6148.yxz + float3(19.1900005340576171875)));
                    float _6159 = _6157.x;
                    float _6161 = _6157.y;
                    float _6164 = _6157.z;
                    float _6045 = _6031.x;
                    float3 _6191 = fract((_6020 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6200 = _6191 + float3(dot(_6191, _6191.yxz + float3(19.1900005340576171875)));
                    float _6202 = _6200.x;
                    float _6204 = _6200.y;
                    float _6207 = _6200.z;
                    float3 _6234 = fract((_6020 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6243 = _6234 + float3(dot(_6234, _6234.yxz + float3(19.1900005340576171875)));
                    float _6245 = _6243.x;
                    float _6247 = _6243.y;
                    float _6250 = _6243.z;
                    float _6063 = _6031.z;
                    float3 _6277 = fract((_6020 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6286 = _6277 + float3(dot(_6277, _6277.yxz + float3(19.1900005340576171875)));
                    float _6288 = _6286.x;
                    float _6290 = _6286.y;
                    float _6293 = _6286.z;
                    float3 _6320 = fract((_6020 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6329 = _6320 + float3(dot(_6320, _6320.yxz + float3(19.1900005340576171875)));
                    float _6331 = _6329.x;
                    float _6333 = _6329.y;
                    float _6336 = _6329.z;
                    float3 _6363 = fract((_6020 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6372 = _6363 + float3(dot(_6363, _6363.yxz + float3(19.1900005340576171875)));
                    float _6374 = _6372.x;
                    float _6376 = _6372.y;
                    float _6379 = _6372.z;
                    float3 _6406 = fract((_6020 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6415 = _6406 + float3(dot(_6406, _6406.yxz + float3(19.1900005340576171875)));
                    float _6417 = _6415.x;
                    float _6419 = _6415.y;
                    float _6422 = _6415.z;
                    float _6100 = mix(mix(mix(dot(_6023, float3(-1.0) + (fract(float3((_6116 + _6118) * _6121, (_6116 + _6121) * _6118, (_6118 + _6121) * _6116)) * 2.0)), dot(_6023 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6159 + _6161) * _6164, (_6159 + _6164) * _6161, (_6161 + _6164) * _6159)) * 2.0)), _6045), mix(dot(_6023 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6202 + _6204) * _6207, (_6202 + _6207) * _6204, (_6204 + _6207) * _6202)) * 2.0)), dot(_6023 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6245 + _6247) * _6250, (_6245 + _6250) * _6247, (_6247 + _6250) * _6245)) * 2.0)), _6045), _6063), mix(mix(dot(_6023 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6288 + _6290) * _6293, (_6288 + _6293) * _6290, (_6290 + _6293) * _6288)) * 2.0)), dot(_6023 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6331 + _6333) * _6336, (_6331 + _6336) * _6333, (_6333 + _6336) * _6331)) * 2.0)), _6045), mix(dot(_6023 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6374 + _6376) * _6379, (_6374 + _6379) * _6376, (_6376 + _6379) * _6374)) * 2.0)), dot(_6023 - float3(1.0), float3(-1.0) + (fract(float3((_6417 + _6419) * _6422, (_6417 + _6422) * _6419, (_6419 + _6422) * _6417)) * 2.0)), _6045), _6063), _6031.y);
                    _15897 = _15846 + fast::max(float3(0.0), ((_4329 + _15846) * _5949) * fast::clamp(powr(1.019999980926513671875 - abs(_6100), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6467 = (_999._m7 & 112) != int(0u);
                bool _6471 = (_999._m7 & 8) != int(0u);
                bool _6474 = _999._m14 != 0;
                float3 _15899;
                float3 _15900;
                _15900 = _15897;
                _15899 = _15843;
                float3 _16651;
                float3 _16652;
                float _16797;
                float _16028;
                for (int _15898 = 0; _15898 < _325._m27; _16028 = _16797, _15900 = _16652, _15899 = _16651, _15898++)
                {
                    float3 _6494 = fast::normalize(_325._m2 * float4(_325._m29[_15898]._m0.xyz, 0.0)).xyz;
                    float _6498 = dot(_6494, _15830);
                    float _15996;
                    if ((_6467 || _6471) || _6474)
                    {
                        _15996 = abs(_6498);
                    }
                    else
                    {
                        _15996 = fast::max(0.0, _6498);
                    }
                    if (_15996 <= 0.0)
                    {
                        _16797 = _16028;
                        _16652 = _15900;
                        _16651 = _15899;
                        continue;
                    }
                    float _16041;
                    if (_325._m29[_15898]._m5 > 0.0)
                    {
                        float _6613 = mix(1.0, _1594.sample(_1594Smplr, (((_3297._m0.xy + (_325._m41.xy * (_325._m41.z - _3297._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15898]._m5 * fast::clamp(1.0 - ((_3297._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        if (_6613 <= 0.0)
                        {
                            _16797 = _16028;
                            _16652 = _15900;
                            _16651 = _15899;
                            continue;
                        }
                        _16041 = _6613;
                    }
                    else
                    {
                        _16041 = 1.0;
                    }
                    float _16023;
                    do
                    {
                        if (_325._m29[_15898]._m3 == 0)
                        {
                            _16023 = 1.0;
                            break;
                        }
                        float2 _6665 = float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy);
                        bool _16015;
                        float _16024;
                        int _15999 = 0;
                        for (;;)
                        {
                            if (_15999 < _325._m29[_15898]._m3)
                            {
                                int _6748 = _15999 / 4;
                                int _6750 = spvSMod(_15999, 4);
                                float4 _6766 = _325._m29[_15898]._m7[_15999] * float4(_3297._m0 + (_4275 * _325._m29[_15898]._m2[_6748][_6750]), 1.0);
                                float _6769 = _6766.x * 0.5;
                                float _6770 = _6769 + 0.5;
                                float _6773 = _6766.y * 0.5;
                                float _6774 = 0.5 - _6773;
                                float _6776 = _6766.z;
                                float3 _6777 = float3(_6770, _6774, _6776);
                                float _6793 = _6665.x * 2.0;
                                float _6794 = fast::min(fast::min(_6770, _6774), fast::min(0.5 - _6769, _6773 + 0.5)) - _6793;
                                if ((isunordered(_6794, 0.0) || _6794 < 0.0))
                                {
                                    _15999++;
                                    continue;
                                }
                                float _6842 = float(_325._m29[_15898]._m4 + _15999);
                                int _16000;
                                float _16001;
                                _16001 = 0.0;
                                _16000 = -1;
                                float _16022;
                                for (; _16000 <= 1; _16001 = _16022, _16000++)
                                {
                                    _16022 = _16001;
                                    for (int _16020 = -1; _16020 <= 1; )
                                    {
                                        float4 _6869 = float4(_6777.xy + (float2(float(_16000), float(_16020)) * _6665), _6842, _6776);
                                        _16022 += _1709.sample_compare(_1709Smplr, _6869.xy, uint(rint(_6869.z)), _6776);
                                        _16020++;
                                        continue;
                                    }
                                }
                                float _6883 = _16001 * 0.111111111938953399658203125;
                                int _6814 = _15999 + 1;
                                bool _6820 = _325._m29[_15898]._m6 > 0.0;
                                float _16002;
                                if ((_6814 == _325._m29[_15898]._m3) && _6820)
                                {
                                    _16002 = mix(1.0, _6883, fast::clamp(_6794 / _325._m29[_15898]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16002 = _6883;
                                }
                                float _6690 = _6794 * 10.0;
                                bool _6692 = _6690 < 1.0;
                                bool _6699;
                                if (_6692)
                                {
                                    _6699 = _6814 < _325._m29[_15898]._m3;
                                }
                                else
                                {
                                    _6699 = _6692;
                                }
                                float _16012;
                                if (_6699)
                                {
                                    float4 _6908 = _325._m29[_15898]._m7[_6814] * float4(_3297._m0 + (_4275 * _325._m29[_15898]._m2[_6814 / 4][spvSMod(_6814, 4)]), 1.0);
                                    float _6911 = _6908.x * 0.5;
                                    float _6912 = _6911 + 0.5;
                                    float _6915 = _6908.y * 0.5;
                                    float _6916 = 0.5 - _6915;
                                    float _6918 = _6908.z;
                                    float3 _6919 = float3(_6912, _6916, _6918);
                                    float _6936 = fast::min(fast::min(_6912, _6916), fast::min(0.5 - _6911, _6915 + 0.5)) - _6793;
                                    float _16013;
                                    if (_6936 >= 0.0)
                                    {
                                        float _6984 = float(_325._m29[_15898]._m4 + _6814);
                                        int _16007;
                                        float _16008;
                                        _16008 = 0.0;
                                        _16007 = -1;
                                        float _16019;
                                        for (; _16007 <= 1; _16008 = _16019, _16007++)
                                        {
                                            _16019 = _16008;
                                            for (int _16017 = -1; _16017 <= 1; )
                                            {
                                                float4 _7011 = float4(_6919.xy + (float2(float(_16007), float(_16017)) * _6665), _6984, _6918);
                                                _16019 += _1709.sample_compare(_1709Smplr, _7011.xy, uint(rint(_7011.z)), _6918);
                                                _16017++;
                                                continue;
                                            }
                                        }
                                        float _7025 = _16008 * 0.111111111938953399658203125;
                                        float _16009;
                                        if (((_15999 + 2) == _325._m29[_15898]._m3) && _6820)
                                        {
                                            _16009 = mix(1.0, _7025, fast::clamp(_6936 / _325._m29[_15898]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16009 = _7025;
                                        }
                                        _16013 = mix(_16009, _16002, _6690);
                                    }
                                    else
                                    {
                                        float _16014;
                                        if (_6820)
                                        {
                                            _16014 = mix(1.0, _16002, _6690);
                                        }
                                        else
                                        {
                                            _16014 = _16002;
                                        }
                                        _16013 = _16014;
                                    }
                                    _16012 = _16013;
                                }
                                else
                                {
                                    _16012 = _16002;
                                }
                                _16024 = _16012;
                                _16015 = true;
                                break;
                            }
                            else
                            {
                                _16024 = _16028;
                                _16015 = false;
                                break;
                            }
                        }
                        if (_16015)
                        {
                            _16023 = _16024;
                            break;
                        }
                        _16023 = 1.0;
                        break;
                    } while(false);
                    float _6540 = _16041 * _16023;
                    if (_6540 <= 0.0)
                    {
                        _16797 = _16023;
                        _16652 = _15900;
                        _16651 = _15899;
                        continue;
                    }
                    float3 _7045 = (_325._m29[_15898]._m1.xyz * _325._m29[_15898]._m1.w) * _325._m13;
                    float3 _7058 = powr(fast::max(mix(float3(dot(_7045, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7045, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _16797 = _16023;
                    _16652 = _15900 + ((_7058 * _15996) * _6540);
                    _16651 = _15899 + (((_7058 * _6540) * _14429.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6494 + _3302), _15830)), _15829.w));
                }
                _15907 = _15899;
                _15902 = _15900;
                _15901 = _4329;
            }
            else
            {
                _15907 = float3(0.0);
                _15902 = float3(0.0);
                _15901 = float3(0.0);
            }
            float3 _15916;
            float3 _15917;
            float3 _15918;
            if (_3878 > 0.0)
            {
                float3 _3916 = float3(_3878);
                bool _7110;
                if (_3317)
                {
                    _7110 = (_999._m7 & 120) == 0;
                }
                else
                {
                    _7110 = _3317;
                }
                float3 _7113 = fast::normalize(_3297._m1);
                float3 _15904;
                _15904 = float3(0.0);
                float3 _16653;
                for (int _15903 = 0; _15903 < _325._m27; _15904 = _16653, _15903++)
                {
                    float _7126 = dot(_325._m29[_15903]._m0.xyz, _7113);
                    float _15974;
                    if (_7110)
                    {
                        _15974 = fast::max(0.0, _7126);
                    }
                    else
                    {
                        _15974 = abs(_7126);
                    }
                    if (_15974 <= 0.0)
                    {
                        _16653 = _15904;
                        continue;
                    }
                    float _15976;
                    if (_325._m29[_15903]._m5 > 0.0)
                    {
                        _15976 = mix(1.0, _1594.sample(_1594Smplr, (((_3297._m0.xy + (_325._m41.xy * (_325._m41.z - _3297._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15903]._m5 * fast::clamp(1.0 - ((_3297._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _15976 = 1.0;
                    }
                    float _15989;
                    if (_15976 > 0.0)
                    {
                        float _15979;
                        do
                        {
                            int _7242 = _325._m29[_15903]._m3 - 1;
                            if (_7242 < 0)
                            {
                                _15979 = 1.0;
                                break;
                            }
                            float4 _7323 = _325._m29[_15903]._m7[_7242] * float4(_3297._m0 + (_7113 * _325._m29[_15903]._m2[_7242 / 4][spvSMod(_7242, 4)]), 1.0);
                            float _7326 = _7323.x * 0.5;
                            float _7327 = _7326 + 0.5;
                            float _7330 = _7323.y * 0.5;
                            float _7331 = 0.5 - _7330;
                            float _7333 = _7323.z;
                            float _7351 = fast::min(fast::min(_7327, _7331), fast::min(0.5 - _7326, _7330 + 0.5)) - ((float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7351, 0.0) || _7351 < 0.0))
                            {
                                _15979 = 1.0;
                                break;
                            }
                            float4 _7278 = float4(_7327, _7331, float(_325._m29[_15903]._m4 + _7242), _7333);
                            float _7280 = _1709.sample_compare(_1709Smplr, _7278.xy, uint(rint(_7278.z)), _7333);
                            float _15978;
                            if (_325._m29[_15903]._m6 > 0.0)
                            {
                                _15978 = mix(1.0, _7280, fast::clamp(_7351 / _325._m29[_15903]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _15978 = _7280;
                            }
                            _15979 = _15978;
                            break;
                        } while(false);
                        _15989 = _15976 * _15979;
                    }
                    else
                    {
                        _15989 = _15976;
                    }
                    float3 _7373 = (_325._m29[_15903]._m1.xyz * _325._m29[_15903]._m1.w) * _325._m13;
                    _16653 = _15904 + ((powr(fast::max(mix(float3(dot(_7373, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7373, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15974) * _15989);
                }
                _15918 = mix(_15901, _3297._m9, _3916);
                _15917 = mix(_15902, _3297._m10 + _15904, _3916);
                _15916 = _15907 * (1.0 - _3878);
            }
            else
            {
                _15918 = _15901;
                _15917 = _15902;
                _15916 = _15907;
            }
            float4 _3437 = out.m_3291;
            float3 _7407 = powr(fast::max((powr(fast::max(_3437.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15918 * (1.0 - (in.m_3239 * _325._m16))) + _15917)) + _15916, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3291.x = _7407.x;
            out.m_3291.y = _7407.y;
            out.m_3291.z = _7407.z;
            float4 _3450 = out.m_3291;
            float _7415 = _325._m6.w * _325._m34;
            float3 _7489 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
            float3 _7490 = -_7489;
            float _7442 = _7490.z;
            float _7446 = fast::min(_7442, _3297._m0.z);
            float _7450 = fast::max(_7442, _3297._m0.z);
            float _7453 = _7450 - _7446;
            float _15965;
            if (_7453 > 1.0)
            {
                _15965 = ((fast::min(_7450, _325._m35) - fast::min(_7446, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_7446, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_7450, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _7453;
            }
            else
            {
                _15965 = exp((-fast::max((0.5 * (_7446 + _7450)) - _325._m35, 0.0)) / _325._m37);
            }
            float3 _3463 = mix(_3450.xyz, _325._m6.xyz, float3(_7415 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3307 * mix(_15965, 1.0, _325._m36))));
            out.m_3291.x = _3463.x;
            out.m_3291.y = _3463.y;
            out.m_3291.z = _3463.z;
            float _15970;
            do
            {
                if (_325._m6.w <= 0.0)
                {
                    _15970 = 0.0;
                    break;
                }
                float _15966;
                do
                {
                    if (_325._m28.y <= 0.0)
                    {
                        _15966 = 0.0;
                        break;
                    }
                    _15966 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_7490, _3297._m0));
                    break;
                } while(false);
                float _15969;
                do
                {
                    if (_325._m7.w <= 0.0)
                    {
                        _15969 = 0.0;
                        break;
                    }
                    float _15968;
                    _15968 = 0.0;
                    for (int _15967 = 0; _15967 < 16; )
                    {
                        float2 _7657 = mix(_7490.xy, _3297._m0.xy, float2((float(_15967) + 0.5) * 0.0625));
                        float2 _7668 = fast::min(_7657 - _325._m8.xy, _325._m8.zw - _7657);
                        _15968 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_7668.x, _7668.y)));
                        _15967++;
                        continue;
                    }
                    _15969 = 1.0 - exp(-(((_15968 * 0.375) * distance(_7490.xy, _3297._m0.xy)) / _325._m7.w));
                    break;
                } while(false);
                _15970 = _325._m6.w * fast::max(_15966, _15969);
                break;
            } while(false);
            if (_15970 > 0.0)
            {
                float4 _3479 = out.m_3291;
                float3 _7708 = fast::normalize(_3297._m0 + _7489);
                float4 _7742 = _898.sample(_898Smplr, float3(-_7708.x, _7708.yz));
                float _7765 = fast::max(dot(_7708, _325._m31.xyz), 0.0);
                float _7769 = 1.0 - abs(_7708.z);
                float _15972;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _15972 = 0.0;
                        break;
                    }
                    float3 _7824 = fast::normalize(_7708);
                    float _7826 = _7824.z;
                    float _15971;
                    if (_7826 > 0.0)
                    {
                        _15971 = fast::clamp((fast::max(_325._m35 - _7442, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_7442, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_7826 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15971 = 1.0;
                    }
                    _15972 = (_7415 * (1.0 - smoothstep(0.0, _325._m7.z, _7826))) * mix(_15971, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _3487 = mix(_3479.xyz, mix((_7742.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_7765 * _7765) * _7765) * _7765) * _7769) * _7769) + (0.5 * powr(_7765, 64.0)))), _325._m6.xyz, float3(fast::max(_15972, _325._m6.w * _325._m30.w))), float3(_15970));
                out.m_3291.x = _3487.x;
                out.m_3291.y = _3487.y;
                out.m_3291.z = _3487.z;
            }
        }
        else
        {
            float4 _14979;
            if ((_999._m14 & 33554432) == 33554432)
            {
                float3 _7956 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _7957 = -_7956;
                float3 _7912 = fast::normalize(_3297._m0 + _7956);
                float3 _7917 = faceforward(fast::normalize(_3297._m1), _7912, _3297._m1);
                float _7922 = fast::clamp(1.0 + dot(_7917, _7912), 0.0, 1.0);
                float3 _7925 = reflect(_7912, _7917);
                float4 _7973 = _898.sample(_898Smplr, float3(-_7925.x, _7925.yz));
                float _7996 = fast::max(dot(_7925, _325._m31.xyz), 0.0);
                float _8000 = 1.0 - abs(_7925.z);
                float _14978;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _14978 = 0.0;
                        break;
                    }
                    float3 _8055 = fast::normalize(_7925);
                    float _8057 = _8055.z;
                    float _14977;
                    if (_8057 > 0.0)
                    {
                        float _8061 = _7957.z;
                        _14977 = fast::clamp((fast::max(_325._m35 - _8061, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_8061, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_8057 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14977 = 1.0;
                    }
                    _14978 = ((_325._m6.w * _325._m34) * (1.0 - smoothstep(0.0, _325._m7.z, _8057))) * mix(_14977, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _7984 = mix((_7973.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_7996 * _7996) * _7996) * _7996) * _8000) * _8000) + (0.5 * powr(_7996, 64.0)))), _325._m6.xyz, float3(fast::max(_14978, _325._m6.w * _325._m30.w)));
                _14979 = float4(_7984, mix(0.07999999821186065673828125, 1.0, (((_7922 * _7922) * _7922) * _7922) * _7922)) * _3297._m8;
            }
            else
            {
                float4 _14976;
                do
                {
                    if ((_999._m14 & 2048) == 2048)
                    {
                        _14976 = mix(_1114.sample(_1114Smplr, _3297._m6), _1118.sample(_1118Smplr, _3297._m6), float4(_999._m21));
                        break;
                    }
                    _14976 = _1114.sample(_1114Smplr, _3297._m6);
                    break;
                } while(false);
                _14979 = _14976 * _3297._m8;
            }
            float4 _14982;
            if (_325._m26 == 2)
            {
                float3 _14980;
                do
                {
                    int3 _8219 = clamp(int3(floor(((_3297._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _8246 = (((((_8219.z * int(_325._m5._m3.y)) + _8219.y) * int(_325._m5._m3.x)) + _8219.x) * 2) + 1;
                    if (_1327._m0[_8246] < 3)
                    {
                        _14980 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_8246] < 6)
                        {
                            _14980 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1327._m0[_8246] < 9)
                            {
                                _14980 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14980 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8168 = _14980 * (0.5 + dot(_14979.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14682 = _14979;
                _14682.x = _8168.x;
                _14682.y = _8168.y;
                _14682.z = _8168.z;
                _14982 = _14682;
            }
            else
            {
                _14982 = _14979;
            }
            out.m_3291 = _14982;
            if ((_999._m14 & 65536) == 65536)
            {
                float _8283 = fast::clamp((_3307 - _325._m17) * 0.0078125, 0.0, 1.0);
                float3 _15182;
                float3 _15183;
                float3 _15188;
                if (_8283 < 1.0)
                {
                    float4 _15110;
                    float3 _15111;
                    if ((_999._m14 & 131072) == 131072)
                    {
                        _15111 = fast::normalize(_3297._m3);
                        _15110 = float4(_14982.xyz, powr(1.0 + _999._m11, 4.0));
                    }
                    else
                    {
                        float3 _8415 = float3(_3297._m6, 1.0);
                        float3 _8426 = float3(_999._m9, _999._m9, 1.0);
                        float3 _8450 = float3(_3297._m6, 2.0);
                        float4 _8451 = _975.sample(_975Smplr, _8450.xy, uint(rint(_8450.z)));
                        float2 _8483;
                        _8483.x = _975.calculate_clamped_lod(_975Smplr, _3297._m6);
                        _8483.y = _975.calculate_unclamped_lod(_975Smplr, _3297._m6);
                        float _8505 = powr(1.0 + (_999._m11 * _8451.w), 4.0);
                        _15111 = fast::normalize(float3x3(_3297._m4, _3297._m5, _3297._m3) * (((_975.sample(_975Smplr, _8415.xy, uint(rint(_8415.z))).xyz * 2.0) - float3(1.0)) * _8426));
                        _15110 = float4(_8451.xyz * _999._m10, _8505 * fast::min(1.0 / (1.0 + (_8505 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8415.xy, uint(rint(_8415.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8426), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8505 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8415.xy, uint(rint(_8415.z)), level(fast::max(1.0, _8483.x))).xyz * 2.0) - float3(1.0)) * _8426), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8557 = powr(fast::max(_15110.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _14697;
                    _14697.x = _8557.x;
                    _14697.y = _8557.y;
                    _14697.z = _8557.z;
                    float _8565 = fract(sin(dot(_3297._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8295 = sin(_8565);
                    float _8297 = cos(_8565);
                    float3 _8680 = fast::normalize(_3297._m1);
                    float _8701 = 0.5 * _8680.z;
                    float4 _8739 = _1416.sample(_1416Smplr, _3297._m7);
                    float4 _8746 = _1416.sample(_1416Smplr, _3297._m7);
                    float _8711 = fast::max(0.25, _8739.y) * (1.0 - (_8746.x * _325._m16));
                    float3 _15113;
                    _15113 = float3(0.0);
                    for (int _15112 = 0; _15112 < _325._m27; )
                    {
                        float3 _8799 = (_325._m29[_15112]._m1.xyz * _325._m29[_15112]._m1.w) * _325._m13;
                        _15113 += (powr(fast::max(mix(float3(dot(_8799, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8799, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15112]._m0.z, 0.0));
                        _15112++;
                        continue;
                    }
                    float3 _8734 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _8680, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _8711, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8701)) + (((_15113 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8711), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8701));
                    float3 _15125;
                    float3 _15128;
                    if (_325._m23 == 0)
                    {
                        int3 _8840 = clamp(int3(floor(((_3297._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                        int _8861 = ((((_8840.z * int(_325._m5._m3.y)) + _8840.y) * int(_325._m5._m3.x)) + _8840.x) * 2;
                        int _8867 = _8861 + 1;
                        float3 _15126;
                        float3 _15129;
                        _15129 = float3(0.0);
                        _15126 = float3(0.0);
                        float3 _15747;
                        float3 _15748;
                        for (int _15114 = 0; _15114 < _1327._m0[_8867]; _15129 = _15748, _15126 = _15747, _15114++)
                        {
                            int _8610 = _1327._m0[_8861] + _15114;
                            do
                            {
                                float3 _8904 = _2791._m1[_1344._m0[_8610]]._m0.xyz - _3297._m0;
                                float _8913 = fast::clamp(1.0 - (length(_8904) / _2791._m1[_1344._m0[_8610]]._m0.w), 0.0, 1.0);
                                if (_8913 <= 0.0)
                                {
                                    _15748 = _15129;
                                    _15747 = _15126;
                                    break;
                                }
                                float3 _8927 = fast::normalize(_325._m2 * float4(_8904, 0.0)).xyz;
                                float _8942 = dot(_8927, _15111);
                                float _15595;
                                if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                                {
                                    _15595 = abs(_8942);
                                }
                                else
                                {
                                    _15595 = fast::max(0.0, _8942);
                                }
                                if ((_8913 * _15595) <= 0.0)
                                {
                                    _15748 = _15129;
                                    _15747 = _15126;
                                    break;
                                }
                                float3 _9014 = (_2791._m1[_1344._m0[_8610]]._m1.xyz * _2791._m1[_1344._m0[_8610]]._m1.w) * _325._m13;
                                float3 _9027 = powr(fast::max(mix(float3(dot(_9014, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9014, float3(_325._m14)) * _8913, float3(0.0)), float3(2.2000000476837158203125));
                                float _15653;
                                do
                                {
                                    if (_2791._m1[_1344._m0[_8610]]._m2.x < 0.0)
                                    {
                                        _15653 = 1.0;
                                        break;
                                    }
                                    float2 _9090 = float2(int2(_2139.get_width(), _2139.get_height()));
                                    float2 _9097 = _2791._m1[_1344._m0[_8610]]._m2 / _9090;
                                    float3 _9107 = _3297._m0 - _2791._m1[_1344._m0[_8610]]._m0.xyz;
                                    float _9119 = ((_2791._m1[_1344._m0[_8610]]._m0.w * 3.0) * (length(_9107) / _2791._m1[_1344._m0[_8610]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9141 = (_3297._m0 + ((_3297._m1 * _9119) * (1.0 - fast::max(dot(_3297._m1, fast::normalize(-_9107)), 0.0)))) - _2791._m1[_1344._m0[_8610]]._m0.xyz;
                                    float _9147 = length(_9141) / _2791._m1[_1344._m0[_8610]]._m0.w;
                                    float3 _9278 = abs(_9141);
                                    float _9280 = _9278.x;
                                    float _9282 = _9278.y;
                                    bool _9283 = _9280 >= _9282;
                                    bool _9291;
                                    if (_9283)
                                    {
                                        _9291 = _9280 >= _9278.z;
                                    }
                                    else
                                    {
                                        _9291 = _9283;
                                    }
                                    int _15598;
                                    if (_9291)
                                    {
                                        _15598 = (_9141.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9317 = _9282 >= _9280;
                                        bool _9325;
                                        if (_9317)
                                        {
                                            _9325 = _9282 >= _9278.z;
                                        }
                                        else
                                        {
                                            _9325 = _9317;
                                        }
                                        int _15600;
                                        if (_9325)
                                        {
                                            _15600 = (_9141.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15600 = (_9141.z > 0.0) ? 4 : 5;
                                        }
                                        _15598 = _15600;
                                    }
                                    float3 _15603;
                                    float3 _15608;
                                    if (_15598 == 0)
                                    {
                                        _15608 = float3(0.0, -1.0, 0.0);
                                        _15603 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15604;
                                        float3 _15609;
                                        if (_15598 == 1)
                                        {
                                            _15609 = float3(0.0, -1.0, 0.0);
                                            _15604 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15605;
                                            float3 _15610;
                                            if (_15598 == 2)
                                            {
                                                _15610 = float3(0.0, 0.0, 1.0);
                                                _15605 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9389 = _15598 == 3;
                                                float3 _15606;
                                                if (_9389)
                                                {
                                                    _15606 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15606 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15598 == 4));
                                                }
                                                _15610 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9389));
                                                _15605 = _15606;
                                            }
                                            _15609 = _15610;
                                            _15604 = _15605;
                                        }
                                        _15608 = _15609;
                                        _15603 = _15604;
                                    }
                                    float2 _9159 = float2(0.5) / _9090;
                                    float2 _9162 = _9097 + _9159;
                                    float2 _9168 = (_9097 + float2(0.03125)) - _9159;
                                    float _9175 = _8913 * fast::clamp(1.0 - (_3307 * 0.00048828125), 0.0, 1.0);
                                    int _15613;
                                    if (_9175 > 0.300000011920928955078125)
                                    {
                                        _15613 = 1;
                                    }
                                    else
                                    {
                                        _15613 = (_9175 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9188 = max(1, (_325._m18 / _15613));
                                    float _15615;
                                    _15615 = 0.0;
                                    float _9262;
                                    for (int _15614 = 0; _15614 < _9188; _15615 = _9262, _15614++)
                                    {
                                        float3 _9234 = _9141 + (((_15603 * ((_8297 * _2406[_15614].x) - (_8295 * _2406[_15614].y))) - (_15608 * ((_8295 * _2406[_15614].x) + (_8297 * _2406[_15614].y)))) * _9119);
                                        float3 _9406 = abs(_9234);
                                        float _9408 = _9406.x;
                                        float _9410 = _9406.y;
                                        bool _9411 = _9408 >= _9410;
                                        bool _9419;
                                        if (_9411)
                                        {
                                            _9419 = _9408 >= _9406.z;
                                        }
                                        else
                                        {
                                            _9419 = _9411;
                                        }
                                        float _15616;
                                        float _15621;
                                        float _15626;
                                        int _15631;
                                        if (_9419)
                                        {
                                            bool _9425 = _9234.x > 0.0;
                                            float _15617;
                                            if (_9425)
                                            {
                                                _15617 = -_9234.z;
                                            }
                                            else
                                            {
                                                _15617 = _9234.z;
                                            }
                                            _15631 = _9425 ? 0 : 1;
                                            _15626 = _9408;
                                            _15621 = -_9234.y;
                                            _15616 = _15617;
                                        }
                                        else
                                        {
                                            bool _9445 = _9410 >= _9408;
                                            bool _9453;
                                            if (_9445)
                                            {
                                                _9453 = _9410 >= _9406.z;
                                            }
                                            else
                                            {
                                                _9453 = _9445;
                                            }
                                            float _15618;
                                            float _15623;
                                            float _15628;
                                            int _15633;
                                            if (_9453)
                                            {
                                                bool _9459 = _9234.y > 0.0;
                                                float _15624;
                                                if (_9459)
                                                {
                                                    _15624 = _9234.z;
                                                }
                                                else
                                                {
                                                    _15624 = -_9234.z;
                                                }
                                                _15633 = _9459 ? 2 : 3;
                                                _15628 = _9410;
                                                _15623 = _15624;
                                                _15618 = _9234.x;
                                            }
                                            else
                                            {
                                                bool _9477 = _9234.z > 0.0;
                                                float _15620;
                                                if (_9477)
                                                {
                                                    _15620 = _9234.x;
                                                }
                                                else
                                                {
                                                    _15620 = -_9234.x;
                                                }
                                                _15633 = _9477 ? 4 : 5;
                                                _15628 = _9406.z;
                                                _15623 = -_9234.y;
                                                _15618 = _15620;
                                            }
                                            _15631 = _15633;
                                            _15626 = _15628;
                                            _15621 = _15623;
                                            _15616 = _15618;
                                        }
                                        float2 _9502 = (float2(_15616, _15621) / float2(2.0 * _15626)) + float2(0.5);
                                        _9502.y = 1.0 - _9502.y;
                                        float3 _9258 = float3(fast::clamp(_9097 + (_9502 * float2(0.03125)), _9162, _9168), _9147);
                                        float _15636;
                                        do
                                        {
                                            if (_15631 == 0)
                                            {
                                                _15636 = _2139.sample_compare(_2139Smplr, _9258.xy, _9147);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15631 == 1)
                                                {
                                                    _15636 = _2150.sample_compare(_2150Smplr, _9258.xy, _9147);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15631 == 2)
                                                    {
                                                        _15636 = _2161.sample_compare(_2161Smplr, _9258.xy, _9147);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15631 == 3)
                                                        {
                                                            _15636 = _2172.sample_compare(_2172Smplr, _9258.xy, _9147);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15631 == 4)
                                                            {
                                                                _15636 = _2183.sample_compare(_2183Smplr, _9258.xy, _9147);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15636 = _2190.sample_compare(_2190Smplr, _9258.xy, _9147);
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
                                        _9262 = _15615 + _15636;
                                    }
                                    _15653 = _15615 / float(_9188);
                                    break;
                                } while(false);
                                if (_15653 <= 0.0)
                                {
                                    _15748 = _15129;
                                    _15747 = _15126;
                                    break;
                                }
                                _15748 = _15129 + ((_9027 * _15595) * _15653);
                                _15747 = _15126 + (((_9027 * _15653) * _14697.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8927 + _3302), _15111)), _15110.w));
                                break;
                            } while(false);
                        }
                        _15128 = _15129;
                        _15125 = _15126;
                    }
                    else
                    {
                        _15128 = float3(0.0);
                        _15125 = float3(0.0);
                    }
                    float3 _15124;
                    float3 _15127;
                    _15127 = _15128;
                    _15124 = _15125;
                    spvUnsafeArray<uint4, 4> _8578;
                    float3 _16473;
                    float3 _16474;
                    for (int _15115 = 0; _15115 < _2821._m0; _15127 = _16474, _15124 = _16473, _15115++)
                    {
                        _8578[0] = _2828._m0[0u];
                        _8578[1] = _2828._m0[1u];
                        _8578[2] = _2828._m0[2u];
                        _8578[3] = _2828._m0[3u];
                        if ((_8578[_15115 >> 7][(_15115 >> 5) & 3] & (1u << uint(_15115 & 31))) != 0u)
                        {
                            float3 _15567;
                            float3 _15568;
                            do
                            {
                                float3 _9628 = _2821._m1[_15115]._m0.xyz - _3297._m0;
                                float _9637 = fast::clamp(1.0 - (length(_9628) / _2821._m1[_15115]._m0.w), 0.0, 1.0);
                                if (_9637 <= 0.0)
                                {
                                    _15568 = _15127;
                                    _15567 = _15124;
                                    break;
                                }
                                float3 _9651 = fast::normalize(_325._m2 * float4(_9628, 0.0)).xyz;
                                float _9666 = dot(_9651, _15111);
                                float _15415;
                                if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                                {
                                    _15415 = abs(_9666);
                                }
                                else
                                {
                                    _15415 = fast::max(0.0, _9666);
                                }
                                if ((_9637 * _15415) <= 0.0)
                                {
                                    _15568 = _15127;
                                    _15567 = _15124;
                                    break;
                                }
                                float3 _9738 = (_2821._m1[_15115]._m1.xyz * _2821._m1[_15115]._m1.w) * _325._m13;
                                float3 _9751 = powr(fast::max(mix(float3(dot(_9738, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9738, float3(_325._m14)) * _9637, float3(0.0)), float3(2.2000000476837158203125));
                                float _15473;
                                do
                                {
                                    if (_2821._m1[_15115]._m2.x < 0.0)
                                    {
                                        _15473 = 1.0;
                                        break;
                                    }
                                    float2 _9814 = float2(int2(_2139.get_width(), _2139.get_height()));
                                    float2 _9821 = _2821._m1[_15115]._m2 / _9814;
                                    float3 _9831 = _3297._m0 - _2821._m1[_15115]._m0.xyz;
                                    float _9843 = ((_2821._m1[_15115]._m0.w * 3.0) * (length(_9831) / _2821._m1[_15115]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9865 = (_3297._m0 + ((_3297._m1 * _9843) * (1.0 - fast::max(dot(_3297._m1, fast::normalize(-_9831)), 0.0)))) - _2821._m1[_15115]._m0.xyz;
                                    float _9871 = length(_9865) / _2821._m1[_15115]._m0.w;
                                    float3 _10002 = abs(_9865);
                                    float _10004 = _10002.x;
                                    float _10006 = _10002.y;
                                    bool _10007 = _10004 >= _10006;
                                    bool _10015;
                                    if (_10007)
                                    {
                                        _10015 = _10004 >= _10002.z;
                                    }
                                    else
                                    {
                                        _10015 = _10007;
                                    }
                                    int _15418;
                                    if (_10015)
                                    {
                                        _15418 = (_9865.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10041 = _10006 >= _10004;
                                        bool _10049;
                                        if (_10041)
                                        {
                                            _10049 = _10006 >= _10002.z;
                                        }
                                        else
                                        {
                                            _10049 = _10041;
                                        }
                                        int _15420;
                                        if (_10049)
                                        {
                                            _15420 = (_9865.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15420 = (_9865.z > 0.0) ? 4 : 5;
                                        }
                                        _15418 = _15420;
                                    }
                                    float3 _15423;
                                    float3 _15428;
                                    if (_15418 == 0)
                                    {
                                        _15428 = float3(0.0, -1.0, 0.0);
                                        _15423 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15424;
                                        float3 _15429;
                                        if (_15418 == 1)
                                        {
                                            _15429 = float3(0.0, -1.0, 0.0);
                                            _15424 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15425;
                                            float3 _15430;
                                            if (_15418 == 2)
                                            {
                                                _15430 = float3(0.0, 0.0, 1.0);
                                                _15425 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10113 = _15418 == 3;
                                                float3 _15426;
                                                if (_10113)
                                                {
                                                    _15426 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15426 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15418 == 4));
                                                }
                                                _15430 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10113));
                                                _15425 = _15426;
                                            }
                                            _15429 = _15430;
                                            _15424 = _15425;
                                        }
                                        _15428 = _15429;
                                        _15423 = _15424;
                                    }
                                    float2 _9883 = float2(0.5) / _9814;
                                    float2 _9886 = _9821 + _9883;
                                    float2 _9892 = (_9821 + float2(0.03125)) - _9883;
                                    float _9899 = _9637 * fast::clamp(1.0 - (_3307 * 0.00048828125), 0.0, 1.0);
                                    int _15433;
                                    if (_9899 > 0.300000011920928955078125)
                                    {
                                        _15433 = 1;
                                    }
                                    else
                                    {
                                        _15433 = (_9899 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9912 = max(1, (_325._m18 / _15433));
                                    float _15435;
                                    _15435 = 0.0;
                                    float _9986;
                                    for (int _15434 = 0; _15434 < _9912; _15435 = _9986, _15434++)
                                    {
                                        float3 _9958 = _9865 + (((_15423 * ((_8297 * _2406[_15434].x) - (_8295 * _2406[_15434].y))) - (_15428 * ((_8295 * _2406[_15434].x) + (_8297 * _2406[_15434].y)))) * _9843);
                                        float3 _10130 = abs(_9958);
                                        float _10132 = _10130.x;
                                        float _10134 = _10130.y;
                                        bool _10135 = _10132 >= _10134;
                                        bool _10143;
                                        if (_10135)
                                        {
                                            _10143 = _10132 >= _10130.z;
                                        }
                                        else
                                        {
                                            _10143 = _10135;
                                        }
                                        float _15436;
                                        float _15441;
                                        float _15446;
                                        int _15451;
                                        if (_10143)
                                        {
                                            bool _10149 = _9958.x > 0.0;
                                            float _15437;
                                            if (_10149)
                                            {
                                                _15437 = -_9958.z;
                                            }
                                            else
                                            {
                                                _15437 = _9958.z;
                                            }
                                            _15451 = _10149 ? 0 : 1;
                                            _15446 = _10132;
                                            _15441 = -_9958.y;
                                            _15436 = _15437;
                                        }
                                        else
                                        {
                                            bool _10169 = _10134 >= _10132;
                                            bool _10177;
                                            if (_10169)
                                            {
                                                _10177 = _10134 >= _10130.z;
                                            }
                                            else
                                            {
                                                _10177 = _10169;
                                            }
                                            float _15438;
                                            float _15443;
                                            float _15448;
                                            int _15453;
                                            if (_10177)
                                            {
                                                bool _10183 = _9958.y > 0.0;
                                                float _15444;
                                                if (_10183)
                                                {
                                                    _15444 = _9958.z;
                                                }
                                                else
                                                {
                                                    _15444 = -_9958.z;
                                                }
                                                _15453 = _10183 ? 2 : 3;
                                                _15448 = _10134;
                                                _15443 = _15444;
                                                _15438 = _9958.x;
                                            }
                                            else
                                            {
                                                bool _10201 = _9958.z > 0.0;
                                                float _15440;
                                                if (_10201)
                                                {
                                                    _15440 = _9958.x;
                                                }
                                                else
                                                {
                                                    _15440 = -_9958.x;
                                                }
                                                _15453 = _10201 ? 4 : 5;
                                                _15448 = _10130.z;
                                                _15443 = -_9958.y;
                                                _15438 = _15440;
                                            }
                                            _15451 = _15453;
                                            _15446 = _15448;
                                            _15441 = _15443;
                                            _15436 = _15438;
                                        }
                                        float2 _10226 = (float2(_15436, _15441) / float2(2.0 * _15446)) + float2(0.5);
                                        _10226.y = 1.0 - _10226.y;
                                        float3 _9982 = float3(fast::clamp(_9821 + (_10226 * float2(0.03125)), _9886, _9892), _9871);
                                        float _15456;
                                        do
                                        {
                                            if (_15451 == 0)
                                            {
                                                _15456 = _2139.sample_compare(_2139Smplr, _9982.xy, _9871);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15451 == 1)
                                                {
                                                    _15456 = _2150.sample_compare(_2150Smplr, _9982.xy, _9871);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15451 == 2)
                                                    {
                                                        _15456 = _2161.sample_compare(_2161Smplr, _9982.xy, _9871);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15451 == 3)
                                                        {
                                                            _15456 = _2172.sample_compare(_2172Smplr, _9982.xy, _9871);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15451 == 4)
                                                            {
                                                                _15456 = _2183.sample_compare(_2183Smplr, _9982.xy, _9871);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15456 = _2190.sample_compare(_2190Smplr, _9982.xy, _9871);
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
                                        _9986 = _15435 + _15456;
                                    }
                                    _15473 = _15435 / float(_9912);
                                    break;
                                } while(false);
                                if (_15473 <= 0.0)
                                {
                                    _15568 = _15127;
                                    _15567 = _15124;
                                    break;
                                }
                                _15568 = _15127 + ((_9751 * _15415) * _15473);
                                _15567 = _15124 + (((_9751 * _15473) * _14697.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9651 + _3302), _15111)), _15110.w));
                                break;
                            } while(false);
                            _16474 = _15568;
                            _16473 = _15567;
                        }
                        else
                        {
                            _16474 = _15127;
                            _16473 = _15124;
                        }
                    }
                    float3 _15178;
                    do
                    {
                        float4 _10402 = _1401.sample(_1401Smplr, _3297._m7);
                        float3 _10410 = ((_10402.xyz * 2.0) - float3(1.0)) * _325._m15;
                        float _10328 = length(_10410);
                        if (_10328 == 0.0)
                        {
                            _15178 = _15127;
                            break;
                        }
                        float _10354 = _10328 * ((dot(_3297._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _10410)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10354 == 0.0)
                        {
                            _15178 = _15127;
                            break;
                        }
                        float3 _10370 = (_3297._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                        float3 _10425 = floor(_10370);
                        float3 _10428 = _10370 - _10425;
                        float3 _10436 = (_10428 * _10428) * (float3(3.0) - (_10428 * 2.0));
                        float3 _10510 = fract(_10425 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10519 = _10510 + float3(dot(_10510, _10510.yxz + float3(19.1900005340576171875)));
                        float _10521 = _10519.x;
                        float _10523 = _10519.y;
                        float _10526 = _10519.z;
                        float3 _10553 = fract((_10425 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10562 = _10553 + float3(dot(_10553, _10553.yxz + float3(19.1900005340576171875)));
                        float _10564 = _10562.x;
                        float _10566 = _10562.y;
                        float _10569 = _10562.z;
                        float _10450 = _10436.x;
                        float3 _10596 = fract((_10425 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10605 = _10596 + float3(dot(_10596, _10596.yxz + float3(19.1900005340576171875)));
                        float _10607 = _10605.x;
                        float _10609 = _10605.y;
                        float _10612 = _10605.z;
                        float3 _10639 = fract((_10425 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10648 = _10639 + float3(dot(_10639, _10639.yxz + float3(19.1900005340576171875)));
                        float _10650 = _10648.x;
                        float _10652 = _10648.y;
                        float _10655 = _10648.z;
                        float _10468 = _10436.z;
                        float3 _10682 = fract((_10425 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10691 = _10682 + float3(dot(_10682, _10682.yxz + float3(19.1900005340576171875)));
                        float _10693 = _10691.x;
                        float _10695 = _10691.y;
                        float _10698 = _10691.z;
                        float3 _10725 = fract((_10425 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10734 = _10725 + float3(dot(_10725, _10725.yxz + float3(19.1900005340576171875)));
                        float _10736 = _10734.x;
                        float _10738 = _10734.y;
                        float _10741 = _10734.z;
                        float3 _10768 = fract((_10425 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10777 = _10768 + float3(dot(_10768, _10768.yxz + float3(19.1900005340576171875)));
                        float _10779 = _10777.x;
                        float _10781 = _10777.y;
                        float _10784 = _10777.z;
                        float3 _10811 = fract((_10425 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10820 = _10811 + float3(dot(_10811, _10811.yxz + float3(19.1900005340576171875)));
                        float _10822 = _10820.x;
                        float _10824 = _10820.y;
                        float _10827 = _10820.z;
                        float _10505 = mix(mix(mix(dot(_10428, float3(-1.0) + (fract(float3((_10521 + _10523) * _10526, (_10521 + _10526) * _10523, (_10523 + _10526) * _10521)) * 2.0)), dot(_10428 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10564 + _10566) * _10569, (_10564 + _10569) * _10566, (_10566 + _10569) * _10564)) * 2.0)), _10450), mix(dot(_10428 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10607 + _10609) * _10612, (_10607 + _10612) * _10609, (_10609 + _10612) * _10607)) * 2.0)), dot(_10428 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10650 + _10652) * _10655, (_10650 + _10655) * _10652, (_10652 + _10655) * _10650)) * 2.0)), _10450), _10468), mix(mix(dot(_10428 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10693 + _10695) * _10698, (_10693 + _10698) * _10695, (_10695 + _10698) * _10693)) * 2.0)), dot(_10428 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10736 + _10738) * _10741, (_10736 + _10741) * _10738, (_10738 + _10741) * _10736)) * 2.0)), _10450), mix(dot(_10428 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10779 + _10781) * _10784, (_10779 + _10784) * _10781, (_10781 + _10784) * _10779)) * 2.0)), dot(_10428 - float3(1.0), float3(-1.0) + (fract(float3((_10822 + _10824) * _10827, (_10822 + _10827) * _10824, (_10824 + _10827) * _10822)) * 2.0)), _10450), _10468), _10436.y);
                        _15178 = _15127 + fast::max(float3(0.0), ((_8734 + _15127) * _10354) * fast::clamp(powr(1.019999980926513671875 - abs(_10505), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _10872 = (_999._m7 & 112) != int(0u);
                    bool _10876 = (_999._m7 & 8) != int(0u);
                    bool _10879 = _999._m14 != 0;
                    float3 _15180;
                    float3 _15181;
                    _15181 = _15178;
                    _15180 = _15124;
                    float3 _16487;
                    float3 _16488;
                    float _16633;
                    float _15328;
                    for (int _15179 = 0; _15179 < _325._m27; _15328 = _16633, _15181 = _16488, _15180 = _16487, _15179++)
                    {
                        float3 _10899 = fast::normalize(_325._m2 * float4(_325._m29[_15179]._m0.xyz, 0.0)).xyz;
                        float _10903 = dot(_10899, _15111);
                        float _15296;
                        if ((_10872 || _10876) || _10879)
                        {
                            _15296 = abs(_10903);
                        }
                        else
                        {
                            _15296 = fast::max(0.0, _10903);
                        }
                        if (_15296 <= 0.0)
                        {
                            _16633 = _15328;
                            _16488 = _15181;
                            _16487 = _15180;
                            continue;
                        }
                        float _15344;
                        if (_325._m29[_15179]._m5 > 0.0)
                        {
                            float _11018 = mix(1.0, _1594.sample(_1594Smplr, (((_3297._m0.xy + (_325._m41.xy * (_325._m41.z - _3297._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15179]._m5 * fast::clamp(1.0 - ((_3297._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                            if (_11018 <= 0.0)
                            {
                                _16633 = _15328;
                                _16488 = _15181;
                                _16487 = _15180;
                                continue;
                            }
                            _15344 = _11018;
                        }
                        else
                        {
                            _15344 = 1.0;
                        }
                        float _15323;
                        do
                        {
                            if (_325._m29[_15179]._m3 == 0)
                            {
                                _15323 = 1.0;
                                break;
                            }
                            float2 _11070 = float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy);
                            bool _15315;
                            float _15324;
                            int _15299 = 0;
                            for (;;)
                            {
                                if (_15299 < _325._m29[_15179]._m3)
                                {
                                    int _11153 = _15299 / 4;
                                    int _11155 = spvSMod(_15299, 4);
                                    float4 _11171 = _325._m29[_15179]._m7[_15299] * float4(_3297._m0 + (_8680 * _325._m29[_15179]._m2[_11153][_11155]), 1.0);
                                    float _11174 = _11171.x * 0.5;
                                    float _11175 = _11174 + 0.5;
                                    float _11178 = _11171.y * 0.5;
                                    float _11179 = 0.5 - _11178;
                                    float _11181 = _11171.z;
                                    float3 _11182 = float3(_11175, _11179, _11181);
                                    float _11198 = _11070.x * 2.0;
                                    float _11199 = fast::min(fast::min(_11175, _11179), fast::min(0.5 - _11174, _11178 + 0.5)) - _11198;
                                    if ((isunordered(_11199, 0.0) || _11199 < 0.0))
                                    {
                                        _15299++;
                                        continue;
                                    }
                                    float _11247 = float(_325._m29[_15179]._m4 + _15299);
                                    int _15300;
                                    float _15301;
                                    _15301 = 0.0;
                                    _15300 = -1;
                                    float _15322;
                                    for (; _15300 <= 1; _15301 = _15322, _15300++)
                                    {
                                        _15322 = _15301;
                                        for (int _15320 = -1; _15320 <= 1; )
                                        {
                                            float4 _11274 = float4(_11182.xy + (float2(float(_15300), float(_15320)) * _11070), _11247, _11181);
                                            _15322 += _1709.sample_compare(_1709Smplr, _11274.xy, uint(rint(_11274.z)), _11181);
                                            _15320++;
                                            continue;
                                        }
                                    }
                                    float _11288 = _15301 * 0.111111111938953399658203125;
                                    int _11219 = _15299 + 1;
                                    bool _11225 = _325._m29[_15179]._m6 > 0.0;
                                    float _15302;
                                    if ((_11219 == _325._m29[_15179]._m3) && _11225)
                                    {
                                        _15302 = mix(1.0, _11288, fast::clamp(_11199 / _325._m29[_15179]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15302 = _11288;
                                    }
                                    float _11095 = _11199 * 10.0;
                                    bool _11097 = _11095 < 1.0;
                                    bool _11104;
                                    if (_11097)
                                    {
                                        _11104 = _11219 < _325._m29[_15179]._m3;
                                    }
                                    else
                                    {
                                        _11104 = _11097;
                                    }
                                    float _15312;
                                    if (_11104)
                                    {
                                        float4 _11313 = _325._m29[_15179]._m7[_11219] * float4(_3297._m0 + (_8680 * _325._m29[_15179]._m2[_11219 / 4][spvSMod(_11219, 4)]), 1.0);
                                        float _11316 = _11313.x * 0.5;
                                        float _11317 = _11316 + 0.5;
                                        float _11320 = _11313.y * 0.5;
                                        float _11321 = 0.5 - _11320;
                                        float _11323 = _11313.z;
                                        float3 _11324 = float3(_11317, _11321, _11323);
                                        float _11341 = fast::min(fast::min(_11317, _11321), fast::min(0.5 - _11316, _11320 + 0.5)) - _11198;
                                        float _15313;
                                        if (_11341 >= 0.0)
                                        {
                                            float _11389 = float(_325._m29[_15179]._m4 + _11219);
                                            int _15307;
                                            float _15308;
                                            _15308 = 0.0;
                                            _15307 = -1;
                                            float _15319;
                                            for (; _15307 <= 1; _15308 = _15319, _15307++)
                                            {
                                                _15319 = _15308;
                                                for (int _15317 = -1; _15317 <= 1; )
                                                {
                                                    float4 _11416 = float4(_11324.xy + (float2(float(_15307), float(_15317)) * _11070), _11389, _11323);
                                                    _15319 += _1709.sample_compare(_1709Smplr, _11416.xy, uint(rint(_11416.z)), _11323);
                                                    _15317++;
                                                    continue;
                                                }
                                            }
                                            float _11430 = _15308 * 0.111111111938953399658203125;
                                            float _15309;
                                            if (((_15299 + 2) == _325._m29[_15179]._m3) && _11225)
                                            {
                                                _15309 = mix(1.0, _11430, fast::clamp(_11341 / _325._m29[_15179]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15309 = _11430;
                                            }
                                            _15313 = mix(_15309, _15302, _11095);
                                        }
                                        else
                                        {
                                            float _15314;
                                            if (_11225)
                                            {
                                                _15314 = mix(1.0, _15302, _11095);
                                            }
                                            else
                                            {
                                                _15314 = _15302;
                                            }
                                            _15313 = _15314;
                                        }
                                        _15312 = _15313;
                                    }
                                    else
                                    {
                                        _15312 = _15302;
                                    }
                                    _15324 = _15312;
                                    _15315 = true;
                                    break;
                                }
                                else
                                {
                                    _15324 = _15328;
                                    _15315 = false;
                                    break;
                                }
                            }
                            if (_15315)
                            {
                                _15323 = _15324;
                                break;
                            }
                            _15323 = 1.0;
                            break;
                        } while(false);
                        float _10945 = _15344 * _15323;
                        if (_10945 <= 0.0)
                        {
                            _16633 = _15323;
                            _16488 = _15181;
                            _16487 = _15180;
                            continue;
                        }
                        float3 _11450 = (_325._m29[_15179]._m1.xyz * _325._m29[_15179]._m1.w) * _325._m13;
                        float3 _11463 = powr(fast::max(mix(float3(dot(_11450, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11450, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _16633 = _15323;
                        _16488 = _15181 + ((_11463 * _15296) * _10945);
                        _16487 = _15180 + (((_11463 * _10945) * _14697.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10899 + _3302), _15111)), _15110.w));
                    }
                    _15188 = _15180;
                    _15183 = _15181;
                    _15182 = _8734;
                }
                else
                {
                    _15188 = float3(0.0);
                    _15183 = float3(0.0);
                    _15182 = float3(0.0);
                }
                float3 _15197;
                float3 _15198;
                float3 _15199;
                if (_8283 > 0.0)
                {
                    float3 _8321 = float3(_8283);
                    bool _11515;
                    if (_3317)
                    {
                        _11515 = (_999._m7 & 120) == 0;
                    }
                    else
                    {
                        _11515 = _3317;
                    }
                    float3 _11518 = fast::normalize(_3297._m1);
                    float3 _15185;
                    _15185 = float3(0.0);
                    float3 _16489;
                    for (int _15184 = 0; _15184 < _325._m27; _15185 = _16489, _15184++)
                    {
                        float _11531 = dot(_325._m29[_15184]._m0.xyz, _11518);
                        float _15274;
                        if (_11515)
                        {
                            _15274 = fast::max(0.0, _11531);
                        }
                        else
                        {
                            _15274 = abs(_11531);
                        }
                        if (_15274 <= 0.0)
                        {
                            _16489 = _15185;
                            continue;
                        }
                        float _15276;
                        if (_325._m29[_15184]._m5 > 0.0)
                        {
                            _15276 = mix(1.0, _1594.sample(_1594Smplr, (((_3297._m0.xy + (_325._m41.xy * (_325._m41.z - _3297._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15184]._m5 * fast::clamp(1.0 - ((_3297._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15276 = 1.0;
                        }
                        float _15289;
                        if (_15276 > 0.0)
                        {
                            float _15279;
                            do
                            {
                                int _11647 = _325._m29[_15184]._m3 - 1;
                                if (_11647 < 0)
                                {
                                    _15279 = 1.0;
                                    break;
                                }
                                float4 _11728 = _325._m29[_15184]._m7[_11647] * float4(_3297._m0 + (_11518 * _325._m29[_15184]._m2[_11647 / 4][spvSMod(_11647, 4)]), 1.0);
                                float _11731 = _11728.x * 0.5;
                                float _11732 = _11731 + 0.5;
                                float _11735 = _11728.y * 0.5;
                                float _11736 = 0.5 - _11735;
                                float _11738 = _11728.z;
                                float _11756 = fast::min(fast::min(_11732, _11736), fast::min(0.5 - _11731, _11735 + 0.5)) - ((float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_11756, 0.0) || _11756 < 0.0))
                                {
                                    _15279 = 1.0;
                                    break;
                                }
                                float4 _11683 = float4(_11732, _11736, float(_325._m29[_15184]._m4 + _11647), _11738);
                                float _11685 = _1709.sample_compare(_1709Smplr, _11683.xy, uint(rint(_11683.z)), _11738);
                                float _15278;
                                if (_325._m29[_15184]._m6 > 0.0)
                                {
                                    _15278 = mix(1.0, _11685, fast::clamp(_11756 / _325._m29[_15184]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15278 = _11685;
                                }
                                _15279 = _15278;
                                break;
                            } while(false);
                            _15289 = _15276 * _15279;
                        }
                        else
                        {
                            _15289 = _15276;
                        }
                        float3 _11778 = (_325._m29[_15184]._m1.xyz * _325._m29[_15184]._m1.w) * _325._m13;
                        _16489 = _15185 + ((powr(fast::max(mix(float3(dot(_11778, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11778, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15274) * _15289);
                    }
                    _15199 = mix(_15182, _3297._m9, _8321);
                    _15198 = mix(_15183, _3297._m10 + _15185, _8321);
                    _15197 = _15188 * (1.0 - _8283);
                }
                else
                {
                    _15199 = _15182;
                    _15198 = _15183;
                    _15197 = _15188;
                }
                float4 _3573 = out.m_3291;
                float3 _11812 = powr(fast::max((powr(fast::max(_3573.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15199 * (1.0 - (in.m_3239 * _325._m16))) + _15198, float3(_999._m19))) + (_15197 * _999._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3291.x = _11812.x;
                out.m_3291.y = _11812.y;
                out.m_3291.z = _11812.z;
            }
            if ((_999._m14 & 262144) == 262144)
            {
                float4 _3599 = out.m_3291;
                float3 _3601 = _3599.xyz + (_14982.xyz * _999._m20);
                out.m_3291.x = _3601.x;
                out.m_3291.y = _3601.y;
                out.m_3291.z = _3601.z;
            }
            float4 _3609 = out.m_3291;
            float4 _15272;
            do
            {
                float _11945 = _325._m6.w * _325._m34;
                float3 _12019 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _12020 = -_12019;
                float _11972 = _12020.z;
                float _11976 = fast::min(_11972, _3297._m0.z);
                float _11980 = fast::max(_11972, _3297._m0.z);
                float _11983 = _11980 - _11976;
                float _15249;
                if (_11983 > 1.0)
                {
                    _15249 = ((fast::min(_11980, _325._m35) - fast::min(_11976, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_11976, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_11980, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _11983;
                }
                else
                {
                    _15249 = exp((-fast::max((0.5 * (_11976 + _11980)) - _325._m35, 0.0)) / _325._m37);
                }
                float _11959 = _11945 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3307 * mix(_15249, 1.0, _325._m36));
                float _15254;
                do
                {
                    if (_325._m6.w <= 0.0)
                    {
                        _15254 = 0.0;
                        break;
                    }
                    float _15250;
                    do
                    {
                        if (_325._m28.y <= 0.0)
                        {
                            _15250 = 0.0;
                            break;
                        }
                        _15250 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_12020, _3297._m0));
                        break;
                    } while(false);
                    float _15253;
                    do
                    {
                        if (_325._m7.w <= 0.0)
                        {
                            _15253 = 0.0;
                            break;
                        }
                        float _15252;
                        _15252 = 0.0;
                        for (int _15251 = 0; _15251 < 16; )
                        {
                            float2 _12187 = mix(_12020.xy, _3297._m0.xy, float2((float(_15251) + 0.5) * 0.0625));
                            float2 _12198 = fast::min(_12187 - _325._m8.xy, _325._m8.zw - _12187);
                            _15252 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_12198.x, _12198.y)));
                            _15251++;
                            continue;
                        }
                        _15253 = 1.0 - exp(-(((_15252 * 0.375) * distance(_12020.xy, _3297._m0.xy)) / _325._m7.w));
                        break;
                    } while(false);
                    _15254 = _325._m6.w * fast::max(_15250, _15253);
                    break;
                } while(false);
                float _15261;
                if ((_999._m14 & 16777216) == 16777216)
                {
                    _15261 = 1.0 - smoothstep(_999._m24, _999._m25, _3307);
                }
                else
                {
                    _15261 = 1.0;
                }
                if ((_999._m14 & 67108864) == 67108864)
                {
                    float3 _11854 = mix(_3609.xyz, _325._m6.xyz, float3(_11959));
                    float4 _14933;
                    _14933.x = _11854.x;
                    _14933.y = _11854.y;
                    _14933.z = _11854.z;
                    float3 _12238 = fast::normalize(_3297._m0 + _12019);
                    float4 _12272 = _898.sample(_898Smplr, float3(-_12238.x, _12238.yz));
                    float _12295 = fast::max(dot(_12238, _325._m31.xyz), 0.0);
                    float _12299 = 1.0 - abs(_12238.z);
                    float _15267;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15267 = 0.0;
                            break;
                        }
                        float3 _12354 = fast::normalize(_12238);
                        float _12356 = _12354.z;
                        float _15266;
                        if (_12356 > 0.0)
                        {
                            _15266 = fast::clamp((fast::max(_325._m35 - _11972, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11972, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12356 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15266 = 1.0;
                        }
                        _15267 = (_11945 * (1.0 - smoothstep(0.0, _325._m7.z, _12356))) * mix(_15266, 1.0, _325._m36);
                        break;
                    } while(false);
                    _15272 = float4(mix(_14933.xyz, mix((_12272.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12295 * _12295) * _12295) * _12295) * _12299) * _12299) + (0.5 * powr(_12295, 64.0)))), _325._m6.xyz, float3(fast::max(_15267, _325._m6.w * _325._m30.w))), float3(_15254)), _3609.w * _15261);
                    break;
                }
                float4 _15273;
                if (_999._m26 < 0.0)
                {
                    if (_15261 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _11895 = mix(_3609.xyz, _325._m6.xyz, float3(_11959));
                    float4 _14955 = _3609;
                    _14955.x = _11895.x;
                    _14955.y = _11895.y;
                    _14955.z = _11895.z;
                    float3 _12439 = fast::normalize(_3297._m0 + _12019);
                    float4 _12473 = _898.sample(_898Smplr, float3(-_12439.x, _12439.yz));
                    float _12496 = fast::max(dot(_12439, _325._m31.xyz), 0.0);
                    float _12500 = 1.0 - abs(_12439.z);
                    float _15263;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15263 = 0.0;
                            break;
                        }
                        float3 _12555 = fast::normalize(_12439);
                        float _12557 = _12555.z;
                        float _15262;
                        if (_12557 > 0.0)
                        {
                            _15262 = fast::clamp((fast::max(_325._m35 - _11972, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11972, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12557 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15262 = 1.0;
                        }
                        _15263 = (_11945 * (1.0 - smoothstep(0.0, _325._m7.z, _12557))) * mix(_15262, 1.0, _325._m36);
                        break;
                    } while(false);
                    float3 _11908 = mix(_14955.xyz, mix((_12473.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12496 * _12496) * _12496) * _12496) * _12500) * _12500) + (0.5 * powr(_12496, 64.0)))), _325._m6.xyz, float3(fast::max(_15263, _325._m6.w * _325._m30.w))), float3(_15254));
                    float4 _14968 = _14955;
                    _14968.x = _11908.x;
                    _14968.y = _11908.y;
                    _14968.z = _11908.z;
                    _15273 = _14968;
                }
                else
                {
                    _15273 = mix(float4(_999._m26, _999._m26, _999._m26, _999._m27), _3609, float4(((1.0 - _11959) * (1.0 - _15254)) * _15261));
                }
                _15272 = _15273;
                break;
            } while(false);
            out.m_3291 = _15272;
        }
        if (_325._m26 == 1)
        {
            float3 _15973;
            do
            {
                int3 _12684 = clamp(int3(floor(((_3297._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                int _12711 = (((((_12684.z * int(_325._m5._m3.y)) + _12684.y) * int(_325._m5._m3.x)) + _12684.x) * 2) + 1;
                if (_1327._m0[_12711] < 3)
                {
                    _15973 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1327._m0[_12711] < 6)
                    {
                        _15973 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_12711] < 9)
                        {
                            _15973 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _15973 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3291.x = _15973.x;
            out.m_3291.y = _15973.y;
            out.m_3291.z = _15973.z;
        }
        break;
    } while(false);
    return out;
}


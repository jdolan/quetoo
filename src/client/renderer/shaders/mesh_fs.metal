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

struct _250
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

struct _312
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _317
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

struct _319
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _312 _m5;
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
    _317 _m29[2];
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

struct _983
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

struct _1306
{
    int _m0[1];
};

struct _1323
{
    int _m0[1];
};

struct _2768
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2770
{
    int _m0;
    _2768 _m1[1];
};

struct _2800
{
    int _m0;
    _2768 _m1[1];
};

struct _2807
{
    uint4 _m0[4];
    float _m1;
};

constant float _14925 = {};
constant float4 _16804 = {};

constant spvUnsafeArray<float2, 16> _2387 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3242 [[color(0)]];
    float m_3231 [[color(1)]];
};

struct main0_in
{
    float3 m_3248_m0 [[user(locn0)]];
    float3 m_3248_m1 [[user(locn1)]];
    float3 m_3248_m2 [[user(locn2)]];
    float3 m_3248_m3 [[user(locn3)]];
    float3 m_3248_m4 [[user(locn4)]];
    float3 m_3248_m5 [[user(locn5)]];
    float2 m_3248_m6 [[user(locn6)]];
    float3 m_3248_m7 [[user(locn7)]];
    float4 m_3248_m8 [[user(locn8)]];
    float3 m_3248_m9 [[user(locn9)]];
    float3 m_3248_m10 [[user(locn10)]];
    float m_3248_m11 [[user(locn11)]];
    float m_3220 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _319& _321 [[buffer(0)]], constant _2807& _2809 [[buffer(1)]], constant _983& _985 [[buffer(2)]], const device _2770& _2772 [[buffer(3)]], const device _2800& _2802 [[buffer(4)]], const device _1306& _1308 [[buffer(5)]], const device _1323& _1325 [[buffer(6)]], texture2d_array<float> _960 [[texture(0)]], depth2d<float> _2120 [[texture(1)]], depth2d<float> _2131 [[texture(2)]], depth2d<float> _2142 [[texture(3)]], depth2d<float> _2153 [[texture(4)]], depth2d<float> _2164 [[texture(5)]], depth2d<float> _2171 [[texture(6)]], texture3d<float> _1382 [[texture(7)]], texture3d<float> _1397 [[texture(8)]], texturecube<float> _883 [[texture(9)]], texture2d<float> _1100 [[texture(10)]], texture2d<float> _1104 [[texture(11)]], depth2d_array<float> _1690 [[texture(12)]], texture2d<float> _1575 [[texture(13)]], sampler _960Smplr [[sampler(0)]], sampler _2120Smplr [[sampler(1)]], sampler _2131Smplr [[sampler(2)]], sampler _2142Smplr [[sampler(3)]], sampler _2153Smplr [[sampler(4)]], sampler _2164Smplr [[sampler(5)]], sampler _2171Smplr [[sampler(6)]], sampler _1382Smplr [[sampler(7)]], sampler _1397Smplr [[sampler(8)]], sampler _883Smplr [[sampler(9)]], sampler _1100Smplr [[sampler(10)]], sampler _1104Smplr [[sampler(11)]], sampler _1690Smplr [[sampler(12)]], sampler _1575Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _250 _3248 = {};
    _3248._m0 = in.m_3248_m0;
    _3248._m1 = in.m_3248_m1;
    _3248._m2 = in.m_3248_m2;
    _3248._m3 = in.m_3248_m3;
    _3248._m4 = in.m_3248_m4;
    _3248._m5 = in.m_3248_m5;
    _3248._m6 = in.m_3248_m6;
    _3248._m7 = in.m_3248_m7;
    _3248._m8 = in.m_3248_m8;
    _3248._m9 = in.m_3248_m9;
    _3248._m10 = in.m_3248_m10;
    _3248._m11 = in.m_3248_m11;
    do
    {
        out.m_3231 = gl_FragCoord.z;
        if (_321._m25 != 0)
        {
            out.m_3242 = float4(1.0);
            break;
        }
        float3 _3253 = fast::normalize(-_3248._m2);
        float _3258 = length(_3248._m2);
        bool _3268 = _985._m14 == 0;
        if (_3268)
        {
            float3 _3670 = float3(_3248._m6, 0.0);
            float4 _3671 = _960.sample(_960Smplr, _3670.xy, uint(rint(_3670.z)));
            float4 _15678;
            do
            {
                if (int3(_960.get_width(), _960.get_height(), _960.get_array_size()).z < 4)
                {
                    _15678 = float4(0.0);
                    break;
                }
                float3 _3688 = float3(_3248._m6, 3.0);
                _15678 = _960.sample(_960Smplr, _3688.xy, uint(rint(_3688.z)));
                break;
            } while(false);
            float3 _3288 = _3671.xyz * (1.0 - _15678.w);
            _3671.x = _3288.x;
            _3671.y = _3288.y;
            _3671.z = _3288.z;
            float3 _3307 = _3671.xyz + ((_985._m33[0] * _15678.x).xyz * _15678.w);
            float4 _14321 = _3671;
            _14321.x = _3307.x;
            _14321.y = _3307.y;
            _14321.z = _3307.z;
            float3 _3326 = _14321.xyz + ((_985._m33[1] * _15678.y).xyz * _15678.w);
            float4 _14329 = _14321;
            _14329.x = _3326.x;
            _14329.y = _3326.y;
            _14329.z = _3326.z;
            float3 _3345 = _14329.xyz + ((_985._m33[2] * _15678.z).xyz * _15678.w);
            float4 _14337 = _14329;
            _14337.x = _3345.x;
            _14337.y = _3345.y;
            _14337.z = _3345.z;
            float4 _15682;
            if (_321._m26 == 2)
            {
                float3 _15680;
                do
                {
                    int3 _3751 = clamp(int3(floor(((_3248._m0 - _321._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_321._m5._m3.xyz) - int3(1));
                    int _3778 = (((((_3751.z * int(_321._m5._m3.y)) + _3751.y) * int(_321._m5._m3.x)) + _3751.x) * 2) + 1;
                    if (_1308._m0[_3778] < 3)
                    {
                        _15680 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1308._m0[_3778] < 6)
                        {
                            _15680 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1308._m0[_3778] < 9)
                            {
                                _15680 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15680 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3700 = _15680 * (0.5 + dot(_14337.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14346 = _14337;
                _14346.x = _3700.x;
                _14346.y = _3700.y;
                _14346.z = _3700.z;
                _15682 = _14346;
            }
            else
            {
                _15682 = _14337;
            }
            out.m_3242 = _15682 * _3248._m8;
            float _3815 = fast::clamp((_3258 - _321._m17) * 0.0078125, 0.0, 1.0);
            float3 _15803;
            float3 _15804;
            float3 _15809;
            if (_3815 < 1.0)
            {
                float4 _15731;
                float3 _15732;
                if ((_985._m14 & 131072) == 131072)
                {
                    _15732 = fast::normalize(_3248._m3);
                    _15731 = float4(_15682.xyz, powr(1.0 + _985._m11, 4.0));
                }
                else
                {
                    float3 _3947 = float3(_3248._m6, 1.0);
                    float3 _3958 = float3(_985._m9, _985._m9, 1.0);
                    float3 _3982 = float3(_3248._m6, 2.0);
                    float4 _3983 = _960.sample(_960Smplr, _3982.xy, uint(rint(_3982.z)));
                    float2 _4015;
                    _4015.x = _960.calculate_clamped_lod(_960Smplr, _3248._m6);
                    _4015.y = _960.calculate_unclamped_lod(_960Smplr, _3248._m6);
                    float _4037 = powr(1.0 + (_985._m11 * _3983.w), 4.0);
                    _15732 = fast::normalize(float3x3(_3248._m4, _3248._m5, _3248._m3) * (((_960.sample(_960Smplr, _3947.xy, uint(rint(_3947.z))).xyz * 2.0) - float3(1.0)) * _3958));
                    _15731 = float4(_3983.xyz * _985._m10, _4037 * fast::min(1.0 / (1.0 + (_4037 * ((1.0 / fast::clamp(length(((_960.sample(_960Smplr, _3947.xy, uint(rint(_3947.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _3958), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4037 * ((1.0 / fast::clamp(length(((_960.sample(_960Smplr, _3947.xy, uint(rint(_3947.z)), level(fast::max(1.0, _4015.x))).xyz * 2.0) - float3(1.0)) * _3958), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4089 = powr(fast::max(_15731.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14361;
                _14361.x = _4089.x;
                _14361.y = _4089.y;
                _14361.z = _4089.z;
                float _4097 = fract(sin(dot(_3248._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3827 = sin(_4097);
                float _3829 = cos(_4097);
                float3 _4212 = fast::normalize(_3248._m1);
                float _4233 = 0.5 * _4212.z;
                float4 _4271 = _1397.sample(_1397Smplr, _3248._m7);
                float4 _4278 = _1397.sample(_1397Smplr, _3248._m7);
                float _4243 = fast::max(0.25, _4271.y) * (1.0 - (_4278.x * _321._m16));
                float3 _15734;
                _15734 = float3(0.0);
                for (int _15733 = 0; _15733 < _321._m27; )
                {
                    float3 _4331 = (_321._m29[_15733]._m1.xyz * _321._m29[_15733]._m1.w) * _321._m13;
                    _15734 += (powr(fast::max(mix(float3(dot(_4331, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4331, float3(_321._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_321._m29[_15733]._m0.z, 0.0));
                    _15733++;
                    continue;
                }
                float3 _4266 = (powr(fast::max((powr(float3(2.0) + _883.sample(_883Smplr, _4212, level(6.0)).xyz, float3(2.0)) * float3(_321._m12)) * _4243, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4233)) + (((_15734 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4243), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4233));
                float3 _15746;
                float3 _15749;
                if (_321._m23 == 0)
                {
                    int3 _4372 = clamp(int3(floor(((_3248._m0 - _321._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_321._m5._m3.xyz) - int3(1));
                    int _4393 = ((((_4372.z * int(_321._m5._m3.y)) + _4372.y) * int(_321._m5._m3.x)) + _4372.x) * 2;
                    int _4399 = _4393 + 1;
                    float3 _15747;
                    float3 _15750;
                    _15750 = float3(0.0);
                    _15747 = float3(0.0);
                    float3 _16344;
                    float3 _16345;
                    for (int _15735 = 0; _15735 < _1308._m0[_4399]; _15750 = _16345, _15747 = _16344, _15735++)
                    {
                        int _4142 = _1308._m0[_4393] + _15735;
                        do
                        {
                            float3 _4436 = _2772._m1[_1325._m0[_4142]]._m0.xyz - _3248._m0;
                            float _4445 = fast::clamp(1.0 - (length(_4436) / _2772._m1[_1325._m0[_4142]]._m0.w), 0.0, 1.0);
                            if (_4445 <= 0.0)
                            {
                                _16345 = _15750;
                                _16344 = _15747;
                                break;
                            }
                            float3 _4459 = fast::normalize(_321._m2 * float4(_4436, 0.0)).xyz;
                            float _4474 = dot(_4459, _15732);
                            float _16192;
                            if ((((_985._m7 & 112) != int(0u)) || ((_985._m7 & 8) != int(0u))) || (_985._m14 != 0))
                            {
                                _16192 = abs(_4474);
                            }
                            else
                            {
                                _16192 = fast::max(0.0, _4474);
                            }
                            if ((_4445 * _16192) <= 0.0)
                            {
                                _16345 = _15750;
                                _16344 = _15747;
                                break;
                            }
                            float3 _4546 = (_2772._m1[_1325._m0[_4142]]._m1.xyz * _2772._m1[_1325._m0[_4142]]._m1.w) * _321._m13;
                            float3 _4559 = powr(fast::max(mix(float3(dot(_4546, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4546, float3(_321._m14)) * _4445, float3(0.0)), float3(2.2000000476837158203125));
                            float _16250;
                            do
                            {
                                if (_2772._m1[_1325._m0[_4142]]._m2.x < 0.0)
                                {
                                    _16250 = 1.0;
                                    break;
                                }
                                float2 _4622 = float2(int2(_2120.get_width(), _2120.get_height()));
                                float2 _4629 = _2772._m1[_1325._m0[_4142]]._m2 / _4622;
                                float3 _4639 = _3248._m0 - _2772._m1[_1325._m0[_4142]]._m0.xyz;
                                float _4651 = ((_2772._m1[_1325._m0[_4142]]._m0.w * 3.0) * (length(_4639) / _2772._m1[_1325._m0[_4142]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4673 = (_3248._m0 + ((_3248._m1 * _4651) * (1.0 - fast::max(dot(_3248._m1, fast::normalize(-_4639)), 0.0)))) - _2772._m1[_1325._m0[_4142]]._m0.xyz;
                                float _4679 = length(_4673) / _2772._m1[_1325._m0[_4142]]._m0.w;
                                float3 _4810 = abs(_4673);
                                float _4812 = _4810.x;
                                float _4814 = _4810.y;
                                bool _4815 = _4812 >= _4814;
                                bool _4823;
                                if (_4815)
                                {
                                    _4823 = _4812 >= _4810.z;
                                }
                                else
                                {
                                    _4823 = _4815;
                                }
                                int _16195;
                                if (_4823)
                                {
                                    _16195 = (_4673.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4849 = _4814 >= _4812;
                                    bool _4857;
                                    if (_4849)
                                    {
                                        _4857 = _4814 >= _4810.z;
                                    }
                                    else
                                    {
                                        _4857 = _4849;
                                    }
                                    int _16197;
                                    if (_4857)
                                    {
                                        _16197 = (_4673.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16197 = (_4673.z > 0.0) ? 4 : 5;
                                    }
                                    _16195 = _16197;
                                }
                                float3 _16200;
                                float3 _16205;
                                if (_16195 == 0)
                                {
                                    _16205 = float3(0.0, -1.0, 0.0);
                                    _16200 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16201;
                                    float3 _16206;
                                    if (_16195 == 1)
                                    {
                                        _16206 = float3(0.0, -1.0, 0.0);
                                        _16201 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16202;
                                        float3 _16207;
                                        if (_16195 == 2)
                                        {
                                            _16207 = float3(0.0, 0.0, 1.0);
                                            _16202 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4921 = _16195 == 3;
                                            float3 _16203;
                                            if (_4921)
                                            {
                                                _16203 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16203 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16195 == 4));
                                            }
                                            _16207 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4921));
                                            _16202 = _16203;
                                        }
                                        _16206 = _16207;
                                        _16201 = _16202;
                                    }
                                    _16205 = _16206;
                                    _16200 = _16201;
                                }
                                float2 _4691 = float2(0.5) / _4622;
                                float2 _4694 = _4629 + _4691;
                                float2 _4700 = (_4629 + float2(0.03125)) - _4691;
                                float _4707 = _4445 * fast::clamp(1.0 - (_3258 * 0.00048828125), 0.0, 1.0);
                                int _16210;
                                if (_4707 > 0.300000011920928955078125)
                                {
                                    _16210 = 1;
                                }
                                else
                                {
                                    _16210 = (_4707 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4720 = max(1, (_321._m18 / _16210));
                                float _16212;
                                _16212 = 0.0;
                                float _4794;
                                for (int _16211 = 0; _16211 < _4720; _16212 = _4794, _16211++)
                                {
                                    float3 _4766 = _4673 + (((_16200 * ((_3829 * _2387[_16211].x) - (_3827 * _2387[_16211].y))) - (_16205 * ((_3827 * _2387[_16211].x) + (_3829 * _2387[_16211].y)))) * _4651);
                                    float3 _4938 = abs(_4766);
                                    float _4940 = _4938.x;
                                    float _4942 = _4938.y;
                                    bool _4943 = _4940 >= _4942;
                                    bool _4951;
                                    if (_4943)
                                    {
                                        _4951 = _4940 >= _4938.z;
                                    }
                                    else
                                    {
                                        _4951 = _4943;
                                    }
                                    float _16213;
                                    float _16218;
                                    float _16223;
                                    int _16228;
                                    if (_4951)
                                    {
                                        bool _4957 = _4766.x > 0.0;
                                        float _16214;
                                        if (_4957)
                                        {
                                            _16214 = -_4766.z;
                                        }
                                        else
                                        {
                                            _16214 = _4766.z;
                                        }
                                        _16228 = _4957 ? 0 : 1;
                                        _16223 = _4940;
                                        _16218 = -_4766.y;
                                        _16213 = _16214;
                                    }
                                    else
                                    {
                                        bool _4977 = _4942 >= _4940;
                                        bool _4985;
                                        if (_4977)
                                        {
                                            _4985 = _4942 >= _4938.z;
                                        }
                                        else
                                        {
                                            _4985 = _4977;
                                        }
                                        float _16215;
                                        float _16220;
                                        float _16225;
                                        int _16230;
                                        if (_4985)
                                        {
                                            bool _4991 = _4766.y > 0.0;
                                            float _16221;
                                            if (_4991)
                                            {
                                                _16221 = _4766.z;
                                            }
                                            else
                                            {
                                                _16221 = -_4766.z;
                                            }
                                            _16230 = _4991 ? 2 : 3;
                                            _16225 = _4942;
                                            _16220 = _16221;
                                            _16215 = _4766.x;
                                        }
                                        else
                                        {
                                            bool _5009 = _4766.z > 0.0;
                                            float _16217;
                                            if (_5009)
                                            {
                                                _16217 = _4766.x;
                                            }
                                            else
                                            {
                                                _16217 = -_4766.x;
                                            }
                                            _16230 = _5009 ? 4 : 5;
                                            _16225 = _4938.z;
                                            _16220 = -_4766.y;
                                            _16215 = _16217;
                                        }
                                        _16228 = _16230;
                                        _16223 = _16225;
                                        _16218 = _16220;
                                        _16213 = _16215;
                                    }
                                    float2 _5034 = (float2(_16213, _16218) / float2(2.0 * _16223)) + float2(0.5);
                                    _5034.y = 1.0 - _5034.y;
                                    float3 _4790 = float3(fast::clamp(_4629 + (_5034 * float2(0.03125)), _4694, _4700), _4679);
                                    float _16233;
                                    do
                                    {
                                        if (_16228 == 0)
                                        {
                                            _16233 = _2120.sample_compare(_2120Smplr, _4790.xy, _4679);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16228 == 1)
                                            {
                                                _16233 = _2131.sample_compare(_2131Smplr, _4790.xy, _4679);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16228 == 2)
                                                {
                                                    _16233 = _2142.sample_compare(_2142Smplr, _4790.xy, _4679);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16228 == 3)
                                                    {
                                                        _16233 = _2153.sample_compare(_2153Smplr, _4790.xy, _4679);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16228 == 4)
                                                        {
                                                            _16233 = _2164.sample_compare(_2164Smplr, _4790.xy, _4679);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16233 = _2171.sample_compare(_2171Smplr, _4790.xy, _4679);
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
                                    _4794 = _16212 + _16233;
                                }
                                _16250 = _16212 / float(_4720);
                                break;
                            } while(false);
                            if (_16250 <= 0.0)
                            {
                                _16345 = _15750;
                                _16344 = _15747;
                                break;
                            }
                            _16345 = _15750 + ((_4559 * _16192) * _16250);
                            _16344 = _15747 + (((_4559 * _16250) * _14361.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4459 + _3253), _15732)), _15731.w));
                            break;
                        } while(false);
                    }
                    _15749 = _15750;
                    _15746 = _15747;
                }
                else
                {
                    _15749 = float3(0.0);
                    _15746 = float3(0.0);
                }
                float3 _15745;
                float3 _15748;
                _15748 = _15749;
                _15745 = _15746;
                spvUnsafeArray<uint4, 4> _4110;
                float3 _16537;
                float3 _16538;
                for (int _15736 = 0; _15736 < _2802._m0; _15748 = _16538, _15745 = _16537, _15736++)
                {
                    _4110[0] = _2809._m0[0u];
                    _4110[1] = _2809._m0[1u];
                    _4110[2] = _2809._m0[2u];
                    _4110[3] = _2809._m0[3u];
                    if ((_4110[_15736 >> 7][(_15736 >> 5) & 3] & (1u << uint(_15736 & 31))) != 0u)
                    {
                        float3 _16164;
                        float3 _16165;
                        do
                        {
                            float3 _5160 = _2802._m1[_15736]._m0.xyz - _3248._m0;
                            float _5169 = fast::clamp(1.0 - (length(_5160) / _2802._m1[_15736]._m0.w), 0.0, 1.0);
                            if (_5169 <= 0.0)
                            {
                                _16165 = _15748;
                                _16164 = _15745;
                                break;
                            }
                            float3 _5183 = fast::normalize(_321._m2 * float4(_5160, 0.0)).xyz;
                            float _5198 = dot(_5183, _15732);
                            float _16012;
                            if ((((_985._m7 & 112) != int(0u)) || ((_985._m7 & 8) != int(0u))) || (_985._m14 != 0))
                            {
                                _16012 = abs(_5198);
                            }
                            else
                            {
                                _16012 = fast::max(0.0, _5198);
                            }
                            if ((_5169 * _16012) <= 0.0)
                            {
                                _16165 = _15748;
                                _16164 = _15745;
                                break;
                            }
                            float3 _5270 = (_2802._m1[_15736]._m1.xyz * _2802._m1[_15736]._m1.w) * _321._m13;
                            float3 _5283 = powr(fast::max(mix(float3(dot(_5270, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5270, float3(_321._m14)) * _5169, float3(0.0)), float3(2.2000000476837158203125));
                            float _16070;
                            do
                            {
                                if (_2802._m1[_15736]._m2.x < 0.0)
                                {
                                    _16070 = 1.0;
                                    break;
                                }
                                float2 _5346 = float2(int2(_2120.get_width(), _2120.get_height()));
                                float2 _5353 = _2802._m1[_15736]._m2 / _5346;
                                float3 _5363 = _3248._m0 - _2802._m1[_15736]._m0.xyz;
                                float _5375 = ((_2802._m1[_15736]._m0.w * 3.0) * (length(_5363) / _2802._m1[_15736]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5397 = (_3248._m0 + ((_3248._m1 * _5375) * (1.0 - fast::max(dot(_3248._m1, fast::normalize(-_5363)), 0.0)))) - _2802._m1[_15736]._m0.xyz;
                                float _5403 = length(_5397) / _2802._m1[_15736]._m0.w;
                                float3 _5534 = abs(_5397);
                                float _5536 = _5534.x;
                                float _5538 = _5534.y;
                                bool _5539 = _5536 >= _5538;
                                bool _5547;
                                if (_5539)
                                {
                                    _5547 = _5536 >= _5534.z;
                                }
                                else
                                {
                                    _5547 = _5539;
                                }
                                int _16015;
                                if (_5547)
                                {
                                    _16015 = (_5397.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5573 = _5538 >= _5536;
                                    bool _5581;
                                    if (_5573)
                                    {
                                        _5581 = _5538 >= _5534.z;
                                    }
                                    else
                                    {
                                        _5581 = _5573;
                                    }
                                    int _16017;
                                    if (_5581)
                                    {
                                        _16017 = (_5397.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16017 = (_5397.z > 0.0) ? 4 : 5;
                                    }
                                    _16015 = _16017;
                                }
                                float3 _16020;
                                float3 _16025;
                                if (_16015 == 0)
                                {
                                    _16025 = float3(0.0, -1.0, 0.0);
                                    _16020 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16021;
                                    float3 _16026;
                                    if (_16015 == 1)
                                    {
                                        _16026 = float3(0.0, -1.0, 0.0);
                                        _16021 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16022;
                                        float3 _16027;
                                        if (_16015 == 2)
                                        {
                                            _16027 = float3(0.0, 0.0, 1.0);
                                            _16022 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5645 = _16015 == 3;
                                            float3 _16023;
                                            if (_5645)
                                            {
                                                _16023 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16023 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16015 == 4));
                                            }
                                            _16027 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5645));
                                            _16022 = _16023;
                                        }
                                        _16026 = _16027;
                                        _16021 = _16022;
                                    }
                                    _16025 = _16026;
                                    _16020 = _16021;
                                }
                                float2 _5415 = float2(0.5) / _5346;
                                float2 _5418 = _5353 + _5415;
                                float2 _5424 = (_5353 + float2(0.03125)) - _5415;
                                float _5431 = _5169 * fast::clamp(1.0 - (_3258 * 0.00048828125), 0.0, 1.0);
                                int _16030;
                                if (_5431 > 0.300000011920928955078125)
                                {
                                    _16030 = 1;
                                }
                                else
                                {
                                    _16030 = (_5431 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5444 = max(1, (_321._m18 / _16030));
                                float _16032;
                                _16032 = 0.0;
                                float _5518;
                                for (int _16031 = 0; _16031 < _5444; _16032 = _5518, _16031++)
                                {
                                    float3 _5490 = _5397 + (((_16020 * ((_3829 * _2387[_16031].x) - (_3827 * _2387[_16031].y))) - (_16025 * ((_3827 * _2387[_16031].x) + (_3829 * _2387[_16031].y)))) * _5375);
                                    float3 _5662 = abs(_5490);
                                    float _5664 = _5662.x;
                                    float _5666 = _5662.y;
                                    bool _5667 = _5664 >= _5666;
                                    bool _5675;
                                    if (_5667)
                                    {
                                        _5675 = _5664 >= _5662.z;
                                    }
                                    else
                                    {
                                        _5675 = _5667;
                                    }
                                    float _16033;
                                    float _16038;
                                    float _16043;
                                    int _16048;
                                    if (_5675)
                                    {
                                        bool _5681 = _5490.x > 0.0;
                                        float _16034;
                                        if (_5681)
                                        {
                                            _16034 = -_5490.z;
                                        }
                                        else
                                        {
                                            _16034 = _5490.z;
                                        }
                                        _16048 = _5681 ? 0 : 1;
                                        _16043 = _5664;
                                        _16038 = -_5490.y;
                                        _16033 = _16034;
                                    }
                                    else
                                    {
                                        bool _5701 = _5666 >= _5664;
                                        bool _5709;
                                        if (_5701)
                                        {
                                            _5709 = _5666 >= _5662.z;
                                        }
                                        else
                                        {
                                            _5709 = _5701;
                                        }
                                        float _16035;
                                        float _16040;
                                        float _16045;
                                        int _16050;
                                        if (_5709)
                                        {
                                            bool _5715 = _5490.y > 0.0;
                                            float _16041;
                                            if (_5715)
                                            {
                                                _16041 = _5490.z;
                                            }
                                            else
                                            {
                                                _16041 = -_5490.z;
                                            }
                                            _16050 = _5715 ? 2 : 3;
                                            _16045 = _5666;
                                            _16040 = _16041;
                                            _16035 = _5490.x;
                                        }
                                        else
                                        {
                                            bool _5733 = _5490.z > 0.0;
                                            float _16037;
                                            if (_5733)
                                            {
                                                _16037 = _5490.x;
                                            }
                                            else
                                            {
                                                _16037 = -_5490.x;
                                            }
                                            _16050 = _5733 ? 4 : 5;
                                            _16045 = _5662.z;
                                            _16040 = -_5490.y;
                                            _16035 = _16037;
                                        }
                                        _16048 = _16050;
                                        _16043 = _16045;
                                        _16038 = _16040;
                                        _16033 = _16035;
                                    }
                                    float2 _5758 = (float2(_16033, _16038) / float2(2.0 * _16043)) + float2(0.5);
                                    _5758.y = 1.0 - _5758.y;
                                    float3 _5514 = float3(fast::clamp(_5353 + (_5758 * float2(0.03125)), _5418, _5424), _5403);
                                    float _16053;
                                    do
                                    {
                                        if (_16048 == 0)
                                        {
                                            _16053 = _2120.sample_compare(_2120Smplr, _5514.xy, _5403);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16048 == 1)
                                            {
                                                _16053 = _2131.sample_compare(_2131Smplr, _5514.xy, _5403);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16048 == 2)
                                                {
                                                    _16053 = _2142.sample_compare(_2142Smplr, _5514.xy, _5403);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16048 == 3)
                                                    {
                                                        _16053 = _2153.sample_compare(_2153Smplr, _5514.xy, _5403);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16048 == 4)
                                                        {
                                                            _16053 = _2164.sample_compare(_2164Smplr, _5514.xy, _5403);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16053 = _2171.sample_compare(_2171Smplr, _5514.xy, _5403);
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
                                    _5518 = _16032 + _16053;
                                }
                                _16070 = _16032 / float(_5444);
                                break;
                            } while(false);
                            if (_16070 <= 0.0)
                            {
                                _16165 = _15748;
                                _16164 = _15745;
                                break;
                            }
                            _16165 = _15748 + ((_5283 * _16012) * _16070);
                            _16164 = _15745 + (((_5283 * _16070) * _14361.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5183 + _3253), _15732)), _15731.w));
                            break;
                        } while(false);
                        _16538 = _16165;
                        _16537 = _16164;
                    }
                    else
                    {
                        _16538 = _15748;
                        _16537 = _15745;
                    }
                }
                float3 _15799;
                do
                {
                    float4 _5934 = _1382.sample(_1382Smplr, _3248._m7);
                    float3 _5942 = ((_5934.xyz * 2.0) - float3(1.0)) * _321._m15;
                    float _5860 = length(_5942);
                    if (_5860 == 0.0)
                    {
                        _15799 = _15748;
                        break;
                    }
                    float _5886 = _5860 * ((dot(_3248._m3, fast::normalize(float3x3(_321._m2[0].xyz, _321._m2[1].xyz, _321._m2[2].xyz) * _5942)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5886 == 0.0)
                    {
                        _15799 = _15748;
                        break;
                    }
                    float3 _5902 = (_3248._m0 * 0.0500000007450580596923828125) + float3(float(_321._m11) * 0.0005000000237487256526947021484375);
                    float3 _5957 = floor(_5902);
                    float3 _5960 = _5902 - _5957;
                    float3 _5968 = (_5960 * _5960) * (float3(3.0) - (_5960 * 2.0));
                    float3 _6042 = fract(_5957 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6051 = _6042 + float3(dot(_6042, _6042.yxz + float3(19.1900005340576171875)));
                    float _6053 = _6051.x;
                    float _6055 = _6051.y;
                    float _6058 = _6051.z;
                    float3 _6085 = fract((_5957 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6094 = _6085 + float3(dot(_6085, _6085.yxz + float3(19.1900005340576171875)));
                    float _6096 = _6094.x;
                    float _6098 = _6094.y;
                    float _6101 = _6094.z;
                    float _5982 = _5968.x;
                    float3 _6128 = fract((_5957 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6137 = _6128 + float3(dot(_6128, _6128.yxz + float3(19.1900005340576171875)));
                    float _6139 = _6137.x;
                    float _6141 = _6137.y;
                    float _6144 = _6137.z;
                    float3 _6171 = fract((_5957 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6180 = _6171 + float3(dot(_6171, _6171.yxz + float3(19.1900005340576171875)));
                    float _6182 = _6180.x;
                    float _6184 = _6180.y;
                    float _6187 = _6180.z;
                    float _6000 = _5968.z;
                    float3 _6214 = fract((_5957 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6223 = _6214 + float3(dot(_6214, _6214.yxz + float3(19.1900005340576171875)));
                    float _6225 = _6223.x;
                    float _6227 = _6223.y;
                    float _6230 = _6223.z;
                    float3 _6257 = fract((_5957 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6266 = _6257 + float3(dot(_6257, _6257.yxz + float3(19.1900005340576171875)));
                    float _6268 = _6266.x;
                    float _6270 = _6266.y;
                    float _6273 = _6266.z;
                    float3 _6300 = fract((_5957 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6309 = _6300 + float3(dot(_6300, _6300.yxz + float3(19.1900005340576171875)));
                    float _6311 = _6309.x;
                    float _6313 = _6309.y;
                    float _6316 = _6309.z;
                    float3 _6343 = fract((_5957 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6352 = _6343 + float3(dot(_6343, _6343.yxz + float3(19.1900005340576171875)));
                    float _6354 = _6352.x;
                    float _6356 = _6352.y;
                    float _6359 = _6352.z;
                    float _6037 = mix(mix(mix(dot(_5960, float3(-1.0) + (fract(float3((_6053 + _6055) * _6058, (_6053 + _6058) * _6055, (_6055 + _6058) * _6053)) * 2.0)), dot(_5960 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6096 + _6098) * _6101, (_6096 + _6101) * _6098, (_6098 + _6101) * _6096)) * 2.0)), _5982), mix(dot(_5960 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6139 + _6141) * _6144, (_6139 + _6144) * _6141, (_6141 + _6144) * _6139)) * 2.0)), dot(_5960 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6182 + _6184) * _6187, (_6182 + _6187) * _6184, (_6184 + _6187) * _6182)) * 2.0)), _5982), _6000), mix(mix(dot(_5960 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6225 + _6227) * _6230, (_6225 + _6230) * _6227, (_6227 + _6230) * _6225)) * 2.0)), dot(_5960 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6268 + _6270) * _6273, (_6268 + _6273) * _6270, (_6270 + _6273) * _6268)) * 2.0)), _5982), mix(dot(_5960 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6311 + _6313) * _6316, (_6311 + _6316) * _6313, (_6313 + _6316) * _6311)) * 2.0)), dot(_5960 - float3(1.0), float3(-1.0) + (fract(float3((_6354 + _6356) * _6359, (_6354 + _6359) * _6356, (_6356 + _6359) * _6354)) * 2.0)), _5982), _6000), _5968.y);
                    _15799 = _15748 + fast::max(float3(0.0), ((_4266 + _15748) * _5886) * fast::clamp(powr(1.019999980926513671875 - abs(_6037), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6404 = (_985._m7 & 112) != int(0u);
                bool _6408 = (_985._m7 & 8) != int(0u);
                bool _6411 = _985._m14 != 0;
                float3 _15801;
                float3 _15802;
                _15802 = _15799;
                _15801 = _15745;
                float3 _16551;
                float3 _16552;
                float _16697;
                float _15930;
                for (int _15800 = 0; _15800 < _321._m27; _15930 = _16697, _15802 = _16552, _15801 = _16551, _15800++)
                {
                    float3 _6431 = fast::normalize(_321._m2 * float4(_321._m29[_15800]._m0.xyz, 0.0)).xyz;
                    float _6435 = dot(_6431, _15732);
                    float _15898;
                    if ((_6404 || _6408) || _6411)
                    {
                        _15898 = abs(_6435);
                    }
                    else
                    {
                        _15898 = fast::max(0.0, _6435);
                    }
                    if (_15898 <= 0.0)
                    {
                        _16697 = _15930;
                        _16552 = _15802;
                        _16551 = _15801;
                        continue;
                    }
                    float _15941;
                    if (_321._m29[_15800]._m5 > 0.0)
                    {
                        float _6550 = mix(1.0, _1575.sample(_1575Smplr, (((_3248._m0.xy + (_321._m41.xy * (_321._m41.z - _3248._m0.z))) - _321._m40.xy) * _321._m40.zw), level(0.0)).x, _321._m29[_15800]._m5 * fast::clamp(1.0 - ((_3248._m0.z - _321._m41.z) * _321._m41.w), 0.0, 1.0));
                        if (_6550 <= 0.0)
                        {
                            _16697 = _15930;
                            _16552 = _15802;
                            _16551 = _15801;
                            continue;
                        }
                        _15941 = _6550;
                    }
                    else
                    {
                        _15941 = 1.0;
                    }
                    float _15925;
                    do
                    {
                        if (_321._m29[_15800]._m3 == 0)
                        {
                            _15925 = 1.0;
                            break;
                        }
                        float2 _6602 = float2(1.0) / float2(int3(_1690.get_width(), _1690.get_height(), _1690.get_array_size()).xy);
                        bool _15917;
                        float _15926;
                        int _15901 = 0;
                        for (;;)
                        {
                            if (_15901 < _321._m29[_15800]._m3)
                            {
                                int _6685 = _15901 / 4;
                                int _6687 = spvSMod(_15901, 4);
                                float4 _6703 = _321._m29[_15800]._m7[_15901] * float4(_3248._m0 + (_4212 * _321._m29[_15800]._m2[_6685][_6687]), 1.0);
                                float _6706 = _6703.x * 0.5;
                                float _6707 = _6706 + 0.5;
                                float _6710 = _6703.y * 0.5;
                                float _6711 = 0.5 - _6710;
                                float _6713 = _6703.z;
                                float3 _6714 = float3(_6707, _6711, _6713);
                                float _6730 = _6602.x * 2.0;
                                float _6731 = fast::min(fast::min(_6707, _6711), fast::min(0.5 - _6706, _6710 + 0.5)) - _6730;
                                if ((isunordered(_6731, 0.0) || _6731 < 0.0))
                                {
                                    _15901++;
                                    continue;
                                }
                                float _6779 = float(_321._m29[_15800]._m4 + _15901);
                                int _15902;
                                float _15903;
                                _15903 = 0.0;
                                _15902 = -1;
                                float _15924;
                                for (; _15902 <= 1; _15903 = _15924, _15902++)
                                {
                                    _15924 = _15903;
                                    for (int _15922 = -1; _15922 <= 1; )
                                    {
                                        float4 _6806 = float4(_6714.xy + (float2(float(_15902), float(_15922)) * _6602), _6779, _6713);
                                        _15924 += _1690.sample_compare(_1690Smplr, _6806.xy, uint(rint(_6806.z)), _6713);
                                        _15922++;
                                        continue;
                                    }
                                }
                                float _6820 = _15903 * 0.111111111938953399658203125;
                                int _6751 = _15901 + 1;
                                bool _6757 = _321._m29[_15800]._m6 > 0.0;
                                float _15904;
                                if ((_6751 == _321._m29[_15800]._m3) && _6757)
                                {
                                    _15904 = mix(1.0, _6820, fast::clamp(_6731 / _321._m29[_15800]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15904 = _6820;
                                }
                                float _6627 = _6731 * 10.0;
                                bool _6629 = _6627 < 1.0;
                                bool _6636;
                                if (_6629)
                                {
                                    _6636 = _6751 < _321._m29[_15800]._m3;
                                }
                                else
                                {
                                    _6636 = _6629;
                                }
                                float _15914;
                                if (_6636)
                                {
                                    float4 _6845 = _321._m29[_15800]._m7[_6751] * float4(_3248._m0 + (_4212 * _321._m29[_15800]._m2[_6751 / 4][spvSMod(_6751, 4)]), 1.0);
                                    float _6848 = _6845.x * 0.5;
                                    float _6849 = _6848 + 0.5;
                                    float _6852 = _6845.y * 0.5;
                                    float _6853 = 0.5 - _6852;
                                    float _6855 = _6845.z;
                                    float3 _6856 = float3(_6849, _6853, _6855);
                                    float _6873 = fast::min(fast::min(_6849, _6853), fast::min(0.5 - _6848, _6852 + 0.5)) - _6730;
                                    float _15915;
                                    if (_6873 >= 0.0)
                                    {
                                        float _6921 = float(_321._m29[_15800]._m4 + _6751);
                                        int _15909;
                                        float _15910;
                                        _15910 = 0.0;
                                        _15909 = -1;
                                        float _15921;
                                        for (; _15909 <= 1; _15910 = _15921, _15909++)
                                        {
                                            _15921 = _15910;
                                            for (int _15919 = -1; _15919 <= 1; )
                                            {
                                                float4 _6948 = float4(_6856.xy + (float2(float(_15909), float(_15919)) * _6602), _6921, _6855);
                                                _15921 += _1690.sample_compare(_1690Smplr, _6948.xy, uint(rint(_6948.z)), _6855);
                                                _15919++;
                                                continue;
                                            }
                                        }
                                        float _6962 = _15910 * 0.111111111938953399658203125;
                                        float _15911;
                                        if (((_15901 + 2) == _321._m29[_15800]._m3) && _6757)
                                        {
                                            _15911 = mix(1.0, _6962, fast::clamp(_6873 / _321._m29[_15800]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _15911 = _6962;
                                        }
                                        _15915 = mix(_15911, _15904, _6627);
                                    }
                                    else
                                    {
                                        float _15916;
                                        if (_6757)
                                        {
                                            _15916 = mix(1.0, _15904, _6627);
                                        }
                                        else
                                        {
                                            _15916 = _15904;
                                        }
                                        _15915 = _15916;
                                    }
                                    _15914 = _15915;
                                }
                                else
                                {
                                    _15914 = _15904;
                                }
                                _15926 = _15914;
                                _15917 = true;
                                break;
                            }
                            else
                            {
                                _15926 = _15930;
                                _15917 = false;
                                break;
                            }
                        }
                        if (_15917)
                        {
                            _15925 = _15926;
                            break;
                        }
                        _15925 = 1.0;
                        break;
                    } while(false);
                    float _6477 = _15941 * _15925;
                    if (_6477 <= 0.0)
                    {
                        _16697 = _15925;
                        _16552 = _15802;
                        _16551 = _15801;
                        continue;
                    }
                    float3 _6982 = (_321._m29[_15800]._m1.xyz * _321._m29[_15800]._m1.w) * _321._m13;
                    float3 _6995 = powr(fast::max(mix(float3(dot(_6982, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6982, float3(_321._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _16697 = _15925;
                    _16552 = _15802 + ((_6995 * _15898) * _6477);
                    _16551 = _15801 + (((_6995 * _6477) * _14361.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6431 + _3253), _15732)), _15731.w));
                }
                _15809 = _15801;
                _15804 = _15802;
                _15803 = _4266;
            }
            else
            {
                _15809 = float3(0.0);
                _15804 = float3(0.0);
                _15803 = float3(0.0);
            }
            float3 _15818;
            float3 _15819;
            float3 _15820;
            if (_3815 > 0.0)
            {
                float3 _3853 = float3(_3815);
                bool _7047;
                if (_3268)
                {
                    _7047 = (_985._m7 & 120) == 0;
                }
                else
                {
                    _7047 = _3268;
                }
                float3 _7050 = fast::normalize(_3248._m1);
                float3 _15806;
                _15806 = float3(0.0);
                float3 _16553;
                for (int _15805 = 0; _15805 < _321._m27; _15806 = _16553, _15805++)
                {
                    float _7063 = dot(_321._m29[_15805]._m0.xyz, _7050);
                    float _15876;
                    if (_7047)
                    {
                        _15876 = fast::max(0.0, _7063);
                    }
                    else
                    {
                        _15876 = abs(_7063);
                    }
                    if (_15876 <= 0.0)
                    {
                        _16553 = _15806;
                        continue;
                    }
                    float _15878;
                    if (_321._m29[_15805]._m5 > 0.0)
                    {
                        _15878 = mix(1.0, _1575.sample(_1575Smplr, (((_3248._m0.xy + (_321._m41.xy * (_321._m41.z - _3248._m0.z))) - _321._m40.xy) * _321._m40.zw), level(0.0)).x, _321._m29[_15805]._m5 * fast::clamp(1.0 - ((_3248._m0.z - _321._m41.z) * _321._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _15878 = 1.0;
                    }
                    float _15891;
                    if (_15878 > 0.0)
                    {
                        float _15881;
                        do
                        {
                            int _7179 = _321._m29[_15805]._m3 - 1;
                            if (_7179 < 0)
                            {
                                _15881 = 1.0;
                                break;
                            }
                            float4 _7260 = _321._m29[_15805]._m7[_7179] * float4(_3248._m0 + (_7050 * _321._m29[_15805]._m2[_7179 / 4][spvSMod(_7179, 4)]), 1.0);
                            float _7263 = _7260.x * 0.5;
                            float _7264 = _7263 + 0.5;
                            float _7267 = _7260.y * 0.5;
                            float _7268 = 0.5 - _7267;
                            float _7270 = _7260.z;
                            float _7288 = fast::min(fast::min(_7264, _7268), fast::min(0.5 - _7263, _7267 + 0.5)) - ((float2(1.0) / float2(int3(_1690.get_width(), _1690.get_height(), _1690.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7288, 0.0) || _7288 < 0.0))
                            {
                                _15881 = 1.0;
                                break;
                            }
                            float4 _7215 = float4(_7264, _7268, float(_321._m29[_15805]._m4 + _7179), _7270);
                            float _7217 = _1690.sample_compare(_1690Smplr, _7215.xy, uint(rint(_7215.z)), _7270);
                            float _15880;
                            if (_321._m29[_15805]._m6 > 0.0)
                            {
                                _15880 = mix(1.0, _7217, fast::clamp(_7288 / _321._m29[_15805]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _15880 = _7217;
                            }
                            _15881 = _15880;
                            break;
                        } while(false);
                        _15891 = _15878 * _15881;
                    }
                    else
                    {
                        _15891 = _15878;
                    }
                    float3 _7310 = (_321._m29[_15805]._m1.xyz * _321._m29[_15805]._m1.w) * _321._m13;
                    _16553 = _15806 + ((powr(fast::max(mix(float3(dot(_7310, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7310, float3(_321._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15876) * _15891);
                }
                _15820 = mix(_15803, _3248._m9, _3853);
                _15819 = mix(_15804, _3248._m10 + _15806, _3853);
                _15818 = _15809 * (1.0 - _3815);
            }
            else
            {
                _15820 = _15803;
                _15819 = _15804;
                _15818 = _15809;
            }
            float4 _3388 = out.m_3242;
            float3 _7344 = powr(fast::max((powr(fast::max(_3388.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15820 * (1.0 - (in.m_3220 * _321._m16))) + _15819)) + _15818, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3242.x = _7344.x;
            out.m_3242.y = _7344.y;
            out.m_3242.z = _7344.z;
            float4 _3401 = out.m_3242;
            float _7352 = _321._m6.w * _321._m34;
            float3 _7426 = transpose(float3x3(_321._m2[0].xyz, _321._m2[1].xyz, _321._m2[2].xyz)) * _321._m2[3].xyz;
            float3 _7427 = -_7426;
            float _7379 = _7427.z;
            float _7383 = fast::min(_7379, _3248._m0.z);
            float _7387 = fast::max(_7379, _3248._m0.z);
            float _7390 = _7387 - _7383;
            float _15867;
            if (_7390 > 1.0)
            {
                _15867 = ((fast::min(_7387, _321._m35) - fast::min(_7383, _321._m35)) + (_321._m37 * (exp((-fast::max(fast::max(_7383, _321._m35) - _321._m35, 0.0)) / _321._m37) - exp((-fast::max(fast::max(_7387, _321._m35) - _321._m35, 0.0)) / _321._m37)))) / _7390;
            }
            else
            {
                _15867 = exp((-fast::max((0.5 * (_7383 + _7387)) - _321._m35, 0.0)) / _321._m37);
            }
            float3 _3414 = mix(_3401.xyz, _321._m6.xyz, float3(_7352 * smoothstep(_321._m7.x, fast::max(_321._m7.y, _321._m7.x + 1.0), _3258 * mix(_15867, 1.0, _321._m36))));
            out.m_3242.x = _3414.x;
            out.m_3242.y = _3414.y;
            out.m_3242.z = _3414.z;
            float _15872;
            do
            {
                if (_321._m6.w <= 0.0)
                {
                    _15872 = 0.0;
                    break;
                }
                float _15868;
                do
                {
                    if (_321._m28.y <= 0.0)
                    {
                        _15868 = 0.0;
                        break;
                    }
                    _15868 = smoothstep(_321._m28.x, fast::max(_321._m28.y, _321._m28.x + 1.0), distance(_7427, _3248._m0));
                    break;
                } while(false);
                float _15871;
                do
                {
                    if (_321._m7.w <= 0.0)
                    {
                        _15871 = 0.0;
                        break;
                    }
                    float _15870;
                    _15870 = 0.0;
                    for (int _15869 = 0; _15869 < 16; )
                    {
                        float2 _7594 = mix(_7427.xy, _3248._m0.xy, float2((float(_15869) + 0.5) * 0.0625));
                        float2 _7605 = fast::min(_7594 - _321._m8.xy, _321._m8.zw - _7594);
                        _15870 += (1.0 - smoothstep(0.0, _321._m7.w, fast::min(_7605.x, _7605.y)));
                        _15869++;
                        continue;
                    }
                    _15871 = 1.0 - exp(-(((_15870 * 0.375) * distance(_7427.xy, _3248._m0.xy)) / _321._m7.w));
                    break;
                } while(false);
                _15872 = _321._m6.w * fast::max(_15868, _15871);
                break;
            } while(false);
            if (_15872 > 0.0)
            {
                float4 _3430 = out.m_3242;
                float3 _7645 = fast::normalize(_3248._m0 + _7426);
                float4 _7679 = _883.sample(_883Smplr, float3(-_7645.x, _7645.yz));
                float _7702 = fast::max(dot(_7645, _321._m31.xyz), 0.0);
                float _7706 = 1.0 - abs(_7645.z);
                float _15874;
                do
                {
                    if (_321._m7.z <= 0.0)
                    {
                        _15874 = 0.0;
                        break;
                    }
                    float3 _7761 = fast::normalize(_7645);
                    float _7763 = _7761.z;
                    float _15873;
                    if (_7763 > 0.0)
                    {
                        _15873 = fast::clamp((fast::max(_321._m35 - _7379, 0.0) + (_321._m37 * exp((-fast::max(fast::max(_7379, _321._m35) - _321._m35, 0.0)) / _321._m37))) / (_7763 * _321._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15873 = 1.0;
                    }
                    _15874 = (_7352 * (1.0 - smoothstep(0.0, _321._m7.z, _7763))) * mix(_15873, 1.0, _321._m36);
                    break;
                } while(false);
                float3 _3438 = mix(_3430.xyz, mix((_7679.xyz * _321._m30.xyz) + (_321._m33.xyz * ((((((_7702 * _7702) * _7702) * _7702) * _7706) * _7706) + (0.5 * powr(_7702, 64.0)))), _321._m6.xyz, float3(fast::max(_15874, _321._m6.w * _321._m30.w))), float3(_15872));
                out.m_3242.x = _3438.x;
                out.m_3242.y = _3438.y;
                out.m_3242.z = _3438.z;
            }
        }
        else
        {
            float4 _14911;
            if ((_985._m14 & 33554432) == 33554432)
            {
                float3 _7893 = transpose(float3x3(_321._m2[0].xyz, _321._m2[1].xyz, _321._m2[2].xyz)) * _321._m2[3].xyz;
                float3 _7894 = -_7893;
                float3 _7849 = fast::normalize(_3248._m0 + _7893);
                float3 _7854 = faceforward(fast::normalize(_3248._m1), _7849, _3248._m1);
                float _7859 = fast::clamp(1.0 + dot(_7854, _7849), 0.0, 1.0);
                float3 _7862 = reflect(_7849, _7854);
                float4 _7910 = _883.sample(_883Smplr, float3(-_7862.x, _7862.yz));
                float _7933 = fast::max(dot(_7862, _321._m31.xyz), 0.0);
                float _7937 = 1.0 - abs(_7862.z);
                float _14910;
                do
                {
                    if (_321._m7.z <= 0.0)
                    {
                        _14910 = 0.0;
                        break;
                    }
                    float3 _7992 = fast::normalize(_7862);
                    float _7994 = _7992.z;
                    float _14909;
                    if (_7994 > 0.0)
                    {
                        float _7998 = _7894.z;
                        _14909 = fast::clamp((fast::max(_321._m35 - _7998, 0.0) + (_321._m37 * exp((-fast::max(fast::max(_7998, _321._m35) - _321._m35, 0.0)) / _321._m37))) / (_7994 * _321._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14909 = 1.0;
                    }
                    _14910 = ((_321._m6.w * _321._m34) * (1.0 - smoothstep(0.0, _321._m7.z, _7994))) * mix(_14909, 1.0, _321._m36);
                    break;
                } while(false);
                float3 _7921 = mix((_7910.xyz * _321._m30.xyz) + (_321._m33.xyz * ((((((_7933 * _7933) * _7933) * _7933) * _7937) * _7937) + (0.5 * powr(_7933, 64.0)))), _321._m6.xyz, float3(fast::max(_14910, _321._m6.w * _321._m30.w)));
                _14911 = float4(_7921, mix(0.07999999821186065673828125, 1.0, (((_7859 * _7859) * _7859) * _7859) * _7859)) * _3248._m8;
            }
            else
            {
                float4 _14908;
                do
                {
                    if ((_985._m14 & 2048) == 2048)
                    {
                        _14908 = mix(_1100.sample(_1100Smplr, _3248._m6), _1104.sample(_1104Smplr, _3248._m6), float4(_985._m21));
                        break;
                    }
                    _14908 = _1100.sample(_1100Smplr, _3248._m6);
                    break;
                } while(false);
                _14911 = _14908 * _3248._m8;
            }
            float4 _14914;
            if (_321._m26 == 2)
            {
                float3 _14912;
                do
                {
                    int3 _8156 = clamp(int3(floor(((_3248._m0 - _321._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_321._m5._m3.xyz) - int3(1));
                    int _8183 = (((((_8156.z * int(_321._m5._m3.y)) + _8156.y) * int(_321._m5._m3.x)) + _8156.x) * 2) + 1;
                    if (_1308._m0[_8183] < 3)
                    {
                        _14912 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1308._m0[_8183] < 6)
                        {
                            _14912 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1308._m0[_8183] < 9)
                            {
                                _14912 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14912 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8105 = _14912 * (0.5 + dot(_14911.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14614 = _14911;
                _14614.x = _8105.x;
                _14614.y = _8105.y;
                _14614.z = _8105.z;
                _14914 = _14614;
            }
            else
            {
                _14914 = _14911;
            }
            out.m_3242 = _14914;
            if ((_985._m14 & 65536) == 65536)
            {
                float _8220 = fast::clamp((_3258 - _321._m17) * 0.0078125, 0.0, 1.0);
                float3 _15088;
                float3 _15089;
                float3 _15094;
                if (_8220 < 1.0)
                {
                    float4 _15016;
                    float3 _15017;
                    if ((_985._m14 & 131072) == 131072)
                    {
                        _15017 = fast::normalize(_3248._m3);
                        _15016 = float4(_14914.xyz, powr(1.0 + _985._m11, 4.0));
                    }
                    else
                    {
                        float3 _8352 = float3(_3248._m6, 1.0);
                        float3 _8363 = float3(_985._m9, _985._m9, 1.0);
                        float3 _8387 = float3(_3248._m6, 2.0);
                        float4 _8388 = _960.sample(_960Smplr, _8387.xy, uint(rint(_8387.z)));
                        float2 _8420;
                        _8420.x = _960.calculate_clamped_lod(_960Smplr, _3248._m6);
                        _8420.y = _960.calculate_unclamped_lod(_960Smplr, _3248._m6);
                        float _8442 = powr(1.0 + (_985._m11 * _8388.w), 4.0);
                        _15017 = fast::normalize(float3x3(_3248._m4, _3248._m5, _3248._m3) * (((_960.sample(_960Smplr, _8352.xy, uint(rint(_8352.z))).xyz * 2.0) - float3(1.0)) * _8363));
                        _15016 = float4(_8388.xyz * _985._m10, _8442 * fast::min(1.0 / (1.0 + (_8442 * ((1.0 / fast::clamp(length(((_960.sample(_960Smplr, _8352.xy, uint(rint(_8352.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8363), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8442 * ((1.0 / fast::clamp(length(((_960.sample(_960Smplr, _8352.xy, uint(rint(_8352.z)), level(fast::max(1.0, _8420.x))).xyz * 2.0) - float3(1.0)) * _8363), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8494 = powr(fast::max(_15016.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _14629;
                    _14629.x = _8494.x;
                    _14629.y = _8494.y;
                    _14629.z = _8494.z;
                    float _8502 = fract(sin(dot(_3248._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8232 = sin(_8502);
                    float _8234 = cos(_8502);
                    float3 _8617 = fast::normalize(_3248._m1);
                    float _8638 = 0.5 * _8617.z;
                    float4 _8676 = _1397.sample(_1397Smplr, _3248._m7);
                    float4 _8683 = _1397.sample(_1397Smplr, _3248._m7);
                    float _8648 = fast::max(0.25, _8676.y) * (1.0 - (_8683.x * _321._m16));
                    float3 _15019;
                    _15019 = float3(0.0);
                    for (int _15018 = 0; _15018 < _321._m27; )
                    {
                        float3 _8736 = (_321._m29[_15018]._m1.xyz * _321._m29[_15018]._m1.w) * _321._m13;
                        _15019 += (powr(fast::max(mix(float3(dot(_8736, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8736, float3(_321._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_321._m29[_15018]._m0.z, 0.0));
                        _15018++;
                        continue;
                    }
                    float3 _8671 = (powr(fast::max((powr(float3(2.0) + _883.sample(_883Smplr, _8617, level(6.0)).xyz, float3(2.0)) * float3(_321._m12)) * _8648, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8638)) + (((_15019 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8648), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8638));
                    float3 _15031;
                    float3 _15034;
                    if (_321._m23 == 0)
                    {
                        int3 _8777 = clamp(int3(floor(((_3248._m0 - _321._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_321._m5._m3.xyz) - int3(1));
                        int _8798 = ((((_8777.z * int(_321._m5._m3.y)) + _8777.y) * int(_321._m5._m3.x)) + _8777.x) * 2;
                        int _8804 = _8798 + 1;
                        float3 _15032;
                        float3 _15035;
                        _15035 = float3(0.0);
                        _15032 = float3(0.0);
                        float3 _15651;
                        float3 _15652;
                        for (int _15020 = 0; _15020 < _1308._m0[_8804]; _15035 = _15652, _15032 = _15651, _15020++)
                        {
                            int _8547 = _1308._m0[_8798] + _15020;
                            do
                            {
                                float3 _8841 = _2772._m1[_1325._m0[_8547]]._m0.xyz - _3248._m0;
                                float _8850 = fast::clamp(1.0 - (length(_8841) / _2772._m1[_1325._m0[_8547]]._m0.w), 0.0, 1.0);
                                if (_8850 <= 0.0)
                                {
                                    _15652 = _15035;
                                    _15651 = _15032;
                                    break;
                                }
                                float3 _8864 = fast::normalize(_321._m2 * float4(_8841, 0.0)).xyz;
                                float _8879 = dot(_8864, _15017);
                                float _15499;
                                if ((((_985._m7 & 112) != int(0u)) || ((_985._m7 & 8) != int(0u))) || (_985._m14 != 0))
                                {
                                    _15499 = abs(_8879);
                                }
                                else
                                {
                                    _15499 = fast::max(0.0, _8879);
                                }
                                if ((_8850 * _15499) <= 0.0)
                                {
                                    _15652 = _15035;
                                    _15651 = _15032;
                                    break;
                                }
                                float3 _8951 = (_2772._m1[_1325._m0[_8547]]._m1.xyz * _2772._m1[_1325._m0[_8547]]._m1.w) * _321._m13;
                                float3 _8964 = powr(fast::max(mix(float3(dot(_8951, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8951, float3(_321._m14)) * _8850, float3(0.0)), float3(2.2000000476837158203125));
                                float _15557;
                                do
                                {
                                    if (_2772._m1[_1325._m0[_8547]]._m2.x < 0.0)
                                    {
                                        _15557 = 1.0;
                                        break;
                                    }
                                    float2 _9027 = float2(int2(_2120.get_width(), _2120.get_height()));
                                    float2 _9034 = _2772._m1[_1325._m0[_8547]]._m2 / _9027;
                                    float3 _9044 = _3248._m0 - _2772._m1[_1325._m0[_8547]]._m0.xyz;
                                    float _9056 = ((_2772._m1[_1325._m0[_8547]]._m0.w * 3.0) * (length(_9044) / _2772._m1[_1325._m0[_8547]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9078 = (_3248._m0 + ((_3248._m1 * _9056) * (1.0 - fast::max(dot(_3248._m1, fast::normalize(-_9044)), 0.0)))) - _2772._m1[_1325._m0[_8547]]._m0.xyz;
                                    float _9084 = length(_9078) / _2772._m1[_1325._m0[_8547]]._m0.w;
                                    float3 _9215 = abs(_9078);
                                    float _9217 = _9215.x;
                                    float _9219 = _9215.y;
                                    bool _9220 = _9217 >= _9219;
                                    bool _9228;
                                    if (_9220)
                                    {
                                        _9228 = _9217 >= _9215.z;
                                    }
                                    else
                                    {
                                        _9228 = _9220;
                                    }
                                    int _15502;
                                    if (_9228)
                                    {
                                        _15502 = (_9078.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9254 = _9219 >= _9217;
                                        bool _9262;
                                        if (_9254)
                                        {
                                            _9262 = _9219 >= _9215.z;
                                        }
                                        else
                                        {
                                            _9262 = _9254;
                                        }
                                        int _15504;
                                        if (_9262)
                                        {
                                            _15504 = (_9078.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15504 = (_9078.z > 0.0) ? 4 : 5;
                                        }
                                        _15502 = _15504;
                                    }
                                    float3 _15507;
                                    float3 _15512;
                                    if (_15502 == 0)
                                    {
                                        _15512 = float3(0.0, -1.0, 0.0);
                                        _15507 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15508;
                                        float3 _15513;
                                        if (_15502 == 1)
                                        {
                                            _15513 = float3(0.0, -1.0, 0.0);
                                            _15508 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15509;
                                            float3 _15514;
                                            if (_15502 == 2)
                                            {
                                                _15514 = float3(0.0, 0.0, 1.0);
                                                _15509 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9326 = _15502 == 3;
                                                float3 _15510;
                                                if (_9326)
                                                {
                                                    _15510 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15510 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15502 == 4));
                                                }
                                                _15514 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9326));
                                                _15509 = _15510;
                                            }
                                            _15513 = _15514;
                                            _15508 = _15509;
                                        }
                                        _15512 = _15513;
                                        _15507 = _15508;
                                    }
                                    float2 _9096 = float2(0.5) / _9027;
                                    float2 _9099 = _9034 + _9096;
                                    float2 _9105 = (_9034 + float2(0.03125)) - _9096;
                                    float _9112 = _8850 * fast::clamp(1.0 - (_3258 * 0.00048828125), 0.0, 1.0);
                                    int _15517;
                                    if (_9112 > 0.300000011920928955078125)
                                    {
                                        _15517 = 1;
                                    }
                                    else
                                    {
                                        _15517 = (_9112 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9125 = max(1, (_321._m18 / _15517));
                                    float _15519;
                                    _15519 = 0.0;
                                    float _9199;
                                    for (int _15518 = 0; _15518 < _9125; _15519 = _9199, _15518++)
                                    {
                                        float3 _9171 = _9078 + (((_15507 * ((_8234 * _2387[_15518].x) - (_8232 * _2387[_15518].y))) - (_15512 * ((_8232 * _2387[_15518].x) + (_8234 * _2387[_15518].y)))) * _9056);
                                        float3 _9343 = abs(_9171);
                                        float _9345 = _9343.x;
                                        float _9347 = _9343.y;
                                        bool _9348 = _9345 >= _9347;
                                        bool _9356;
                                        if (_9348)
                                        {
                                            _9356 = _9345 >= _9343.z;
                                        }
                                        else
                                        {
                                            _9356 = _9348;
                                        }
                                        float _15520;
                                        float _15525;
                                        float _15530;
                                        int _15535;
                                        if (_9356)
                                        {
                                            bool _9362 = _9171.x > 0.0;
                                            float _15521;
                                            if (_9362)
                                            {
                                                _15521 = -_9171.z;
                                            }
                                            else
                                            {
                                                _15521 = _9171.z;
                                            }
                                            _15535 = _9362 ? 0 : 1;
                                            _15530 = _9345;
                                            _15525 = -_9171.y;
                                            _15520 = _15521;
                                        }
                                        else
                                        {
                                            bool _9382 = _9347 >= _9345;
                                            bool _9390;
                                            if (_9382)
                                            {
                                                _9390 = _9347 >= _9343.z;
                                            }
                                            else
                                            {
                                                _9390 = _9382;
                                            }
                                            float _15522;
                                            float _15527;
                                            float _15532;
                                            int _15537;
                                            if (_9390)
                                            {
                                                bool _9396 = _9171.y > 0.0;
                                                float _15528;
                                                if (_9396)
                                                {
                                                    _15528 = _9171.z;
                                                }
                                                else
                                                {
                                                    _15528 = -_9171.z;
                                                }
                                                _15537 = _9396 ? 2 : 3;
                                                _15532 = _9347;
                                                _15527 = _15528;
                                                _15522 = _9171.x;
                                            }
                                            else
                                            {
                                                bool _9414 = _9171.z > 0.0;
                                                float _15524;
                                                if (_9414)
                                                {
                                                    _15524 = _9171.x;
                                                }
                                                else
                                                {
                                                    _15524 = -_9171.x;
                                                }
                                                _15537 = _9414 ? 4 : 5;
                                                _15532 = _9343.z;
                                                _15527 = -_9171.y;
                                                _15522 = _15524;
                                            }
                                            _15535 = _15537;
                                            _15530 = _15532;
                                            _15525 = _15527;
                                            _15520 = _15522;
                                        }
                                        float2 _9439 = (float2(_15520, _15525) / float2(2.0 * _15530)) + float2(0.5);
                                        _9439.y = 1.0 - _9439.y;
                                        float3 _9195 = float3(fast::clamp(_9034 + (_9439 * float2(0.03125)), _9099, _9105), _9084);
                                        float _15540;
                                        do
                                        {
                                            if (_15535 == 0)
                                            {
                                                _15540 = _2120.sample_compare(_2120Smplr, _9195.xy, _9084);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15535 == 1)
                                                {
                                                    _15540 = _2131.sample_compare(_2131Smplr, _9195.xy, _9084);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15535 == 2)
                                                    {
                                                        _15540 = _2142.sample_compare(_2142Smplr, _9195.xy, _9084);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15535 == 3)
                                                        {
                                                            _15540 = _2153.sample_compare(_2153Smplr, _9195.xy, _9084);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15535 == 4)
                                                            {
                                                                _15540 = _2164.sample_compare(_2164Smplr, _9195.xy, _9084);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15540 = _2171.sample_compare(_2171Smplr, _9195.xy, _9084);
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
                                        _9199 = _15519 + _15540;
                                    }
                                    _15557 = _15519 / float(_9125);
                                    break;
                                } while(false);
                                if (_15557 <= 0.0)
                                {
                                    _15652 = _15035;
                                    _15651 = _15032;
                                    break;
                                }
                                _15652 = _15035 + ((_8964 * _15499) * _15557);
                                _15651 = _15032 + (((_8964 * _15557) * _14629.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8864 + _3253), _15017)), _15016.w));
                                break;
                            } while(false);
                        }
                        _15034 = _15035;
                        _15031 = _15032;
                    }
                    else
                    {
                        _15034 = float3(0.0);
                        _15031 = float3(0.0);
                    }
                    float3 _15030;
                    float3 _15033;
                    _15033 = _15034;
                    _15030 = _15031;
                    spvUnsafeArray<uint4, 4> _8515;
                    float3 _16373;
                    float3 _16374;
                    for (int _15021 = 0; _15021 < _2802._m0; _15033 = _16374, _15030 = _16373, _15021++)
                    {
                        _8515[0] = _2809._m0[0u];
                        _8515[1] = _2809._m0[1u];
                        _8515[2] = _2809._m0[2u];
                        _8515[3] = _2809._m0[3u];
                        if ((_8515[_15021 >> 7][(_15021 >> 5) & 3] & (1u << uint(_15021 & 31))) != 0u)
                        {
                            float3 _15471;
                            float3 _15472;
                            do
                            {
                                float3 _9565 = _2802._m1[_15021]._m0.xyz - _3248._m0;
                                float _9574 = fast::clamp(1.0 - (length(_9565) / _2802._m1[_15021]._m0.w), 0.0, 1.0);
                                if (_9574 <= 0.0)
                                {
                                    _15472 = _15033;
                                    _15471 = _15030;
                                    break;
                                }
                                float3 _9588 = fast::normalize(_321._m2 * float4(_9565, 0.0)).xyz;
                                float _9603 = dot(_9588, _15017);
                                float _15319;
                                if ((((_985._m7 & 112) != int(0u)) || ((_985._m7 & 8) != int(0u))) || (_985._m14 != 0))
                                {
                                    _15319 = abs(_9603);
                                }
                                else
                                {
                                    _15319 = fast::max(0.0, _9603);
                                }
                                if ((_9574 * _15319) <= 0.0)
                                {
                                    _15472 = _15033;
                                    _15471 = _15030;
                                    break;
                                }
                                float3 _9675 = (_2802._m1[_15021]._m1.xyz * _2802._m1[_15021]._m1.w) * _321._m13;
                                float3 _9688 = powr(fast::max(mix(float3(dot(_9675, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9675, float3(_321._m14)) * _9574, float3(0.0)), float3(2.2000000476837158203125));
                                float _15377;
                                do
                                {
                                    if (_2802._m1[_15021]._m2.x < 0.0)
                                    {
                                        _15377 = 1.0;
                                        break;
                                    }
                                    float2 _9751 = float2(int2(_2120.get_width(), _2120.get_height()));
                                    float2 _9758 = _2802._m1[_15021]._m2 / _9751;
                                    float3 _9768 = _3248._m0 - _2802._m1[_15021]._m0.xyz;
                                    float _9780 = ((_2802._m1[_15021]._m0.w * 3.0) * (length(_9768) / _2802._m1[_15021]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9802 = (_3248._m0 + ((_3248._m1 * _9780) * (1.0 - fast::max(dot(_3248._m1, fast::normalize(-_9768)), 0.0)))) - _2802._m1[_15021]._m0.xyz;
                                    float _9808 = length(_9802) / _2802._m1[_15021]._m0.w;
                                    float3 _9939 = abs(_9802);
                                    float _9941 = _9939.x;
                                    float _9943 = _9939.y;
                                    bool _9944 = _9941 >= _9943;
                                    bool _9952;
                                    if (_9944)
                                    {
                                        _9952 = _9941 >= _9939.z;
                                    }
                                    else
                                    {
                                        _9952 = _9944;
                                    }
                                    int _15322;
                                    if (_9952)
                                    {
                                        _15322 = (_9802.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9978 = _9943 >= _9941;
                                        bool _9986;
                                        if (_9978)
                                        {
                                            _9986 = _9943 >= _9939.z;
                                        }
                                        else
                                        {
                                            _9986 = _9978;
                                        }
                                        int _15324;
                                        if (_9986)
                                        {
                                            _15324 = (_9802.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15324 = (_9802.z > 0.0) ? 4 : 5;
                                        }
                                        _15322 = _15324;
                                    }
                                    float3 _15327;
                                    float3 _15332;
                                    if (_15322 == 0)
                                    {
                                        _15332 = float3(0.0, -1.0, 0.0);
                                        _15327 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15328;
                                        float3 _15333;
                                        if (_15322 == 1)
                                        {
                                            _15333 = float3(0.0, -1.0, 0.0);
                                            _15328 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15329;
                                            float3 _15334;
                                            if (_15322 == 2)
                                            {
                                                _15334 = float3(0.0, 0.0, 1.0);
                                                _15329 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10050 = _15322 == 3;
                                                float3 _15330;
                                                if (_10050)
                                                {
                                                    _15330 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15330 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15322 == 4));
                                                }
                                                _15334 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10050));
                                                _15329 = _15330;
                                            }
                                            _15333 = _15334;
                                            _15328 = _15329;
                                        }
                                        _15332 = _15333;
                                        _15327 = _15328;
                                    }
                                    float2 _9820 = float2(0.5) / _9751;
                                    float2 _9823 = _9758 + _9820;
                                    float2 _9829 = (_9758 + float2(0.03125)) - _9820;
                                    float _9836 = _9574 * fast::clamp(1.0 - (_3258 * 0.00048828125), 0.0, 1.0);
                                    int _15337;
                                    if (_9836 > 0.300000011920928955078125)
                                    {
                                        _15337 = 1;
                                    }
                                    else
                                    {
                                        _15337 = (_9836 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9849 = max(1, (_321._m18 / _15337));
                                    float _15339;
                                    _15339 = 0.0;
                                    float _9923;
                                    for (int _15338 = 0; _15338 < _9849; _15339 = _9923, _15338++)
                                    {
                                        float3 _9895 = _9802 + (((_15327 * ((_8234 * _2387[_15338].x) - (_8232 * _2387[_15338].y))) - (_15332 * ((_8232 * _2387[_15338].x) + (_8234 * _2387[_15338].y)))) * _9780);
                                        float3 _10067 = abs(_9895);
                                        float _10069 = _10067.x;
                                        float _10071 = _10067.y;
                                        bool _10072 = _10069 >= _10071;
                                        bool _10080;
                                        if (_10072)
                                        {
                                            _10080 = _10069 >= _10067.z;
                                        }
                                        else
                                        {
                                            _10080 = _10072;
                                        }
                                        float _15340;
                                        float _15345;
                                        float _15350;
                                        int _15355;
                                        if (_10080)
                                        {
                                            bool _10086 = _9895.x > 0.0;
                                            float _15341;
                                            if (_10086)
                                            {
                                                _15341 = -_9895.z;
                                            }
                                            else
                                            {
                                                _15341 = _9895.z;
                                            }
                                            _15355 = _10086 ? 0 : 1;
                                            _15350 = _10069;
                                            _15345 = -_9895.y;
                                            _15340 = _15341;
                                        }
                                        else
                                        {
                                            bool _10106 = _10071 >= _10069;
                                            bool _10114;
                                            if (_10106)
                                            {
                                                _10114 = _10071 >= _10067.z;
                                            }
                                            else
                                            {
                                                _10114 = _10106;
                                            }
                                            float _15342;
                                            float _15347;
                                            float _15352;
                                            int _15357;
                                            if (_10114)
                                            {
                                                bool _10120 = _9895.y > 0.0;
                                                float _15348;
                                                if (_10120)
                                                {
                                                    _15348 = _9895.z;
                                                }
                                                else
                                                {
                                                    _15348 = -_9895.z;
                                                }
                                                _15357 = _10120 ? 2 : 3;
                                                _15352 = _10071;
                                                _15347 = _15348;
                                                _15342 = _9895.x;
                                            }
                                            else
                                            {
                                                bool _10138 = _9895.z > 0.0;
                                                float _15344;
                                                if (_10138)
                                                {
                                                    _15344 = _9895.x;
                                                }
                                                else
                                                {
                                                    _15344 = -_9895.x;
                                                }
                                                _15357 = _10138 ? 4 : 5;
                                                _15352 = _10067.z;
                                                _15347 = -_9895.y;
                                                _15342 = _15344;
                                            }
                                            _15355 = _15357;
                                            _15350 = _15352;
                                            _15345 = _15347;
                                            _15340 = _15342;
                                        }
                                        float2 _10163 = (float2(_15340, _15345) / float2(2.0 * _15350)) + float2(0.5);
                                        _10163.y = 1.0 - _10163.y;
                                        float3 _9919 = float3(fast::clamp(_9758 + (_10163 * float2(0.03125)), _9823, _9829), _9808);
                                        float _15360;
                                        do
                                        {
                                            if (_15355 == 0)
                                            {
                                                _15360 = _2120.sample_compare(_2120Smplr, _9919.xy, _9808);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15355 == 1)
                                                {
                                                    _15360 = _2131.sample_compare(_2131Smplr, _9919.xy, _9808);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15355 == 2)
                                                    {
                                                        _15360 = _2142.sample_compare(_2142Smplr, _9919.xy, _9808);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15355 == 3)
                                                        {
                                                            _15360 = _2153.sample_compare(_2153Smplr, _9919.xy, _9808);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15355 == 4)
                                                            {
                                                                _15360 = _2164.sample_compare(_2164Smplr, _9919.xy, _9808);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15360 = _2171.sample_compare(_2171Smplr, _9919.xy, _9808);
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
                                        _9923 = _15339 + _15360;
                                    }
                                    _15377 = _15339 / float(_9849);
                                    break;
                                } while(false);
                                if (_15377 <= 0.0)
                                {
                                    _15472 = _15033;
                                    _15471 = _15030;
                                    break;
                                }
                                _15472 = _15033 + ((_9688 * _15319) * _15377);
                                _15471 = _15030 + (((_9688 * _15377) * _14629.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9588 + _3253), _15017)), _15016.w));
                                break;
                            } while(false);
                            _16374 = _15472;
                            _16373 = _15471;
                        }
                        else
                        {
                            _16374 = _15033;
                            _16373 = _15030;
                        }
                    }
                    float3 _15084;
                    do
                    {
                        float4 _10339 = _1382.sample(_1382Smplr, _3248._m7);
                        float3 _10347 = ((_10339.xyz * 2.0) - float3(1.0)) * _321._m15;
                        float _10265 = length(_10347);
                        if (_10265 == 0.0)
                        {
                            _15084 = _15033;
                            break;
                        }
                        float _10291 = _10265 * ((dot(_3248._m3, fast::normalize(float3x3(_321._m2[0].xyz, _321._m2[1].xyz, _321._m2[2].xyz) * _10347)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10291 == 0.0)
                        {
                            _15084 = _15033;
                            break;
                        }
                        float3 _10307 = (_3248._m0 * 0.0500000007450580596923828125) + float3(float(_321._m11) * 0.0005000000237487256526947021484375);
                        float3 _10362 = floor(_10307);
                        float3 _10365 = _10307 - _10362;
                        float3 _10373 = (_10365 * _10365) * (float3(3.0) - (_10365 * 2.0));
                        float3 _10447 = fract(_10362 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10456 = _10447 + float3(dot(_10447, _10447.yxz + float3(19.1900005340576171875)));
                        float _10458 = _10456.x;
                        float _10460 = _10456.y;
                        float _10463 = _10456.z;
                        float3 _10490 = fract((_10362 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10499 = _10490 + float3(dot(_10490, _10490.yxz + float3(19.1900005340576171875)));
                        float _10501 = _10499.x;
                        float _10503 = _10499.y;
                        float _10506 = _10499.z;
                        float _10387 = _10373.x;
                        float3 _10533 = fract((_10362 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10542 = _10533 + float3(dot(_10533, _10533.yxz + float3(19.1900005340576171875)));
                        float _10544 = _10542.x;
                        float _10546 = _10542.y;
                        float _10549 = _10542.z;
                        float3 _10576 = fract((_10362 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10585 = _10576 + float3(dot(_10576, _10576.yxz + float3(19.1900005340576171875)));
                        float _10587 = _10585.x;
                        float _10589 = _10585.y;
                        float _10592 = _10585.z;
                        float _10405 = _10373.z;
                        float3 _10619 = fract((_10362 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10628 = _10619 + float3(dot(_10619, _10619.yxz + float3(19.1900005340576171875)));
                        float _10630 = _10628.x;
                        float _10632 = _10628.y;
                        float _10635 = _10628.z;
                        float3 _10662 = fract((_10362 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10671 = _10662 + float3(dot(_10662, _10662.yxz + float3(19.1900005340576171875)));
                        float _10673 = _10671.x;
                        float _10675 = _10671.y;
                        float _10678 = _10671.z;
                        float3 _10705 = fract((_10362 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10714 = _10705 + float3(dot(_10705, _10705.yxz + float3(19.1900005340576171875)));
                        float _10716 = _10714.x;
                        float _10718 = _10714.y;
                        float _10721 = _10714.z;
                        float3 _10748 = fract((_10362 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10757 = _10748 + float3(dot(_10748, _10748.yxz + float3(19.1900005340576171875)));
                        float _10759 = _10757.x;
                        float _10761 = _10757.y;
                        float _10764 = _10757.z;
                        float _10442 = mix(mix(mix(dot(_10365, float3(-1.0) + (fract(float3((_10458 + _10460) * _10463, (_10458 + _10463) * _10460, (_10460 + _10463) * _10458)) * 2.0)), dot(_10365 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10501 + _10503) * _10506, (_10501 + _10506) * _10503, (_10503 + _10506) * _10501)) * 2.0)), _10387), mix(dot(_10365 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10544 + _10546) * _10549, (_10544 + _10549) * _10546, (_10546 + _10549) * _10544)) * 2.0)), dot(_10365 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10587 + _10589) * _10592, (_10587 + _10592) * _10589, (_10589 + _10592) * _10587)) * 2.0)), _10387), _10405), mix(mix(dot(_10365 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10630 + _10632) * _10635, (_10630 + _10635) * _10632, (_10632 + _10635) * _10630)) * 2.0)), dot(_10365 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10673 + _10675) * _10678, (_10673 + _10678) * _10675, (_10675 + _10678) * _10673)) * 2.0)), _10387), mix(dot(_10365 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10716 + _10718) * _10721, (_10716 + _10721) * _10718, (_10718 + _10721) * _10716)) * 2.0)), dot(_10365 - float3(1.0), float3(-1.0) + (fract(float3((_10759 + _10761) * _10764, (_10759 + _10764) * _10761, (_10761 + _10764) * _10759)) * 2.0)), _10387), _10405), _10373.y);
                        _15084 = _15033 + fast::max(float3(0.0), ((_8671 + _15033) * _10291) * fast::clamp(powr(1.019999980926513671875 - abs(_10442), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _10809 = (_985._m7 & 112) != int(0u);
                    bool _10813 = (_985._m7 & 8) != int(0u);
                    bool _10816 = _985._m14 != 0;
                    float3 _15086;
                    float3 _15087;
                    _15087 = _15084;
                    _15086 = _15030;
                    float3 _16387;
                    float3 _16388;
                    float _16533;
                    float _15234;
                    for (int _15085 = 0; _15085 < _321._m27; _15234 = _16533, _15087 = _16388, _15086 = _16387, _15085++)
                    {
                        float3 _10836 = fast::normalize(_321._m2 * float4(_321._m29[_15085]._m0.xyz, 0.0)).xyz;
                        float _10840 = dot(_10836, _15017);
                        float _15202;
                        if ((_10809 || _10813) || _10816)
                        {
                            _15202 = abs(_10840);
                        }
                        else
                        {
                            _15202 = fast::max(0.0, _10840);
                        }
                        if (_15202 <= 0.0)
                        {
                            _16533 = _15234;
                            _16388 = _15087;
                            _16387 = _15086;
                            continue;
                        }
                        float _15248;
                        if (_321._m29[_15085]._m5 > 0.0)
                        {
                            float _10955 = mix(1.0, _1575.sample(_1575Smplr, (((_3248._m0.xy + (_321._m41.xy * (_321._m41.z - _3248._m0.z))) - _321._m40.xy) * _321._m40.zw), level(0.0)).x, _321._m29[_15085]._m5 * fast::clamp(1.0 - ((_3248._m0.z - _321._m41.z) * _321._m41.w), 0.0, 1.0));
                            if (_10955 <= 0.0)
                            {
                                _16533 = _15234;
                                _16388 = _15087;
                                _16387 = _15086;
                                continue;
                            }
                            _15248 = _10955;
                        }
                        else
                        {
                            _15248 = 1.0;
                        }
                        float _15229;
                        do
                        {
                            if (_321._m29[_15085]._m3 == 0)
                            {
                                _15229 = 1.0;
                                break;
                            }
                            float2 _11007 = float2(1.0) / float2(int3(_1690.get_width(), _1690.get_height(), _1690.get_array_size()).xy);
                            bool _15221;
                            float _15230;
                            int _15205 = 0;
                            for (;;)
                            {
                                if (_15205 < _321._m29[_15085]._m3)
                                {
                                    int _11090 = _15205 / 4;
                                    int _11092 = spvSMod(_15205, 4);
                                    float4 _11108 = _321._m29[_15085]._m7[_15205] * float4(_3248._m0 + (_8617 * _321._m29[_15085]._m2[_11090][_11092]), 1.0);
                                    float _11111 = _11108.x * 0.5;
                                    float _11112 = _11111 + 0.5;
                                    float _11115 = _11108.y * 0.5;
                                    float _11116 = 0.5 - _11115;
                                    float _11118 = _11108.z;
                                    float3 _11119 = float3(_11112, _11116, _11118);
                                    float _11135 = _11007.x * 2.0;
                                    float _11136 = fast::min(fast::min(_11112, _11116), fast::min(0.5 - _11111, _11115 + 0.5)) - _11135;
                                    if ((isunordered(_11136, 0.0) || _11136 < 0.0))
                                    {
                                        _15205++;
                                        continue;
                                    }
                                    float _11184 = float(_321._m29[_15085]._m4 + _15205);
                                    int _15206;
                                    float _15207;
                                    _15207 = 0.0;
                                    _15206 = -1;
                                    float _15228;
                                    for (; _15206 <= 1; _15207 = _15228, _15206++)
                                    {
                                        _15228 = _15207;
                                        for (int _15226 = -1; _15226 <= 1; )
                                        {
                                            float4 _11211 = float4(_11119.xy + (float2(float(_15206), float(_15226)) * _11007), _11184, _11118);
                                            _15228 += _1690.sample_compare(_1690Smplr, _11211.xy, uint(rint(_11211.z)), _11118);
                                            _15226++;
                                            continue;
                                        }
                                    }
                                    float _11225 = _15207 * 0.111111111938953399658203125;
                                    int _11156 = _15205 + 1;
                                    bool _11162 = _321._m29[_15085]._m6 > 0.0;
                                    float _15208;
                                    if ((_11156 == _321._m29[_15085]._m3) && _11162)
                                    {
                                        _15208 = mix(1.0, _11225, fast::clamp(_11136 / _321._m29[_15085]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15208 = _11225;
                                    }
                                    float _11032 = _11136 * 10.0;
                                    bool _11034 = _11032 < 1.0;
                                    bool _11041;
                                    if (_11034)
                                    {
                                        _11041 = _11156 < _321._m29[_15085]._m3;
                                    }
                                    else
                                    {
                                        _11041 = _11034;
                                    }
                                    float _15218;
                                    if (_11041)
                                    {
                                        float4 _11250 = _321._m29[_15085]._m7[_11156] * float4(_3248._m0 + (_8617 * _321._m29[_15085]._m2[_11156 / 4][spvSMod(_11156, 4)]), 1.0);
                                        float _11253 = _11250.x * 0.5;
                                        float _11254 = _11253 + 0.5;
                                        float _11257 = _11250.y * 0.5;
                                        float _11258 = 0.5 - _11257;
                                        float _11260 = _11250.z;
                                        float3 _11261 = float3(_11254, _11258, _11260);
                                        float _11278 = fast::min(fast::min(_11254, _11258), fast::min(0.5 - _11253, _11257 + 0.5)) - _11135;
                                        float _15219;
                                        if (_11278 >= 0.0)
                                        {
                                            float _11326 = float(_321._m29[_15085]._m4 + _11156);
                                            int _15213;
                                            float _15214;
                                            _15214 = 0.0;
                                            _15213 = -1;
                                            float _15225;
                                            for (; _15213 <= 1; _15214 = _15225, _15213++)
                                            {
                                                _15225 = _15214;
                                                for (int _15223 = -1; _15223 <= 1; )
                                                {
                                                    float4 _11353 = float4(_11261.xy + (float2(float(_15213), float(_15223)) * _11007), _11326, _11260);
                                                    _15225 += _1690.sample_compare(_1690Smplr, _11353.xy, uint(rint(_11353.z)), _11260);
                                                    _15223++;
                                                    continue;
                                                }
                                            }
                                            float _11367 = _15214 * 0.111111111938953399658203125;
                                            float _15215;
                                            if (((_15205 + 2) == _321._m29[_15085]._m3) && _11162)
                                            {
                                                _15215 = mix(1.0, _11367, fast::clamp(_11278 / _321._m29[_15085]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15215 = _11367;
                                            }
                                            _15219 = mix(_15215, _15208, _11032);
                                        }
                                        else
                                        {
                                            float _15220;
                                            if (_11162)
                                            {
                                                _15220 = mix(1.0, _15208, _11032);
                                            }
                                            else
                                            {
                                                _15220 = _15208;
                                            }
                                            _15219 = _15220;
                                        }
                                        _15218 = _15219;
                                    }
                                    else
                                    {
                                        _15218 = _15208;
                                    }
                                    _15230 = _15218;
                                    _15221 = true;
                                    break;
                                }
                                else
                                {
                                    _15230 = _15234;
                                    _15221 = false;
                                    break;
                                }
                            }
                            if (_15221)
                            {
                                _15229 = _15230;
                                break;
                            }
                            _15229 = 1.0;
                            break;
                        } while(false);
                        float _10882 = _15248 * _15229;
                        if (_10882 <= 0.0)
                        {
                            _16533 = _15229;
                            _16388 = _15087;
                            _16387 = _15086;
                            continue;
                        }
                        float3 _11387 = (_321._m29[_15085]._m1.xyz * _321._m29[_15085]._m1.w) * _321._m13;
                        float3 _11400 = powr(fast::max(mix(float3(dot(_11387, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11387, float3(_321._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _16533 = _15229;
                        _16388 = _15087 + ((_11400 * _15202) * _10882);
                        _16387 = _15086 + (((_11400 * _10882) * _14629.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10836 + _3253), _15017)), _15016.w));
                    }
                    _15094 = _15086;
                    _15089 = _15087;
                    _15088 = _8671;
                }
                else
                {
                    _15094 = float3(0.0);
                    _15089 = float3(0.0);
                    _15088 = float3(0.0);
                }
                float3 _15103;
                float3 _15104;
                float3 _15105;
                if (_8220 > 0.0)
                {
                    float3 _8258 = float3(_8220);
                    bool _11452;
                    if (_3268)
                    {
                        _11452 = (_985._m7 & 120) == 0;
                    }
                    else
                    {
                        _11452 = _3268;
                    }
                    float3 _11455 = fast::normalize(_3248._m1);
                    float3 _15091;
                    _15091 = float3(0.0);
                    float3 _16389;
                    for (int _15090 = 0; _15090 < _321._m27; _15091 = _16389, _15090++)
                    {
                        float _11468 = dot(_321._m29[_15090]._m0.xyz, _11455);
                        float _15180;
                        if (_11452)
                        {
                            _15180 = fast::max(0.0, _11468);
                        }
                        else
                        {
                            _15180 = abs(_11468);
                        }
                        if (_15180 <= 0.0)
                        {
                            _16389 = _15091;
                            continue;
                        }
                        float _15182;
                        if (_321._m29[_15090]._m5 > 0.0)
                        {
                            _15182 = mix(1.0, _1575.sample(_1575Smplr, (((_3248._m0.xy + (_321._m41.xy * (_321._m41.z - _3248._m0.z))) - _321._m40.xy) * _321._m40.zw), level(0.0)).x, _321._m29[_15090]._m5 * fast::clamp(1.0 - ((_3248._m0.z - _321._m41.z) * _321._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15182 = 1.0;
                        }
                        float _15195;
                        if (_15182 > 0.0)
                        {
                            float _15185;
                            do
                            {
                                int _11584 = _321._m29[_15090]._m3 - 1;
                                if (_11584 < 0)
                                {
                                    _15185 = 1.0;
                                    break;
                                }
                                float4 _11665 = _321._m29[_15090]._m7[_11584] * float4(_3248._m0 + (_11455 * _321._m29[_15090]._m2[_11584 / 4][spvSMod(_11584, 4)]), 1.0);
                                float _11668 = _11665.x * 0.5;
                                float _11669 = _11668 + 0.5;
                                float _11672 = _11665.y * 0.5;
                                float _11673 = 0.5 - _11672;
                                float _11675 = _11665.z;
                                float _11693 = fast::min(fast::min(_11669, _11673), fast::min(0.5 - _11668, _11672 + 0.5)) - ((float2(1.0) / float2(int3(_1690.get_width(), _1690.get_height(), _1690.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_11693, 0.0) || _11693 < 0.0))
                                {
                                    _15185 = 1.0;
                                    break;
                                }
                                float4 _11620 = float4(_11669, _11673, float(_321._m29[_15090]._m4 + _11584), _11675);
                                float _11622 = _1690.sample_compare(_1690Smplr, _11620.xy, uint(rint(_11620.z)), _11675);
                                float _15184;
                                if (_321._m29[_15090]._m6 > 0.0)
                                {
                                    _15184 = mix(1.0, _11622, fast::clamp(_11693 / _321._m29[_15090]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15184 = _11622;
                                }
                                _15185 = _15184;
                                break;
                            } while(false);
                            _15195 = _15182 * _15185;
                        }
                        else
                        {
                            _15195 = _15182;
                        }
                        float3 _11715 = (_321._m29[_15090]._m1.xyz * _321._m29[_15090]._m1.w) * _321._m13;
                        _16389 = _15091 + ((powr(fast::max(mix(float3(dot(_11715, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11715, float3(_321._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15180) * _15195);
                    }
                    _15105 = mix(_15088, _3248._m9, _8258);
                    _15104 = mix(_15089, _3248._m10 + _15091, _8258);
                    _15103 = _15094 * (1.0 - _8220);
                }
                else
                {
                    _15105 = _15088;
                    _15104 = _15089;
                    _15103 = _15094;
                }
                float4 _3524 = out.m_3242;
                float3 _11749 = powr(fast::max((powr(fast::max(_3524.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15105 * (1.0 - (in.m_3220 * _321._m16))) + _15104, float3(_985._m19))) + (_15103 * _985._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3242.x = _11749.x;
                out.m_3242.y = _11749.y;
                out.m_3242.z = _11749.z;
            }
            if ((_985._m14 & 262144) == 262144)
            {
                float4 _3550 = out.m_3242;
                float3 _3552 = _3550.xyz + (_14914.xyz * _985._m20);
                out.m_3242.x = _3552.x;
                out.m_3242.y = _3552.y;
                out.m_3242.z = _3552.z;
            }
            float4 _3560 = out.m_3242;
            float4 _15178;
            do
            {
                float _11877 = _321._m6.w * _321._m34;
                float3 _11951 = transpose(float3x3(_321._m2[0].xyz, _321._m2[1].xyz, _321._m2[2].xyz)) * _321._m2[3].xyz;
                float3 _11952 = -_11951;
                float _11904 = _11952.z;
                float _11908 = fast::min(_11904, _3248._m0.z);
                float _11912 = fast::max(_11904, _3248._m0.z);
                float _11915 = _11912 - _11908;
                float _15155;
                if (_11915 > 1.0)
                {
                    _15155 = ((fast::min(_11912, _321._m35) - fast::min(_11908, _321._m35)) + (_321._m37 * (exp((-fast::max(fast::max(_11908, _321._m35) - _321._m35, 0.0)) / _321._m37) - exp((-fast::max(fast::max(_11912, _321._m35) - _321._m35, 0.0)) / _321._m37)))) / _11915;
                }
                else
                {
                    _15155 = exp((-fast::max((0.5 * (_11908 + _11912)) - _321._m35, 0.0)) / _321._m37);
                }
                float _11891 = _11877 * smoothstep(_321._m7.x, fast::max(_321._m7.y, _321._m7.x + 1.0), _3258 * mix(_15155, 1.0, _321._m36));
                float _15160;
                do
                {
                    if (_321._m6.w <= 0.0)
                    {
                        _15160 = 0.0;
                        break;
                    }
                    float _15156;
                    do
                    {
                        if (_321._m28.y <= 0.0)
                        {
                            _15156 = 0.0;
                            break;
                        }
                        _15156 = smoothstep(_321._m28.x, fast::max(_321._m28.y, _321._m28.x + 1.0), distance(_11952, _3248._m0));
                        break;
                    } while(false);
                    float _15159;
                    do
                    {
                        if (_321._m7.w <= 0.0)
                        {
                            _15159 = 0.0;
                            break;
                        }
                        float _15158;
                        _15158 = 0.0;
                        for (int _15157 = 0; _15157 < 16; )
                        {
                            float2 _12119 = mix(_11952.xy, _3248._m0.xy, float2((float(_15157) + 0.5) * 0.0625));
                            float2 _12130 = fast::min(_12119 - _321._m8.xy, _321._m8.zw - _12119);
                            _15158 += (1.0 - smoothstep(0.0, _321._m7.w, fast::min(_12130.x, _12130.y)));
                            _15157++;
                            continue;
                        }
                        _15159 = 1.0 - exp(-(((_15158 * 0.375) * distance(_11952.xy, _3248._m0.xy)) / _321._m7.w));
                        break;
                    } while(false);
                    _15160 = _321._m6.w * fast::max(_15156, _15159);
                    break;
                } while(false);
                float _15167;
                if ((_985._m14 & 16777216) == 16777216)
                {
                    _15167 = 1.0 - smoothstep(_985._m24, _985._m25, _3258);
                }
                else
                {
                    _15167 = 1.0;
                }
                if ((_985._m14 & 67108864) == 67108864)
                {
                    float3 _11791 = mix(_3560.xyz, _321._m6.xyz, float3(_11891));
                    float4 _14865;
                    _14865.x = _11791.x;
                    _14865.y = _11791.y;
                    _14865.z = _11791.z;
                    float3 _12170 = fast::normalize(_3248._m0 + _11951);
                    float4 _12204 = _883.sample(_883Smplr, float3(-_12170.x, _12170.yz));
                    float _12227 = fast::max(dot(_12170, _321._m31.xyz), 0.0);
                    float _12231 = 1.0 - abs(_12170.z);
                    float _15173;
                    do
                    {
                        if (_321._m7.z <= 0.0)
                        {
                            _15173 = 0.0;
                            break;
                        }
                        float3 _12286 = fast::normalize(_12170);
                        float _12288 = _12286.z;
                        float _15172;
                        if (_12288 > 0.0)
                        {
                            _15172 = fast::clamp((fast::max(_321._m35 - _11904, 0.0) + (_321._m37 * exp((-fast::max(fast::max(_11904, _321._m35) - _321._m35, 0.0)) / _321._m37))) / (_12288 * _321._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15172 = 1.0;
                        }
                        _15173 = (_11877 * (1.0 - smoothstep(0.0, _321._m7.z, _12288))) * mix(_15172, 1.0, _321._m36);
                        break;
                    } while(false);
                    _15178 = float4(mix(_14865.xyz, mix((_12204.xyz * _321._m30.xyz) + (_321._m33.xyz * ((((((_12227 * _12227) * _12227) * _12227) * _12231) * _12231) + (0.5 * powr(_12227, 64.0)))), _321._m6.xyz, float3(fast::max(_15173, _321._m6.w * _321._m30.w))), float3(_15160)), _3560.w * _15167);
                    break;
                }
                float4 _15179;
                if (_985._m26 < 0.0)
                {
                    float3 _11828 = mix(_3560.xyz, _321._m6.xyz, float3(_11891));
                    float4 _14887 = _3560;
                    _14887.x = _11828.x;
                    _14887.y = _11828.y;
                    _14887.z = _11828.z;
                    float3 _12371 = fast::normalize(_3248._m0 + _11951);
                    float4 _12405 = _883.sample(_883Smplr, float3(-_12371.x, _12371.yz));
                    float _12428 = fast::max(dot(_12371, _321._m31.xyz), 0.0);
                    float _12432 = 1.0 - abs(_12371.z);
                    float _15169;
                    do
                    {
                        if (_321._m7.z <= 0.0)
                        {
                            _15169 = 0.0;
                            break;
                        }
                        float3 _12487 = fast::normalize(_12371);
                        float _12489 = _12487.z;
                        float _15168;
                        if (_12489 > 0.0)
                        {
                            _15168 = fast::clamp((fast::max(_321._m35 - _11904, 0.0) + (_321._m37 * exp((-fast::max(fast::max(_11904, _321._m35) - _321._m35, 0.0)) / _321._m37))) / (_12489 * _321._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15168 = 1.0;
                        }
                        _15169 = (_11877 * (1.0 - smoothstep(0.0, _321._m7.z, _12489))) * mix(_15168, 1.0, _321._m36);
                        break;
                    } while(false);
                    float3 _11841 = mix(_14887.xyz, mix((_12405.xyz * _321._m30.xyz) + (_321._m33.xyz * ((((((_12428 * _12428) * _12428) * _12428) * _12432) * _12432) + (0.5 * powr(_12428, 64.0)))), _321._m6.xyz, float3(fast::max(_15169, _321._m6.w * _321._m30.w))), float3(_15160));
                    float4 _14900 = _14887;
                    _14900.x = _11841.x;
                    _14900.y = _11841.y;
                    _14900.z = _11841.z;
                    _15179 = _14900;
                }
                else
                {
                    _15179 = mix(float4(_985._m26, _985._m26, _985._m26, _985._m27), _3560, float4(((1.0 - _11891) * (1.0 - _15160)) * _15167));
                }
                _15178 = _15179;
                break;
            } while(false);
            out.m_3242 = _15178;
        }
        if (_321._m26 == 1)
        {
            float3 _15875;
            do
            {
                int3 _12616 = clamp(int3(floor(((_3248._m0 - _321._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_321._m5._m3.xyz) - int3(1));
                int _12643 = (((((_12616.z * int(_321._m5._m3.y)) + _12616.y) * int(_321._m5._m3.x)) + _12616.x) * 2) + 1;
                if (_1308._m0[_12643] < 3)
                {
                    _15875 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1308._m0[_12643] < 6)
                    {
                        _15875 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1308._m0[_12643] < 9)
                        {
                            _15875 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _15875 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3242.x = _15875.x;
            out.m_3242.y = _15875.y;
            out.m_3242.z = _15875.z;
        }
        break;
    } while(false);
    return out;
}


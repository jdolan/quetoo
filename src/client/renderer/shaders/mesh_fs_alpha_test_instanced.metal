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

struct _327
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _332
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

struct _334
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _327 _m5;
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
    _332 _m29[2];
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

struct _1037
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

struct _1387
{
    int _m0[1];
};

struct _1404
{
    int _m0[1];
};

struct _2848
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2850
{
    int _m0;
    _2848 _m1[1];
};

struct _2880
{
    int _m0;
    _2848 _m1[1];
};

struct _2887
{
    uint4 _m0[4];
    float _m1;
};

constant float _15708 = {};
constant float3 _15717 = {};
constant float4 _15742 = {};
constant float4 _17644 = {};

constant spvUnsafeArray<float2, 16> _2467 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3481 [[color(0)]];
    float m_3440 [[color(1)]];
};

struct main0_in
{
    float3 m_3487_m0 [[user(locn0)]];
    float3 m_3487_m1 [[user(locn1)]];
    float3 m_3487_m2 [[user(locn2)]];
    float3 m_3487_m3 [[user(locn3)]];
    float3 m_3487_m4 [[user(locn4)]];
    float3 m_3487_m5 [[user(locn5)]];
    float2 m_3487_m6 [[user(locn6)]];
    float3 m_3487_m7 [[user(locn7)]];
    float4 m_3487_m8 [[user(locn8)]];
    float3 m_3487_m9 [[user(locn9)]];
    float3 m_3487_m10 [[user(locn10)]];
    float m_3487_m11 [[user(locn11)]];
    float m_3445 [[user(locn12), flat]];
    float m_3429 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _334& _336 [[buffer(0)]], constant _2887& _2889 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _2850& _2852 [[buffer(3)]], const device _2880& _2882 [[buffer(4)]], const device _1387& _1389 [[buffer(5)]], const device _1404& _1406 [[buffer(6)]], texture2d_array<float> _1014 [[texture(0)]], depth2d<float> _2200 [[texture(1)]], depth2d<float> _2211 [[texture(2)]], depth2d<float> _2222 [[texture(3)]], depth2d<float> _2233 [[texture(4)]], depth2d<float> _2244 [[texture(5)]], depth2d<float> _2251 [[texture(6)]], texture3d<float> _1463 [[texture(7)]], texture3d<float> _1478 [[texture(8)]], texturecube<float> _909 [[texture(9)]], texture2d<float> _1176 [[texture(10)]], texture2d<float> _1180 [[texture(11)]], depth2d_array<float> _1770 [[texture(12)]], texture2d<float> _1655 [[texture(13)]], sampler _1014Smplr [[sampler(0)]], sampler _2200Smplr [[sampler(1)]], sampler _2211Smplr [[sampler(2)]], sampler _2222Smplr [[sampler(3)]], sampler _2233Smplr [[sampler(4)]], sampler _2244Smplr [[sampler(5)]], sampler _2251Smplr [[sampler(6)]], sampler _1463Smplr [[sampler(7)]], sampler _1478Smplr [[sampler(8)]], sampler _909Smplr [[sampler(9)]], sampler _1176Smplr [[sampler(10)]], sampler _1180Smplr [[sampler(11)]], sampler _1770Smplr [[sampler(12)]], sampler _1655Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3487 = {};
    _3487._m0 = in.m_3487_m0;
    _3487._m1 = in.m_3487_m1;
    _3487._m2 = in.m_3487_m2;
    _3487._m3 = in.m_3487_m3;
    _3487._m4 = in.m_3487_m4;
    _3487._m5 = in.m_3487_m5;
    _3487._m6 = in.m_3487_m6;
    _3487._m7 = in.m_3487_m7;
    _3487._m8 = in.m_3487_m8;
    _3487._m9 = in.m_3487_m9;
    _3487._m10 = in.m_3487_m10;
    _3487._m11 = in.m_3487_m11;
    do
    {
        out.m_3440 = gl_FragCoord.z;
        bool _3447 = in.m_3445 > 0.0;
        bool _3456;
        if (_3447)
        {
            _3456 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3445;
        }
        else
        {
            _3456 = _3447;
        }
        if (_3456)
        {
            discard_fragment();
        }
        bool _3461 = in.m_3445 < 0.0;
        bool _3471;
        if (_3461)
        {
            _3471 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3445);
        }
        else
        {
            _3471 = _3461;
        }
        if (_3471)
        {
            discard_fragment();
        }
        if (_336._m25 != 0)
        {
            out.m_3481 = float4(1.0);
            break;
        }
        float3 _3492 = fast::normalize(-_3487._m2);
        float _3497 = length(_3487._m2);
        bool _3507 = _1039._m14 == 0;
        if (_3507)
        {
            float3 _3963 = float3(_3487._m6, 0.0);
            float4 _3964 = _1014.sample(_1014Smplr, _3963.xy, uint(rint(_3963.z)));
            if ((_1039._m7 & 1024) == 1024)
            {
                if (_3964.w < _1039._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16486;
            do
            {
                if (int3(_1014.get_width(), _1014.get_height(), _1014.get_array_size()).z < 4)
                {
                    _16486 = float4(0.0);
                    break;
                }
                float3 _3981 = float3(_3487._m6, 3.0);
                _16486 = _1014.sample(_1014Smplr, _3981.xy, uint(rint(_3981.z)));
                break;
            } while(false);
            float3 _3542 = _3964.xyz * (1.0 - _16486.w);
            _3964.x = _3542.x;
            _3964.y = _3542.y;
            _3964.z = _3542.z;
            float3 _3561 = _3964.xyz + ((_1039._m33[0] * _16486.x).xyz * _16486.w);
            float4 _15077 = _3964;
            _15077.x = _3561.x;
            _15077.y = _3561.y;
            _15077.z = _3561.z;
            float3 _3580 = _15077.xyz + ((_1039._m33[1] * _16486.y).xyz * _16486.w);
            float4 _15085 = _15077;
            _15085.x = _3580.x;
            _15085.y = _3580.y;
            _15085.z = _3580.z;
            float3 _3599 = _15085.xyz + ((_1039._m33[2] * _16486.z).xyz * _16486.w);
            float4 _15093 = _15085;
            _15093.x = _3599.x;
            _15093.y = _3599.y;
            _15093.z = _3599.z;
            float4 _16491;
            if (_336._m26 == 2)
            {
                float3 _16489;
                do
                {
                    int3 _4044 = clamp(int3(floor(((_3487._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4071 = (((((_4044.z * int(_336._m5._m3.y)) + _4044.y) * int(_336._m5._m3.x)) + _4044.x) * 2) + 1;
                    if (_1389._m0[_4071] < 3)
                    {
                        _16489 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_4071] < 6)
                        {
                            _16489 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1389._m0[_4071] < 9)
                            {
                                _16489 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16489 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3993 = _16489 * (0.5 + dot(_15093.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15102 = _15093;
                _15102.x = _3993.x;
                _15102.y = _3993.y;
                _15102.z = _3993.z;
                _16491 = _15102;
            }
            else
            {
                _16491 = _15093;
            }
            out.m_3481 = _16491 * _3487._m8;
            float _4108 = fast::clamp((_3497 - _336._m17) * 0.0078125, 0.0, 1.0);
            float3 _16629;
            float3 _16630;
            float3 _16635;
            float4 _16650;
            float3 _16654;
            if (_4108 < 1.0)
            {
                float4 _16557;
                float3 _16558;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _16558 = fast::normalize(_3487._m3);
                    _16557 = float4(_16491.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _4240 = float3(_3487._m6, 1.0);
                    float3 _4251 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _4276 = float3(_3487._m6, 2.0);
                    float4 _4277 = _1014.sample(_1014Smplr, _4276.xy, uint(rint(_4276.z)));
                    float3 _4282 = _4277.xyz * _1039._m10;
                    float4 _15108;
                    _15108.x = _4282.x;
                    _15108.y = _4282.y;
                    _15108.z = _4282.z;
                    float2 _4309;
                    _4309.x = _1014.calculate_clamped_lod(_1014Smplr, _3487._m6);
                    _4309.y = _1014.calculate_unclamped_lod(_1014Smplr, _3487._m6);
                    float _4331 = powr(1.0 + (_1039._m11 * _4277.w), 4.0);
                    _16558 = fast::normalize(float3x3(_3487._m4, _3487._m5, _3487._m3) * (((_1014.sample(_1014Smplr, _4240.xy, uint(rint(_4240.z))).xyz * 2.0) - float3(1.0)) * _4251));
                    _16557 = float4(_15108.xyz * powr((_4331 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4331 * fast::min(1.0 / (1.0 + (_4331 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4240.xy, uint(rint(_4240.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4251), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4331 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4240.xy, uint(rint(_4240.z)), level(fast::max(1.0, _4309.x))).xyz * 2.0) - float3(1.0)) * _4251), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4402 = powr(fast::max(_16557.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15123 = _16557;
                _15123.x = _4402.x;
                _15123.y = _4402.y;
                _15123.z = _4402.z;
                float _4410 = fract(sin(dot(_3487._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4120 = sin(_4410);
                float _4122 = cos(_4410);
                float3 _4525 = fast::normalize(_3487._m1);
                float _4546 = 0.5 * _4525.z;
                float4 _4584 = _1478.sample(_1478Smplr, _3487._m7);
                float4 _4591 = _1478.sample(_1478Smplr, _3487._m7);
                float _4556 = fast::max(0.25, _4584.y) * (1.0 - (_4591.x * _336._m16));
                float3 _16560;
                _16560 = float3(0.0);
                for (int _16559 = 0; _16559 < _336._m27; )
                {
                    float3 _4644 = (_336._m29[_16559]._m1.xyz * _336._m29[_16559]._m1.w) * _336._m13;
                    _16560 += (powr(fast::max(mix(float3(dot(_4644, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4644, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16559]._m0.z, 0.0));
                    _16559++;
                    continue;
                }
                float3 _4579 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _4525, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _4556, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4546)) + (((_16560 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4556), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4546));
                float3 _16572;
                float3 _16575;
                if (_336._m23 == 0)
                {
                    int3 _4685 = clamp(int3(floor(((_3487._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4706 = ((((_4685.z * int(_336._m5._m3.y)) + _4685.y) * int(_336._m5._m3.x)) + _4685.x) * 2;
                    int _4712 = _4706 + 1;
                    float3 _16573;
                    float3 _16576;
                    _16576 = float3(0.0);
                    _16573 = float3(0.0);
                    float3 _17183;
                    float3 _17184;
                    for (int _16561 = 0; _16561 < _1389._m0[_4712]; _16576 = _17184, _16573 = _17183, _16561++)
                    {
                        int _4455 = _1389._m0[_4706] + _16561;
                        do
                        {
                            float3 _4749 = _2852._m1[_1406._m0[_4455]]._m0.xyz - _3487._m0;
                            float _4758 = fast::clamp(1.0 - (length(_4749) / _2852._m1[_1406._m0[_4455]]._m0.w), 0.0, 1.0);
                            if (_4758 <= 0.0)
                            {
                                _17184 = _16576;
                                _17183 = _16573;
                                break;
                            }
                            float3 _4772 = fast::normalize(_336._m2 * float4(_4749, 0.0)).xyz;
                            float _4787 = dot(_4772, _16558);
                            float _17031;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _17031 = abs(_4787);
                            }
                            else
                            {
                                _17031 = fast::max(0.0, _4787);
                            }
                            if ((_4758 * _17031) <= 0.0)
                            {
                                _17184 = _16576;
                                _17183 = _16573;
                                break;
                            }
                            float3 _4859 = (_2852._m1[_1406._m0[_4455]]._m1.xyz * _2852._m1[_1406._m0[_4455]]._m1.w) * _336._m13;
                            float3 _4872 = powr(fast::max(mix(float3(dot(_4859, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4859, float3(_336._m14)) * _4758, float3(0.0)), float3(2.2000000476837158203125));
                            float _17089;
                            do
                            {
                                if (_2852._m1[_1406._m0[_4455]]._m2.x < 0.0)
                                {
                                    _17089 = 1.0;
                                    break;
                                }
                                float2 _4935 = float2(int2(_2200.get_width(), _2200.get_height()));
                                float2 _4942 = _2852._m1[_1406._m0[_4455]]._m2 / _4935;
                                float3 _4952 = _3487._m0 - _2852._m1[_1406._m0[_4455]]._m0.xyz;
                                float _4964 = ((_2852._m1[_1406._m0[_4455]]._m0.w * 3.0) * (length(_4952) / _2852._m1[_1406._m0[_4455]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4986 = (_3487._m0 + ((_3487._m1 * _4964) * (1.0 - fast::max(dot(_3487._m1, fast::normalize(-_4952)), 0.0)))) - _2852._m1[_1406._m0[_4455]]._m0.xyz;
                                float _4992 = length(_4986) / _2852._m1[_1406._m0[_4455]]._m0.w;
                                float3 _5123 = abs(_4986);
                                float _5125 = _5123.x;
                                float _5127 = _5123.y;
                                bool _5128 = _5125 >= _5127;
                                bool _5136;
                                if (_5128)
                                {
                                    _5136 = _5125 >= _5123.z;
                                }
                                else
                                {
                                    _5136 = _5128;
                                }
                                int _17034;
                                if (_5136)
                                {
                                    _17034 = (_4986.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5162 = _5127 >= _5125;
                                    bool _5170;
                                    if (_5162)
                                    {
                                        _5170 = _5127 >= _5123.z;
                                    }
                                    else
                                    {
                                        _5170 = _5162;
                                    }
                                    int _17036;
                                    if (_5170)
                                    {
                                        _17036 = (_4986.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17036 = (_4986.z > 0.0) ? 4 : 5;
                                    }
                                    _17034 = _17036;
                                }
                                float3 _17039;
                                float3 _17044;
                                if (_17034 == 0)
                                {
                                    _17044 = float3(0.0, -1.0, 0.0);
                                    _17039 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17040;
                                    float3 _17045;
                                    if (_17034 == 1)
                                    {
                                        _17045 = float3(0.0, -1.0, 0.0);
                                        _17040 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17041;
                                        float3 _17046;
                                        if (_17034 == 2)
                                        {
                                            _17046 = float3(0.0, 0.0, 1.0);
                                            _17041 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5234 = _17034 == 3;
                                            float3 _17042;
                                            if (_5234)
                                            {
                                                _17042 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17042 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17034 == 4));
                                            }
                                            _17046 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5234));
                                            _17041 = _17042;
                                        }
                                        _17045 = _17046;
                                        _17040 = _17041;
                                    }
                                    _17044 = _17045;
                                    _17039 = _17040;
                                }
                                float2 _5004 = float2(0.5) / _4935;
                                float2 _5007 = _4942 + _5004;
                                float2 _5013 = (_4942 + float2(0.03125)) - _5004;
                                float _5020 = _4758 * fast::clamp(1.0 - (_3497 * 0.00048828125), 0.0, 1.0);
                                int _17049;
                                if (_5020 > 0.300000011920928955078125)
                                {
                                    _17049 = 1;
                                }
                                else
                                {
                                    _17049 = (_5020 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5033 = max(1, (_336._m18 / _17049));
                                float _17051;
                                _17051 = 0.0;
                                float _5107;
                                for (int _17050 = 0; _17050 < _5033; _17051 = _5107, _17050++)
                                {
                                    float3 _5079 = _4986 + (((_17039 * ((_4122 * _2467[_17050].x) - (_4120 * _2467[_17050].y))) - (_17044 * ((_4120 * _2467[_17050].x) + (_4122 * _2467[_17050].y)))) * _4964);
                                    float3 _5251 = abs(_5079);
                                    float _5253 = _5251.x;
                                    float _5255 = _5251.y;
                                    bool _5256 = _5253 >= _5255;
                                    bool _5264;
                                    if (_5256)
                                    {
                                        _5264 = _5253 >= _5251.z;
                                    }
                                    else
                                    {
                                        _5264 = _5256;
                                    }
                                    float _17052;
                                    float _17057;
                                    float _17062;
                                    int _17067;
                                    if (_5264)
                                    {
                                        bool _5270 = _5079.x > 0.0;
                                        float _17053;
                                        if (_5270)
                                        {
                                            _17053 = -_5079.z;
                                        }
                                        else
                                        {
                                            _17053 = _5079.z;
                                        }
                                        _17067 = _5270 ? 0 : 1;
                                        _17062 = _5253;
                                        _17057 = -_5079.y;
                                        _17052 = _17053;
                                    }
                                    else
                                    {
                                        bool _5290 = _5255 >= _5253;
                                        bool _5298;
                                        if (_5290)
                                        {
                                            _5298 = _5255 >= _5251.z;
                                        }
                                        else
                                        {
                                            _5298 = _5290;
                                        }
                                        float _17054;
                                        float _17059;
                                        float _17064;
                                        int _17069;
                                        if (_5298)
                                        {
                                            bool _5304 = _5079.y > 0.0;
                                            float _17060;
                                            if (_5304)
                                            {
                                                _17060 = _5079.z;
                                            }
                                            else
                                            {
                                                _17060 = -_5079.z;
                                            }
                                            _17069 = _5304 ? 2 : 3;
                                            _17064 = _5255;
                                            _17059 = _17060;
                                            _17054 = _5079.x;
                                        }
                                        else
                                        {
                                            bool _5322 = _5079.z > 0.0;
                                            float _17056;
                                            if (_5322)
                                            {
                                                _17056 = _5079.x;
                                            }
                                            else
                                            {
                                                _17056 = -_5079.x;
                                            }
                                            _17069 = _5322 ? 4 : 5;
                                            _17064 = _5251.z;
                                            _17059 = -_5079.y;
                                            _17054 = _17056;
                                        }
                                        _17067 = _17069;
                                        _17062 = _17064;
                                        _17057 = _17059;
                                        _17052 = _17054;
                                    }
                                    float2 _5347 = (float2(_17052, _17057) / float2(2.0 * _17062)) + float2(0.5);
                                    _5347.y = 1.0 - _5347.y;
                                    float3 _5103 = float3(fast::clamp(_4942 + (_5347 * float2(0.03125)), _5007, _5013), _4992);
                                    float _17072;
                                    do
                                    {
                                        if (_17067 == 0)
                                        {
                                            _17072 = _2200.sample_compare(_2200Smplr, _5103.xy, _4992);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17067 == 1)
                                            {
                                                _17072 = _2211.sample_compare(_2211Smplr, _5103.xy, _4992);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17067 == 2)
                                                {
                                                    _17072 = _2222.sample_compare(_2222Smplr, _5103.xy, _4992);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17067 == 3)
                                                    {
                                                        _17072 = _2233.sample_compare(_2233Smplr, _5103.xy, _4992);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17067 == 4)
                                                        {
                                                            _17072 = _2244.sample_compare(_2244Smplr, _5103.xy, _4992);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17072 = _2251.sample_compare(_2251Smplr, _5103.xy, _4992);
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
                                    _5107 = _17051 + _17072;
                                }
                                _17089 = _17051 / float(_5033);
                                break;
                            } while(false);
                            if (_17089 <= 0.0)
                            {
                                _17184 = _16576;
                                _17183 = _16573;
                                break;
                            }
                            _17184 = _16576 + ((_4872 * _17031) * _17089);
                            _17183 = _16573 + (((_4872 * _17089) * _15123.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4772 + _3492), _16558)), _16557.w));
                            break;
                        } while(false);
                    }
                    _16575 = _16576;
                    _16572 = _16573;
                }
                else
                {
                    _16575 = float3(0.0);
                    _16572 = float3(0.0);
                }
                float3 _16571;
                float3 _16574;
                _16574 = _16575;
                _16571 = _16572;
                spvUnsafeArray<uint4, 4> _4423;
                float3 _17376;
                float3 _17377;
                for (int _16562 = 0; _16562 < _2882._m0; _16574 = _17377, _16571 = _17376, _16562++)
                {
                    _4423[0] = _2889._m0[0u];
                    _4423[1] = _2889._m0[1u];
                    _4423[2] = _2889._m0[2u];
                    _4423[3] = _2889._m0[3u];
                    if ((_4423[_16562 >> 7][(_16562 >> 5) & 3] & (1u << uint(_16562 & 31))) != 0u)
                    {
                        float3 _17003;
                        float3 _17004;
                        do
                        {
                            float3 _5473 = _2882._m1[_16562]._m0.xyz - _3487._m0;
                            float _5482 = fast::clamp(1.0 - (length(_5473) / _2882._m1[_16562]._m0.w), 0.0, 1.0);
                            if (_5482 <= 0.0)
                            {
                                _17004 = _16574;
                                _17003 = _16571;
                                break;
                            }
                            float3 _5496 = fast::normalize(_336._m2 * float4(_5473, 0.0)).xyz;
                            float _5511 = dot(_5496, _16558);
                            float _16851;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16851 = abs(_5511);
                            }
                            else
                            {
                                _16851 = fast::max(0.0, _5511);
                            }
                            if ((_5482 * _16851) <= 0.0)
                            {
                                _17004 = _16574;
                                _17003 = _16571;
                                break;
                            }
                            float3 _5583 = (_2882._m1[_16562]._m1.xyz * _2882._m1[_16562]._m1.w) * _336._m13;
                            float3 _5596 = powr(fast::max(mix(float3(dot(_5583, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5583, float3(_336._m14)) * _5482, float3(0.0)), float3(2.2000000476837158203125));
                            float _16909;
                            do
                            {
                                if (_2882._m1[_16562]._m2.x < 0.0)
                                {
                                    _16909 = 1.0;
                                    break;
                                }
                                float2 _5659 = float2(int2(_2200.get_width(), _2200.get_height()));
                                float2 _5666 = _2882._m1[_16562]._m2 / _5659;
                                float3 _5676 = _3487._m0 - _2882._m1[_16562]._m0.xyz;
                                float _5688 = ((_2882._m1[_16562]._m0.w * 3.0) * (length(_5676) / _2882._m1[_16562]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5710 = (_3487._m0 + ((_3487._m1 * _5688) * (1.0 - fast::max(dot(_3487._m1, fast::normalize(-_5676)), 0.0)))) - _2882._m1[_16562]._m0.xyz;
                                float _5716 = length(_5710) / _2882._m1[_16562]._m0.w;
                                float3 _5847 = abs(_5710);
                                float _5849 = _5847.x;
                                float _5851 = _5847.y;
                                bool _5852 = _5849 >= _5851;
                                bool _5860;
                                if (_5852)
                                {
                                    _5860 = _5849 >= _5847.z;
                                }
                                else
                                {
                                    _5860 = _5852;
                                }
                                int _16854;
                                if (_5860)
                                {
                                    _16854 = (_5710.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5886 = _5851 >= _5849;
                                    bool _5894;
                                    if (_5886)
                                    {
                                        _5894 = _5851 >= _5847.z;
                                    }
                                    else
                                    {
                                        _5894 = _5886;
                                    }
                                    int _16856;
                                    if (_5894)
                                    {
                                        _16856 = (_5710.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16856 = (_5710.z > 0.0) ? 4 : 5;
                                    }
                                    _16854 = _16856;
                                }
                                float3 _16859;
                                float3 _16864;
                                if (_16854 == 0)
                                {
                                    _16864 = float3(0.0, -1.0, 0.0);
                                    _16859 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16860;
                                    float3 _16865;
                                    if (_16854 == 1)
                                    {
                                        _16865 = float3(0.0, -1.0, 0.0);
                                        _16860 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16861;
                                        float3 _16866;
                                        if (_16854 == 2)
                                        {
                                            _16866 = float3(0.0, 0.0, 1.0);
                                            _16861 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5958 = _16854 == 3;
                                            float3 _16862;
                                            if (_5958)
                                            {
                                                _16862 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16862 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16854 == 4));
                                            }
                                            _16866 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5958));
                                            _16861 = _16862;
                                        }
                                        _16865 = _16866;
                                        _16860 = _16861;
                                    }
                                    _16864 = _16865;
                                    _16859 = _16860;
                                }
                                float2 _5728 = float2(0.5) / _5659;
                                float2 _5731 = _5666 + _5728;
                                float2 _5737 = (_5666 + float2(0.03125)) - _5728;
                                float _5744 = _5482 * fast::clamp(1.0 - (_3497 * 0.00048828125), 0.0, 1.0);
                                int _16869;
                                if (_5744 > 0.300000011920928955078125)
                                {
                                    _16869 = 1;
                                }
                                else
                                {
                                    _16869 = (_5744 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5757 = max(1, (_336._m18 / _16869));
                                float _16871;
                                _16871 = 0.0;
                                float _5831;
                                for (int _16870 = 0; _16870 < _5757; _16871 = _5831, _16870++)
                                {
                                    float3 _5803 = _5710 + (((_16859 * ((_4122 * _2467[_16870].x) - (_4120 * _2467[_16870].y))) - (_16864 * ((_4120 * _2467[_16870].x) + (_4122 * _2467[_16870].y)))) * _5688);
                                    float3 _5975 = abs(_5803);
                                    float _5977 = _5975.x;
                                    float _5979 = _5975.y;
                                    bool _5980 = _5977 >= _5979;
                                    bool _5988;
                                    if (_5980)
                                    {
                                        _5988 = _5977 >= _5975.z;
                                    }
                                    else
                                    {
                                        _5988 = _5980;
                                    }
                                    float _16872;
                                    float _16877;
                                    float _16882;
                                    int _16887;
                                    if (_5988)
                                    {
                                        bool _5994 = _5803.x > 0.0;
                                        float _16873;
                                        if (_5994)
                                        {
                                            _16873 = -_5803.z;
                                        }
                                        else
                                        {
                                            _16873 = _5803.z;
                                        }
                                        _16887 = _5994 ? 0 : 1;
                                        _16882 = _5977;
                                        _16877 = -_5803.y;
                                        _16872 = _16873;
                                    }
                                    else
                                    {
                                        bool _6014 = _5979 >= _5977;
                                        bool _6022;
                                        if (_6014)
                                        {
                                            _6022 = _5979 >= _5975.z;
                                        }
                                        else
                                        {
                                            _6022 = _6014;
                                        }
                                        float _16874;
                                        float _16879;
                                        float _16884;
                                        int _16889;
                                        if (_6022)
                                        {
                                            bool _6028 = _5803.y > 0.0;
                                            float _16880;
                                            if (_6028)
                                            {
                                                _16880 = _5803.z;
                                            }
                                            else
                                            {
                                                _16880 = -_5803.z;
                                            }
                                            _16889 = _6028 ? 2 : 3;
                                            _16884 = _5979;
                                            _16879 = _16880;
                                            _16874 = _5803.x;
                                        }
                                        else
                                        {
                                            bool _6046 = _5803.z > 0.0;
                                            float _16876;
                                            if (_6046)
                                            {
                                                _16876 = _5803.x;
                                            }
                                            else
                                            {
                                                _16876 = -_5803.x;
                                            }
                                            _16889 = _6046 ? 4 : 5;
                                            _16884 = _5975.z;
                                            _16879 = -_5803.y;
                                            _16874 = _16876;
                                        }
                                        _16887 = _16889;
                                        _16882 = _16884;
                                        _16877 = _16879;
                                        _16872 = _16874;
                                    }
                                    float2 _6071 = (float2(_16872, _16877) / float2(2.0 * _16882)) + float2(0.5);
                                    _6071.y = 1.0 - _6071.y;
                                    float3 _5827 = float3(fast::clamp(_5666 + (_6071 * float2(0.03125)), _5731, _5737), _5716);
                                    float _16892;
                                    do
                                    {
                                        if (_16887 == 0)
                                        {
                                            _16892 = _2200.sample_compare(_2200Smplr, _5827.xy, _5716);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16887 == 1)
                                            {
                                                _16892 = _2211.sample_compare(_2211Smplr, _5827.xy, _5716);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16887 == 2)
                                                {
                                                    _16892 = _2222.sample_compare(_2222Smplr, _5827.xy, _5716);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16887 == 3)
                                                    {
                                                        _16892 = _2233.sample_compare(_2233Smplr, _5827.xy, _5716);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16887 == 4)
                                                        {
                                                            _16892 = _2244.sample_compare(_2244Smplr, _5827.xy, _5716);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16892 = _2251.sample_compare(_2251Smplr, _5827.xy, _5716);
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
                                    _5831 = _16871 + _16892;
                                }
                                _16909 = _16871 / float(_5757);
                                break;
                            } while(false);
                            if (_16909 <= 0.0)
                            {
                                _17004 = _16574;
                                _17003 = _16571;
                                break;
                            }
                            _17004 = _16574 + ((_5596 * _16851) * _16909);
                            _17003 = _16571 + (((_5596 * _16909) * _15123.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5496 + _3492), _16558)), _16557.w));
                            break;
                        } while(false);
                        _17377 = _17004;
                        _17376 = _17003;
                    }
                    else
                    {
                        _17377 = _16574;
                        _17376 = _16571;
                    }
                }
                float3 _16625;
                do
                {
                    float4 _6247 = _1463.sample(_1463Smplr, _3487._m7);
                    float3 _6255 = ((_6247.xyz * 2.0) - float3(1.0)) * _336._m15;
                    float _6173 = length(_6255);
                    if (_6173 == 0.0)
                    {
                        _16625 = _16574;
                        break;
                    }
                    float _6199 = _6173 * ((dot(_3487._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _6255)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6199 == 0.0)
                    {
                        _16625 = _16574;
                        break;
                    }
                    float3 _6215 = (_3487._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                    float3 _6270 = floor(_6215);
                    float3 _6273 = _6215 - _6270;
                    float3 _6281 = (_6273 * _6273) * (float3(3.0) - (_6273 * 2.0));
                    float3 _6355 = fract(_6270 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6364 = _6355 + float3(dot(_6355, _6355.yxz + float3(19.1900005340576171875)));
                    float _6366 = _6364.x;
                    float _6368 = _6364.y;
                    float _6371 = _6364.z;
                    float3 _6398 = fract((_6270 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6407 = _6398 + float3(dot(_6398, _6398.yxz + float3(19.1900005340576171875)));
                    float _6409 = _6407.x;
                    float _6411 = _6407.y;
                    float _6414 = _6407.z;
                    float _6295 = _6281.x;
                    float3 _6441 = fract((_6270 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6450 = _6441 + float3(dot(_6441, _6441.yxz + float3(19.1900005340576171875)));
                    float _6452 = _6450.x;
                    float _6454 = _6450.y;
                    float _6457 = _6450.z;
                    float3 _6484 = fract((_6270 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6493 = _6484 + float3(dot(_6484, _6484.yxz + float3(19.1900005340576171875)));
                    float _6495 = _6493.x;
                    float _6497 = _6493.y;
                    float _6500 = _6493.z;
                    float _6313 = _6281.z;
                    float3 _6527 = fract((_6270 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6536 = _6527 + float3(dot(_6527, _6527.yxz + float3(19.1900005340576171875)));
                    float _6538 = _6536.x;
                    float _6540 = _6536.y;
                    float _6543 = _6536.z;
                    float3 _6570 = fract((_6270 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6579 = _6570 + float3(dot(_6570, _6570.yxz + float3(19.1900005340576171875)));
                    float _6581 = _6579.x;
                    float _6583 = _6579.y;
                    float _6586 = _6579.z;
                    float3 _6613 = fract((_6270 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6622 = _6613 + float3(dot(_6613, _6613.yxz + float3(19.1900005340576171875)));
                    float _6624 = _6622.x;
                    float _6626 = _6622.y;
                    float _6629 = _6622.z;
                    float3 _6656 = fract((_6270 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6665 = _6656 + float3(dot(_6656, _6656.yxz + float3(19.1900005340576171875)));
                    float _6667 = _6665.x;
                    float _6669 = _6665.y;
                    float _6672 = _6665.z;
                    float _6350 = mix(mix(mix(dot(_6273, float3(-1.0) + (fract(float3((_6366 + _6368) * _6371, (_6366 + _6371) * _6368, (_6368 + _6371) * _6366)) * 2.0)), dot(_6273 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6409 + _6411) * _6414, (_6409 + _6414) * _6411, (_6411 + _6414) * _6409)) * 2.0)), _6295), mix(dot(_6273 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6452 + _6454) * _6457, (_6452 + _6457) * _6454, (_6454 + _6457) * _6452)) * 2.0)), dot(_6273 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6495 + _6497) * _6500, (_6495 + _6500) * _6497, (_6497 + _6500) * _6495)) * 2.0)), _6295), _6313), mix(mix(dot(_6273 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6538 + _6540) * _6543, (_6538 + _6543) * _6540, (_6540 + _6543) * _6538)) * 2.0)), dot(_6273 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6581 + _6583) * _6586, (_6581 + _6586) * _6583, (_6583 + _6586) * _6581)) * 2.0)), _6295), mix(dot(_6273 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6624 + _6626) * _6629, (_6624 + _6629) * _6626, (_6626 + _6629) * _6624)) * 2.0)), dot(_6273 - float3(1.0), float3(-1.0) + (fract(float3((_6667 + _6669) * _6672, (_6667 + _6672) * _6669, (_6669 + _6672) * _6667)) * 2.0)), _6295), _6313), _6281.y);
                    _16625 = _16574 + fast::max(float3(0.0), ((_4579 + _16574) * _6199) * fast::clamp(powr(1.019999980926513671875 - abs(_6350), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6717 = (_1039._m7 & 112) != int(0u);
                bool _6721 = (_1039._m7 & 8) != int(0u);
                bool _6724 = _1039._m14 != 0;
                float3 _16627;
                float3 _16628;
                _16628 = _16625;
                _16627 = _16571;
                float3 _17390;
                float3 _17391;
                float _17536;
                float _16766;
                for (int _16626 = 0; _16626 < _336._m27; _16766 = _17536, _16628 = _17391, _16627 = _17390, _16626++)
                {
                    float3 _6744 = fast::normalize(_336._m2 * float4(_336._m29[_16626]._m0.xyz, 0.0)).xyz;
                    float _6748 = dot(_6744, _16558);
                    float _16734;
                    if ((_6717 || _6721) || _6724)
                    {
                        _16734 = abs(_6748);
                    }
                    else
                    {
                        _16734 = fast::max(0.0, _6748);
                    }
                    if (_16734 <= 0.0)
                    {
                        _17536 = _16766;
                        _17391 = _16628;
                        _17390 = _16627;
                        continue;
                    }
                    float _16780;
                    if (_336._m29[_16626]._m5 > 0.0)
                    {
                        float _6863 = mix(1.0, _1655.sample(_1655Smplr, (((_3487._m0.xy + (_336._m41.xy * (_336._m41.z - _3487._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16626]._m5 * fast::clamp(1.0 - ((_3487._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        if (_6863 <= 0.0)
                        {
                            _17536 = _16766;
                            _17391 = _16628;
                            _17390 = _16627;
                            continue;
                        }
                        _16780 = _6863;
                    }
                    else
                    {
                        _16780 = 1.0;
                    }
                    float _16761;
                    do
                    {
                        if (_336._m29[_16626]._m3 == 0)
                        {
                            _16761 = 1.0;
                            break;
                        }
                        float2 _6915 = float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy);
                        bool _16753;
                        float _16762;
                        int _16737 = 0;
                        for (;;)
                        {
                            if (_16737 < _336._m29[_16626]._m3)
                            {
                                int _6998 = _16737 / 4;
                                int _7000 = spvSMod(_16737, 4);
                                float4 _7016 = _336._m29[_16626]._m7[_16737] * float4(_3487._m0 + (_4525 * _336._m29[_16626]._m2[_6998][_7000]), 1.0);
                                float _7019 = _7016.x * 0.5;
                                float _7020 = _7019 + 0.5;
                                float _7023 = _7016.y * 0.5;
                                float _7024 = 0.5 - _7023;
                                float _7026 = _7016.z;
                                float3 _7027 = float3(_7020, _7024, _7026);
                                float _7043 = _6915.x * 2.0;
                                float _7044 = fast::min(fast::min(_7020, _7024), fast::min(0.5 - _7019, _7023 + 0.5)) - _7043;
                                if ((isunordered(_7044, 0.0) || _7044 < 0.0))
                                {
                                    _16737++;
                                    continue;
                                }
                                float _7092 = float(_336._m29[_16626]._m4 + _16737);
                                int _16738;
                                float _16739;
                                _16739 = 0.0;
                                _16738 = -1;
                                float _16760;
                                for (; _16738 <= 1; _16739 = _16760, _16738++)
                                {
                                    _16760 = _16739;
                                    for (int _16758 = -1; _16758 <= 1; )
                                    {
                                        float4 _7119 = float4(_7027.xy + (float2(float(_16738), float(_16758)) * _6915), _7092, _7026);
                                        _16760 += _1770.sample_compare(_1770Smplr, _7119.xy, uint(rint(_7119.z)), _7026);
                                        _16758++;
                                        continue;
                                    }
                                }
                                float _7133 = _16739 * 0.111111111938953399658203125;
                                int _7064 = _16737 + 1;
                                bool _7070 = _336._m29[_16626]._m6 > 0.0;
                                float _16740;
                                if ((_7064 == _336._m29[_16626]._m3) && _7070)
                                {
                                    _16740 = mix(1.0, _7133, fast::clamp(_7044 / _336._m29[_16626]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16740 = _7133;
                                }
                                float _6940 = _7044 * 10.0;
                                bool _6942 = _6940 < 1.0;
                                bool _6949;
                                if (_6942)
                                {
                                    _6949 = _7064 < _336._m29[_16626]._m3;
                                }
                                else
                                {
                                    _6949 = _6942;
                                }
                                float _16750;
                                if (_6949)
                                {
                                    float4 _7158 = _336._m29[_16626]._m7[_7064] * float4(_3487._m0 + (_4525 * _336._m29[_16626]._m2[_7064 / 4][spvSMod(_7064, 4)]), 1.0);
                                    float _7161 = _7158.x * 0.5;
                                    float _7162 = _7161 + 0.5;
                                    float _7165 = _7158.y * 0.5;
                                    float _7166 = 0.5 - _7165;
                                    float _7168 = _7158.z;
                                    float3 _7169 = float3(_7162, _7166, _7168);
                                    float _7186 = fast::min(fast::min(_7162, _7166), fast::min(0.5 - _7161, _7165 + 0.5)) - _7043;
                                    float _16751;
                                    if (_7186 >= 0.0)
                                    {
                                        float _7234 = float(_336._m29[_16626]._m4 + _7064);
                                        int _16745;
                                        float _16746;
                                        _16746 = 0.0;
                                        _16745 = -1;
                                        float _16757;
                                        for (; _16745 <= 1; _16746 = _16757, _16745++)
                                        {
                                            _16757 = _16746;
                                            for (int _16755 = -1; _16755 <= 1; )
                                            {
                                                float4 _7261 = float4(_7169.xy + (float2(float(_16745), float(_16755)) * _6915), _7234, _7168);
                                                _16757 += _1770.sample_compare(_1770Smplr, _7261.xy, uint(rint(_7261.z)), _7168);
                                                _16755++;
                                                continue;
                                            }
                                        }
                                        float _7275 = _16746 * 0.111111111938953399658203125;
                                        float _16747;
                                        if (((_16737 + 2) == _336._m29[_16626]._m3) && _7070)
                                        {
                                            _16747 = mix(1.0, _7275, fast::clamp(_7186 / _336._m29[_16626]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16747 = _7275;
                                        }
                                        _16751 = mix(_16747, _16740, _6940);
                                    }
                                    else
                                    {
                                        float _16752;
                                        if (_7070)
                                        {
                                            _16752 = mix(1.0, _16740, _6940);
                                        }
                                        else
                                        {
                                            _16752 = _16740;
                                        }
                                        _16751 = _16752;
                                    }
                                    _16750 = _16751;
                                }
                                else
                                {
                                    _16750 = _16740;
                                }
                                _16762 = _16750;
                                _16753 = true;
                                break;
                            }
                            else
                            {
                                _16762 = _16766;
                                _16753 = false;
                                break;
                            }
                        }
                        if (_16753)
                        {
                            _16761 = _16762;
                            break;
                        }
                        _16761 = 1.0;
                        break;
                    } while(false);
                    float _6790 = _16780 * _16761;
                    if (_6790 <= 0.0)
                    {
                        _17536 = _16761;
                        _17391 = _16628;
                        _17390 = _16627;
                        continue;
                    }
                    float3 _7295 = (_336._m29[_16626]._m1.xyz * _336._m29[_16626]._m1.w) * _336._m13;
                    float3 _7308 = powr(fast::max(mix(float3(dot(_7295, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7295, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17536 = _16761;
                    _17391 = _16628 + ((_7308 * _16734) * _6790);
                    _17390 = _16627 + (((_7308 * _6790) * _15123.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6744 + _3492), _16558)), _16557.w));
                }
                _16654 = _16558;
                _16650 = _15123;
                _16635 = _16627;
                _16630 = _16628;
                _16629 = _4579;
            }
            else
            {
                _16654 = _15717;
                _16650 = _15742;
                _16635 = float3(0.0);
                _16630 = float3(0.0);
                _16629 = float3(0.0);
            }
            float3 _16644;
            float3 _16645;
            float3 _16646;
            if (_4108 > 0.0)
            {
                float3 _4146 = float3(_4108);
                bool _7360;
                if (_3507)
                {
                    _7360 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _7360 = _3507;
                }
                float3 _7363 = fast::normalize(_3487._m1);
                float3 _16632;
                _16632 = float3(0.0);
                float3 _17392;
                for (int _16631 = 0; _16631 < _336._m27; _16632 = _17392, _16631++)
                {
                    float _7376 = dot(_336._m29[_16631]._m0.xyz, _7363);
                    float _16712;
                    if (_7360)
                    {
                        _16712 = fast::max(0.0, _7376);
                    }
                    else
                    {
                        _16712 = abs(_7376);
                    }
                    if (_16712 <= 0.0)
                    {
                        _17392 = _16632;
                        continue;
                    }
                    float _16714;
                    if (_336._m29[_16631]._m5 > 0.0)
                    {
                        _16714 = mix(1.0, _1655.sample(_1655Smplr, (((_3487._m0.xy + (_336._m41.xy * (_336._m41.z - _3487._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16631]._m5 * fast::clamp(1.0 - ((_3487._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16714 = 1.0;
                    }
                    float _16727;
                    if (_16714 > 0.0)
                    {
                        float _16717;
                        do
                        {
                            int _7492 = _336._m29[_16631]._m3 - 1;
                            if (_7492 < 0)
                            {
                                _16717 = 1.0;
                                break;
                            }
                            float4 _7573 = _336._m29[_16631]._m7[_7492] * float4(_3487._m0 + (_7363 * _336._m29[_16631]._m2[_7492 / 4][spvSMod(_7492, 4)]), 1.0);
                            float _7576 = _7573.x * 0.5;
                            float _7577 = _7576 + 0.5;
                            float _7580 = _7573.y * 0.5;
                            float _7581 = 0.5 - _7580;
                            float _7583 = _7573.z;
                            float _7601 = fast::min(fast::min(_7577, _7581), fast::min(0.5 - _7576, _7580 + 0.5)) - ((float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7601, 0.0) || _7601 < 0.0))
                            {
                                _16717 = 1.0;
                                break;
                            }
                            float4 _7528 = float4(_7577, _7581, float(_336._m29[_16631]._m4 + _7492), _7583);
                            float _7530 = _1770.sample_compare(_1770Smplr, _7528.xy, uint(rint(_7528.z)), _7583);
                            float _16716;
                            if (_336._m29[_16631]._m6 > 0.0)
                            {
                                _16716 = mix(1.0, _7530, fast::clamp(_7601 / _336._m29[_16631]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16716 = _7530;
                            }
                            _16717 = _16716;
                            break;
                        } while(false);
                        _16727 = _16714 * _16717;
                    }
                    else
                    {
                        _16727 = _16714;
                    }
                    float3 _7623 = (_336._m29[_16631]._m1.xyz * _336._m29[_16631]._m1.w) * _336._m13;
                    _17392 = _16632 + ((powr(fast::max(mix(float3(dot(_7623, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7623, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16712) * _16727);
                }
                _16646 = mix(_16629, _3487._m9, _4146);
                _16645 = mix(_16630, _3487._m10 + _16632, _4146);
                _16644 = _16635 * (1.0 - _4108);
            }
            else
            {
                _16646 = _16629;
                _16645 = _16630;
                _16644 = _16635;
            }
            float _4086 = 1.0 - (in.m_3429 * _336._m16);
            float4 _3642 = out.m_3481;
            float3 _7657 = powr(fast::max((powr(fast::max(_3642.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16646 * _4086) + _16645)) + _16644, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3481.x = _7657.x;
            out.m_3481.y = _7657.y;
            out.m_3481.z = _7657.z;
            if ((_1039._m7 & 65536) != int(0u))
            {
                float3 _16697;
                do
                {
                    float _7688 = 1.0 - _4108;
                    if (_7688 <= 0.0)
                    {
                        _16697 = out.m_3481.xyz;
                        break;
                    }
                    float3 _7699 = float3(_3487._m6, 2.0);
                    float4 _7700 = _1014.sample(_1014Smplr, _7699.xy, uint(rint(_7699.z)));
                    float3x3 _7713 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz));
                    float3 _7720 = _7713 * reflect(-_3492, _16654);
                    float _7802 = _7720.z;
                    float _7828 = fast::max(dot(_7720, _336._m31.xyz), 0.0);
                    float _7832 = 1.0 - abs(_7802);
                    float _16694;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16694 = 0.0;
                            break;
                        }
                        float3 _7887 = fast::normalize(_7720);
                        float _7889 = _7887.z;
                        float _16693;
                        if (_7889 > 0.0)
                        {
                            float3 _7953 = -(_7713 * _336._m2[3].xyz);
                            float _7893 = _7953.z;
                            _16693 = fast::clamp((fast::max(_336._m35 - _7893, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_7893, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_7889 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16693 = 1.0;
                        }
                        _16694 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _7889))) * mix(_16693, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _16696;
                    _16696 = float3(0.0);
                    for (int _16695 = 0; _16695 < _336._m27; )
                    {
                        float3 _8017 = (_336._m29[_16695]._m1.xyz * _336._m29[_16695]._m1.w) * _336._m13;
                        _16696 += (powr(fast::max(mix(float3(dot(_8017, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8017, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16695]._m0.z, 0.0));
                        _16695++;
                        continue;
                    }
                    float3 _7737 = mix(_16696 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_909.sample(_909Smplr, float3(-_7720.x, _7720.y, _7802), level(fast::clamp(7.0 - log2(_16650.w + 1.0), 0.0, 6.0))).xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_7828 * _7828) * _7828) * _7828) * _7832) * _7832) + (0.5 * powr(_7828, 64.0)))), _336._m6.xyz, float3(fast::max(_16694, _336._m6.w * _336._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7802)));
                    float _7750 = 1.0 - fast::clamp(dot(_16654, _3492), 0.0, 1.0);
                    float _7753 = _7750 * _7750;
                    float3 _7758 = fast::clamp(powr(fast::max(_7700.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _16697 = powr(fast::max(powr(fast::max(out.m_3481.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7758 + ((float3(1.0) - _7758) * ((_7753 * _7753) * _7750))) * mix(float3(dot(_7737, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7737, float3(0.1500000059604644775390625))) * powr(_7700.w, 4.0)) * _4086) * _7688), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3481.x = _16697.x;
                out.m_3481.y = _16697.y;
                out.m_3481.z = _16697.z;
            }
            float4 _3676 = out.m_3481;
            float _8053 = _336._m6.w * _336._m34;
            float3 _8127 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
            float3 _8128 = -_8127;
            float _8080 = _8128.z;
            float _8084 = fast::min(_8080, _3487._m0.z);
            float _8088 = fast::max(_8080, _3487._m0.z);
            float _8091 = _8088 - _8084;
            float _16703;
            if (_8091 > 1.0)
            {
                _16703 = ((fast::min(_8088, _336._m35) - fast::min(_8084, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_8084, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_8088, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _8091;
            }
            else
            {
                _16703 = exp((-fast::max((0.5 * (_8084 + _8088)) - _336._m35, 0.0)) / _336._m37);
            }
            float3 _3689 = mix(_3676.xyz, _336._m6.xyz, float3(_8053 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3497 * mix(_16703, 1.0, _336._m36))));
            out.m_3481.x = _3689.x;
            out.m_3481.y = _3689.y;
            out.m_3481.z = _3689.z;
            float _16708;
            do
            {
                if (_336._m6.w <= 0.0)
                {
                    _16708 = 0.0;
                    break;
                }
                float _16704;
                do
                {
                    if (_336._m28.y <= 0.0)
                    {
                        _16704 = 0.0;
                        break;
                    }
                    _16704 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_8128, _3487._m0));
                    break;
                } while(false);
                float _16707;
                do
                {
                    if (_336._m7.w <= 0.0)
                    {
                        _16707 = 0.0;
                        break;
                    }
                    float _16706;
                    _16706 = 0.0;
                    for (int _16705 = 0; _16705 < 16; )
                    {
                        float2 _8295 = mix(_8128.xy, _3487._m0.xy, float2((float(_16705) + 0.5) * 0.0625));
                        float2 _8306 = fast::min(_8295 - _336._m8.xy, _336._m8.zw - _8295);
                        _16706 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_8306.x, _8306.y)));
                        _16705++;
                        continue;
                    }
                    _16707 = 1.0 - exp(-(((_16706 * 0.375) * distance(_8128.xy, _3487._m0.xy)) / _336._m7.w));
                    break;
                } while(false);
                _16708 = _336._m6.w * fast::max(_16704, _16707);
                break;
            } while(false);
            if (_16708 > 0.0)
            {
                float4 _3705 = out.m_3481;
                float3 _8346 = fast::normalize(_3487._m0 + _8127);
                float4 _8380 = _909.sample(_909Smplr, float3(-_8346.x, _8346.yz));
                float _8403 = fast::max(dot(_8346, _336._m31.xyz), 0.0);
                float _8407 = 1.0 - abs(_8346.z);
                float _16710;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _16710 = 0.0;
                        break;
                    }
                    float3 _8462 = fast::normalize(_8346);
                    float _8464 = _8462.z;
                    float _16709;
                    if (_8464 > 0.0)
                    {
                        _16709 = fast::clamp((fast::max(_336._m35 - _8080, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8080, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8464 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16709 = 1.0;
                    }
                    _16710 = (_8053 * (1.0 - smoothstep(0.0, _336._m7.z, _8464))) * mix(_16709, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _3713 = mix(_3705.xyz, mix((_8380.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8403 * _8403) * _8403) * _8403) * _8407) * _8407) + (0.5 * powr(_8403, 64.0)))), _336._m6.xyz, float3(fast::max(_16710, _336._m6.w * _336._m30.w))), float3(_16708));
                out.m_3481.x = _3713.x;
                out.m_3481.y = _3713.y;
                out.m_3481.z = _3713.z;
            }
        }
        else
        {
            float4 _15690;
            if ((_1039._m14 & 33554432) == 33554432)
            {
                float3 _8594 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _8595 = -_8594;
                float3 _8550 = fast::normalize(_3487._m0 + _8594);
                float3 _8555 = faceforward(fast::normalize(_3487._m1), _8550, _3487._m1);
                float _8560 = fast::clamp(1.0 + dot(_8555, _8550), 0.0, 1.0);
                float3 _8563 = reflect(_8550, _8555);
                float4 _8611 = _909.sample(_909Smplr, float3(-_8563.x, _8563.yz));
                float _8634 = fast::max(dot(_8563, _336._m31.xyz), 0.0);
                float _8638 = 1.0 - abs(_8563.z);
                float _15689;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _15689 = 0.0;
                        break;
                    }
                    float3 _8693 = fast::normalize(_8563);
                    float _8695 = _8693.z;
                    float _15688;
                    if (_8695 > 0.0)
                    {
                        float _8699 = _8595.z;
                        _15688 = fast::clamp((fast::max(_336._m35 - _8699, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8699, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8695 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15688 = 1.0;
                    }
                    _15689 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _8695))) * mix(_15688, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _8622 = mix((_8611.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8634 * _8634) * _8634) * _8634) * _8638) * _8638) + (0.5 * powr(_8634, 64.0)))), _336._m6.xyz, float3(fast::max(_15689, _336._m6.w * _336._m30.w)));
                _15690 = float4(_8622, mix(0.07999999821186065673828125, 1.0, (((_8560 * _8560) * _8560) * _8560) * _8560)) * _3487._m8;
            }
            else
            {
                float4 _15687;
                do
                {
                    if ((_1039._m14 & 2048) == 2048)
                    {
                        _15687 = mix(_1176.sample(_1176Smplr, _3487._m6), _1180.sample(_1180Smplr, _3487._m6), float4(_1039._m21));
                        break;
                    }
                    _15687 = _1176.sample(_1176Smplr, _3487._m6);
                    break;
                } while(false);
                _15690 = _15687 * _3487._m8;
            }
            float4 _15693;
            if (_336._m26 == 2)
            {
                float3 _15691;
                do
                {
                    int3 _8857 = clamp(int3(floor(((_3487._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _8884 = (((((_8857.z * int(_336._m5._m3.y)) + _8857.y) * int(_336._m5._m3.x)) + _8857.x) * 2) + 1;
                    if (_1389._m0[_8884] < 3)
                    {
                        _15691 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_8884] < 6)
                        {
                            _15691 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1389._m0[_8884] < 9)
                            {
                                _15691 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15691 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8806 = _15691 * (0.5 + dot(_15690.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15387 = _15690;
                _15387.x = _8806.x;
                _15387.y = _8806.y;
                _15387.z = _8806.z;
                _15693 = _15387;
            }
            else
            {
                _15693 = _15690;
            }
            out.m_3481 = _15693;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _8921 = fast::clamp((_3497 - _336._m17) * 0.0078125, 0.0, 1.0);
                float3 _15893;
                float3 _15894;
                float3 _15899;
                if (_8921 < 1.0)
                {
                    float4 _15821;
                    float3 _15822;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _15822 = fast::normalize(_3487._m3);
                        _15821 = float4(_15693.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _9053 = float3(_3487._m6, 1.0);
                        float3 _9064 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _9089 = float3(_3487._m6, 2.0);
                        float4 _9090 = _1014.sample(_1014Smplr, _9089.xy, uint(rint(_9089.z)));
                        float3 _9095 = _9090.xyz * _1039._m10;
                        float4 _15393;
                        _15393.x = _9095.x;
                        _15393.y = _9095.y;
                        _15393.z = _9095.z;
                        float2 _9122;
                        _9122.x = _1014.calculate_clamped_lod(_1014Smplr, _3487._m6);
                        _9122.y = _1014.calculate_unclamped_lod(_1014Smplr, _3487._m6);
                        float _9144 = powr(1.0 + (_1039._m11 * _9090.w), 4.0);
                        _15822 = fast::normalize(float3x3(_3487._m4, _3487._m5, _3487._m3) * (((_1014.sample(_1014Smplr, _9053.xy, uint(rint(_9053.z))).xyz * 2.0) - float3(1.0)) * _9064));
                        _15821 = float4(_15393.xyz * powr((_9144 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9144 * fast::min(1.0 / (1.0 + (_9144 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9053.xy, uint(rint(_9053.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9064), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9144 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9053.xy, uint(rint(_9053.z)), level(fast::max(1.0, _9122.x))).xyz * 2.0) - float3(1.0)) * _9064), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9215 = powr(fast::max(_15821.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15408;
                    _15408.x = _9215.x;
                    _15408.y = _9215.y;
                    _15408.z = _9215.z;
                    float _9223 = fract(sin(dot(_3487._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8933 = sin(_9223);
                    float _8935 = cos(_9223);
                    float3 _9338 = fast::normalize(_3487._m1);
                    float _9359 = 0.5 * _9338.z;
                    float4 _9397 = _1478.sample(_1478Smplr, _3487._m7);
                    float4 _9404 = _1478.sample(_1478Smplr, _3487._m7);
                    float _9369 = fast::max(0.25, _9397.y) * (1.0 - (_9404.x * _336._m16));
                    float3 _15824;
                    _15824 = float3(0.0);
                    for (int _15823 = 0; _15823 < _336._m27; )
                    {
                        float3 _9457 = (_336._m29[_15823]._m1.xyz * _336._m29[_15823]._m1.w) * _336._m13;
                        _15824 += (powr(fast::max(mix(float3(dot(_9457, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9457, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_15823]._m0.z, 0.0));
                        _15823++;
                        continue;
                    }
                    float3 _9392 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _9338, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _9369, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9359)) + (((_15824 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9369), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9359));
                    float3 _15836;
                    float3 _15839;
                    if (_336._m23 == 0)
                    {
                        int3 _9498 = clamp(int3(floor(((_3487._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                        int _9519 = ((((_9498.z * int(_336._m5._m3.y)) + _9498.y) * int(_336._m5._m3.x)) + _9498.x) * 2;
                        int _9525 = _9519 + 1;
                        float3 _15837;
                        float3 _15840;
                        _15840 = float3(0.0);
                        _15837 = float3(0.0);
                        float3 _16458;
                        float3 _16459;
                        for (int _15825 = 0; _15825 < _1389._m0[_9525]; _15840 = _16459, _15837 = _16458, _15825++)
                        {
                            int _9268 = _1389._m0[_9519] + _15825;
                            do
                            {
                                float3 _9562 = _2852._m1[_1406._m0[_9268]]._m0.xyz - _3487._m0;
                                float _9571 = fast::clamp(1.0 - (length(_9562) / _2852._m1[_1406._m0[_9268]]._m0.w), 0.0, 1.0);
                                if (_9571 <= 0.0)
                                {
                                    _16459 = _15840;
                                    _16458 = _15837;
                                    break;
                                }
                                float3 _9585 = fast::normalize(_336._m2 * float4(_9562, 0.0)).xyz;
                                float _9600 = dot(_9585, _15822);
                                float _16306;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16306 = abs(_9600);
                                }
                                else
                                {
                                    _16306 = fast::max(0.0, _9600);
                                }
                                if ((_9571 * _16306) <= 0.0)
                                {
                                    _16459 = _15840;
                                    _16458 = _15837;
                                    break;
                                }
                                float3 _9672 = (_2852._m1[_1406._m0[_9268]]._m1.xyz * _2852._m1[_1406._m0[_9268]]._m1.w) * _336._m13;
                                float3 _9685 = powr(fast::max(mix(float3(dot(_9672, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9672, float3(_336._m14)) * _9571, float3(0.0)), float3(2.2000000476837158203125));
                                float _16364;
                                do
                                {
                                    if (_2852._m1[_1406._m0[_9268]]._m2.x < 0.0)
                                    {
                                        _16364 = 1.0;
                                        break;
                                    }
                                    float2 _9748 = float2(int2(_2200.get_width(), _2200.get_height()));
                                    float2 _9755 = _2852._m1[_1406._m0[_9268]]._m2 / _9748;
                                    float3 _9765 = _3487._m0 - _2852._m1[_1406._m0[_9268]]._m0.xyz;
                                    float _9777 = ((_2852._m1[_1406._m0[_9268]]._m0.w * 3.0) * (length(_9765) / _2852._m1[_1406._m0[_9268]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9799 = (_3487._m0 + ((_3487._m1 * _9777) * (1.0 - fast::max(dot(_3487._m1, fast::normalize(-_9765)), 0.0)))) - _2852._m1[_1406._m0[_9268]]._m0.xyz;
                                    float _9805 = length(_9799) / _2852._m1[_1406._m0[_9268]]._m0.w;
                                    float3 _9936 = abs(_9799);
                                    float _9938 = _9936.x;
                                    float _9940 = _9936.y;
                                    bool _9941 = _9938 >= _9940;
                                    bool _9949;
                                    if (_9941)
                                    {
                                        _9949 = _9938 >= _9936.z;
                                    }
                                    else
                                    {
                                        _9949 = _9941;
                                    }
                                    int _16309;
                                    if (_9949)
                                    {
                                        _16309 = (_9799.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9975 = _9940 >= _9938;
                                        bool _9983;
                                        if (_9975)
                                        {
                                            _9983 = _9940 >= _9936.z;
                                        }
                                        else
                                        {
                                            _9983 = _9975;
                                        }
                                        int _16311;
                                        if (_9983)
                                        {
                                            _16311 = (_9799.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16311 = (_9799.z > 0.0) ? 4 : 5;
                                        }
                                        _16309 = _16311;
                                    }
                                    float3 _16314;
                                    float3 _16319;
                                    if (_16309 == 0)
                                    {
                                        _16319 = float3(0.0, -1.0, 0.0);
                                        _16314 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16315;
                                        float3 _16320;
                                        if (_16309 == 1)
                                        {
                                            _16320 = float3(0.0, -1.0, 0.0);
                                            _16315 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16316;
                                            float3 _16321;
                                            if (_16309 == 2)
                                            {
                                                _16321 = float3(0.0, 0.0, 1.0);
                                                _16316 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10047 = _16309 == 3;
                                                float3 _16317;
                                                if (_10047)
                                                {
                                                    _16317 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16317 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16309 == 4));
                                                }
                                                _16321 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10047));
                                                _16316 = _16317;
                                            }
                                            _16320 = _16321;
                                            _16315 = _16316;
                                        }
                                        _16319 = _16320;
                                        _16314 = _16315;
                                    }
                                    float2 _9817 = float2(0.5) / _9748;
                                    float2 _9820 = _9755 + _9817;
                                    float2 _9826 = (_9755 + float2(0.03125)) - _9817;
                                    float _9833 = _9571 * fast::clamp(1.0 - (_3497 * 0.00048828125), 0.0, 1.0);
                                    int _16324;
                                    if (_9833 > 0.300000011920928955078125)
                                    {
                                        _16324 = 1;
                                    }
                                    else
                                    {
                                        _16324 = (_9833 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9846 = max(1, (_336._m18 / _16324));
                                    float _16326;
                                    _16326 = 0.0;
                                    float _9920;
                                    for (int _16325 = 0; _16325 < _9846; _16326 = _9920, _16325++)
                                    {
                                        float3 _9892 = _9799 + (((_16314 * ((_8935 * _2467[_16325].x) - (_8933 * _2467[_16325].y))) - (_16319 * ((_8933 * _2467[_16325].x) + (_8935 * _2467[_16325].y)))) * _9777);
                                        float3 _10064 = abs(_9892);
                                        float _10066 = _10064.x;
                                        float _10068 = _10064.y;
                                        bool _10069 = _10066 >= _10068;
                                        bool _10077;
                                        if (_10069)
                                        {
                                            _10077 = _10066 >= _10064.z;
                                        }
                                        else
                                        {
                                            _10077 = _10069;
                                        }
                                        float _16327;
                                        float _16332;
                                        float _16337;
                                        int _16342;
                                        if (_10077)
                                        {
                                            bool _10083 = _9892.x > 0.0;
                                            float _16328;
                                            if (_10083)
                                            {
                                                _16328 = -_9892.z;
                                            }
                                            else
                                            {
                                                _16328 = _9892.z;
                                            }
                                            _16342 = _10083 ? 0 : 1;
                                            _16337 = _10066;
                                            _16332 = -_9892.y;
                                            _16327 = _16328;
                                        }
                                        else
                                        {
                                            bool _10103 = _10068 >= _10066;
                                            bool _10111;
                                            if (_10103)
                                            {
                                                _10111 = _10068 >= _10064.z;
                                            }
                                            else
                                            {
                                                _10111 = _10103;
                                            }
                                            float _16329;
                                            float _16334;
                                            float _16339;
                                            int _16344;
                                            if (_10111)
                                            {
                                                bool _10117 = _9892.y > 0.0;
                                                float _16335;
                                                if (_10117)
                                                {
                                                    _16335 = _9892.z;
                                                }
                                                else
                                                {
                                                    _16335 = -_9892.z;
                                                }
                                                _16344 = _10117 ? 2 : 3;
                                                _16339 = _10068;
                                                _16334 = _16335;
                                                _16329 = _9892.x;
                                            }
                                            else
                                            {
                                                bool _10135 = _9892.z > 0.0;
                                                float _16331;
                                                if (_10135)
                                                {
                                                    _16331 = _9892.x;
                                                }
                                                else
                                                {
                                                    _16331 = -_9892.x;
                                                }
                                                _16344 = _10135 ? 4 : 5;
                                                _16339 = _10064.z;
                                                _16334 = -_9892.y;
                                                _16329 = _16331;
                                            }
                                            _16342 = _16344;
                                            _16337 = _16339;
                                            _16332 = _16334;
                                            _16327 = _16329;
                                        }
                                        float2 _10160 = (float2(_16327, _16332) / float2(2.0 * _16337)) + float2(0.5);
                                        _10160.y = 1.0 - _10160.y;
                                        float3 _9916 = float3(fast::clamp(_9755 + (_10160 * float2(0.03125)), _9820, _9826), _9805);
                                        float _16347;
                                        do
                                        {
                                            if (_16342 == 0)
                                            {
                                                _16347 = _2200.sample_compare(_2200Smplr, _9916.xy, _9805);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16342 == 1)
                                                {
                                                    _16347 = _2211.sample_compare(_2211Smplr, _9916.xy, _9805);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16342 == 2)
                                                    {
                                                        _16347 = _2222.sample_compare(_2222Smplr, _9916.xy, _9805);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16342 == 3)
                                                        {
                                                            _16347 = _2233.sample_compare(_2233Smplr, _9916.xy, _9805);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16342 == 4)
                                                            {
                                                                _16347 = _2244.sample_compare(_2244Smplr, _9916.xy, _9805);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16347 = _2251.sample_compare(_2251Smplr, _9916.xy, _9805);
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
                                        _9920 = _16326 + _16347;
                                    }
                                    _16364 = _16326 / float(_9846);
                                    break;
                                } while(false);
                                if (_16364 <= 0.0)
                                {
                                    _16459 = _15840;
                                    _16458 = _15837;
                                    break;
                                }
                                _16459 = _15840 + ((_9685 * _16306) * _16364);
                                _16458 = _15837 + (((_9685 * _16364) * _15408.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9585 + _3492), _15822)), _15821.w));
                                break;
                            } while(false);
                        }
                        _15839 = _15840;
                        _15836 = _15837;
                    }
                    else
                    {
                        _15839 = float3(0.0);
                        _15836 = float3(0.0);
                    }
                    float3 _15835;
                    float3 _15838;
                    _15838 = _15839;
                    _15835 = _15836;
                    spvUnsafeArray<uint4, 4> _9236;
                    float3 _17212;
                    float3 _17213;
                    for (int _15826 = 0; _15826 < _2882._m0; _15838 = _17213, _15835 = _17212, _15826++)
                    {
                        _9236[0] = _2889._m0[0u];
                        _9236[1] = _2889._m0[1u];
                        _9236[2] = _2889._m0[2u];
                        _9236[3] = _2889._m0[3u];
                        if ((_9236[_15826 >> 7][(_15826 >> 5) & 3] & (1u << uint(_15826 & 31))) != 0u)
                        {
                            float3 _16278;
                            float3 _16279;
                            do
                            {
                                float3 _10286 = _2882._m1[_15826]._m0.xyz - _3487._m0;
                                float _10295 = fast::clamp(1.0 - (length(_10286) / _2882._m1[_15826]._m0.w), 0.0, 1.0);
                                if (_10295 <= 0.0)
                                {
                                    _16279 = _15838;
                                    _16278 = _15835;
                                    break;
                                }
                                float3 _10309 = fast::normalize(_336._m2 * float4(_10286, 0.0)).xyz;
                                float _10324 = dot(_10309, _15822);
                                float _16126;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16126 = abs(_10324);
                                }
                                else
                                {
                                    _16126 = fast::max(0.0, _10324);
                                }
                                if ((_10295 * _16126) <= 0.0)
                                {
                                    _16279 = _15838;
                                    _16278 = _15835;
                                    break;
                                }
                                float3 _10396 = (_2882._m1[_15826]._m1.xyz * _2882._m1[_15826]._m1.w) * _336._m13;
                                float3 _10409 = powr(fast::max(mix(float3(dot(_10396, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10396, float3(_336._m14)) * _10295, float3(0.0)), float3(2.2000000476837158203125));
                                float _16184;
                                do
                                {
                                    if (_2882._m1[_15826]._m2.x < 0.0)
                                    {
                                        _16184 = 1.0;
                                        break;
                                    }
                                    float2 _10472 = float2(int2(_2200.get_width(), _2200.get_height()));
                                    float2 _10479 = _2882._m1[_15826]._m2 / _10472;
                                    float3 _10489 = _3487._m0 - _2882._m1[_15826]._m0.xyz;
                                    float _10501 = ((_2882._m1[_15826]._m0.w * 3.0) * (length(_10489) / _2882._m1[_15826]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10523 = (_3487._m0 + ((_3487._m1 * _10501) * (1.0 - fast::max(dot(_3487._m1, fast::normalize(-_10489)), 0.0)))) - _2882._m1[_15826]._m0.xyz;
                                    float _10529 = length(_10523) / _2882._m1[_15826]._m0.w;
                                    float3 _10660 = abs(_10523);
                                    float _10662 = _10660.x;
                                    float _10664 = _10660.y;
                                    bool _10665 = _10662 >= _10664;
                                    bool _10673;
                                    if (_10665)
                                    {
                                        _10673 = _10662 >= _10660.z;
                                    }
                                    else
                                    {
                                        _10673 = _10665;
                                    }
                                    int _16129;
                                    if (_10673)
                                    {
                                        _16129 = (_10523.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10699 = _10664 >= _10662;
                                        bool _10707;
                                        if (_10699)
                                        {
                                            _10707 = _10664 >= _10660.z;
                                        }
                                        else
                                        {
                                            _10707 = _10699;
                                        }
                                        int _16131;
                                        if (_10707)
                                        {
                                            _16131 = (_10523.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16131 = (_10523.z > 0.0) ? 4 : 5;
                                        }
                                        _16129 = _16131;
                                    }
                                    float3 _16134;
                                    float3 _16139;
                                    if (_16129 == 0)
                                    {
                                        _16139 = float3(0.0, -1.0, 0.0);
                                        _16134 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16135;
                                        float3 _16140;
                                        if (_16129 == 1)
                                        {
                                            _16140 = float3(0.0, -1.0, 0.0);
                                            _16135 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16136;
                                            float3 _16141;
                                            if (_16129 == 2)
                                            {
                                                _16141 = float3(0.0, 0.0, 1.0);
                                                _16136 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10771 = _16129 == 3;
                                                float3 _16137;
                                                if (_10771)
                                                {
                                                    _16137 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16137 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16129 == 4));
                                                }
                                                _16141 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10771));
                                                _16136 = _16137;
                                            }
                                            _16140 = _16141;
                                            _16135 = _16136;
                                        }
                                        _16139 = _16140;
                                        _16134 = _16135;
                                    }
                                    float2 _10541 = float2(0.5) / _10472;
                                    float2 _10544 = _10479 + _10541;
                                    float2 _10550 = (_10479 + float2(0.03125)) - _10541;
                                    float _10557 = _10295 * fast::clamp(1.0 - (_3497 * 0.00048828125), 0.0, 1.0);
                                    int _16144;
                                    if (_10557 > 0.300000011920928955078125)
                                    {
                                        _16144 = 1;
                                    }
                                    else
                                    {
                                        _16144 = (_10557 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10570 = max(1, (_336._m18 / _16144));
                                    float _16146;
                                    _16146 = 0.0;
                                    float _10644;
                                    for (int _16145 = 0; _16145 < _10570; _16146 = _10644, _16145++)
                                    {
                                        float3 _10616 = _10523 + (((_16134 * ((_8935 * _2467[_16145].x) - (_8933 * _2467[_16145].y))) - (_16139 * ((_8933 * _2467[_16145].x) + (_8935 * _2467[_16145].y)))) * _10501);
                                        float3 _10788 = abs(_10616);
                                        float _10790 = _10788.x;
                                        float _10792 = _10788.y;
                                        bool _10793 = _10790 >= _10792;
                                        bool _10801;
                                        if (_10793)
                                        {
                                            _10801 = _10790 >= _10788.z;
                                        }
                                        else
                                        {
                                            _10801 = _10793;
                                        }
                                        float _16147;
                                        float _16152;
                                        float _16157;
                                        int _16162;
                                        if (_10801)
                                        {
                                            bool _10807 = _10616.x > 0.0;
                                            float _16148;
                                            if (_10807)
                                            {
                                                _16148 = -_10616.z;
                                            }
                                            else
                                            {
                                                _16148 = _10616.z;
                                            }
                                            _16162 = _10807 ? 0 : 1;
                                            _16157 = _10790;
                                            _16152 = -_10616.y;
                                            _16147 = _16148;
                                        }
                                        else
                                        {
                                            bool _10827 = _10792 >= _10790;
                                            bool _10835;
                                            if (_10827)
                                            {
                                                _10835 = _10792 >= _10788.z;
                                            }
                                            else
                                            {
                                                _10835 = _10827;
                                            }
                                            float _16149;
                                            float _16154;
                                            float _16159;
                                            int _16164;
                                            if (_10835)
                                            {
                                                bool _10841 = _10616.y > 0.0;
                                                float _16155;
                                                if (_10841)
                                                {
                                                    _16155 = _10616.z;
                                                }
                                                else
                                                {
                                                    _16155 = -_10616.z;
                                                }
                                                _16164 = _10841 ? 2 : 3;
                                                _16159 = _10792;
                                                _16154 = _16155;
                                                _16149 = _10616.x;
                                            }
                                            else
                                            {
                                                bool _10859 = _10616.z > 0.0;
                                                float _16151;
                                                if (_10859)
                                                {
                                                    _16151 = _10616.x;
                                                }
                                                else
                                                {
                                                    _16151 = -_10616.x;
                                                }
                                                _16164 = _10859 ? 4 : 5;
                                                _16159 = _10788.z;
                                                _16154 = -_10616.y;
                                                _16149 = _16151;
                                            }
                                            _16162 = _16164;
                                            _16157 = _16159;
                                            _16152 = _16154;
                                            _16147 = _16149;
                                        }
                                        float2 _10884 = (float2(_16147, _16152) / float2(2.0 * _16157)) + float2(0.5);
                                        _10884.y = 1.0 - _10884.y;
                                        float3 _10640 = float3(fast::clamp(_10479 + (_10884 * float2(0.03125)), _10544, _10550), _10529);
                                        float _16167;
                                        do
                                        {
                                            if (_16162 == 0)
                                            {
                                                _16167 = _2200.sample_compare(_2200Smplr, _10640.xy, _10529);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16162 == 1)
                                                {
                                                    _16167 = _2211.sample_compare(_2211Smplr, _10640.xy, _10529);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16162 == 2)
                                                    {
                                                        _16167 = _2222.sample_compare(_2222Smplr, _10640.xy, _10529);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16162 == 3)
                                                        {
                                                            _16167 = _2233.sample_compare(_2233Smplr, _10640.xy, _10529);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16162 == 4)
                                                            {
                                                                _16167 = _2244.sample_compare(_2244Smplr, _10640.xy, _10529);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16167 = _2251.sample_compare(_2251Smplr, _10640.xy, _10529);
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
                                        _10644 = _16146 + _16167;
                                    }
                                    _16184 = _16146 / float(_10570);
                                    break;
                                } while(false);
                                if (_16184 <= 0.0)
                                {
                                    _16279 = _15838;
                                    _16278 = _15835;
                                    break;
                                }
                                _16279 = _15838 + ((_10409 * _16126) * _16184);
                                _16278 = _15835 + (((_10409 * _16184) * _15408.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10309 + _3492), _15822)), _15821.w));
                                break;
                            } while(false);
                            _17213 = _16279;
                            _17212 = _16278;
                        }
                        else
                        {
                            _17213 = _15838;
                            _17212 = _15835;
                        }
                    }
                    float3 _15889;
                    do
                    {
                        float4 _11060 = _1463.sample(_1463Smplr, _3487._m7);
                        float3 _11068 = ((_11060.xyz * 2.0) - float3(1.0)) * _336._m15;
                        float _10986 = length(_11068);
                        if (_10986 == 0.0)
                        {
                            _15889 = _15838;
                            break;
                        }
                        float _11012 = _10986 * ((dot(_3487._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _11068)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11012 == 0.0)
                        {
                            _15889 = _15838;
                            break;
                        }
                        float3 _11028 = (_3487._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                        float3 _11083 = floor(_11028);
                        float3 _11086 = _11028 - _11083;
                        float3 _11094 = (_11086 * _11086) * (float3(3.0) - (_11086 * 2.0));
                        float3 _11168 = fract(_11083 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11177 = _11168 + float3(dot(_11168, _11168.yxz + float3(19.1900005340576171875)));
                        float _11179 = _11177.x;
                        float _11181 = _11177.y;
                        float _11184 = _11177.z;
                        float3 _11211 = fract((_11083 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11220 = _11211 + float3(dot(_11211, _11211.yxz + float3(19.1900005340576171875)));
                        float _11222 = _11220.x;
                        float _11224 = _11220.y;
                        float _11227 = _11220.z;
                        float _11108 = _11094.x;
                        float3 _11254 = fract((_11083 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11263 = _11254 + float3(dot(_11254, _11254.yxz + float3(19.1900005340576171875)));
                        float _11265 = _11263.x;
                        float _11267 = _11263.y;
                        float _11270 = _11263.z;
                        float3 _11297 = fract((_11083 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11306 = _11297 + float3(dot(_11297, _11297.yxz + float3(19.1900005340576171875)));
                        float _11308 = _11306.x;
                        float _11310 = _11306.y;
                        float _11313 = _11306.z;
                        float _11126 = _11094.z;
                        float3 _11340 = fract((_11083 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11349 = _11340 + float3(dot(_11340, _11340.yxz + float3(19.1900005340576171875)));
                        float _11351 = _11349.x;
                        float _11353 = _11349.y;
                        float _11356 = _11349.z;
                        float3 _11383 = fract((_11083 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11392 = _11383 + float3(dot(_11383, _11383.yxz + float3(19.1900005340576171875)));
                        float _11394 = _11392.x;
                        float _11396 = _11392.y;
                        float _11399 = _11392.z;
                        float3 _11426 = fract((_11083 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11435 = _11426 + float3(dot(_11426, _11426.yxz + float3(19.1900005340576171875)));
                        float _11437 = _11435.x;
                        float _11439 = _11435.y;
                        float _11442 = _11435.z;
                        float3 _11469 = fract((_11083 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11478 = _11469 + float3(dot(_11469, _11469.yxz + float3(19.1900005340576171875)));
                        float _11480 = _11478.x;
                        float _11482 = _11478.y;
                        float _11485 = _11478.z;
                        float _11163 = mix(mix(mix(dot(_11086, float3(-1.0) + (fract(float3((_11179 + _11181) * _11184, (_11179 + _11184) * _11181, (_11181 + _11184) * _11179)) * 2.0)), dot(_11086 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11222 + _11224) * _11227, (_11222 + _11227) * _11224, (_11224 + _11227) * _11222)) * 2.0)), _11108), mix(dot(_11086 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11265 + _11267) * _11270, (_11265 + _11270) * _11267, (_11267 + _11270) * _11265)) * 2.0)), dot(_11086 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11308 + _11310) * _11313, (_11308 + _11313) * _11310, (_11310 + _11313) * _11308)) * 2.0)), _11108), _11126), mix(mix(dot(_11086 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11351 + _11353) * _11356, (_11351 + _11356) * _11353, (_11353 + _11356) * _11351)) * 2.0)), dot(_11086 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11394 + _11396) * _11399, (_11394 + _11399) * _11396, (_11396 + _11399) * _11394)) * 2.0)), _11108), mix(dot(_11086 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11437 + _11439) * _11442, (_11437 + _11442) * _11439, (_11439 + _11442) * _11437)) * 2.0)), dot(_11086 - float3(1.0), float3(-1.0) + (fract(float3((_11480 + _11482) * _11485, (_11480 + _11485) * _11482, (_11482 + _11485) * _11480)) * 2.0)), _11108), _11126), _11094.y);
                        _15889 = _15838 + fast::max(float3(0.0), ((_9392 + _15838) * _11012) * fast::clamp(powr(1.019999980926513671875 - abs(_11163), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11530 = (_1039._m7 & 112) != int(0u);
                    bool _11534 = (_1039._m7 & 8) != int(0u);
                    bool _11537 = _1039._m14 != 0;
                    float3 _15891;
                    float3 _15892;
                    _15892 = _15889;
                    _15891 = _15835;
                    float3 _17226;
                    float3 _17227;
                    float _17372;
                    float _16039;
                    for (int _15890 = 0; _15890 < _336._m27; _16039 = _17372, _15892 = _17227, _15891 = _17226, _15890++)
                    {
                        float3 _11557 = fast::normalize(_336._m2 * float4(_336._m29[_15890]._m0.xyz, 0.0)).xyz;
                        float _11561 = dot(_11557, _15822);
                        float _16007;
                        if ((_11530 || _11534) || _11537)
                        {
                            _16007 = abs(_11561);
                        }
                        else
                        {
                            _16007 = fast::max(0.0, _11561);
                        }
                        if (_16007 <= 0.0)
                        {
                            _17372 = _16039;
                            _17227 = _15892;
                            _17226 = _15891;
                            continue;
                        }
                        float _16055;
                        if (_336._m29[_15890]._m5 > 0.0)
                        {
                            float _11676 = mix(1.0, _1655.sample(_1655Smplr, (((_3487._m0.xy + (_336._m41.xy * (_336._m41.z - _3487._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15890]._m5 * fast::clamp(1.0 - ((_3487._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                            if (_11676 <= 0.0)
                            {
                                _17372 = _16039;
                                _17227 = _15892;
                                _17226 = _15891;
                                continue;
                            }
                            _16055 = _11676;
                        }
                        else
                        {
                            _16055 = 1.0;
                        }
                        float _16034;
                        do
                        {
                            if (_336._m29[_15890]._m3 == 0)
                            {
                                _16034 = 1.0;
                                break;
                            }
                            float2 _11728 = float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy);
                            bool _16026;
                            float _16035;
                            int _16010 = 0;
                            for (;;)
                            {
                                if (_16010 < _336._m29[_15890]._m3)
                                {
                                    int _11811 = _16010 / 4;
                                    int _11813 = spvSMod(_16010, 4);
                                    float4 _11829 = _336._m29[_15890]._m7[_16010] * float4(_3487._m0 + (_9338 * _336._m29[_15890]._m2[_11811][_11813]), 1.0);
                                    float _11832 = _11829.x * 0.5;
                                    float _11833 = _11832 + 0.5;
                                    float _11836 = _11829.y * 0.5;
                                    float _11837 = 0.5 - _11836;
                                    float _11839 = _11829.z;
                                    float3 _11840 = float3(_11833, _11837, _11839);
                                    float _11856 = _11728.x * 2.0;
                                    float _11857 = fast::min(fast::min(_11833, _11837), fast::min(0.5 - _11832, _11836 + 0.5)) - _11856;
                                    if ((isunordered(_11857, 0.0) || _11857 < 0.0))
                                    {
                                        _16010++;
                                        continue;
                                    }
                                    float _11905 = float(_336._m29[_15890]._m4 + _16010);
                                    int _16011;
                                    float _16012;
                                    _16012 = 0.0;
                                    _16011 = -1;
                                    float _16033;
                                    for (; _16011 <= 1; _16012 = _16033, _16011++)
                                    {
                                        _16033 = _16012;
                                        for (int _16031 = -1; _16031 <= 1; )
                                        {
                                            float4 _11932 = float4(_11840.xy + (float2(float(_16011), float(_16031)) * _11728), _11905, _11839);
                                            _16033 += _1770.sample_compare(_1770Smplr, _11932.xy, uint(rint(_11932.z)), _11839);
                                            _16031++;
                                            continue;
                                        }
                                    }
                                    float _11946 = _16012 * 0.111111111938953399658203125;
                                    int _11877 = _16010 + 1;
                                    bool _11883 = _336._m29[_15890]._m6 > 0.0;
                                    float _16013;
                                    if ((_11877 == _336._m29[_15890]._m3) && _11883)
                                    {
                                        _16013 = mix(1.0, _11946, fast::clamp(_11857 / _336._m29[_15890]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16013 = _11946;
                                    }
                                    float _11753 = _11857 * 10.0;
                                    bool _11755 = _11753 < 1.0;
                                    bool _11762;
                                    if (_11755)
                                    {
                                        _11762 = _11877 < _336._m29[_15890]._m3;
                                    }
                                    else
                                    {
                                        _11762 = _11755;
                                    }
                                    float _16023;
                                    if (_11762)
                                    {
                                        float4 _11971 = _336._m29[_15890]._m7[_11877] * float4(_3487._m0 + (_9338 * _336._m29[_15890]._m2[_11877 / 4][spvSMod(_11877, 4)]), 1.0);
                                        float _11974 = _11971.x * 0.5;
                                        float _11975 = _11974 + 0.5;
                                        float _11978 = _11971.y * 0.5;
                                        float _11979 = 0.5 - _11978;
                                        float _11981 = _11971.z;
                                        float3 _11982 = float3(_11975, _11979, _11981);
                                        float _11999 = fast::min(fast::min(_11975, _11979), fast::min(0.5 - _11974, _11978 + 0.5)) - _11856;
                                        float _16024;
                                        if (_11999 >= 0.0)
                                        {
                                            float _12047 = float(_336._m29[_15890]._m4 + _11877);
                                            int _16018;
                                            float _16019;
                                            _16019 = 0.0;
                                            _16018 = -1;
                                            float _16030;
                                            for (; _16018 <= 1; _16019 = _16030, _16018++)
                                            {
                                                _16030 = _16019;
                                                for (int _16028 = -1; _16028 <= 1; )
                                                {
                                                    float4 _12074 = float4(_11982.xy + (float2(float(_16018), float(_16028)) * _11728), _12047, _11981);
                                                    _16030 += _1770.sample_compare(_1770Smplr, _12074.xy, uint(rint(_12074.z)), _11981);
                                                    _16028++;
                                                    continue;
                                                }
                                            }
                                            float _12088 = _16019 * 0.111111111938953399658203125;
                                            float _16020;
                                            if (((_16010 + 2) == _336._m29[_15890]._m3) && _11883)
                                            {
                                                _16020 = mix(1.0, _12088, fast::clamp(_11999 / _336._m29[_15890]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16020 = _12088;
                                            }
                                            _16024 = mix(_16020, _16013, _11753);
                                        }
                                        else
                                        {
                                            float _16025;
                                            if (_11883)
                                            {
                                                _16025 = mix(1.0, _16013, _11753);
                                            }
                                            else
                                            {
                                                _16025 = _16013;
                                            }
                                            _16024 = _16025;
                                        }
                                        _16023 = _16024;
                                    }
                                    else
                                    {
                                        _16023 = _16013;
                                    }
                                    _16035 = _16023;
                                    _16026 = true;
                                    break;
                                }
                                else
                                {
                                    _16035 = _16039;
                                    _16026 = false;
                                    break;
                                }
                            }
                            if (_16026)
                            {
                                _16034 = _16035;
                                break;
                            }
                            _16034 = 1.0;
                            break;
                        } while(false);
                        float _11603 = _16055 * _16034;
                        if (_11603 <= 0.0)
                        {
                            _17372 = _16034;
                            _17227 = _15892;
                            _17226 = _15891;
                            continue;
                        }
                        float3 _12108 = (_336._m29[_15890]._m1.xyz * _336._m29[_15890]._m1.w) * _336._m13;
                        float3 _12121 = powr(fast::max(mix(float3(dot(_12108, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12108, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17372 = _16034;
                        _17227 = _15892 + ((_12121 * _16007) * _11603);
                        _17226 = _15891 + (((_12121 * _11603) * _15408.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11557 + _3492), _15822)), _15821.w));
                    }
                    _15899 = _15891;
                    _15894 = _15892;
                    _15893 = _9392;
                }
                else
                {
                    _15899 = float3(0.0);
                    _15894 = float3(0.0);
                    _15893 = float3(0.0);
                }
                float3 _15908;
                float3 _15909;
                float3 _15910;
                if (_8921 > 0.0)
                {
                    float3 _8959 = float3(_8921);
                    bool _12173;
                    if (_3507)
                    {
                        _12173 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _12173 = _3507;
                    }
                    float3 _12176 = fast::normalize(_3487._m1);
                    float3 _15896;
                    _15896 = float3(0.0);
                    float3 _17228;
                    for (int _15895 = 0; _15895 < _336._m27; _15896 = _17228, _15895++)
                    {
                        float _12189 = dot(_336._m29[_15895]._m0.xyz, _12176);
                        float _15985;
                        if (_12173)
                        {
                            _15985 = fast::max(0.0, _12189);
                        }
                        else
                        {
                            _15985 = abs(_12189);
                        }
                        if (_15985 <= 0.0)
                        {
                            _17228 = _15896;
                            continue;
                        }
                        float _15987;
                        if (_336._m29[_15895]._m5 > 0.0)
                        {
                            _15987 = mix(1.0, _1655.sample(_1655Smplr, (((_3487._m0.xy + (_336._m41.xy * (_336._m41.z - _3487._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15895]._m5 * fast::clamp(1.0 - ((_3487._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15987 = 1.0;
                        }
                        float _16000;
                        if (_15987 > 0.0)
                        {
                            float _15990;
                            do
                            {
                                int _12305 = _336._m29[_15895]._m3 - 1;
                                if (_12305 < 0)
                                {
                                    _15990 = 1.0;
                                    break;
                                }
                                float4 _12386 = _336._m29[_15895]._m7[_12305] * float4(_3487._m0 + (_12176 * _336._m29[_15895]._m2[_12305 / 4][spvSMod(_12305, 4)]), 1.0);
                                float _12389 = _12386.x * 0.5;
                                float _12390 = _12389 + 0.5;
                                float _12393 = _12386.y * 0.5;
                                float _12394 = 0.5 - _12393;
                                float _12396 = _12386.z;
                                float _12414 = fast::min(fast::min(_12390, _12394), fast::min(0.5 - _12389, _12393 + 0.5)) - ((float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12414, 0.0) || _12414 < 0.0))
                                {
                                    _15990 = 1.0;
                                    break;
                                }
                                float4 _12341 = float4(_12390, _12394, float(_336._m29[_15895]._m4 + _12305), _12396);
                                float _12343 = _1770.sample_compare(_1770Smplr, _12341.xy, uint(rint(_12341.z)), _12396);
                                float _15989;
                                if (_336._m29[_15895]._m6 > 0.0)
                                {
                                    _15989 = mix(1.0, _12343, fast::clamp(_12414 / _336._m29[_15895]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15989 = _12343;
                                }
                                _15990 = _15989;
                                break;
                            } while(false);
                            _16000 = _15987 * _15990;
                        }
                        else
                        {
                            _16000 = _15987;
                        }
                        float3 _12436 = (_336._m29[_15895]._m1.xyz * _336._m29[_15895]._m1.w) * _336._m13;
                        _17228 = _15896 + ((powr(fast::max(mix(float3(dot(_12436, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12436, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15985) * _16000);
                    }
                    _15910 = mix(_15893, _3487._m9, _8959);
                    _15909 = mix(_15894, _3487._m10 + _15896, _8959);
                    _15908 = _15899 * (1.0 - _8921);
                }
                else
                {
                    _15910 = _15893;
                    _15909 = _15894;
                    _15908 = _15899;
                }
                float4 _3798 = out.m_3481;
                float3 _12470 = powr(fast::max((powr(fast::max(_3798.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15910 * (1.0 - (in.m_3429 * _336._m16))) + _15909, float3(_1039._m19))) + (_15908 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3481.x = _12470.x;
                out.m_3481.y = _12470.y;
                out.m_3481.z = _12470.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _3824 = out.m_3481;
                float3 _3826 = _3824.xyz + (_15693.xyz * _1039._m20);
                out.m_3481.x = _3826.x;
                out.m_3481.y = _3826.y;
                out.m_3481.z = _3826.z;
            }
            float4 _3834 = out.m_3481;
            float4 _15983;
            do
            {
                float _12603 = _336._m6.w * _336._m34;
                float3 _12677 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _12678 = -_12677;
                float _12630 = _12678.z;
                float _12634 = fast::min(_12630, _3487._m0.z);
                float _12638 = fast::max(_12630, _3487._m0.z);
                float _12641 = _12638 - _12634;
                float _15960;
                if (_12641 > 1.0)
                {
                    _15960 = ((fast::min(_12638, _336._m35) - fast::min(_12634, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_12634, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_12638, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _12641;
                }
                else
                {
                    _15960 = exp((-fast::max((0.5 * (_12634 + _12638)) - _336._m35, 0.0)) / _336._m37);
                }
                float _12617 = _12603 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3497 * mix(_15960, 1.0, _336._m36));
                float _15965;
                do
                {
                    if (_336._m6.w <= 0.0)
                    {
                        _15965 = 0.0;
                        break;
                    }
                    float _15961;
                    do
                    {
                        if (_336._m28.y <= 0.0)
                        {
                            _15961 = 0.0;
                            break;
                        }
                        _15961 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_12678, _3487._m0));
                        break;
                    } while(false);
                    float _15964;
                    do
                    {
                        if (_336._m7.w <= 0.0)
                        {
                            _15964 = 0.0;
                            break;
                        }
                        float _15963;
                        _15963 = 0.0;
                        for (int _15962 = 0; _15962 < 16; )
                        {
                            float2 _12845 = mix(_12678.xy, _3487._m0.xy, float2((float(_15962) + 0.5) * 0.0625));
                            float2 _12856 = fast::min(_12845 - _336._m8.xy, _336._m8.zw - _12845);
                            _15963 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_12856.x, _12856.y)));
                            _15962++;
                            continue;
                        }
                        _15964 = 1.0 - exp(-(((_15963 * 0.375) * distance(_12678.xy, _3487._m0.xy)) / _336._m7.w));
                        break;
                    } while(false);
                    _15965 = _336._m6.w * fast::max(_15961, _15964);
                    break;
                } while(false);
                float _15972;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _15972 = 1.0 - smoothstep(_1039._m24, _1039._m25, _3497);
                }
                else
                {
                    _15972 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _12512 = mix(_3834.xyz, _336._m6.xyz, float3(_12617));
                    float4 _15644;
                    _15644.x = _12512.x;
                    _15644.y = _12512.y;
                    _15644.z = _12512.z;
                    float3 _12896 = fast::normalize(_3487._m0 + _12677);
                    float4 _12930 = _909.sample(_909Smplr, float3(-_12896.x, _12896.yz));
                    float _12953 = fast::max(dot(_12896, _336._m31.xyz), 0.0);
                    float _12957 = 1.0 - abs(_12896.z);
                    float _15978;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15978 = 0.0;
                            break;
                        }
                        float3 _13012 = fast::normalize(_12896);
                        float _13014 = _13012.z;
                        float _15977;
                        if (_13014 > 0.0)
                        {
                            _15977 = fast::clamp((fast::max(_336._m35 - _12630, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12630, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13014 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15977 = 1.0;
                        }
                        _15978 = (_12603 * (1.0 - smoothstep(0.0, _336._m7.z, _13014))) * mix(_15977, 1.0, _336._m36);
                        break;
                    } while(false);
                    _15983 = float4(mix(_15644.xyz, mix((_12930.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_12953 * _12953) * _12953) * _12953) * _12957) * _12957) + (0.5 * powr(_12953, 64.0)))), _336._m6.xyz, float3(fast::max(_15978, _336._m6.w * _336._m30.w))), float3(_15965)), _3834.w * _15972);
                    break;
                }
                float4 _15984;
                if (_1039._m26 < 0.0)
                {
                    if (_15972 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12553 = mix(_3834.xyz, _336._m6.xyz, float3(_12617));
                    float4 _15666 = _3834;
                    _15666.x = _12553.x;
                    _15666.y = _12553.y;
                    _15666.z = _12553.z;
                    float3 _13097 = fast::normalize(_3487._m0 + _12677);
                    float4 _13131 = _909.sample(_909Smplr, float3(-_13097.x, _13097.yz));
                    float _13154 = fast::max(dot(_13097, _336._m31.xyz), 0.0);
                    float _13158 = 1.0 - abs(_13097.z);
                    float _15974;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15974 = 0.0;
                            break;
                        }
                        float3 _13213 = fast::normalize(_13097);
                        float _13215 = _13213.z;
                        float _15973;
                        if (_13215 > 0.0)
                        {
                            _15973 = fast::clamp((fast::max(_336._m35 - _12630, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12630, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13215 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15973 = 1.0;
                        }
                        _15974 = (_12603 * (1.0 - smoothstep(0.0, _336._m7.z, _13215))) * mix(_15973, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _12566 = mix(_15666.xyz, mix((_13131.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13154 * _13154) * _13154) * _13154) * _13158) * _13158) + (0.5 * powr(_13154, 64.0)))), _336._m6.xyz, float3(fast::max(_15974, _336._m6.w * _336._m30.w))), float3(_15965));
                    float4 _15679 = _15666;
                    _15679.x = _12566.x;
                    _15679.y = _12566.y;
                    _15679.z = _12566.z;
                    _15984 = _15679;
                }
                else
                {
                    _15984 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _3834, float4(((1.0 - _12617) * (1.0 - _15965)) * _15972));
                }
                _15983 = _15984;
                break;
            } while(false);
            out.m_3481 = _15983;
        }
        if (_336._m26 == 1)
        {
            float3 _16711;
            do
            {
                int3 _13342 = clamp(int3(floor(((_3487._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                int _13369 = (((((_13342.z * int(_336._m5._m3.y)) + _13342.y) * int(_336._m5._m3.x)) + _13342.x) * 2) + 1;
                if (_1389._m0[_13369] < 3)
                {
                    _16711 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1389._m0[_13369] < 6)
                    {
                        _16711 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_13369] < 9)
                        {
                            _16711 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16711 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3481.x = _16711.x;
            out.m_3481.y = _16711.y;
            out.m_3481.z = _16711.z;
        }
        break;
    } while(false);
    return out;
}


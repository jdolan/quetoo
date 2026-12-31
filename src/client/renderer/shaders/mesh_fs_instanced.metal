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

struct _262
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

struct _329
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _334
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

struct _336
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _329 _m5;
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
    _334 _m29[2];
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

struct _1039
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
    float _m31;
    int _m32;
    float4 _m33[2];
    float4 _m34[3];
};

struct _1384
{
    int _m0[1];
};

struct _1401
{
    int _m0[1];
};

struct _3000
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3002
{
    int _m0;
    _3000 _m1[1];
};

struct _3032
{
    int _m0;
    _3000 _m1[1];
};

struct _3039
{
    uint4 _m0[4];
    float _m1;
};

constant float _16263 = {};
constant float3 _16272 = {};
constant float4 _16297 = {};
constant float4 _18291 = {};

constant spvUnsafeArray<float2, 16> _2621 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3610 [[color(0)]];
    float m_3571 [[color(1)]];
};

struct main0_in
{
    float3 m_3616_m0 [[user(locn0)]];
    float3 m_3616_m1 [[user(locn1)]];
    float3 m_3616_m2 [[user(locn2)]];
    float3 m_3616_m3 [[user(locn3)]];
    float3 m_3616_m4 [[user(locn4)]];
    float3 m_3616_m5 [[user(locn5)]];
    float2 m_3616_m6 [[user(locn6)]];
    float3 m_3616_m7 [[user(locn7)]];
    float4 m_3616_m8 [[user(locn8)]];
    float3 m_3616_m9 [[user(locn9)]];
    float3 m_3616_m10 [[user(locn10)]];
    float m_3616_m11 [[user(locn11)]];
    float m_3574 [[user(locn12), flat]];
    float m_3451 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _336& _338 [[buffer(0)]], constant _3039& _3041 [[buffer(1)]], constant _1039& _1041 [[buffer(2)]], const device _3002& _3004 [[buffer(3)]], const device _3032& _3034 [[buffer(4)]], const device _1384& _1386 [[buffer(5)]], const device _1401& _1403 [[buffer(6)]], texture2d_array<float> _1016 [[texture(0)]], depth2d<float> _2354 [[texture(1)]], depth2d<float> _2365 [[texture(2)]], depth2d<float> _2376 [[texture(3)]], depth2d<float> _2387 [[texture(4)]], depth2d<float> _2398 [[texture(5)]], depth2d<float> _2405 [[texture(6)]], texture3d<float> _1460 [[texture(7)]], texture3d<float> _1475 [[texture(8)]], texturecube<float> _911 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], depth2d_array<float> _1924 [[texture(12)]], texture2d<float> _1809 [[texture(13)]], texture2d<float> _1537 [[texture(14)]], sampler _1016Smplr [[sampler(0)]], sampler _2354Smplr [[sampler(1)]], sampler _2365Smplr [[sampler(2)]], sampler _2376Smplr [[sampler(3)]], sampler _2387Smplr [[sampler(4)]], sampler _2398Smplr [[sampler(5)]], sampler _2405Smplr [[sampler(6)]], sampler _1460Smplr [[sampler(7)]], sampler _1475Smplr [[sampler(8)]], sampler _911Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _1924Smplr [[sampler(12)]], sampler _1809Smplr [[sampler(13)]], sampler _1537Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _262 _3616 = {};
    _3616._m0 = in.m_3616_m0;
    _3616._m1 = in.m_3616_m1;
    _3616._m2 = in.m_3616_m2;
    _3616._m3 = in.m_3616_m3;
    _3616._m4 = in.m_3616_m4;
    _3616._m5 = in.m_3616_m5;
    _3616._m6 = in.m_3616_m6;
    _3616._m7 = in.m_3616_m7;
    _3616._m8 = in.m_3616_m8;
    _3616._m9 = in.m_3616_m9;
    _3616._m10 = in.m_3616_m10;
    _3616._m11 = in.m_3616_m11;
    do
    {
        out.m_3571 = gl_FragCoord.z;
        bool _3576 = in.m_3574 > 0.0;
        bool _3585;
        if (_3576)
        {
            _3585 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3574;
        }
        else
        {
            _3585 = _3576;
        }
        if (_3585)
        {
            discard_fragment();
        }
        bool _3590 = in.m_3574 < 0.0;
        bool _3600;
        if (_3590)
        {
            _3600 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3574);
        }
        else
        {
            _3600 = _3590;
        }
        if (_3600)
        {
            discard_fragment();
        }
        if (_338._m25 != 0)
        {
            out.m_3610 = float4(1.0);
            break;
        }
        float3 _3621 = fast::normalize(-_3616._m2);
        float _3626 = length(_3616._m2);
        bool _3636 = _1041._m14 == 0;
        if (_3636)
        {
            float3 _4092 = float3(_3616._m6, 0.0);
            float4 _4093 = _1016.sample(_1016Smplr, _4092.xy, uint(rint(_4092.z)));
            float4 _17093;
            do
            {
                if (int3(_1016.get_width(), _1016.get_height(), _1016.get_array_size()).z < 4)
                {
                    _17093 = float4(0.0);
                    break;
                }
                float3 _4110 = float3(_3616._m6, 3.0);
                _17093 = _1016.sample(_1016Smplr, _4110.xy, uint(rint(_4110.z)));
                break;
            } while(false);
            float3 _3656 = _4093.xyz * (1.0 - _17093.w);
            _4093.x = _3656.x;
            _4093.y = _3656.y;
            _4093.z = _3656.z;
            float3 _3675 = _4093.xyz + ((_1041._m34[0] * _17093.x).xyz * _17093.w);
            float4 _15621 = _4093;
            _15621.x = _3675.x;
            _15621.y = _3675.y;
            _15621.z = _3675.z;
            float3 _3694 = _15621.xyz + ((_1041._m34[1] * _17093.y).xyz * _17093.w);
            float4 _15629 = _15621;
            _15629.x = _3694.x;
            _15629.y = _3694.y;
            _15629.z = _3694.z;
            float3 _3713 = _15629.xyz + ((_1041._m34[2] * _17093.z).xyz * _17093.w);
            float4 _15637 = _15629;
            _15637.x = _3713.x;
            _15637.y = _3713.y;
            _15637.z = _3713.z;
            float4 _17097;
            if (_338._m26 == 2)
            {
                float3 _17095;
                do
                {
                    int3 _4173 = clamp(int3(floor(((_3616._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4200 = (((((_4173.z * int(_338._m5._m3.y)) + _4173.y) * int(_338._m5._m3.x)) + _4173.x) * 2) + 1;
                    if (_1386._m0[_4200] < 3)
                    {
                        _17095 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1386._m0[_4200] < 6)
                        {
                            _17095 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1386._m0[_4200] < 9)
                            {
                                _17095 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17095 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4122 = _17095 * (0.5 + dot(_15637.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15646 = _15637;
                _15646.x = _4122.x;
                _15646.y = _4122.y;
                _15646.z = _4122.z;
                _17097 = _15646;
            }
            else
            {
                _17097 = _15637;
            }
            out.m_3610 = _17097 * _3616._m8;
            float _4242 = fast::clamp((_3626 - _338._m17) * 0.0078125, 0.0, 1.0);
            float3 _17220;
            float3 _17221;
            float3 _17226;
            float4 _17241;
            float3 _17245;
            if (_4242 < 1.0)
            {
                float4 _17148;
                float3 _17149;
                if ((_1041._m14 & 131072) == 131072)
                {
                    _17149 = fast::normalize(_3616._m3);
                    _17148 = float4(_17097.xyz, powr(1.0 + _1041._m11, 4.0));
                }
                else
                {
                    float3 _4374 = float3(_3616._m6, 1.0);
                    float3 _4385 = float3(_1041._m9, _1041._m9, 1.0);
                    float3 _4410 = float3(_3616._m6, 2.0);
                    float4 _4411 = _1016.sample(_1016Smplr, _4410.xy, uint(rint(_4410.z)));
                    float3 _4416 = _4411.xyz * _1041._m10;
                    float4 _15652;
                    _15652.x = _4416.x;
                    _15652.y = _4416.y;
                    _15652.z = _4416.z;
                    float2 _4443;
                    _4443.x = _1016.calculate_clamped_lod(_1016Smplr, _3616._m6);
                    _4443.y = _1016.calculate_unclamped_lod(_1016Smplr, _3616._m6);
                    float _4465 = powr(1.0 + (_1041._m11 * _4411.w), 4.0);
                    _17149 = fast::normalize(float3x3(_3616._m4, _3616._m5, _3616._m3) * (((_1016.sample(_1016Smplr, _4374.xy, uint(rint(_4374.z))).xyz * 2.0) - float3(1.0)) * _4385));
                    _17148 = float4(_15652.xyz * powr((_4465 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4465 * fast::min(1.0 / (1.0 + (_4465 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4374.xy, uint(rint(_4374.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4385), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4465 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4374.xy, uint(rint(_4374.z)), level(fast::max(1.0, _4443.x))).xyz * 2.0) - float3(1.0)) * _4385), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4536 = powr(fast::max(_17148.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15667 = _17148;
                _15667.x = _4536.x;
                _15667.y = _4536.y;
                _15667.z = _4536.z;
                float _4544 = fract(sin(dot(_3616._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4254 = sin(_4544);
                float _4256 = cos(_4544);
                float3 _4659 = fast::normalize(_3616._m1);
                float _4680 = 0.5 * _4659.z;
                float4 _4718 = _1475.sample(_1475Smplr, _3616._m7);
                float4 _4725 = _1475.sample(_1475Smplr, _3616._m7);
                float _4690 = fast::max(0.25, _4718.y) * (1.0 - (_4725.x * _338._m16));
                float3 _17151;
                _17151 = float3(0.0);
                for (int _17150 = 0; _17150 < _338._m27; )
                {
                    float3 _4778 = (_338._m29[_17150]._m1.xyz * _338._m29[_17150]._m1.w) * _338._m13;
                    _17151 += (powr(fast::max(mix(float3(dot(_4778, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4778, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17150]._m0.z, 0.0));
                    _17150++;
                    continue;
                }
                float3 _4713 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _4659, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _4690, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4680)) + (((_17151 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4690), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4680));
                float3 _17163;
                float3 _17166;
                if (_338._m23 == 0)
                {
                    int3 _4819 = clamp(int3(floor(((_3616._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4840 = ((((_4819.z * int(_338._m5._m3.y)) + _4819.y) * int(_338._m5._m3.x)) + _4819.x) * 2;
                    int _4846 = _4840 + 1;
                    float3 _17164;
                    float3 _17167;
                    _17167 = float3(0.0);
                    _17164 = float3(0.0);
                    float3 _17831;
                    float3 _17832;
                    for (int _17152 = 0; _17152 < _1386._m0[_4846]; _17167 = _17832, _17164 = _17831, _17152++)
                    {
                        int _4589 = _1386._m0[_4840] + _17152;
                        do
                        {
                            float3 _4883 = _3004._m1[_1403._m0[_4589]]._m0.xyz - _3616._m0;
                            float _4892 = fast::clamp(1.0 - (length(_4883) / _3004._m1[_1403._m0[_4589]]._m0.w), 0.0, 1.0);
                            if (_4892 <= 0.0)
                            {
                                _17832 = _17167;
                                _17831 = _17164;
                                break;
                            }
                            float3 _4906 = fast::normalize(_338._m2 * float4(_4883, 0.0)).xyz;
                            float _4921 = dot(_4906, _17149);
                            float _17679;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17679 = abs(_4921);
                            }
                            else
                            {
                                _17679 = fast::max(0.0, _4921);
                            }
                            if ((_4892 * _17679) <= 0.0)
                            {
                                _17832 = _17167;
                                _17831 = _17164;
                                break;
                            }
                            float3 _4993 = (_3004._m1[_1403._m0[_4589]]._m1.xyz * _3004._m1[_1403._m0[_4589]]._m1.w) * _338._m13;
                            float3 _5006 = powr(fast::max(mix(float3(dot(_4993, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4993, float3(_338._m14)) * _4892, float3(0.0)), float3(2.2000000476837158203125));
                            float _17737;
                            do
                            {
                                if (_3004._m1[_1403._m0[_4589]]._m2.x < 0.0)
                                {
                                    _17737 = 1.0;
                                    break;
                                }
                                float2 _5069 = float2(int2(_2354.get_width(), _2354.get_height()));
                                float2 _5076 = _3004._m1[_1403._m0[_4589]]._m2 / _5069;
                                float3 _5086 = _3616._m0 - _3004._m1[_1403._m0[_4589]]._m0.xyz;
                                float _5098 = ((_3004._m1[_1403._m0[_4589]]._m0.w * 3.0) * (length(_5086) / _3004._m1[_1403._m0[_4589]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5120 = (_3616._m0 + ((_3616._m1 * _5098) * (1.0 - fast::max(dot(_3616._m1, fast::normalize(-_5086)), 0.0)))) - _3004._m1[_1403._m0[_4589]]._m0.xyz;
                                float _5126 = length(_5120) / _3004._m1[_1403._m0[_4589]]._m0.w;
                                float3 _5257 = abs(_5120);
                                float _5259 = _5257.x;
                                float _5261 = _5257.y;
                                bool _5262 = _5259 >= _5261;
                                bool _5270;
                                if (_5262)
                                {
                                    _5270 = _5259 >= _5257.z;
                                }
                                else
                                {
                                    _5270 = _5262;
                                }
                                int _17682;
                                if (_5270)
                                {
                                    _17682 = (_5120.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5296 = _5261 >= _5259;
                                    bool _5304;
                                    if (_5296)
                                    {
                                        _5304 = _5261 >= _5257.z;
                                    }
                                    else
                                    {
                                        _5304 = _5296;
                                    }
                                    int _17684;
                                    if (_5304)
                                    {
                                        _17684 = (_5120.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17684 = (_5120.z > 0.0) ? 4 : 5;
                                    }
                                    _17682 = _17684;
                                }
                                float3 _17687;
                                float3 _17692;
                                if (_17682 == 0)
                                {
                                    _17692 = float3(0.0, -1.0, 0.0);
                                    _17687 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17688;
                                    float3 _17693;
                                    if (_17682 == 1)
                                    {
                                        _17693 = float3(0.0, -1.0, 0.0);
                                        _17688 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17689;
                                        float3 _17694;
                                        if (_17682 == 2)
                                        {
                                            _17694 = float3(0.0, 0.0, 1.0);
                                            _17689 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5368 = _17682 == 3;
                                            float3 _17690;
                                            if (_5368)
                                            {
                                                _17690 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17690 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17682 == 4));
                                            }
                                            _17694 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5368));
                                            _17689 = _17690;
                                        }
                                        _17693 = _17694;
                                        _17688 = _17689;
                                    }
                                    _17692 = _17693;
                                    _17687 = _17688;
                                }
                                float2 _5138 = float2(0.5) / _5069;
                                float2 _5141 = _5076 + _5138;
                                float2 _5147 = (_5076 + float2(0.03125)) - _5138;
                                float _5154 = _4892 * fast::clamp(1.0 - (_3626 * 0.00048828125), 0.0, 1.0);
                                int _17697;
                                if (_5154 > 0.300000011920928955078125)
                                {
                                    _17697 = 1;
                                }
                                else
                                {
                                    _17697 = (_5154 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5167 = max(1, (_338._m18 / _17697));
                                float _17699;
                                _17699 = 0.0;
                                float _5241;
                                for (int _17698 = 0; _17698 < _5167; _17699 = _5241, _17698++)
                                {
                                    float3 _5213 = _5120 + (((_17687 * ((_4256 * _2621[_17698].x) - (_4254 * _2621[_17698].y))) - (_17692 * ((_4254 * _2621[_17698].x) + (_4256 * _2621[_17698].y)))) * _5098);
                                    float3 _5385 = abs(_5213);
                                    float _5387 = _5385.x;
                                    float _5389 = _5385.y;
                                    bool _5390 = _5387 >= _5389;
                                    bool _5398;
                                    if (_5390)
                                    {
                                        _5398 = _5387 >= _5385.z;
                                    }
                                    else
                                    {
                                        _5398 = _5390;
                                    }
                                    float _17700;
                                    float _17705;
                                    float _17710;
                                    int _17715;
                                    if (_5398)
                                    {
                                        bool _5404 = _5213.x > 0.0;
                                        float _17701;
                                        if (_5404)
                                        {
                                            _17701 = -_5213.z;
                                        }
                                        else
                                        {
                                            _17701 = _5213.z;
                                        }
                                        _17715 = _5404 ? 0 : 1;
                                        _17710 = _5387;
                                        _17705 = -_5213.y;
                                        _17700 = _17701;
                                    }
                                    else
                                    {
                                        bool _5424 = _5389 >= _5387;
                                        bool _5432;
                                        if (_5424)
                                        {
                                            _5432 = _5389 >= _5385.z;
                                        }
                                        else
                                        {
                                            _5432 = _5424;
                                        }
                                        float _17702;
                                        float _17707;
                                        float _17712;
                                        int _17717;
                                        if (_5432)
                                        {
                                            bool _5438 = _5213.y > 0.0;
                                            float _17708;
                                            if (_5438)
                                            {
                                                _17708 = _5213.z;
                                            }
                                            else
                                            {
                                                _17708 = -_5213.z;
                                            }
                                            _17717 = _5438 ? 2 : 3;
                                            _17712 = _5389;
                                            _17707 = _17708;
                                            _17702 = _5213.x;
                                        }
                                        else
                                        {
                                            bool _5456 = _5213.z > 0.0;
                                            float _17704;
                                            if (_5456)
                                            {
                                                _17704 = _5213.x;
                                            }
                                            else
                                            {
                                                _17704 = -_5213.x;
                                            }
                                            _17717 = _5456 ? 4 : 5;
                                            _17712 = _5385.z;
                                            _17707 = -_5213.y;
                                            _17702 = _17704;
                                        }
                                        _17715 = _17717;
                                        _17710 = _17712;
                                        _17705 = _17707;
                                        _17700 = _17702;
                                    }
                                    float2 _5481 = (float2(_17700, _17705) / float2(2.0 * _17710)) + float2(0.5);
                                    _5481.y = 1.0 - _5481.y;
                                    float3 _5237 = float3(fast::clamp(_5076 + (_5481 * float2(0.03125)), _5141, _5147), _5126);
                                    float _17720;
                                    do
                                    {
                                        if (_17715 == 0)
                                        {
                                            _17720 = _2354.sample_compare(_2354Smplr, _5237.xy, _5126);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17715 == 1)
                                            {
                                                _17720 = _2365.sample_compare(_2365Smplr, _5237.xy, _5126);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17715 == 2)
                                                {
                                                    _17720 = _2376.sample_compare(_2376Smplr, _5237.xy, _5126);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17715 == 3)
                                                    {
                                                        _17720 = _2387.sample_compare(_2387Smplr, _5237.xy, _5126);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17715 == 4)
                                                        {
                                                            _17720 = _2398.sample_compare(_2398Smplr, _5237.xy, _5126);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17720 = _2405.sample_compare(_2405Smplr, _5237.xy, _5126);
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
                                    _5241 = _17699 + _17720;
                                }
                                _17737 = _17699 / float(_5167);
                                break;
                            } while(false);
                            if (_17737 <= 0.0)
                            {
                                _17832 = _17167;
                                _17831 = _17164;
                                break;
                            }
                            _17832 = _17167 + ((_5006 * _17679) * _17737);
                            _17831 = _17164 + (((_5006 * _17737) * _15667.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4906 + _3621), _17149)), _17148.w));
                            break;
                        } while(false);
                    }
                    _17166 = _17167;
                    _17163 = _17164;
                }
                else
                {
                    _17166 = float3(0.0);
                    _17163 = float3(0.0);
                }
                float3 _17162;
                float3 _17165;
                _17165 = _17166;
                _17162 = _17163;
                spvUnsafeArray<uint4, 4> _4557;
                float3 _18024;
                float3 _18025;
                for (int _17153 = 0; _17153 < _3034._m0; _17165 = _18025, _17162 = _18024, _17153++)
                {
                    _4557[0] = _3041._m0[0u];
                    _4557[1] = _3041._m0[1u];
                    _4557[2] = _3041._m0[2u];
                    _4557[3] = _3041._m0[3u];
                    if ((_4557[_17153 >> 7][(_17153 >> 5) & 3] & (1u << uint(_17153 & 31))) != 0u)
                    {
                        float3 _17651;
                        float3 _17652;
                        do
                        {
                            float3 _5607 = _3034._m1[_17153]._m0.xyz - _3616._m0;
                            float _5616 = fast::clamp(1.0 - (length(_5607) / _3034._m1[_17153]._m0.w), 0.0, 1.0);
                            if (_5616 <= 0.0)
                            {
                                _17652 = _17165;
                                _17651 = _17162;
                                break;
                            }
                            float3 _5630 = fast::normalize(_338._m2 * float4(_5607, 0.0)).xyz;
                            float _5645 = dot(_5630, _17149);
                            float _17499;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17499 = abs(_5645);
                            }
                            else
                            {
                                _17499 = fast::max(0.0, _5645);
                            }
                            if ((_5616 * _17499) <= 0.0)
                            {
                                _17652 = _17165;
                                _17651 = _17162;
                                break;
                            }
                            float3 _5717 = (_3034._m1[_17153]._m1.xyz * _3034._m1[_17153]._m1.w) * _338._m13;
                            float3 _5730 = powr(fast::max(mix(float3(dot(_5717, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5717, float3(_338._m14)) * _5616, float3(0.0)), float3(2.2000000476837158203125));
                            float _17557;
                            do
                            {
                                if (_3034._m1[_17153]._m2.x < 0.0)
                                {
                                    _17557 = 1.0;
                                    break;
                                }
                                float2 _5793 = float2(int2(_2354.get_width(), _2354.get_height()));
                                float2 _5800 = _3034._m1[_17153]._m2 / _5793;
                                float3 _5810 = _3616._m0 - _3034._m1[_17153]._m0.xyz;
                                float _5822 = ((_3034._m1[_17153]._m0.w * 3.0) * (length(_5810) / _3034._m1[_17153]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5844 = (_3616._m0 + ((_3616._m1 * _5822) * (1.0 - fast::max(dot(_3616._m1, fast::normalize(-_5810)), 0.0)))) - _3034._m1[_17153]._m0.xyz;
                                float _5850 = length(_5844) / _3034._m1[_17153]._m0.w;
                                float3 _5981 = abs(_5844);
                                float _5983 = _5981.x;
                                float _5985 = _5981.y;
                                bool _5986 = _5983 >= _5985;
                                bool _5994;
                                if (_5986)
                                {
                                    _5994 = _5983 >= _5981.z;
                                }
                                else
                                {
                                    _5994 = _5986;
                                }
                                int _17502;
                                if (_5994)
                                {
                                    _17502 = (_5844.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6020 = _5985 >= _5983;
                                    bool _6028;
                                    if (_6020)
                                    {
                                        _6028 = _5985 >= _5981.z;
                                    }
                                    else
                                    {
                                        _6028 = _6020;
                                    }
                                    int _17504;
                                    if (_6028)
                                    {
                                        _17504 = (_5844.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17504 = (_5844.z > 0.0) ? 4 : 5;
                                    }
                                    _17502 = _17504;
                                }
                                float3 _17507;
                                float3 _17512;
                                if (_17502 == 0)
                                {
                                    _17512 = float3(0.0, -1.0, 0.0);
                                    _17507 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17508;
                                    float3 _17513;
                                    if (_17502 == 1)
                                    {
                                        _17513 = float3(0.0, -1.0, 0.0);
                                        _17508 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17509;
                                        float3 _17514;
                                        if (_17502 == 2)
                                        {
                                            _17514 = float3(0.0, 0.0, 1.0);
                                            _17509 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6092 = _17502 == 3;
                                            float3 _17510;
                                            if (_6092)
                                            {
                                                _17510 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17510 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17502 == 4));
                                            }
                                            _17514 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6092));
                                            _17509 = _17510;
                                        }
                                        _17513 = _17514;
                                        _17508 = _17509;
                                    }
                                    _17512 = _17513;
                                    _17507 = _17508;
                                }
                                float2 _5862 = float2(0.5) / _5793;
                                float2 _5865 = _5800 + _5862;
                                float2 _5871 = (_5800 + float2(0.03125)) - _5862;
                                float _5878 = _5616 * fast::clamp(1.0 - (_3626 * 0.00048828125), 0.0, 1.0);
                                int _17517;
                                if (_5878 > 0.300000011920928955078125)
                                {
                                    _17517 = 1;
                                }
                                else
                                {
                                    _17517 = (_5878 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5891 = max(1, (_338._m18 / _17517));
                                float _17519;
                                _17519 = 0.0;
                                float _5965;
                                for (int _17518 = 0; _17518 < _5891; _17519 = _5965, _17518++)
                                {
                                    float3 _5937 = _5844 + (((_17507 * ((_4256 * _2621[_17518].x) - (_4254 * _2621[_17518].y))) - (_17512 * ((_4254 * _2621[_17518].x) + (_4256 * _2621[_17518].y)))) * _5822);
                                    float3 _6109 = abs(_5937);
                                    float _6111 = _6109.x;
                                    float _6113 = _6109.y;
                                    bool _6114 = _6111 >= _6113;
                                    bool _6122;
                                    if (_6114)
                                    {
                                        _6122 = _6111 >= _6109.z;
                                    }
                                    else
                                    {
                                        _6122 = _6114;
                                    }
                                    float _17520;
                                    float _17525;
                                    float _17530;
                                    int _17535;
                                    if (_6122)
                                    {
                                        bool _6128 = _5937.x > 0.0;
                                        float _17521;
                                        if (_6128)
                                        {
                                            _17521 = -_5937.z;
                                        }
                                        else
                                        {
                                            _17521 = _5937.z;
                                        }
                                        _17535 = _6128 ? 0 : 1;
                                        _17530 = _6111;
                                        _17525 = -_5937.y;
                                        _17520 = _17521;
                                    }
                                    else
                                    {
                                        bool _6148 = _6113 >= _6111;
                                        bool _6156;
                                        if (_6148)
                                        {
                                            _6156 = _6113 >= _6109.z;
                                        }
                                        else
                                        {
                                            _6156 = _6148;
                                        }
                                        float _17522;
                                        float _17527;
                                        float _17532;
                                        int _17537;
                                        if (_6156)
                                        {
                                            bool _6162 = _5937.y > 0.0;
                                            float _17528;
                                            if (_6162)
                                            {
                                                _17528 = _5937.z;
                                            }
                                            else
                                            {
                                                _17528 = -_5937.z;
                                            }
                                            _17537 = _6162 ? 2 : 3;
                                            _17532 = _6113;
                                            _17527 = _17528;
                                            _17522 = _5937.x;
                                        }
                                        else
                                        {
                                            bool _6180 = _5937.z > 0.0;
                                            float _17524;
                                            if (_6180)
                                            {
                                                _17524 = _5937.x;
                                            }
                                            else
                                            {
                                                _17524 = -_5937.x;
                                            }
                                            _17537 = _6180 ? 4 : 5;
                                            _17532 = _6109.z;
                                            _17527 = -_5937.y;
                                            _17522 = _17524;
                                        }
                                        _17535 = _17537;
                                        _17530 = _17532;
                                        _17525 = _17527;
                                        _17520 = _17522;
                                    }
                                    float2 _6205 = (float2(_17520, _17525) / float2(2.0 * _17530)) + float2(0.5);
                                    _6205.y = 1.0 - _6205.y;
                                    float3 _5961 = float3(fast::clamp(_5800 + (_6205 * float2(0.03125)), _5865, _5871), _5850);
                                    float _17540;
                                    do
                                    {
                                        if (_17535 == 0)
                                        {
                                            _17540 = _2354.sample_compare(_2354Smplr, _5961.xy, _5850);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17535 == 1)
                                            {
                                                _17540 = _2365.sample_compare(_2365Smplr, _5961.xy, _5850);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17535 == 2)
                                                {
                                                    _17540 = _2376.sample_compare(_2376Smplr, _5961.xy, _5850);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17535 == 3)
                                                    {
                                                        _17540 = _2387.sample_compare(_2387Smplr, _5961.xy, _5850);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17535 == 4)
                                                        {
                                                            _17540 = _2398.sample_compare(_2398Smplr, _5961.xy, _5850);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17540 = _2405.sample_compare(_2405Smplr, _5961.xy, _5850);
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
                                    _5965 = _17519 + _17540;
                                }
                                _17557 = _17519 / float(_5891);
                                break;
                            } while(false);
                            if (_17557 <= 0.0)
                            {
                                _17652 = _17165;
                                _17651 = _17162;
                                break;
                            }
                            _17652 = _17165 + ((_5730 * _17499) * _17557);
                            _17651 = _17162 + (((_5730 * _17557) * _15667.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5630 + _3621), _17149)), _17148.w));
                            break;
                        } while(false);
                        _18025 = _17652;
                        _18024 = _17651;
                    }
                    else
                    {
                        _18025 = _17165;
                        _18024 = _17162;
                    }
                }
                float3 _17216;
                do
                {
                    float4 _6381 = _1460.sample(_1460Smplr, _3616._m7);
                    float3 _6389 = ((_6381.xyz * 2.0) - float3(1.0)) * _338._m15;
                    float _6307 = length(_6389);
                    if (_6307 == 0.0)
                    {
                        _17216 = _17165;
                        break;
                    }
                    float _6333 = _6307 * ((dot(_3616._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _6389)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6333 == 0.0)
                    {
                        _17216 = _17165;
                        break;
                    }
                    float3 _6349 = (_3616._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                    float3 _6404 = floor(_6349);
                    float3 _6407 = _6349 - _6404;
                    float3 _6415 = (_6407 * _6407) * (float3(3.0) - (_6407 * 2.0));
                    float3 _6489 = fract(_6404 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6498 = _6489 + float3(dot(_6489, _6489.yxz + float3(19.1900005340576171875)));
                    float _6500 = _6498.x;
                    float _6502 = _6498.y;
                    float _6505 = _6498.z;
                    float3 _6532 = fract((_6404 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6541 = _6532 + float3(dot(_6532, _6532.yxz + float3(19.1900005340576171875)));
                    float _6543 = _6541.x;
                    float _6545 = _6541.y;
                    float _6548 = _6541.z;
                    float _6429 = _6415.x;
                    float3 _6575 = fract((_6404 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6584 = _6575 + float3(dot(_6575, _6575.yxz + float3(19.1900005340576171875)));
                    float _6586 = _6584.x;
                    float _6588 = _6584.y;
                    float _6591 = _6584.z;
                    float3 _6618 = fract((_6404 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6627 = _6618 + float3(dot(_6618, _6618.yxz + float3(19.1900005340576171875)));
                    float _6629 = _6627.x;
                    float _6631 = _6627.y;
                    float _6634 = _6627.z;
                    float _6447 = _6415.z;
                    float3 _6661 = fract((_6404 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6670 = _6661 + float3(dot(_6661, _6661.yxz + float3(19.1900005340576171875)));
                    float _6672 = _6670.x;
                    float _6674 = _6670.y;
                    float _6677 = _6670.z;
                    float3 _6704 = fract((_6404 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6713 = _6704 + float3(dot(_6704, _6704.yxz + float3(19.1900005340576171875)));
                    float _6715 = _6713.x;
                    float _6717 = _6713.y;
                    float _6720 = _6713.z;
                    float3 _6747 = fract((_6404 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6756 = _6747 + float3(dot(_6747, _6747.yxz + float3(19.1900005340576171875)));
                    float _6758 = _6756.x;
                    float _6760 = _6756.y;
                    float _6763 = _6756.z;
                    float3 _6790 = fract((_6404 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6799 = _6790 + float3(dot(_6790, _6790.yxz + float3(19.1900005340576171875)));
                    float _6801 = _6799.x;
                    float _6803 = _6799.y;
                    float _6806 = _6799.z;
                    float _6484 = mix(mix(mix(dot(_6407, float3(-1.0) + (fract(float3((_6500 + _6502) * _6505, (_6500 + _6505) * _6502, (_6502 + _6505) * _6500)) * 2.0)), dot(_6407 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6543 + _6545) * _6548, (_6543 + _6548) * _6545, (_6545 + _6548) * _6543)) * 2.0)), _6429), mix(dot(_6407 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6586 + _6588) * _6591, (_6586 + _6591) * _6588, (_6588 + _6591) * _6586)) * 2.0)), dot(_6407 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6629 + _6631) * _6634, (_6629 + _6634) * _6631, (_6631 + _6634) * _6629)) * 2.0)), _6429), _6447), mix(mix(dot(_6407 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6672 + _6674) * _6677, (_6672 + _6677) * _6674, (_6674 + _6677) * _6672)) * 2.0)), dot(_6407 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6715 + _6717) * _6720, (_6715 + _6720) * _6717, (_6717 + _6720) * _6715)) * 2.0)), _6429), mix(dot(_6407 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6758 + _6760) * _6763, (_6758 + _6763) * _6760, (_6760 + _6763) * _6758)) * 2.0)), dot(_6407 - float3(1.0), float3(-1.0) + (fract(float3((_6801 + _6803) * _6806, (_6801 + _6806) * _6803, (_6803 + _6806) * _6801)) * 2.0)), _6429), _6447), _6415.y);
                    _17216 = _17165 + fast::max(float3(0.0), ((_4713 + _17165) * _6333) * fast::clamp(powr(1.019999980926513671875 - abs(_6484), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6851 = (_1041._m7 & 112) != int(0u);
                bool _6855 = (_1041._m7 & 8) != int(0u);
                bool _6858 = _1041._m14 != 0;
                float3 _17218;
                float3 _17219;
                _17219 = _17216;
                _17218 = _17162;
                float3 _18038;
                float3 _18039;
                float _18184;
                float _17415;
                for (int _17217 = 0; _17217 < _338._m27; _17415 = _18184, _17219 = _18039, _17218 = _18038, _17217++)
                {
                    float3 _6878 = fast::normalize(_338._m2 * float4(_338._m29[_17217]._m0.xyz, 0.0)).xyz;
                    float _6882 = dot(_6878, _17149);
                    float _17383;
                    if ((_6851 || _6855) || _6858)
                    {
                        _17383 = abs(_6882);
                    }
                    else
                    {
                        _17383 = fast::max(0.0, _6882);
                    }
                    if (_17383 <= 0.0)
                    {
                        _18184 = _17415;
                        _18039 = _17219;
                        _18038 = _17218;
                        continue;
                    }
                    float _17428;
                    if (_338._m29[_17217]._m5 > 0.0)
                    {
                        float _6997 = mix(1.0, _1809.sample(_1809Smplr, (((_3616._m0.xy + (_338._m41.xy * (_338._m41.z - _3616._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17217]._m5 * fast::clamp(1.0 - ((_3616._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        if (_6997 <= 0.0)
                        {
                            _18184 = _17415;
                            _18039 = _17219;
                            _18038 = _17218;
                            continue;
                        }
                        _17428 = _6997;
                    }
                    else
                    {
                        _17428 = 1.0;
                    }
                    float _17410;
                    do
                    {
                        if (_338._m29[_17217]._m3 == 0)
                        {
                            _17410 = 1.0;
                            break;
                        }
                        float2 _7049 = float2(1.0) / float2(int3(_1924.get_width(), _1924.get_height(), _1924.get_array_size()).xy);
                        bool _17402;
                        float _17411;
                        int _17386 = 0;
                        for (;;)
                        {
                            if (_17386 < _338._m29[_17217]._m3)
                            {
                                int _7132 = _17386 / 4;
                                int _7134 = spvSMod(_17386, 4);
                                float4 _7150 = _338._m29[_17217]._m7[_17386] * float4(_3616._m0 + (_4659 * _338._m29[_17217]._m2[_7132][_7134]), 1.0);
                                float _7153 = _7150.x * 0.5;
                                float _7154 = _7153 + 0.5;
                                float _7157 = _7150.y * 0.5;
                                float _7158 = 0.5 - _7157;
                                float _7160 = _7150.z;
                                float3 _7161 = float3(_7154, _7158, _7160);
                                float _7177 = _7049.x * 2.0;
                                float _7178 = fast::min(fast::min(_7154, _7158), fast::min(0.5 - _7153, _7157 + 0.5)) - _7177;
                                if ((isunordered(_7178, 0.0) || _7178 < 0.0))
                                {
                                    _17386++;
                                    continue;
                                }
                                float _7226 = float(_338._m29[_17217]._m4 + _17386);
                                int _17387;
                                float _17388;
                                _17388 = 0.0;
                                _17387 = -1;
                                float _17409;
                                for (; _17387 <= 1; _17388 = _17409, _17387++)
                                {
                                    _17409 = _17388;
                                    for (int _17407 = -1; _17407 <= 1; )
                                    {
                                        float4 _7253 = float4(_7161.xy + (float2(float(_17387), float(_17407)) * _7049), _7226, _7160);
                                        _17409 += _1924.sample_compare(_1924Smplr, _7253.xy, uint(rint(_7253.z)), _7160);
                                        _17407++;
                                        continue;
                                    }
                                }
                                float _7267 = _17388 * 0.111111111938953399658203125;
                                int _7198 = _17386 + 1;
                                bool _7204 = _338._m29[_17217]._m6 > 0.0;
                                float _17389;
                                if ((_7198 == _338._m29[_17217]._m3) && _7204)
                                {
                                    _17389 = mix(1.0, _7267, fast::clamp(_7178 / _338._m29[_17217]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17389 = _7267;
                                }
                                float _7074 = _7178 * 10.0;
                                bool _7076 = _7074 < 1.0;
                                bool _7083;
                                if (_7076)
                                {
                                    _7083 = _7198 < _338._m29[_17217]._m3;
                                }
                                else
                                {
                                    _7083 = _7076;
                                }
                                float _17399;
                                if (_7083)
                                {
                                    float4 _7292 = _338._m29[_17217]._m7[_7198] * float4(_3616._m0 + (_4659 * _338._m29[_17217]._m2[_7198 / 4][spvSMod(_7198, 4)]), 1.0);
                                    float _7295 = _7292.x * 0.5;
                                    float _7296 = _7295 + 0.5;
                                    float _7299 = _7292.y * 0.5;
                                    float _7300 = 0.5 - _7299;
                                    float _7302 = _7292.z;
                                    float3 _7303 = float3(_7296, _7300, _7302);
                                    float _7320 = fast::min(fast::min(_7296, _7300), fast::min(0.5 - _7295, _7299 + 0.5)) - _7177;
                                    float _17400;
                                    if (_7320 >= 0.0)
                                    {
                                        float _7368 = float(_338._m29[_17217]._m4 + _7198);
                                        int _17394;
                                        float _17395;
                                        _17395 = 0.0;
                                        _17394 = -1;
                                        float _17406;
                                        for (; _17394 <= 1; _17395 = _17406, _17394++)
                                        {
                                            _17406 = _17395;
                                            for (int _17404 = -1; _17404 <= 1; )
                                            {
                                                float4 _7395 = float4(_7303.xy + (float2(float(_17394), float(_17404)) * _7049), _7368, _7302);
                                                _17406 += _1924.sample_compare(_1924Smplr, _7395.xy, uint(rint(_7395.z)), _7302);
                                                _17404++;
                                                continue;
                                            }
                                        }
                                        float _7409 = _17395 * 0.111111111938953399658203125;
                                        float _17396;
                                        if (((_17386 + 2) == _338._m29[_17217]._m3) && _7204)
                                        {
                                            _17396 = mix(1.0, _7409, fast::clamp(_7320 / _338._m29[_17217]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17396 = _7409;
                                        }
                                        _17400 = mix(_17396, _17389, _7074);
                                    }
                                    else
                                    {
                                        float _17401;
                                        if (_7204)
                                        {
                                            _17401 = mix(1.0, _17389, _7074);
                                        }
                                        else
                                        {
                                            _17401 = _17389;
                                        }
                                        _17400 = _17401;
                                    }
                                    _17399 = _17400;
                                }
                                else
                                {
                                    _17399 = _17389;
                                }
                                _17411 = _17399;
                                _17402 = true;
                                break;
                            }
                            else
                            {
                                _17411 = _17415;
                                _17402 = false;
                                break;
                            }
                        }
                        if (_17402)
                        {
                            _17410 = _17411;
                            break;
                        }
                        _17410 = 1.0;
                        break;
                    } while(false);
                    float _6924 = _17428 * _17410;
                    if (_6924 <= 0.0)
                    {
                        _18184 = _17410;
                        _18039 = _17219;
                        _18038 = _17218;
                        continue;
                    }
                    float3 _7429 = (_338._m29[_17217]._m1.xyz * _338._m29[_17217]._m1.w) * _338._m13;
                    float3 _7442 = powr(fast::max(mix(float3(dot(_7429, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7429, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18184 = _17410;
                    _18039 = _17219 + ((_7442 * _17383) * _6924);
                    _18038 = _17218 + (((_7442 * _6924) * _15667.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6878 + _3621), _17149)), _17148.w));
                }
                _17245 = _17149;
                _17241 = _15667;
                _17226 = _17218;
                _17221 = _17219;
                _17220 = _4713;
            }
            else
            {
                _17245 = _16272;
                _17241 = _16297;
                _17226 = float3(0.0);
                _17221 = float3(0.0);
                _17220 = float3(0.0);
            }
            float3 _17235;
            float3 _17236;
            float3 _17237;
            if (_4242 > 0.0)
            {
                float3 _4280 = float3(_4242);
                bool _7494;
                if (_3636)
                {
                    _7494 = (_1041._m7 & 120) == 0;
                }
                else
                {
                    _7494 = _3636;
                }
                float3 _7497 = fast::normalize(_3616._m1);
                float3 _17223;
                _17223 = float3(0.0);
                float3 _18040;
                for (int _17222 = 0; _17222 < _338._m27; _17223 = _18040, _17222++)
                {
                    float _7510 = dot(_338._m29[_17222]._m0.xyz, _7497);
                    float _17361;
                    if (_7494)
                    {
                        _17361 = fast::max(0.0, _7510);
                    }
                    else
                    {
                        _17361 = abs(_7510);
                    }
                    if (_17361 <= 0.0)
                    {
                        _18040 = _17223;
                        continue;
                    }
                    float _17363;
                    if (_338._m29[_17222]._m5 > 0.0)
                    {
                        _17363 = mix(1.0, _1809.sample(_1809Smplr, (((_3616._m0.xy + (_338._m41.xy * (_338._m41.z - _3616._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17222]._m5 * fast::clamp(1.0 - ((_3616._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17363 = 1.0;
                    }
                    float _17376;
                    if (_17363 > 0.0)
                    {
                        float _17366;
                        do
                        {
                            int _7626 = _338._m29[_17222]._m3 - 1;
                            if (_7626 < 0)
                            {
                                _17366 = 1.0;
                                break;
                            }
                            float4 _7707 = _338._m29[_17222]._m7[_7626] * float4(_3616._m0 + (_7497 * _338._m29[_17222]._m2[_7626 / 4][spvSMod(_7626, 4)]), 1.0);
                            float _7710 = _7707.x * 0.5;
                            float _7711 = _7710 + 0.5;
                            float _7714 = _7707.y * 0.5;
                            float _7715 = 0.5 - _7714;
                            float _7717 = _7707.z;
                            float _7735 = fast::min(fast::min(_7711, _7715), fast::min(0.5 - _7710, _7714 + 0.5)) - ((float2(1.0) / float2(int3(_1924.get_width(), _1924.get_height(), _1924.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7735, 0.0) || _7735 < 0.0))
                            {
                                _17366 = 1.0;
                                break;
                            }
                            float4 _7662 = float4(_7711, _7715, float(_338._m29[_17222]._m4 + _7626), _7717);
                            float _7664 = _1924.sample_compare(_1924Smplr, _7662.xy, uint(rint(_7662.z)), _7717);
                            float _17365;
                            if (_338._m29[_17222]._m6 > 0.0)
                            {
                                _17365 = mix(1.0, _7664, fast::clamp(_7735 / _338._m29[_17222]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17365 = _7664;
                            }
                            _17366 = _17365;
                            break;
                        } while(false);
                        _17376 = _17363 * _17366;
                    }
                    else
                    {
                        _17376 = _17363;
                    }
                    float3 _7757 = (_338._m29[_17222]._m1.xyz * _338._m29[_17222]._m1.w) * _338._m13;
                    _18040 = _17223 + ((powr(fast::max(mix(float3(dot(_7757, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7757, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17361) * _17376);
                }
                _17237 = mix(_17220, _3616._m9, _4280);
                _17236 = mix(_17221, _3616._m10 + _17223, _4280);
                _17235 = _17226 * (1.0 - _4242);
            }
            else
            {
                _17237 = _17220;
                _17236 = _17221;
                _17235 = _17226;
            }
            bool _7796;
            float _17288;
            do
            {
                _7796 = _338._m42.x <= 0.0;
                if (_7796)
                {
                    _17288 = 1.0;
                    break;
                }
                float _17284;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _17284 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _17284 = gl_FragCoord.z;
                }
                float _7826 = (_338._m9.x * _338._m9.y) / ((_17284 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                int2 _7829 = int2(_1537.get_width(), _1537.get_height());
                float2 _7841 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_7829)) - float2(0.5);
                int2 _7844 = int2(floor(_7841));
                float2 _7848 = _7841 - float2(_7844);
                float _7851 = (0.02999999932944774627685546875 * _7826) + 0.0500000007450580596923828125;
                float _17286;
                float _17287;
                _17287 = 0.0;
                _17286 = 0.0;
                for (int _17285 = 0; _17285 < 4; )
                {
                    int2 _7861 = int2(_17285 & 1, _17285 >> 1);
                    float4 _7871 = _1537.read(uint2(clamp(_7844 + _7861, int2(0), _7829 - int2(1))), 0);
                    float2 _7878 = mix(float2(1.0) - _7848, _7848, float2(_7861));
                    float _7884 = (_7871.y - _7826) / _7851;
                    float _7894 = 1.0 + (_7884 * _7884);
                    float _7900 = ((_7878.x * _7878.y) + 0.001000000047497451305389404296875) / (_7894 * _7894);
                    _17287 += _7900;
                    _17286 += (_7871.x * _7900);
                    _17285++;
                    continue;
                }
                _17288 = _17286 / _17287;
                break;
            } while(false);
            float4 _3756 = out.m_3610;
            float3 _7939 = powr(fast::max((powr(fast::max(_3756.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_17237 * (1.0 - (in.m_3451 * _338._m16))) * _17288) + _17236)) + _17235, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3610.x = _7939.x;
            out.m_3610.y = _7939.y;
            out.m_3610.z = _7939.z;
            if (_1041._m31 > 0.0)
            {
                float3 _17341;
                do
                {
                    float _7967 = 1.0 - _4242;
                    if (_7967 <= 0.0)
                    {
                        _17341 = out.m_3610.xyz;
                        break;
                    }
                    float3x3 _7982 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz));
                    float3 _7989 = _7982 * reflect(-_3621, _17245);
                    float _8059 = _7989.z;
                    float _8085 = fast::max(dot(_7989, _338._m31.xyz), 0.0);
                    float _8089 = 1.0 - abs(_8059);
                    float _17338;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _17338 = 0.0;
                            break;
                        }
                        float3 _8144 = fast::normalize(_7989);
                        float _8146 = _8144.z;
                        float _17337;
                        if (_8146 > 0.0)
                        {
                            float3 _8210 = -(_7982 * _338._m2[3].xyz);
                            float _8150 = _8210.z;
                            _17337 = fast::clamp((fast::max(_338._m35 - _8150, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8150, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_8146 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17337 = 1.0;
                        }
                        _17338 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _8146))) * mix(_17337, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _17340;
                    _17340 = float3(0.0);
                    for (int _17339 = 0; _17339 < _338._m27; )
                    {
                        float3 _8274 = (_338._m29[_17339]._m1.xyz * _338._m29[_17339]._m1.w) * _338._m13;
                        _17340 += (powr(fast::max(mix(float3(dot(_8274, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8274, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17339]._m0.z, 0.0));
                        _17339++;
                        continue;
                    }
                    float _8013 = 1.0 - fast::clamp(dot(_17245, _3621), 0.0, 1.0);
                    float _8016 = _8013 * _8013;
                    float3 _8020 = fast::min(_17241.xyz, float3(1.0));
                    float3 _8296 = fast::max(powr(fast::max(out.m_3610.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((_8020 + ((float3(1.0) - _8020) * ((_8016 * _8016) * _8013))) * mix(_17340 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_911.sample(_911Smplr, float3(-_7989.x, _7989.y, _8059), level(fast::clamp(7.0 - log2(_17241.w + 1.0), 0.0, 6.0))).xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8085 * _8085) * _8085) * _8085) * _8089) * _8089) + (0.5 * powr(_8085, 64.0)))), _338._m6.xyz, float3(fast::max(_17338, _338._m6.w * _338._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8059)))) * _1041._m31) * _7967), float3(0.0));
                    _17341 = powr(_8296, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3610.x = _17341.x;
                out.m_3610.y = _17341.y;
                out.m_3610.z = _17341.z;
            }
            float4 _3786 = out.m_3610;
            float _8305 = _338._m6.w * _338._m34;
            float3 _8379 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
            float3 _8380 = -_8379;
            float _8332 = _8380.z;
            float _8336 = fast::min(_8332, _3616._m0.z);
            float _8340 = fast::max(_8332, _3616._m0.z);
            float _8343 = _8340 - _8336;
            float _17347;
            if (_8343 > 1.0)
            {
                _17347 = ((fast::min(_8340, _338._m35) - fast::min(_8336, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_8336, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_8340, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _8343;
            }
            else
            {
                _17347 = exp((-fast::max((0.5 * (_8336 + _8340)) - _338._m35, 0.0)) / _338._m37);
            }
            float3 _3799 = mix(_3786.xyz, _338._m6.xyz, float3(_8305 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3626 * mix(_17347, 1.0, _338._m36))));
            out.m_3610.x = _3799.x;
            out.m_3610.y = _3799.y;
            out.m_3610.z = _3799.z;
            if (_338._m42.z > 0.0)
            {
                float _17352;
                do
                {
                    if (_7796)
                    {
                        _17352 = 1.0;
                        break;
                    }
                    float _17348;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _17348 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _17348 = gl_FragCoord.z;
                    }
                    float _8504 = (_338._m9.x * _338._m9.y) / ((_17348 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _8507 = int2(_1537.get_width(), _1537.get_height());
                    float2 _8519 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_8507)) - float2(0.5);
                    int2 _8522 = int2(floor(_8519));
                    float2 _8526 = _8519 - float2(_8522);
                    float _8529 = (0.02999999932944774627685546875 * _8504) + 0.0500000007450580596923828125;
                    float _17350;
                    float _17351;
                    _17351 = 0.0;
                    _17350 = 0.0;
                    for (int _17349 = 0; _17349 < 4; )
                    {
                        int2 _8539 = int2(_17349 & 1, _17349 >> 1);
                        float4 _8549 = _1537.read(uint2(clamp(_8522 + _8539, int2(0), _8507 - int2(1))), 0);
                        float2 _8556 = mix(float2(1.0) - _8526, _8526, float2(_8539));
                        float _8562 = (_8549.y - _8504) / _8529;
                        float _8572 = 1.0 + (_8562 * _8562);
                        float _8578 = ((_8556.x * _8556.y) + 0.001000000047497451305389404296875) / (_8572 * _8572);
                        _17351 += _8578;
                        _17350 += (_8549.x * _8578);
                        _17349++;
                        continue;
                    }
                    _17352 = _17350 / _17351;
                    break;
                } while(false);
                out.m_3610.x = _17352;
                out.m_3610.y = _17352;
                out.m_3610.z = _17352;
            }
            float _17357;
            do
            {
                if (_338._m6.w <= 0.0)
                {
                    _17357 = 0.0;
                    break;
                }
                float _17353;
                do
                {
                    if (_338._m28.y <= 0.0)
                    {
                        _17353 = 0.0;
                        break;
                    }
                    _17353 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_8380, _3616._m0));
                    break;
                } while(false);
                float _17356;
                do
                {
                    if (_338._m7.w <= 0.0)
                    {
                        _17356 = 0.0;
                        break;
                    }
                    float _17355;
                    _17355 = 0.0;
                    for (int _17354 = 0; _17354 < 16; )
                    {
                        float2 _8695 = mix(_8380.xy, _3616._m0.xy, float2((float(_17354) + 0.5) * 0.0625));
                        float2 _8706 = fast::min(_8695 - _338._m8.xy, _338._m8.zw - _8695);
                        _17355 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_8706.x, _8706.y)));
                        _17354++;
                        continue;
                    }
                    _17356 = 1.0 - exp(-(((_17355 * 0.375) * distance(_8380.xy, _3616._m0.xy)) / _338._m7.w));
                    break;
                } while(false);
                _17357 = _338._m6.w * fast::max(_17353, _17356);
                break;
            } while(false);
            if (_17357 > 0.0)
            {
                float4 _3828 = out.m_3610;
                float3 _8746 = fast::normalize(_3616._m0 + _8379);
                float4 _8780 = _911.sample(_911Smplr, float3(-_8746.x, _8746.yz));
                float _8803 = fast::max(dot(_8746, _338._m31.xyz), 0.0);
                float _8807 = 1.0 - abs(_8746.z);
                float _17359;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _17359 = 0.0;
                        break;
                    }
                    float3 _8862 = fast::normalize(_8746);
                    float _8864 = _8862.z;
                    float _17358;
                    if (_8864 > 0.0)
                    {
                        _17358 = fast::clamp((fast::max(_338._m35 - _8332, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8332, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_8864 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17358 = 1.0;
                    }
                    _17359 = (_8305 * (1.0 - smoothstep(0.0, _338._m7.z, _8864))) * mix(_17358, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _3836 = mix(_3828.xyz, mix((_8780.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8803 * _8803) * _8803) * _8803) * _8807) * _8807) + (0.5 * powr(_8803, 64.0)))), _338._m6.xyz, float3(fast::max(_17359, _338._m6.w * _338._m30.w))), float3(_17357));
                out.m_3610.x = _3836.x;
                out.m_3610.y = _3836.y;
                out.m_3610.z = _3836.z;
            }
        }
        else
        {
            float4 _16245;
            if ((_1041._m14 & 33554432) == 33554432)
            {
                float3 _8994 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _8995 = -_8994;
                float3 _8950 = fast::normalize(_3616._m0 + _8994);
                float3 _8955 = faceforward(fast::normalize(_3616._m1), _8950, _3616._m1);
                float _8960 = fast::clamp(1.0 + dot(_8955, _8950), 0.0, 1.0);
                float3 _8963 = reflect(_8950, _8955);
                float4 _9011 = _911.sample(_911Smplr, float3(-_8963.x, _8963.yz));
                float _9034 = fast::max(dot(_8963, _338._m31.xyz), 0.0);
                float _9038 = 1.0 - abs(_8963.z);
                float _16244;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _16244 = 0.0;
                        break;
                    }
                    float3 _9093 = fast::normalize(_8963);
                    float _9095 = _9093.z;
                    float _16243;
                    if (_9095 > 0.0)
                    {
                        float _9099 = _8995.z;
                        _16243 = fast::clamp((fast::max(_338._m35 - _9099, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_9099, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_9095 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16243 = 1.0;
                    }
                    _16244 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _9095))) * mix(_16243, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _9022 = mix((_9011.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_9034 * _9034) * _9034) * _9034) * _9038) * _9038) + (0.5 * powr(_9034, 64.0)))), _338._m6.xyz, float3(fast::max(_16244, _338._m6.w * _338._m30.w)));
                _16245 = float4(_9022, mix(0.07999999821186065673828125, 1.0, (((_8960 * _8960) * _8960) * _8960) * _8960)) * _3616._m8;
            }
            else
            {
                float4 _16242;
                do
                {
                    if ((_1041._m14 & 2048) == 2048)
                    {
                        _16242 = mix(_1178.sample(_1178Smplr, _3616._m6), _1182.sample(_1182Smplr, _3616._m6), float4(_1041._m21));
                        break;
                    }
                    _16242 = _1178.sample(_1178Smplr, _3616._m6);
                    break;
                } while(false);
                _16245 = _16242 * _3616._m8;
            }
            float4 _16248;
            if (_338._m26 == 2)
            {
                float3 _16246;
                do
                {
                    int3 _9257 = clamp(int3(floor(((_3616._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _9284 = (((((_9257.z * int(_338._m5._m3.y)) + _9257.y) * int(_338._m5._m3.x)) + _9257.x) * 2) + 1;
                    if (_1386._m0[_9284] < 3)
                    {
                        _16246 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1386._m0[_9284] < 6)
                        {
                            _16246 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1386._m0[_9284] < 9)
                            {
                                _16246 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16246 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9206 = _16246 * (0.5 + dot(_16245.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15938 = _16245;
                _15938.x = _9206.x;
                _15938.y = _9206.y;
                _15938.z = _9206.z;
                _16248 = _15938;
            }
            else
            {
                _16248 = _16245;
            }
            out.m_3610 = _16248;
            if ((_1041._m14 & 65536) == 65536)
            {
                float _9326 = fast::clamp((_3626 - _338._m17) * 0.0078125, 0.0, 1.0);
                float3 _16448;
                float3 _16449;
                float3 _16454;
                if (_9326 < 1.0)
                {
                    float4 _16376;
                    float3 _16377;
                    if ((_1041._m14 & 131072) == 131072)
                    {
                        _16377 = fast::normalize(_3616._m3);
                        _16376 = float4(_16248.xyz, powr(1.0 + _1041._m11, 4.0));
                    }
                    else
                    {
                        float3 _9458 = float3(_3616._m6, 1.0);
                        float3 _9469 = float3(_1041._m9, _1041._m9, 1.0);
                        float3 _9494 = float3(_3616._m6, 2.0);
                        float4 _9495 = _1016.sample(_1016Smplr, _9494.xy, uint(rint(_9494.z)));
                        float3 _9500 = _9495.xyz * _1041._m10;
                        float4 _15944;
                        _15944.x = _9500.x;
                        _15944.y = _9500.y;
                        _15944.z = _9500.z;
                        float2 _9527;
                        _9527.x = _1016.calculate_clamped_lod(_1016Smplr, _3616._m6);
                        _9527.y = _1016.calculate_unclamped_lod(_1016Smplr, _3616._m6);
                        float _9549 = powr(1.0 + (_1041._m11 * _9495.w), 4.0);
                        _16377 = fast::normalize(float3x3(_3616._m4, _3616._m5, _3616._m3) * (((_1016.sample(_1016Smplr, _9458.xy, uint(rint(_9458.z))).xyz * 2.0) - float3(1.0)) * _9469));
                        _16376 = float4(_15944.xyz * powr((_9549 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9549 * fast::min(1.0 / (1.0 + (_9549 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9458.xy, uint(rint(_9458.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9469), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9549 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9458.xy, uint(rint(_9458.z)), level(fast::max(1.0, _9527.x))).xyz * 2.0) - float3(1.0)) * _9469), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9620 = powr(fast::max(_16376.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15959;
                    _15959.x = _9620.x;
                    _15959.y = _9620.y;
                    _15959.z = _9620.z;
                    float _9628 = fract(sin(dot(_3616._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9338 = sin(_9628);
                    float _9340 = cos(_9628);
                    float3 _9743 = fast::normalize(_3616._m1);
                    float _9764 = 0.5 * _9743.z;
                    float4 _9802 = _1475.sample(_1475Smplr, _3616._m7);
                    float4 _9809 = _1475.sample(_1475Smplr, _3616._m7);
                    float _9774 = fast::max(0.25, _9802.y) * (1.0 - (_9809.x * _338._m16));
                    float3 _16379;
                    _16379 = float3(0.0);
                    for (int _16378 = 0; _16378 < _338._m27; )
                    {
                        float3 _9862 = (_338._m29[_16378]._m1.xyz * _338._m29[_16378]._m1.w) * _338._m13;
                        _16379 += (powr(fast::max(mix(float3(dot(_9862, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9862, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_16378]._m0.z, 0.0));
                        _16378++;
                        continue;
                    }
                    float3 _9797 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _9743, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _9774, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9764)) + (((_16379 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9774), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9764));
                    float3 _16391;
                    float3 _16394;
                    if (_338._m23 == 0)
                    {
                        int3 _9903 = clamp(int3(floor(((_3616._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                        int _9924 = ((((_9903.z * int(_338._m5._m3.y)) + _9903.y) * int(_338._m5._m3.x)) + _9903.x) * 2;
                        int _9930 = _9924 + 1;
                        float3 _16392;
                        float3 _16395;
                        _16395 = float3(0.0);
                        _16392 = float3(0.0);
                        float3 _17066;
                        float3 _17067;
                        for (int _16380 = 0; _16380 < _1386._m0[_9930]; _16395 = _17067, _16392 = _17066, _16380++)
                        {
                            int _9673 = _1386._m0[_9924] + _16380;
                            do
                            {
                                float3 _9967 = _3004._m1[_1403._m0[_9673]]._m0.xyz - _3616._m0;
                                float _9976 = fast::clamp(1.0 - (length(_9967) / _3004._m1[_1403._m0[_9673]]._m0.w), 0.0, 1.0);
                                if (_9976 <= 0.0)
                                {
                                    _17067 = _16395;
                                    _17066 = _16392;
                                    break;
                                }
                                float3 _9990 = fast::normalize(_338._m2 * float4(_9967, 0.0)).xyz;
                                float _10005 = dot(_9990, _16377);
                                float _16914;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _16914 = abs(_10005);
                                }
                                else
                                {
                                    _16914 = fast::max(0.0, _10005);
                                }
                                if ((_9976 * _16914) <= 0.0)
                                {
                                    _17067 = _16395;
                                    _17066 = _16392;
                                    break;
                                }
                                float3 _10077 = (_3004._m1[_1403._m0[_9673]]._m1.xyz * _3004._m1[_1403._m0[_9673]]._m1.w) * _338._m13;
                                float3 _10090 = powr(fast::max(mix(float3(dot(_10077, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10077, float3(_338._m14)) * _9976, float3(0.0)), float3(2.2000000476837158203125));
                                float _16972;
                                do
                                {
                                    if (_3004._m1[_1403._m0[_9673]]._m2.x < 0.0)
                                    {
                                        _16972 = 1.0;
                                        break;
                                    }
                                    float2 _10153 = float2(int2(_2354.get_width(), _2354.get_height()));
                                    float2 _10160 = _3004._m1[_1403._m0[_9673]]._m2 / _10153;
                                    float3 _10170 = _3616._m0 - _3004._m1[_1403._m0[_9673]]._m0.xyz;
                                    float _10182 = ((_3004._m1[_1403._m0[_9673]]._m0.w * 3.0) * (length(_10170) / _3004._m1[_1403._m0[_9673]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10204 = (_3616._m0 + ((_3616._m1 * _10182) * (1.0 - fast::max(dot(_3616._m1, fast::normalize(-_10170)), 0.0)))) - _3004._m1[_1403._m0[_9673]]._m0.xyz;
                                    float _10210 = length(_10204) / _3004._m1[_1403._m0[_9673]]._m0.w;
                                    float3 _10341 = abs(_10204);
                                    float _10343 = _10341.x;
                                    float _10345 = _10341.y;
                                    bool _10346 = _10343 >= _10345;
                                    bool _10354;
                                    if (_10346)
                                    {
                                        _10354 = _10343 >= _10341.z;
                                    }
                                    else
                                    {
                                        _10354 = _10346;
                                    }
                                    int _16917;
                                    if (_10354)
                                    {
                                        _16917 = (_10204.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10380 = _10345 >= _10343;
                                        bool _10388;
                                        if (_10380)
                                        {
                                            _10388 = _10345 >= _10341.z;
                                        }
                                        else
                                        {
                                            _10388 = _10380;
                                        }
                                        int _16919;
                                        if (_10388)
                                        {
                                            _16919 = (_10204.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16919 = (_10204.z > 0.0) ? 4 : 5;
                                        }
                                        _16917 = _16919;
                                    }
                                    float3 _16922;
                                    float3 _16927;
                                    if (_16917 == 0)
                                    {
                                        _16927 = float3(0.0, -1.0, 0.0);
                                        _16922 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16923;
                                        float3 _16928;
                                        if (_16917 == 1)
                                        {
                                            _16928 = float3(0.0, -1.0, 0.0);
                                            _16923 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16924;
                                            float3 _16929;
                                            if (_16917 == 2)
                                            {
                                                _16929 = float3(0.0, 0.0, 1.0);
                                                _16924 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10452 = _16917 == 3;
                                                float3 _16925;
                                                if (_10452)
                                                {
                                                    _16925 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16925 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16917 == 4));
                                                }
                                                _16929 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10452));
                                                _16924 = _16925;
                                            }
                                            _16928 = _16929;
                                            _16923 = _16924;
                                        }
                                        _16927 = _16928;
                                        _16922 = _16923;
                                    }
                                    float2 _10222 = float2(0.5) / _10153;
                                    float2 _10225 = _10160 + _10222;
                                    float2 _10231 = (_10160 + float2(0.03125)) - _10222;
                                    float _10238 = _9976 * fast::clamp(1.0 - (_3626 * 0.00048828125), 0.0, 1.0);
                                    int _16932;
                                    if (_10238 > 0.300000011920928955078125)
                                    {
                                        _16932 = 1;
                                    }
                                    else
                                    {
                                        _16932 = (_10238 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10251 = max(1, (_338._m18 / _16932));
                                    float _16934;
                                    _16934 = 0.0;
                                    float _10325;
                                    for (int _16933 = 0; _16933 < _10251; _16934 = _10325, _16933++)
                                    {
                                        float3 _10297 = _10204 + (((_16922 * ((_9340 * _2621[_16933].x) - (_9338 * _2621[_16933].y))) - (_16927 * ((_9338 * _2621[_16933].x) + (_9340 * _2621[_16933].y)))) * _10182);
                                        float3 _10469 = abs(_10297);
                                        float _10471 = _10469.x;
                                        float _10473 = _10469.y;
                                        bool _10474 = _10471 >= _10473;
                                        bool _10482;
                                        if (_10474)
                                        {
                                            _10482 = _10471 >= _10469.z;
                                        }
                                        else
                                        {
                                            _10482 = _10474;
                                        }
                                        float _16935;
                                        float _16940;
                                        float _16945;
                                        int _16950;
                                        if (_10482)
                                        {
                                            bool _10488 = _10297.x > 0.0;
                                            float _16936;
                                            if (_10488)
                                            {
                                                _16936 = -_10297.z;
                                            }
                                            else
                                            {
                                                _16936 = _10297.z;
                                            }
                                            _16950 = _10488 ? 0 : 1;
                                            _16945 = _10471;
                                            _16940 = -_10297.y;
                                            _16935 = _16936;
                                        }
                                        else
                                        {
                                            bool _10508 = _10473 >= _10471;
                                            bool _10516;
                                            if (_10508)
                                            {
                                                _10516 = _10473 >= _10469.z;
                                            }
                                            else
                                            {
                                                _10516 = _10508;
                                            }
                                            float _16937;
                                            float _16942;
                                            float _16947;
                                            int _16952;
                                            if (_10516)
                                            {
                                                bool _10522 = _10297.y > 0.0;
                                                float _16943;
                                                if (_10522)
                                                {
                                                    _16943 = _10297.z;
                                                }
                                                else
                                                {
                                                    _16943 = -_10297.z;
                                                }
                                                _16952 = _10522 ? 2 : 3;
                                                _16947 = _10473;
                                                _16942 = _16943;
                                                _16937 = _10297.x;
                                            }
                                            else
                                            {
                                                bool _10540 = _10297.z > 0.0;
                                                float _16939;
                                                if (_10540)
                                                {
                                                    _16939 = _10297.x;
                                                }
                                                else
                                                {
                                                    _16939 = -_10297.x;
                                                }
                                                _16952 = _10540 ? 4 : 5;
                                                _16947 = _10469.z;
                                                _16942 = -_10297.y;
                                                _16937 = _16939;
                                            }
                                            _16950 = _16952;
                                            _16945 = _16947;
                                            _16940 = _16942;
                                            _16935 = _16937;
                                        }
                                        float2 _10565 = (float2(_16935, _16940) / float2(2.0 * _16945)) + float2(0.5);
                                        _10565.y = 1.0 - _10565.y;
                                        float3 _10321 = float3(fast::clamp(_10160 + (_10565 * float2(0.03125)), _10225, _10231), _10210);
                                        float _16955;
                                        do
                                        {
                                            if (_16950 == 0)
                                            {
                                                _16955 = _2354.sample_compare(_2354Smplr, _10321.xy, _10210);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16950 == 1)
                                                {
                                                    _16955 = _2365.sample_compare(_2365Smplr, _10321.xy, _10210);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16950 == 2)
                                                    {
                                                        _16955 = _2376.sample_compare(_2376Smplr, _10321.xy, _10210);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16950 == 3)
                                                        {
                                                            _16955 = _2387.sample_compare(_2387Smplr, _10321.xy, _10210);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16950 == 4)
                                                            {
                                                                _16955 = _2398.sample_compare(_2398Smplr, _10321.xy, _10210);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16955 = _2405.sample_compare(_2405Smplr, _10321.xy, _10210);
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
                                        _10325 = _16934 + _16955;
                                    }
                                    _16972 = _16934 / float(_10251);
                                    break;
                                } while(false);
                                if (_16972 <= 0.0)
                                {
                                    _17067 = _16395;
                                    _17066 = _16392;
                                    break;
                                }
                                _17067 = _16395 + ((_10090 * _16914) * _16972);
                                _17066 = _16392 + (((_10090 * _16972) * _15959.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9990 + _3621), _16377)), _16376.w));
                                break;
                            } while(false);
                        }
                        _16394 = _16395;
                        _16391 = _16392;
                    }
                    else
                    {
                        _16394 = float3(0.0);
                        _16391 = float3(0.0);
                    }
                    float3 _16390;
                    float3 _16393;
                    _16393 = _16394;
                    _16390 = _16391;
                    spvUnsafeArray<uint4, 4> _9641;
                    float3 _17860;
                    float3 _17861;
                    for (int _16381 = 0; _16381 < _3034._m0; _16393 = _17861, _16390 = _17860, _16381++)
                    {
                        _9641[0] = _3041._m0[0u];
                        _9641[1] = _3041._m0[1u];
                        _9641[2] = _3041._m0[2u];
                        _9641[3] = _3041._m0[3u];
                        if ((_9641[_16381 >> 7][(_16381 >> 5) & 3] & (1u << uint(_16381 & 31))) != 0u)
                        {
                            float3 _16886;
                            float3 _16887;
                            do
                            {
                                float3 _10691 = _3034._m1[_16381]._m0.xyz - _3616._m0;
                                float _10700 = fast::clamp(1.0 - (length(_10691) / _3034._m1[_16381]._m0.w), 0.0, 1.0);
                                if (_10700 <= 0.0)
                                {
                                    _16887 = _16393;
                                    _16886 = _16390;
                                    break;
                                }
                                float3 _10714 = fast::normalize(_338._m2 * float4(_10691, 0.0)).xyz;
                                float _10729 = dot(_10714, _16377);
                                float _16734;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _16734 = abs(_10729);
                                }
                                else
                                {
                                    _16734 = fast::max(0.0, _10729);
                                }
                                if ((_10700 * _16734) <= 0.0)
                                {
                                    _16887 = _16393;
                                    _16886 = _16390;
                                    break;
                                }
                                float3 _10801 = (_3034._m1[_16381]._m1.xyz * _3034._m1[_16381]._m1.w) * _338._m13;
                                float3 _10814 = powr(fast::max(mix(float3(dot(_10801, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10801, float3(_338._m14)) * _10700, float3(0.0)), float3(2.2000000476837158203125));
                                float _16792;
                                do
                                {
                                    if (_3034._m1[_16381]._m2.x < 0.0)
                                    {
                                        _16792 = 1.0;
                                        break;
                                    }
                                    float2 _10877 = float2(int2(_2354.get_width(), _2354.get_height()));
                                    float2 _10884 = _3034._m1[_16381]._m2 / _10877;
                                    float3 _10894 = _3616._m0 - _3034._m1[_16381]._m0.xyz;
                                    float _10906 = ((_3034._m1[_16381]._m0.w * 3.0) * (length(_10894) / _3034._m1[_16381]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10928 = (_3616._m0 + ((_3616._m1 * _10906) * (1.0 - fast::max(dot(_3616._m1, fast::normalize(-_10894)), 0.0)))) - _3034._m1[_16381]._m0.xyz;
                                    float _10934 = length(_10928) / _3034._m1[_16381]._m0.w;
                                    float3 _11065 = abs(_10928);
                                    float _11067 = _11065.x;
                                    float _11069 = _11065.y;
                                    bool _11070 = _11067 >= _11069;
                                    bool _11078;
                                    if (_11070)
                                    {
                                        _11078 = _11067 >= _11065.z;
                                    }
                                    else
                                    {
                                        _11078 = _11070;
                                    }
                                    int _16737;
                                    if (_11078)
                                    {
                                        _16737 = (_10928.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11104 = _11069 >= _11067;
                                        bool _11112;
                                        if (_11104)
                                        {
                                            _11112 = _11069 >= _11065.z;
                                        }
                                        else
                                        {
                                            _11112 = _11104;
                                        }
                                        int _16739;
                                        if (_11112)
                                        {
                                            _16739 = (_10928.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16739 = (_10928.z > 0.0) ? 4 : 5;
                                        }
                                        _16737 = _16739;
                                    }
                                    float3 _16742;
                                    float3 _16747;
                                    if (_16737 == 0)
                                    {
                                        _16747 = float3(0.0, -1.0, 0.0);
                                        _16742 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16743;
                                        float3 _16748;
                                        if (_16737 == 1)
                                        {
                                            _16748 = float3(0.0, -1.0, 0.0);
                                            _16743 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16744;
                                            float3 _16749;
                                            if (_16737 == 2)
                                            {
                                                _16749 = float3(0.0, 0.0, 1.0);
                                                _16744 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11176 = _16737 == 3;
                                                float3 _16745;
                                                if (_11176)
                                                {
                                                    _16745 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16745 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16737 == 4));
                                                }
                                                _16749 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11176));
                                                _16744 = _16745;
                                            }
                                            _16748 = _16749;
                                            _16743 = _16744;
                                        }
                                        _16747 = _16748;
                                        _16742 = _16743;
                                    }
                                    float2 _10946 = float2(0.5) / _10877;
                                    float2 _10949 = _10884 + _10946;
                                    float2 _10955 = (_10884 + float2(0.03125)) - _10946;
                                    float _10962 = _10700 * fast::clamp(1.0 - (_3626 * 0.00048828125), 0.0, 1.0);
                                    int _16752;
                                    if (_10962 > 0.300000011920928955078125)
                                    {
                                        _16752 = 1;
                                    }
                                    else
                                    {
                                        _16752 = (_10962 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10975 = max(1, (_338._m18 / _16752));
                                    float _16754;
                                    _16754 = 0.0;
                                    float _11049;
                                    for (int _16753 = 0; _16753 < _10975; _16754 = _11049, _16753++)
                                    {
                                        float3 _11021 = _10928 + (((_16742 * ((_9340 * _2621[_16753].x) - (_9338 * _2621[_16753].y))) - (_16747 * ((_9338 * _2621[_16753].x) + (_9340 * _2621[_16753].y)))) * _10906);
                                        float3 _11193 = abs(_11021);
                                        float _11195 = _11193.x;
                                        float _11197 = _11193.y;
                                        bool _11198 = _11195 >= _11197;
                                        bool _11206;
                                        if (_11198)
                                        {
                                            _11206 = _11195 >= _11193.z;
                                        }
                                        else
                                        {
                                            _11206 = _11198;
                                        }
                                        float _16755;
                                        float _16760;
                                        float _16765;
                                        int _16770;
                                        if (_11206)
                                        {
                                            bool _11212 = _11021.x > 0.0;
                                            float _16756;
                                            if (_11212)
                                            {
                                                _16756 = -_11021.z;
                                            }
                                            else
                                            {
                                                _16756 = _11021.z;
                                            }
                                            _16770 = _11212 ? 0 : 1;
                                            _16765 = _11195;
                                            _16760 = -_11021.y;
                                            _16755 = _16756;
                                        }
                                        else
                                        {
                                            bool _11232 = _11197 >= _11195;
                                            bool _11240;
                                            if (_11232)
                                            {
                                                _11240 = _11197 >= _11193.z;
                                            }
                                            else
                                            {
                                                _11240 = _11232;
                                            }
                                            float _16757;
                                            float _16762;
                                            float _16767;
                                            int _16772;
                                            if (_11240)
                                            {
                                                bool _11246 = _11021.y > 0.0;
                                                float _16763;
                                                if (_11246)
                                                {
                                                    _16763 = _11021.z;
                                                }
                                                else
                                                {
                                                    _16763 = -_11021.z;
                                                }
                                                _16772 = _11246 ? 2 : 3;
                                                _16767 = _11197;
                                                _16762 = _16763;
                                                _16757 = _11021.x;
                                            }
                                            else
                                            {
                                                bool _11264 = _11021.z > 0.0;
                                                float _16759;
                                                if (_11264)
                                                {
                                                    _16759 = _11021.x;
                                                }
                                                else
                                                {
                                                    _16759 = -_11021.x;
                                                }
                                                _16772 = _11264 ? 4 : 5;
                                                _16767 = _11193.z;
                                                _16762 = -_11021.y;
                                                _16757 = _16759;
                                            }
                                            _16770 = _16772;
                                            _16765 = _16767;
                                            _16760 = _16762;
                                            _16755 = _16757;
                                        }
                                        float2 _11289 = (float2(_16755, _16760) / float2(2.0 * _16765)) + float2(0.5);
                                        _11289.y = 1.0 - _11289.y;
                                        float3 _11045 = float3(fast::clamp(_10884 + (_11289 * float2(0.03125)), _10949, _10955), _10934);
                                        float _16775;
                                        do
                                        {
                                            if (_16770 == 0)
                                            {
                                                _16775 = _2354.sample_compare(_2354Smplr, _11045.xy, _10934);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16770 == 1)
                                                {
                                                    _16775 = _2365.sample_compare(_2365Smplr, _11045.xy, _10934);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16770 == 2)
                                                    {
                                                        _16775 = _2376.sample_compare(_2376Smplr, _11045.xy, _10934);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16770 == 3)
                                                        {
                                                            _16775 = _2387.sample_compare(_2387Smplr, _11045.xy, _10934);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16770 == 4)
                                                            {
                                                                _16775 = _2398.sample_compare(_2398Smplr, _11045.xy, _10934);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16775 = _2405.sample_compare(_2405Smplr, _11045.xy, _10934);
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
                                        _11049 = _16754 + _16775;
                                    }
                                    _16792 = _16754 / float(_10975);
                                    break;
                                } while(false);
                                if (_16792 <= 0.0)
                                {
                                    _16887 = _16393;
                                    _16886 = _16390;
                                    break;
                                }
                                _16887 = _16393 + ((_10814 * _16734) * _16792);
                                _16886 = _16390 + (((_10814 * _16792) * _15959.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10714 + _3621), _16377)), _16376.w));
                                break;
                            } while(false);
                            _17861 = _16887;
                            _17860 = _16886;
                        }
                        else
                        {
                            _17861 = _16393;
                            _17860 = _16390;
                        }
                    }
                    float3 _16444;
                    do
                    {
                        float4 _11465 = _1460.sample(_1460Smplr, _3616._m7);
                        float3 _11473 = ((_11465.xyz * 2.0) - float3(1.0)) * _338._m15;
                        float _11391 = length(_11473);
                        if (_11391 == 0.0)
                        {
                            _16444 = _16393;
                            break;
                        }
                        float _11417 = _11391 * ((dot(_3616._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _11473)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11417 == 0.0)
                        {
                            _16444 = _16393;
                            break;
                        }
                        float3 _11433 = (_3616._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                        float3 _11488 = floor(_11433);
                        float3 _11491 = _11433 - _11488;
                        float3 _11499 = (_11491 * _11491) * (float3(3.0) - (_11491 * 2.0));
                        float3 _11573 = fract(_11488 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11582 = _11573 + float3(dot(_11573, _11573.yxz + float3(19.1900005340576171875)));
                        float _11584 = _11582.x;
                        float _11586 = _11582.y;
                        float _11589 = _11582.z;
                        float3 _11616 = fract((_11488 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11625 = _11616 + float3(dot(_11616, _11616.yxz + float3(19.1900005340576171875)));
                        float _11627 = _11625.x;
                        float _11629 = _11625.y;
                        float _11632 = _11625.z;
                        float _11513 = _11499.x;
                        float3 _11659 = fract((_11488 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11668 = _11659 + float3(dot(_11659, _11659.yxz + float3(19.1900005340576171875)));
                        float _11670 = _11668.x;
                        float _11672 = _11668.y;
                        float _11675 = _11668.z;
                        float3 _11702 = fract((_11488 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11711 = _11702 + float3(dot(_11702, _11702.yxz + float3(19.1900005340576171875)));
                        float _11713 = _11711.x;
                        float _11715 = _11711.y;
                        float _11718 = _11711.z;
                        float _11531 = _11499.z;
                        float3 _11745 = fract((_11488 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11754 = _11745 + float3(dot(_11745, _11745.yxz + float3(19.1900005340576171875)));
                        float _11756 = _11754.x;
                        float _11758 = _11754.y;
                        float _11761 = _11754.z;
                        float3 _11788 = fract((_11488 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11797 = _11788 + float3(dot(_11788, _11788.yxz + float3(19.1900005340576171875)));
                        float _11799 = _11797.x;
                        float _11801 = _11797.y;
                        float _11804 = _11797.z;
                        float3 _11831 = fract((_11488 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11840 = _11831 + float3(dot(_11831, _11831.yxz + float3(19.1900005340576171875)));
                        float _11842 = _11840.x;
                        float _11844 = _11840.y;
                        float _11847 = _11840.z;
                        float3 _11874 = fract((_11488 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11883 = _11874 + float3(dot(_11874, _11874.yxz + float3(19.1900005340576171875)));
                        float _11885 = _11883.x;
                        float _11887 = _11883.y;
                        float _11890 = _11883.z;
                        float _11568 = mix(mix(mix(dot(_11491, float3(-1.0) + (fract(float3((_11584 + _11586) * _11589, (_11584 + _11589) * _11586, (_11586 + _11589) * _11584)) * 2.0)), dot(_11491 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11627 + _11629) * _11632, (_11627 + _11632) * _11629, (_11629 + _11632) * _11627)) * 2.0)), _11513), mix(dot(_11491 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11670 + _11672) * _11675, (_11670 + _11675) * _11672, (_11672 + _11675) * _11670)) * 2.0)), dot(_11491 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11713 + _11715) * _11718, (_11713 + _11718) * _11715, (_11715 + _11718) * _11713)) * 2.0)), _11513), _11531), mix(mix(dot(_11491 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11756 + _11758) * _11761, (_11756 + _11761) * _11758, (_11758 + _11761) * _11756)) * 2.0)), dot(_11491 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11799 + _11801) * _11804, (_11799 + _11804) * _11801, (_11801 + _11804) * _11799)) * 2.0)), _11513), mix(dot(_11491 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11842 + _11844) * _11847, (_11842 + _11847) * _11844, (_11844 + _11847) * _11842)) * 2.0)), dot(_11491 - float3(1.0), float3(-1.0) + (fract(float3((_11885 + _11887) * _11890, (_11885 + _11890) * _11887, (_11887 + _11890) * _11885)) * 2.0)), _11513), _11531), _11499.y);
                        _16444 = _16393 + fast::max(float3(0.0), ((_9797 + _16393) * _11417) * fast::clamp(powr(1.019999980926513671875 - abs(_11568), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11935 = (_1041._m7 & 112) != int(0u);
                    bool _11939 = (_1041._m7 & 8) != int(0u);
                    bool _11942 = _1041._m14 != 0;
                    float3 _16446;
                    float3 _16447;
                    _16447 = _16444;
                    _16446 = _16390;
                    float3 _17874;
                    float3 _17875;
                    float _18020;
                    float _16647;
                    for (int _16445 = 0; _16445 < _338._m27; _16647 = _18020, _16447 = _17875, _16446 = _17874, _16445++)
                    {
                        float3 _11962 = fast::normalize(_338._m2 * float4(_338._m29[_16445]._m0.xyz, 0.0)).xyz;
                        float _11966 = dot(_11962, _16377);
                        float _16615;
                        if ((_11935 || _11939) || _11942)
                        {
                            _16615 = abs(_11966);
                        }
                        else
                        {
                            _16615 = fast::max(0.0, _11966);
                        }
                        if (_16615 <= 0.0)
                        {
                            _18020 = _16647;
                            _17875 = _16447;
                            _17874 = _16446;
                            continue;
                        }
                        float _16663;
                        if (_338._m29[_16445]._m5 > 0.0)
                        {
                            float _12081 = mix(1.0, _1809.sample(_1809Smplr, (((_3616._m0.xy + (_338._m41.xy * (_338._m41.z - _3616._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16445]._m5 * fast::clamp(1.0 - ((_3616._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                            if (_12081 <= 0.0)
                            {
                                _18020 = _16647;
                                _17875 = _16447;
                                _17874 = _16446;
                                continue;
                            }
                            _16663 = _12081;
                        }
                        else
                        {
                            _16663 = 1.0;
                        }
                        float _16642;
                        do
                        {
                            if (_338._m29[_16445]._m3 == 0)
                            {
                                _16642 = 1.0;
                                break;
                            }
                            float2 _12133 = float2(1.0) / float2(int3(_1924.get_width(), _1924.get_height(), _1924.get_array_size()).xy);
                            bool _16634;
                            float _16643;
                            int _16618 = 0;
                            for (;;)
                            {
                                if (_16618 < _338._m29[_16445]._m3)
                                {
                                    int _12216 = _16618 / 4;
                                    int _12218 = spvSMod(_16618, 4);
                                    float4 _12234 = _338._m29[_16445]._m7[_16618] * float4(_3616._m0 + (_9743 * _338._m29[_16445]._m2[_12216][_12218]), 1.0);
                                    float _12237 = _12234.x * 0.5;
                                    float _12238 = _12237 + 0.5;
                                    float _12241 = _12234.y * 0.5;
                                    float _12242 = 0.5 - _12241;
                                    float _12244 = _12234.z;
                                    float3 _12245 = float3(_12238, _12242, _12244);
                                    float _12261 = _12133.x * 2.0;
                                    float _12262 = fast::min(fast::min(_12238, _12242), fast::min(0.5 - _12237, _12241 + 0.5)) - _12261;
                                    if ((isunordered(_12262, 0.0) || _12262 < 0.0))
                                    {
                                        _16618++;
                                        continue;
                                    }
                                    float _12310 = float(_338._m29[_16445]._m4 + _16618);
                                    int _16619;
                                    float _16620;
                                    _16620 = 0.0;
                                    _16619 = -1;
                                    float _16641;
                                    for (; _16619 <= 1; _16620 = _16641, _16619++)
                                    {
                                        _16641 = _16620;
                                        for (int _16639 = -1; _16639 <= 1; )
                                        {
                                            float4 _12337 = float4(_12245.xy + (float2(float(_16619), float(_16639)) * _12133), _12310, _12244);
                                            _16641 += _1924.sample_compare(_1924Smplr, _12337.xy, uint(rint(_12337.z)), _12244);
                                            _16639++;
                                            continue;
                                        }
                                    }
                                    float _12351 = _16620 * 0.111111111938953399658203125;
                                    int _12282 = _16618 + 1;
                                    bool _12288 = _338._m29[_16445]._m6 > 0.0;
                                    float _16621;
                                    if ((_12282 == _338._m29[_16445]._m3) && _12288)
                                    {
                                        _16621 = mix(1.0, _12351, fast::clamp(_12262 / _338._m29[_16445]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16621 = _12351;
                                    }
                                    float _12158 = _12262 * 10.0;
                                    bool _12160 = _12158 < 1.0;
                                    bool _12167;
                                    if (_12160)
                                    {
                                        _12167 = _12282 < _338._m29[_16445]._m3;
                                    }
                                    else
                                    {
                                        _12167 = _12160;
                                    }
                                    float _16631;
                                    if (_12167)
                                    {
                                        float4 _12376 = _338._m29[_16445]._m7[_12282] * float4(_3616._m0 + (_9743 * _338._m29[_16445]._m2[_12282 / 4][spvSMod(_12282, 4)]), 1.0);
                                        float _12379 = _12376.x * 0.5;
                                        float _12380 = _12379 + 0.5;
                                        float _12383 = _12376.y * 0.5;
                                        float _12384 = 0.5 - _12383;
                                        float _12386 = _12376.z;
                                        float3 _12387 = float3(_12380, _12384, _12386);
                                        float _12404 = fast::min(fast::min(_12380, _12384), fast::min(0.5 - _12379, _12383 + 0.5)) - _12261;
                                        float _16632;
                                        if (_12404 >= 0.0)
                                        {
                                            float _12452 = float(_338._m29[_16445]._m4 + _12282);
                                            int _16626;
                                            float _16627;
                                            _16627 = 0.0;
                                            _16626 = -1;
                                            float _16638;
                                            for (; _16626 <= 1; _16627 = _16638, _16626++)
                                            {
                                                _16638 = _16627;
                                                for (int _16636 = -1; _16636 <= 1; )
                                                {
                                                    float4 _12479 = float4(_12387.xy + (float2(float(_16626), float(_16636)) * _12133), _12452, _12386);
                                                    _16638 += _1924.sample_compare(_1924Smplr, _12479.xy, uint(rint(_12479.z)), _12386);
                                                    _16636++;
                                                    continue;
                                                }
                                            }
                                            float _12493 = _16627 * 0.111111111938953399658203125;
                                            float _16628;
                                            if (((_16618 + 2) == _338._m29[_16445]._m3) && _12288)
                                            {
                                                _16628 = mix(1.0, _12493, fast::clamp(_12404 / _338._m29[_16445]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16628 = _12493;
                                            }
                                            _16632 = mix(_16628, _16621, _12158);
                                        }
                                        else
                                        {
                                            float _16633;
                                            if (_12288)
                                            {
                                                _16633 = mix(1.0, _16621, _12158);
                                            }
                                            else
                                            {
                                                _16633 = _16621;
                                            }
                                            _16632 = _16633;
                                        }
                                        _16631 = _16632;
                                    }
                                    else
                                    {
                                        _16631 = _16621;
                                    }
                                    _16643 = _16631;
                                    _16634 = true;
                                    break;
                                }
                                else
                                {
                                    _16643 = _16647;
                                    _16634 = false;
                                    break;
                                }
                            }
                            if (_16634)
                            {
                                _16642 = _16643;
                                break;
                            }
                            _16642 = 1.0;
                            break;
                        } while(false);
                        float _12008 = _16663 * _16642;
                        if (_12008 <= 0.0)
                        {
                            _18020 = _16642;
                            _17875 = _16447;
                            _17874 = _16446;
                            continue;
                        }
                        float3 _12513 = (_338._m29[_16445]._m1.xyz * _338._m29[_16445]._m1.w) * _338._m13;
                        float3 _12526 = powr(fast::max(mix(float3(dot(_12513, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12513, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _18020 = _16642;
                        _17875 = _16447 + ((_12526 * _16615) * _12008);
                        _17874 = _16446 + (((_12526 * _12008) * _15959.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11962 + _3621), _16377)), _16376.w));
                    }
                    _16454 = _16446;
                    _16449 = _16447;
                    _16448 = _9797;
                }
                else
                {
                    _16454 = float3(0.0);
                    _16449 = float3(0.0);
                    _16448 = float3(0.0);
                }
                float3 _16463;
                float3 _16464;
                float3 _16465;
                if (_9326 > 0.0)
                {
                    float3 _9364 = float3(_9326);
                    bool _12578;
                    if (_3636)
                    {
                        _12578 = (_1041._m7 & 120) == 0;
                    }
                    else
                    {
                        _12578 = _3636;
                    }
                    float3 _12581 = fast::normalize(_3616._m1);
                    float3 _16451;
                    _16451 = float3(0.0);
                    float3 _17876;
                    for (int _16450 = 0; _16450 < _338._m27; _16451 = _17876, _16450++)
                    {
                        float _12594 = dot(_338._m29[_16450]._m0.xyz, _12581);
                        float _16593;
                        if (_12578)
                        {
                            _16593 = fast::max(0.0, _12594);
                        }
                        else
                        {
                            _16593 = abs(_12594);
                        }
                        if (_16593 <= 0.0)
                        {
                            _17876 = _16451;
                            continue;
                        }
                        float _16595;
                        if (_338._m29[_16450]._m5 > 0.0)
                        {
                            _16595 = mix(1.0, _1809.sample(_1809Smplr, (((_3616._m0.xy + (_338._m41.xy * (_338._m41.z - _3616._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16450]._m5 * fast::clamp(1.0 - ((_3616._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16595 = 1.0;
                        }
                        float _16608;
                        if (_16595 > 0.0)
                        {
                            float _16598;
                            do
                            {
                                int _12710 = _338._m29[_16450]._m3 - 1;
                                if (_12710 < 0)
                                {
                                    _16598 = 1.0;
                                    break;
                                }
                                float4 _12791 = _338._m29[_16450]._m7[_12710] * float4(_3616._m0 + (_12581 * _338._m29[_16450]._m2[_12710 / 4][spvSMod(_12710, 4)]), 1.0);
                                float _12794 = _12791.x * 0.5;
                                float _12795 = _12794 + 0.5;
                                float _12798 = _12791.y * 0.5;
                                float _12799 = 0.5 - _12798;
                                float _12801 = _12791.z;
                                float _12819 = fast::min(fast::min(_12795, _12799), fast::min(0.5 - _12794, _12798 + 0.5)) - ((float2(1.0) / float2(int3(_1924.get_width(), _1924.get_height(), _1924.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12819, 0.0) || _12819 < 0.0))
                                {
                                    _16598 = 1.0;
                                    break;
                                }
                                float4 _12746 = float4(_12795, _12799, float(_338._m29[_16450]._m4 + _12710), _12801);
                                float _12748 = _1924.sample_compare(_1924Smplr, _12746.xy, uint(rint(_12746.z)), _12801);
                                float _16597;
                                if (_338._m29[_16450]._m6 > 0.0)
                                {
                                    _16597 = mix(1.0, _12748, fast::clamp(_12819 / _338._m29[_16450]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16597 = _12748;
                                }
                                _16598 = _16597;
                                break;
                            } while(false);
                            _16608 = _16595 * _16598;
                        }
                        else
                        {
                            _16608 = _16595;
                        }
                        float3 _12841 = (_338._m29[_16450]._m1.xyz * _338._m29[_16450]._m1.w) * _338._m13;
                        _17876 = _16451 + ((powr(fast::max(mix(float3(dot(_12841, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12841, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16593) * _16608);
                    }
                    _16465 = mix(_16448, _3616._m9, _9364);
                    _16464 = mix(_16449, _3616._m10 + _16451, _9364);
                    _16463 = _16454 * (1.0 - _9326);
                }
                else
                {
                    _16465 = _16448;
                    _16464 = _16449;
                    _16463 = _16454;
                }
                float _16516;
                do
                {
                    if (_338._m42.x <= 0.0)
                    {
                        _16516 = 1.0;
                        break;
                    }
                    float _16512;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16512 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16512 = gl_FragCoord.z;
                    }
                    float _12910 = (_338._m9.x * _338._m9.y) / ((_16512 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _12913 = int2(_1537.get_width(), _1537.get_height());
                    float2 _12925 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_12913)) - float2(0.5);
                    int2 _12928 = int2(floor(_12925));
                    float2 _12932 = _12925 - float2(_12928);
                    float _12935 = (0.02999999932944774627685546875 * _12910) + 0.0500000007450580596923828125;
                    float _16514;
                    float _16515;
                    _16515 = 0.0;
                    _16514 = 0.0;
                    for (int _16513 = 0; _16513 < 4; )
                    {
                        int2 _12945 = int2(_16513 & 1, _16513 >> 1);
                        float4 _12955 = _1537.read(uint2(clamp(_12928 + _12945, int2(0), _12913 - int2(1))), 0);
                        float2 _12962 = mix(float2(1.0) - _12932, _12932, float2(_12945));
                        float _12968 = (_12955.y - _12910) / _12935;
                        float _12978 = 1.0 + (_12968 * _12968);
                        float _12984 = ((_12962.x * _12962.y) + 0.001000000047497451305389404296875) / (_12978 * _12978);
                        _16515 += _12984;
                        _16514 += (_12955.x * _12984);
                        _16513++;
                        continue;
                    }
                    _16516 = _16514 / _16515;
                    break;
                } while(false);
                float4 _3922 = out.m_3610;
                float3 _13023 = powr(fast::max((powr(fast::max(_3922.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_16465 * (1.0 - (in.m_3451 * _338._m16))) * _16516) + _16464, float3(_1041._m19))) + (_16463 * _1041._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3610.x = _13023.x;
                out.m_3610.y = _13023.y;
                out.m_3610.z = _13023.z;
            }
            if ((_1041._m14 & 262144) == 262144)
            {
                float4 _3948 = out.m_3610;
                float3 _3950 = _3948.xyz + (_16248.xyz * _1041._m20);
                out.m_3610.x = _3950.x;
                out.m_3610.y = _3950.y;
                out.m_3610.z = _3950.z;
            }
            float4 _3958 = out.m_3610;
            float4 _16591;
            do
            {
                float _13151 = _338._m6.w * _338._m34;
                float3 _13225 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _13226 = -_13225;
                float _13178 = _13226.z;
                float _13182 = fast::min(_13178, _3616._m0.z);
                float _13186 = fast::max(_13178, _3616._m0.z);
                float _13189 = _13186 - _13182;
                float _16568;
                if (_13189 > 1.0)
                {
                    _16568 = ((fast::min(_13186, _338._m35) - fast::min(_13182, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_13182, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_13186, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _13189;
                }
                else
                {
                    _16568 = exp((-fast::max((0.5 * (_13182 + _13186)) - _338._m35, 0.0)) / _338._m37);
                }
                float _13165 = _13151 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3626 * mix(_16568, 1.0, _338._m36));
                float _16573;
                do
                {
                    if (_338._m6.w <= 0.0)
                    {
                        _16573 = 0.0;
                        break;
                    }
                    float _16569;
                    do
                    {
                        if (_338._m28.y <= 0.0)
                        {
                            _16569 = 0.0;
                            break;
                        }
                        _16569 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_13226, _3616._m0));
                        break;
                    } while(false);
                    float _16572;
                    do
                    {
                        if (_338._m7.w <= 0.0)
                        {
                            _16572 = 0.0;
                            break;
                        }
                        float _16571;
                        _16571 = 0.0;
                        for (int _16570 = 0; _16570 < 16; )
                        {
                            float2 _13393 = mix(_13226.xy, _3616._m0.xy, float2((float(_16570) + 0.5) * 0.0625));
                            float2 _13404 = fast::min(_13393 - _338._m8.xy, _338._m8.zw - _13393);
                            _16571 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_13404.x, _13404.y)));
                            _16570++;
                            continue;
                        }
                        _16572 = 1.0 - exp(-(((_16571 * 0.375) * distance(_13226.xy, _3616._m0.xy)) / _338._m7.w));
                        break;
                    } while(false);
                    _16573 = _338._m6.w * fast::max(_16569, _16572);
                    break;
                } while(false);
                float _16580;
                if ((_1041._m14 & 16777216) == 16777216)
                {
                    _16580 = 1.0 - smoothstep(_1041._m24, _1041._m25, _3626);
                }
                else
                {
                    _16580 = 1.0;
                }
                if ((_1041._m14 & 67108864) == 67108864)
                {
                    float3 _13065 = mix(_3958.xyz, _338._m6.xyz, float3(_13165));
                    float4 _16199;
                    _16199.x = _13065.x;
                    _16199.y = _13065.y;
                    _16199.z = _13065.z;
                    float3 _13444 = fast::normalize(_3616._m0 + _13225);
                    float4 _13478 = _911.sample(_911Smplr, float3(-_13444.x, _13444.yz));
                    float _13501 = fast::max(dot(_13444, _338._m31.xyz), 0.0);
                    float _13505 = 1.0 - abs(_13444.z);
                    float _16586;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16586 = 0.0;
                            break;
                        }
                        float3 _13560 = fast::normalize(_13444);
                        float _13562 = _13560.z;
                        float _16585;
                        if (_13562 > 0.0)
                        {
                            _16585 = fast::clamp((fast::max(_338._m35 - _13178, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13178, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13562 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16585 = 1.0;
                        }
                        _16586 = (_13151 * (1.0 - smoothstep(0.0, _338._m7.z, _13562))) * mix(_16585, 1.0, _338._m36);
                        break;
                    } while(false);
                    _16591 = float4(mix(_16199.xyz, mix((_13478.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13501 * _13501) * _13501) * _13501) * _13505) * _13505) + (0.5 * powr(_13501, 64.0)))), _338._m6.xyz, float3(fast::max(_16586, _338._m6.w * _338._m30.w))), float3(_16573)), _3958.w * _16580);
                    break;
                }
                float4 _16592;
                if (_1041._m26 < 0.0)
                {
                    float3 _13102 = mix(_3958.xyz, _338._m6.xyz, float3(_13165));
                    float4 _16221 = _3958;
                    _16221.x = _13102.x;
                    _16221.y = _13102.y;
                    _16221.z = _13102.z;
                    float3 _13645 = fast::normalize(_3616._m0 + _13225);
                    float4 _13679 = _911.sample(_911Smplr, float3(-_13645.x, _13645.yz));
                    float _13702 = fast::max(dot(_13645, _338._m31.xyz), 0.0);
                    float _13706 = 1.0 - abs(_13645.z);
                    float _16582;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16582 = 0.0;
                            break;
                        }
                        float3 _13761 = fast::normalize(_13645);
                        float _13763 = _13761.z;
                        float _16581;
                        if (_13763 > 0.0)
                        {
                            _16581 = fast::clamp((fast::max(_338._m35 - _13178, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13178, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13763 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16581 = 1.0;
                        }
                        _16582 = (_13151 * (1.0 - smoothstep(0.0, _338._m7.z, _13763))) * mix(_16581, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _13115 = mix(_16221.xyz, mix((_13679.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13702 * _13702) * _13702) * _13702) * _13706) * _13706) + (0.5 * powr(_13702, 64.0)))), _338._m6.xyz, float3(fast::max(_16582, _338._m6.w * _338._m30.w))), float3(_16573));
                    float4 _16234 = _16221;
                    _16234.x = _13115.x;
                    _16234.y = _13115.y;
                    _16234.z = _13115.z;
                    _16592 = _16234;
                }
                else
                {
                    _16592 = mix(float4(_1041._m26, _1041._m26, _1041._m26, _1041._m27), _3958, float4(((1.0 - _13165) * (1.0 - _16573)) * _16580));
                }
                _16591 = _16592;
                break;
            } while(false);
            out.m_3610 = _16591;
        }
        if (_338._m26 == 1)
        {
            float3 _17360;
            do
            {
                int3 _13890 = clamp(int3(floor(((_3616._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                int _13917 = (((((_13890.z * int(_338._m5._m3.y)) + _13890.y) * int(_338._m5._m3.x)) + _13890.x) * 2) + 1;
                if (_1386._m0[_13917] < 3)
                {
                    _17360 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1386._m0[_13917] < 6)
                    {
                        _17360 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1386._m0[_13917] < 9)
                        {
                            _17360 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17360 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3610.x = _17360.x;
            out.m_3610.y = _17360.y;
            out.m_3610.z = _17360.z;
        }
        break;
    } while(false);
    return out;
}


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

constant float _15659 = {};
constant float4 _17695 = {};

constant spvUnsafeArray<float2, 16> _2567 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3452 [[color(0)]];
    float m_3413 [[color(1)]];
};

struct main0_in
{
    float3 m_3458_m0 [[user(locn0)]];
    float3 m_3458_m1 [[user(locn1)]];
    float3 m_3458_m2 [[user(locn2)]];
    float3 m_3458_m3 [[user(locn3)]];
    float3 m_3458_m4 [[user(locn4)]];
    float3 m_3458_m5 [[user(locn5)]];
    float2 m_3458_m6 [[user(locn6)]];
    float3 m_3458_m7 [[user(locn7)]];
    float4 m_3458_m8 [[user(locn8)]];
    float3 m_3458_m9 [[user(locn9)]];
    float3 m_3458_m10 [[user(locn10)]];
    float m_3458_m11 [[user(locn11)]];
    float m_3416 [[user(locn12), flat]];
    float m_3397 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2985& _2987 [[buffer(1)]], constant _1001& _1003 [[buffer(2)]], const device _2948& _2950 [[buffer(3)]], const device _2978& _2980 [[buffer(4)]], const device _1329& _1331 [[buffer(5)]], const device _1346& _1348 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2300 [[texture(1)]], depth2d<float> _2311 [[texture(2)]], depth2d<float> _2322 [[texture(3)]], depth2d<float> _2333 [[texture(4)]], depth2d<float> _2344 [[texture(5)]], depth2d<float> _2351 [[texture(6)]], texture3d<float> _1405 [[texture(7)]], texture3d<float> _1420 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1118 [[texture(10)]], texture2d<float> _1122 [[texture(11)]], depth2d_array<float> _1870 [[texture(12)]], texture2d<float> _1755 [[texture(13)]], texture2d<float> _1482 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2300Smplr [[sampler(1)]], sampler _2311Smplr [[sampler(2)]], sampler _2322Smplr [[sampler(3)]], sampler _2333Smplr [[sampler(4)]], sampler _2344Smplr [[sampler(5)]], sampler _2351Smplr [[sampler(6)]], sampler _1405Smplr [[sampler(7)]], sampler _1420Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1118Smplr [[sampler(10)]], sampler _1122Smplr [[sampler(11)]], sampler _1870Smplr [[sampler(12)]], sampler _1755Smplr [[sampler(13)]], sampler _1482Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3458 = {};
    _3458._m0 = in.m_3458_m0;
    _3458._m1 = in.m_3458_m1;
    _3458._m2 = in.m_3458_m2;
    _3458._m3 = in.m_3458_m3;
    _3458._m4 = in.m_3458_m4;
    _3458._m5 = in.m_3458_m5;
    _3458._m6 = in.m_3458_m6;
    _3458._m7 = in.m_3458_m7;
    _3458._m8 = in.m_3458_m8;
    _3458._m9 = in.m_3458_m9;
    _3458._m10 = in.m_3458_m10;
    _3458._m11 = in.m_3458_m11;
    do
    {
        out.m_3413 = gl_FragCoord.z;
        bool _3418 = in.m_3416 > 0.0;
        bool _3427;
        if (_3418)
        {
            _3427 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3416;
        }
        else
        {
            _3427 = _3418;
        }
        if (_3427)
        {
            discard_fragment();
        }
        bool _3432 = in.m_3416 < 0.0;
        bool _3442;
        if (_3432)
        {
            _3442 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3416);
        }
        else
        {
            _3442 = _3432;
        }
        if (_3442)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3452 = float4(1.0);
            break;
        }
        float3 _3463 = fast::normalize(-_3458._m2);
        float _3468 = length(_3458._m2);
        bool _3478 = _1003._m14 == 0;
        if (_3478)
        {
            float3 _3927 = float3(_3458._m6, 0.0);
            float4 _3928 = _978.sample(_978Smplr, _3927.xy, uint(rint(_3927.z)));
            if ((_1003._m7 & 1024) == 1024)
            {
                if (_3928.w < _1003._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16490;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16490 = float4(0.0);
                    break;
                }
                float3 _3945 = float3(_3458._m6, 3.0);
                _16490 = _978.sample(_978Smplr, _3945.xy, uint(rint(_3945.z)));
                break;
            } while(false);
            float3 _3513 = _3928.xyz * (1.0 - _16490.w);
            _3928.x = _3513.x;
            _3928.y = _3513.y;
            _3928.z = _3513.z;
            float3 _3532 = _3928.xyz + ((_1003._m33[0] * _16490.x).xyz * _16490.w);
            float4 _15039 = _3928;
            _15039.x = _3532.x;
            _15039.y = _3532.y;
            _15039.z = _3532.z;
            float3 _3551 = _15039.xyz + ((_1003._m33[1] * _16490.y).xyz * _16490.w);
            float4 _15047 = _15039;
            _15047.x = _3551.x;
            _15047.y = _3551.y;
            _15047.z = _3551.z;
            float3 _3570 = _15047.xyz + ((_1003._m33[2] * _16490.z).xyz * _16490.w);
            float4 _15055 = _15047;
            _15055.x = _3570.x;
            _15055.y = _3570.y;
            _15055.z = _3570.z;
            float4 _16495;
            if (_328._m26 == 2)
            {
                float3 _16493;
                do
                {
                    int3 _4008 = clamp(int3(floor(((_3458._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4035 = (((((_4008.z * int(_328._m5._m3.y)) + _4008.y) * int(_328._m5._m3.x)) + _4008.x) * 2) + 1;
                    if (_1331._m0[_4035] < 3)
                    {
                        _16493 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_4035] < 6)
                        {
                            _16493 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_4035] < 9)
                            {
                                _16493 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16493 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3957 = _16493 * (0.5 + dot(_15055.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15064 = _15055;
                _15064.x = _3957.x;
                _15064.y = _3957.y;
                _15064.z = _3957.z;
                _16495 = _15064;
            }
            else
            {
                _16495 = _15055;
            }
            out.m_3452 = _16495 * _3458._m8;
            float _4077 = fast::clamp((_3468 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16633;
            float3 _16634;
            float3 _16639;
            if (_4077 < 1.0)
            {
                float4 _16561;
                float3 _16562;
                if ((_1003._m14 & 131072) == 131072)
                {
                    _16562 = fast::normalize(_3458._m3);
                    _16561 = float4(_16495.xyz, powr(1.0 + _1003._m11, 4.0));
                }
                else
                {
                    float3 _4209 = float3(_3458._m6, 1.0);
                    float3 _4220 = float3(_1003._m9, _1003._m9, 1.0);
                    float3 _4244 = float3(_3458._m6, 2.0);
                    float4 _4245 = _978.sample(_978Smplr, _4244.xy, uint(rint(_4244.z)));
                    float2 _4277;
                    _4277.x = _978.calculate_clamped_lod(_978Smplr, _3458._m6);
                    _4277.y = _978.calculate_unclamped_lod(_978Smplr, _3458._m6);
                    float _4299 = powr(1.0 + (_1003._m11 * _4245.w), 4.0);
                    _16562 = fast::normalize(float3x3(_3458._m4, _3458._m5, _3458._m3) * (((_978.sample(_978Smplr, _4209.xy, uint(rint(_4209.z))).xyz * 2.0) - float3(1.0)) * _4220));
                    _16561 = float4(_4245.xyz * _1003._m10, _4299 * fast::min(1.0 / (1.0 + (_4299 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4209.xy, uint(rint(_4209.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4220), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4299 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4209.xy, uint(rint(_4209.z)), level(fast::max(1.0, _4277.x))).xyz * 2.0) - float3(1.0)) * _4220), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4351 = powr(fast::max(_16561.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15079;
                _15079.x = _4351.x;
                _15079.y = _4351.y;
                _15079.z = _4351.z;
                float _4359 = fract(sin(dot(_3458._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4089 = sin(_4359);
                float _4091 = cos(_4359);
                float3 _4474 = fast::normalize(_3458._m1);
                float _4495 = 0.5 * _4474.z;
                float4 _4533 = _1420.sample(_1420Smplr, _3458._m7);
                float4 _4540 = _1420.sample(_1420Smplr, _3458._m7);
                float _4505 = fast::max(0.25, _4533.y) * (1.0 - (_4540.x * _328._m16));
                float3 _16564;
                _16564 = float3(0.0);
                for (int _16563 = 0; _16563 < _328._m27; )
                {
                    float3 _4593 = (_328._m29[_16563]._m1.xyz * _328._m29[_16563]._m1.w) * _328._m13;
                    _16564 += (powr(fast::max(mix(float3(dot(_4593, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4593, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16563]._m0.z, 0.0));
                    _16563++;
                    continue;
                }
                float3 _4528 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4474, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4505, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4495)) + (((_16564 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4505), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4495));
                float3 _16576;
                float3 _16579;
                if (_328._m23 == 0)
                {
                    int3 _4634 = clamp(int3(floor(((_3458._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4655 = ((((_4634.z * int(_328._m5._m3.y)) + _4634.y) * int(_328._m5._m3.x)) + _4634.x) * 2;
                    int _4661 = _4655 + 1;
                    float3 _16577;
                    float3 _16580;
                    _16580 = float3(0.0);
                    _16577 = float3(0.0);
                    float3 _17235;
                    float3 _17236;
                    for (int _16565 = 0; _16565 < _1331._m0[_4661]; _16580 = _17236, _16577 = _17235, _16565++)
                    {
                        int _4404 = _1331._m0[_4655] + _16565;
                        do
                        {
                            float3 _4698 = _2950._m1[_1348._m0[_4404]]._m0.xyz - _3458._m0;
                            float _4707 = fast::clamp(1.0 - (length(_4698) / _2950._m1[_1348._m0[_4404]]._m0.w), 0.0, 1.0);
                            if (_4707 <= 0.0)
                            {
                                _17236 = _16580;
                                _17235 = _16577;
                                break;
                            }
                            float3 _4721 = fast::normalize(_328._m2 * float4(_4698, 0.0)).xyz;
                            float _4736 = dot(_4721, _16562);
                            float _17083;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _17083 = abs(_4736);
                            }
                            else
                            {
                                _17083 = fast::max(0.0, _4736);
                            }
                            if ((_4707 * _17083) <= 0.0)
                            {
                                _17236 = _16580;
                                _17235 = _16577;
                                break;
                            }
                            float3 _4808 = (_2950._m1[_1348._m0[_4404]]._m1.xyz * _2950._m1[_1348._m0[_4404]]._m1.w) * _328._m13;
                            float3 _4821 = powr(fast::max(mix(float3(dot(_4808, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4808, float3(_328._m14)) * _4707, float3(0.0)), float3(2.2000000476837158203125));
                            float _17141;
                            do
                            {
                                if (_2950._m1[_1348._m0[_4404]]._m2.x < 0.0)
                                {
                                    _17141 = 1.0;
                                    break;
                                }
                                float2 _4884 = float2(int2(_2300.get_width(), _2300.get_height()));
                                float2 _4891 = _2950._m1[_1348._m0[_4404]]._m2 / _4884;
                                float3 _4901 = _3458._m0 - _2950._m1[_1348._m0[_4404]]._m0.xyz;
                                float _4913 = ((_2950._m1[_1348._m0[_4404]]._m0.w * 3.0) * (length(_4901) / _2950._m1[_1348._m0[_4404]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4935 = (_3458._m0 + ((_3458._m1 * _4913) * (1.0 - fast::max(dot(_3458._m1, fast::normalize(-_4901)), 0.0)))) - _2950._m1[_1348._m0[_4404]]._m0.xyz;
                                float _4941 = length(_4935) / _2950._m1[_1348._m0[_4404]]._m0.w;
                                float3 _5072 = abs(_4935);
                                float _5074 = _5072.x;
                                float _5076 = _5072.y;
                                bool _5077 = _5074 >= _5076;
                                bool _5085;
                                if (_5077)
                                {
                                    _5085 = _5074 >= _5072.z;
                                }
                                else
                                {
                                    _5085 = _5077;
                                }
                                int _17086;
                                if (_5085)
                                {
                                    _17086 = (_4935.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5111 = _5076 >= _5074;
                                    bool _5119;
                                    if (_5111)
                                    {
                                        _5119 = _5076 >= _5072.z;
                                    }
                                    else
                                    {
                                        _5119 = _5111;
                                    }
                                    int _17088;
                                    if (_5119)
                                    {
                                        _17088 = (_4935.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17088 = (_4935.z > 0.0) ? 4 : 5;
                                    }
                                    _17086 = _17088;
                                }
                                float3 _17091;
                                float3 _17096;
                                if (_17086 == 0)
                                {
                                    _17096 = float3(0.0, -1.0, 0.0);
                                    _17091 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17092;
                                    float3 _17097;
                                    if (_17086 == 1)
                                    {
                                        _17097 = float3(0.0, -1.0, 0.0);
                                        _17092 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17093;
                                        float3 _17098;
                                        if (_17086 == 2)
                                        {
                                            _17098 = float3(0.0, 0.0, 1.0);
                                            _17093 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5183 = _17086 == 3;
                                            float3 _17094;
                                            if (_5183)
                                            {
                                                _17094 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17094 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17086 == 4));
                                            }
                                            _17098 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5183));
                                            _17093 = _17094;
                                        }
                                        _17097 = _17098;
                                        _17092 = _17093;
                                    }
                                    _17096 = _17097;
                                    _17091 = _17092;
                                }
                                float2 _4953 = float2(0.5) / _4884;
                                float2 _4956 = _4891 + _4953;
                                float2 _4962 = (_4891 + float2(0.03125)) - _4953;
                                float _4969 = _4707 * fast::clamp(1.0 - (_3468 * 0.00048828125), 0.0, 1.0);
                                int _17101;
                                if (_4969 > 0.300000011920928955078125)
                                {
                                    _17101 = 1;
                                }
                                else
                                {
                                    _17101 = (_4969 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4982 = max(1, (_328._m18 / _17101));
                                float _17103;
                                _17103 = 0.0;
                                float _5056;
                                for (int _17102 = 0; _17102 < _4982; _17103 = _5056, _17102++)
                                {
                                    float3 _5028 = _4935 + (((_17091 * ((_4091 * _2567[_17102].x) - (_4089 * _2567[_17102].y))) - (_17096 * ((_4089 * _2567[_17102].x) + (_4091 * _2567[_17102].y)))) * _4913);
                                    float3 _5200 = abs(_5028);
                                    float _5202 = _5200.x;
                                    float _5204 = _5200.y;
                                    bool _5205 = _5202 >= _5204;
                                    bool _5213;
                                    if (_5205)
                                    {
                                        _5213 = _5202 >= _5200.z;
                                    }
                                    else
                                    {
                                        _5213 = _5205;
                                    }
                                    float _17104;
                                    float _17109;
                                    float _17114;
                                    int _17119;
                                    if (_5213)
                                    {
                                        bool _5219 = _5028.x > 0.0;
                                        float _17105;
                                        if (_5219)
                                        {
                                            _17105 = -_5028.z;
                                        }
                                        else
                                        {
                                            _17105 = _5028.z;
                                        }
                                        _17119 = _5219 ? 0 : 1;
                                        _17114 = _5202;
                                        _17109 = -_5028.y;
                                        _17104 = _17105;
                                    }
                                    else
                                    {
                                        bool _5239 = _5204 >= _5202;
                                        bool _5247;
                                        if (_5239)
                                        {
                                            _5247 = _5204 >= _5200.z;
                                        }
                                        else
                                        {
                                            _5247 = _5239;
                                        }
                                        float _17106;
                                        float _17111;
                                        float _17116;
                                        int _17121;
                                        if (_5247)
                                        {
                                            bool _5253 = _5028.y > 0.0;
                                            float _17112;
                                            if (_5253)
                                            {
                                                _17112 = _5028.z;
                                            }
                                            else
                                            {
                                                _17112 = -_5028.z;
                                            }
                                            _17121 = _5253 ? 2 : 3;
                                            _17116 = _5204;
                                            _17111 = _17112;
                                            _17106 = _5028.x;
                                        }
                                        else
                                        {
                                            bool _5271 = _5028.z > 0.0;
                                            float _17108;
                                            if (_5271)
                                            {
                                                _17108 = _5028.x;
                                            }
                                            else
                                            {
                                                _17108 = -_5028.x;
                                            }
                                            _17121 = _5271 ? 4 : 5;
                                            _17116 = _5200.z;
                                            _17111 = -_5028.y;
                                            _17106 = _17108;
                                        }
                                        _17119 = _17121;
                                        _17114 = _17116;
                                        _17109 = _17111;
                                        _17104 = _17106;
                                    }
                                    float2 _5296 = (float2(_17104, _17109) / float2(2.0 * _17114)) + float2(0.5);
                                    _5296.y = 1.0 - _5296.y;
                                    float3 _5052 = float3(fast::clamp(_4891 + (_5296 * float2(0.03125)), _4956, _4962), _4941);
                                    float _17124;
                                    do
                                    {
                                        if (_17119 == 0)
                                        {
                                            _17124 = _2300.sample_compare(_2300Smplr, _5052.xy, _4941);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17119 == 1)
                                            {
                                                _17124 = _2311.sample_compare(_2311Smplr, _5052.xy, _4941);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17119 == 2)
                                                {
                                                    _17124 = _2322.sample_compare(_2322Smplr, _5052.xy, _4941);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17119 == 3)
                                                    {
                                                        _17124 = _2333.sample_compare(_2333Smplr, _5052.xy, _4941);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17119 == 4)
                                                        {
                                                            _17124 = _2344.sample_compare(_2344Smplr, _5052.xy, _4941);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17124 = _2351.sample_compare(_2351Smplr, _5052.xy, _4941);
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
                                    _5056 = _17103 + _17124;
                                }
                                _17141 = _17103 / float(_4982);
                                break;
                            } while(false);
                            if (_17141 <= 0.0)
                            {
                                _17236 = _16580;
                                _17235 = _16577;
                                break;
                            }
                            _17236 = _16580 + ((_4821 * _17083) * _17141);
                            _17235 = _16577 + (((_4821 * _17141) * _15079.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4721 + _3463), _16562)), _16561.w));
                            break;
                        } while(false);
                    }
                    _16579 = _16580;
                    _16576 = _16577;
                }
                else
                {
                    _16579 = float3(0.0);
                    _16576 = float3(0.0);
                }
                float3 _16575;
                float3 _16578;
                _16578 = _16579;
                _16575 = _16576;
                spvUnsafeArray<uint4, 4> _4372;
                float3 _17428;
                float3 _17429;
                for (int _16566 = 0; _16566 < _2980._m0; _16578 = _17429, _16575 = _17428, _16566++)
                {
                    _4372[0] = _2987._m0[0u];
                    _4372[1] = _2987._m0[1u];
                    _4372[2] = _2987._m0[2u];
                    _4372[3] = _2987._m0[3u];
                    if ((_4372[_16566 >> 7][(_16566 >> 5) & 3] & (1u << uint(_16566 & 31))) != 0u)
                    {
                        float3 _17055;
                        float3 _17056;
                        do
                        {
                            float3 _5422 = _2980._m1[_16566]._m0.xyz - _3458._m0;
                            float _5431 = fast::clamp(1.0 - (length(_5422) / _2980._m1[_16566]._m0.w), 0.0, 1.0);
                            if (_5431 <= 0.0)
                            {
                                _17056 = _16578;
                                _17055 = _16575;
                                break;
                            }
                            float3 _5445 = fast::normalize(_328._m2 * float4(_5422, 0.0)).xyz;
                            float _5460 = dot(_5445, _16562);
                            float _16903;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _16903 = abs(_5460);
                            }
                            else
                            {
                                _16903 = fast::max(0.0, _5460);
                            }
                            if ((_5431 * _16903) <= 0.0)
                            {
                                _17056 = _16578;
                                _17055 = _16575;
                                break;
                            }
                            float3 _5532 = (_2980._m1[_16566]._m1.xyz * _2980._m1[_16566]._m1.w) * _328._m13;
                            float3 _5545 = powr(fast::max(mix(float3(dot(_5532, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5532, float3(_328._m14)) * _5431, float3(0.0)), float3(2.2000000476837158203125));
                            float _16961;
                            do
                            {
                                if (_2980._m1[_16566]._m2.x < 0.0)
                                {
                                    _16961 = 1.0;
                                    break;
                                }
                                float2 _5608 = float2(int2(_2300.get_width(), _2300.get_height()));
                                float2 _5615 = _2980._m1[_16566]._m2 / _5608;
                                float3 _5625 = _3458._m0 - _2980._m1[_16566]._m0.xyz;
                                float _5637 = ((_2980._m1[_16566]._m0.w * 3.0) * (length(_5625) / _2980._m1[_16566]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5659 = (_3458._m0 + ((_3458._m1 * _5637) * (1.0 - fast::max(dot(_3458._m1, fast::normalize(-_5625)), 0.0)))) - _2980._m1[_16566]._m0.xyz;
                                float _5665 = length(_5659) / _2980._m1[_16566]._m0.w;
                                float3 _5796 = abs(_5659);
                                float _5798 = _5796.x;
                                float _5800 = _5796.y;
                                bool _5801 = _5798 >= _5800;
                                bool _5809;
                                if (_5801)
                                {
                                    _5809 = _5798 >= _5796.z;
                                }
                                else
                                {
                                    _5809 = _5801;
                                }
                                int _16906;
                                if (_5809)
                                {
                                    _16906 = (_5659.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5835 = _5800 >= _5798;
                                    bool _5843;
                                    if (_5835)
                                    {
                                        _5843 = _5800 >= _5796.z;
                                    }
                                    else
                                    {
                                        _5843 = _5835;
                                    }
                                    int _16908;
                                    if (_5843)
                                    {
                                        _16908 = (_5659.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16908 = (_5659.z > 0.0) ? 4 : 5;
                                    }
                                    _16906 = _16908;
                                }
                                float3 _16911;
                                float3 _16916;
                                if (_16906 == 0)
                                {
                                    _16916 = float3(0.0, -1.0, 0.0);
                                    _16911 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16912;
                                    float3 _16917;
                                    if (_16906 == 1)
                                    {
                                        _16917 = float3(0.0, -1.0, 0.0);
                                        _16912 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16913;
                                        float3 _16918;
                                        if (_16906 == 2)
                                        {
                                            _16918 = float3(0.0, 0.0, 1.0);
                                            _16913 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5907 = _16906 == 3;
                                            float3 _16914;
                                            if (_5907)
                                            {
                                                _16914 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16914 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16906 == 4));
                                            }
                                            _16918 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5907));
                                            _16913 = _16914;
                                        }
                                        _16917 = _16918;
                                        _16912 = _16913;
                                    }
                                    _16916 = _16917;
                                    _16911 = _16912;
                                }
                                float2 _5677 = float2(0.5) / _5608;
                                float2 _5680 = _5615 + _5677;
                                float2 _5686 = (_5615 + float2(0.03125)) - _5677;
                                float _5693 = _5431 * fast::clamp(1.0 - (_3468 * 0.00048828125), 0.0, 1.0);
                                int _16921;
                                if (_5693 > 0.300000011920928955078125)
                                {
                                    _16921 = 1;
                                }
                                else
                                {
                                    _16921 = (_5693 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5706 = max(1, (_328._m18 / _16921));
                                float _16923;
                                _16923 = 0.0;
                                float _5780;
                                for (int _16922 = 0; _16922 < _5706; _16923 = _5780, _16922++)
                                {
                                    float3 _5752 = _5659 + (((_16911 * ((_4091 * _2567[_16922].x) - (_4089 * _2567[_16922].y))) - (_16916 * ((_4089 * _2567[_16922].x) + (_4091 * _2567[_16922].y)))) * _5637);
                                    float3 _5924 = abs(_5752);
                                    float _5926 = _5924.x;
                                    float _5928 = _5924.y;
                                    bool _5929 = _5926 >= _5928;
                                    bool _5937;
                                    if (_5929)
                                    {
                                        _5937 = _5926 >= _5924.z;
                                    }
                                    else
                                    {
                                        _5937 = _5929;
                                    }
                                    float _16924;
                                    float _16929;
                                    float _16934;
                                    int _16939;
                                    if (_5937)
                                    {
                                        bool _5943 = _5752.x > 0.0;
                                        float _16925;
                                        if (_5943)
                                        {
                                            _16925 = -_5752.z;
                                        }
                                        else
                                        {
                                            _16925 = _5752.z;
                                        }
                                        _16939 = _5943 ? 0 : 1;
                                        _16934 = _5926;
                                        _16929 = -_5752.y;
                                        _16924 = _16925;
                                    }
                                    else
                                    {
                                        bool _5963 = _5928 >= _5926;
                                        bool _5971;
                                        if (_5963)
                                        {
                                            _5971 = _5928 >= _5924.z;
                                        }
                                        else
                                        {
                                            _5971 = _5963;
                                        }
                                        float _16926;
                                        float _16931;
                                        float _16936;
                                        int _16941;
                                        if (_5971)
                                        {
                                            bool _5977 = _5752.y > 0.0;
                                            float _16932;
                                            if (_5977)
                                            {
                                                _16932 = _5752.z;
                                            }
                                            else
                                            {
                                                _16932 = -_5752.z;
                                            }
                                            _16941 = _5977 ? 2 : 3;
                                            _16936 = _5928;
                                            _16931 = _16932;
                                            _16926 = _5752.x;
                                        }
                                        else
                                        {
                                            bool _5995 = _5752.z > 0.0;
                                            float _16928;
                                            if (_5995)
                                            {
                                                _16928 = _5752.x;
                                            }
                                            else
                                            {
                                                _16928 = -_5752.x;
                                            }
                                            _16941 = _5995 ? 4 : 5;
                                            _16936 = _5924.z;
                                            _16931 = -_5752.y;
                                            _16926 = _16928;
                                        }
                                        _16939 = _16941;
                                        _16934 = _16936;
                                        _16929 = _16931;
                                        _16924 = _16926;
                                    }
                                    float2 _6020 = (float2(_16924, _16929) / float2(2.0 * _16934)) + float2(0.5);
                                    _6020.y = 1.0 - _6020.y;
                                    float3 _5776 = float3(fast::clamp(_5615 + (_6020 * float2(0.03125)), _5680, _5686), _5665);
                                    float _16944;
                                    do
                                    {
                                        if (_16939 == 0)
                                        {
                                            _16944 = _2300.sample_compare(_2300Smplr, _5776.xy, _5665);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16939 == 1)
                                            {
                                                _16944 = _2311.sample_compare(_2311Smplr, _5776.xy, _5665);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16939 == 2)
                                                {
                                                    _16944 = _2322.sample_compare(_2322Smplr, _5776.xy, _5665);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16939 == 3)
                                                    {
                                                        _16944 = _2333.sample_compare(_2333Smplr, _5776.xy, _5665);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16939 == 4)
                                                        {
                                                            _16944 = _2344.sample_compare(_2344Smplr, _5776.xy, _5665);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16944 = _2351.sample_compare(_2351Smplr, _5776.xy, _5665);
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
                                    _5780 = _16923 + _16944;
                                }
                                _16961 = _16923 / float(_5706);
                                break;
                            } while(false);
                            if (_16961 <= 0.0)
                            {
                                _17056 = _16578;
                                _17055 = _16575;
                                break;
                            }
                            _17056 = _16578 + ((_5545 * _16903) * _16961);
                            _17055 = _16575 + (((_5545 * _16961) * _15079.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5445 + _3463), _16562)), _16561.w));
                            break;
                        } while(false);
                        _17429 = _17056;
                        _17428 = _17055;
                    }
                    else
                    {
                        _17429 = _16578;
                        _17428 = _16575;
                    }
                }
                float3 _16629;
                do
                {
                    float4 _6196 = _1405.sample(_1405Smplr, _3458._m7);
                    float3 _6204 = ((_6196.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6122 = length(_6204);
                    if (_6122 == 0.0)
                    {
                        _16629 = _16578;
                        break;
                    }
                    float _6148 = _6122 * ((dot(_3458._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6204)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6148 == 0.0)
                    {
                        _16629 = _16578;
                        break;
                    }
                    float3 _6164 = (_3458._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6219 = floor(_6164);
                    float3 _6222 = _6164 - _6219;
                    float3 _6230 = (_6222 * _6222) * (float3(3.0) - (_6222 * 2.0));
                    float3 _6304 = fract(_6219 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6313 = _6304 + float3(dot(_6304, _6304.yxz + float3(19.1900005340576171875)));
                    float _6315 = _6313.x;
                    float _6317 = _6313.y;
                    float _6320 = _6313.z;
                    float3 _6347 = fract((_6219 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6356 = _6347 + float3(dot(_6347, _6347.yxz + float3(19.1900005340576171875)));
                    float _6358 = _6356.x;
                    float _6360 = _6356.y;
                    float _6363 = _6356.z;
                    float _6244 = _6230.x;
                    float3 _6390 = fract((_6219 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6399 = _6390 + float3(dot(_6390, _6390.yxz + float3(19.1900005340576171875)));
                    float _6401 = _6399.x;
                    float _6403 = _6399.y;
                    float _6406 = _6399.z;
                    float3 _6433 = fract((_6219 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6442 = _6433 + float3(dot(_6433, _6433.yxz + float3(19.1900005340576171875)));
                    float _6444 = _6442.x;
                    float _6446 = _6442.y;
                    float _6449 = _6442.z;
                    float _6262 = _6230.z;
                    float3 _6476 = fract((_6219 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6485 = _6476 + float3(dot(_6476, _6476.yxz + float3(19.1900005340576171875)));
                    float _6487 = _6485.x;
                    float _6489 = _6485.y;
                    float _6492 = _6485.z;
                    float3 _6519 = fract((_6219 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6528 = _6519 + float3(dot(_6519, _6519.yxz + float3(19.1900005340576171875)));
                    float _6530 = _6528.x;
                    float _6532 = _6528.y;
                    float _6535 = _6528.z;
                    float3 _6562 = fract((_6219 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6571 = _6562 + float3(dot(_6562, _6562.yxz + float3(19.1900005340576171875)));
                    float _6573 = _6571.x;
                    float _6575 = _6571.y;
                    float _6578 = _6571.z;
                    float3 _6605 = fract((_6219 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6614 = _6605 + float3(dot(_6605, _6605.yxz + float3(19.1900005340576171875)));
                    float _6616 = _6614.x;
                    float _6618 = _6614.y;
                    float _6621 = _6614.z;
                    float _6299 = mix(mix(mix(dot(_6222, float3(-1.0) + (fract(float3((_6315 + _6317) * _6320, (_6315 + _6320) * _6317, (_6317 + _6320) * _6315)) * 2.0)), dot(_6222 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6358 + _6360) * _6363, (_6358 + _6363) * _6360, (_6360 + _6363) * _6358)) * 2.0)), _6244), mix(dot(_6222 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6401 + _6403) * _6406, (_6401 + _6406) * _6403, (_6403 + _6406) * _6401)) * 2.0)), dot(_6222 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6444 + _6446) * _6449, (_6444 + _6449) * _6446, (_6446 + _6449) * _6444)) * 2.0)), _6244), _6262), mix(mix(dot(_6222 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6487 + _6489) * _6492, (_6487 + _6492) * _6489, (_6489 + _6492) * _6487)) * 2.0)), dot(_6222 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6530 + _6532) * _6535, (_6530 + _6535) * _6532, (_6532 + _6535) * _6530)) * 2.0)), _6244), mix(dot(_6222 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6573 + _6575) * _6578, (_6573 + _6578) * _6575, (_6575 + _6578) * _6573)) * 2.0)), dot(_6222 - float3(1.0), float3(-1.0) + (fract(float3((_6616 + _6618) * _6621, (_6616 + _6621) * _6618, (_6618 + _6621) * _6616)) * 2.0)), _6244), _6262), _6230.y);
                    _16629 = _16578 + fast::max(float3(0.0), ((_4528 + _16578) * _6148) * fast::clamp(powr(1.019999980926513671875 - abs(_6299), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6666 = (_1003._m7 & 112) != int(0u);
                bool _6670 = (_1003._m7 & 8) != int(0u);
                bool _6673 = _1003._m14 != 0;
                float3 _16631;
                float3 _16632;
                _16632 = _16629;
                _16631 = _16575;
                float3 _17442;
                float3 _17443;
                float _17588;
                float _16818;
                for (int _16630 = 0; _16630 < _328._m27; _16818 = _17588, _16632 = _17443, _16631 = _17442, _16630++)
                {
                    float3 _6693 = fast::normalize(_328._m2 * float4(_328._m29[_16630]._m0.xyz, 0.0)).xyz;
                    float _6697 = dot(_6693, _16562);
                    float _16786;
                    if ((_6666 || _6670) || _6673)
                    {
                        _16786 = abs(_6697);
                    }
                    else
                    {
                        _16786 = fast::max(0.0, _6697);
                    }
                    if (_16786 <= 0.0)
                    {
                        _17588 = _16818;
                        _17443 = _16632;
                        _17442 = _16631;
                        continue;
                    }
                    float _16832;
                    if (_328._m29[_16630]._m5 > 0.0)
                    {
                        float _6812 = mix(1.0, _1755.sample(_1755Smplr, (((_3458._m0.xy + (_328._m41.xy * (_328._m41.z - _3458._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16630]._m5 * fast::clamp(1.0 - ((_3458._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6812 <= 0.0)
                        {
                            _17588 = _16818;
                            _17443 = _16632;
                            _17442 = _16631;
                            continue;
                        }
                        _16832 = _6812;
                    }
                    else
                    {
                        _16832 = 1.0;
                    }
                    float _16813;
                    do
                    {
                        if (_328._m29[_16630]._m3 == 0)
                        {
                            _16813 = 1.0;
                            break;
                        }
                        float2 _6864 = float2(1.0) / float2(int3(_1870.get_width(), _1870.get_height(), _1870.get_array_size()).xy);
                        bool _16805;
                        float _16814;
                        int _16789 = 0;
                        for (;;)
                        {
                            if (_16789 < _328._m29[_16630]._m3)
                            {
                                int _6947 = _16789 / 4;
                                int _6949 = spvSMod(_16789, 4);
                                float4 _6965 = _328._m29[_16630]._m7[_16789] * float4(_3458._m0 + (_4474 * _328._m29[_16630]._m2[_6947][_6949]), 1.0);
                                float _6968 = _6965.x * 0.5;
                                float _6969 = _6968 + 0.5;
                                float _6972 = _6965.y * 0.5;
                                float _6973 = 0.5 - _6972;
                                float _6975 = _6965.z;
                                float3 _6976 = float3(_6969, _6973, _6975);
                                float _6992 = _6864.x * 2.0;
                                float _6993 = fast::min(fast::min(_6969, _6973), fast::min(0.5 - _6968, _6972 + 0.5)) - _6992;
                                if ((isunordered(_6993, 0.0) || _6993 < 0.0))
                                {
                                    _16789++;
                                    continue;
                                }
                                float _7041 = float(_328._m29[_16630]._m4 + _16789);
                                int _16790;
                                float _16791;
                                _16791 = 0.0;
                                _16790 = -1;
                                float _16812;
                                for (; _16790 <= 1; _16791 = _16812, _16790++)
                                {
                                    _16812 = _16791;
                                    for (int _16810 = -1; _16810 <= 1; )
                                    {
                                        float4 _7068 = float4(_6976.xy + (float2(float(_16790), float(_16810)) * _6864), _7041, _6975);
                                        _16812 += _1870.sample_compare(_1870Smplr, _7068.xy, uint(rint(_7068.z)), _6975);
                                        _16810++;
                                        continue;
                                    }
                                }
                                float _7082 = _16791 * 0.111111111938953399658203125;
                                int _7013 = _16789 + 1;
                                bool _7019 = _328._m29[_16630]._m6 > 0.0;
                                float _16792;
                                if ((_7013 == _328._m29[_16630]._m3) && _7019)
                                {
                                    _16792 = mix(1.0, _7082, fast::clamp(_6993 / _328._m29[_16630]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16792 = _7082;
                                }
                                float _6889 = _6993 * 10.0;
                                bool _6891 = _6889 < 1.0;
                                bool _6898;
                                if (_6891)
                                {
                                    _6898 = _7013 < _328._m29[_16630]._m3;
                                }
                                else
                                {
                                    _6898 = _6891;
                                }
                                float _16802;
                                if (_6898)
                                {
                                    float4 _7107 = _328._m29[_16630]._m7[_7013] * float4(_3458._m0 + (_4474 * _328._m29[_16630]._m2[_7013 / 4][spvSMod(_7013, 4)]), 1.0);
                                    float _7110 = _7107.x * 0.5;
                                    float _7111 = _7110 + 0.5;
                                    float _7114 = _7107.y * 0.5;
                                    float _7115 = 0.5 - _7114;
                                    float _7117 = _7107.z;
                                    float3 _7118 = float3(_7111, _7115, _7117);
                                    float _7135 = fast::min(fast::min(_7111, _7115), fast::min(0.5 - _7110, _7114 + 0.5)) - _6992;
                                    float _16803;
                                    if (_7135 >= 0.0)
                                    {
                                        float _7183 = float(_328._m29[_16630]._m4 + _7013);
                                        int _16797;
                                        float _16798;
                                        _16798 = 0.0;
                                        _16797 = -1;
                                        float _16809;
                                        for (; _16797 <= 1; _16798 = _16809, _16797++)
                                        {
                                            _16809 = _16798;
                                            for (int _16807 = -1; _16807 <= 1; )
                                            {
                                                float4 _7210 = float4(_7118.xy + (float2(float(_16797), float(_16807)) * _6864), _7183, _7117);
                                                _16809 += _1870.sample_compare(_1870Smplr, _7210.xy, uint(rint(_7210.z)), _7117);
                                                _16807++;
                                                continue;
                                            }
                                        }
                                        float _7224 = _16798 * 0.111111111938953399658203125;
                                        float _16799;
                                        if (((_16789 + 2) == _328._m29[_16630]._m3) && _7019)
                                        {
                                            _16799 = mix(1.0, _7224, fast::clamp(_7135 / _328._m29[_16630]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16799 = _7224;
                                        }
                                        _16803 = mix(_16799, _16792, _6889);
                                    }
                                    else
                                    {
                                        float _16804;
                                        if (_7019)
                                        {
                                            _16804 = mix(1.0, _16792, _6889);
                                        }
                                        else
                                        {
                                            _16804 = _16792;
                                        }
                                        _16803 = _16804;
                                    }
                                    _16802 = _16803;
                                }
                                else
                                {
                                    _16802 = _16792;
                                }
                                _16814 = _16802;
                                _16805 = true;
                                break;
                            }
                            else
                            {
                                _16814 = _16818;
                                _16805 = false;
                                break;
                            }
                        }
                        if (_16805)
                        {
                            _16813 = _16814;
                            break;
                        }
                        _16813 = 1.0;
                        break;
                    } while(false);
                    float _6739 = _16832 * _16813;
                    if (_6739 <= 0.0)
                    {
                        _17588 = _16813;
                        _17443 = _16632;
                        _17442 = _16631;
                        continue;
                    }
                    float3 _7244 = (_328._m29[_16630]._m1.xyz * _328._m29[_16630]._m1.w) * _328._m13;
                    float3 _7257 = powr(fast::max(mix(float3(dot(_7244, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7244, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17588 = _16813;
                    _17443 = _16632 + ((_7257 * _16786) * _6739);
                    _17442 = _16631 + (((_7257 * _6739) * _15079.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6693 + _3463), _16562)), _16561.w));
                }
                _16639 = _16631;
                _16634 = _16632;
                _16633 = _4528;
            }
            else
            {
                _16639 = float3(0.0);
                _16634 = float3(0.0);
                _16633 = float3(0.0);
            }
            float3 _16648;
            float3 _16649;
            float3 _16650;
            if (_4077 > 0.0)
            {
                float3 _4115 = float3(_4077);
                bool _7309;
                if (_3478)
                {
                    _7309 = (_1003._m7 & 120) == 0;
                }
                else
                {
                    _7309 = _3478;
                }
                float3 _7312 = fast::normalize(_3458._m1);
                float3 _16636;
                _16636 = float3(0.0);
                float3 _17444;
                for (int _16635 = 0; _16635 < _328._m27; _16636 = _17444, _16635++)
                {
                    float _7325 = dot(_328._m29[_16635]._m0.xyz, _7312);
                    float _16764;
                    if (_7309)
                    {
                        _16764 = fast::max(0.0, _7325);
                    }
                    else
                    {
                        _16764 = abs(_7325);
                    }
                    if (_16764 <= 0.0)
                    {
                        _17444 = _16636;
                        continue;
                    }
                    float _16766;
                    if (_328._m29[_16635]._m5 > 0.0)
                    {
                        _16766 = mix(1.0, _1755.sample(_1755Smplr, (((_3458._m0.xy + (_328._m41.xy * (_328._m41.z - _3458._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16635]._m5 * fast::clamp(1.0 - ((_3458._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16766 = 1.0;
                    }
                    float _16779;
                    if (_16766 > 0.0)
                    {
                        float _16769;
                        do
                        {
                            int _7441 = _328._m29[_16635]._m3 - 1;
                            if (_7441 < 0)
                            {
                                _16769 = 1.0;
                                break;
                            }
                            float4 _7522 = _328._m29[_16635]._m7[_7441] * float4(_3458._m0 + (_7312 * _328._m29[_16635]._m2[_7441 / 4][spvSMod(_7441, 4)]), 1.0);
                            float _7525 = _7522.x * 0.5;
                            float _7526 = _7525 + 0.5;
                            float _7529 = _7522.y * 0.5;
                            float _7530 = 0.5 - _7529;
                            float _7532 = _7522.z;
                            float _7550 = fast::min(fast::min(_7526, _7530), fast::min(0.5 - _7525, _7529 + 0.5)) - ((float2(1.0) / float2(int3(_1870.get_width(), _1870.get_height(), _1870.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7550, 0.0) || _7550 < 0.0))
                            {
                                _16769 = 1.0;
                                break;
                            }
                            float4 _7477 = float4(_7526, _7530, float(_328._m29[_16635]._m4 + _7441), _7532);
                            float _7479 = _1870.sample_compare(_1870Smplr, _7477.xy, uint(rint(_7477.z)), _7532);
                            float _16768;
                            if (_328._m29[_16635]._m6 > 0.0)
                            {
                                _16768 = mix(1.0, _7479, fast::clamp(_7550 / _328._m29[_16635]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16768 = _7479;
                            }
                            _16769 = _16768;
                            break;
                        } while(false);
                        _16779 = _16766 * _16769;
                    }
                    else
                    {
                        _16779 = _16766;
                    }
                    float3 _7572 = (_328._m29[_16635]._m1.xyz * _328._m29[_16635]._m1.w) * _328._m13;
                    _17444 = _16636 + ((powr(fast::max(mix(float3(dot(_7572, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7572, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16764) * _16779);
                }
                _16650 = mix(_16633, _3458._m9, _4115);
                _16649 = mix(_16634, _3458._m10 + _16636, _4115);
                _16648 = _16639 * (1.0 - _4077);
            }
            else
            {
                _16650 = _16633;
                _16649 = _16634;
                _16648 = _16639;
            }
            bool _7611;
            float _16701;
            do
            {
                _7611 = _328._m42.x <= 0.0;
                if (_7611)
                {
                    _16701 = 1.0;
                    break;
                }
                float _16697;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16697 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16697 = gl_FragCoord.z;
                }
                float _7641 = (_328._m9.x * _328._m9.y) / ((_16697 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                int2 _7644 = int2(_1482.get_width(), _1482.get_height());
                float2 _7656 = ((gl_FragCoord.xy / float2(_328._m0.zw)) * float2(_7644)) - float2(0.5);
                int2 _7659 = int2(floor(_7656));
                float2 _7663 = _7656 - float2(_7659);
                float _7666 = (0.02999999932944774627685546875 * _7641) + 0.0500000007450580596923828125;
                float _16699;
                float _16700;
                _16700 = 0.0;
                _16699 = 0.0;
                for (int _16698 = 0; _16698 < 4; )
                {
                    int2 _7676 = int2(_16698 & 1, _16698 >> 1);
                    float4 _7686 = _1482.read(uint2(clamp(_7659 + _7676, int2(0), _7644 - int2(1))), 0);
                    float2 _7693 = mix(float2(1.0) - _7663, _7663, float2(_7676));
                    float _7699 = (_7686.y - _7641) / _7666;
                    float _7709 = 1.0 + (_7699 * _7699);
                    float _7715 = ((_7693.x * _7693.y) + 0.001000000047497451305389404296875) / (_7709 * _7709);
                    _16700 += _7715;
                    _16699 += (_7686.x * _7715);
                    _16698++;
                    continue;
                }
                _16701 = _16699 / _16700;
                break;
            } while(false);
            float4 _3613 = out.m_3452;
            float3 _7754 = powr(fast::max((powr(fast::max(_3613.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16650 * (1.0 - (in.m_3397 * _328._m16))) * _16701) + _16649)) + _16648, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3452.x = _7754.x;
            out.m_3452.y = _7754.y;
            out.m_3452.z = _7754.z;
            float4 _3626 = out.m_3452;
            float _7762 = _328._m6.w * _328._m34;
            float3 _7836 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7837 = -_7836;
            float _7789 = _7837.z;
            float _7793 = fast::min(_7789, _3458._m0.z);
            float _7797 = fast::max(_7789, _3458._m0.z);
            float _7800 = _7797 - _7793;
            float _16750;
            if (_7800 > 1.0)
            {
                _16750 = ((fast::min(_7797, _328._m35) - fast::min(_7793, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7793, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7797, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7800;
            }
            else
            {
                _16750 = exp((-fast::max((0.5 * (_7793 + _7797)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3639 = mix(_3626.xyz, _328._m6.xyz, float3(_7762 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3468 * mix(_16750, 1.0, _328._m36))));
            out.m_3452.x = _3639.x;
            out.m_3452.y = _3639.y;
            out.m_3452.z = _3639.z;
            if (_328._m42.z > 0.0)
            {
                float _16755;
                do
                {
                    if (_7611)
                    {
                        _16755 = 1.0;
                        break;
                    }
                    float _16751;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16751 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16751 = gl_FragCoord.z;
                    }
                    float _7961 = (_328._m9.x * _328._m9.y) / ((_16751 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    int2 _7964 = int2(_1482.get_width(), _1482.get_height());
                    float2 _7976 = ((gl_FragCoord.xy / float2(_328._m0.zw)) * float2(_7964)) - float2(0.5);
                    int2 _7979 = int2(floor(_7976));
                    float2 _7983 = _7976 - float2(_7979);
                    float _7986 = (0.02999999932944774627685546875 * _7961) + 0.0500000007450580596923828125;
                    float _16753;
                    float _16754;
                    _16754 = 0.0;
                    _16753 = 0.0;
                    for (int _16752 = 0; _16752 < 4; )
                    {
                        int2 _7996 = int2(_16752 & 1, _16752 >> 1);
                        float4 _8006 = _1482.read(uint2(clamp(_7979 + _7996, int2(0), _7964 - int2(1))), 0);
                        float2 _8013 = mix(float2(1.0) - _7983, _7983, float2(_7996));
                        float _8019 = (_8006.y - _7961) / _7986;
                        float _8029 = 1.0 + (_8019 * _8019);
                        float _8035 = ((_8013.x * _8013.y) + 0.001000000047497451305389404296875) / (_8029 * _8029);
                        _16754 += _8035;
                        _16753 += (_8006.x * _8035);
                        _16752++;
                        continue;
                    }
                    _16755 = _16753 / _16754;
                    break;
                } while(false);
                out.m_3452.x = _16755;
                out.m_3452.y = _16755;
                out.m_3452.z = _16755;
            }
            float _16760;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16760 = 0.0;
                    break;
                }
                float _16756;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16756 = 0.0;
                        break;
                    }
                    _16756 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7837, _3458._m0));
                    break;
                } while(false);
                float _16759;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16759 = 0.0;
                        break;
                    }
                    float _16758;
                    _16758 = 0.0;
                    for (int _16757 = 0; _16757 < 16; )
                    {
                        float2 _8152 = mix(_7837.xy, _3458._m0.xy, float2((float(_16757) + 0.5) * 0.0625));
                        float2 _8163 = fast::min(_8152 - _328._m8.xy, _328._m8.zw - _8152);
                        _16758 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8163.x, _8163.y)));
                        _16757++;
                        continue;
                    }
                    _16759 = 1.0 - exp(-(((_16758 * 0.375) * distance(_7837.xy, _3458._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16760 = _328._m6.w * fast::max(_16756, _16759);
                break;
            } while(false);
            if (_16760 > 0.0)
            {
                float4 _3668 = out.m_3452;
                float3 _8203 = fast::normalize(_3458._m0 + _7836);
                float4 _8237 = _901.sample(_901Smplr, float3(-_8203.x, _8203.yz));
                float _8260 = fast::max(dot(_8203, _328._m31.xyz), 0.0);
                float _8264 = 1.0 - abs(_8203.z);
                float _16762;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16762 = 0.0;
                        break;
                    }
                    float3 _8319 = fast::normalize(_8203);
                    float _8321 = _8319.z;
                    float _16761;
                    if (_8321 > 0.0)
                    {
                        _16761 = fast::clamp((fast::max(_328._m35 - _7789, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7789, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8321 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16761 = 1.0;
                    }
                    _16762 = (_7762 * (1.0 - smoothstep(0.0, _328._m7.z, _8321))) * mix(_16761, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3676 = mix(_3668.xyz, mix((_8237.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8260 * _8260) * _8260) * _8260) * _8264) * _8264) + (0.5 * powr(_8260, 64.0)))), _328._m6.xyz, float3(fast::max(_16762, _328._m6.w * _328._m30.w))), float3(_16760));
                out.m_3452.x = _3676.x;
                out.m_3452.y = _3676.y;
                out.m_3452.z = _3676.z;
            }
        }
        else
        {
            float4 _15641;
            if ((_1003._m14 & 33554432) == 33554432)
            {
                float3 _8451 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8452 = -_8451;
                float3 _8407 = fast::normalize(_3458._m0 + _8451);
                float3 _8412 = faceforward(fast::normalize(_3458._m1), _8407, _3458._m1);
                float _8417 = fast::clamp(1.0 + dot(_8412, _8407), 0.0, 1.0);
                float3 _8420 = reflect(_8407, _8412);
                float4 _8468 = _901.sample(_901Smplr, float3(-_8420.x, _8420.yz));
                float _8491 = fast::max(dot(_8420, _328._m31.xyz), 0.0);
                float _8495 = 1.0 - abs(_8420.z);
                float _15640;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15640 = 0.0;
                        break;
                    }
                    float3 _8550 = fast::normalize(_8420);
                    float _8552 = _8550.z;
                    float _15639;
                    if (_8552 > 0.0)
                    {
                        float _8556 = _8452.z;
                        _15639 = fast::clamp((fast::max(_328._m35 - _8556, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8556, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8552 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15639 = 1.0;
                    }
                    _15640 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8552))) * mix(_15639, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8479 = mix((_8468.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8491 * _8491) * _8491) * _8491) * _8495) * _8495) + (0.5 * powr(_8491, 64.0)))), _328._m6.xyz, float3(fast::max(_15640, _328._m6.w * _328._m30.w)));
                _15641 = float4(_8479, mix(0.07999999821186065673828125, 1.0, (((_8417 * _8417) * _8417) * _8417) * _8417)) * _3458._m8;
            }
            else
            {
                float4 _15638;
                do
                {
                    if ((_1003._m14 & 2048) == 2048)
                    {
                        _15638 = mix(_1118.sample(_1118Smplr, _3458._m6), _1122.sample(_1122Smplr, _3458._m6), float4(_1003._m21));
                        break;
                    }
                    _15638 = _1118.sample(_1118Smplr, _3458._m6);
                    break;
                } while(false);
                _15641 = _15638 * _3458._m8;
            }
            float4 _15644;
            if (_328._m26 == 2)
            {
                float3 _15642;
                do
                {
                    int3 _8714 = clamp(int3(floor(((_3458._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8741 = (((((_8714.z * int(_328._m5._m3.y)) + _8714.y) * int(_328._m5._m3.x)) + _8714.x) * 2) + 1;
                    if (_1331._m0[_8741] < 3)
                    {
                        _15642 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_8741] < 6)
                        {
                            _15642 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_8741] < 9)
                            {
                                _15642 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15642 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8663 = _15642 * (0.5 + dot(_15641.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15340 = _15641;
                _15340.x = _8663.x;
                _15340.y = _8663.y;
                _15340.z = _8663.z;
                _15644 = _15340;
            }
            else
            {
                _15644 = _15641;
            }
            out.m_3452 = _15644;
            if ((_1003._m14 & 65536) == 65536)
            {
                float _8783 = fast::clamp((_3468 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15844;
                float3 _15845;
                float3 _15850;
                if (_8783 < 1.0)
                {
                    float4 _15772;
                    float3 _15773;
                    if ((_1003._m14 & 131072) == 131072)
                    {
                        _15773 = fast::normalize(_3458._m3);
                        _15772 = float4(_15644.xyz, powr(1.0 + _1003._m11, 4.0));
                    }
                    else
                    {
                        float3 _8915 = float3(_3458._m6, 1.0);
                        float3 _8926 = float3(_1003._m9, _1003._m9, 1.0);
                        float3 _8950 = float3(_3458._m6, 2.0);
                        float4 _8951 = _978.sample(_978Smplr, _8950.xy, uint(rint(_8950.z)));
                        float2 _8983;
                        _8983.x = _978.calculate_clamped_lod(_978Smplr, _3458._m6);
                        _8983.y = _978.calculate_unclamped_lod(_978Smplr, _3458._m6);
                        float _9005 = powr(1.0 + (_1003._m11 * _8951.w), 4.0);
                        _15773 = fast::normalize(float3x3(_3458._m4, _3458._m5, _3458._m3) * (((_978.sample(_978Smplr, _8915.xy, uint(rint(_8915.z))).xyz * 2.0) - float3(1.0)) * _8926));
                        _15772 = float4(_8951.xyz * _1003._m10, _9005 * fast::min(1.0 / (1.0 + (_9005 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8915.xy, uint(rint(_8915.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8926), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9005 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8915.xy, uint(rint(_8915.z)), level(fast::max(1.0, _8983.x))).xyz * 2.0) - float3(1.0)) * _8926), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9057 = powr(fast::max(_15772.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15355;
                    _15355.x = _9057.x;
                    _15355.y = _9057.y;
                    _15355.z = _9057.z;
                    float _9065 = fract(sin(dot(_3458._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8795 = sin(_9065);
                    float _8797 = cos(_9065);
                    float3 _9180 = fast::normalize(_3458._m1);
                    float _9201 = 0.5 * _9180.z;
                    float4 _9239 = _1420.sample(_1420Smplr, _3458._m7);
                    float4 _9246 = _1420.sample(_1420Smplr, _3458._m7);
                    float _9211 = fast::max(0.25, _9239.y) * (1.0 - (_9246.x * _328._m16));
                    float3 _15775;
                    _15775 = float3(0.0);
                    for (int _15774 = 0; _15774 < _328._m27; )
                    {
                        float3 _9299 = (_328._m29[_15774]._m1.xyz * _328._m29[_15774]._m1.w) * _328._m13;
                        _15775 += (powr(fast::max(mix(float3(dot(_9299, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9299, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15774]._m0.z, 0.0));
                        _15774++;
                        continue;
                    }
                    float3 _9234 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9180, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9211, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9201)) + (((_15775 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9211), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9201));
                    float3 _15787;
                    float3 _15790;
                    if (_328._m23 == 0)
                    {
                        int3 _9340 = clamp(int3(floor(((_3458._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9361 = ((((_9340.z * int(_328._m5._m3.y)) + _9340.y) * int(_328._m5._m3.x)) + _9340.x) * 2;
                        int _9367 = _9361 + 1;
                        float3 _15788;
                        float3 _15791;
                        _15791 = float3(0.0);
                        _15788 = float3(0.0);
                        float3 _16462;
                        float3 _16463;
                        for (int _15776 = 0; _15776 < _1331._m0[_9367]; _15791 = _16463, _15788 = _16462, _15776++)
                        {
                            int _9110 = _1331._m0[_9361] + _15776;
                            do
                            {
                                float3 _9404 = _2950._m1[_1348._m0[_9110]]._m0.xyz - _3458._m0;
                                float _9413 = fast::clamp(1.0 - (length(_9404) / _2950._m1[_1348._m0[_9110]]._m0.w), 0.0, 1.0);
                                if (_9413 <= 0.0)
                                {
                                    _16463 = _15791;
                                    _16462 = _15788;
                                    break;
                                }
                                float3 _9427 = fast::normalize(_328._m2 * float4(_9404, 0.0)).xyz;
                                float _9442 = dot(_9427, _15773);
                                float _16310;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16310 = abs(_9442);
                                }
                                else
                                {
                                    _16310 = fast::max(0.0, _9442);
                                }
                                if ((_9413 * _16310) <= 0.0)
                                {
                                    _16463 = _15791;
                                    _16462 = _15788;
                                    break;
                                }
                                float3 _9514 = (_2950._m1[_1348._m0[_9110]]._m1.xyz * _2950._m1[_1348._m0[_9110]]._m1.w) * _328._m13;
                                float3 _9527 = powr(fast::max(mix(float3(dot(_9514, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9514, float3(_328._m14)) * _9413, float3(0.0)), float3(2.2000000476837158203125));
                                float _16368;
                                do
                                {
                                    if (_2950._m1[_1348._m0[_9110]]._m2.x < 0.0)
                                    {
                                        _16368 = 1.0;
                                        break;
                                    }
                                    float2 _9590 = float2(int2(_2300.get_width(), _2300.get_height()));
                                    float2 _9597 = _2950._m1[_1348._m0[_9110]]._m2 / _9590;
                                    float3 _9607 = _3458._m0 - _2950._m1[_1348._m0[_9110]]._m0.xyz;
                                    float _9619 = ((_2950._m1[_1348._m0[_9110]]._m0.w * 3.0) * (length(_9607) / _2950._m1[_1348._m0[_9110]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9641 = (_3458._m0 + ((_3458._m1 * _9619) * (1.0 - fast::max(dot(_3458._m1, fast::normalize(-_9607)), 0.0)))) - _2950._m1[_1348._m0[_9110]]._m0.xyz;
                                    float _9647 = length(_9641) / _2950._m1[_1348._m0[_9110]]._m0.w;
                                    float3 _9778 = abs(_9641);
                                    float _9780 = _9778.x;
                                    float _9782 = _9778.y;
                                    bool _9783 = _9780 >= _9782;
                                    bool _9791;
                                    if (_9783)
                                    {
                                        _9791 = _9780 >= _9778.z;
                                    }
                                    else
                                    {
                                        _9791 = _9783;
                                    }
                                    int _16313;
                                    if (_9791)
                                    {
                                        _16313 = (_9641.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9817 = _9782 >= _9780;
                                        bool _9825;
                                        if (_9817)
                                        {
                                            _9825 = _9782 >= _9778.z;
                                        }
                                        else
                                        {
                                            _9825 = _9817;
                                        }
                                        int _16315;
                                        if (_9825)
                                        {
                                            _16315 = (_9641.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16315 = (_9641.z > 0.0) ? 4 : 5;
                                        }
                                        _16313 = _16315;
                                    }
                                    float3 _16318;
                                    float3 _16323;
                                    if (_16313 == 0)
                                    {
                                        _16323 = float3(0.0, -1.0, 0.0);
                                        _16318 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16319;
                                        float3 _16324;
                                        if (_16313 == 1)
                                        {
                                            _16324 = float3(0.0, -1.0, 0.0);
                                            _16319 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16320;
                                            float3 _16325;
                                            if (_16313 == 2)
                                            {
                                                _16325 = float3(0.0, 0.0, 1.0);
                                                _16320 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9889 = _16313 == 3;
                                                float3 _16321;
                                                if (_9889)
                                                {
                                                    _16321 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16321 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16313 == 4));
                                                }
                                                _16325 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9889));
                                                _16320 = _16321;
                                            }
                                            _16324 = _16325;
                                            _16319 = _16320;
                                        }
                                        _16323 = _16324;
                                        _16318 = _16319;
                                    }
                                    float2 _9659 = float2(0.5) / _9590;
                                    float2 _9662 = _9597 + _9659;
                                    float2 _9668 = (_9597 + float2(0.03125)) - _9659;
                                    float _9675 = _9413 * fast::clamp(1.0 - (_3468 * 0.00048828125), 0.0, 1.0);
                                    int _16328;
                                    if (_9675 > 0.300000011920928955078125)
                                    {
                                        _16328 = 1;
                                    }
                                    else
                                    {
                                        _16328 = (_9675 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9688 = max(1, (_328._m18 / _16328));
                                    float _16330;
                                    _16330 = 0.0;
                                    float _9762;
                                    for (int _16329 = 0; _16329 < _9688; _16330 = _9762, _16329++)
                                    {
                                        float3 _9734 = _9641 + (((_16318 * ((_8797 * _2567[_16329].x) - (_8795 * _2567[_16329].y))) - (_16323 * ((_8795 * _2567[_16329].x) + (_8797 * _2567[_16329].y)))) * _9619);
                                        float3 _9906 = abs(_9734);
                                        float _9908 = _9906.x;
                                        float _9910 = _9906.y;
                                        bool _9911 = _9908 >= _9910;
                                        bool _9919;
                                        if (_9911)
                                        {
                                            _9919 = _9908 >= _9906.z;
                                        }
                                        else
                                        {
                                            _9919 = _9911;
                                        }
                                        float _16331;
                                        float _16336;
                                        float _16341;
                                        int _16346;
                                        if (_9919)
                                        {
                                            bool _9925 = _9734.x > 0.0;
                                            float _16332;
                                            if (_9925)
                                            {
                                                _16332 = -_9734.z;
                                            }
                                            else
                                            {
                                                _16332 = _9734.z;
                                            }
                                            _16346 = _9925 ? 0 : 1;
                                            _16341 = _9908;
                                            _16336 = -_9734.y;
                                            _16331 = _16332;
                                        }
                                        else
                                        {
                                            bool _9945 = _9910 >= _9908;
                                            bool _9953;
                                            if (_9945)
                                            {
                                                _9953 = _9910 >= _9906.z;
                                            }
                                            else
                                            {
                                                _9953 = _9945;
                                            }
                                            float _16333;
                                            float _16338;
                                            float _16343;
                                            int _16348;
                                            if (_9953)
                                            {
                                                bool _9959 = _9734.y > 0.0;
                                                float _16339;
                                                if (_9959)
                                                {
                                                    _16339 = _9734.z;
                                                }
                                                else
                                                {
                                                    _16339 = -_9734.z;
                                                }
                                                _16348 = _9959 ? 2 : 3;
                                                _16343 = _9910;
                                                _16338 = _16339;
                                                _16333 = _9734.x;
                                            }
                                            else
                                            {
                                                bool _9977 = _9734.z > 0.0;
                                                float _16335;
                                                if (_9977)
                                                {
                                                    _16335 = _9734.x;
                                                }
                                                else
                                                {
                                                    _16335 = -_9734.x;
                                                }
                                                _16348 = _9977 ? 4 : 5;
                                                _16343 = _9906.z;
                                                _16338 = -_9734.y;
                                                _16333 = _16335;
                                            }
                                            _16346 = _16348;
                                            _16341 = _16343;
                                            _16336 = _16338;
                                            _16331 = _16333;
                                        }
                                        float2 _10002 = (float2(_16331, _16336) / float2(2.0 * _16341)) + float2(0.5);
                                        _10002.y = 1.0 - _10002.y;
                                        float3 _9758 = float3(fast::clamp(_9597 + (_10002 * float2(0.03125)), _9662, _9668), _9647);
                                        float _16351;
                                        do
                                        {
                                            if (_16346 == 0)
                                            {
                                                _16351 = _2300.sample_compare(_2300Smplr, _9758.xy, _9647);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16346 == 1)
                                                {
                                                    _16351 = _2311.sample_compare(_2311Smplr, _9758.xy, _9647);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16346 == 2)
                                                    {
                                                        _16351 = _2322.sample_compare(_2322Smplr, _9758.xy, _9647);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16346 == 3)
                                                        {
                                                            _16351 = _2333.sample_compare(_2333Smplr, _9758.xy, _9647);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16346 == 4)
                                                            {
                                                                _16351 = _2344.sample_compare(_2344Smplr, _9758.xy, _9647);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16351 = _2351.sample_compare(_2351Smplr, _9758.xy, _9647);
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
                                        _9762 = _16330 + _16351;
                                    }
                                    _16368 = _16330 / float(_9688);
                                    break;
                                } while(false);
                                if (_16368 <= 0.0)
                                {
                                    _16463 = _15791;
                                    _16462 = _15788;
                                    break;
                                }
                                _16463 = _15791 + ((_9527 * _16310) * _16368);
                                _16462 = _15788 + (((_9527 * _16368) * _15355.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9427 + _3463), _15773)), _15772.w));
                                break;
                            } while(false);
                        }
                        _15790 = _15791;
                        _15787 = _15788;
                    }
                    else
                    {
                        _15790 = float3(0.0);
                        _15787 = float3(0.0);
                    }
                    float3 _15786;
                    float3 _15789;
                    _15789 = _15790;
                    _15786 = _15787;
                    spvUnsafeArray<uint4, 4> _9078;
                    float3 _17264;
                    float3 _17265;
                    for (int _15777 = 0; _15777 < _2980._m0; _15789 = _17265, _15786 = _17264, _15777++)
                    {
                        _9078[0] = _2987._m0[0u];
                        _9078[1] = _2987._m0[1u];
                        _9078[2] = _2987._m0[2u];
                        _9078[3] = _2987._m0[3u];
                        if ((_9078[_15777 >> 7][(_15777 >> 5) & 3] & (1u << uint(_15777 & 31))) != 0u)
                        {
                            float3 _16282;
                            float3 _16283;
                            do
                            {
                                float3 _10128 = _2980._m1[_15777]._m0.xyz - _3458._m0;
                                float _10137 = fast::clamp(1.0 - (length(_10128) / _2980._m1[_15777]._m0.w), 0.0, 1.0);
                                if (_10137 <= 0.0)
                                {
                                    _16283 = _15789;
                                    _16282 = _15786;
                                    break;
                                }
                                float3 _10151 = fast::normalize(_328._m2 * float4(_10128, 0.0)).xyz;
                                float _10166 = dot(_10151, _15773);
                                float _16130;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16130 = abs(_10166);
                                }
                                else
                                {
                                    _16130 = fast::max(0.0, _10166);
                                }
                                if ((_10137 * _16130) <= 0.0)
                                {
                                    _16283 = _15789;
                                    _16282 = _15786;
                                    break;
                                }
                                float3 _10238 = (_2980._m1[_15777]._m1.xyz * _2980._m1[_15777]._m1.w) * _328._m13;
                                float3 _10251 = powr(fast::max(mix(float3(dot(_10238, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10238, float3(_328._m14)) * _10137, float3(0.0)), float3(2.2000000476837158203125));
                                float _16188;
                                do
                                {
                                    if (_2980._m1[_15777]._m2.x < 0.0)
                                    {
                                        _16188 = 1.0;
                                        break;
                                    }
                                    float2 _10314 = float2(int2(_2300.get_width(), _2300.get_height()));
                                    float2 _10321 = _2980._m1[_15777]._m2 / _10314;
                                    float3 _10331 = _3458._m0 - _2980._m1[_15777]._m0.xyz;
                                    float _10343 = ((_2980._m1[_15777]._m0.w * 3.0) * (length(_10331) / _2980._m1[_15777]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10365 = (_3458._m0 + ((_3458._m1 * _10343) * (1.0 - fast::max(dot(_3458._m1, fast::normalize(-_10331)), 0.0)))) - _2980._m1[_15777]._m0.xyz;
                                    float _10371 = length(_10365) / _2980._m1[_15777]._m0.w;
                                    float3 _10502 = abs(_10365);
                                    float _10504 = _10502.x;
                                    float _10506 = _10502.y;
                                    bool _10507 = _10504 >= _10506;
                                    bool _10515;
                                    if (_10507)
                                    {
                                        _10515 = _10504 >= _10502.z;
                                    }
                                    else
                                    {
                                        _10515 = _10507;
                                    }
                                    int _16133;
                                    if (_10515)
                                    {
                                        _16133 = (_10365.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10541 = _10506 >= _10504;
                                        bool _10549;
                                        if (_10541)
                                        {
                                            _10549 = _10506 >= _10502.z;
                                        }
                                        else
                                        {
                                            _10549 = _10541;
                                        }
                                        int _16135;
                                        if (_10549)
                                        {
                                            _16135 = (_10365.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16135 = (_10365.z > 0.0) ? 4 : 5;
                                        }
                                        _16133 = _16135;
                                    }
                                    float3 _16138;
                                    float3 _16143;
                                    if (_16133 == 0)
                                    {
                                        _16143 = float3(0.0, -1.0, 0.0);
                                        _16138 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16139;
                                        float3 _16144;
                                        if (_16133 == 1)
                                        {
                                            _16144 = float3(0.0, -1.0, 0.0);
                                            _16139 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16140;
                                            float3 _16145;
                                            if (_16133 == 2)
                                            {
                                                _16145 = float3(0.0, 0.0, 1.0);
                                                _16140 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10613 = _16133 == 3;
                                                float3 _16141;
                                                if (_10613)
                                                {
                                                    _16141 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16141 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16133 == 4));
                                                }
                                                _16145 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10613));
                                                _16140 = _16141;
                                            }
                                            _16144 = _16145;
                                            _16139 = _16140;
                                        }
                                        _16143 = _16144;
                                        _16138 = _16139;
                                    }
                                    float2 _10383 = float2(0.5) / _10314;
                                    float2 _10386 = _10321 + _10383;
                                    float2 _10392 = (_10321 + float2(0.03125)) - _10383;
                                    float _10399 = _10137 * fast::clamp(1.0 - (_3468 * 0.00048828125), 0.0, 1.0);
                                    int _16148;
                                    if (_10399 > 0.300000011920928955078125)
                                    {
                                        _16148 = 1;
                                    }
                                    else
                                    {
                                        _16148 = (_10399 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10412 = max(1, (_328._m18 / _16148));
                                    float _16150;
                                    _16150 = 0.0;
                                    float _10486;
                                    for (int _16149 = 0; _16149 < _10412; _16150 = _10486, _16149++)
                                    {
                                        float3 _10458 = _10365 + (((_16138 * ((_8797 * _2567[_16149].x) - (_8795 * _2567[_16149].y))) - (_16143 * ((_8795 * _2567[_16149].x) + (_8797 * _2567[_16149].y)))) * _10343);
                                        float3 _10630 = abs(_10458);
                                        float _10632 = _10630.x;
                                        float _10634 = _10630.y;
                                        bool _10635 = _10632 >= _10634;
                                        bool _10643;
                                        if (_10635)
                                        {
                                            _10643 = _10632 >= _10630.z;
                                        }
                                        else
                                        {
                                            _10643 = _10635;
                                        }
                                        float _16151;
                                        float _16156;
                                        float _16161;
                                        int _16166;
                                        if (_10643)
                                        {
                                            bool _10649 = _10458.x > 0.0;
                                            float _16152;
                                            if (_10649)
                                            {
                                                _16152 = -_10458.z;
                                            }
                                            else
                                            {
                                                _16152 = _10458.z;
                                            }
                                            _16166 = _10649 ? 0 : 1;
                                            _16161 = _10632;
                                            _16156 = -_10458.y;
                                            _16151 = _16152;
                                        }
                                        else
                                        {
                                            bool _10669 = _10634 >= _10632;
                                            bool _10677;
                                            if (_10669)
                                            {
                                                _10677 = _10634 >= _10630.z;
                                            }
                                            else
                                            {
                                                _10677 = _10669;
                                            }
                                            float _16153;
                                            float _16158;
                                            float _16163;
                                            int _16168;
                                            if (_10677)
                                            {
                                                bool _10683 = _10458.y > 0.0;
                                                float _16159;
                                                if (_10683)
                                                {
                                                    _16159 = _10458.z;
                                                }
                                                else
                                                {
                                                    _16159 = -_10458.z;
                                                }
                                                _16168 = _10683 ? 2 : 3;
                                                _16163 = _10634;
                                                _16158 = _16159;
                                                _16153 = _10458.x;
                                            }
                                            else
                                            {
                                                bool _10701 = _10458.z > 0.0;
                                                float _16155;
                                                if (_10701)
                                                {
                                                    _16155 = _10458.x;
                                                }
                                                else
                                                {
                                                    _16155 = -_10458.x;
                                                }
                                                _16168 = _10701 ? 4 : 5;
                                                _16163 = _10630.z;
                                                _16158 = -_10458.y;
                                                _16153 = _16155;
                                            }
                                            _16166 = _16168;
                                            _16161 = _16163;
                                            _16156 = _16158;
                                            _16151 = _16153;
                                        }
                                        float2 _10726 = (float2(_16151, _16156) / float2(2.0 * _16161)) + float2(0.5);
                                        _10726.y = 1.0 - _10726.y;
                                        float3 _10482 = float3(fast::clamp(_10321 + (_10726 * float2(0.03125)), _10386, _10392), _10371);
                                        float _16171;
                                        do
                                        {
                                            if (_16166 == 0)
                                            {
                                                _16171 = _2300.sample_compare(_2300Smplr, _10482.xy, _10371);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16166 == 1)
                                                {
                                                    _16171 = _2311.sample_compare(_2311Smplr, _10482.xy, _10371);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16166 == 2)
                                                    {
                                                        _16171 = _2322.sample_compare(_2322Smplr, _10482.xy, _10371);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16166 == 3)
                                                        {
                                                            _16171 = _2333.sample_compare(_2333Smplr, _10482.xy, _10371);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16166 == 4)
                                                            {
                                                                _16171 = _2344.sample_compare(_2344Smplr, _10482.xy, _10371);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16171 = _2351.sample_compare(_2351Smplr, _10482.xy, _10371);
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
                                        _10486 = _16150 + _16171;
                                    }
                                    _16188 = _16150 / float(_10412);
                                    break;
                                } while(false);
                                if (_16188 <= 0.0)
                                {
                                    _16283 = _15789;
                                    _16282 = _15786;
                                    break;
                                }
                                _16283 = _15789 + ((_10251 * _16130) * _16188);
                                _16282 = _15786 + (((_10251 * _16188) * _15355.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10151 + _3463), _15773)), _15772.w));
                                break;
                            } while(false);
                            _17265 = _16283;
                            _17264 = _16282;
                        }
                        else
                        {
                            _17265 = _15789;
                            _17264 = _15786;
                        }
                    }
                    float3 _15840;
                    do
                    {
                        float4 _10902 = _1405.sample(_1405Smplr, _3458._m7);
                        float3 _10910 = ((_10902.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10828 = length(_10910);
                        if (_10828 == 0.0)
                        {
                            _15840 = _15789;
                            break;
                        }
                        float _10854 = _10828 * ((dot(_3458._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10910)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10854 == 0.0)
                        {
                            _15840 = _15789;
                            break;
                        }
                        float3 _10870 = (_3458._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10925 = floor(_10870);
                        float3 _10928 = _10870 - _10925;
                        float3 _10936 = (_10928 * _10928) * (float3(3.0) - (_10928 * 2.0));
                        float3 _11010 = fract(_10925 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11019 = _11010 + float3(dot(_11010, _11010.yxz + float3(19.1900005340576171875)));
                        float _11021 = _11019.x;
                        float _11023 = _11019.y;
                        float _11026 = _11019.z;
                        float3 _11053 = fract((_10925 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11062 = _11053 + float3(dot(_11053, _11053.yxz + float3(19.1900005340576171875)));
                        float _11064 = _11062.x;
                        float _11066 = _11062.y;
                        float _11069 = _11062.z;
                        float _10950 = _10936.x;
                        float3 _11096 = fract((_10925 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11105 = _11096 + float3(dot(_11096, _11096.yxz + float3(19.1900005340576171875)));
                        float _11107 = _11105.x;
                        float _11109 = _11105.y;
                        float _11112 = _11105.z;
                        float3 _11139 = fract((_10925 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11148 = _11139 + float3(dot(_11139, _11139.yxz + float3(19.1900005340576171875)));
                        float _11150 = _11148.x;
                        float _11152 = _11148.y;
                        float _11155 = _11148.z;
                        float _10968 = _10936.z;
                        float3 _11182 = fract((_10925 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11191 = _11182 + float3(dot(_11182, _11182.yxz + float3(19.1900005340576171875)));
                        float _11193 = _11191.x;
                        float _11195 = _11191.y;
                        float _11198 = _11191.z;
                        float3 _11225 = fract((_10925 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11234 = _11225 + float3(dot(_11225, _11225.yxz + float3(19.1900005340576171875)));
                        float _11236 = _11234.x;
                        float _11238 = _11234.y;
                        float _11241 = _11234.z;
                        float3 _11268 = fract((_10925 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11277 = _11268 + float3(dot(_11268, _11268.yxz + float3(19.1900005340576171875)));
                        float _11279 = _11277.x;
                        float _11281 = _11277.y;
                        float _11284 = _11277.z;
                        float3 _11311 = fract((_10925 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11320 = _11311 + float3(dot(_11311, _11311.yxz + float3(19.1900005340576171875)));
                        float _11322 = _11320.x;
                        float _11324 = _11320.y;
                        float _11327 = _11320.z;
                        float _11005 = mix(mix(mix(dot(_10928, float3(-1.0) + (fract(float3((_11021 + _11023) * _11026, (_11021 + _11026) * _11023, (_11023 + _11026) * _11021)) * 2.0)), dot(_10928 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11064 + _11066) * _11069, (_11064 + _11069) * _11066, (_11066 + _11069) * _11064)) * 2.0)), _10950), mix(dot(_10928 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11107 + _11109) * _11112, (_11107 + _11112) * _11109, (_11109 + _11112) * _11107)) * 2.0)), dot(_10928 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11150 + _11152) * _11155, (_11150 + _11155) * _11152, (_11152 + _11155) * _11150)) * 2.0)), _10950), _10968), mix(mix(dot(_10928 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11193 + _11195) * _11198, (_11193 + _11198) * _11195, (_11195 + _11198) * _11193)) * 2.0)), dot(_10928 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11236 + _11238) * _11241, (_11236 + _11241) * _11238, (_11238 + _11241) * _11236)) * 2.0)), _10950), mix(dot(_10928 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11279 + _11281) * _11284, (_11279 + _11284) * _11281, (_11281 + _11284) * _11279)) * 2.0)), dot(_10928 - float3(1.0), float3(-1.0) + (fract(float3((_11322 + _11324) * _11327, (_11322 + _11327) * _11324, (_11324 + _11327) * _11322)) * 2.0)), _10950), _10968), _10936.y);
                        _15840 = _15789 + fast::max(float3(0.0), ((_9234 + _15789) * _10854) * fast::clamp(powr(1.019999980926513671875 - abs(_11005), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11372 = (_1003._m7 & 112) != int(0u);
                    bool _11376 = (_1003._m7 & 8) != int(0u);
                    bool _11379 = _1003._m14 != 0;
                    float3 _15842;
                    float3 _15843;
                    _15843 = _15840;
                    _15842 = _15786;
                    float3 _17278;
                    float3 _17279;
                    float _17424;
                    float _16043;
                    for (int _15841 = 0; _15841 < _328._m27; _16043 = _17424, _15843 = _17279, _15842 = _17278, _15841++)
                    {
                        float3 _11399 = fast::normalize(_328._m2 * float4(_328._m29[_15841]._m0.xyz, 0.0)).xyz;
                        float _11403 = dot(_11399, _15773);
                        float _16011;
                        if ((_11372 || _11376) || _11379)
                        {
                            _16011 = abs(_11403);
                        }
                        else
                        {
                            _16011 = fast::max(0.0, _11403);
                        }
                        if (_16011 <= 0.0)
                        {
                            _17424 = _16043;
                            _17279 = _15843;
                            _17278 = _15842;
                            continue;
                        }
                        float _16059;
                        if (_328._m29[_15841]._m5 > 0.0)
                        {
                            float _11518 = mix(1.0, _1755.sample(_1755Smplr, (((_3458._m0.xy + (_328._m41.xy * (_328._m41.z - _3458._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15841]._m5 * fast::clamp(1.0 - ((_3458._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11518 <= 0.0)
                            {
                                _17424 = _16043;
                                _17279 = _15843;
                                _17278 = _15842;
                                continue;
                            }
                            _16059 = _11518;
                        }
                        else
                        {
                            _16059 = 1.0;
                        }
                        float _16038;
                        do
                        {
                            if (_328._m29[_15841]._m3 == 0)
                            {
                                _16038 = 1.0;
                                break;
                            }
                            float2 _11570 = float2(1.0) / float2(int3(_1870.get_width(), _1870.get_height(), _1870.get_array_size()).xy);
                            bool _16030;
                            float _16039;
                            int _16014 = 0;
                            for (;;)
                            {
                                if (_16014 < _328._m29[_15841]._m3)
                                {
                                    int _11653 = _16014 / 4;
                                    int _11655 = spvSMod(_16014, 4);
                                    float4 _11671 = _328._m29[_15841]._m7[_16014] * float4(_3458._m0 + (_9180 * _328._m29[_15841]._m2[_11653][_11655]), 1.0);
                                    float _11674 = _11671.x * 0.5;
                                    float _11675 = _11674 + 0.5;
                                    float _11678 = _11671.y * 0.5;
                                    float _11679 = 0.5 - _11678;
                                    float _11681 = _11671.z;
                                    float3 _11682 = float3(_11675, _11679, _11681);
                                    float _11698 = _11570.x * 2.0;
                                    float _11699 = fast::min(fast::min(_11675, _11679), fast::min(0.5 - _11674, _11678 + 0.5)) - _11698;
                                    if ((isunordered(_11699, 0.0) || _11699 < 0.0))
                                    {
                                        _16014++;
                                        continue;
                                    }
                                    float _11747 = float(_328._m29[_15841]._m4 + _16014);
                                    int _16015;
                                    float _16016;
                                    _16016 = 0.0;
                                    _16015 = -1;
                                    float _16037;
                                    for (; _16015 <= 1; _16016 = _16037, _16015++)
                                    {
                                        _16037 = _16016;
                                        for (int _16035 = -1; _16035 <= 1; )
                                        {
                                            float4 _11774 = float4(_11682.xy + (float2(float(_16015), float(_16035)) * _11570), _11747, _11681);
                                            _16037 += _1870.sample_compare(_1870Smplr, _11774.xy, uint(rint(_11774.z)), _11681);
                                            _16035++;
                                            continue;
                                        }
                                    }
                                    float _11788 = _16016 * 0.111111111938953399658203125;
                                    int _11719 = _16014 + 1;
                                    bool _11725 = _328._m29[_15841]._m6 > 0.0;
                                    float _16017;
                                    if ((_11719 == _328._m29[_15841]._m3) && _11725)
                                    {
                                        _16017 = mix(1.0, _11788, fast::clamp(_11699 / _328._m29[_15841]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16017 = _11788;
                                    }
                                    float _11595 = _11699 * 10.0;
                                    bool _11597 = _11595 < 1.0;
                                    bool _11604;
                                    if (_11597)
                                    {
                                        _11604 = _11719 < _328._m29[_15841]._m3;
                                    }
                                    else
                                    {
                                        _11604 = _11597;
                                    }
                                    float _16027;
                                    if (_11604)
                                    {
                                        float4 _11813 = _328._m29[_15841]._m7[_11719] * float4(_3458._m0 + (_9180 * _328._m29[_15841]._m2[_11719 / 4][spvSMod(_11719, 4)]), 1.0);
                                        float _11816 = _11813.x * 0.5;
                                        float _11817 = _11816 + 0.5;
                                        float _11820 = _11813.y * 0.5;
                                        float _11821 = 0.5 - _11820;
                                        float _11823 = _11813.z;
                                        float3 _11824 = float3(_11817, _11821, _11823);
                                        float _11841 = fast::min(fast::min(_11817, _11821), fast::min(0.5 - _11816, _11820 + 0.5)) - _11698;
                                        float _16028;
                                        if (_11841 >= 0.0)
                                        {
                                            float _11889 = float(_328._m29[_15841]._m4 + _11719);
                                            int _16022;
                                            float _16023;
                                            _16023 = 0.0;
                                            _16022 = -1;
                                            float _16034;
                                            for (; _16022 <= 1; _16023 = _16034, _16022++)
                                            {
                                                _16034 = _16023;
                                                for (int _16032 = -1; _16032 <= 1; )
                                                {
                                                    float4 _11916 = float4(_11824.xy + (float2(float(_16022), float(_16032)) * _11570), _11889, _11823);
                                                    _16034 += _1870.sample_compare(_1870Smplr, _11916.xy, uint(rint(_11916.z)), _11823);
                                                    _16032++;
                                                    continue;
                                                }
                                            }
                                            float _11930 = _16023 * 0.111111111938953399658203125;
                                            float _16024;
                                            if (((_16014 + 2) == _328._m29[_15841]._m3) && _11725)
                                            {
                                                _16024 = mix(1.0, _11930, fast::clamp(_11841 / _328._m29[_15841]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16024 = _11930;
                                            }
                                            _16028 = mix(_16024, _16017, _11595);
                                        }
                                        else
                                        {
                                            float _16029;
                                            if (_11725)
                                            {
                                                _16029 = mix(1.0, _16017, _11595);
                                            }
                                            else
                                            {
                                                _16029 = _16017;
                                            }
                                            _16028 = _16029;
                                        }
                                        _16027 = _16028;
                                    }
                                    else
                                    {
                                        _16027 = _16017;
                                    }
                                    _16039 = _16027;
                                    _16030 = true;
                                    break;
                                }
                                else
                                {
                                    _16039 = _16043;
                                    _16030 = false;
                                    break;
                                }
                            }
                            if (_16030)
                            {
                                _16038 = _16039;
                                break;
                            }
                            _16038 = 1.0;
                            break;
                        } while(false);
                        float _11445 = _16059 * _16038;
                        if (_11445 <= 0.0)
                        {
                            _17424 = _16038;
                            _17279 = _15843;
                            _17278 = _15842;
                            continue;
                        }
                        float3 _11950 = (_328._m29[_15841]._m1.xyz * _328._m29[_15841]._m1.w) * _328._m13;
                        float3 _11963 = powr(fast::max(mix(float3(dot(_11950, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11950, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17424 = _16038;
                        _17279 = _15843 + ((_11963 * _16011) * _11445);
                        _17278 = _15842 + (((_11963 * _11445) * _15355.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11399 + _3463), _15773)), _15772.w));
                    }
                    _15850 = _15842;
                    _15845 = _15843;
                    _15844 = _9234;
                }
                else
                {
                    _15850 = float3(0.0);
                    _15845 = float3(0.0);
                    _15844 = float3(0.0);
                }
                float3 _15859;
                float3 _15860;
                float3 _15861;
                if (_8783 > 0.0)
                {
                    float3 _8821 = float3(_8783);
                    bool _12015;
                    if (_3478)
                    {
                        _12015 = (_1003._m7 & 120) == 0;
                    }
                    else
                    {
                        _12015 = _3478;
                    }
                    float3 _12018 = fast::normalize(_3458._m1);
                    float3 _15847;
                    _15847 = float3(0.0);
                    float3 _17280;
                    for (int _15846 = 0; _15846 < _328._m27; _15847 = _17280, _15846++)
                    {
                        float _12031 = dot(_328._m29[_15846]._m0.xyz, _12018);
                        float _15989;
                        if (_12015)
                        {
                            _15989 = fast::max(0.0, _12031);
                        }
                        else
                        {
                            _15989 = abs(_12031);
                        }
                        if (_15989 <= 0.0)
                        {
                            _17280 = _15847;
                            continue;
                        }
                        float _15991;
                        if (_328._m29[_15846]._m5 > 0.0)
                        {
                            _15991 = mix(1.0, _1755.sample(_1755Smplr, (((_3458._m0.xy + (_328._m41.xy * (_328._m41.z - _3458._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15846]._m5 * fast::clamp(1.0 - ((_3458._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15991 = 1.0;
                        }
                        float _16004;
                        if (_15991 > 0.0)
                        {
                            float _15994;
                            do
                            {
                                int _12147 = _328._m29[_15846]._m3 - 1;
                                if (_12147 < 0)
                                {
                                    _15994 = 1.0;
                                    break;
                                }
                                float4 _12228 = _328._m29[_15846]._m7[_12147] * float4(_3458._m0 + (_12018 * _328._m29[_15846]._m2[_12147 / 4][spvSMod(_12147, 4)]), 1.0);
                                float _12231 = _12228.x * 0.5;
                                float _12232 = _12231 + 0.5;
                                float _12235 = _12228.y * 0.5;
                                float _12236 = 0.5 - _12235;
                                float _12238 = _12228.z;
                                float _12256 = fast::min(fast::min(_12232, _12236), fast::min(0.5 - _12231, _12235 + 0.5)) - ((float2(1.0) / float2(int3(_1870.get_width(), _1870.get_height(), _1870.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12256, 0.0) || _12256 < 0.0))
                                {
                                    _15994 = 1.0;
                                    break;
                                }
                                float4 _12183 = float4(_12232, _12236, float(_328._m29[_15846]._m4 + _12147), _12238);
                                float _12185 = _1870.sample_compare(_1870Smplr, _12183.xy, uint(rint(_12183.z)), _12238);
                                float _15993;
                                if (_328._m29[_15846]._m6 > 0.0)
                                {
                                    _15993 = mix(1.0, _12185, fast::clamp(_12256 / _328._m29[_15846]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15993 = _12185;
                                }
                                _15994 = _15993;
                                break;
                            } while(false);
                            _16004 = _15991 * _15994;
                        }
                        else
                        {
                            _16004 = _15991;
                        }
                        float3 _12278 = (_328._m29[_15846]._m1.xyz * _328._m29[_15846]._m1.w) * _328._m13;
                        _17280 = _15847 + ((powr(fast::max(mix(float3(dot(_12278, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12278, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15989) * _16004);
                    }
                    _15861 = mix(_15844, _3458._m9, _8821);
                    _15860 = mix(_15845, _3458._m10 + _15847, _8821);
                    _15859 = _15850 * (1.0 - _8783);
                }
                else
                {
                    _15861 = _15844;
                    _15860 = _15845;
                    _15859 = _15850;
                }
                float _15912;
                do
                {
                    if (_328._m42.x <= 0.0)
                    {
                        _15912 = 1.0;
                        break;
                    }
                    float _15908;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15908 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15908 = gl_FragCoord.z;
                    }
                    float _12347 = (_328._m9.x * _328._m9.y) / ((_15908 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    int2 _12350 = int2(_1482.get_width(), _1482.get_height());
                    float2 _12362 = ((gl_FragCoord.xy / float2(_328._m0.zw)) * float2(_12350)) - float2(0.5);
                    int2 _12365 = int2(floor(_12362));
                    float2 _12369 = _12362 - float2(_12365);
                    float _12372 = (0.02999999932944774627685546875 * _12347) + 0.0500000007450580596923828125;
                    float _15910;
                    float _15911;
                    _15911 = 0.0;
                    _15910 = 0.0;
                    for (int _15909 = 0; _15909 < 4; )
                    {
                        int2 _12382 = int2(_15909 & 1, _15909 >> 1);
                        float4 _12392 = _1482.read(uint2(clamp(_12365 + _12382, int2(0), _12350 - int2(1))), 0);
                        float2 _12399 = mix(float2(1.0) - _12369, _12369, float2(_12382));
                        float _12405 = (_12392.y - _12347) / _12372;
                        float _12415 = 1.0 + (_12405 * _12405);
                        float _12421 = ((_12399.x * _12399.y) + 0.001000000047497451305389404296875) / (_12415 * _12415);
                        _15911 += _12421;
                        _15910 += (_12392.x * _12421);
                        _15909++;
                        continue;
                    }
                    _15912 = _15910 / _15911;
                    break;
                } while(false);
                float4 _3762 = out.m_3452;
                float3 _12460 = powr(fast::max((powr(fast::max(_3762.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15861 * (1.0 - (in.m_3397 * _328._m16))) * _15912) + _15860, float3(_1003._m19))) + (_15859 * _1003._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3452.x = _12460.x;
                out.m_3452.y = _12460.y;
                out.m_3452.z = _12460.z;
            }
            if ((_1003._m14 & 262144) == 262144)
            {
                float4 _3788 = out.m_3452;
                float3 _3790 = _3788.xyz + (_15644.xyz * _1003._m20);
                out.m_3452.x = _3790.x;
                out.m_3452.y = _3790.y;
                out.m_3452.z = _3790.z;
            }
            float4 _3798 = out.m_3452;
            float4 _15987;
            do
            {
                float _12593 = _328._m6.w * _328._m34;
                float3 _12667 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12668 = -_12667;
                float _12620 = _12668.z;
                float _12624 = fast::min(_12620, _3458._m0.z);
                float _12628 = fast::max(_12620, _3458._m0.z);
                float _12631 = _12628 - _12624;
                float _15964;
                if (_12631 > 1.0)
                {
                    _15964 = ((fast::min(_12628, _328._m35) - fast::min(_12624, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12624, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12628, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12631;
                }
                else
                {
                    _15964 = exp((-fast::max((0.5 * (_12624 + _12628)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12607 = _12593 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3468 * mix(_15964, 1.0, _328._m36));
                float _15969;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15969 = 0.0;
                        break;
                    }
                    float _15965;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15965 = 0.0;
                            break;
                        }
                        _15965 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12668, _3458._m0));
                        break;
                    } while(false);
                    float _15968;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15968 = 0.0;
                            break;
                        }
                        float _15967;
                        _15967 = 0.0;
                        for (int _15966 = 0; _15966 < 16; )
                        {
                            float2 _12835 = mix(_12668.xy, _3458._m0.xy, float2((float(_15966) + 0.5) * 0.0625));
                            float2 _12846 = fast::min(_12835 - _328._m8.xy, _328._m8.zw - _12835);
                            _15967 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12846.x, _12846.y)));
                            _15966++;
                            continue;
                        }
                        _15968 = 1.0 - exp(-(((_15967 * 0.375) * distance(_12668.xy, _3458._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15969 = _328._m6.w * fast::max(_15965, _15968);
                    break;
                } while(false);
                float _15976;
                if ((_1003._m14 & 16777216) == 16777216)
                {
                    _15976 = 1.0 - smoothstep(_1003._m24, _1003._m25, _3468);
                }
                else
                {
                    _15976 = 1.0;
                }
                if ((_1003._m14 & 67108864) == 67108864)
                {
                    float3 _12502 = mix(_3798.xyz, _328._m6.xyz, float3(_12607));
                    float4 _15595;
                    _15595.x = _12502.x;
                    _15595.y = _12502.y;
                    _15595.z = _12502.z;
                    float3 _12886 = fast::normalize(_3458._m0 + _12667);
                    float4 _12920 = _901.sample(_901Smplr, float3(-_12886.x, _12886.yz));
                    float _12943 = fast::max(dot(_12886, _328._m31.xyz), 0.0);
                    float _12947 = 1.0 - abs(_12886.z);
                    float _15982;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15982 = 0.0;
                            break;
                        }
                        float3 _13002 = fast::normalize(_12886);
                        float _13004 = _13002.z;
                        float _15981;
                        if (_13004 > 0.0)
                        {
                            _15981 = fast::clamp((fast::max(_328._m35 - _12620, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12620, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13004 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15981 = 1.0;
                        }
                        _15982 = (_12593 * (1.0 - smoothstep(0.0, _328._m7.z, _13004))) * mix(_15981, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15987 = float4(mix(_15595.xyz, mix((_12920.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12943 * _12943) * _12943) * _12943) * _12947) * _12947) + (0.5 * powr(_12943, 64.0)))), _328._m6.xyz, float3(fast::max(_15982, _328._m6.w * _328._m30.w))), float3(_15969)), _3798.w * _15976);
                    break;
                }
                float4 _15988;
                if (_1003._m26 < 0.0)
                {
                    if (_15976 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12543 = mix(_3798.xyz, _328._m6.xyz, float3(_12607));
                    float4 _15617 = _3798;
                    _15617.x = _12543.x;
                    _15617.y = _12543.y;
                    _15617.z = _12543.z;
                    float3 _13087 = fast::normalize(_3458._m0 + _12667);
                    float4 _13121 = _901.sample(_901Smplr, float3(-_13087.x, _13087.yz));
                    float _13144 = fast::max(dot(_13087, _328._m31.xyz), 0.0);
                    float _13148 = 1.0 - abs(_13087.z);
                    float _15978;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15978 = 0.0;
                            break;
                        }
                        float3 _13203 = fast::normalize(_13087);
                        float _13205 = _13203.z;
                        float _15977;
                        if (_13205 > 0.0)
                        {
                            _15977 = fast::clamp((fast::max(_328._m35 - _12620, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12620, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13205 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15977 = 1.0;
                        }
                        _15978 = (_12593 * (1.0 - smoothstep(0.0, _328._m7.z, _13205))) * mix(_15977, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12556 = mix(_15617.xyz, mix((_13121.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13144 * _13144) * _13144) * _13144) * _13148) * _13148) + (0.5 * powr(_13144, 64.0)))), _328._m6.xyz, float3(fast::max(_15978, _328._m6.w * _328._m30.w))), float3(_15969));
                    float4 _15630 = _15617;
                    _15630.x = _12556.x;
                    _15630.y = _12556.y;
                    _15630.z = _12556.z;
                    _15988 = _15630;
                }
                else
                {
                    _15988 = mix(float4(_1003._m26, _1003._m26, _1003._m26, _1003._m27), _3798, float4(((1.0 - _12607) * (1.0 - _15969)) * _15976));
                }
                _15987 = _15988;
                break;
            } while(false);
            out.m_3452 = _15987;
        }
        if (_328._m26 == 1)
        {
            float3 _16763;
            do
            {
                int3 _13332 = clamp(int3(floor(((_3458._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13359 = (((((_13332.z * int(_328._m5._m3.y)) + _13332.y) * int(_328._m5._m3.x)) + _13332.x) * 2) + 1;
                if (_1331._m0[_13359] < 3)
                {
                    _16763 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1331._m0[_13359] < 6)
                    {
                        _16763 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_13359] < 9)
                        {
                            _16763 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16763 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3452.x = _16763.x;
            out.m_3452.y = _16763.y;
            out.m_3452.z = _16763.z;
        }
        break;
    } while(false);
    return out;
}


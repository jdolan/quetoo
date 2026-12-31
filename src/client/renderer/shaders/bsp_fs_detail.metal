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

struct _286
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

struct _352
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _357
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

struct _359
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _352 _m5;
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
    _357 _m29[2];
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

struct _1031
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
};

struct _1359
{
    int _m0[1];
};

struct _1376
{
    int _m0[1];
};

struct _3893
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3895
{
    int _m0;
    _3893 _m1[1];
};

struct _3925
{
    int _m0;
    _3893 _m1[1];
};

struct _3932
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _25945 = {};
constant float4 _28601 = {};

constant spvUnsafeArray<float2, 16> _3346 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_4619 [[color(0)]];
    float m_4607 [[color(1)]];
};

struct main0_in
{
    float3 m_4685_m0 [[user(locn0)]];
    float3 m_4685_m1 [[user(locn1)]];
    float3 m_4685_m2 [[user(locn2)]];
    float3 m_4685_m3 [[user(locn3)]];
    float3 m_4685_m4 [[user(locn4)]];
    float3 m_4685_m5 [[user(locn5)]];
    float2 m_4685_m6 [[user(locn6)]];
    float3 m_4685_m7 [[user(locn7)]];
    float4 m_4685_m8 [[user(locn8)]];
    float3 m_4685_m9 [[user(locn9)]];
    float3 m_4685_m10 [[user(locn10)]];
    float m_4685_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _359& _361 [[buffer(0)]], constant _3932& _3934 [[buffer(1)]], constant _1031& _1033 [[buffer(2)]], const device _3895& _3897 [[buffer(3)]], const device _3925& _3927 [[buffer(4)]], const device _1359& _1361 [[buffer(5)]], const device _1376& _1378 [[buffer(6)]], texture2d_array<float> _1010 [[texture(0)]], depth2d<float> _3081 [[texture(1)]], depth2d<float> _3092 [[texture(2)]], depth2d<float> _3103 [[texture(3)]], depth2d<float> _3114 [[texture(4)]], depth2d<float> _3125 [[texture(5)]], depth2d<float> _3132 [[texture(6)]], texture3d<float> _1435 [[texture(7)]], texture3d<float> _1450 [[texture(8)]], texturecube<float> _933 [[texture(9)]], texture2d<float> _1166 [[texture(10)]], texture2d<float> _1170 [[texture(11)]], texture2d<float> _4940 [[texture(12)]], texture2d_array<float> _4666 [[texture(13)]], depth2d_array<float> _2641 [[texture(14)]], texture2d<float> _2525 [[texture(15)]], sampler _1010Smplr [[sampler(0)]], sampler _3081Smplr [[sampler(1)]], sampler _3092Smplr [[sampler(2)]], sampler _3103Smplr [[sampler(3)]], sampler _3114Smplr [[sampler(4)]], sampler _3125Smplr [[sampler(5)]], sampler _3132Smplr [[sampler(6)]], sampler _1435Smplr [[sampler(7)]], sampler _1450Smplr [[sampler(8)]], sampler _933Smplr [[sampler(9)]], sampler _1166Smplr [[sampler(10)]], sampler _1170Smplr [[sampler(11)]], sampler _4940Smplr [[sampler(12)]], sampler _4666Smplr [[sampler(13)]], sampler _2641Smplr [[sampler(14)]], sampler _2525Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _286 _4685 = {};
    _4685._m0 = in.m_4685_m0;
    _4685._m1 = in.m_4685_m1;
    _4685._m2 = in.m_4685_m2;
    _4685._m3 = in.m_4685_m3;
    _4685._m4 = in.m_4685_m4;
    _4685._m5 = in.m_4685_m5;
    _4685._m6 = in.m_4685_m6;
    _4685._m7 = in.m_4685_m7;
    _4685._m8 = in.m_4685_m8;
    _4685._m9 = in.m_4685_m9;
    _4685._m10 = in.m_4685_m10;
    _4685._m11 = in.m_4685_m11;
    do
    {
        out.m_4607 = gl_FragCoord.z;
        if (_361._m25 != 0)
        {
            out.m_4619 = float4(1.0);
            break;
        }
        bool _4624 = _1033._m14 == 0;
        bool _4632;
        if (_4624)
        {
            _4632 = (_1033._m7 & 24576) != 0;
        }
        else
        {
            _4632 = _4624;
        }
        bool _4639;
        if (_4632)
        {
            _4639 = (_1033._m7 & 112) == 0;
        }
        else
        {
            _4639 = _4632;
        }
        bool _4645;
        if (_4639)
        {
            _4645 = _3934._m2 >= 0;
        }
        else
        {
            _4645 = _4639;
        }
        if (_4645)
        {
            float2 _4656 = gl_FragCoord.xy / float2(_361._m0.zw);
            float2 _27957;
            if (_3934._m3 != 0)
            {
                float2 _23844 = _4656;
                _23844.x = 1.0 - _4656.x;
                _27957 = _23844;
            }
            else
            {
                _27957 = _4656;
            }
            float3 _4674 = float3(_27957, float(_3934._m2));
            out.m_4619 = float4(_4666.sample(_4666Smplr, _4674.xy, uint(rint(_4674.z))).xyz, 1.0);
            break;
        }
        float _5350;
        float3 _4690 = fast::normalize(-_4685._m2);
        float _4695 = length(_4685._m2);
        float2 _4702;
        _4702.x = _1010.calculate_clamped_lod(_1010Smplr, _4685._m6);
        _4702.y = _1010.calculate_unclamped_lod(_1010Smplr, _4685._m6);
        float2 _25997;
        do
        {
            _5350 = _1033._m12;
            if (_5350 == 0.0)
            {
                _25997 = _4685._m6;
                break;
            }
            float _5549 = 1.0 - fast::clamp((_4695 - _361._m17) * 0.001953125, 0.0, 1.0);
            if (_5549 <= 0.0)
            {
                _25997 = _4685._m6;
                break;
            }
            float3 _5382 = fast::normalize(_4690 * float3x3(_4685._m4, _4685._m5, _4685._m3));
            float2 _5395 = ((_5382.xy / float2(fast::max(_5382.z, 0.100000001490116119384765625))) * _5350) * _5350;
            float _5401 = length(_5395) / exp2(_4702.y);
            float _5405 = fast::clamp((_5401 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _5549;
            if (_5405 <= 0.0)
            {
                _25997 = _4685._m6;
                break;
            }
            float _5425 = fast::clamp(ceil(((_5401 * _5405) * 2.0) * _361._m20), 1.0, 64.0 * _361._m20);
            float2 _5435 = (_5395 * _5405) * (float2(1.0) / float2(int3(_1010.get_width(), _1010.get_height(), _1010.get_array_size()).xy));
            float2 _5438 = _5435 / float2(_5425);
            float _5440 = 1.0 / _5425;
            float2 _5450 = _4685._m6 + (_5435 * (1.0 - _1033._m13));
            float3 _5574 = float3(_5450, 1.0);
            float _5567 = 1.0 - _1010.sample(_1010Smplr, _5574.xy, uint(rint(_5574.z)), level(_4702.y)).w;
            float _25983;
            float _25984;
            float _25987;
            float _25989;
            float2 _25993;
            float2 _25995;
            float2 _25995_copy;
            _25995 = _5450;
            _25993 = _5450;
            _25989 = 0.0;
            _25987 = _5567;
            _25984 = _5567;
            _25983 = 0.0;
            for (int _25982 = 0; (_25982 < int(_5425)) && (_25983 < _25984); )
            {
                float2 _5474 = _25995 - _5438;
                float3 _5592 = float3(_5474, 1.0);
                _25995_copy = _25995;
                _25995 = _5474;
                _25993 = _25995_copy;
                _25989 = _25983;
                _25987 = _25984;
                _25984 = 1.0 - _1010.sample(_1010Smplr, _5592.xy, uint(rint(_5592.z)), level(_4702.y)).w;
                _25983 += _5440;
                _25982++;
                continue;
            }
            float _25986;
            float _25988;
            float _25990;
            float _25991;
            float2 _25992;
            float2 _25994;
            _25994 = _25995;
            _25992 = _25993;
            _25991 = _25983;
            _25990 = _25984;
            _25988 = _25989;
            _25986 = _25987;
            for (int _25985 = 0; _25985 < _361._m22; )
            {
                float2 _5495 = _25992 + _25994;
                float2 _5496 = _5495 * 0.5;
                float _5499 = _25988 + _25991;
                float _5500 = _5499 * 0.5;
                float3 _5610 = float3(_5496, 1.0);
                float _5603 = 1.0 - _1010.sample(_1010Smplr, _5610.xy, uint(rint(_5610.z)), level(_4702.y)).w;
                bool _5507 = _5500 < _5603;
                bool2 _28603 = bool2(_5507);
                _25994 = select(_5496, _25994, _28603);
                _25992 = select(_25992, _5496, _28603);
                _25991 = _5507 ? _25991 : _5500;
                _25990 = _5507 ? _25990 : _5603;
                _25988 = _5507 ? _5500 : _25988;
                _25986 = _5507 ? _5603 : _25986;
                _25985++;
                continue;
            }
            float _5523 = _25986 - _25988;
            _25997 = mix(_25992, _25994, float2(fast::clamp(_5523 / fast::max(_5523 - (_25990 - _25991), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_4624)
        {
            float3 _5620 = float3(_25997, 0.0);
            float4 _5621 = _1010.sample(_1010Smplr, _5620.xy, uint(rint(_5620.z)));
            float4 _27160;
            if (_361._m26 == 2)
            {
                float3 _27158;
                do
                {
                    int3 _5681 = clamp(int3(floor(((_4685._m0 - _361._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_361._m5._m3.xyz) - int3(1));
                    int _5708 = (((((_5681.z * int(_361._m5._m3.y)) + _5681.y) * int(_361._m5._m3.x)) + _5681.x) * 2) + 1;
                    if (_1361._m0[_5708] < 3)
                    {
                        _27158 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1361._m0[_5708] < 6)
                        {
                            _27158 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1361._m0[_5708] < 9)
                            {
                                _27158 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _27158 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5630 = _27158 * (0.5 + dot(_5621.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _23850 = _5621;
                _23850.x = _5630.x;
                _23850.y = _5630.y;
                _23850.z = _5630.z;
                _27160 = _23850;
            }
            else
            {
                _27160 = _5621;
            }
            out.m_4619 = _27160;
            out.m_4619 *= _4685._m8;
            float _5727 = _4695 - _361._m17;
            float _5729 = fast::clamp(_5727 * 0.0078125, 0.0, 1.0);
            float3 _27272;
            float3 _27273;
            float3 _27278;
            if (_5729 < 1.0)
            {
                float4 _27200;
                float3 _27201;
                if ((_1033._m14 & 131072) == 131072)
                {
                    _27201 = fast::normalize(_4685._m3);
                    _27200 = float4(_27160.xyz, powr(1.0 + _1033._m11, 4.0));
                }
                else
                {
                    float3 _5861 = float3(_25997, 1.0);
                    float3 _5872 = float3(_1033._m9, _1033._m9, 1.0);
                    float3 _5896 = float3(_25997, 2.0);
                    float4 _5897 = _1010.sample(_1010Smplr, _5896.xy, uint(rint(_5896.z)));
                    float2 _5929;
                    _5929.x = _1010.calculate_clamped_lod(_1010Smplr, _25997);
                    _5929.y = _1010.calculate_unclamped_lod(_1010Smplr, _25997);
                    float _5951 = powr(1.0 + (_1033._m11 * _5897.w), 4.0);
                    _27201 = fast::normalize(float3x3(_4685._m4, _4685._m5, _4685._m3) * (((_1010.sample(_1010Smplr, _5861.xy, uint(rint(_5861.z))).xyz * 2.0) - float3(1.0)) * _5872));
                    _27200 = float4(_5897.xyz * _1033._m10, _5951 * fast::min(1.0 / (1.0 + (_5951 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _5861.xy, uint(rint(_5861.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5872), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5951 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _5861.xy, uint(rint(_5861.z)), level(fast::max(1.0, _5929.x))).xyz * 2.0) - float3(1.0)) * _5872), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6003 = powr(fast::max(_27200.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _23865;
                _23865.x = _6003.x;
                _23865.y = _6003.y;
                _23865.z = _6003.z;
                float _6011 = fract(sin(dot(_4685._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5741 = sin(_6011);
                float _5743 = cos(_6011);
                float3 _6126 = fast::normalize(_4685._m1);
                float _6147 = 0.5 * _6126.z;
                float4 _6185 = _1450.sample(_1450Smplr, _4685._m7);
                float4 _6192 = _1450.sample(_1450Smplr, _4685._m7);
                float _6157 = fast::max(0.25, _6185.y) * (1.0 - (_6192.x * _361._m16));
                float3 _27203;
                _27203 = float3(0.0);
                for (int _27202 = 0; _27202 < _361._m27; )
                {
                    float3 _6245 = (_361._m29[_27202]._m1.xyz * _361._m29[_27202]._m1.w) * _361._m13;
                    _27203 += (powr(fast::max(mix(float3(dot(_6245, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6245, float3(_361._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_361._m29[_27202]._m0.z, 0.0));
                    _27202++;
                    continue;
                }
                float3 _6180 = (powr(fast::max((powr(float3(2.0) + _933.sample(_933Smplr, _6126, level(6.0)).xyz, float3(2.0)) * float3(_361._m12)) * _6157, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6147)) + (((_27203 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6157), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6147));
                float3 _27215;
                float3 _27218;
                if (_361._m23 == 0)
                {
                    int3 _6286 = clamp(int3(floor(((_4685._m0 - _361._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_361._m5._m3.xyz) - int3(1));
                    int _6307 = ((((_6286.z * int(_361._m5._m3.y)) + _6286.y) * int(_361._m5._m3.x)) + _6286.x) * 2;
                    int _6313 = _6307 + 1;
                    float3 _27216;
                    float3 _27219;
                    _27219 = float3(0.0);
                    _27216 = float3(0.0);
                    float3 _27925;
                    float3 _27926;
                    for (int _27204 = 0; _27204 < _1361._m0[_6313]; _27219 = _27926, _27216 = _27925, _27204++)
                    {
                        int _6056 = _1361._m0[_6307] + _27204;
                        do
                        {
                            float3 _6353 = _3897._m1[_1378._m0[_6056]]._m0.xyz - _4685._m0;
                            float _6362 = fast::clamp(1.0 - (length(_6353) / _3897._m1[_1378._m0[_6056]]._m0.w), 0.0, 1.0);
                            if (_6362 <= 0.0)
                            {
                                _27926 = _27219;
                                _27925 = _27216;
                                break;
                            }
                            float3 _6376 = fast::normalize(_361._m2 * float4(_6353, 0.0)).xyz;
                            bool _6387 = _1033._m14 != 0;
                            float _6391 = dot(_6376, _27201);
                            float _27741;
                            if ((((_1033._m7 & 112) != int(0u)) || ((_1033._m7 & 8) != int(0u))) || _6387)
                            {
                                _27741 = abs(_6391);
                            }
                            else
                            {
                                _27741 = fast::max(0.0, _6391);
                            }
                            if ((_6362 * _27741) <= 0.0)
                            {
                                _27926 = _27219;
                                _27925 = _27216;
                                break;
                            }
                            float3 _6483 = (_3897._m1[_1378._m0[_6056]]._m1.xyz * _3897._m1[_1378._m0[_6056]]._m1.w) * _361._m13;
                            float3 _6496 = powr(fast::max(mix(float3(dot(_6483, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6483, float3(_361._m14)) * _6362, float3(0.0)), float3(2.2000000476837158203125));
                            float _27799;
                            do
                            {
                                if (_3897._m1[_1378._m0[_6056]]._m2.x < 0.0)
                                {
                                    _27799 = 1.0;
                                    break;
                                }
                                float2 _6559 = float2(int2(_3081.get_width(), _3081.get_height()));
                                float2 _6566 = _3897._m1[_1378._m0[_6056]]._m2 / _6559;
                                float3 _6576 = _4685._m0 - _3897._m1[_1378._m0[_6056]]._m0.xyz;
                                float _6588 = ((_3897._m1[_1378._m0[_6056]]._m0.w * 3.0) * (length(_6576) / _3897._m1[_1378._m0[_6056]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6610 = (_4685._m0 + ((_4685._m1 * _6588) * (1.0 - fast::max(dot(_4685._m1, fast::normalize(-_6576)), 0.0)))) - _3897._m1[_1378._m0[_6056]]._m0.xyz;
                                float _6616 = length(_6610) / _3897._m1[_1378._m0[_6056]]._m0.w;
                                float3 _6747 = abs(_6610);
                                float _6749 = _6747.x;
                                float _6751 = _6747.y;
                                bool _6752 = _6749 >= _6751;
                                bool _6760;
                                if (_6752)
                                {
                                    _6760 = _6749 >= _6747.z;
                                }
                                else
                                {
                                    _6760 = _6752;
                                }
                                int _27744;
                                if (_6760)
                                {
                                    _27744 = (_6610.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6786 = _6751 >= _6749;
                                    bool _6794;
                                    if (_6786)
                                    {
                                        _6794 = _6751 >= _6747.z;
                                    }
                                    else
                                    {
                                        _6794 = _6786;
                                    }
                                    int _27746;
                                    if (_6794)
                                    {
                                        _27746 = (_6610.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _27746 = (_6610.z > 0.0) ? 4 : 5;
                                    }
                                    _27744 = _27746;
                                }
                                float3 _27749;
                                float3 _27754;
                                if (_27744 == 0)
                                {
                                    _27754 = float3(0.0, -1.0, 0.0);
                                    _27749 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _27750;
                                    float3 _27755;
                                    if (_27744 == 1)
                                    {
                                        _27755 = float3(0.0, -1.0, 0.0);
                                        _27750 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _27751;
                                        float3 _27756;
                                        if (_27744 == 2)
                                        {
                                            _27756 = float3(0.0, 0.0, 1.0);
                                            _27751 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6858 = _27744 == 3;
                                            float3 _27752;
                                            if (_6858)
                                            {
                                                _27752 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _27752 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_27744 == 4));
                                            }
                                            _27756 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6858));
                                            _27751 = _27752;
                                        }
                                        _27755 = _27756;
                                        _27750 = _27751;
                                    }
                                    _27754 = _27755;
                                    _27749 = _27750;
                                }
                                float2 _6628 = float2(0.5) / _6559;
                                float2 _6631 = _6566 + _6628;
                                float2 _6637 = (_6566 + float2(0.03125)) - _6628;
                                float _6644 = _6362 * fast::clamp(1.0 - (_4695 * 0.00048828125), 0.0, 1.0);
                                int _27759;
                                if (_6644 > 0.300000011920928955078125)
                                {
                                    _27759 = 1;
                                }
                                else
                                {
                                    _27759 = (_6644 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6657 = max(1, (_361._m18 / _27759));
                                float _27761;
                                _27761 = 0.0;
                                float _6731;
                                for (int _27760 = 0; _27760 < _6657; _27761 = _6731, _27760++)
                                {
                                    float3 _6703 = _6610 + (((_27749 * ((_5743 * _3346[_27760].x) - (_5741 * _3346[_27760].y))) - (_27754 * ((_5741 * _3346[_27760].x) + (_5743 * _3346[_27760].y)))) * _6588);
                                    float3 _6875 = abs(_6703);
                                    float _6877 = _6875.x;
                                    float _6879 = _6875.y;
                                    bool _6880 = _6877 >= _6879;
                                    bool _6888;
                                    if (_6880)
                                    {
                                        _6888 = _6877 >= _6875.z;
                                    }
                                    else
                                    {
                                        _6888 = _6880;
                                    }
                                    float _27762;
                                    float _27767;
                                    float _27772;
                                    int _27777;
                                    if (_6888)
                                    {
                                        bool _6894 = _6703.x > 0.0;
                                        float _27763;
                                        if (_6894)
                                        {
                                            _27763 = -_6703.z;
                                        }
                                        else
                                        {
                                            _27763 = _6703.z;
                                        }
                                        _27777 = _6894 ? 0 : 1;
                                        _27772 = _6877;
                                        _27767 = -_6703.y;
                                        _27762 = _27763;
                                    }
                                    else
                                    {
                                        bool _6914 = _6879 >= _6877;
                                        bool _6922;
                                        if (_6914)
                                        {
                                            _6922 = _6879 >= _6875.z;
                                        }
                                        else
                                        {
                                            _6922 = _6914;
                                        }
                                        float _27764;
                                        float _27769;
                                        float _27774;
                                        int _27779;
                                        if (_6922)
                                        {
                                            bool _6928 = _6703.y > 0.0;
                                            float _27770;
                                            if (_6928)
                                            {
                                                _27770 = _6703.z;
                                            }
                                            else
                                            {
                                                _27770 = -_6703.z;
                                            }
                                            _27779 = _6928 ? 2 : 3;
                                            _27774 = _6879;
                                            _27769 = _27770;
                                            _27764 = _6703.x;
                                        }
                                        else
                                        {
                                            bool _6946 = _6703.z > 0.0;
                                            float _27766;
                                            if (_6946)
                                            {
                                                _27766 = _6703.x;
                                            }
                                            else
                                            {
                                                _27766 = -_6703.x;
                                            }
                                            _27779 = _6946 ? 4 : 5;
                                            _27774 = _6875.z;
                                            _27769 = -_6703.y;
                                            _27764 = _27766;
                                        }
                                        _27777 = _27779;
                                        _27772 = _27774;
                                        _27767 = _27769;
                                        _27762 = _27764;
                                    }
                                    float2 _6971 = (float2(_27762, _27767) / float2(2.0 * _27772)) + float2(0.5);
                                    _6971.y = 1.0 - _6971.y;
                                    float3 _6727 = float3(fast::clamp(_6566 + (_6971 * float2(0.03125)), _6631, _6637), _6616);
                                    float _27782;
                                    do
                                    {
                                        if (_27777 == 0)
                                        {
                                            _27782 = _3081.sample_compare(_3081Smplr, _6727.xy, _6616);
                                            break;
                                        }
                                        else
                                        {
                                            if (_27777 == 1)
                                            {
                                                _27782 = _3092.sample_compare(_3092Smplr, _6727.xy, _6616);
                                                break;
                                            }
                                            else
                                            {
                                                if (_27777 == 2)
                                                {
                                                    _27782 = _3103.sample_compare(_3103Smplr, _6727.xy, _6616);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_27777 == 3)
                                                    {
                                                        _27782 = _3114.sample_compare(_3114Smplr, _6727.xy, _6616);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_27777 == 4)
                                                        {
                                                            _27782 = _3125.sample_compare(_3125Smplr, _6727.xy, _6616);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _27782 = _3132.sample_compare(_3132Smplr, _6727.xy, _6616);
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
                                    _6731 = _27761 + _27782;
                                }
                                _27799 = _27761 / float(_6657);
                                break;
                            } while(false);
                            if (_27799 <= 0.0)
                            {
                                _27926 = _27219;
                                _27925 = _27216;
                                break;
                            }
                            bool _6424 = !_6387;
                            bool _6430;
                            if (_6424)
                            {
                                _6430 = _361._m19 != 0;
                            }
                            else
                            {
                                _6430 = _6424;
                            }
                            float _27912;
                            if (_6430)
                            {
                                float _27879;
                                do
                                {
                                    float3 _7065 = fast::normalize(float3(dot(_6376, _4685._m4), dot(_6376, _4685._m5), dot(_6376, _4685._m3)));
                                    float2 _7078 = ((_7065.xy / float2(fast::max(_7065.z, 0.100000001490116119384765625))) * _5350) * _5350;
                                    float _7084 = length(_7078) / exp2(_4702.y);
                                    float _7186 = fast::clamp((_7084 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7186 <= 0.0)
                                    {
                                        _27879 = 1.0;
                                        break;
                                    }
                                    float3 _7193 = float3(_25997, 1.0);
                                    float4 _7195 = _1010.sample(_1010Smplr, _7193.xy, uint(rint(_7193.z)), level(_4702.y));
                                    float _7196 = _7195.w;
                                    float _7097 = 1.0 - _7196;
                                    float _7100 = _7186 * _7097;
                                    float _7117 = fast::clamp(ceil(((_7084 * _7100) * 2.0) * _361._m21), 1.0, 16.0 * _361._m21);
                                    float3 _7134 = float3((_7078 * _7100) * (float2(1.0) / float2(int3(_1010.get_width(), _1010.get_height(), _1010.get_array_size()).xy)), _7097) / float3(_7117);
                                    float _27874;
                                    float3 _27877;
                                    _27877 = float3(_25997, _7196);
                                    _27874 = 0.0;
                                    int _27873 = 0;
                                    for (;;)
                                    {
                                        bool _7146 = _27873 < int(_7117);
                                        bool _7152;
                                        if (_7146)
                                        {
                                            _7152 = (_27874 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7152 = _7146;
                                        }
                                        if (_7152)
                                        {
                                            float3 _7156 = _27877 + _7134;
                                            float3 _7203 = float3(_7156.xy, 1.0);
                                            _27877 = _7156;
                                            _27874 = fast::max(_27874, _1010.sample(_1010Smplr, _7203.xy, uint(rint(_7203.z)), level(_4702.y)).w - _7156.z);
                                            _27873++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _27879 = fast::clamp(1.0 - (_27874 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6437 = _27799 * _27879;
                                if (_6437 <= 0.0)
                                {
                                    _27926 = _27219;
                                    _27925 = _27216;
                                    break;
                                }
                                _27912 = _6437;
                            }
                            else
                            {
                                _27912 = _27799;
                            }
                            _27926 = _27219 + ((_6496 * _27741) * _27912);
                            _27925 = _27216 + (((_6496 * _27912) * _23865.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6376 + _4690), _27201)), _27200.w));
                            break;
                        } while(false);
                    }
                    _27218 = _27219;
                    _27215 = _27216;
                }
                else
                {
                    _27218 = float3(0.0);
                    _27215 = float3(0.0);
                }
                float3 _27214;
                float3 _27217;
                _27217 = _27218;
                _27214 = _27215;
                spvUnsafeArray<uint4, 4> _6024;
                float3 _28146;
                float3 _28147;
                for (int _27205 = 0; _27205 < _3927._m0; _27217 = _28147, _27214 = _28146, _27205++)
                {
                    _6024[0] = _3934._m1[0u];
                    _6024[1] = _3934._m1[1u];
                    _6024[2] = _3934._m1[2u];
                    _6024[3] = _3934._m1[3u];
                    if ((_6024[_27205 >> 7][(_27205 >> 5) & 3] & (1u << uint(_27205 & 31))) != 0u)
                    {
                        float3 _27708;
                        float3 _27709;
                        do
                        {
                            float3 _7279 = _3927._m1[_27205]._m0.xyz - _4685._m0;
                            float _7288 = fast::clamp(1.0 - (length(_7279) / _3927._m1[_27205]._m0.w), 0.0, 1.0);
                            if (_7288 <= 0.0)
                            {
                                _27709 = _27217;
                                _27708 = _27214;
                                break;
                            }
                            float3 _7302 = fast::normalize(_361._m2 * float4(_7279, 0.0)).xyz;
                            bool _7313 = _1033._m14 != 0;
                            float _7317 = dot(_7302, _27201);
                            float _27524;
                            if ((((_1033._m7 & 112) != int(0u)) || ((_1033._m7 & 8) != int(0u))) || _7313)
                            {
                                _27524 = abs(_7317);
                            }
                            else
                            {
                                _27524 = fast::max(0.0, _7317);
                            }
                            if ((_7288 * _27524) <= 0.0)
                            {
                                _27709 = _27217;
                                _27708 = _27214;
                                break;
                            }
                            float3 _7409 = (_3927._m1[_27205]._m1.xyz * _3927._m1[_27205]._m1.w) * _361._m13;
                            float3 _7422 = powr(fast::max(mix(float3(dot(_7409, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7409, float3(_361._m14)) * _7288, float3(0.0)), float3(2.2000000476837158203125));
                            float _27582;
                            do
                            {
                                if (_3927._m1[_27205]._m2.x < 0.0)
                                {
                                    _27582 = 1.0;
                                    break;
                                }
                                float2 _7485 = float2(int2(_3081.get_width(), _3081.get_height()));
                                float2 _7492 = _3927._m1[_27205]._m2 / _7485;
                                float3 _7502 = _4685._m0 - _3927._m1[_27205]._m0.xyz;
                                float _7514 = ((_3927._m1[_27205]._m0.w * 3.0) * (length(_7502) / _3927._m1[_27205]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7536 = (_4685._m0 + ((_4685._m1 * _7514) * (1.0 - fast::max(dot(_4685._m1, fast::normalize(-_7502)), 0.0)))) - _3927._m1[_27205]._m0.xyz;
                                float _7542 = length(_7536) / _3927._m1[_27205]._m0.w;
                                float3 _7673 = abs(_7536);
                                float _7675 = _7673.x;
                                float _7677 = _7673.y;
                                bool _7678 = _7675 >= _7677;
                                bool _7686;
                                if (_7678)
                                {
                                    _7686 = _7675 >= _7673.z;
                                }
                                else
                                {
                                    _7686 = _7678;
                                }
                                int _27527;
                                if (_7686)
                                {
                                    _27527 = (_7536.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7712 = _7677 >= _7675;
                                    bool _7720;
                                    if (_7712)
                                    {
                                        _7720 = _7677 >= _7673.z;
                                    }
                                    else
                                    {
                                        _7720 = _7712;
                                    }
                                    int _27529;
                                    if (_7720)
                                    {
                                        _27529 = (_7536.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _27529 = (_7536.z > 0.0) ? 4 : 5;
                                    }
                                    _27527 = _27529;
                                }
                                float3 _27532;
                                float3 _27537;
                                if (_27527 == 0)
                                {
                                    _27537 = float3(0.0, -1.0, 0.0);
                                    _27532 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _27533;
                                    float3 _27538;
                                    if (_27527 == 1)
                                    {
                                        _27538 = float3(0.0, -1.0, 0.0);
                                        _27533 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _27534;
                                        float3 _27539;
                                        if (_27527 == 2)
                                        {
                                            _27539 = float3(0.0, 0.0, 1.0);
                                            _27534 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7784 = _27527 == 3;
                                            float3 _27535;
                                            if (_7784)
                                            {
                                                _27535 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _27535 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_27527 == 4));
                                            }
                                            _27539 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7784));
                                            _27534 = _27535;
                                        }
                                        _27538 = _27539;
                                        _27533 = _27534;
                                    }
                                    _27537 = _27538;
                                    _27532 = _27533;
                                }
                                float2 _7554 = float2(0.5) / _7485;
                                float2 _7557 = _7492 + _7554;
                                float2 _7563 = (_7492 + float2(0.03125)) - _7554;
                                float _7570 = _7288 * fast::clamp(1.0 - (_4695 * 0.00048828125), 0.0, 1.0);
                                int _27542;
                                if (_7570 > 0.300000011920928955078125)
                                {
                                    _27542 = 1;
                                }
                                else
                                {
                                    _27542 = (_7570 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7583 = max(1, (_361._m18 / _27542));
                                float _27544;
                                _27544 = 0.0;
                                float _7657;
                                for (int _27543 = 0; _27543 < _7583; _27544 = _7657, _27543++)
                                {
                                    float3 _7629 = _7536 + (((_27532 * ((_5743 * _3346[_27543].x) - (_5741 * _3346[_27543].y))) - (_27537 * ((_5741 * _3346[_27543].x) + (_5743 * _3346[_27543].y)))) * _7514);
                                    float3 _7801 = abs(_7629);
                                    float _7803 = _7801.x;
                                    float _7805 = _7801.y;
                                    bool _7806 = _7803 >= _7805;
                                    bool _7814;
                                    if (_7806)
                                    {
                                        _7814 = _7803 >= _7801.z;
                                    }
                                    else
                                    {
                                        _7814 = _7806;
                                    }
                                    float _27545;
                                    float _27550;
                                    float _27555;
                                    int _27560;
                                    if (_7814)
                                    {
                                        bool _7820 = _7629.x > 0.0;
                                        float _27546;
                                        if (_7820)
                                        {
                                            _27546 = -_7629.z;
                                        }
                                        else
                                        {
                                            _27546 = _7629.z;
                                        }
                                        _27560 = _7820 ? 0 : 1;
                                        _27555 = _7803;
                                        _27550 = -_7629.y;
                                        _27545 = _27546;
                                    }
                                    else
                                    {
                                        bool _7840 = _7805 >= _7803;
                                        bool _7848;
                                        if (_7840)
                                        {
                                            _7848 = _7805 >= _7801.z;
                                        }
                                        else
                                        {
                                            _7848 = _7840;
                                        }
                                        float _27547;
                                        float _27552;
                                        float _27557;
                                        int _27562;
                                        if (_7848)
                                        {
                                            bool _7854 = _7629.y > 0.0;
                                            float _27553;
                                            if (_7854)
                                            {
                                                _27553 = _7629.z;
                                            }
                                            else
                                            {
                                                _27553 = -_7629.z;
                                            }
                                            _27562 = _7854 ? 2 : 3;
                                            _27557 = _7805;
                                            _27552 = _27553;
                                            _27547 = _7629.x;
                                        }
                                        else
                                        {
                                            bool _7872 = _7629.z > 0.0;
                                            float _27549;
                                            if (_7872)
                                            {
                                                _27549 = _7629.x;
                                            }
                                            else
                                            {
                                                _27549 = -_7629.x;
                                            }
                                            _27562 = _7872 ? 4 : 5;
                                            _27557 = _7801.z;
                                            _27552 = -_7629.y;
                                            _27547 = _27549;
                                        }
                                        _27560 = _27562;
                                        _27555 = _27557;
                                        _27550 = _27552;
                                        _27545 = _27547;
                                    }
                                    float2 _7897 = (float2(_27545, _27550) / float2(2.0 * _27555)) + float2(0.5);
                                    _7897.y = 1.0 - _7897.y;
                                    float3 _7653 = float3(fast::clamp(_7492 + (_7897 * float2(0.03125)), _7557, _7563), _7542);
                                    float _27565;
                                    do
                                    {
                                        if (_27560 == 0)
                                        {
                                            _27565 = _3081.sample_compare(_3081Smplr, _7653.xy, _7542);
                                            break;
                                        }
                                        else
                                        {
                                            if (_27560 == 1)
                                            {
                                                _27565 = _3092.sample_compare(_3092Smplr, _7653.xy, _7542);
                                                break;
                                            }
                                            else
                                            {
                                                if (_27560 == 2)
                                                {
                                                    _27565 = _3103.sample_compare(_3103Smplr, _7653.xy, _7542);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_27560 == 3)
                                                    {
                                                        _27565 = _3114.sample_compare(_3114Smplr, _7653.xy, _7542);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_27560 == 4)
                                                        {
                                                            _27565 = _3125.sample_compare(_3125Smplr, _7653.xy, _7542);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _27565 = _3132.sample_compare(_3132Smplr, _7653.xy, _7542);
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
                                    _7657 = _27544 + _27565;
                                }
                                _27582 = _27544 / float(_7583);
                                break;
                            } while(false);
                            if (_27582 <= 0.0)
                            {
                                _27709 = _27217;
                                _27708 = _27214;
                                break;
                            }
                            bool _7350 = !_7313;
                            bool _7356;
                            if (_7350)
                            {
                                _7356 = _361._m19 != 0;
                            }
                            else
                            {
                                _7356 = _7350;
                            }
                            float _27695;
                            if (_7356)
                            {
                                float _27662;
                                do
                                {
                                    float3 _7991 = fast::normalize(float3(dot(_7302, _4685._m4), dot(_7302, _4685._m5), dot(_7302, _4685._m3)));
                                    float2 _8004 = ((_7991.xy / float2(fast::max(_7991.z, 0.100000001490116119384765625))) * _5350) * _5350;
                                    float _8010 = length(_8004) / exp2(_4702.y);
                                    float _8112 = fast::clamp((_8010 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8112 <= 0.0)
                                    {
                                        _27662 = 1.0;
                                        break;
                                    }
                                    float3 _8119 = float3(_25997, 1.0);
                                    float4 _8121 = _1010.sample(_1010Smplr, _8119.xy, uint(rint(_8119.z)), level(_4702.y));
                                    float _8122 = _8121.w;
                                    float _8023 = 1.0 - _8122;
                                    float _8026 = _8112 * _8023;
                                    float _8043 = fast::clamp(ceil(((_8010 * _8026) * 2.0) * _361._m21), 1.0, 16.0 * _361._m21);
                                    float3 _8060 = float3((_8004 * _8026) * (float2(1.0) / float2(int3(_1010.get_width(), _1010.get_height(), _1010.get_array_size()).xy)), _8023) / float3(_8043);
                                    float _27657;
                                    float3 _27660;
                                    _27660 = float3(_25997, _8122);
                                    _27657 = 0.0;
                                    int _27656 = 0;
                                    for (;;)
                                    {
                                        bool _8072 = _27656 < int(_8043);
                                        bool _8078;
                                        if (_8072)
                                        {
                                            _8078 = (_27657 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8078 = _8072;
                                        }
                                        if (_8078)
                                        {
                                            float3 _8082 = _27660 + _8060;
                                            float3 _8129 = float3(_8082.xy, 1.0);
                                            _27660 = _8082;
                                            _27657 = fast::max(_27657, _1010.sample(_1010Smplr, _8129.xy, uint(rint(_8129.z)), level(_4702.y)).w - _8082.z);
                                            _27656++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _27662 = fast::clamp(1.0 - (_27657 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7363 = _27582 * _27662;
                                if (_7363 <= 0.0)
                                {
                                    _27709 = _27217;
                                    _27708 = _27214;
                                    break;
                                }
                                _27695 = _7363;
                            }
                            else
                            {
                                _27695 = _27582;
                            }
                            _27709 = _27217 + ((_7422 * _27524) * _27695);
                            _27708 = _27214 + (((_7422 * _27695) * _23865.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7302 + _4690), _27201)), _27200.w));
                            break;
                        } while(false);
                        _28147 = _27709;
                        _28146 = _27708;
                    }
                    else
                    {
                        _28147 = _27217;
                        _28146 = _27214;
                    }
                }
                float3 _27268;
                do
                {
                    float4 _8252 = _1435.sample(_1435Smplr, _4685._m7);
                    float3 _8260 = ((_8252.xyz * 2.0) - float3(1.0)) * _361._m15;
                    float _8178 = length(_8260);
                    if (_8178 == 0.0)
                    {
                        _27268 = _27217;
                        break;
                    }
                    float _8204 = _8178 * ((dot(_4685._m3, fast::normalize(float3x3(_361._m2[0].xyz, _361._m2[1].xyz, _361._m2[2].xyz) * _8260)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8204 == 0.0)
                    {
                        _27268 = _27217;
                        break;
                    }
                    float3 _8220 = (_4685._m0 * 0.0500000007450580596923828125) + float3(float(_361._m11) * 0.0005000000237487256526947021484375);
                    float3 _8275 = floor(_8220);
                    float3 _8278 = _8220 - _8275;
                    float3 _8286 = (_8278 * _8278) * (float3(3.0) - (_8278 * 2.0));
                    float3 _8360 = fract(_8275 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8369 = _8360 + float3(dot(_8360, _8360.yxz + float3(19.1900005340576171875)));
                    float _8371 = _8369.x;
                    float _8373 = _8369.y;
                    float _8376 = _8369.z;
                    float3 _8403 = fract((_8275 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8412 = _8403 + float3(dot(_8403, _8403.yxz + float3(19.1900005340576171875)));
                    float _8414 = _8412.x;
                    float _8416 = _8412.y;
                    float _8419 = _8412.z;
                    float _8300 = _8286.x;
                    float3 _8446 = fract((_8275 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8455 = _8446 + float3(dot(_8446, _8446.yxz + float3(19.1900005340576171875)));
                    float _8457 = _8455.x;
                    float _8459 = _8455.y;
                    float _8462 = _8455.z;
                    float3 _8489 = fract((_8275 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8498 = _8489 + float3(dot(_8489, _8489.yxz + float3(19.1900005340576171875)));
                    float _8500 = _8498.x;
                    float _8502 = _8498.y;
                    float _8505 = _8498.z;
                    float _8318 = _8286.z;
                    float3 _8532 = fract((_8275 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8541 = _8532 + float3(dot(_8532, _8532.yxz + float3(19.1900005340576171875)));
                    float _8543 = _8541.x;
                    float _8545 = _8541.y;
                    float _8548 = _8541.z;
                    float3 _8575 = fract((_8275 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8584 = _8575 + float3(dot(_8575, _8575.yxz + float3(19.1900005340576171875)));
                    float _8586 = _8584.x;
                    float _8588 = _8584.y;
                    float _8591 = _8584.z;
                    float3 _8618 = fract((_8275 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8627 = _8618 + float3(dot(_8618, _8618.yxz + float3(19.1900005340576171875)));
                    float _8629 = _8627.x;
                    float _8631 = _8627.y;
                    float _8634 = _8627.z;
                    float3 _8661 = fract((_8275 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8670 = _8661 + float3(dot(_8661, _8661.yxz + float3(19.1900005340576171875)));
                    float _8672 = _8670.x;
                    float _8674 = _8670.y;
                    float _8677 = _8670.z;
                    float _8355 = mix(mix(mix(dot(_8278, float3(-1.0) + (fract(float3((_8371 + _8373) * _8376, (_8371 + _8376) * _8373, (_8373 + _8376) * _8371)) * 2.0)), dot(_8278 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8414 + _8416) * _8419, (_8414 + _8419) * _8416, (_8416 + _8419) * _8414)) * 2.0)), _8300), mix(dot(_8278 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8457 + _8459) * _8462, (_8457 + _8462) * _8459, (_8459 + _8462) * _8457)) * 2.0)), dot(_8278 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8500 + _8502) * _8505, (_8500 + _8505) * _8502, (_8502 + _8505) * _8500)) * 2.0)), _8300), _8318), mix(mix(dot(_8278 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8543 + _8545) * _8548, (_8543 + _8548) * _8545, (_8545 + _8548) * _8543)) * 2.0)), dot(_8278 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8586 + _8588) * _8591, (_8586 + _8591) * _8588, (_8588 + _8591) * _8586)) * 2.0)), _8300), mix(dot(_8278 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8629 + _8631) * _8634, (_8629 + _8634) * _8631, (_8631 + _8634) * _8629)) * 2.0)), dot(_8278 - float3(1.0), float3(-1.0) + (fract(float3((_8672 + _8674) * _8677, (_8672 + _8677) * _8674, (_8674 + _8677) * _8672)) * 2.0)), _8300), _8318), _8286.y);
                    _27268 = _27217 + fast::max(float3(0.0), ((_6180 + _27217) * _8204) * fast::clamp(powr(1.019999980926513671875 - abs(_8355), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8727 = (_1033._m7 & 112) != int(0u);
                bool _8731 = (_1033._m7 & 8) != int(0u);
                bool _8734 = _1033._m14 != 0;
                float _8872 = 1.0 - fast::clamp(_5727 * 0.001953125, 0.0, 1.0);
                float3 _27270;
                float3 _27271;
                _27271 = _27268;
                _27270 = _27214;
                float3 _28160;
                float3 _28161;
                float _28316;
                float _27399;
                for (int _27269 = 0; _27269 < _361._m27; _27399 = _28316, _27271 = _28161, _27270 = _28160, _27269++)
                {
                    float3 _8756 = fast::normalize(_361._m2 * float4(_361._m29[_27269]._m0.xyz, 0.0)).xyz;
                    float _8760 = dot(_8756, _27201);
                    float _27367;
                    if ((_8727 || _8731) || _8734)
                    {
                        _27367 = abs(_8760);
                    }
                    else
                    {
                        _27367 = fast::max(0.0, _8760);
                    }
                    if (_27367 <= 0.0)
                    {
                        _28316 = _27399;
                        _28161 = _27271;
                        _28160 = _27270;
                        continue;
                    }
                    float _27416;
                    if (_361._m29[_27269]._m5 > 0.0)
                    {
                        float _8916 = mix(1.0, _2525.sample(_2525Smplr, (((_4685._m0.xy + (_361._m41.xy * (_361._m41.z - _4685._m0.z))) - _361._m40.xy) * _361._m40.zw), level(0.0)).x, _361._m29[_27269]._m5 * fast::clamp(1.0 - ((_4685._m0.z - _361._m41.z) * _361._m41.w), 0.0, 1.0));
                        if (_8916 <= 0.0)
                        {
                            _28316 = _27399;
                            _28161 = _27271;
                            _28160 = _27270;
                            continue;
                        }
                        _27416 = _8916;
                    }
                    else
                    {
                        _27416 = 1.0;
                    }
                    float _27394;
                    do
                    {
                        if (_361._m29[_27269]._m3 == 0)
                        {
                            _27394 = 1.0;
                            break;
                        }
                        float2 _8968 = float2(1.0) / float2(int3(_2641.get_width(), _2641.get_height(), _2641.get_array_size()).xy);
                        bool _27386;
                        float _27395;
                        int _27370 = 0;
                        for (;;)
                        {
                            if (_27370 < _361._m29[_27269]._m3)
                            {
                                int _9051 = _27370 / 4;
                                int _9053 = spvSMod(_27370, 4);
                                float4 _9069 = _361._m29[_27269]._m7[_27370] * float4(_4685._m0 + (_6126 * _361._m29[_27269]._m2[_9051][_9053]), 1.0);
                                float _9072 = _9069.x * 0.5;
                                float _9073 = _9072 + 0.5;
                                float _9076 = _9069.y * 0.5;
                                float _9077 = 0.5 - _9076;
                                float _9079 = _9069.z;
                                float3 _9080 = float3(_9073, _9077, _9079);
                                float _9096 = _8968.x * 2.0;
                                float _9097 = fast::min(fast::min(_9073, _9077), fast::min(0.5 - _9072, _9076 + 0.5)) - _9096;
                                if ((isunordered(_9097, 0.0) || _9097 < 0.0))
                                {
                                    _27370++;
                                    continue;
                                }
                                float _9145 = float(_361._m29[_27269]._m4 + _27370);
                                int _27371;
                                float _27372;
                                _27372 = 0.0;
                                _27371 = -1;
                                float _27393;
                                for (; _27371 <= 1; _27372 = _27393, _27371++)
                                {
                                    _27393 = _27372;
                                    for (int _27391 = -1; _27391 <= 1; )
                                    {
                                        float4 _9172 = float4(_9080.xy + (float2(float(_27371), float(_27391)) * _8968), _9145, _9079);
                                        _27393 += _2641.sample_compare(_2641Smplr, _9172.xy, uint(rint(_9172.z)), _9079);
                                        _27391++;
                                        continue;
                                    }
                                }
                                float _9186 = _27372 * 0.111111111938953399658203125;
                                int _9117 = _27370 + 1;
                                bool _9123 = _361._m29[_27269]._m6 > 0.0;
                                float _27373;
                                if ((_9117 == _361._m29[_27269]._m3) && _9123)
                                {
                                    _27373 = mix(1.0, _9186, fast::clamp(_9097 / _361._m29[_27269]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _27373 = _9186;
                                }
                                float _8993 = _9097 * 10.0;
                                bool _8995 = _8993 < 1.0;
                                bool _9002;
                                if (_8995)
                                {
                                    _9002 = _9117 < _361._m29[_27269]._m3;
                                }
                                else
                                {
                                    _9002 = _8995;
                                }
                                float _27383;
                                if (_9002)
                                {
                                    float4 _9211 = _361._m29[_27269]._m7[_9117] * float4(_4685._m0 + (_6126 * _361._m29[_27269]._m2[_9117 / 4][spvSMod(_9117, 4)]), 1.0);
                                    float _9214 = _9211.x * 0.5;
                                    float _9215 = _9214 + 0.5;
                                    float _9218 = _9211.y * 0.5;
                                    float _9219 = 0.5 - _9218;
                                    float _9221 = _9211.z;
                                    float3 _9222 = float3(_9215, _9219, _9221);
                                    float _9239 = fast::min(fast::min(_9215, _9219), fast::min(0.5 - _9214, _9218 + 0.5)) - _9096;
                                    float _27384;
                                    if (_9239 >= 0.0)
                                    {
                                        float _9287 = float(_361._m29[_27269]._m4 + _9117);
                                        int _27378;
                                        float _27379;
                                        _27379 = 0.0;
                                        _27378 = -1;
                                        float _27390;
                                        for (; _27378 <= 1; _27379 = _27390, _27378++)
                                        {
                                            _27390 = _27379;
                                            for (int _27388 = -1; _27388 <= 1; )
                                            {
                                                float4 _9314 = float4(_9222.xy + (float2(float(_27378), float(_27388)) * _8968), _9287, _9221);
                                                _27390 += _2641.sample_compare(_2641Smplr, _9314.xy, uint(rint(_9314.z)), _9221);
                                                _27388++;
                                                continue;
                                            }
                                        }
                                        float _9328 = _27379 * 0.111111111938953399658203125;
                                        float _27380;
                                        if (((_27370 + 2) == _361._m29[_27269]._m3) && _9123)
                                        {
                                            _27380 = mix(1.0, _9328, fast::clamp(_9239 / _361._m29[_27269]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _27380 = _9328;
                                        }
                                        _27384 = mix(_27380, _27373, _8993);
                                    }
                                    else
                                    {
                                        float _27385;
                                        if (_9123)
                                        {
                                            _27385 = mix(1.0, _27373, _8993);
                                        }
                                        else
                                        {
                                            _27385 = _27373;
                                        }
                                        _27384 = _27385;
                                    }
                                    _27383 = _27384;
                                }
                                else
                                {
                                    _27383 = _27373;
                                }
                                _27395 = _27383;
                                _27386 = true;
                                break;
                            }
                            else
                            {
                                _27395 = _27399;
                                _27386 = false;
                                break;
                            }
                        }
                        if (_27386)
                        {
                            _27394 = _27395;
                            break;
                        }
                        _27394 = 1.0;
                        break;
                    } while(false);
                    float _8802 = _27416 * _27394;
                    if (_8802 <= 0.0)
                    {
                        _28316 = _27394;
                        _28161 = _27271;
                        _28160 = _27270;
                        continue;
                    }
                    bool _8808 = !_8734;
                    bool _8814;
                    if (_8808)
                    {
                        _8814 = _361._m19 != 0;
                    }
                    else
                    {
                        _8814 = _8808;
                    }
                    bool _8820;
                    if (_8814)
                    {
                        _8820 = _5350 != 0.0;
                    }
                    else
                    {
                        _8820 = _8814;
                    }
                    float _27514;
                    if (_8820 && (_8872 > 0.0))
                    {
                        float _27469;
                        do
                        {
                            float3 _9366 = fast::normalize(float3(dot(_8756, _4685._m4), dot(_8756, _4685._m5), dot(_8756, _4685._m3)));
                            float2 _9379 = ((_9366.xy / float2(fast::max(_9366.z, 0.100000001490116119384765625))) * _5350) * _5350;
                            float _9385 = length(_9379) / exp2(_4702.y);
                            float _9487 = fast::clamp((_9385 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9487 <= 0.0)
                            {
                                _27469 = 1.0;
                                break;
                            }
                            float3 _9494 = float3(_25997, 1.0);
                            float4 _9496 = _1010.sample(_1010Smplr, _9494.xy, uint(rint(_9494.z)), level(_4702.y));
                            float _9497 = _9496.w;
                            float _9398 = 1.0 - _9497;
                            float _9401 = _9487 * _9398;
                            float _9418 = fast::clamp(ceil(((_9385 * _9401) * 2.0) * _361._m21), 1.0, 16.0 * _361._m21);
                            float3 _9435 = float3((_9379 * _9401) * (float2(1.0) / float2(int3(_1010.get_width(), _1010.get_height(), _1010.get_array_size()).xy)), _9398) / float3(_9418);
                            float _27464;
                            float3 _27467;
                            _27467 = float3(_25997, _9497);
                            _27464 = 0.0;
                            int _27463 = 0;
                            for (;;)
                            {
                                bool _9447 = _27463 < int(_9418);
                                bool _9453;
                                if (_9447)
                                {
                                    _9453 = (_27464 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9453 = _9447;
                                }
                                if (_9453)
                                {
                                    float3 _9457 = _27467 + _9435;
                                    float3 _9504 = float3(_9457.xy, 1.0);
                                    _27467 = _9457;
                                    _27464 = fast::max(_27464, _1010.sample(_1010Smplr, _9504.xy, uint(rint(_9504.z)), level(_4702.y)).w - _9457.z);
                                    _27463++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _27469 = fast::clamp(1.0 - (_27464 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8832 = _8802 * mix(1.0, _27469, _8872);
                        if (_8832 <= 0.0)
                        {
                            _28316 = _27394;
                            _28161 = _27271;
                            _28160 = _27270;
                            continue;
                        }
                        _27514 = _8832;
                    }
                    else
                    {
                        _27514 = _8802;
                    }
                    float3 _9527 = (_361._m29[_27269]._m1.xyz * _361._m29[_27269]._m1.w) * _361._m13;
                    float3 _9540 = powr(fast::max(mix(float3(dot(_9527, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9527, float3(_361._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _28316 = _27394;
                    _28161 = _27271 + ((_9540 * _27367) * _27514);
                    _28160 = _27270 + (((_9540 * _27514) * _23865.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8756 + _4690), _27201)), _27200.w));
                }
                _27278 = _27270;
                _27273 = _27271;
                _27272 = _6180;
            }
            else
            {
                _27278 = float3(0.0);
                _27273 = float3(0.0);
                _27272 = float3(0.0);
            }
            float3 _27287;
            float3 _27288;
            float3 _27289;
            if (_5729 > 0.0)
            {
                float3 _5767 = float3(_5729);
                bool _9592;
                if (_4624)
                {
                    _9592 = (_1033._m7 & 120) == 0;
                }
                else
                {
                    _9592 = _4624;
                }
                float3 _9595 = fast::normalize(_4685._m1);
                float3 _27275;
                _27275 = float3(0.0);
                float3 _28162;
                for (int _27274 = 0; _27274 < _361._m27; _27275 = _28162, _27274++)
                {
                    float _9608 = dot(_361._m29[_27274]._m0.xyz, _9595);
                    float _27345;
                    if (_9592)
                    {
                        _27345 = fast::max(0.0, _9608);
                    }
                    else
                    {
                        _27345 = abs(_9608);
                    }
                    if (_27345 <= 0.0)
                    {
                        _28162 = _27275;
                        continue;
                    }
                    float _27347;
                    if (_361._m29[_27274]._m5 > 0.0)
                    {
                        _27347 = mix(1.0, _2525.sample(_2525Smplr, (((_4685._m0.xy + (_361._m41.xy * (_361._m41.z - _4685._m0.z))) - _361._m40.xy) * _361._m40.zw), level(0.0)).x, _361._m29[_27274]._m5 * fast::clamp(1.0 - ((_4685._m0.z - _361._m41.z) * _361._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _27347 = 1.0;
                    }
                    float _27360;
                    if (_27347 > 0.0)
                    {
                        float _27350;
                        do
                        {
                            int _9724 = _361._m29[_27274]._m3 - 1;
                            if (_9724 < 0)
                            {
                                _27350 = 1.0;
                                break;
                            }
                            float4 _9805 = _361._m29[_27274]._m7[_9724] * float4(_4685._m0 + (_9595 * _361._m29[_27274]._m2[_9724 / 4][spvSMod(_9724, 4)]), 1.0);
                            float _9808 = _9805.x * 0.5;
                            float _9809 = _9808 + 0.5;
                            float _9812 = _9805.y * 0.5;
                            float _9813 = 0.5 - _9812;
                            float _9815 = _9805.z;
                            float _9833 = fast::min(fast::min(_9809, _9813), fast::min(0.5 - _9808, _9812 + 0.5)) - ((float2(1.0) / float2(int3(_2641.get_width(), _2641.get_height(), _2641.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9833, 0.0) || _9833 < 0.0))
                            {
                                _27350 = 1.0;
                                break;
                            }
                            float4 _9760 = float4(_9809, _9813, float(_361._m29[_27274]._m4 + _9724), _9815);
                            float _9762 = _2641.sample_compare(_2641Smplr, _9760.xy, uint(rint(_9760.z)), _9815);
                            float _27349;
                            if (_361._m29[_27274]._m6 > 0.0)
                            {
                                _27349 = mix(1.0, _9762, fast::clamp(_9833 / _361._m29[_27274]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _27349 = _9762;
                            }
                            _27350 = _27349;
                            break;
                        } while(false);
                        _27360 = _27347 * _27350;
                    }
                    else
                    {
                        _27360 = _27347;
                    }
                    float3 _9855 = (_361._m29[_27274]._m1.xyz * _361._m29[_27274]._m1.w) * _361._m13;
                    _28162 = _27275 + ((powr(fast::max(mix(float3(dot(_9855, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9855, float3(_361._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _27345) * _27360);
                }
                _27289 = mix(_27272, _4685._m9, _5767);
                _27288 = mix(_27273, _4685._m10 + _27275, _5767);
                _27287 = _27278 * (1.0 - _5729);
            }
            else
            {
                _27289 = _27272;
                _27288 = _27273;
                _27287 = _27278;
            }
            float4 _4760 = out.m_4619;
            float3 _9889 = powr(fast::max((powr(fast::max(_4760.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_27289 + _27288)) + _27287, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_4619.x = _9889.x;
            out.m_4619.y = _9889.y;
            out.m_4619.z = _9889.z;
            float4 _4773 = out.m_4619;
            float _9897 = _361._m6.w * _361._m34;
            float3 _9971 = transpose(float3x3(_361._m2[0].xyz, _361._m2[1].xyz, _361._m2[2].xyz)) * _361._m2[3].xyz;
            float3 _9972 = -_9971;
            float _9924 = _9972.z;
            float _9928 = fast::min(_9924, _4685._m0.z);
            float _9932 = fast::max(_9924, _4685._m0.z);
            float _9935 = _9932 - _9928;
            float _27336;
            if (_9935 > 1.0)
            {
                _27336 = ((fast::min(_9932, _361._m35) - fast::min(_9928, _361._m35)) + (_361._m37 * (exp((-fast::max(fast::max(_9928, _361._m35) - _361._m35, 0.0)) / _361._m37) - exp((-fast::max(fast::max(_9932, _361._m35) - _361._m35, 0.0)) / _361._m37)))) / _9935;
            }
            else
            {
                _27336 = exp((-fast::max((0.5 * (_9928 + _9932)) - _361._m35, 0.0)) / _361._m37);
            }
            float3 _4786 = mix(_4773.xyz, _361._m6.xyz, float3(_9897 * smoothstep(_361._m7.x, fast::max(_361._m7.y, _361._m7.x + 1.0), _4695 * mix(_27336, 1.0, _361._m36))));
            out.m_4619.x = _4786.x;
            out.m_4619.y = _4786.y;
            out.m_4619.z = _4786.z;
            float _27341;
            do
            {
                if (_361._m6.w <= 0.0)
                {
                    _27341 = 0.0;
                    break;
                }
                float _27337;
                do
                {
                    if (_361._m28.y <= 0.0)
                    {
                        _27337 = 0.0;
                        break;
                    }
                    _27337 = smoothstep(_361._m28.x, fast::max(_361._m28.y, _361._m28.x + 1.0), distance(_9972, _4685._m0));
                    break;
                } while(false);
                float _27340;
                do
                {
                    if (_361._m7.w <= 0.0)
                    {
                        _27340 = 0.0;
                        break;
                    }
                    float _27339;
                    _27339 = 0.0;
                    for (int _27338 = 0; _27338 < 16; )
                    {
                        float2 _10139 = mix(_9972.xy, _4685._m0.xy, float2((float(_27338) + 0.5) * 0.0625));
                        float2 _10150 = fast::min(_10139 - _361._m8.xy, _361._m8.zw - _10139);
                        _27339 += (1.0 - smoothstep(0.0, _361._m7.w, fast::min(_10150.x, _10150.y)));
                        _27338++;
                        continue;
                    }
                    _27340 = 1.0 - exp(-(((_27339 * 0.375) * distance(_9972.xy, _4685._m0.xy)) / _361._m7.w));
                    break;
                } while(false);
                _27341 = _361._m6.w * fast::max(_27337, _27340);
                break;
            } while(false);
            if (_27341 > 0.0)
            {
                float4 _4802 = out.m_4619;
                float3 _10190 = fast::normalize(_4685._m0 + _9971);
                float4 _10224 = _933.sample(_933Smplr, float3(-_10190.x, _10190.yz));
                float _10247 = fast::max(dot(_10190, _361._m31.xyz), 0.0);
                float _10251 = 1.0 - abs(_10190.z);
                float _27343;
                do
                {
                    if (_361._m7.z <= 0.0)
                    {
                        _27343 = 0.0;
                        break;
                    }
                    float3 _10306 = fast::normalize(_10190);
                    float _10308 = _10306.z;
                    float _27342;
                    if (_10308 > 0.0)
                    {
                        _27342 = fast::clamp((fast::max(_361._m35 - _9924, 0.0) + (_361._m37 * exp((-fast::max(fast::max(_9924, _361._m35) - _361._m35, 0.0)) / _361._m37))) / (_10308 * _361._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _27342 = 1.0;
                    }
                    _27343 = (_9897 * (1.0 - smoothstep(0.0, _361._m7.z, _10308))) * mix(_27342, 1.0, _361._m36);
                    break;
                } while(false);
                float3 _4810 = mix(_4802.xyz, mix((_10224.xyz * _361._m30.xyz) + (_361._m33.xyz * ((((((_10247 * _10247) * _10247) * _10247) * _10251) * _10251) + (0.5 * powr(_10247, 64.0)))), _361._m6.xyz, float3(fast::max(_27343, _361._m6.w * _361._m30.w))), float3(_27341));
                out.m_4619.x = _4810.x;
                out.m_4619.y = _4810.y;
                out.m_4619.z = _4810.z;
            }
        }
        else
        {
            bool _4823 = (_1033._m14 & 6291456) != 0;
            bool _4829;
            if (_4823)
            {
                _4829 = _3934._m2 >= 0;
            }
            else
            {
                _4829 = _4823;
            }
            bool _4837;
            if (_4829)
            {
                _4837 = _3934._m3 != 0;
            }
            else
            {
                _4837 = _4829;
            }
            float2 _26000;
            if (_4829)
            {
                _26000 = gl_FragCoord.xy / float2(_361._m0.zw);
            }
            else
            {
                _26000 = _25997;
            }
            float2 _26007;
            if (_4837)
            {
                float2 _24115 = _26000;
                _24115.x = 1.0 - _26000.x;
                _26007 = _24115;
            }
            else
            {
                _26007 = _26000;
            }
            bool _4869;
            if (_4829)
            {
                _4869 = (_1033._m14 & 16384) == 16384;
            }
            else
            {
                _4869 = _4829;
            }
            float2 _26008;
            if (_4869)
            {
                float3 _4875 = fast::normalize(_4685._m3);
                float3 _10393 = float3(_25997, 1.0);
                float4 _10394 = _1010.sample(_1010Smplr, _10393.xy, uint(rint(_10393.z)));
                float2 _4907 = (fast::normalize(float3x3(_4685._m4, _4685._m5, _4875) * (((_10394.xyz * 2.0) - float3(1.0)) * float3(_1033._m9, _1033._m9, 1.0))) - _4875).xy * _1033._m23;
                float _4910 = -_4907.y;
                float2 _24118 = _4907;
                _24118.y = _4910;
                float2 _26004;
                if (_4837)
                {
                    _26004 = float2(-_4907.x, _4910);
                }
                else
                {
                    _26004 = _24118;
                }
                _26008 = _26007 + _26004;
            }
            else
            {
                _26008 = _26007;
            }
            float2 _26013;
            if ((_1033._m14 & 32768) == 32768)
            {
                float4 _4953 = _4940.sample(_4940Smplr, (select(_26008, _4685._m6, bool2(_4829)) + float2((float(_361._m11) * _1033._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4959 = (_4953.xy - float2(0.5)) * _1033._m6.y;
                float2 _26014;
                if (_4829)
                {
                    float2 _4966 = dfdx(_4685._m6);
                    float2 _4970 = dfdy(_4685._m6);
                    float _4973 = _4966.x;
                    float _4975 = _4970.y;
                    float _4978 = _4970.x;
                    float _4980 = _4966.y;
                    float _4982 = (_4973 * _4975) - (_4978 * _4980);
                    float2 _26015;
                    if (abs(_4982) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4993 = _4959.x;
                        float _4998 = _4959.y;
                        float2 _5015 = float2((_4975 * _4993) - (_4978 * _4998), (_4973 * _4998) - (_4980 * _4993)) / float2(_4982);
                        float2 _26011;
                        if (_4837)
                        {
                            float2 _24136 = _5015;
                            _24136.x = -_5015.x;
                            _26011 = _24136;
                        }
                        else
                        {
                            _26011 = _5015;
                        }
                        _26015 = _26008 + (_26011 / float2(_361._m0.zw));
                    }
                    else
                    {
                        _26015 = _26008;
                    }
                    _26014 = _26015;
                }
                else
                {
                    _26014 = _26008 + _4959;
                }
                _26013 = _26014;
            }
            else
            {
                _26013 = _26008;
            }
            float4 _26031;
            if (_4829)
            {
                float3 _5045 = float3(_26013, float(_3934._m2));
                _26031 = float4(_4666.sample(_4666Smplr, _5045.xy, uint(rint(_5045.z))).xyz, 1.0);
            }
            else
            {
                float4 _26032;
                if ((_1033._m14 & 33554432) == 33554432)
                {
                    float3 _10464 = transpose(float3x3(_361._m2[0].xyz, _361._m2[1].xyz, _361._m2[2].xyz)) * _361._m2[3].xyz;
                    float3 _10465 = -_10464;
                    float3 _10420 = fast::normalize(_4685._m0 + _10464);
                    float3 _10425 = faceforward(fast::normalize(_4685._m1), _10420, _4685._m1);
                    float _10430 = fast::clamp(1.0 + dot(_10425, _10420), 0.0, 1.0);
                    float3 _10433 = reflect(_10420, _10425);
                    float4 _10481 = _933.sample(_933Smplr, float3(-_10433.x, _10433.yz));
                    float _10504 = fast::max(dot(_10433, _361._m31.xyz), 0.0);
                    float _10508 = 1.0 - abs(_10433.z);
                    float _26030;
                    do
                    {
                        if (_361._m7.z <= 0.0)
                        {
                            _26030 = 0.0;
                            break;
                        }
                        float3 _10563 = fast::normalize(_10433);
                        float _10565 = _10563.z;
                        float _26029;
                        if (_10565 > 0.0)
                        {
                            float _10569 = _10465.z;
                            _26029 = fast::clamp((fast::max(_361._m35 - _10569, 0.0) + (_361._m37 * exp((-fast::max(fast::max(_10569, _361._m35) - _361._m35, 0.0)) / _361._m37))) / (_10565 * _361._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _26029 = 1.0;
                        }
                        _26030 = ((_361._m6.w * _361._m34) * (1.0 - smoothstep(0.0, _361._m7.z, _10565))) * mix(_26029, 1.0, _361._m36);
                        break;
                    } while(false);
                    float3 _10492 = mix((_10481.xyz * _361._m30.xyz) + (_361._m33.xyz * ((((((_10504 * _10504) * _10504) * _10504) * _10508) * _10508) + (0.5 * powr(_10504, 64.0)))), _361._m6.xyz, float3(fast::max(_26030, _361._m6.w * _361._m30.w)));
                    _26032 = float4(_10492, mix(0.07999999821186065673828125, 1.0, (((_10430 * _10430) * _10430) * _10430) * _10430));
                }
                else
                {
                    float4 _26033;
                    if ((_1033._m14 & 67108864) == 67108864)
                    {
                        bool _5079 = (_1033._m14 & 16777216) == 16777216;
                        bool _5087;
                        if (_5079)
                        {
                            _5087 = _4695 >= _1033._m25;
                        }
                        else
                        {
                            _5087 = _5079;
                        }
                        if (_5087)
                        {
                            discard_fragment();
                        }
                        float2 _10742 = float2(_4685._m0.x - _1033._m28, _1033._m29 - _4685._m0.y) * _1033._m30;
                        float2 _10746 = fast::clamp(_10742, float2(0.0), float2(1.0));
                        float4 _10749 = _1170.sample(_1170Smplr, _10746);
                        float2 _10751 = _4685._m0.xy * 1.7000000476837158203125;
                        float2 _11300 = fract(_10751);
                        int2 _11303 = int2(floor(_10751));
                        float2 _11311 = (_11300 * _11300) * (float2(3.0) - (_11300 * 2.0));
                        uint2 _11356 = (uint2(_11303) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11358 = _11356.y;
                        uint _11362 = _11356.x + (_11358 * 1664525u);
                        uint2 _28364 = uint2(_11362, _11358 + (_11362 * 1664525u));
                        uint2 _11375 = _28364 ^ (_28364 >> uint2(16u));
                        uint _11377 = _11375.y;
                        uint _11381 = _11375.x + (_11377 * 1664525u);
                        uint2 _28365 = uint2(_11381, _11377 + (_11381 * 1664525u));
                        uint2 _11394 = _28365 ^ (_28365 >> uint2(16u));
                        uint2 _11408 = (uint2(_11303 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11410 = _11408.y;
                        uint _11414 = _11408.x + (_11410 * 1664525u);
                        uint2 _28366 = uint2(_11414, _11410 + (_11414 * 1664525u));
                        uint2 _11427 = _28366 ^ (_28366 >> uint2(16u));
                        uint _11429 = _11427.y;
                        uint _11433 = _11427.x + (_11429 * 1664525u);
                        uint2 _28367 = uint2(_11433, _11429 + (_11433 * 1664525u));
                        uint2 _11446 = _28367 ^ (_28367 >> uint2(16u));
                        uint2 _11460 = (uint2(_11303 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11462 = _11460.y;
                        uint _11466 = _11460.x + (_11462 * 1664525u);
                        uint2 _28368 = uint2(_11466, _11462 + (_11466 * 1664525u));
                        uint2 _11479 = _28368 ^ (_28368 >> uint2(16u));
                        uint _11481 = _11479.y;
                        uint _11485 = _11479.x + (_11481 * 1664525u);
                        uint2 _28369 = uint2(_11485, _11481 + (_11485 * 1664525u));
                        uint2 _11498 = _28369 ^ (_28369 >> uint2(16u));
                        uint2 _11512 = (uint2(_11303 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11514 = _11512.y;
                        uint _11518 = _11512.x + (_11514 * 1664525u);
                        uint2 _28370 = uint2(_11518, _11514 + (_11518 * 1664525u));
                        uint2 _11531 = _28370 ^ (_28370 >> uint2(16u));
                        uint _11533 = _11531.y;
                        uint _11537 = _11531.x + (_11533 * 1664525u);
                        uint2 _28371 = uint2(_11537, _11533 + (_11537 * 1664525u));
                        uint2 _11550 = _28371 ^ (_28371 >> uint2(16u));
                        float _11338 = _11311.x;
                        float2 _10758 = (_4685._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _11570 = fract(_10758);
                        int2 _11573 = int2(floor(_10758));
                        float2 _11581 = (_11570 * _11570) * (float2(3.0) - (_11570 * 2.0));
                        uint2 _11626 = (uint2(_11573) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11628 = _11626.y;
                        uint _11632 = _11626.x + (_11628 * 1664525u);
                        uint2 _28372 = uint2(_11632, _11628 + (_11632 * 1664525u));
                        uint2 _11645 = _28372 ^ (_28372 >> uint2(16u));
                        uint _11647 = _11645.y;
                        uint _11651 = _11645.x + (_11647 * 1664525u);
                        uint2 _28373 = uint2(_11651, _11647 + (_11651 * 1664525u));
                        uint2 _11664 = _28373 ^ (_28373 >> uint2(16u));
                        uint2 _11678 = (uint2(_11573 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11680 = _11678.y;
                        uint _11684 = _11678.x + (_11680 * 1664525u);
                        uint2 _28374 = uint2(_11684, _11680 + (_11684 * 1664525u));
                        uint2 _11697 = _28374 ^ (_28374 >> uint2(16u));
                        uint _11699 = _11697.y;
                        uint _11703 = _11697.x + (_11699 * 1664525u);
                        uint2 _28375 = uint2(_11703, _11699 + (_11703 * 1664525u));
                        uint2 _11716 = _28375 ^ (_28375 >> uint2(16u));
                        uint2 _11730 = (uint2(_11573 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11732 = _11730.y;
                        uint _11736 = _11730.x + (_11732 * 1664525u);
                        uint2 _28376 = uint2(_11736, _11732 + (_11736 * 1664525u));
                        uint2 _11749 = _28376 ^ (_28376 >> uint2(16u));
                        uint _11751 = _11749.y;
                        uint _11755 = _11749.x + (_11751 * 1664525u);
                        uint2 _28377 = uint2(_11755, _11751 + (_11755 * 1664525u));
                        uint2 _11768 = _28377 ^ (_28377 >> uint2(16u));
                        uint2 _11782 = (uint2(_11573 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11784 = _11782.y;
                        uint _11788 = _11782.x + (_11784 * 1664525u);
                        uint2 _28378 = uint2(_11788, _11784 + (_11788 * 1664525u));
                        uint2 _11801 = _28378 ^ (_28378 >> uint2(16u));
                        uint _11803 = _11801.y;
                        uint _11807 = _11801.x + (_11803 * 1664525u);
                        uint2 _28379 = uint2(_11807, _11803 + (_11807 * 1664525u));
                        uint2 _11820 = _28379 ^ (_28379 >> uint2(16u));
                        float _11608 = _11581.x;
                        float _10767 = ((_10749.z * 255.0) - 128.0) * 0.25;
                        float _10770 = _10767 + (((mix(mix(float((_11394.x ^ _11394.y) >> 8u) * 5.9604644775390625e-08, float((_11446.x ^ _11446.y) >> 8u) * 5.9604644775390625e-08, _11338), mix(float((_11498.x ^ _11498.y) >> 8u) * 5.9604644775390625e-08, float((_11550.x ^ _11550.y) >> 8u) * 5.9604644775390625e-08, _11338), _11311.y) - 0.5) * 0.5) + ((mix(mix(float((_11664.x ^ _11664.y) >> 8u) * 5.9604644775390625e-08, float((_11716.x ^ _11716.y) >> 8u) * 5.9604644775390625e-08, _11608), mix(float((_11768.x ^ _11768.y) >> 8u) * 5.9604644775390625e-08, float((_11820.x ^ _11820.y) >> 8u) * 5.9604644775390625e-08, _11608), _11581.y) - 0.5) * 0.89999997615814208984375));
                        float _10773 = fast::max(fwidth(_10770), 0.0199999995529651641845703125);
                        float _10777 = _10749.x * 15.9375;
                        float _10782 = smoothstep(-_10773, _10773, _10770);
                        float2 _10786 = (_4685._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _11840 = fract(_10786);
                        int2 _11843 = int2(floor(_10786));
                        float2 _11851 = (_11840 * _11840) * (float2(3.0) - (_11840 * 2.0));
                        uint2 _11896 = (uint2(_11843) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11898 = _11896.y;
                        uint _11902 = _11896.x + (_11898 * 1664525u);
                        uint2 _28382 = uint2(_11902, _11898 + (_11902 * 1664525u));
                        uint2 _11915 = _28382 ^ (_28382 >> uint2(16u));
                        uint _11917 = _11915.y;
                        uint _11921 = _11915.x + (_11917 * 1664525u);
                        uint2 _28383 = uint2(_11921, _11917 + (_11921 * 1664525u));
                        uint2 _11934 = _28383 ^ (_28383 >> uint2(16u));
                        uint2 _11948 = (uint2(_11843 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11950 = _11948.y;
                        uint _11954 = _11948.x + (_11950 * 1664525u);
                        uint2 _28384 = uint2(_11954, _11950 + (_11954 * 1664525u));
                        uint2 _11967 = _28384 ^ (_28384 >> uint2(16u));
                        uint _11969 = _11967.y;
                        uint _11973 = _11967.x + (_11969 * 1664525u);
                        uint2 _28385 = uint2(_11973, _11969 + (_11973 * 1664525u));
                        uint2 _11986 = _28385 ^ (_28385 >> uint2(16u));
                        uint2 _12000 = (uint2(_11843 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12002 = _12000.y;
                        uint _12006 = _12000.x + (_12002 * 1664525u);
                        uint2 _28386 = uint2(_12006, _12002 + (_12006 * 1664525u));
                        uint2 _12019 = _28386 ^ (_28386 >> uint2(16u));
                        uint _12021 = _12019.y;
                        uint _12025 = _12019.x + (_12021 * 1664525u);
                        uint2 _28387 = uint2(_12025, _12021 + (_12025 * 1664525u));
                        uint2 _12038 = _28387 ^ (_28387 >> uint2(16u));
                        uint2 _12052 = (uint2(_11843 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12054 = _12052.y;
                        uint _12058 = _12052.x + (_12054 * 1664525u);
                        uint2 _28388 = uint2(_12058, _12054 + (_12058 * 1664525u));
                        uint2 _12071 = _28388 ^ (_28388 >> uint2(16u));
                        uint _12073 = _12071.y;
                        uint _12077 = _12071.x + (_12073 * 1664525u);
                        uint2 _28389 = uint2(_12077, _12073 + (_12077 * 1664525u));
                        uint2 _12090 = _28389 ^ (_28389 >> uint2(16u));
                        float _11878 = _11851.x;
                        float _11887 = mix(mix(float((_11934.x ^ _11934.y) >> 8u) * 5.9604644775390625e-08, float((_11986.x ^ _11986.y) >> 8u) * 5.9604644775390625e-08, _11878), mix(float((_12038.x ^ _12038.y) >> 8u) * 5.9604644775390625e-08, float((_12090.x ^ _12090.y) >> 8u) * 5.9604644775390625e-08, _11878), _11851.y);
                        float2 _10802 = (_4685._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _12110 = fract(_10802);
                        int2 _12113 = int2(floor(_10802));
                        float2 _12121 = (_12110 * _12110) * (float2(3.0) - (_12110 * 2.0));
                        uint2 _12166 = (uint2(_12113) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12168 = _12166.y;
                        uint _12172 = _12166.x + (_12168 * 1664525u);
                        uint2 _28390 = uint2(_12172, _12168 + (_12172 * 1664525u));
                        uint2 _12185 = _28390 ^ (_28390 >> uint2(16u));
                        uint _12187 = _12185.y;
                        uint _12191 = _12185.x + (_12187 * 1664525u);
                        uint2 _28391 = uint2(_12191, _12187 + (_12191 * 1664525u));
                        uint2 _12204 = _28391 ^ (_28391 >> uint2(16u));
                        uint2 _12218 = (uint2(_12113 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12220 = _12218.y;
                        uint _12224 = _12218.x + (_12220 * 1664525u);
                        uint2 _28392 = uint2(_12224, _12220 + (_12224 * 1664525u));
                        uint2 _12237 = _28392 ^ (_28392 >> uint2(16u));
                        uint _12239 = _12237.y;
                        uint _12243 = _12237.x + (_12239 * 1664525u);
                        uint2 _28393 = uint2(_12243, _12239 + (_12243 * 1664525u));
                        uint2 _12256 = _28393 ^ (_28393 >> uint2(16u));
                        uint2 _12270 = (uint2(_12113 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12272 = _12270.y;
                        uint _12276 = _12270.x + (_12272 * 1664525u);
                        uint2 _28394 = uint2(_12276, _12272 + (_12276 * 1664525u));
                        uint2 _12289 = _28394 ^ (_28394 >> uint2(16u));
                        uint _12291 = _12289.y;
                        uint _12295 = _12289.x + (_12291 * 1664525u);
                        uint2 _28395 = uint2(_12295, _12291 + (_12295 * 1664525u));
                        uint2 _12308 = _28395 ^ (_28395 >> uint2(16u));
                        uint2 _12322 = (uint2(_12113 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12324 = _12322.y;
                        uint _12328 = _12322.x + (_12324 * 1664525u);
                        uint2 _28396 = uint2(_12328, _12324 + (_12328 * 1664525u));
                        uint2 _12341 = _28396 ^ (_28396 >> uint2(16u));
                        uint _12343 = _12341.y;
                        uint _12347 = _12341.x + (_12343 * 1664525u);
                        uint2 _28397 = uint2(_12347, _12343 + (_12347 * 1664525u));
                        uint2 _12360 = _28397 ^ (_28397 >> uint2(16u));
                        float _12148 = _12121.x;
                        float _10806 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _11887), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _11887), _10770) * (1.0 - _10782)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_12204.x ^ _12204.y) >> 8u) * 5.9604644775390625e-08, float((_12256.x ^ _12256.y) >> 8u) * 5.9604644775390625e-08, _12148), mix(float((_12308.x ^ _12308.y) >> 8u) * 5.9604644775390625e-08, float((_12360.x ^ _12360.y) >> 8u) * 5.9604644775390625e-08, _12148), _12121.y)));
                        float2 _10808 = _4685._m0.xy * 0.23299999535083770751953125;
                        float2 _12375 = dfdx(_10808);
                        float2 _12377 = dfdy(_10808);
                        float _12382 = float(int2(_1166.get_width(), _1166.get_height()).x);
                        float _12396 = (0.5 * exp2(log2(fast::max(fast::max(length(_12375), length(_12377)) * _12382, 1.0)))) / _12382;
                        float2 _12404 = fast::clamp(fract(_10808), float2(_12396), float2(1.0 - _12396));
                        float3 _12419 = _1166.sample(_1166Smplr, float2(_12404.x, _12404.y * 0.5), gradient2d(_12375 * float2(1.0, 0.5), _12377 * float2(1.0, 0.5))).xyz;
                        float2 _10818 = (float2(_4685._m0.y, -_4685._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _12429 = dfdx(_10818);
                        float2 _12431 = dfdy(_10818);
                        float _12436 = float(int2(_1166.get_width(), _1166.get_height()).x);
                        float _12450 = (0.5 * exp2(log2(fast::max(fast::max(length(_12429), length(_12431)) * _12436, 1.0)))) / _12436;
                        float2 _12458 = fast::clamp(fract(_10818), float2(_12450), float2(1.0 - _12450));
                        float2 _10832 = float2(1.0) / float2(int2(_1170.get_width(), _1170.get_height()));
                        float2 _10837 = float2(_10832.x, 0.0);
                        float2 _10854 = float2(0.0, _10832.y);
                        float _10872 = floor((_10749.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _10893 = (_4685._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _12488 = fract(_10893);
                        int2 _12491 = int2(floor(_10893));
                        float2 _12499 = (_12488 * _12488) * (float2(3.0) - (_12488 * 2.0));
                        uint2 _12544 = (uint2(_12491) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12546 = _12544.y;
                        uint _12550 = _12544.x + (_12546 * 1664525u);
                        uint2 _28398 = uint2(_12550, _12546 + (_12550 * 1664525u));
                        uint2 _12563 = _28398 ^ (_28398 >> uint2(16u));
                        uint _12565 = _12563.y;
                        uint _12569 = _12563.x + (_12565 * 1664525u);
                        uint2 _28399 = uint2(_12569, _12565 + (_12569 * 1664525u));
                        uint2 _12582 = _28399 ^ (_28399 >> uint2(16u));
                        uint2 _12596 = (uint2(_12491 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12598 = _12596.y;
                        uint _12602 = _12596.x + (_12598 * 1664525u);
                        uint2 _28400 = uint2(_12602, _12598 + (_12602 * 1664525u));
                        uint2 _12615 = _28400 ^ (_28400 >> uint2(16u));
                        uint _12617 = _12615.y;
                        uint _12621 = _12615.x + (_12617 * 1664525u);
                        uint2 _28401 = uint2(_12621, _12617 + (_12621 * 1664525u));
                        uint2 _12634 = _28401 ^ (_28401 >> uint2(16u));
                        uint2 _12648 = (uint2(_12491 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12650 = _12648.y;
                        uint _12654 = _12648.x + (_12650 * 1664525u);
                        uint2 _28402 = uint2(_12654, _12650 + (_12654 * 1664525u));
                        uint2 _12667 = _28402 ^ (_28402 >> uint2(16u));
                        uint _12669 = _12667.y;
                        uint _12673 = _12667.x + (_12669 * 1664525u);
                        uint2 _28403 = uint2(_12673, _12669 + (_12673 * 1664525u));
                        uint2 _12686 = _28403 ^ (_28403 >> uint2(16u));
                        uint2 _12700 = (uint2(_12491 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12702 = _12700.y;
                        uint _12706 = _12700.x + (_12702 * 1664525u);
                        uint2 _28404 = uint2(_12706, _12702 + (_12706 * 1664525u));
                        uint2 _12719 = _28404 ^ (_28404 >> uint2(16u));
                        uint _12721 = _12719.y;
                        uint _12725 = _12719.x + (_12721 * 1664525u);
                        uint2 _28405 = uint2(_12725, _12721 + (_12725 * 1664525u));
                        uint2 _12738 = _28405 ^ (_28405 >> uint2(16u));
                        float _12526 = _12499.x;
                        float _10897 = ((_10777 - _10767) * ((dot(float2(_1170.sample(_1170Smplr, (_10746 + _10837)).z - _1170.sample(_1170Smplr, (_10746 - _10837)).z, _1170.sample(_1170Smplr, (_10746 - _10854)).z - _1170.sample(_1170Smplr, (_10746 + _10854)).z), float2(-sin(_10872), cos(_10872))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_12582.x ^ _12582.y) >> 8u) * 5.9604644775390625e-08, float((_12634.x ^ _12634.y) >> 8u) * 5.9604644775390625e-08, _12526), mix(float((_12686.x ^ _12686.y) >> 8u) * 5.9604644775390625e-08, float((_12738.x ^ _12738.y) >> 8u) * 5.9604644775390625e-08, _12526), _12499.y) - 0.5));
                        float _10900 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _10777);
                        float2 _10914 = (_4685._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _12758 = fract(_10914);
                        int2 _12761 = int2(floor(_10914));
                        float2 _12769 = (_12758 * _12758) * (float2(3.0) - (_12758 * 2.0));
                        uint2 _12814 = (uint2(_12761) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12816 = _12814.y;
                        uint _12820 = _12814.x + (_12816 * 1664525u);
                        uint2 _28406 = uint2(_12820, _12816 + (_12820 * 1664525u));
                        uint2 _12833 = _28406 ^ (_28406 >> uint2(16u));
                        uint _12835 = _12833.y;
                        uint _12839 = _12833.x + (_12835 * 1664525u);
                        uint2 _28407 = uint2(_12839, _12835 + (_12839 * 1664525u));
                        uint2 _12852 = _28407 ^ (_28407 >> uint2(16u));
                        uint2 _12866 = (uint2(_12761 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12868 = _12866.y;
                        uint _12872 = _12866.x + (_12868 * 1664525u);
                        uint2 _28408 = uint2(_12872, _12868 + (_12872 * 1664525u));
                        uint2 _12885 = _28408 ^ (_28408 >> uint2(16u));
                        uint _12887 = _12885.y;
                        uint _12891 = _12885.x + (_12887 * 1664525u);
                        uint2 _28409 = uint2(_12891, _12887 + (_12891 * 1664525u));
                        uint2 _12904 = _28409 ^ (_28409 >> uint2(16u));
                        uint2 _12918 = (uint2(_12761 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12920 = _12918.y;
                        uint _12924 = _12918.x + (_12920 * 1664525u);
                        uint2 _28410 = uint2(_12924, _12920 + (_12924 * 1664525u));
                        uint2 _12937 = _28410 ^ (_28410 >> uint2(16u));
                        uint _12939 = _12937.y;
                        uint _12943 = _12937.x + (_12939 * 1664525u);
                        uint2 _28411 = uint2(_12943, _12939 + (_12943 * 1664525u));
                        uint2 _12956 = _28411 ^ (_28411 >> uint2(16u));
                        uint2 _12970 = (uint2(_12761 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12972 = _12970.y;
                        uint _12976 = _12970.x + (_12972 * 1664525u);
                        uint2 _28412 = uint2(_12976, _12972 + (_12976 * 1664525u));
                        uint2 _12989 = _28412 ^ (_28412 >> uint2(16u));
                        uint _12991 = _12989.y;
                        uint _12995 = _12989.x + (_12991 * 1664525u);
                        uint2 _28413 = uint2(_12995, _12991 + (_12995 * 1664525u));
                        uint2 _13008 = _28413 ^ (_28413 >> uint2(16u));
                        float _12796 = _12769.x;
                        float2 _10929 = (_4685._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _13028 = fract(_10929);
                        int2 _13031 = int2(floor(_10929));
                        float2 _13039 = (_13028 * _13028) * (float2(3.0) - (_13028 * 2.0));
                        uint2 _13084 = (uint2(_13031) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13086 = _13084.y;
                        uint _13090 = _13084.x + (_13086 * 1664525u);
                        uint2 _28414 = uint2(_13090, _13086 + (_13090 * 1664525u));
                        uint2 _13103 = _28414 ^ (_28414 >> uint2(16u));
                        uint _13105 = _13103.y;
                        uint _13109 = _13103.x + (_13105 * 1664525u);
                        uint2 _28415 = uint2(_13109, _13105 + (_13109 * 1664525u));
                        uint2 _13122 = _28415 ^ (_28415 >> uint2(16u));
                        uint2 _13136 = (uint2(_13031 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13138 = _13136.y;
                        uint _13142 = _13136.x + (_13138 * 1664525u);
                        uint2 _28416 = uint2(_13142, _13138 + (_13142 * 1664525u));
                        uint2 _13155 = _28416 ^ (_28416 >> uint2(16u));
                        uint _13157 = _13155.y;
                        uint _13161 = _13155.x + (_13157 * 1664525u);
                        uint2 _28417 = uint2(_13161, _13157 + (_13161 * 1664525u));
                        uint2 _13174 = _28417 ^ (_28417 >> uint2(16u));
                        uint2 _13188 = (uint2(_13031 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13190 = _13188.y;
                        uint _13194 = _13188.x + (_13190 * 1664525u);
                        uint2 _28418 = uint2(_13194, _13190 + (_13194 * 1664525u));
                        uint2 _13207 = _28418 ^ (_28418 >> uint2(16u));
                        uint _13209 = _13207.y;
                        uint _13213 = _13207.x + (_13209 * 1664525u);
                        uint2 _28419 = uint2(_13213, _13209 + (_13213 * 1664525u));
                        uint2 _13226 = _28419 ^ (_28419 >> uint2(16u));
                        uint2 _13240 = (uint2(_13031 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13242 = _13240.y;
                        uint _13246 = _13240.x + (_13242 * 1664525u);
                        uint2 _28420 = uint2(_13246, _13242 + (_13246 * 1664525u));
                        uint2 _13259 = _28420 ^ (_28420 >> uint2(16u));
                        uint _13261 = _13259.y;
                        uint _13265 = _13259.x + (_13261 * 1664525u);
                        uint2 _28421 = uint2(_13265, _13261 + (_13265 * 1664525u));
                        uint2 _13278 = _28421 ^ (_28421 >> uint2(16u));
                        float _13066 = _13039.x;
                        float2 _10935 = (_4685._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _13298 = fract(_10935);
                        int2 _13301 = int2(floor(_10935));
                        float2 _13309 = (_13298 * _13298) * (float2(3.0) - (_13298 * 2.0));
                        uint2 _13354 = (uint2(_13301) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13356 = _13354.y;
                        uint _13360 = _13354.x + (_13356 * 1664525u);
                        uint2 _28422 = uint2(_13360, _13356 + (_13360 * 1664525u));
                        uint2 _13373 = _28422 ^ (_28422 >> uint2(16u));
                        uint _13375 = _13373.y;
                        uint _13379 = _13373.x + (_13375 * 1664525u);
                        uint2 _28423 = uint2(_13379, _13375 + (_13379 * 1664525u));
                        uint2 _13392 = _28423 ^ (_28423 >> uint2(16u));
                        uint2 _13406 = (uint2(_13301 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13408 = _13406.y;
                        uint _13412 = _13406.x + (_13408 * 1664525u);
                        uint2 _28424 = uint2(_13412, _13408 + (_13412 * 1664525u));
                        uint2 _13425 = _28424 ^ (_28424 >> uint2(16u));
                        uint _13427 = _13425.y;
                        uint _13431 = _13425.x + (_13427 * 1664525u);
                        uint2 _28425 = uint2(_13431, _13427 + (_13431 * 1664525u));
                        uint2 _13444 = _28425 ^ (_28425 >> uint2(16u));
                        uint2 _13458 = (uint2(_13301 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13460 = _13458.y;
                        uint _13464 = _13458.x + (_13460 * 1664525u);
                        uint2 _28426 = uint2(_13464, _13460 + (_13464 * 1664525u));
                        uint2 _13477 = _28426 ^ (_28426 >> uint2(16u));
                        uint _13479 = _13477.y;
                        uint _13483 = _13477.x + (_13479 * 1664525u);
                        uint2 _28427 = uint2(_13483, _13479 + (_13483 * 1664525u));
                        uint2 _13496 = _28427 ^ (_28427 >> uint2(16u));
                        uint2 _13510 = (uint2(_13301 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13512 = _13510.y;
                        uint _13516 = _13510.x + (_13512 * 1664525u);
                        uint2 _28428 = uint2(_13516, _13512 + (_13516 * 1664525u));
                        uint2 _13529 = _28428 ^ (_28428 >> uint2(16u));
                        uint _13531 = _13529.y;
                        uint _13535 = _13529.x + (_13531 * 1664525u);
                        uint2 _28429 = uint2(_13535, _13531 + (_13535 * 1664525u));
                        uint2 _13548 = _28429 ^ (_28429 >> uint2(16u));
                        float _13336 = _13309.x;
                        float _10952 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_10897))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _10777))) * _10900) * _10782) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_13122.x ^ _13122.y) >> 8u) * 5.9604644775390625e-08, float((_13174.x ^ _13174.y) >> 8u) * 5.9604644775390625e-08, _13066), mix(float((_13226.x ^ _13226.y) >> 8u) * 5.9604644775390625e-08, float((_13278.x ^ _13278.y) >> 8u) * 5.9604644775390625e-08, _13066), _13039.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_13392.x ^ _13392.y) >> 8u) * 5.9604644775390625e-08, float((_13444.x ^ _13444.y) >> 8u) * 5.9604644775390625e-08, _13336), mix(float((_13496.x ^ _13496.y) >> 8u) * 5.9604644775390625e-08, float((_13548.x ^ _13548.y) >> 8u) * 5.9604644775390625e-08, _13336), _13309.y)));
                        float3 _10957 = (_12419 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1166.sample(_1166Smplr, float2(_12458.x, _12458.y * 0.5), gradient2d(_12429 * float2(1.0, 0.5), _12431 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_10897 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_10897 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_12852.x ^ _12852.y) >> 8u) * 5.9604644775390625e-08, float((_12904.x ^ _12904.y) >> 8u) * 5.9604644775390625e-08, _12796), mix(float((_12956.x ^ _12956.y) >> 8u) * 5.9604644775390625e-08, float((_13008.x ^ _13008.y) >> 8u) * 5.9604644775390625e-08, _12796), _12769.y))) * _10900) * _10782)));
                        float3 _10964 = mix(_10957, _10957 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _10952));
                        float _10978 = _10742.x;
                        float _10985 = _10742.y;
                        float _10997 = _10749.w * 63.75;
                        float2 _11001 = (_4685._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _13568 = fract(_11001);
                        int2 _13571 = int2(floor(_11001));
                        float2 _13579 = (_13568 * _13568) * (float2(3.0) - (_13568 * 2.0));
                        uint2 _13624 = (uint2(_13571) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13626 = _13624.y;
                        uint _13630 = _13624.x + (_13626 * 1664525u);
                        uint2 _28431 = uint2(_13630, _13626 + (_13630 * 1664525u));
                        uint2 _13643 = _28431 ^ (_28431 >> uint2(16u));
                        uint _13645 = _13643.y;
                        uint _13649 = _13643.x + (_13645 * 1664525u);
                        uint2 _28432 = uint2(_13649, _13645 + (_13649 * 1664525u));
                        uint2 _13662 = _28432 ^ (_28432 >> uint2(16u));
                        uint2 _13676 = (uint2(_13571 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13678 = _13676.y;
                        uint _13682 = _13676.x + (_13678 * 1664525u);
                        uint2 _28433 = uint2(_13682, _13678 + (_13682 * 1664525u));
                        uint2 _13695 = _28433 ^ (_28433 >> uint2(16u));
                        uint _13697 = _13695.y;
                        uint _13701 = _13695.x + (_13697 * 1664525u);
                        uint2 _28434 = uint2(_13701, _13697 + (_13701 * 1664525u));
                        uint2 _13714 = _28434 ^ (_28434 >> uint2(16u));
                        uint2 _13728 = (uint2(_13571 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13730 = _13728.y;
                        uint _13734 = _13728.x + (_13730 * 1664525u);
                        uint2 _28435 = uint2(_13734, _13730 + (_13734 * 1664525u));
                        uint2 _13747 = _28435 ^ (_28435 >> uint2(16u));
                        uint _13749 = _13747.y;
                        uint _13753 = _13747.x + (_13749 * 1664525u);
                        uint2 _28436 = uint2(_13753, _13749 + (_13753 * 1664525u));
                        uint2 _13766 = _28436 ^ (_28436 >> uint2(16u));
                        uint2 _13780 = (uint2(_13571 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13782 = _13780.y;
                        uint _13786 = _13780.x + (_13782 * 1664525u);
                        uint2 _28437 = uint2(_13786, _13782 + (_13786 * 1664525u));
                        uint2 _13799 = _28437 ^ (_28437 >> uint2(16u));
                        uint _13801 = _13799.y;
                        uint _13805 = _13799.x + (_13801 * 1664525u);
                        uint2 _28438 = uint2(_13805, _13801 + (_13805 * 1664525u));
                        uint2 _13818 = _28438 ^ (_28438 >> uint2(16u));
                        float _13606 = _13579.x;
                        float _11004 = (mix(mix(float((_13662.x ^ _13662.y) >> 8u) * 5.9604644775390625e-08, float((_13714.x ^ _13714.y) >> 8u) * 5.9604644775390625e-08, _13606), mix(float((_13766.x ^ _13766.y) >> 8u) * 5.9604644775390625e-08, float((_13818.x ^ _13818.y) >> 8u) * 5.9604644775390625e-08, _13606), _13579.y) - 0.5) * 1.60000002384185791015625;
                        float _11015 = (1.0 - smoothstep(1.0 + _11004, 3.0 + _11004, _10997)) * (1.0 - step(60.0, _10997));
                        float3 _11027 = fast::normalize(_4685._m1);
                        float2 _11031 = (_4685._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _13838 = fract(_11031);
                        int2 _13841 = int2(floor(_11031));
                        float2 _13849 = (_13838 * _13838) * (float2(3.0) - (_13838 * 2.0));
                        uint2 _13894 = (uint2(_13841) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13896 = _13894.y;
                        uint _13900 = _13894.x + (_13896 * 1664525u);
                        uint2 _28439 = uint2(_13900, _13896 + (_13900 * 1664525u));
                        uint2 _13913 = _28439 ^ (_28439 >> uint2(16u));
                        uint _13915 = _13913.y;
                        uint _13919 = _13913.x + (_13915 * 1664525u);
                        uint2 _28440 = uint2(_13919, _13915 + (_13919 * 1664525u));
                        uint2 _13932 = _28440 ^ (_28440 >> uint2(16u));
                        uint2 _13946 = (uint2(_13841 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13948 = _13946.y;
                        uint _13952 = _13946.x + (_13948 * 1664525u);
                        uint2 _28441 = uint2(_13952, _13948 + (_13952 * 1664525u));
                        uint2 _13965 = _28441 ^ (_28441 >> uint2(16u));
                        uint _13967 = _13965.y;
                        uint _13971 = _13965.x + (_13967 * 1664525u);
                        uint2 _28442 = uint2(_13971, _13967 + (_13971 * 1664525u));
                        uint2 _13984 = _28442 ^ (_28442 >> uint2(16u));
                        uint2 _13998 = (uint2(_13841 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14000 = _13998.y;
                        uint _14004 = _13998.x + (_14000 * 1664525u);
                        uint2 _28443 = uint2(_14004, _14000 + (_14004 * 1664525u));
                        uint2 _14017 = _28443 ^ (_28443 >> uint2(16u));
                        uint _14019 = _14017.y;
                        uint _14023 = _14017.x + (_14019 * 1664525u);
                        uint2 _28444 = uint2(_14023, _14019 + (_14023 * 1664525u));
                        uint2 _14036 = _28444 ^ (_28444 >> uint2(16u));
                        uint2 _14050 = (uint2(_13841 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14052 = _14050.y;
                        uint _14056 = _14050.x + (_14052 * 1664525u);
                        uint2 _28445 = uint2(_14056, _14052 + (_14056 * 1664525u));
                        uint2 _14069 = _28445 ^ (_28445 >> uint2(16u));
                        uint _14071 = _14069.y;
                        uint _14075 = _14069.x + (_14071 * 1664525u);
                        uint2 _28446 = uint2(_14075, _14071 + (_14075 * 1664525u));
                        uint2 _14088 = _28446 ^ (_28446 >> uint2(16u));
                        float _13876 = _13849.x;
                        float2 _11038 = (_4685._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _14108 = fract(_11038);
                        int2 _14111 = int2(floor(_11038));
                        float2 _14119 = (_14108 * _14108) * (float2(3.0) - (_14108 * 2.0));
                        uint2 _14164 = (uint2(_14111) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14166 = _14164.y;
                        uint _14170 = _14164.x + (_14166 * 1664525u);
                        uint2 _28447 = uint2(_14170, _14166 + (_14170 * 1664525u));
                        uint2 _14183 = _28447 ^ (_28447 >> uint2(16u));
                        uint _14185 = _14183.y;
                        uint _14189 = _14183.x + (_14185 * 1664525u);
                        uint2 _28448 = uint2(_14189, _14185 + (_14189 * 1664525u));
                        uint2 _14202 = _28448 ^ (_28448 >> uint2(16u));
                        uint2 _14216 = (uint2(_14111 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14218 = _14216.y;
                        uint _14222 = _14216.x + (_14218 * 1664525u);
                        uint2 _28449 = uint2(_14222, _14218 + (_14222 * 1664525u));
                        uint2 _14235 = _28449 ^ (_28449 >> uint2(16u));
                        uint _14237 = _14235.y;
                        uint _14241 = _14235.x + (_14237 * 1664525u);
                        uint2 _28450 = uint2(_14241, _14237 + (_14241 * 1664525u));
                        uint2 _14254 = _28450 ^ (_28450 >> uint2(16u));
                        uint2 _14268 = (uint2(_14111 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14270 = _14268.y;
                        uint _14274 = _14268.x + (_14270 * 1664525u);
                        uint2 _28451 = uint2(_14274, _14270 + (_14274 * 1664525u));
                        uint2 _14287 = _28451 ^ (_28451 >> uint2(16u));
                        uint _14289 = _14287.y;
                        uint _14293 = _14287.x + (_14289 * 1664525u);
                        uint2 _28452 = uint2(_14293, _14289 + (_14293 * 1664525u));
                        uint2 _14306 = _28452 ^ (_28452 >> uint2(16u));
                        uint2 _14320 = (uint2(_14111 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14322 = _14320.y;
                        uint _14326 = _14320.x + (_14322 * 1664525u);
                        uint2 _28453 = uint2(_14326, _14322 + (_14326 * 1664525u));
                        uint2 _14339 = _28453 ^ (_28453 >> uint2(16u));
                        uint _14341 = _14339.y;
                        uint _14345 = _14339.x + (_14341 * 1664525u);
                        uint2 _28454 = uint2(_14345, _14341 + (_14345 * 1664525u));
                        uint2 _14358 = _28454 ^ (_28454 >> uint2(16u));
                        float _14146 = _14119.x;
                        float2 _11046 = (_4685._m0.xy * 9.0) + float2(71.0);
                        float2 _14378 = fract(_11046);
                        int2 _14381 = int2(floor(_11046));
                        float2 _14389 = (_14378 * _14378) * (float2(3.0) - (_14378 * 2.0));
                        uint2 _14434 = (uint2(_14381) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14436 = _14434.y;
                        uint _14440 = _14434.x + (_14436 * 1664525u);
                        uint2 _28455 = uint2(_14440, _14436 + (_14440 * 1664525u));
                        uint2 _14453 = _28455 ^ (_28455 >> uint2(16u));
                        uint _14455 = _14453.y;
                        uint _14459 = _14453.x + (_14455 * 1664525u);
                        uint2 _28456 = uint2(_14459, _14455 + (_14459 * 1664525u));
                        uint2 _14472 = _28456 ^ (_28456 >> uint2(16u));
                        uint2 _14486 = (uint2(_14381 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14488 = _14486.y;
                        uint _14492 = _14486.x + (_14488 * 1664525u);
                        uint2 _28457 = uint2(_14492, _14488 + (_14492 * 1664525u));
                        uint2 _14505 = _28457 ^ (_28457 >> uint2(16u));
                        uint _14507 = _14505.y;
                        uint _14511 = _14505.x + (_14507 * 1664525u);
                        uint2 _28458 = uint2(_14511, _14507 + (_14511 * 1664525u));
                        uint2 _14524 = _28458 ^ (_28458 >> uint2(16u));
                        uint2 _14538 = (uint2(_14381 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14540 = _14538.y;
                        uint _14544 = _14538.x + (_14540 * 1664525u);
                        uint2 _28459 = uint2(_14544, _14540 + (_14544 * 1664525u));
                        uint2 _14557 = _28459 ^ (_28459 >> uint2(16u));
                        uint _14559 = _14557.y;
                        uint _14563 = _14557.x + (_14559 * 1664525u);
                        uint2 _28460 = uint2(_14563, _14559 + (_14563 * 1664525u));
                        uint2 _14576 = _28460 ^ (_28460 >> uint2(16u));
                        uint2 _14590 = (uint2(_14381 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14592 = _14590.y;
                        uint _14596 = _14590.x + (_14592 * 1664525u);
                        uint2 _28461 = uint2(_14596, _14592 + (_14596 * 1664525u));
                        uint2 _14609 = _28461 ^ (_28461 >> uint2(16u));
                        uint _14611 = _14609.y;
                        uint _14615 = _14609.x + (_14611 * 1664525u);
                        uint2 _28462 = uint2(_14615, _14611 + (_14615 * 1664525u));
                        uint2 _14628 = _28462 ^ (_28462 >> uint2(16u));
                        float _14416 = _14389.x;
                        float _11050 = (((mix(mix(float((_13932.x ^ _13932.y) >> 8u) * 5.9604644775390625e-08, float((_13984.x ^ _13984.y) >> 8u) * 5.9604644775390625e-08, _13876), mix(float((_14036.x ^ _14036.y) >> 8u) * 5.9604644775390625e-08, float((_14088.x ^ _14088.y) >> 8u) * 5.9604644775390625e-08, _13876), _13849.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_14202.x ^ _14202.y) >> 8u) * 5.9604644775390625e-08, float((_14254.x ^ _14254.y) >> 8u) * 5.9604644775390625e-08, _14146), mix(float((_14306.x ^ _14306.y) >> 8u) * 5.9604644775390625e-08, float((_14358.x ^ _14358.y) >> 8u) * 5.9604644775390625e-08, _14146), _14119.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_14472.x ^ _14472.y) >> 8u) * 5.9604644775390625e-08, float((_14524.x ^ _14524.y) >> 8u) * 5.9604644775390625e-08, _14416), mix(float((_14576.x ^ _14576.y) >> 8u) * 5.9604644775390625e-08, float((_14628.x ^ _14628.y) >> 8u) * 5.9604644775390625e-08, _14416), _14389.y) - 0.5) * 0.02999999932944774627685546875);
                        float _11053 = _11027.z;
                        float _11056 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _11053 + fast::clamp(_11050, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _11060 = powr(abs(_11027.xy), float2(4.0));
                        float2 _11069 = _11060 / float2((_11060.x + _11060.y) + 9.9999997473787516355514526367188e-05);
                        float _11075 = _11069.x;
                        float _11076 = mix(_4685._m0.y, _4685._m0.x, _11075);
                        float2 _11087 = float2(_4685._m0.xz);
                        float2 _11088 = _11087 * 0.20000000298023223876953125;
                        float2 _14643 = dfdx(_11088);
                        float2 _14645 = dfdy(_11088);
                        float _14650 = float(int2(_1166.get_width(), _1166.get_height()).x);
                        float _14664 = (0.5 * exp2(log2(fast::max(fast::max(length(_14643), length(_14645)) * _14650, 1.0)))) / _14650;
                        float2 _14672 = fast::clamp(fract(_11088), float2(_14664), float2(1.0 - _14664));
                        float2 _11094 = float2(_4685._m0.yz);
                        float2 _11095 = _11094 * 0.20000000298023223876953125;
                        float2 _14697 = dfdx(_11095);
                        float2 _14699 = dfdy(_11095);
                        float _14704 = float(int2(_1166.get_width(), _1166.get_height()).x);
                        float _14718 = (0.5 * exp2(log2(fast::max(fast::max(length(_14697), length(_14699)) * _14704, 1.0)))) / _14704;
                        float2 _14726 = fast::clamp(fract(_11095), float2(_14718), float2(1.0 - _14718));
                        float3 _11099 = float3(_11075);
                        float2 _11102 = _4685._m0.xy * 0.20000000298023223876953125;
                        float2 _14751 = dfdx(_11102);
                        float2 _14753 = dfdy(_11102);
                        float _14758 = float(int2(_1166.get_width(), _1166.get_height()).x);
                        float _14772 = (0.5 * exp2(log2(fast::max(fast::max(length(_14751), length(_14753)) * _14758, 1.0)))) / _14758;
                        float2 _14780 = fast::clamp(fract(_11102), float2(_14772), float2(1.0 - _14772));
                        float3 _11105 = float3(smoothstep(0.5, 0.800000011920928955078125, _11053));
                        float2 _11114 = (_11087 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _14805 = dfdx(_11114);
                        float2 _14807 = dfdy(_11114);
                        float _14812 = float(int2(_1166.get_width(), _1166.get_height()).x);
                        float _14826 = (0.5 * exp2(log2(fast::max(fast::max(length(_14805), length(_14807)) * _14812, 1.0)))) / _14812;
                        float2 _14834 = fast::clamp(fract(_11114), float2(_14826), float2(1.0 - _14826));
                        float2 _11123 = (_11094 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _14859 = dfdx(_11123);
                        float2 _14861 = dfdy(_11123);
                        float _14866 = float(int2(_1166.get_width(), _1166.get_height()).x);
                        float _14880 = (0.5 * exp2(log2(fast::max(fast::max(length(_14859), length(_14861)) * _14866, 1.0)))) / _14866;
                        float2 _14888 = fast::clamp(fract(_11123), float2(_14880), float2(1.0 - _14880));
                        float2 _11132 = (_4685._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _14913 = dfdx(_11132);
                        float2 _14915 = dfdy(_11132);
                        float _14920 = float(int2(_1166.get_width(), _1166.get_height()).x);
                        float _14934 = (0.5 * exp2(log2(fast::max(fast::max(length(_14913), length(_14915)) * _14920, 1.0)))) / _14920;
                        float2 _14942 = fast::clamp(fract(_11132), float2(_14934), float2(1.0 - _14934));
                        float2 _11140 = (_4685._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _14972 = fract(_11140);
                        int2 _14975 = int2(floor(_11140));
                        float2 _14983 = (_14972 * _14972) * (float2(3.0) - (_14972 * 2.0));
                        uint2 _15028 = (uint2(_14975) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15030 = _15028.y;
                        uint _15034 = _15028.x + (_15030 * 1664525u);
                        uint2 _28463 = uint2(_15034, _15030 + (_15034 * 1664525u));
                        uint2 _15047 = _28463 ^ (_28463 >> uint2(16u));
                        uint _15049 = _15047.y;
                        uint _15053 = _15047.x + (_15049 * 1664525u);
                        uint2 _28464 = uint2(_15053, _15049 + (_15053 * 1664525u));
                        uint2 _15066 = _28464 ^ (_28464 >> uint2(16u));
                        uint2 _15080 = (uint2(_14975 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15082 = _15080.y;
                        uint _15086 = _15080.x + (_15082 * 1664525u);
                        uint2 _28465 = uint2(_15086, _15082 + (_15086 * 1664525u));
                        uint2 _15099 = _28465 ^ (_28465 >> uint2(16u));
                        uint _15101 = _15099.y;
                        uint _15105 = _15099.x + (_15101 * 1664525u);
                        uint2 _28466 = uint2(_15105, _15101 + (_15105 * 1664525u));
                        uint2 _15118 = _28466 ^ (_28466 >> uint2(16u));
                        uint2 _15132 = (uint2(_14975 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15134 = _15132.y;
                        uint _15138 = _15132.x + (_15134 * 1664525u);
                        uint2 _28467 = uint2(_15138, _15134 + (_15138 * 1664525u));
                        uint2 _15151 = _28467 ^ (_28467 >> uint2(16u));
                        uint _15153 = _15151.y;
                        uint _15157 = _15151.x + (_15153 * 1664525u);
                        uint2 _28468 = uint2(_15157, _15153 + (_15157 * 1664525u));
                        uint2 _15170 = _28468 ^ (_28468 >> uint2(16u));
                        uint2 _15184 = (uint2(_14975 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15186 = _15184.y;
                        uint _15190 = _15184.x + (_15186 * 1664525u);
                        uint2 _28469 = uint2(_15190, _15186 + (_15190 * 1664525u));
                        uint2 _15203 = _28469 ^ (_28469 >> uint2(16u));
                        uint _15205 = _15203.y;
                        uint _15209 = _15203.x + (_15205 * 1664525u);
                        uint2 _28470 = uint2(_15209, _15205 + (_15209 * 1664525u));
                        uint2 _15222 = _28470 ^ (_28470 >> uint2(16u));
                        float _15010 = _14983.x;
                        float2 _11153 = (float2(_4685._m0.x + _4685._m0.y, _4685._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _15242 = fract(_11153);
                        int2 _15245 = int2(floor(_11153));
                        float2 _15253 = (_15242 * _15242) * (float2(3.0) - (_15242 * 2.0));
                        uint2 _15298 = (uint2(_15245) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15300 = _15298.y;
                        uint _15304 = _15298.x + (_15300 * 1664525u);
                        uint2 _28471 = uint2(_15304, _15300 + (_15304 * 1664525u));
                        uint2 _15317 = _28471 ^ (_28471 >> uint2(16u));
                        uint _15319 = _15317.y;
                        uint _15323 = _15317.x + (_15319 * 1664525u);
                        uint2 _28472 = uint2(_15323, _15319 + (_15323 * 1664525u));
                        uint2 _15336 = _28472 ^ (_28472 >> uint2(16u));
                        uint2 _15350 = (uint2(_15245 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15352 = _15350.y;
                        uint _15356 = _15350.x + (_15352 * 1664525u);
                        uint2 _28473 = uint2(_15356, _15352 + (_15356 * 1664525u));
                        uint2 _15369 = _28473 ^ (_28473 >> uint2(16u));
                        uint _15371 = _15369.y;
                        uint _15375 = _15369.x + (_15371 * 1664525u);
                        uint2 _28474 = uint2(_15375, _15371 + (_15375 * 1664525u));
                        uint2 _15388 = _28474 ^ (_28474 >> uint2(16u));
                        uint2 _15402 = (uint2(_15245 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15404 = _15402.y;
                        uint _15408 = _15402.x + (_15404 * 1664525u);
                        uint2 _28475 = uint2(_15408, _15404 + (_15408 * 1664525u));
                        uint2 _15421 = _28475 ^ (_28475 >> uint2(16u));
                        uint _15423 = _15421.y;
                        uint _15427 = _15421.x + (_15423 * 1664525u);
                        uint2 _28476 = uint2(_15427, _15423 + (_15427 * 1664525u));
                        uint2 _15440 = _28476 ^ (_28476 >> uint2(16u));
                        uint2 _15454 = (uint2(_15245 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15456 = _15454.y;
                        uint _15460 = _15454.x + (_15456 * 1664525u);
                        uint2 _28477 = uint2(_15460, _15456 + (_15460 * 1664525u));
                        uint2 _15473 = _28477 ^ (_28477 >> uint2(16u));
                        uint _15475 = _15473.y;
                        uint _15479 = _15473.x + (_15475 * 1664525u);
                        uint2 _28478 = uint2(_15479, _15475 + (_15479 * 1664525u));
                        uint2 _15492 = _28478 ^ (_28478 >> uint2(16u));
                        float _15280 = _15253.x;
                        float2 _11176 = float2(_11076 * 0.17000000178813934326171875, _4685._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _15512 = fract(_11176);
                        int2 _15515 = int2(floor(_11176));
                        float2 _15523 = (_15512 * _15512) * (float2(3.0) - (_15512 * 2.0));
                        uint2 _15568 = (uint2(_15515) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15570 = _15568.y;
                        uint _15574 = _15568.x + (_15570 * 1664525u);
                        uint2 _28479 = uint2(_15574, _15570 + (_15574 * 1664525u));
                        uint2 _15587 = _28479 ^ (_28479 >> uint2(16u));
                        uint _15589 = _15587.y;
                        uint _15593 = _15587.x + (_15589 * 1664525u);
                        uint2 _28480 = uint2(_15593, _15589 + (_15593 * 1664525u));
                        uint2 _15606 = _28480 ^ (_28480 >> uint2(16u));
                        uint2 _15620 = (uint2(_15515 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15622 = _15620.y;
                        uint _15626 = _15620.x + (_15622 * 1664525u);
                        uint2 _28481 = uint2(_15626, _15622 + (_15626 * 1664525u));
                        uint2 _15639 = _28481 ^ (_28481 >> uint2(16u));
                        uint _15641 = _15639.y;
                        uint _15645 = _15639.x + (_15641 * 1664525u);
                        uint2 _28482 = uint2(_15645, _15641 + (_15645 * 1664525u));
                        uint2 _15658 = _28482 ^ (_28482 >> uint2(16u));
                        uint2 _15672 = (uint2(_15515 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15674 = _15672.y;
                        uint _15678 = _15672.x + (_15674 * 1664525u);
                        uint2 _28483 = uint2(_15678, _15674 + (_15678 * 1664525u));
                        uint2 _15691 = _28483 ^ (_28483 >> uint2(16u));
                        uint _15693 = _15691.y;
                        uint _15697 = _15691.x + (_15693 * 1664525u);
                        uint2 _28484 = uint2(_15697, _15693 + (_15697 * 1664525u));
                        uint2 _15710 = _28484 ^ (_28484 >> uint2(16u));
                        uint2 _15724 = (uint2(_15515 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15726 = _15724.y;
                        uint _15730 = _15724.x + (_15726 * 1664525u);
                        uint2 _28485 = uint2(_15730, _15726 + (_15730 * 1664525u));
                        uint2 _15743 = _28485 ^ (_28485 >> uint2(16u));
                        uint _15745 = _15743.y;
                        uint _15749 = _15743.x + (_15745 * 1664525u);
                        uint2 _28486 = uint2(_15749, _15745 + (_15749 * 1664525u));
                        uint2 _15762 = _28486 ^ (_28486 >> uint2(16u));
                        float _15550 = _15523.x;
                        float2 _11187 = float2(_11076 * 0.300000011920928955078125, 3.0);
                        float2 _15782 = fract(_11187);
                        int2 _15785 = int2(floor(_11187));
                        float2 _15793 = (_15782 * _15782) * (float2(3.0) - (_15782 * 2.0));
                        uint2 _15838 = (uint2(_15785) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15840 = _15838.y;
                        uint _15844 = _15838.x + (_15840 * 1664525u);
                        uint2 _28487 = uint2(_15844, _15840 + (_15844 * 1664525u));
                        uint2 _15857 = _28487 ^ (_28487 >> uint2(16u));
                        uint _15859 = _15857.y;
                        uint _15863 = _15857.x + (_15859 * 1664525u);
                        uint2 _28488 = uint2(_15863, _15859 + (_15863 * 1664525u));
                        uint2 _15876 = _28488 ^ (_28488 >> uint2(16u));
                        uint2 _15890 = (uint2(_15785 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15892 = _15890.y;
                        uint _15896 = _15890.x + (_15892 * 1664525u);
                        uint2 _28489 = uint2(_15896, _15892 + (_15896 * 1664525u));
                        uint2 _15909 = _28489 ^ (_28489 >> uint2(16u));
                        uint _15911 = _15909.y;
                        uint _15915 = _15909.x + (_15911 * 1664525u);
                        uint2 _28490 = uint2(_15915, _15911 + (_15915 * 1664525u));
                        uint2 _15928 = _28490 ^ (_28490 >> uint2(16u));
                        uint2 _15942 = (uint2(_15785 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15944 = _15942.y;
                        uint _15948 = _15942.x + (_15944 * 1664525u);
                        uint2 _28491 = uint2(_15948, _15944 + (_15948 * 1664525u));
                        uint2 _15961 = _28491 ^ (_28491 >> uint2(16u));
                        uint _15963 = _15961.y;
                        uint _15967 = _15961.x + (_15963 * 1664525u);
                        uint2 _28492 = uint2(_15967, _15963 + (_15967 * 1664525u));
                        uint2 _15980 = _28492 ^ (_28492 >> uint2(16u));
                        uint2 _15994 = (uint2(_15785 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15996 = _15994.y;
                        uint _16000 = _15994.x + (_15996 * 1664525u);
                        uint2 _28493 = uint2(_16000, _15996 + (_16000 * 1664525u));
                        uint2 _16013 = _28493 ^ (_28493 >> uint2(16u));
                        uint _16015 = _16013.y;
                        uint _16019 = _16013.x + (_16015 * 1664525u);
                        uint2 _28494 = uint2(_16019, _16015 + (_16019 * 1664525u));
                        uint2 _16032 = _28494 ^ (_28494 >> uint2(16u));
                        float _15820 = _15793.x;
                        float _11191 = fract(((_4685._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_15606.x ^ _15606.y) >> 8u) * 5.9604644775390625e-08, float((_15658.x ^ _15658.y) >> 8u) * 5.9604644775390625e-08, _15550), mix(float((_15710.x ^ _15710.y) >> 8u) * 5.9604644775390625e-08, float((_15762.x ^ _15762.y) >> 8u) * 5.9604644775390625e-08, _15550), _15523.y))) + (0.5 * mix(mix(float((_15876.x ^ _15876.y) >> 8u) * 5.9604644775390625e-08, float((_15928.x ^ _15928.y) >> 8u) * 5.9604644775390625e-08, _15820), mix(float((_15980.x ^ _15980.y) >> 8u) * 5.9604644775390625e-08, float((_16032.x ^ _16032.y) >> 8u) * 5.9604644775390625e-08, _15820), _15793.y)));
                        float2 _11200 = float2(_11076 * 0.3300000131130218505859375, _4685._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _16052 = fract(_11200);
                        int2 _16055 = int2(floor(_11200));
                        float2 _16063 = (_16052 * _16052) * (float2(3.0) - (_16052 * 2.0));
                        uint2 _16108 = (uint2(_16055) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16110 = _16108.y;
                        uint _16114 = _16108.x + (_16110 * 1664525u);
                        uint2 _28495 = uint2(_16114, _16110 + (_16114 * 1664525u));
                        uint2 _16127 = _28495 ^ (_28495 >> uint2(16u));
                        uint _16129 = _16127.y;
                        uint _16133 = _16127.x + (_16129 * 1664525u);
                        uint2 _28496 = uint2(_16133, _16129 + (_16133 * 1664525u));
                        uint2 _16146 = _28496 ^ (_28496 >> uint2(16u));
                        uint2 _16160 = (uint2(_16055 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16162 = _16160.y;
                        uint _16166 = _16160.x + (_16162 * 1664525u);
                        uint2 _28497 = uint2(_16166, _16162 + (_16166 * 1664525u));
                        uint2 _16179 = _28497 ^ (_28497 >> uint2(16u));
                        uint _16181 = _16179.y;
                        uint _16185 = _16179.x + (_16181 * 1664525u);
                        uint2 _28498 = uint2(_16185, _16181 + (_16185 * 1664525u));
                        uint2 _16198 = _28498 ^ (_28498 >> uint2(16u));
                        uint2 _16212 = (uint2(_16055 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16214 = _16212.y;
                        uint _16218 = _16212.x + (_16214 * 1664525u);
                        uint2 _28499 = uint2(_16218, _16214 + (_16218 * 1664525u));
                        uint2 _16231 = _28499 ^ (_28499 >> uint2(16u));
                        uint _16233 = _16231.y;
                        uint _16237 = _16231.x + (_16233 * 1664525u);
                        uint2 _28500 = uint2(_16237, _16233 + (_16237 * 1664525u));
                        uint2 _16250 = _28500 ^ (_28500 >> uint2(16u));
                        uint2 _16264 = (uint2(_16055 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16266 = _16264.y;
                        uint _16270 = _16264.x + (_16266 * 1664525u);
                        uint2 _28501 = uint2(_16270, _16266 + (_16270 * 1664525u));
                        uint2 _16283 = _28501 ^ (_28501 >> uint2(16u));
                        uint _16285 = _16283.y;
                        uint _16289 = _16283.x + (_16285 * 1664525u);
                        uint2 _28502 = uint2(_16289, _16285 + (_16289 * 1664525u));
                        uint2 _16302 = _28502 ^ (_28502 >> uint2(16u));
                        float _16090 = _16063.x;
                        float2 _11228 = float2((_11076 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4685._m0.z), _4685._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _16322 = fract(_11228);
                        int2 _16325 = int2(floor(_11228));
                        float2 _16333 = (_16322 * _16322) * (float2(3.0) - (_16322 * 2.0));
                        uint2 _16378 = (uint2(_16325) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16380 = _16378.y;
                        uint _16384 = _16378.x + (_16380 * 1664525u);
                        uint2 _28503 = uint2(_16384, _16380 + (_16384 * 1664525u));
                        uint2 _16397 = _28503 ^ (_28503 >> uint2(16u));
                        uint _16399 = _16397.y;
                        uint _16403 = _16397.x + (_16399 * 1664525u);
                        uint2 _28504 = uint2(_16403, _16399 + (_16403 * 1664525u));
                        uint2 _16416 = _28504 ^ (_28504 >> uint2(16u));
                        uint2 _16430 = (uint2(_16325 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16432 = _16430.y;
                        uint _16436 = _16430.x + (_16432 * 1664525u);
                        uint2 _28505 = uint2(_16436, _16432 + (_16436 * 1664525u));
                        uint2 _16449 = _28505 ^ (_28505 >> uint2(16u));
                        uint _16451 = _16449.y;
                        uint _16455 = _16449.x + (_16451 * 1664525u);
                        uint2 _28506 = uint2(_16455, _16451 + (_16455 * 1664525u));
                        uint2 _16468 = _28506 ^ (_28506 >> uint2(16u));
                        uint2 _16482 = (uint2(_16325 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16484 = _16482.y;
                        uint _16488 = _16482.x + (_16484 * 1664525u);
                        uint2 _28507 = uint2(_16488, _16484 + (_16488 * 1664525u));
                        uint2 _16501 = _28507 ^ (_28507 >> uint2(16u));
                        uint _16503 = _16501.y;
                        uint _16507 = _16501.x + (_16503 * 1664525u);
                        uint2 _28508 = uint2(_16507, _16503 + (_16507 * 1664525u));
                        uint2 _16520 = _28508 ^ (_28508 >> uint2(16u));
                        uint2 _16534 = (uint2(_16325 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16536 = _16534.y;
                        uint _16540 = _16534.x + (_16536 * 1664525u);
                        uint2 _28509 = uint2(_16540, _16536 + (_16540 * 1664525u));
                        uint2 _16553 = _28509 ^ (_28509 >> uint2(16u));
                        uint _16555 = _16553.y;
                        uint _16559 = _16553.x + (_16555 * 1664525u);
                        uint2 _28510 = uint2(_16559, _16555 + (_16559 * 1664525u));
                        uint2 _16572 = _28510 ^ (_28510 >> uint2(16u));
                        float _16360 = _16333.x;
                        float2 _11242 = float2(_11076 * 2.099999904632568359375, _4685._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _16592 = fract(_11242);
                        int2 _16595 = int2(floor(_11242));
                        float2 _16603 = (_16592 * _16592) * (float2(3.0) - (_16592 * 2.0));
                        uint2 _16648 = (uint2(_16595) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16650 = _16648.y;
                        uint _16654 = _16648.x + (_16650 * 1664525u);
                        uint2 _28511 = uint2(_16654, _16650 + (_16654 * 1664525u));
                        uint2 _16667 = _28511 ^ (_28511 >> uint2(16u));
                        uint _16669 = _16667.y;
                        uint _16673 = _16667.x + (_16669 * 1664525u);
                        uint2 _28512 = uint2(_16673, _16669 + (_16673 * 1664525u));
                        uint2 _16686 = _28512 ^ (_28512 >> uint2(16u));
                        uint2 _16700 = (uint2(_16595 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16702 = _16700.y;
                        uint _16706 = _16700.x + (_16702 * 1664525u);
                        uint2 _28513 = uint2(_16706, _16702 + (_16706 * 1664525u));
                        uint2 _16719 = _28513 ^ (_28513 >> uint2(16u));
                        uint _16721 = _16719.y;
                        uint _16725 = _16719.x + (_16721 * 1664525u);
                        uint2 _28514 = uint2(_16725, _16721 + (_16725 * 1664525u));
                        uint2 _16738 = _28514 ^ (_28514 >> uint2(16u));
                        uint2 _16752 = (uint2(_16595 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16754 = _16752.y;
                        uint _16758 = _16752.x + (_16754 * 1664525u);
                        uint2 _28515 = uint2(_16758, _16754 + (_16758 * 1664525u));
                        uint2 _16771 = _28515 ^ (_28515 >> uint2(16u));
                        uint _16773 = _16771.y;
                        uint _16777 = _16771.x + (_16773 * 1664525u);
                        uint2 _28516 = uint2(_16777, _16773 + (_16777 * 1664525u));
                        uint2 _16790 = _28516 ^ (_28516 >> uint2(16u));
                        uint2 _16804 = (uint2(_16595 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16806 = _16804.y;
                        uint _16810 = _16804.x + (_16806 * 1664525u);
                        uint2 _28517 = uint2(_16810, _16806 + (_16810 * 1664525u));
                        uint2 _16823 = _28517 ^ (_28517 >> uint2(16u));
                        uint _16825 = _16823.y;
                        uint _16829 = _16823.x + (_16825 * 1664525u);
                        uint2 _28518 = uint2(_16829, _16825 + (_16829 * 1664525u));
                        uint2 _16842 = _28518 ^ (_28518 >> uint2(16u));
                        float _16630 = _16603.x;
                        float3 _11252 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1166.sample(_1166Smplr, float2(_14672.x, (_14672.y + 1.0) * 0.5), gradient2d(_14643 * float2(1.0, 0.5), _14645 * float2(1.0, 0.5))).xyz, _1166.sample(_1166Smplr, float2(_14726.x, (_14726.y + 1.0) * 0.5), gradient2d(_14697 * float2(1.0, 0.5), _14699 * float2(1.0, 0.5))).xyz, _11099), _1166.sample(_1166Smplr, float2(_14780.x, (_14780.y + 1.0) * 0.5), gradient2d(_14751 * float2(1.0, 0.5), _14753 * float2(1.0, 0.5))).xyz, _11105), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1166.sample(_1166Smplr, float2(_14834.x, (_14834.y + 1.0) * 0.5), gradient2d(_14805 * float2(1.0, 0.5), _14807 * float2(1.0, 0.5))).xyz, _1166.sample(_1166Smplr, float2(_14888.x, (_14888.y + 1.0) * 0.5), gradient2d(_14859 * float2(1.0, 0.5), _14861 * float2(1.0, 0.5))).xyz, _11099), _1166.sample(_1166Smplr, float2(_14942.x, (_14942.y + 1.0) * 0.5), gradient2d(_14913 * float2(1.0, 0.5), _14915 * float2(1.0, 0.5))).xyz, _11105), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _11191) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _11191))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _11191) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_16146.x ^ _16146.y) >> 8u) * 5.9604644775390625e-08, float((_16198.x ^ _16198.y) >> 8u) * 5.9604644775390625e-08, _16090), mix(float((_16250.x ^ _16250.y) >> 8u) * 5.9604644775390625e-08, float((_16302.x ^ _16302.y) >> 8u) * 5.9604644775390625e-08, _16090), _16063.y)))));
                        float _11257 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_16416.x ^ _16416.y) >> 8u) * 5.9604644775390625e-08, float((_16468.x ^ _16468.y) >> 8u) * 5.9604644775390625e-08, _16360), mix(float((_16520.x ^ _16520.y) >> 8u) * 5.9604644775390625e-08, float((_16572.x ^ _16572.y) >> 8u) * 5.9604644775390625e-08, _16360), _16333.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_16686.x ^ _16686.y) >> 8u) * 5.9604644775390625e-08, float((_16738.x ^ _16738.y) >> 8u) * 5.9604644775390625e-08, _16630), mix(float((_16790.x ^ _16790.y) >> 8u) * 5.9604644775390625e-08, float((_16842.x ^ _16842.y) >> 8u) * 5.9604644775390625e-08, _16630), _16603.y) - 0.5))));
                        float _11262 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_15066.x ^ _15066.y) >> 8u) * 5.9604644775390625e-08, float((_15118.x ^ _15118.y) >> 8u) * 5.9604644775390625e-08, _15010), mix(float((_15170.x ^ _15170.y) >> 8u) * 5.9604644775390625e-08, float((_15222.x ^ _15222.y) >> 8u) * 5.9604644775390625e-08, _15010), _14983.y)) + (0.4000000059604644775390625 * mix(mix(float((_15336.x ^ _15336.y) >> 8u) * 5.9604644775390625e-08, float((_15388.x ^ _15388.y) >> 8u) * 5.9604644775390625e-08, _15280), mix(float((_15440.x ^ _15440.y) >> 8u) * 5.9604644775390625e-08, float((_15492.x ^ _15492.y) >> 8u) * 5.9604644775390625e-08, _15280), _15253.y)));
                        float3 _11275 = mix(mix(mix(_10964, _10964 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_10806 * 0.89999997615814208984375)), _12419 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_11015)), ((_11252 * (1.0 - _11257)) * (0.800000011920928955078125 + _11262)) / fast::max(_1033._m0.xyz, float3(0.0500000007450580596923828125)), float3(_11056));
                        float _11279 = fast::max(fast::max(fast::max(_10782 * 0.949999988079071044921875, _10806 * 0.550000011920928955078125) * (((step(0.0, _10978) * step(_10978, 1.0)) * step(0.0, _10985)) * step(_10985, 1.0)), _11015 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _11056));
                        if ((_11279 * _4685._m8.w) < 0.0040000001899898052215576171875)
                        {
                            discard_fragment();
                        }
                        _26033 = float4(_11275, _11279);
                    }
                    else
                    {
                        float4 _26016;
                        do
                        {
                            if ((_1033._m14 & 2048) == 2048)
                            {
                                _26016 = mix(_1166.sample(_1166Smplr, _26013), _1170.sample(_1170Smplr, _26013), float4(_1033._m21));
                                break;
                            }
                            _26016 = _1166.sample(_1166Smplr, _26013);
                            break;
                        } while(false);
                        _26033 = _26016;
                    }
                    _26032 = _26033;
                }
                _26031 = _26032;
            }
            float4 _5118 = _26031 * _4685._m8;
            float4 _26036;
            if (_361._m26 == 2)
            {
                float3 _26034;
                do
                {
                    int3 _16933 = clamp(int3(floor(((_4685._m0 - _361._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_361._m5._m3.xyz) - int3(1));
                    int _16960 = (((((_16933.z * int(_361._m5._m3.y)) + _16933.y) * int(_361._m5._m3.x)) + _16933.x) * 2) + 1;
                    if (_1361._m0[_16960] < 3)
                    {
                        _26034 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1361._m0[_16960] < 6)
                        {
                            _26034 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1361._m0[_16960] < 9)
                            {
                                _26034 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _26034 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _16882 = _26034 * (0.5 + dot(_5118.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _25638 = _5118;
                _25638.x = _16882.x;
                _25638.y = _16882.y;
                _25638.z = _16882.z;
                _26036 = _25638;
            }
            else
            {
                _26036 = _5118;
            }
            out.m_4619 = _26036;
            if ((_1033._m14 & 65536) == 65536)
            {
                float _16979 = _4695 - _361._m17;
                float _16981 = fast::clamp(_16979 * 0.0078125, 0.0, 1.0);
                float3 _26435;
                float3 _26436;
                float3 _26441;
                if (_16981 < 1.0)
                {
                    float4 _26363;
                    float3 _26364;
                    if ((_1033._m14 & 131072) == 131072)
                    {
                        _26364 = fast::normalize(_4685._m3);
                        _26363 = float4(_26036.xyz, powr(1.0 + _1033._m11, 4.0));
                    }
                    else
                    {
                        float3 _17113 = float3(_25997, 1.0);
                        float3 _17124 = float3(_1033._m9, _1033._m9, 1.0);
                        float3 _17148 = float3(_25997, 2.0);
                        float4 _17149 = _1010.sample(_1010Smplr, _17148.xy, uint(rint(_17148.z)));
                        float2 _17181;
                        _17181.x = _1010.calculate_clamped_lod(_1010Smplr, _25997);
                        _17181.y = _1010.calculate_unclamped_lod(_1010Smplr, _25997);
                        float _17203 = powr(1.0 + (_1033._m11 * _17149.w), 4.0);
                        _26364 = fast::normalize(float3x3(_4685._m4, _4685._m5, _4685._m3) * (((_1010.sample(_1010Smplr, _17113.xy, uint(rint(_17113.z))).xyz * 2.0) - float3(1.0)) * _17124));
                        _26363 = float4(_17149.xyz * _1033._m10, _17203 * fast::min(1.0 / (1.0 + (_17203 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _17113.xy, uint(rint(_17113.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _17124), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_17203 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _17113.xy, uint(rint(_17113.z)), level(fast::max(1.0, _17181.x))).xyz * 2.0) - float3(1.0)) * _17124), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _17255 = powr(fast::max(_26363.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _25653;
                    _25653.x = _17255.x;
                    _25653.y = _17255.y;
                    _25653.z = _17255.z;
                    float _17263 = fract(sin(dot(_4685._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _16993 = sin(_17263);
                    float _16995 = cos(_17263);
                    float3 _17378 = fast::normalize(_4685._m1);
                    float _17399 = 0.5 * _17378.z;
                    float4 _17437 = _1450.sample(_1450Smplr, _4685._m7);
                    float4 _17444 = _1450.sample(_1450Smplr, _4685._m7);
                    float _17409 = fast::max(0.25, _17437.y) * (1.0 - (_17444.x * _361._m16));
                    float3 _26366;
                    _26366 = float3(0.0);
                    for (int _26365 = 0; _26365 < _361._m27; )
                    {
                        float3 _17497 = (_361._m29[_26365]._m1.xyz * _361._m29[_26365]._m1.w) * _361._m13;
                        _26366 += (powr(fast::max(mix(float3(dot(_17497, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _17497, float3(_361._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_361._m29[_26365]._m0.z, 0.0));
                        _26365++;
                        continue;
                    }
                    float3 _17432 = (powr(fast::max((powr(float3(2.0) + _933.sample(_933Smplr, _17378, level(6.0)).xyz, float3(2.0)) * float3(_361._m12)) * _17409, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _17399)) + (((_26366 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_17409), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _17399));
                    float3 _26378;
                    float3 _26381;
                    if (_361._m23 == 0)
                    {
                        int3 _17538 = clamp(int3(floor(((_4685._m0 - _361._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_361._m5._m3.xyz) - int3(1));
                        int _17559 = ((((_17538.z * int(_361._m5._m3.y)) + _17538.y) * int(_361._m5._m3.x)) + _17538.x) * 2;
                        int _17565 = _17559 + 1;
                        float3 _26379;
                        float3 _26382;
                        _26382 = float3(0.0);
                        _26379 = float3(0.0);
                        float3 _27126;
                        float3 _27127;
                        for (int _26367 = 0; _26367 < _1361._m0[_17565]; _26382 = _27127, _26379 = _27126, _26367++)
                        {
                            int _17308 = _1361._m0[_17559] + _26367;
                            do
                            {
                                float3 _17605 = _3897._m1[_1378._m0[_17308]]._m0.xyz - _4685._m0;
                                float _17614 = fast::clamp(1.0 - (length(_17605) / _3897._m1[_1378._m0[_17308]]._m0.w), 0.0, 1.0);
                                if (_17614 <= 0.0)
                                {
                                    _27127 = _26382;
                                    _27126 = _26379;
                                    break;
                                }
                                float3 _17628 = fast::normalize(_361._m2 * float4(_17605, 0.0)).xyz;
                                bool _17639 = _1033._m14 != 0;
                                float _17643 = dot(_17628, _26364);
                                float _26942;
                                if ((((_1033._m7 & 112) != int(0u)) || ((_1033._m7 & 8) != int(0u))) || _17639)
                                {
                                    _26942 = abs(_17643);
                                }
                                else
                                {
                                    _26942 = fast::max(0.0, _17643);
                                }
                                if ((_17614 * _26942) <= 0.0)
                                {
                                    _27127 = _26382;
                                    _27126 = _26379;
                                    break;
                                }
                                float3 _17735 = (_3897._m1[_1378._m0[_17308]]._m1.xyz * _3897._m1[_1378._m0[_17308]]._m1.w) * _361._m13;
                                float3 _17748 = powr(fast::max(mix(float3(dot(_17735, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _17735, float3(_361._m14)) * _17614, float3(0.0)), float3(2.2000000476837158203125));
                                float _27000;
                                do
                                {
                                    if (_3897._m1[_1378._m0[_17308]]._m2.x < 0.0)
                                    {
                                        _27000 = 1.0;
                                        break;
                                    }
                                    float2 _17811 = float2(int2(_3081.get_width(), _3081.get_height()));
                                    float2 _17818 = _3897._m1[_1378._m0[_17308]]._m2 / _17811;
                                    float3 _17828 = _4685._m0 - _3897._m1[_1378._m0[_17308]]._m0.xyz;
                                    float _17840 = ((_3897._m1[_1378._m0[_17308]]._m0.w * 3.0) * (length(_17828) / _3897._m1[_1378._m0[_17308]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _17862 = (_4685._m0 + ((_4685._m1 * _17840) * (1.0 - fast::max(dot(_4685._m1, fast::normalize(-_17828)), 0.0)))) - _3897._m1[_1378._m0[_17308]]._m0.xyz;
                                    float _17868 = length(_17862) / _3897._m1[_1378._m0[_17308]]._m0.w;
                                    float3 _17999 = abs(_17862);
                                    float _18001 = _17999.x;
                                    float _18003 = _17999.y;
                                    bool _18004 = _18001 >= _18003;
                                    bool _18012;
                                    if (_18004)
                                    {
                                        _18012 = _18001 >= _17999.z;
                                    }
                                    else
                                    {
                                        _18012 = _18004;
                                    }
                                    int _26945;
                                    if (_18012)
                                    {
                                        _26945 = (_17862.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _18038 = _18003 >= _18001;
                                        bool _18046;
                                        if (_18038)
                                        {
                                            _18046 = _18003 >= _17999.z;
                                        }
                                        else
                                        {
                                            _18046 = _18038;
                                        }
                                        int _26947;
                                        if (_18046)
                                        {
                                            _26947 = (_17862.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _26947 = (_17862.z > 0.0) ? 4 : 5;
                                        }
                                        _26945 = _26947;
                                    }
                                    float3 _26950;
                                    float3 _26955;
                                    if (_26945 == 0)
                                    {
                                        _26955 = float3(0.0, -1.0, 0.0);
                                        _26950 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _26951;
                                        float3 _26956;
                                        if (_26945 == 1)
                                        {
                                            _26956 = float3(0.0, -1.0, 0.0);
                                            _26951 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _26952;
                                            float3 _26957;
                                            if (_26945 == 2)
                                            {
                                                _26957 = float3(0.0, 0.0, 1.0);
                                                _26952 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _18110 = _26945 == 3;
                                                float3 _26953;
                                                if (_18110)
                                                {
                                                    _26953 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _26953 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_26945 == 4));
                                                }
                                                _26957 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_18110));
                                                _26952 = _26953;
                                            }
                                            _26956 = _26957;
                                            _26951 = _26952;
                                        }
                                        _26955 = _26956;
                                        _26950 = _26951;
                                    }
                                    float2 _17880 = float2(0.5) / _17811;
                                    float2 _17883 = _17818 + _17880;
                                    float2 _17889 = (_17818 + float2(0.03125)) - _17880;
                                    float _17896 = _17614 * fast::clamp(1.0 - (_4695 * 0.00048828125), 0.0, 1.0);
                                    int _26960;
                                    if (_17896 > 0.300000011920928955078125)
                                    {
                                        _26960 = 1;
                                    }
                                    else
                                    {
                                        _26960 = (_17896 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _17909 = max(1, (_361._m18 / _26960));
                                    float _26962;
                                    _26962 = 0.0;
                                    float _17983;
                                    for (int _26961 = 0; _26961 < _17909; _26962 = _17983, _26961++)
                                    {
                                        float3 _17955 = _17862 + (((_26950 * ((_16995 * _3346[_26961].x) - (_16993 * _3346[_26961].y))) - (_26955 * ((_16993 * _3346[_26961].x) + (_16995 * _3346[_26961].y)))) * _17840);
                                        float3 _18127 = abs(_17955);
                                        float _18129 = _18127.x;
                                        float _18131 = _18127.y;
                                        bool _18132 = _18129 >= _18131;
                                        bool _18140;
                                        if (_18132)
                                        {
                                            _18140 = _18129 >= _18127.z;
                                        }
                                        else
                                        {
                                            _18140 = _18132;
                                        }
                                        float _26963;
                                        float _26968;
                                        float _26973;
                                        int _26978;
                                        if (_18140)
                                        {
                                            bool _18146 = _17955.x > 0.0;
                                            float _26964;
                                            if (_18146)
                                            {
                                                _26964 = -_17955.z;
                                            }
                                            else
                                            {
                                                _26964 = _17955.z;
                                            }
                                            _26978 = _18146 ? 0 : 1;
                                            _26973 = _18129;
                                            _26968 = -_17955.y;
                                            _26963 = _26964;
                                        }
                                        else
                                        {
                                            bool _18166 = _18131 >= _18129;
                                            bool _18174;
                                            if (_18166)
                                            {
                                                _18174 = _18131 >= _18127.z;
                                            }
                                            else
                                            {
                                                _18174 = _18166;
                                            }
                                            float _26965;
                                            float _26970;
                                            float _26975;
                                            int _26980;
                                            if (_18174)
                                            {
                                                bool _18180 = _17955.y > 0.0;
                                                float _26971;
                                                if (_18180)
                                                {
                                                    _26971 = _17955.z;
                                                }
                                                else
                                                {
                                                    _26971 = -_17955.z;
                                                }
                                                _26980 = _18180 ? 2 : 3;
                                                _26975 = _18131;
                                                _26970 = _26971;
                                                _26965 = _17955.x;
                                            }
                                            else
                                            {
                                                bool _18198 = _17955.z > 0.0;
                                                float _26967;
                                                if (_18198)
                                                {
                                                    _26967 = _17955.x;
                                                }
                                                else
                                                {
                                                    _26967 = -_17955.x;
                                                }
                                                _26980 = _18198 ? 4 : 5;
                                                _26975 = _18127.z;
                                                _26970 = -_17955.y;
                                                _26965 = _26967;
                                            }
                                            _26978 = _26980;
                                            _26973 = _26975;
                                            _26968 = _26970;
                                            _26963 = _26965;
                                        }
                                        float2 _18223 = (float2(_26963, _26968) / float2(2.0 * _26973)) + float2(0.5);
                                        _18223.y = 1.0 - _18223.y;
                                        float3 _17979 = float3(fast::clamp(_17818 + (_18223 * float2(0.03125)), _17883, _17889), _17868);
                                        float _26983;
                                        do
                                        {
                                            if (_26978 == 0)
                                            {
                                                _26983 = _3081.sample_compare(_3081Smplr, _17979.xy, _17868);
                                                break;
                                            }
                                            else
                                            {
                                                if (_26978 == 1)
                                                {
                                                    _26983 = _3092.sample_compare(_3092Smplr, _17979.xy, _17868);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_26978 == 2)
                                                    {
                                                        _26983 = _3103.sample_compare(_3103Smplr, _17979.xy, _17868);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_26978 == 3)
                                                        {
                                                            _26983 = _3114.sample_compare(_3114Smplr, _17979.xy, _17868);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_26978 == 4)
                                                            {
                                                                _26983 = _3125.sample_compare(_3125Smplr, _17979.xy, _17868);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _26983 = _3132.sample_compare(_3132Smplr, _17979.xy, _17868);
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
                                        _17983 = _26962 + _26983;
                                    }
                                    _27000 = _26962 / float(_17909);
                                    break;
                                } while(false);
                                if (_27000 <= 0.0)
                                {
                                    _27127 = _26382;
                                    _27126 = _26379;
                                    break;
                                }
                                bool _17676 = !_17639;
                                bool _17682;
                                if (_17676)
                                {
                                    _17682 = _361._m19 != 0;
                                }
                                else
                                {
                                    _17682 = _17676;
                                }
                                float _27113;
                                if (_17682)
                                {
                                    float _27080;
                                    do
                                    {
                                        float3 _18317 = fast::normalize(float3(dot(_17628, _4685._m4), dot(_17628, _4685._m5), dot(_17628, _4685._m3)));
                                        float2 _18330 = ((_18317.xy / float2(fast::max(_18317.z, 0.100000001490116119384765625))) * _5350) * _5350;
                                        float _18336 = length(_18330) / exp2(_4702.y);
                                        float _18438 = fast::clamp((_18336 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_18438 <= 0.0)
                                        {
                                            _27080 = 1.0;
                                            break;
                                        }
                                        float3 _18445 = float3(_25997, 1.0);
                                        float4 _18447 = _1010.sample(_1010Smplr, _18445.xy, uint(rint(_18445.z)), level(_4702.y));
                                        float _18448 = _18447.w;
                                        float _18349 = 1.0 - _18448;
                                        float _18352 = _18438 * _18349;
                                        float _18369 = fast::clamp(ceil(((_18336 * _18352) * 2.0) * _361._m21), 1.0, 16.0 * _361._m21);
                                        float3 _18386 = float3((_18330 * _18352) * (float2(1.0) / float2(int3(_1010.get_width(), _1010.get_height(), _1010.get_array_size()).xy)), _18349) / float3(_18369);
                                        float _27075;
                                        float3 _27078;
                                        _27078 = float3(_25997, _18448);
                                        _27075 = 0.0;
                                        int _27074 = 0;
                                        for (;;)
                                        {
                                            bool _18398 = _27074 < int(_18369);
                                            bool _18404;
                                            if (_18398)
                                            {
                                                _18404 = (_27075 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _18404 = _18398;
                                            }
                                            if (_18404)
                                            {
                                                float3 _18408 = _27078 + _18386;
                                                float3 _18455 = float3(_18408.xy, 1.0);
                                                _27078 = _18408;
                                                _27075 = fast::max(_27075, _1010.sample(_1010Smplr, _18455.xy, uint(rint(_18455.z)), level(_4702.y)).w - _18408.z);
                                                _27074++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _27080 = fast::clamp(1.0 - (_27075 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _17689 = _27000 * _27080;
                                    if (_17689 <= 0.0)
                                    {
                                        _27127 = _26382;
                                        _27126 = _26379;
                                        break;
                                    }
                                    _27113 = _17689;
                                }
                                else
                                {
                                    _27113 = _27000;
                                }
                                _27127 = _26382 + ((_17748 * _26942) * _27113);
                                _27126 = _26379 + (((_17748 * _27113) * _25653.xyz) * powr(fast::max(0.0, dot(fast::normalize(_17628 + _4690), _26364)), _26363.w));
                                break;
                            } while(false);
                        }
                        _26381 = _26382;
                        _26378 = _26379;
                    }
                    else
                    {
                        _26381 = float3(0.0);
                        _26378 = float3(0.0);
                    }
                    float3 _26377;
                    float3 _26380;
                    _26380 = _26381;
                    _26377 = _26378;
                    spvUnsafeArray<uint4, 4> _17276;
                    float3 _27966;
                    float3 _27967;
                    for (int _26368 = 0; _26368 < _3927._m0; _26380 = _27967, _26377 = _27966, _26368++)
                    {
                        _17276[0] = _3934._m1[0u];
                        _17276[1] = _3934._m1[1u];
                        _17276[2] = _3934._m1[2u];
                        _17276[3] = _3934._m1[3u];
                        if ((_17276[_26368 >> 7][(_26368 >> 5) & 3] & (1u << uint(_26368 & 31))) != 0u)
                        {
                            float3 _26909;
                            float3 _26910;
                            do
                            {
                                float3 _18531 = _3927._m1[_26368]._m0.xyz - _4685._m0;
                                float _18540 = fast::clamp(1.0 - (length(_18531) / _3927._m1[_26368]._m0.w), 0.0, 1.0);
                                if (_18540 <= 0.0)
                                {
                                    _26910 = _26380;
                                    _26909 = _26377;
                                    break;
                                }
                                float3 _18554 = fast::normalize(_361._m2 * float4(_18531, 0.0)).xyz;
                                bool _18565 = _1033._m14 != 0;
                                float _18569 = dot(_18554, _26364);
                                float _26725;
                                if ((((_1033._m7 & 112) != int(0u)) || ((_1033._m7 & 8) != int(0u))) || _18565)
                                {
                                    _26725 = abs(_18569);
                                }
                                else
                                {
                                    _26725 = fast::max(0.0, _18569);
                                }
                                if ((_18540 * _26725) <= 0.0)
                                {
                                    _26910 = _26380;
                                    _26909 = _26377;
                                    break;
                                }
                                float3 _18661 = (_3927._m1[_26368]._m1.xyz * _3927._m1[_26368]._m1.w) * _361._m13;
                                float3 _18674 = powr(fast::max(mix(float3(dot(_18661, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _18661, float3(_361._m14)) * _18540, float3(0.0)), float3(2.2000000476837158203125));
                                float _26783;
                                do
                                {
                                    if (_3927._m1[_26368]._m2.x < 0.0)
                                    {
                                        _26783 = 1.0;
                                        break;
                                    }
                                    float2 _18737 = float2(int2(_3081.get_width(), _3081.get_height()));
                                    float2 _18744 = _3927._m1[_26368]._m2 / _18737;
                                    float3 _18754 = _4685._m0 - _3927._m1[_26368]._m0.xyz;
                                    float _18766 = ((_3927._m1[_26368]._m0.w * 3.0) * (length(_18754) / _3927._m1[_26368]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _18788 = (_4685._m0 + ((_4685._m1 * _18766) * (1.0 - fast::max(dot(_4685._m1, fast::normalize(-_18754)), 0.0)))) - _3927._m1[_26368]._m0.xyz;
                                    float _18794 = length(_18788) / _3927._m1[_26368]._m0.w;
                                    float3 _18925 = abs(_18788);
                                    float _18927 = _18925.x;
                                    float _18929 = _18925.y;
                                    bool _18930 = _18927 >= _18929;
                                    bool _18938;
                                    if (_18930)
                                    {
                                        _18938 = _18927 >= _18925.z;
                                    }
                                    else
                                    {
                                        _18938 = _18930;
                                    }
                                    int _26728;
                                    if (_18938)
                                    {
                                        _26728 = (_18788.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _18964 = _18929 >= _18927;
                                        bool _18972;
                                        if (_18964)
                                        {
                                            _18972 = _18929 >= _18925.z;
                                        }
                                        else
                                        {
                                            _18972 = _18964;
                                        }
                                        int _26730;
                                        if (_18972)
                                        {
                                            _26730 = (_18788.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _26730 = (_18788.z > 0.0) ? 4 : 5;
                                        }
                                        _26728 = _26730;
                                    }
                                    float3 _26733;
                                    float3 _26738;
                                    if (_26728 == 0)
                                    {
                                        _26738 = float3(0.0, -1.0, 0.0);
                                        _26733 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _26734;
                                        float3 _26739;
                                        if (_26728 == 1)
                                        {
                                            _26739 = float3(0.0, -1.0, 0.0);
                                            _26734 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _26735;
                                            float3 _26740;
                                            if (_26728 == 2)
                                            {
                                                _26740 = float3(0.0, 0.0, 1.0);
                                                _26735 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _19036 = _26728 == 3;
                                                float3 _26736;
                                                if (_19036)
                                                {
                                                    _26736 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _26736 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_26728 == 4));
                                                }
                                                _26740 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_19036));
                                                _26735 = _26736;
                                            }
                                            _26739 = _26740;
                                            _26734 = _26735;
                                        }
                                        _26738 = _26739;
                                        _26733 = _26734;
                                    }
                                    float2 _18806 = float2(0.5) / _18737;
                                    float2 _18809 = _18744 + _18806;
                                    float2 _18815 = (_18744 + float2(0.03125)) - _18806;
                                    float _18822 = _18540 * fast::clamp(1.0 - (_4695 * 0.00048828125), 0.0, 1.0);
                                    int _26743;
                                    if (_18822 > 0.300000011920928955078125)
                                    {
                                        _26743 = 1;
                                    }
                                    else
                                    {
                                        _26743 = (_18822 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _18835 = max(1, (_361._m18 / _26743));
                                    float _26745;
                                    _26745 = 0.0;
                                    float _18909;
                                    for (int _26744 = 0; _26744 < _18835; _26745 = _18909, _26744++)
                                    {
                                        float3 _18881 = _18788 + (((_26733 * ((_16995 * _3346[_26744].x) - (_16993 * _3346[_26744].y))) - (_26738 * ((_16993 * _3346[_26744].x) + (_16995 * _3346[_26744].y)))) * _18766);
                                        float3 _19053 = abs(_18881);
                                        float _19055 = _19053.x;
                                        float _19057 = _19053.y;
                                        bool _19058 = _19055 >= _19057;
                                        bool _19066;
                                        if (_19058)
                                        {
                                            _19066 = _19055 >= _19053.z;
                                        }
                                        else
                                        {
                                            _19066 = _19058;
                                        }
                                        float _26746;
                                        float _26751;
                                        float _26756;
                                        int _26761;
                                        if (_19066)
                                        {
                                            bool _19072 = _18881.x > 0.0;
                                            float _26747;
                                            if (_19072)
                                            {
                                                _26747 = -_18881.z;
                                            }
                                            else
                                            {
                                                _26747 = _18881.z;
                                            }
                                            _26761 = _19072 ? 0 : 1;
                                            _26756 = _19055;
                                            _26751 = -_18881.y;
                                            _26746 = _26747;
                                        }
                                        else
                                        {
                                            bool _19092 = _19057 >= _19055;
                                            bool _19100;
                                            if (_19092)
                                            {
                                                _19100 = _19057 >= _19053.z;
                                            }
                                            else
                                            {
                                                _19100 = _19092;
                                            }
                                            float _26748;
                                            float _26753;
                                            float _26758;
                                            int _26763;
                                            if (_19100)
                                            {
                                                bool _19106 = _18881.y > 0.0;
                                                float _26754;
                                                if (_19106)
                                                {
                                                    _26754 = _18881.z;
                                                }
                                                else
                                                {
                                                    _26754 = -_18881.z;
                                                }
                                                _26763 = _19106 ? 2 : 3;
                                                _26758 = _19057;
                                                _26753 = _26754;
                                                _26748 = _18881.x;
                                            }
                                            else
                                            {
                                                bool _19124 = _18881.z > 0.0;
                                                float _26750;
                                                if (_19124)
                                                {
                                                    _26750 = _18881.x;
                                                }
                                                else
                                                {
                                                    _26750 = -_18881.x;
                                                }
                                                _26763 = _19124 ? 4 : 5;
                                                _26758 = _19053.z;
                                                _26753 = -_18881.y;
                                                _26748 = _26750;
                                            }
                                            _26761 = _26763;
                                            _26756 = _26758;
                                            _26751 = _26753;
                                            _26746 = _26748;
                                        }
                                        float2 _19149 = (float2(_26746, _26751) / float2(2.0 * _26756)) + float2(0.5);
                                        _19149.y = 1.0 - _19149.y;
                                        float3 _18905 = float3(fast::clamp(_18744 + (_19149 * float2(0.03125)), _18809, _18815), _18794);
                                        float _26766;
                                        do
                                        {
                                            if (_26761 == 0)
                                            {
                                                _26766 = _3081.sample_compare(_3081Smplr, _18905.xy, _18794);
                                                break;
                                            }
                                            else
                                            {
                                                if (_26761 == 1)
                                                {
                                                    _26766 = _3092.sample_compare(_3092Smplr, _18905.xy, _18794);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_26761 == 2)
                                                    {
                                                        _26766 = _3103.sample_compare(_3103Smplr, _18905.xy, _18794);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_26761 == 3)
                                                        {
                                                            _26766 = _3114.sample_compare(_3114Smplr, _18905.xy, _18794);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_26761 == 4)
                                                            {
                                                                _26766 = _3125.sample_compare(_3125Smplr, _18905.xy, _18794);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _26766 = _3132.sample_compare(_3132Smplr, _18905.xy, _18794);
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
                                        _18909 = _26745 + _26766;
                                    }
                                    _26783 = _26745 / float(_18835);
                                    break;
                                } while(false);
                                if (_26783 <= 0.0)
                                {
                                    _26910 = _26380;
                                    _26909 = _26377;
                                    break;
                                }
                                bool _18602 = !_18565;
                                bool _18608;
                                if (_18602)
                                {
                                    _18608 = _361._m19 != 0;
                                }
                                else
                                {
                                    _18608 = _18602;
                                }
                                float _26896;
                                if (_18608)
                                {
                                    float _26863;
                                    do
                                    {
                                        float3 _19243 = fast::normalize(float3(dot(_18554, _4685._m4), dot(_18554, _4685._m5), dot(_18554, _4685._m3)));
                                        float2 _19256 = ((_19243.xy / float2(fast::max(_19243.z, 0.100000001490116119384765625))) * _5350) * _5350;
                                        float _19262 = length(_19256) / exp2(_4702.y);
                                        float _19364 = fast::clamp((_19262 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_19364 <= 0.0)
                                        {
                                            _26863 = 1.0;
                                            break;
                                        }
                                        float3 _19371 = float3(_25997, 1.0);
                                        float4 _19373 = _1010.sample(_1010Smplr, _19371.xy, uint(rint(_19371.z)), level(_4702.y));
                                        float _19374 = _19373.w;
                                        float _19275 = 1.0 - _19374;
                                        float _19278 = _19364 * _19275;
                                        float _19295 = fast::clamp(ceil(((_19262 * _19278) * 2.0) * _361._m21), 1.0, 16.0 * _361._m21);
                                        float3 _19312 = float3((_19256 * _19278) * (float2(1.0) / float2(int3(_1010.get_width(), _1010.get_height(), _1010.get_array_size()).xy)), _19275) / float3(_19295);
                                        float _26858;
                                        float3 _26861;
                                        _26861 = float3(_25997, _19374);
                                        _26858 = 0.0;
                                        int _26857 = 0;
                                        for (;;)
                                        {
                                            bool _19324 = _26857 < int(_19295);
                                            bool _19330;
                                            if (_19324)
                                            {
                                                _19330 = (_26858 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _19330 = _19324;
                                            }
                                            if (_19330)
                                            {
                                                float3 _19334 = _26861 + _19312;
                                                float3 _19381 = float3(_19334.xy, 1.0);
                                                _26861 = _19334;
                                                _26858 = fast::max(_26858, _1010.sample(_1010Smplr, _19381.xy, uint(rint(_19381.z)), level(_4702.y)).w - _19334.z);
                                                _26857++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _26863 = fast::clamp(1.0 - (_26858 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _18615 = _26783 * _26863;
                                    if (_18615 <= 0.0)
                                    {
                                        _26910 = _26380;
                                        _26909 = _26377;
                                        break;
                                    }
                                    _26896 = _18615;
                                }
                                else
                                {
                                    _26896 = _26783;
                                }
                                _26910 = _26380 + ((_18674 * _26725) * _26896);
                                _26909 = _26377 + (((_18674 * _26896) * _25653.xyz) * powr(fast::max(0.0, dot(fast::normalize(_18554 + _4690), _26364)), _26363.w));
                                break;
                            } while(false);
                            _27967 = _26910;
                            _27966 = _26909;
                        }
                        else
                        {
                            _27967 = _26380;
                            _27966 = _26377;
                        }
                    }
                    float3 _26431;
                    do
                    {
                        float4 _19504 = _1435.sample(_1435Smplr, _4685._m7);
                        float3 _19512 = ((_19504.xyz * 2.0) - float3(1.0)) * _361._m15;
                        float _19430 = length(_19512);
                        if (_19430 == 0.0)
                        {
                            _26431 = _26380;
                            break;
                        }
                        float _19456 = _19430 * ((dot(_4685._m3, fast::normalize(float3x3(_361._m2[0].xyz, _361._m2[1].xyz, _361._m2[2].xyz) * _19512)) < (-0.25)) ? 0.25 : 1.0);
                        if (_19456 == 0.0)
                        {
                            _26431 = _26380;
                            break;
                        }
                        float3 _19472 = (_4685._m0 * 0.0500000007450580596923828125) + float3(float(_361._m11) * 0.0005000000237487256526947021484375);
                        float3 _19527 = floor(_19472);
                        float3 _19530 = _19472 - _19527;
                        float3 _19538 = (_19530 * _19530) * (float3(3.0) - (_19530 * 2.0));
                        float3 _19612 = fract(_19527 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19621 = _19612 + float3(dot(_19612, _19612.yxz + float3(19.1900005340576171875)));
                        float _19623 = _19621.x;
                        float _19625 = _19621.y;
                        float _19628 = _19621.z;
                        float3 _19655 = fract((_19527 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19664 = _19655 + float3(dot(_19655, _19655.yxz + float3(19.1900005340576171875)));
                        float _19666 = _19664.x;
                        float _19668 = _19664.y;
                        float _19671 = _19664.z;
                        float _19552 = _19538.x;
                        float3 _19698 = fract((_19527 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19707 = _19698 + float3(dot(_19698, _19698.yxz + float3(19.1900005340576171875)));
                        float _19709 = _19707.x;
                        float _19711 = _19707.y;
                        float _19714 = _19707.z;
                        float3 _19741 = fract((_19527 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19750 = _19741 + float3(dot(_19741, _19741.yxz + float3(19.1900005340576171875)));
                        float _19752 = _19750.x;
                        float _19754 = _19750.y;
                        float _19757 = _19750.z;
                        float _19570 = _19538.z;
                        float3 _19784 = fract((_19527 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19793 = _19784 + float3(dot(_19784, _19784.yxz + float3(19.1900005340576171875)));
                        float _19795 = _19793.x;
                        float _19797 = _19793.y;
                        float _19800 = _19793.z;
                        float3 _19827 = fract((_19527 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19836 = _19827 + float3(dot(_19827, _19827.yxz + float3(19.1900005340576171875)));
                        float _19838 = _19836.x;
                        float _19840 = _19836.y;
                        float _19843 = _19836.z;
                        float3 _19870 = fract((_19527 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19879 = _19870 + float3(dot(_19870, _19870.yxz + float3(19.1900005340576171875)));
                        float _19881 = _19879.x;
                        float _19883 = _19879.y;
                        float _19886 = _19879.z;
                        float3 _19913 = fract((_19527 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19922 = _19913 + float3(dot(_19913, _19913.yxz + float3(19.1900005340576171875)));
                        float _19924 = _19922.x;
                        float _19926 = _19922.y;
                        float _19929 = _19922.z;
                        float _19607 = mix(mix(mix(dot(_19530, float3(-1.0) + (fract(float3((_19623 + _19625) * _19628, (_19623 + _19628) * _19625, (_19625 + _19628) * _19623)) * 2.0)), dot(_19530 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_19666 + _19668) * _19671, (_19666 + _19671) * _19668, (_19668 + _19671) * _19666)) * 2.0)), _19552), mix(dot(_19530 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_19709 + _19711) * _19714, (_19709 + _19714) * _19711, (_19711 + _19714) * _19709)) * 2.0)), dot(_19530 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_19752 + _19754) * _19757, (_19752 + _19757) * _19754, (_19754 + _19757) * _19752)) * 2.0)), _19552), _19570), mix(mix(dot(_19530 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_19795 + _19797) * _19800, (_19795 + _19800) * _19797, (_19797 + _19800) * _19795)) * 2.0)), dot(_19530 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_19838 + _19840) * _19843, (_19838 + _19843) * _19840, (_19840 + _19843) * _19838)) * 2.0)), _19552), mix(dot(_19530 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_19881 + _19883) * _19886, (_19881 + _19886) * _19883, (_19883 + _19886) * _19881)) * 2.0)), dot(_19530 - float3(1.0), float3(-1.0) + (fract(float3((_19924 + _19926) * _19929, (_19924 + _19929) * _19926, (_19926 + _19929) * _19924)) * 2.0)), _19552), _19570), _19538.y);
                        _26431 = _26380 + fast::max(float3(0.0), ((_17432 + _26380) * _19456) * fast::clamp(powr(1.019999980926513671875 - abs(_19607), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _19979 = (_1033._m7 & 112) != int(0u);
                    bool _19983 = (_1033._m7 & 8) != int(0u);
                    bool _19986 = _1033._m14 != 0;
                    float _20124 = 1.0 - fast::clamp(_16979 * 0.001953125, 0.0, 1.0);
                    float3 _26433;
                    float3 _26434;
                    _26434 = _26431;
                    _26433 = _26377;
                    float3 _27980;
                    float3 _27981;
                    float _28136;
                    float _26581;
                    for (int _26432 = 0; _26432 < _361._m27; _26581 = _28136, _26434 = _27981, _26433 = _27980, _26432++)
                    {
                        float3 _20008 = fast::normalize(_361._m2 * float4(_361._m29[_26432]._m0.xyz, 0.0)).xyz;
                        float _20012 = dot(_20008, _26364);
                        float _26549;
                        if ((_19979 || _19983) || _19986)
                        {
                            _26549 = abs(_20012);
                        }
                        else
                        {
                            _26549 = fast::max(0.0, _20012);
                        }
                        if (_26549 <= 0.0)
                        {
                            _28136 = _26581;
                            _27981 = _26434;
                            _27980 = _26433;
                            continue;
                        }
                        float _26617;
                        if (_361._m29[_26432]._m5 > 0.0)
                        {
                            float _20168 = mix(1.0, _2525.sample(_2525Smplr, (((_4685._m0.xy + (_361._m41.xy * (_361._m41.z - _4685._m0.z))) - _361._m40.xy) * _361._m40.zw), level(0.0)).x, _361._m29[_26432]._m5 * fast::clamp(1.0 - ((_4685._m0.z - _361._m41.z) * _361._m41.w), 0.0, 1.0));
                            if (_20168 <= 0.0)
                            {
                                _28136 = _26581;
                                _27981 = _26434;
                                _27980 = _26433;
                                continue;
                            }
                            _26617 = _20168;
                        }
                        else
                        {
                            _26617 = 1.0;
                        }
                        float _26576;
                        do
                        {
                            if (_361._m29[_26432]._m3 == 0)
                            {
                                _26576 = 1.0;
                                break;
                            }
                            float2 _20220 = float2(1.0) / float2(int3(_2641.get_width(), _2641.get_height(), _2641.get_array_size()).xy);
                            bool _26568;
                            float _26577;
                            int _26552 = 0;
                            for (;;)
                            {
                                if (_26552 < _361._m29[_26432]._m3)
                                {
                                    int _20303 = _26552 / 4;
                                    int _20305 = spvSMod(_26552, 4);
                                    float4 _20321 = _361._m29[_26432]._m7[_26552] * float4(_4685._m0 + (_17378 * _361._m29[_26432]._m2[_20303][_20305]), 1.0);
                                    float _20324 = _20321.x * 0.5;
                                    float _20325 = _20324 + 0.5;
                                    float _20328 = _20321.y * 0.5;
                                    float _20329 = 0.5 - _20328;
                                    float _20331 = _20321.z;
                                    float3 _20332 = float3(_20325, _20329, _20331);
                                    float _20348 = _20220.x * 2.0;
                                    float _20349 = fast::min(fast::min(_20325, _20329), fast::min(0.5 - _20324, _20328 + 0.5)) - _20348;
                                    if ((isunordered(_20349, 0.0) || _20349 < 0.0))
                                    {
                                        _26552++;
                                        continue;
                                    }
                                    float _20397 = float(_361._m29[_26432]._m4 + _26552);
                                    int _26553;
                                    float _26554;
                                    _26554 = 0.0;
                                    _26553 = -1;
                                    float _26575;
                                    for (; _26553 <= 1; _26554 = _26575, _26553++)
                                    {
                                        _26575 = _26554;
                                        for (int _26573 = -1; _26573 <= 1; )
                                        {
                                            float4 _20424 = float4(_20332.xy + (float2(float(_26553), float(_26573)) * _20220), _20397, _20331);
                                            _26575 += _2641.sample_compare(_2641Smplr, _20424.xy, uint(rint(_20424.z)), _20331);
                                            _26573++;
                                            continue;
                                        }
                                    }
                                    float _20438 = _26554 * 0.111111111938953399658203125;
                                    int _20369 = _26552 + 1;
                                    bool _20375 = _361._m29[_26432]._m6 > 0.0;
                                    float _26555;
                                    if ((_20369 == _361._m29[_26432]._m3) && _20375)
                                    {
                                        _26555 = mix(1.0, _20438, fast::clamp(_20349 / _361._m29[_26432]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _26555 = _20438;
                                    }
                                    float _20245 = _20349 * 10.0;
                                    bool _20247 = _20245 < 1.0;
                                    bool _20254;
                                    if (_20247)
                                    {
                                        _20254 = _20369 < _361._m29[_26432]._m3;
                                    }
                                    else
                                    {
                                        _20254 = _20247;
                                    }
                                    float _26565;
                                    if (_20254)
                                    {
                                        float4 _20463 = _361._m29[_26432]._m7[_20369] * float4(_4685._m0 + (_17378 * _361._m29[_26432]._m2[_20369 / 4][spvSMod(_20369, 4)]), 1.0);
                                        float _20466 = _20463.x * 0.5;
                                        float _20467 = _20466 + 0.5;
                                        float _20470 = _20463.y * 0.5;
                                        float _20471 = 0.5 - _20470;
                                        float _20473 = _20463.z;
                                        float3 _20474 = float3(_20467, _20471, _20473);
                                        float _20491 = fast::min(fast::min(_20467, _20471), fast::min(0.5 - _20466, _20470 + 0.5)) - _20348;
                                        float _26566;
                                        if (_20491 >= 0.0)
                                        {
                                            float _20539 = float(_361._m29[_26432]._m4 + _20369);
                                            int _26560;
                                            float _26561;
                                            _26561 = 0.0;
                                            _26560 = -1;
                                            float _26572;
                                            for (; _26560 <= 1; _26561 = _26572, _26560++)
                                            {
                                                _26572 = _26561;
                                                for (int _26570 = -1; _26570 <= 1; )
                                                {
                                                    float4 _20566 = float4(_20474.xy + (float2(float(_26560), float(_26570)) * _20220), _20539, _20473);
                                                    _26572 += _2641.sample_compare(_2641Smplr, _20566.xy, uint(rint(_20566.z)), _20473);
                                                    _26570++;
                                                    continue;
                                                }
                                            }
                                            float _20580 = _26561 * 0.111111111938953399658203125;
                                            float _26562;
                                            if (((_26552 + 2) == _361._m29[_26432]._m3) && _20375)
                                            {
                                                _26562 = mix(1.0, _20580, fast::clamp(_20491 / _361._m29[_26432]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _26562 = _20580;
                                            }
                                            _26566 = mix(_26562, _26555, _20245);
                                        }
                                        else
                                        {
                                            float _26567;
                                            if (_20375)
                                            {
                                                _26567 = mix(1.0, _26555, _20245);
                                            }
                                            else
                                            {
                                                _26567 = _26555;
                                            }
                                            _26566 = _26567;
                                        }
                                        _26565 = _26566;
                                    }
                                    else
                                    {
                                        _26565 = _26555;
                                    }
                                    _26577 = _26565;
                                    _26568 = true;
                                    break;
                                }
                                else
                                {
                                    _26577 = _26581;
                                    _26568 = false;
                                    break;
                                }
                            }
                            if (_26568)
                            {
                                _26576 = _26577;
                                break;
                            }
                            _26576 = 1.0;
                            break;
                        } while(false);
                        float _20054 = _26617 * _26576;
                        if (_20054 <= 0.0)
                        {
                            _28136 = _26576;
                            _27981 = _26434;
                            _27980 = _26433;
                            continue;
                        }
                        bool _20060 = !_19986;
                        bool _20066;
                        if (_20060)
                        {
                            _20066 = _361._m19 != 0;
                        }
                        else
                        {
                            _20066 = _20060;
                        }
                        bool _20072;
                        if (_20066)
                        {
                            _20072 = _5350 != 0.0;
                        }
                        else
                        {
                            _20072 = _20066;
                        }
                        float _26715;
                        if (_20072 && (_20124 > 0.0))
                        {
                            float _26670;
                            do
                            {
                                float3 _20618 = fast::normalize(float3(dot(_20008, _4685._m4), dot(_20008, _4685._m5), dot(_20008, _4685._m3)));
                                float2 _20631 = ((_20618.xy / float2(fast::max(_20618.z, 0.100000001490116119384765625))) * _5350) * _5350;
                                float _20637 = length(_20631) / exp2(_4702.y);
                                float _20739 = fast::clamp((_20637 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_20739 <= 0.0)
                                {
                                    _26670 = 1.0;
                                    break;
                                }
                                float3 _20746 = float3(_25997, 1.0);
                                float4 _20748 = _1010.sample(_1010Smplr, _20746.xy, uint(rint(_20746.z)), level(_4702.y));
                                float _20749 = _20748.w;
                                float _20650 = 1.0 - _20749;
                                float _20653 = _20739 * _20650;
                                float _20670 = fast::clamp(ceil(((_20637 * _20653) * 2.0) * _361._m21), 1.0, 16.0 * _361._m21);
                                float3 _20687 = float3((_20631 * _20653) * (float2(1.0) / float2(int3(_1010.get_width(), _1010.get_height(), _1010.get_array_size()).xy)), _20650) / float3(_20670);
                                float _26665;
                                float3 _26668;
                                _26668 = float3(_25997, _20749);
                                _26665 = 0.0;
                                int _26664 = 0;
                                for (;;)
                                {
                                    bool _20699 = _26664 < int(_20670);
                                    bool _20705;
                                    if (_20699)
                                    {
                                        _20705 = (_26665 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _20705 = _20699;
                                    }
                                    if (_20705)
                                    {
                                        float3 _20709 = _26668 + _20687;
                                        float3 _20756 = float3(_20709.xy, 1.0);
                                        _26668 = _20709;
                                        _26665 = fast::max(_26665, _1010.sample(_1010Smplr, _20756.xy, uint(rint(_20756.z)), level(_4702.y)).w - _20709.z);
                                        _26664++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _26670 = fast::clamp(1.0 - (_26665 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _20084 = _20054 * mix(1.0, _26670, _20124);
                            if (_20084 <= 0.0)
                            {
                                _28136 = _26576;
                                _27981 = _26434;
                                _27980 = _26433;
                                continue;
                            }
                            _26715 = _20084;
                        }
                        else
                        {
                            _26715 = _20054;
                        }
                        float3 _20779 = (_361._m29[_26432]._m1.xyz * _361._m29[_26432]._m1.w) * _361._m13;
                        float3 _20792 = powr(fast::max(mix(float3(dot(_20779, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _20779, float3(_361._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _28136 = _26576;
                        _27981 = _26434 + ((_20792 * _26549) * _26715);
                        _27980 = _26433 + (((_20792 * _26715) * _25653.xyz) * powr(fast::max(0.0, dot(fast::normalize(_20008 + _4690), _26364)), _26363.w));
                    }
                    _26441 = _26433;
                    _26436 = _26434;
                    _26435 = _17432;
                }
                else
                {
                    _26441 = float3(0.0);
                    _26436 = float3(0.0);
                    _26435 = float3(0.0);
                }
                float3 _26450;
                float3 _26451;
                float3 _26452;
                if (_16981 > 0.0)
                {
                    float3 _17019 = float3(_16981);
                    bool _20844;
                    if (_4624)
                    {
                        _20844 = (_1033._m7 & 120) == 0;
                    }
                    else
                    {
                        _20844 = _4624;
                    }
                    float3 _20847 = fast::normalize(_4685._m1);
                    float3 _26438;
                    _26438 = float3(0.0);
                    float3 _27982;
                    for (int _26437 = 0; _26437 < _361._m27; _26438 = _27982, _26437++)
                    {
                        float _20860 = dot(_361._m29[_26437]._m0.xyz, _20847);
                        float _26527;
                        if (_20844)
                        {
                            _26527 = fast::max(0.0, _20860);
                        }
                        else
                        {
                            _26527 = abs(_20860);
                        }
                        if (_26527 <= 0.0)
                        {
                            _27982 = _26438;
                            continue;
                        }
                        float _26529;
                        if (_361._m29[_26437]._m5 > 0.0)
                        {
                            _26529 = mix(1.0, _2525.sample(_2525Smplr, (((_4685._m0.xy + (_361._m41.xy * (_361._m41.z - _4685._m0.z))) - _361._m40.xy) * _361._m40.zw), level(0.0)).x, _361._m29[_26437]._m5 * fast::clamp(1.0 - ((_4685._m0.z - _361._m41.z) * _361._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _26529 = 1.0;
                        }
                        float _26542;
                        if (_26529 > 0.0)
                        {
                            float _26532;
                            do
                            {
                                int _20976 = _361._m29[_26437]._m3 - 1;
                                if (_20976 < 0)
                                {
                                    _26532 = 1.0;
                                    break;
                                }
                                float4 _21057 = _361._m29[_26437]._m7[_20976] * float4(_4685._m0 + (_20847 * _361._m29[_26437]._m2[_20976 / 4][spvSMod(_20976, 4)]), 1.0);
                                float _21060 = _21057.x * 0.5;
                                float _21061 = _21060 + 0.5;
                                float _21064 = _21057.y * 0.5;
                                float _21065 = 0.5 - _21064;
                                float _21067 = _21057.z;
                                float _21085 = fast::min(fast::min(_21061, _21065), fast::min(0.5 - _21060, _21064 + 0.5)) - ((float2(1.0) / float2(int3(_2641.get_width(), _2641.get_height(), _2641.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_21085, 0.0) || _21085 < 0.0))
                                {
                                    _26532 = 1.0;
                                    break;
                                }
                                float4 _21012 = float4(_21061, _21065, float(_361._m29[_26437]._m4 + _20976), _21067);
                                float _21014 = _2641.sample_compare(_2641Smplr, _21012.xy, uint(rint(_21012.z)), _21067);
                                float _26531;
                                if (_361._m29[_26437]._m6 > 0.0)
                                {
                                    _26531 = mix(1.0, _21014, fast::clamp(_21085 / _361._m29[_26437]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _26531 = _21014;
                                }
                                _26532 = _26531;
                                break;
                            } while(false);
                            _26542 = _26529 * _26532;
                        }
                        else
                        {
                            _26542 = _26529;
                        }
                        float3 _21107 = (_361._m29[_26437]._m1.xyz * _361._m29[_26437]._m1.w) * _361._m13;
                        _27982 = _26438 + ((powr(fast::max(mix(float3(dot(_21107, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _21107, float3(_361._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _26527) * _26542);
                    }
                    _26452 = mix(_26435, _4685._m9, _17019);
                    _26451 = mix(_26436, _4685._m10 + _26438, _17019);
                    _26450 = _26441 * (1.0 - _16981);
                }
                else
                {
                    _26452 = _26435;
                    _26451 = _26436;
                    _26450 = _26441;
                }
                float4 _5170 = out.m_4619;
                float3 _21141 = powr(fast::max((powr(fast::max(_5170.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _26452 + _26451, float3(_1033._m19))) + (_26450 * _1033._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_4619.x = _21141.x;
                out.m_4619.y = _21141.y;
                out.m_4619.z = _21141.z;
            }
            if ((_1033._m14 & 262144) == 262144)
            {
                float4 _5195 = out.m_4619;
                float3 _5197 = _5195.xyz + (_26036.xyz * _1033._m20);
                out.m_4619.x = _5197.x;
                out.m_4619.y = _5197.y;
                out.m_4619.z = _5197.z;
            }
            float4 _5205 = out.m_4619;
            float4 _26525;
            do
            {
                float _21274 = _361._m6.w * _361._m34;
                float3 _21348 = transpose(float3x3(_361._m2[0].xyz, _361._m2[1].xyz, _361._m2[2].xyz)) * _361._m2[3].xyz;
                float3 _21349 = -_21348;
                float _21301 = _21349.z;
                float _21305 = fast::min(_21301, _4685._m0.z);
                float _21309 = fast::max(_21301, _4685._m0.z);
                float _21312 = _21309 - _21305;
                float _26502;
                if (_21312 > 1.0)
                {
                    _26502 = ((fast::min(_21309, _361._m35) - fast::min(_21305, _361._m35)) + (_361._m37 * (exp((-fast::max(fast::max(_21305, _361._m35) - _361._m35, 0.0)) / _361._m37) - exp((-fast::max(fast::max(_21309, _361._m35) - _361._m35, 0.0)) / _361._m37)))) / _21312;
                }
                else
                {
                    _26502 = exp((-fast::max((0.5 * (_21305 + _21309)) - _361._m35, 0.0)) / _361._m37);
                }
                float _21288 = _21274 * smoothstep(_361._m7.x, fast::max(_361._m7.y, _361._m7.x + 1.0), _4695 * mix(_26502, 1.0, _361._m36));
                float _26507;
                do
                {
                    if (_361._m6.w <= 0.0)
                    {
                        _26507 = 0.0;
                        break;
                    }
                    float _26503;
                    do
                    {
                        if (_361._m28.y <= 0.0)
                        {
                            _26503 = 0.0;
                            break;
                        }
                        _26503 = smoothstep(_361._m28.x, fast::max(_361._m28.y, _361._m28.x + 1.0), distance(_21349, _4685._m0));
                        break;
                    } while(false);
                    float _26506;
                    do
                    {
                        if (_361._m7.w <= 0.0)
                        {
                            _26506 = 0.0;
                            break;
                        }
                        float _26505;
                        _26505 = 0.0;
                        for (int _26504 = 0; _26504 < 16; )
                        {
                            float2 _21516 = mix(_21349.xy, _4685._m0.xy, float2((float(_26504) + 0.5) * 0.0625));
                            float2 _21527 = fast::min(_21516 - _361._m8.xy, _361._m8.zw - _21516);
                            _26505 += (1.0 - smoothstep(0.0, _361._m7.w, fast::min(_21527.x, _21527.y)));
                            _26504++;
                            continue;
                        }
                        _26506 = 1.0 - exp(-(((_26505 * 0.375) * distance(_21349.xy, _4685._m0.xy)) / _361._m7.w));
                        break;
                    } while(false);
                    _26507 = _361._m6.w * fast::max(_26503, _26506);
                    break;
                } while(false);
                float _26514;
                if ((_1033._m14 & 16777216) == 16777216)
                {
                    _26514 = 1.0 - smoothstep(_1033._m24, _1033._m25, _4695);
                }
                else
                {
                    _26514 = 1.0;
                }
                if ((_1033._m14 & 67108864) == 67108864)
                {
                    float3 _21183 = mix(_5205.xyz, _361._m6.xyz, float3(_21288));
                    float4 _25895;
                    _25895.x = _21183.x;
                    _25895.y = _21183.y;
                    _25895.z = _21183.z;
                    float3 _21567 = fast::normalize(_4685._m0 + _21348);
                    float4 _21601 = _933.sample(_933Smplr, float3(-_21567.x, _21567.yz));
                    float _21624 = fast::max(dot(_21567, _361._m31.xyz), 0.0);
                    float _21628 = 1.0 - abs(_21567.z);
                    float _26520;
                    do
                    {
                        if (_361._m7.z <= 0.0)
                        {
                            _26520 = 0.0;
                            break;
                        }
                        float3 _21683 = fast::normalize(_21567);
                        float _21685 = _21683.z;
                        float _26519;
                        if (_21685 > 0.0)
                        {
                            _26519 = fast::clamp((fast::max(_361._m35 - _21301, 0.0) + (_361._m37 * exp((-fast::max(fast::max(_21301, _361._m35) - _361._m35, 0.0)) / _361._m37))) / (_21685 * _361._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _26519 = 1.0;
                        }
                        _26520 = (_21274 * (1.0 - smoothstep(0.0, _361._m7.z, _21685))) * mix(_26519, 1.0, _361._m36);
                        break;
                    } while(false);
                    _26525 = float4(mix(_25895.xyz, mix((_21601.xyz * _361._m30.xyz) + (_361._m33.xyz * ((((((_21624 * _21624) * _21624) * _21624) * _21628) * _21628) + (0.5 * powr(_21624, 64.0)))), _361._m6.xyz, float3(fast::max(_26520, _361._m6.w * _361._m30.w))), float3(_26507)), _5205.w * _26514);
                    break;
                }
                float4 _26526;
                if (_1033._m26 < 0.0)
                {
                    if (_26514 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _21224 = mix(_5205.xyz, _361._m6.xyz, float3(_21288));
                    float4 _25917 = _5205;
                    _25917.x = _21224.x;
                    _25917.y = _21224.y;
                    _25917.z = _21224.z;
                    float3 _21768 = fast::normalize(_4685._m0 + _21348);
                    float4 _21802 = _933.sample(_933Smplr, float3(-_21768.x, _21768.yz));
                    float _21825 = fast::max(dot(_21768, _361._m31.xyz), 0.0);
                    float _21829 = 1.0 - abs(_21768.z);
                    float _26516;
                    do
                    {
                        if (_361._m7.z <= 0.0)
                        {
                            _26516 = 0.0;
                            break;
                        }
                        float3 _21884 = fast::normalize(_21768);
                        float _21886 = _21884.z;
                        float _26515;
                        if (_21886 > 0.0)
                        {
                            _26515 = fast::clamp((fast::max(_361._m35 - _21301, 0.0) + (_361._m37 * exp((-fast::max(fast::max(_21301, _361._m35) - _361._m35, 0.0)) / _361._m37))) / (_21886 * _361._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _26515 = 1.0;
                        }
                        _26516 = (_21274 * (1.0 - smoothstep(0.0, _361._m7.z, _21886))) * mix(_26515, 1.0, _361._m36);
                        break;
                    } while(false);
                    float3 _21237 = mix(_25917.xyz, mix((_21802.xyz * _361._m30.xyz) + (_361._m33.xyz * ((((((_21825 * _21825) * _21825) * _21825) * _21829) * _21829) + (0.5 * powr(_21825, 64.0)))), _361._m6.xyz, float3(fast::max(_26516, _361._m6.w * _361._m30.w))), float3(_26507));
                    float4 _25930 = _25917;
                    _25930.x = _21237.x;
                    _25930.y = _21237.y;
                    _25930.z = _21237.z;
                    _26526 = _25930;
                }
                else
                {
                    _26526 = mix(float4(_1033._m26, _1033._m26, _1033._m26, _1033._m27), _5205, float4(((1.0 - _21288) * (1.0 - _26507)) * _26514));
                }
                _26525 = _26526;
                break;
            } while(false);
            out.m_4619 = _26525;
        }
        if (_361._m26 == 1)
        {
            float3 _27344;
            do
            {
                int3 _22013 = clamp(int3(floor(((_4685._m0 - _361._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_361._m5._m3.xyz) - int3(1));
                int _22040 = (((((_22013.z * int(_361._m5._m3.y)) + _22013.y) * int(_361._m5._m3.x)) + _22013.x) * 2) + 1;
                if (_1361._m0[_22040] < 3)
                {
                    _27344 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1361._m0[_22040] < 6)
                    {
                        _27344 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1361._m0[_22040] < 9)
                        {
                            _27344 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _27344 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_4619.x = _27344.x;
            out.m_4619.y = _27344.y;
            out.m_4619.z = _27344.z;
        }
        break;
    } while(false);
    return out;
}


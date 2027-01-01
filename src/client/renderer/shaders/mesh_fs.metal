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

struct _255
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

struct _1022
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

struct _1367
{
    int _m0[1];
};

struct _1384
{
    int _m0[1];
};

struct _2828
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2830
{
    int _m0;
    _2828 _m1[1];
};

struct _2860
{
    int _m0;
    _2828 _m1[1];
};

struct _2867
{
    uint4 _m0[4];
    float _m1;
};

constant float _15618 = {};
constant float3 _15625 = {};
constant float4 _15644 = {};
constant float4 _17508 = {};

constant spvUnsafeArray<float2, 16> _2447 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3431 [[color(0)]];
    float m_3420 [[color(1)]];
};

struct main0_in
{
    float3 m_3437_m0 [[user(locn0)]];
    float3 m_3437_m1 [[user(locn1)]];
    float3 m_3437_m2 [[user(locn2)]];
    float3 m_3437_m3 [[user(locn3)]];
    float3 m_3437_m4 [[user(locn4)]];
    float3 m_3437_m5 [[user(locn5)]];
    float2 m_3437_m6 [[user(locn6)]];
    float3 m_3437_m7 [[user(locn7)]];
    float4 m_3437_m8 [[user(locn8)]];
    float3 m_3437_m9 [[user(locn9)]];
    float3 m_3437_m10 [[user(locn10)]];
    float m_3437_m11 [[user(locn11)]];
    float m_3409 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _330& _332 [[buffer(0)]], constant _2867& _2869 [[buffer(1)]], constant _1022& _1024 [[buffer(2)]], const device _2830& _2832 [[buffer(3)]], const device _2860& _2862 [[buffer(4)]], const device _1367& _1369 [[buffer(5)]], const device _1384& _1386 [[buffer(6)]], texture2d_array<float> _999 [[texture(0)]], depth2d<float> _2180 [[texture(1)]], depth2d<float> _2191 [[texture(2)]], depth2d<float> _2202 [[texture(3)]], depth2d<float> _2213 [[texture(4)]], depth2d<float> _2224 [[texture(5)]], depth2d<float> _2231 [[texture(6)]], texture3d<float> _1443 [[texture(7)]], texture3d<float> _1458 [[texture(8)]], texturecube<float> _894 [[texture(9)]], texture2d<float> _1161 [[texture(10)]], texture2d<float> _1165 [[texture(11)]], depth2d_array<float> _1750 [[texture(12)]], texture2d<float> _1635 [[texture(13)]], sampler _999Smplr [[sampler(0)]], sampler _2180Smplr [[sampler(1)]], sampler _2191Smplr [[sampler(2)]], sampler _2202Smplr [[sampler(3)]], sampler _2213Smplr [[sampler(4)]], sampler _2224Smplr [[sampler(5)]], sampler _2231Smplr [[sampler(6)]], sampler _1443Smplr [[sampler(7)]], sampler _1458Smplr [[sampler(8)]], sampler _894Smplr [[sampler(9)]], sampler _1161Smplr [[sampler(10)]], sampler _1165Smplr [[sampler(11)]], sampler _1750Smplr [[sampler(12)]], sampler _1635Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _255 _3437 = {};
    _3437._m0 = in.m_3437_m0;
    _3437._m1 = in.m_3437_m1;
    _3437._m2 = in.m_3437_m2;
    _3437._m3 = in.m_3437_m3;
    _3437._m4 = in.m_3437_m4;
    _3437._m5 = in.m_3437_m5;
    _3437._m6 = in.m_3437_m6;
    _3437._m7 = in.m_3437_m7;
    _3437._m8 = in.m_3437_m8;
    _3437._m9 = in.m_3437_m9;
    _3437._m10 = in.m_3437_m10;
    _3437._m11 = in.m_3437_m11;
    do
    {
        out.m_3420 = gl_FragCoord.z;
        if (_332._m25 != 0)
        {
            out.m_3431 = float4(1.0);
            break;
        }
        float3 _3442 = fast::normalize(-_3437._m2);
        float _3447 = length(_3437._m2);
        bool _3457 = _1024._m14 == 0;
        if (_3457)
        {
            float3 _3884 = float3(_3437._m6, 0.0);
            float4 _3885 = _999.sample(_999Smplr, _3884.xy, uint(rint(_3884.z)));
            float4 _16371;
            do
            {
                if (int3(_999.get_width(), _999.get_height(), _999.get_array_size()).z < 4)
                {
                    _16371 = float4(0.0);
                    break;
                }
                float3 _3902 = float3(_3437._m6, 3.0);
                _16371 = _999.sample(_999Smplr, _3902.xy, uint(rint(_3902.z)));
                break;
            } while(false);
            float3 _3477 = _3885.xyz * (1.0 - _16371.w);
            _3885.x = _3477.x;
            _3885.y = _3477.y;
            _3885.z = _3477.z;
            float3 _3496 = _3885.xyz + ((_1024._m33[0] * _16371.x).xyz * _16371.w);
            float4 _14991 = _3885;
            _14991.x = _3496.x;
            _14991.y = _3496.y;
            _14991.z = _3496.z;
            float3 _3515 = _14991.xyz + ((_1024._m33[1] * _16371.y).xyz * _16371.w);
            float4 _14999 = _14991;
            _14999.x = _3515.x;
            _14999.y = _3515.y;
            _14999.z = _3515.z;
            float3 _3534 = _14999.xyz + ((_1024._m33[2] * _16371.z).xyz * _16371.w);
            float4 _15007 = _14999;
            _15007.x = _3534.x;
            _15007.y = _3534.y;
            _15007.z = _3534.z;
            float4 _16375;
            if (_332._m26 == 2)
            {
                float3 _16373;
                do
                {
                    int3 _3965 = clamp(int3(floor(((_3437._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _3992 = (((((_3965.z * int(_332._m5._m3.y)) + _3965.y) * int(_332._m5._m3.x)) + _3965.x) * 2) + 1;
                    if (_1369._m0[_3992] < 3)
                    {
                        _16373 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1369._m0[_3992] < 6)
                        {
                            _16373 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1369._m0[_3992] < 9)
                            {
                                _16373 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16373 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3914 = _16373 * (0.5 + dot(_15007.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15016 = _15007;
                _15016.x = _3914.x;
                _15016.y = _3914.y;
                _15016.z = _3914.z;
                _16375 = _15016;
            }
            else
            {
                _16375 = _15007;
            }
            out.m_3431 = _16375 * _3437._m8;
            float _4029 = fast::clamp((_3447 - _332._m17) * 0.0078125, 0.0, 1.0);
            float3 _16496;
            float3 _16497;
            float3 _16502;
            float4 _16517;
            float3 _16521;
            if (_4029 < 1.0)
            {
                float4 _16424;
                float3 _16425;
                if ((_1024._m14 & 131072) == 131072)
                {
                    _16425 = fast::normalize(_3437._m3);
                    _16424 = float4(_16375.xyz, powr(1.0 + _1024._m11, 4.0));
                }
                else
                {
                    float3 _4161 = float3(_3437._m6, 1.0);
                    float3 _4172 = float3(_1024._m9, _1024._m9, 1.0);
                    float3 _4197 = float3(_3437._m6, 2.0);
                    float4 _4198 = _999.sample(_999Smplr, _4197.xy, uint(rint(_4197.z)));
                    float3 _4203 = _4198.xyz * _1024._m10;
                    float4 _15022;
                    _15022.x = _4203.x;
                    _15022.y = _4203.y;
                    _15022.z = _4203.z;
                    float2 _4230;
                    _4230.x = _999.calculate_clamped_lod(_999Smplr, _3437._m6);
                    _4230.y = _999.calculate_unclamped_lod(_999Smplr, _3437._m6);
                    float _4252 = powr(1.0 + (_1024._m11 * _4198.w), 4.0);
                    _16425 = fast::normalize(float3x3(_3437._m4, _3437._m5, _3437._m3) * (((_999.sample(_999Smplr, _4161.xy, uint(rint(_4161.z))).xyz * 2.0) - float3(1.0)) * _4172));
                    _16424 = float4(_15022.xyz * powr((_4252 + 8.0) / (powr(1.0 + _1024._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4252 * fast::min(1.0 / (1.0 + (_4252 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _4161.xy, uint(rint(_4161.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4172), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4252 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _4161.xy, uint(rint(_4161.z)), level(fast::max(1.0, _4230.x))).xyz * 2.0) - float3(1.0)) * _4172), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4323 = powr(fast::max(_16424.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15037 = _16424;
                _15037.x = _4323.x;
                _15037.y = _4323.y;
                _15037.z = _4323.z;
                float _4331 = fract(sin(dot(_3437._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4041 = sin(_4331);
                float _4043 = cos(_4331);
                float3 _4446 = fast::normalize(_3437._m1);
                float _4467 = 0.5 * _4446.z;
                float4 _4505 = _1458.sample(_1458Smplr, _3437._m7);
                float4 _4512 = _1458.sample(_1458Smplr, _3437._m7);
                float _4477 = fast::max(0.25, _4505.y) * (1.0 - (_4512.x * _332._m16));
                float3 _16427;
                _16427 = float3(0.0);
                for (int _16426 = 0; _16426 < _332._m27; )
                {
                    float3 _4565 = (_332._m29[_16426]._m1.xyz * _332._m29[_16426]._m1.w) * _332._m13;
                    _16427 += (powr(fast::max(mix(float3(dot(_4565, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4565, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16426]._m0.z, 0.0));
                    _16426++;
                    continue;
                }
                float3 _4500 = (powr(fast::max((powr(float3(2.0) + _894.sample(_894Smplr, _4446, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _4477, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4467)) + (((_16427 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4477), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4467));
                float3 _16439;
                float3 _16442;
                if (_332._m23 == 0)
                {
                    int3 _4606 = clamp(int3(floor(((_3437._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _4627 = ((((_4606.z * int(_332._m5._m3.y)) + _4606.y) * int(_332._m5._m3.x)) + _4606.x) * 2;
                    int _4633 = _4627 + 1;
                    float3 _16440;
                    float3 _16443;
                    _16443 = float3(0.0);
                    _16440 = float3(0.0);
                    float3 _17047;
                    float3 _17048;
                    for (int _16428 = 0; _16428 < _1369._m0[_4633]; _16443 = _17048, _16440 = _17047, _16428++)
                    {
                        int _4376 = _1369._m0[_4627] + _16428;
                        do
                        {
                            float3 _4670 = _2832._m1[_1386._m0[_4376]]._m0.xyz - _3437._m0;
                            float _4679 = fast::clamp(1.0 - (length(_4670) / _2832._m1[_1386._m0[_4376]]._m0.w), 0.0, 1.0);
                            if (_4679 <= 0.0)
                            {
                                _17048 = _16443;
                                _17047 = _16440;
                                break;
                            }
                            float3 _4693 = fast::normalize(_332._m2 * float4(_4670, 0.0)).xyz;
                            float _4708 = dot(_4693, _16425);
                            float _16895;
                            if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                            {
                                _16895 = abs(_4708);
                            }
                            else
                            {
                                _16895 = fast::max(0.0, _4708);
                            }
                            if ((_4679 * _16895) <= 0.0)
                            {
                                _17048 = _16443;
                                _17047 = _16440;
                                break;
                            }
                            float3 _4780 = (_2832._m1[_1386._m0[_4376]]._m1.xyz * _2832._m1[_1386._m0[_4376]]._m1.w) * _332._m13;
                            float3 _4793 = powr(fast::max(mix(float3(dot(_4780, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4780, float3(_332._m14)) * _4679, float3(0.0)), float3(2.2000000476837158203125));
                            float _16953;
                            do
                            {
                                if (_2832._m1[_1386._m0[_4376]]._m2.x < 0.0)
                                {
                                    _16953 = 1.0;
                                    break;
                                }
                                float2 _4856 = float2(int2(_2180.get_width(), _2180.get_height()));
                                float2 _4863 = _2832._m1[_1386._m0[_4376]]._m2 / _4856;
                                float3 _4873 = _3437._m0 - _2832._m1[_1386._m0[_4376]]._m0.xyz;
                                float _4885 = ((_2832._m1[_1386._m0[_4376]]._m0.w * 3.0) * (length(_4873) / _2832._m1[_1386._m0[_4376]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4907 = (_3437._m0 + ((_3437._m1 * _4885) * (1.0 - fast::max(dot(_3437._m1, fast::normalize(-_4873)), 0.0)))) - _2832._m1[_1386._m0[_4376]]._m0.xyz;
                                float _4913 = length(_4907) / _2832._m1[_1386._m0[_4376]]._m0.w;
                                float3 _5044 = abs(_4907);
                                float _5046 = _5044.x;
                                float _5048 = _5044.y;
                                bool _5049 = _5046 >= _5048;
                                bool _5057;
                                if (_5049)
                                {
                                    _5057 = _5046 >= _5044.z;
                                }
                                else
                                {
                                    _5057 = _5049;
                                }
                                int _16898;
                                if (_5057)
                                {
                                    _16898 = (_4907.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5083 = _5048 >= _5046;
                                    bool _5091;
                                    if (_5083)
                                    {
                                        _5091 = _5048 >= _5044.z;
                                    }
                                    else
                                    {
                                        _5091 = _5083;
                                    }
                                    int _16900;
                                    if (_5091)
                                    {
                                        _16900 = (_4907.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16900 = (_4907.z > 0.0) ? 4 : 5;
                                    }
                                    _16898 = _16900;
                                }
                                float3 _16903;
                                float3 _16908;
                                if (_16898 == 0)
                                {
                                    _16908 = float3(0.0, -1.0, 0.0);
                                    _16903 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16904;
                                    float3 _16909;
                                    if (_16898 == 1)
                                    {
                                        _16909 = float3(0.0, -1.0, 0.0);
                                        _16904 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16905;
                                        float3 _16910;
                                        if (_16898 == 2)
                                        {
                                            _16910 = float3(0.0, 0.0, 1.0);
                                            _16905 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5155 = _16898 == 3;
                                            float3 _16906;
                                            if (_5155)
                                            {
                                                _16906 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16906 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16898 == 4));
                                            }
                                            _16910 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5155));
                                            _16905 = _16906;
                                        }
                                        _16909 = _16910;
                                        _16904 = _16905;
                                    }
                                    _16908 = _16909;
                                    _16903 = _16904;
                                }
                                float2 _4925 = float2(0.5) / _4856;
                                float2 _4928 = _4863 + _4925;
                                float2 _4934 = (_4863 + float2(0.03125)) - _4925;
                                float _4941 = _4679 * fast::clamp(1.0 - (_3447 * 0.00048828125), 0.0, 1.0);
                                int _16913;
                                if (_4941 > 0.300000011920928955078125)
                                {
                                    _16913 = 1;
                                }
                                else
                                {
                                    _16913 = (_4941 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4954 = max(1, (_332._m18 / _16913));
                                float _16915;
                                _16915 = 0.0;
                                float _5028;
                                for (int _16914 = 0; _16914 < _4954; _16915 = _5028, _16914++)
                                {
                                    float3 _5000 = _4907 + (((_16903 * ((_4043 * _2447[_16914].x) - (_4041 * _2447[_16914].y))) - (_16908 * ((_4041 * _2447[_16914].x) + (_4043 * _2447[_16914].y)))) * _4885);
                                    float3 _5172 = abs(_5000);
                                    float _5174 = _5172.x;
                                    float _5176 = _5172.y;
                                    bool _5177 = _5174 >= _5176;
                                    bool _5185;
                                    if (_5177)
                                    {
                                        _5185 = _5174 >= _5172.z;
                                    }
                                    else
                                    {
                                        _5185 = _5177;
                                    }
                                    float _16916;
                                    float _16921;
                                    float _16926;
                                    int _16931;
                                    if (_5185)
                                    {
                                        bool _5191 = _5000.x > 0.0;
                                        float _16917;
                                        if (_5191)
                                        {
                                            _16917 = -_5000.z;
                                        }
                                        else
                                        {
                                            _16917 = _5000.z;
                                        }
                                        _16931 = _5191 ? 0 : 1;
                                        _16926 = _5174;
                                        _16921 = -_5000.y;
                                        _16916 = _16917;
                                    }
                                    else
                                    {
                                        bool _5211 = _5176 >= _5174;
                                        bool _5219;
                                        if (_5211)
                                        {
                                            _5219 = _5176 >= _5172.z;
                                        }
                                        else
                                        {
                                            _5219 = _5211;
                                        }
                                        float _16918;
                                        float _16923;
                                        float _16928;
                                        int _16933;
                                        if (_5219)
                                        {
                                            bool _5225 = _5000.y > 0.0;
                                            float _16924;
                                            if (_5225)
                                            {
                                                _16924 = _5000.z;
                                            }
                                            else
                                            {
                                                _16924 = -_5000.z;
                                            }
                                            _16933 = _5225 ? 2 : 3;
                                            _16928 = _5176;
                                            _16923 = _16924;
                                            _16918 = _5000.x;
                                        }
                                        else
                                        {
                                            bool _5243 = _5000.z > 0.0;
                                            float _16920;
                                            if (_5243)
                                            {
                                                _16920 = _5000.x;
                                            }
                                            else
                                            {
                                                _16920 = -_5000.x;
                                            }
                                            _16933 = _5243 ? 4 : 5;
                                            _16928 = _5172.z;
                                            _16923 = -_5000.y;
                                            _16918 = _16920;
                                        }
                                        _16931 = _16933;
                                        _16926 = _16928;
                                        _16921 = _16923;
                                        _16916 = _16918;
                                    }
                                    float2 _5268 = (float2(_16916, _16921) / float2(2.0 * _16926)) + float2(0.5);
                                    _5268.y = 1.0 - _5268.y;
                                    float3 _5024 = float3(fast::clamp(_4863 + (_5268 * float2(0.03125)), _4928, _4934), _4913);
                                    float _16936;
                                    do
                                    {
                                        if (_16931 == 0)
                                        {
                                            _16936 = _2180.sample_compare(_2180Smplr, _5024.xy, _4913);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16931 == 1)
                                            {
                                                _16936 = _2191.sample_compare(_2191Smplr, _5024.xy, _4913);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16931 == 2)
                                                {
                                                    _16936 = _2202.sample_compare(_2202Smplr, _5024.xy, _4913);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16931 == 3)
                                                    {
                                                        _16936 = _2213.sample_compare(_2213Smplr, _5024.xy, _4913);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16931 == 4)
                                                        {
                                                            _16936 = _2224.sample_compare(_2224Smplr, _5024.xy, _4913);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16936 = _2231.sample_compare(_2231Smplr, _5024.xy, _4913);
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
                                    _5028 = _16915 + _16936;
                                }
                                _16953 = _16915 / float(_4954);
                                break;
                            } while(false);
                            if (_16953 <= 0.0)
                            {
                                _17048 = _16443;
                                _17047 = _16440;
                                break;
                            }
                            _17048 = _16443 + ((_4793 * _16895) * _16953);
                            _17047 = _16440 + (((_4793 * _16953) * _15037.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4693 + _3442), _16425)), _16424.w));
                            break;
                        } while(false);
                    }
                    _16442 = _16443;
                    _16439 = _16440;
                }
                else
                {
                    _16442 = float3(0.0);
                    _16439 = float3(0.0);
                }
                float3 _16438;
                float3 _16441;
                _16441 = _16442;
                _16438 = _16439;
                spvUnsafeArray<uint4, 4> _4344;
                float3 _17240;
                float3 _17241;
                for (int _16429 = 0; _16429 < _2862._m0; _16441 = _17241, _16438 = _17240, _16429++)
                {
                    _4344[0] = _2869._m0[0u];
                    _4344[1] = _2869._m0[1u];
                    _4344[2] = _2869._m0[2u];
                    _4344[3] = _2869._m0[3u];
                    if ((_4344[_16429 >> 7][(_16429 >> 5) & 3] & (1u << uint(_16429 & 31))) != 0u)
                    {
                        float3 _16867;
                        float3 _16868;
                        do
                        {
                            float3 _5394 = _2862._m1[_16429]._m0.xyz - _3437._m0;
                            float _5403 = fast::clamp(1.0 - (length(_5394) / _2862._m1[_16429]._m0.w), 0.0, 1.0);
                            if (_5403 <= 0.0)
                            {
                                _16868 = _16441;
                                _16867 = _16438;
                                break;
                            }
                            float3 _5417 = fast::normalize(_332._m2 * float4(_5394, 0.0)).xyz;
                            float _5432 = dot(_5417, _16425);
                            float _16715;
                            if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                            {
                                _16715 = abs(_5432);
                            }
                            else
                            {
                                _16715 = fast::max(0.0, _5432);
                            }
                            if ((_5403 * _16715) <= 0.0)
                            {
                                _16868 = _16441;
                                _16867 = _16438;
                                break;
                            }
                            float3 _5504 = (_2862._m1[_16429]._m1.xyz * _2862._m1[_16429]._m1.w) * _332._m13;
                            float3 _5517 = powr(fast::max(mix(float3(dot(_5504, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5504, float3(_332._m14)) * _5403, float3(0.0)), float3(2.2000000476837158203125));
                            float _16773;
                            do
                            {
                                if (_2862._m1[_16429]._m2.x < 0.0)
                                {
                                    _16773 = 1.0;
                                    break;
                                }
                                float2 _5580 = float2(int2(_2180.get_width(), _2180.get_height()));
                                float2 _5587 = _2862._m1[_16429]._m2 / _5580;
                                float3 _5597 = _3437._m0 - _2862._m1[_16429]._m0.xyz;
                                float _5609 = ((_2862._m1[_16429]._m0.w * 3.0) * (length(_5597) / _2862._m1[_16429]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5631 = (_3437._m0 + ((_3437._m1 * _5609) * (1.0 - fast::max(dot(_3437._m1, fast::normalize(-_5597)), 0.0)))) - _2862._m1[_16429]._m0.xyz;
                                float _5637 = length(_5631) / _2862._m1[_16429]._m0.w;
                                float3 _5768 = abs(_5631);
                                float _5770 = _5768.x;
                                float _5772 = _5768.y;
                                bool _5773 = _5770 >= _5772;
                                bool _5781;
                                if (_5773)
                                {
                                    _5781 = _5770 >= _5768.z;
                                }
                                else
                                {
                                    _5781 = _5773;
                                }
                                int _16718;
                                if (_5781)
                                {
                                    _16718 = (_5631.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5807 = _5772 >= _5770;
                                    bool _5815;
                                    if (_5807)
                                    {
                                        _5815 = _5772 >= _5768.z;
                                    }
                                    else
                                    {
                                        _5815 = _5807;
                                    }
                                    int _16720;
                                    if (_5815)
                                    {
                                        _16720 = (_5631.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16720 = (_5631.z > 0.0) ? 4 : 5;
                                    }
                                    _16718 = _16720;
                                }
                                float3 _16723;
                                float3 _16728;
                                if (_16718 == 0)
                                {
                                    _16728 = float3(0.0, -1.0, 0.0);
                                    _16723 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16724;
                                    float3 _16729;
                                    if (_16718 == 1)
                                    {
                                        _16729 = float3(0.0, -1.0, 0.0);
                                        _16724 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16725;
                                        float3 _16730;
                                        if (_16718 == 2)
                                        {
                                            _16730 = float3(0.0, 0.0, 1.0);
                                            _16725 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5879 = _16718 == 3;
                                            float3 _16726;
                                            if (_5879)
                                            {
                                                _16726 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16726 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16718 == 4));
                                            }
                                            _16730 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5879));
                                            _16725 = _16726;
                                        }
                                        _16729 = _16730;
                                        _16724 = _16725;
                                    }
                                    _16728 = _16729;
                                    _16723 = _16724;
                                }
                                float2 _5649 = float2(0.5) / _5580;
                                float2 _5652 = _5587 + _5649;
                                float2 _5658 = (_5587 + float2(0.03125)) - _5649;
                                float _5665 = _5403 * fast::clamp(1.0 - (_3447 * 0.00048828125), 0.0, 1.0);
                                int _16733;
                                if (_5665 > 0.300000011920928955078125)
                                {
                                    _16733 = 1;
                                }
                                else
                                {
                                    _16733 = (_5665 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5678 = max(1, (_332._m18 / _16733));
                                float _16735;
                                _16735 = 0.0;
                                float _5752;
                                for (int _16734 = 0; _16734 < _5678; _16735 = _5752, _16734++)
                                {
                                    float3 _5724 = _5631 + (((_16723 * ((_4043 * _2447[_16734].x) - (_4041 * _2447[_16734].y))) - (_16728 * ((_4041 * _2447[_16734].x) + (_4043 * _2447[_16734].y)))) * _5609);
                                    float3 _5896 = abs(_5724);
                                    float _5898 = _5896.x;
                                    float _5900 = _5896.y;
                                    bool _5901 = _5898 >= _5900;
                                    bool _5909;
                                    if (_5901)
                                    {
                                        _5909 = _5898 >= _5896.z;
                                    }
                                    else
                                    {
                                        _5909 = _5901;
                                    }
                                    float _16736;
                                    float _16741;
                                    float _16746;
                                    int _16751;
                                    if (_5909)
                                    {
                                        bool _5915 = _5724.x > 0.0;
                                        float _16737;
                                        if (_5915)
                                        {
                                            _16737 = -_5724.z;
                                        }
                                        else
                                        {
                                            _16737 = _5724.z;
                                        }
                                        _16751 = _5915 ? 0 : 1;
                                        _16746 = _5898;
                                        _16741 = -_5724.y;
                                        _16736 = _16737;
                                    }
                                    else
                                    {
                                        bool _5935 = _5900 >= _5898;
                                        bool _5943;
                                        if (_5935)
                                        {
                                            _5943 = _5900 >= _5896.z;
                                        }
                                        else
                                        {
                                            _5943 = _5935;
                                        }
                                        float _16738;
                                        float _16743;
                                        float _16748;
                                        int _16753;
                                        if (_5943)
                                        {
                                            bool _5949 = _5724.y > 0.0;
                                            float _16744;
                                            if (_5949)
                                            {
                                                _16744 = _5724.z;
                                            }
                                            else
                                            {
                                                _16744 = -_5724.z;
                                            }
                                            _16753 = _5949 ? 2 : 3;
                                            _16748 = _5900;
                                            _16743 = _16744;
                                            _16738 = _5724.x;
                                        }
                                        else
                                        {
                                            bool _5967 = _5724.z > 0.0;
                                            float _16740;
                                            if (_5967)
                                            {
                                                _16740 = _5724.x;
                                            }
                                            else
                                            {
                                                _16740 = -_5724.x;
                                            }
                                            _16753 = _5967 ? 4 : 5;
                                            _16748 = _5896.z;
                                            _16743 = -_5724.y;
                                            _16738 = _16740;
                                        }
                                        _16751 = _16753;
                                        _16746 = _16748;
                                        _16741 = _16743;
                                        _16736 = _16738;
                                    }
                                    float2 _5992 = (float2(_16736, _16741) / float2(2.0 * _16746)) + float2(0.5);
                                    _5992.y = 1.0 - _5992.y;
                                    float3 _5748 = float3(fast::clamp(_5587 + (_5992 * float2(0.03125)), _5652, _5658), _5637);
                                    float _16756;
                                    do
                                    {
                                        if (_16751 == 0)
                                        {
                                            _16756 = _2180.sample_compare(_2180Smplr, _5748.xy, _5637);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16751 == 1)
                                            {
                                                _16756 = _2191.sample_compare(_2191Smplr, _5748.xy, _5637);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16751 == 2)
                                                {
                                                    _16756 = _2202.sample_compare(_2202Smplr, _5748.xy, _5637);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16751 == 3)
                                                    {
                                                        _16756 = _2213.sample_compare(_2213Smplr, _5748.xy, _5637);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16751 == 4)
                                                        {
                                                            _16756 = _2224.sample_compare(_2224Smplr, _5748.xy, _5637);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16756 = _2231.sample_compare(_2231Smplr, _5748.xy, _5637);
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
                                    _5752 = _16735 + _16756;
                                }
                                _16773 = _16735 / float(_5678);
                                break;
                            } while(false);
                            if (_16773 <= 0.0)
                            {
                                _16868 = _16441;
                                _16867 = _16438;
                                break;
                            }
                            _16868 = _16441 + ((_5517 * _16715) * _16773);
                            _16867 = _16438 + (((_5517 * _16773) * _15037.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5417 + _3442), _16425)), _16424.w));
                            break;
                        } while(false);
                        _17241 = _16868;
                        _17240 = _16867;
                    }
                    else
                    {
                        _17241 = _16441;
                        _17240 = _16438;
                    }
                }
                float3 _16492;
                do
                {
                    float4 _6168 = _1443.sample(_1443Smplr, _3437._m7);
                    float3 _6176 = ((_6168.xyz * 2.0) - float3(1.0)) * _332._m15;
                    float _6094 = length(_6176);
                    if (_6094 == 0.0)
                    {
                        _16492 = _16441;
                        break;
                    }
                    float _6120 = _6094 * ((dot(_3437._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _6176)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6120 == 0.0)
                    {
                        _16492 = _16441;
                        break;
                    }
                    float3 _6136 = (_3437._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                    float3 _6191 = floor(_6136);
                    float3 _6194 = _6136 - _6191;
                    float3 _6202 = (_6194 * _6194) * (float3(3.0) - (_6194 * 2.0));
                    float3 _6276 = fract(_6191 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6285 = _6276 + float3(dot(_6276, _6276.yxz + float3(19.1900005340576171875)));
                    float _6287 = _6285.x;
                    float _6289 = _6285.y;
                    float _6292 = _6285.z;
                    float3 _6319 = fract((_6191 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6328 = _6319 + float3(dot(_6319, _6319.yxz + float3(19.1900005340576171875)));
                    float _6330 = _6328.x;
                    float _6332 = _6328.y;
                    float _6335 = _6328.z;
                    float _6216 = _6202.x;
                    float3 _6362 = fract((_6191 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6371 = _6362 + float3(dot(_6362, _6362.yxz + float3(19.1900005340576171875)));
                    float _6373 = _6371.x;
                    float _6375 = _6371.y;
                    float _6378 = _6371.z;
                    float3 _6405 = fract((_6191 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6414 = _6405 + float3(dot(_6405, _6405.yxz + float3(19.1900005340576171875)));
                    float _6416 = _6414.x;
                    float _6418 = _6414.y;
                    float _6421 = _6414.z;
                    float _6234 = _6202.z;
                    float3 _6448 = fract((_6191 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6457 = _6448 + float3(dot(_6448, _6448.yxz + float3(19.1900005340576171875)));
                    float _6459 = _6457.x;
                    float _6461 = _6457.y;
                    float _6464 = _6457.z;
                    float3 _6491 = fract((_6191 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6500 = _6491 + float3(dot(_6491, _6491.yxz + float3(19.1900005340576171875)));
                    float _6502 = _6500.x;
                    float _6504 = _6500.y;
                    float _6507 = _6500.z;
                    float3 _6534 = fract((_6191 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6543 = _6534 + float3(dot(_6534, _6534.yxz + float3(19.1900005340576171875)));
                    float _6545 = _6543.x;
                    float _6547 = _6543.y;
                    float _6550 = _6543.z;
                    float3 _6577 = fract((_6191 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6586 = _6577 + float3(dot(_6577, _6577.yxz + float3(19.1900005340576171875)));
                    float _6588 = _6586.x;
                    float _6590 = _6586.y;
                    float _6593 = _6586.z;
                    float _6271 = mix(mix(mix(dot(_6194, float3(-1.0) + (fract(float3((_6287 + _6289) * _6292, (_6287 + _6292) * _6289, (_6289 + _6292) * _6287)) * 2.0)), dot(_6194 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6330 + _6332) * _6335, (_6330 + _6335) * _6332, (_6332 + _6335) * _6330)) * 2.0)), _6216), mix(dot(_6194 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6373 + _6375) * _6378, (_6373 + _6378) * _6375, (_6375 + _6378) * _6373)) * 2.0)), dot(_6194 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6416 + _6418) * _6421, (_6416 + _6421) * _6418, (_6418 + _6421) * _6416)) * 2.0)), _6216), _6234), mix(mix(dot(_6194 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6459 + _6461) * _6464, (_6459 + _6464) * _6461, (_6461 + _6464) * _6459)) * 2.0)), dot(_6194 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6502 + _6504) * _6507, (_6502 + _6507) * _6504, (_6504 + _6507) * _6502)) * 2.0)), _6216), mix(dot(_6194 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6545 + _6547) * _6550, (_6545 + _6550) * _6547, (_6547 + _6550) * _6545)) * 2.0)), dot(_6194 - float3(1.0), float3(-1.0) + (fract(float3((_6588 + _6590) * _6593, (_6588 + _6593) * _6590, (_6590 + _6593) * _6588)) * 2.0)), _6216), _6234), _6202.y);
                    _16492 = _16441 + fast::max(float3(0.0), ((_4500 + _16441) * _6120) * fast::clamp(powr(1.019999980926513671875 - abs(_6271), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6638 = (_1024._m7 & 112) != int(0u);
                bool _6642 = (_1024._m7 & 8) != int(0u);
                bool _6645 = _1024._m14 != 0;
                float3 _16494;
                float3 _16495;
                _16495 = _16492;
                _16494 = _16438;
                float3 _17254;
                float3 _17255;
                float _17400;
                float _16633;
                for (int _16493 = 0; _16493 < _332._m27; _16633 = _17400, _16495 = _17255, _16494 = _17254, _16493++)
                {
                    float3 _6665 = fast::normalize(_332._m2 * float4(_332._m29[_16493]._m0.xyz, 0.0)).xyz;
                    float _6669 = dot(_6665, _16425);
                    float _16601;
                    if ((_6638 || _6642) || _6645)
                    {
                        _16601 = abs(_6669);
                    }
                    else
                    {
                        _16601 = fast::max(0.0, _6669);
                    }
                    if (_16601 <= 0.0)
                    {
                        _17400 = _16633;
                        _17255 = _16495;
                        _17254 = _16494;
                        continue;
                    }
                    float _16644;
                    if (_332._m29[_16493]._m5 > 0.0)
                    {
                        float _6784 = mix(1.0, _1635.sample(_1635Smplr, (((_3437._m0.xy + (_332._m41.xy * (_332._m41.z - _3437._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16493]._m5 * fast::clamp(1.0 - ((_3437._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        if (_6784 <= 0.0)
                        {
                            _17400 = _16633;
                            _17255 = _16495;
                            _17254 = _16494;
                            continue;
                        }
                        _16644 = _6784;
                    }
                    else
                    {
                        _16644 = 1.0;
                    }
                    float _16628;
                    do
                    {
                        if (_332._m29[_16493]._m3 == 0)
                        {
                            _16628 = 1.0;
                            break;
                        }
                        float2 _6836 = float2(1.0) / float2(int3(_1750.get_width(), _1750.get_height(), _1750.get_array_size()).xy);
                        bool _16620;
                        float _16629;
                        int _16604 = 0;
                        for (;;)
                        {
                            if (_16604 < _332._m29[_16493]._m3)
                            {
                                int _6919 = _16604 / 4;
                                int _6921 = spvSMod(_16604, 4);
                                float4 _6937 = _332._m29[_16493]._m7[_16604] * float4(_3437._m0 + (_4446 * _332._m29[_16493]._m2[_6919][_6921]), 1.0);
                                float _6940 = _6937.x * 0.5;
                                float _6941 = _6940 + 0.5;
                                float _6944 = _6937.y * 0.5;
                                float _6945 = 0.5 - _6944;
                                float _6947 = _6937.z;
                                float3 _6948 = float3(_6941, _6945, _6947);
                                float _6964 = _6836.x * 2.0;
                                float _6965 = fast::min(fast::min(_6941, _6945), fast::min(0.5 - _6940, _6944 + 0.5)) - _6964;
                                if ((isunordered(_6965, 0.0) || _6965 < 0.0))
                                {
                                    _16604++;
                                    continue;
                                }
                                float _7013 = float(_332._m29[_16493]._m4 + _16604);
                                int _16605;
                                float _16606;
                                _16606 = 0.0;
                                _16605 = -1;
                                float _16627;
                                for (; _16605 <= 1; _16606 = _16627, _16605++)
                                {
                                    _16627 = _16606;
                                    for (int _16625 = -1; _16625 <= 1; )
                                    {
                                        float4 _7040 = float4(_6948.xy + (float2(float(_16605), float(_16625)) * _6836), _7013, _6947);
                                        _16627 += _1750.sample_compare(_1750Smplr, _7040.xy, uint(rint(_7040.z)), _6947);
                                        _16625++;
                                        continue;
                                    }
                                }
                                float _7054 = _16606 * 0.111111111938953399658203125;
                                int _6985 = _16604 + 1;
                                bool _6991 = _332._m29[_16493]._m6 > 0.0;
                                float _16607;
                                if ((_6985 == _332._m29[_16493]._m3) && _6991)
                                {
                                    _16607 = mix(1.0, _7054, fast::clamp(_6965 / _332._m29[_16493]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16607 = _7054;
                                }
                                float _6861 = _6965 * 10.0;
                                bool _6863 = _6861 < 1.0;
                                bool _6870;
                                if (_6863)
                                {
                                    _6870 = _6985 < _332._m29[_16493]._m3;
                                }
                                else
                                {
                                    _6870 = _6863;
                                }
                                float _16617;
                                if (_6870)
                                {
                                    float4 _7079 = _332._m29[_16493]._m7[_6985] * float4(_3437._m0 + (_4446 * _332._m29[_16493]._m2[_6985 / 4][spvSMod(_6985, 4)]), 1.0);
                                    float _7082 = _7079.x * 0.5;
                                    float _7083 = _7082 + 0.5;
                                    float _7086 = _7079.y * 0.5;
                                    float _7087 = 0.5 - _7086;
                                    float _7089 = _7079.z;
                                    float3 _7090 = float3(_7083, _7087, _7089);
                                    float _7107 = fast::min(fast::min(_7083, _7087), fast::min(0.5 - _7082, _7086 + 0.5)) - _6964;
                                    float _16618;
                                    if (_7107 >= 0.0)
                                    {
                                        float _7155 = float(_332._m29[_16493]._m4 + _6985);
                                        int _16612;
                                        float _16613;
                                        _16613 = 0.0;
                                        _16612 = -1;
                                        float _16624;
                                        for (; _16612 <= 1; _16613 = _16624, _16612++)
                                        {
                                            _16624 = _16613;
                                            for (int _16622 = -1; _16622 <= 1; )
                                            {
                                                float4 _7182 = float4(_7090.xy + (float2(float(_16612), float(_16622)) * _6836), _7155, _7089);
                                                _16624 += _1750.sample_compare(_1750Smplr, _7182.xy, uint(rint(_7182.z)), _7089);
                                                _16622++;
                                                continue;
                                            }
                                        }
                                        float _7196 = _16613 * 0.111111111938953399658203125;
                                        float _16614;
                                        if (((_16604 + 2) == _332._m29[_16493]._m3) && _6991)
                                        {
                                            _16614 = mix(1.0, _7196, fast::clamp(_7107 / _332._m29[_16493]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16614 = _7196;
                                        }
                                        _16618 = mix(_16614, _16607, _6861);
                                    }
                                    else
                                    {
                                        float _16619;
                                        if (_6991)
                                        {
                                            _16619 = mix(1.0, _16607, _6861);
                                        }
                                        else
                                        {
                                            _16619 = _16607;
                                        }
                                        _16618 = _16619;
                                    }
                                    _16617 = _16618;
                                }
                                else
                                {
                                    _16617 = _16607;
                                }
                                _16629 = _16617;
                                _16620 = true;
                                break;
                            }
                            else
                            {
                                _16629 = _16633;
                                _16620 = false;
                                break;
                            }
                        }
                        if (_16620)
                        {
                            _16628 = _16629;
                            break;
                        }
                        _16628 = 1.0;
                        break;
                    } while(false);
                    float _6711 = _16644 * _16628;
                    if (_6711 <= 0.0)
                    {
                        _17400 = _16628;
                        _17255 = _16495;
                        _17254 = _16494;
                        continue;
                    }
                    float3 _7216 = (_332._m29[_16493]._m1.xyz * _332._m29[_16493]._m1.w) * _332._m13;
                    float3 _7229 = powr(fast::max(mix(float3(dot(_7216, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7216, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17400 = _16628;
                    _17255 = _16495 + ((_7229 * _16601) * _6711);
                    _17254 = _16494 + (((_7229 * _6711) * _15037.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6665 + _3442), _16425)), _16424.w));
                }
                _16521 = _16425;
                _16517 = _15037;
                _16502 = _16494;
                _16497 = _16495;
                _16496 = _4500;
            }
            else
            {
                _16521 = _15625;
                _16517 = _15644;
                _16502 = float3(0.0);
                _16497 = float3(0.0);
                _16496 = float3(0.0);
            }
            float3 _16511;
            float3 _16512;
            float3 _16513;
            if (_4029 > 0.0)
            {
                float3 _4067 = float3(_4029);
                bool _7281;
                if (_3457)
                {
                    _7281 = (_1024._m7 & 120) == 0;
                }
                else
                {
                    _7281 = _3457;
                }
                float3 _7284 = fast::normalize(_3437._m1);
                float3 _16499;
                _16499 = float3(0.0);
                float3 _17256;
                for (int _16498 = 0; _16498 < _332._m27; _16499 = _17256, _16498++)
                {
                    float _7297 = dot(_332._m29[_16498]._m0.xyz, _7284);
                    float _16579;
                    if (_7281)
                    {
                        _16579 = fast::max(0.0, _7297);
                    }
                    else
                    {
                        _16579 = abs(_7297);
                    }
                    if (_16579 <= 0.0)
                    {
                        _17256 = _16499;
                        continue;
                    }
                    float _16581;
                    if (_332._m29[_16498]._m5 > 0.0)
                    {
                        _16581 = mix(1.0, _1635.sample(_1635Smplr, (((_3437._m0.xy + (_332._m41.xy * (_332._m41.z - _3437._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16498]._m5 * fast::clamp(1.0 - ((_3437._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16581 = 1.0;
                    }
                    float _16594;
                    if (_16581 > 0.0)
                    {
                        float _16584;
                        do
                        {
                            int _7413 = _332._m29[_16498]._m3 - 1;
                            if (_7413 < 0)
                            {
                                _16584 = 1.0;
                                break;
                            }
                            float4 _7494 = _332._m29[_16498]._m7[_7413] * float4(_3437._m0 + (_7284 * _332._m29[_16498]._m2[_7413 / 4][spvSMod(_7413, 4)]), 1.0);
                            float _7497 = _7494.x * 0.5;
                            float _7498 = _7497 + 0.5;
                            float _7501 = _7494.y * 0.5;
                            float _7502 = 0.5 - _7501;
                            float _7504 = _7494.z;
                            float _7522 = fast::min(fast::min(_7498, _7502), fast::min(0.5 - _7497, _7501 + 0.5)) - ((float2(1.0) / float2(int3(_1750.get_width(), _1750.get_height(), _1750.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7522, 0.0) || _7522 < 0.0))
                            {
                                _16584 = 1.0;
                                break;
                            }
                            float4 _7449 = float4(_7498, _7502, float(_332._m29[_16498]._m4 + _7413), _7504);
                            float _7451 = _1750.sample_compare(_1750Smplr, _7449.xy, uint(rint(_7449.z)), _7504);
                            float _16583;
                            if (_332._m29[_16498]._m6 > 0.0)
                            {
                                _16583 = mix(1.0, _7451, fast::clamp(_7522 / _332._m29[_16498]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16583 = _7451;
                            }
                            _16584 = _16583;
                            break;
                        } while(false);
                        _16594 = _16581 * _16584;
                    }
                    else
                    {
                        _16594 = _16581;
                    }
                    float3 _7544 = (_332._m29[_16498]._m1.xyz * _332._m29[_16498]._m1.w) * _332._m13;
                    _17256 = _16499 + ((powr(fast::max(mix(float3(dot(_7544, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7544, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16579) * _16594);
                }
                _16513 = mix(_16496, _3437._m9, _4067);
                _16512 = mix(_16497, _3437._m10 + _16499, _4067);
                _16511 = _16502 * (1.0 - _4029);
            }
            else
            {
                _16513 = _16496;
                _16512 = _16497;
                _16511 = _16502;
            }
            float _4007 = 1.0 - (in.m_3409 * _332._m16);
            float4 _3577 = out.m_3431;
            float3 _7578 = powr(fast::max((powr(fast::max(_3577.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16513 * _4007) + _16512)) + _16511, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3431.x = _7578.x;
            out.m_3431.y = _7578.y;
            out.m_3431.z = _7578.z;
            if ((_1024._m7 & 65536) != int(0u))
            {
                float3 _16564;
                do
                {
                    float _7609 = 1.0 - _4029;
                    if (_7609 <= 0.0)
                    {
                        _16564 = out.m_3431.xyz;
                        break;
                    }
                    float3 _7620 = float3(_3437._m6, 2.0);
                    float4 _7621 = _999.sample(_999Smplr, _7620.xy, uint(rint(_7620.z)));
                    float3x3 _7634 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz));
                    float3 _7641 = _7634 * reflect(-_3442, _16521);
                    float _7723 = _7641.z;
                    float _7749 = fast::max(dot(_7641, _332._m31.xyz), 0.0);
                    float _7753 = 1.0 - abs(_7723);
                    float _16561;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16561 = 0.0;
                            break;
                        }
                        float3 _7808 = fast::normalize(_7641);
                        float _7810 = _7808.z;
                        float _16560;
                        if (_7810 > 0.0)
                        {
                            float3 _7874 = -(_7634 * _332._m2[3].xyz);
                            float _7814 = _7874.z;
                            _16560 = fast::clamp((fast::max(_332._m35 - _7814, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_7814, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_7810 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16560 = 1.0;
                        }
                        _16561 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _7810))) * mix(_16560, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _16563;
                    _16563 = float3(0.0);
                    for (int _16562 = 0; _16562 < _332._m27; )
                    {
                        float3 _7938 = (_332._m29[_16562]._m1.xyz * _332._m29[_16562]._m1.w) * _332._m13;
                        _16563 += (powr(fast::max(mix(float3(dot(_7938, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7938, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16562]._m0.z, 0.0));
                        _16562++;
                        continue;
                    }
                    float3 _7658 = mix(_16563 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_894.sample(_894Smplr, float3(-_7641.x, _7641.y, _7723), level(fast::clamp(7.0 - log2(_16517.w + 1.0), 0.0, 6.0))).xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_7749 * _7749) * _7749) * _7749) * _7753) * _7753) + (0.5 * powr(_7749, 64.0)))), _332._m6.xyz, float3(fast::max(_16561, _332._m6.w * _332._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7723)));
                    float _7671 = 1.0 - fast::clamp(dot(_16521, _3442), 0.0, 1.0);
                    float _7674 = _7671 * _7671;
                    float3 _7679 = fast::clamp(powr(fast::max(_7621.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _16564 = powr(fast::max(powr(fast::max(out.m_3431.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7679 + ((float3(1.0) - _7679) * ((_7674 * _7674) * _7671))) * mix(float3(dot(_7658, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7658, float3(0.1500000059604644775390625))) * powr(_7621.w, 4.0)) * _4007) * _7609), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3431.x = _16564.x;
                out.m_3431.y = _16564.y;
                out.m_3431.z = _16564.z;
            }
            float4 _3611 = out.m_3431;
            float _7974 = _332._m6.w * _332._m34;
            float3 _8048 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
            float3 _8049 = -_8048;
            float _8001 = _8049.z;
            float _8005 = fast::min(_8001, _3437._m0.z);
            float _8009 = fast::max(_8001, _3437._m0.z);
            float _8012 = _8009 - _8005;
            float _16570;
            if (_8012 > 1.0)
            {
                _16570 = ((fast::min(_8009, _332._m35) - fast::min(_8005, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_8005, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_8009, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _8012;
            }
            else
            {
                _16570 = exp((-fast::max((0.5 * (_8005 + _8009)) - _332._m35, 0.0)) / _332._m37);
            }
            float3 _3624 = mix(_3611.xyz, _332._m6.xyz, float3(_7974 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3447 * mix(_16570, 1.0, _332._m36))));
            out.m_3431.x = _3624.x;
            out.m_3431.y = _3624.y;
            out.m_3431.z = _3624.z;
            float _16575;
            do
            {
                if (_332._m6.w <= 0.0)
                {
                    _16575 = 0.0;
                    break;
                }
                float _16571;
                do
                {
                    if (_332._m28.y <= 0.0)
                    {
                        _16571 = 0.0;
                        break;
                    }
                    _16571 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_8049, _3437._m0));
                    break;
                } while(false);
                float _16574;
                do
                {
                    if (_332._m7.w <= 0.0)
                    {
                        _16574 = 0.0;
                        break;
                    }
                    float _16573;
                    _16573 = 0.0;
                    for (int _16572 = 0; _16572 < 16; )
                    {
                        float2 _8216 = mix(_8049.xy, _3437._m0.xy, float2((float(_16572) + 0.5) * 0.0625));
                        float2 _8227 = fast::min(_8216 - _332._m8.xy, _332._m8.zw - _8216);
                        _16573 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_8227.x, _8227.y)));
                        _16572++;
                        continue;
                    }
                    _16574 = 1.0 - exp(-(((_16573 * 0.375) * distance(_8049.xy, _3437._m0.xy)) / _332._m7.w));
                    break;
                } while(false);
                _16575 = _332._m6.w * fast::max(_16571, _16574);
                break;
            } while(false);
            if (_16575 > 0.0)
            {
                float4 _3640 = out.m_3431;
                float3 _8267 = fast::normalize(_3437._m0 + _8048);
                float4 _8301 = _894.sample(_894Smplr, float3(-_8267.x, _8267.yz));
                float _8324 = fast::max(dot(_8267, _332._m31.xyz), 0.0);
                float _8328 = 1.0 - abs(_8267.z);
                float _16577;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _16577 = 0.0;
                        break;
                    }
                    float3 _8383 = fast::normalize(_8267);
                    float _8385 = _8383.z;
                    float _16576;
                    if (_8385 > 0.0)
                    {
                        _16576 = fast::clamp((fast::max(_332._m35 - _8001, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8001, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8385 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16576 = 1.0;
                    }
                    _16577 = (_7974 * (1.0 - smoothstep(0.0, _332._m7.z, _8385))) * mix(_16576, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _3648 = mix(_3640.xyz, mix((_8301.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8324 * _8324) * _8324) * _8324) * _8328) * _8328) + (0.5 * powr(_8324, 64.0)))), _332._m6.xyz, float3(fast::max(_16577, _332._m6.w * _332._m30.w))), float3(_16575));
                out.m_3431.x = _3648.x;
                out.m_3431.y = _3648.y;
                out.m_3431.z = _3648.z;
            }
        }
        else
        {
            float4 _15604;
            if ((_1024._m14 & 33554432) == 33554432)
            {
                float3 _8515 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _8516 = -_8515;
                float3 _8471 = fast::normalize(_3437._m0 + _8515);
                float3 _8476 = faceforward(fast::normalize(_3437._m1), _8471, _3437._m1);
                float _8481 = fast::clamp(1.0 + dot(_8476, _8471), 0.0, 1.0);
                float3 _8484 = reflect(_8471, _8476);
                float4 _8532 = _894.sample(_894Smplr, float3(-_8484.x, _8484.yz));
                float _8555 = fast::max(dot(_8484, _332._m31.xyz), 0.0);
                float _8559 = 1.0 - abs(_8484.z);
                float _15603;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _15603 = 0.0;
                        break;
                    }
                    float3 _8614 = fast::normalize(_8484);
                    float _8616 = _8614.z;
                    float _15602;
                    if (_8616 > 0.0)
                    {
                        float _8620 = _8516.z;
                        _15602 = fast::clamp((fast::max(_332._m35 - _8620, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8620, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8616 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15602 = 1.0;
                    }
                    _15603 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _8616))) * mix(_15602, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _8543 = mix((_8532.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8555 * _8555) * _8555) * _8555) * _8559) * _8559) + (0.5 * powr(_8555, 64.0)))), _332._m6.xyz, float3(fast::max(_15603, _332._m6.w * _332._m30.w)));
                _15604 = float4(_8543, mix(0.07999999821186065673828125, 1.0, (((_8481 * _8481) * _8481) * _8481) * _8481)) * _3437._m8;
            }
            else
            {
                float4 _15601;
                do
                {
                    if ((_1024._m14 & 2048) == 2048)
                    {
                        _15601 = mix(_1161.sample(_1161Smplr, _3437._m6), _1165.sample(_1165Smplr, _3437._m6), float4(_1024._m21));
                        break;
                    }
                    _15601 = _1161.sample(_1161Smplr, _3437._m6);
                    break;
                } while(false);
                _15604 = _15601 * _3437._m8;
            }
            float4 _15607;
            if (_332._m26 == 2)
            {
                float3 _15605;
                do
                {
                    int3 _8778 = clamp(int3(floor(((_3437._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _8805 = (((((_8778.z * int(_332._m5._m3.y)) + _8778.y) * int(_332._m5._m3.x)) + _8778.x) * 2) + 1;
                    if (_1369._m0[_8805] < 3)
                    {
                        _15605 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1369._m0[_8805] < 6)
                        {
                            _15605 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1369._m0[_8805] < 9)
                            {
                                _15605 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15605 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8727 = _15605 * (0.5 + dot(_15604.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15301 = _15604;
                _15301.x = _8727.x;
                _15301.y = _8727.y;
                _15301.z = _8727.z;
                _15607 = _15301;
            }
            else
            {
                _15607 = _15604;
            }
            out.m_3431 = _15607;
            if ((_1024._m14 & 65536) == 65536)
            {
                float _8842 = fast::clamp((_3447 - _332._m17) * 0.0078125, 0.0, 1.0);
                float3 _15781;
                float3 _15782;
                float3 _15787;
                if (_8842 < 1.0)
                {
                    float4 _15709;
                    float3 _15710;
                    if ((_1024._m14 & 131072) == 131072)
                    {
                        _15710 = fast::normalize(_3437._m3);
                        _15709 = float4(_15607.xyz, powr(1.0 + _1024._m11, 4.0));
                    }
                    else
                    {
                        float3 _8974 = float3(_3437._m6, 1.0);
                        float3 _8985 = float3(_1024._m9, _1024._m9, 1.0);
                        float3 _9010 = float3(_3437._m6, 2.0);
                        float4 _9011 = _999.sample(_999Smplr, _9010.xy, uint(rint(_9010.z)));
                        float3 _9016 = _9011.xyz * _1024._m10;
                        float4 _15307;
                        _15307.x = _9016.x;
                        _15307.y = _9016.y;
                        _15307.z = _9016.z;
                        float2 _9043;
                        _9043.x = _999.calculate_clamped_lod(_999Smplr, _3437._m6);
                        _9043.y = _999.calculate_unclamped_lod(_999Smplr, _3437._m6);
                        float _9065 = powr(1.0 + (_1024._m11 * _9011.w), 4.0);
                        _15710 = fast::normalize(float3x3(_3437._m4, _3437._m5, _3437._m3) * (((_999.sample(_999Smplr, _8974.xy, uint(rint(_8974.z))).xyz * 2.0) - float3(1.0)) * _8985));
                        _15709 = float4(_15307.xyz * powr((_9065 + 8.0) / (powr(1.0 + _1024._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9065 * fast::min(1.0 / (1.0 + (_9065 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _8974.xy, uint(rint(_8974.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8985), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9065 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _8974.xy, uint(rint(_8974.z)), level(fast::max(1.0, _9043.x))).xyz * 2.0) - float3(1.0)) * _8985), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9136 = powr(fast::max(_15709.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15322;
                    _15322.x = _9136.x;
                    _15322.y = _9136.y;
                    _15322.z = _9136.z;
                    float _9144 = fract(sin(dot(_3437._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8854 = sin(_9144);
                    float _8856 = cos(_9144);
                    float3 _9259 = fast::normalize(_3437._m1);
                    float _9280 = 0.5 * _9259.z;
                    float4 _9318 = _1458.sample(_1458Smplr, _3437._m7);
                    float4 _9325 = _1458.sample(_1458Smplr, _3437._m7);
                    float _9290 = fast::max(0.25, _9318.y) * (1.0 - (_9325.x * _332._m16));
                    float3 _15712;
                    _15712 = float3(0.0);
                    for (int _15711 = 0; _15711 < _332._m27; )
                    {
                        float3 _9378 = (_332._m29[_15711]._m1.xyz * _332._m29[_15711]._m1.w) * _332._m13;
                        _15712 += (powr(fast::max(mix(float3(dot(_9378, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9378, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_15711]._m0.z, 0.0));
                        _15711++;
                        continue;
                    }
                    float3 _9313 = (powr(fast::max((powr(float3(2.0) + _894.sample(_894Smplr, _9259, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _9290, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9280)) + (((_15712 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9290), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9280));
                    float3 _15724;
                    float3 _15727;
                    if (_332._m23 == 0)
                    {
                        int3 _9419 = clamp(int3(floor(((_3437._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                        int _9440 = ((((_9419.z * int(_332._m5._m3.y)) + _9419.y) * int(_332._m5._m3.x)) + _9419.x) * 2;
                        int _9446 = _9440 + 1;
                        float3 _15725;
                        float3 _15728;
                        _15728 = float3(0.0);
                        _15725 = float3(0.0);
                        float3 _16344;
                        float3 _16345;
                        for (int _15713 = 0; _15713 < _1369._m0[_9446]; _15728 = _16345, _15725 = _16344, _15713++)
                        {
                            int _9189 = _1369._m0[_9440] + _15713;
                            do
                            {
                                float3 _9483 = _2832._m1[_1386._m0[_9189]]._m0.xyz - _3437._m0;
                                float _9492 = fast::clamp(1.0 - (length(_9483) / _2832._m1[_1386._m0[_9189]]._m0.w), 0.0, 1.0);
                                if (_9492 <= 0.0)
                                {
                                    _16345 = _15728;
                                    _16344 = _15725;
                                    break;
                                }
                                float3 _9506 = fast::normalize(_332._m2 * float4(_9483, 0.0)).xyz;
                                float _9521 = dot(_9506, _15710);
                                float _16192;
                                if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                                {
                                    _16192 = abs(_9521);
                                }
                                else
                                {
                                    _16192 = fast::max(0.0, _9521);
                                }
                                if ((_9492 * _16192) <= 0.0)
                                {
                                    _16345 = _15728;
                                    _16344 = _15725;
                                    break;
                                }
                                float3 _9593 = (_2832._m1[_1386._m0[_9189]]._m1.xyz * _2832._m1[_1386._m0[_9189]]._m1.w) * _332._m13;
                                float3 _9606 = powr(fast::max(mix(float3(dot(_9593, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9593, float3(_332._m14)) * _9492, float3(0.0)), float3(2.2000000476837158203125));
                                float _16250;
                                do
                                {
                                    if (_2832._m1[_1386._m0[_9189]]._m2.x < 0.0)
                                    {
                                        _16250 = 1.0;
                                        break;
                                    }
                                    float2 _9669 = float2(int2(_2180.get_width(), _2180.get_height()));
                                    float2 _9676 = _2832._m1[_1386._m0[_9189]]._m2 / _9669;
                                    float3 _9686 = _3437._m0 - _2832._m1[_1386._m0[_9189]]._m0.xyz;
                                    float _9698 = ((_2832._m1[_1386._m0[_9189]]._m0.w * 3.0) * (length(_9686) / _2832._m1[_1386._m0[_9189]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9720 = (_3437._m0 + ((_3437._m1 * _9698) * (1.0 - fast::max(dot(_3437._m1, fast::normalize(-_9686)), 0.0)))) - _2832._m1[_1386._m0[_9189]]._m0.xyz;
                                    float _9726 = length(_9720) / _2832._m1[_1386._m0[_9189]]._m0.w;
                                    float3 _9857 = abs(_9720);
                                    float _9859 = _9857.x;
                                    float _9861 = _9857.y;
                                    bool _9862 = _9859 >= _9861;
                                    bool _9870;
                                    if (_9862)
                                    {
                                        _9870 = _9859 >= _9857.z;
                                    }
                                    else
                                    {
                                        _9870 = _9862;
                                    }
                                    int _16195;
                                    if (_9870)
                                    {
                                        _16195 = (_9720.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9896 = _9861 >= _9859;
                                        bool _9904;
                                        if (_9896)
                                        {
                                            _9904 = _9861 >= _9857.z;
                                        }
                                        else
                                        {
                                            _9904 = _9896;
                                        }
                                        int _16197;
                                        if (_9904)
                                        {
                                            _16197 = (_9720.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16197 = (_9720.z > 0.0) ? 4 : 5;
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
                                                bool _9968 = _16195 == 3;
                                                float3 _16203;
                                                if (_9968)
                                                {
                                                    _16203 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16203 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16195 == 4));
                                                }
                                                _16207 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9968));
                                                _16202 = _16203;
                                            }
                                            _16206 = _16207;
                                            _16201 = _16202;
                                        }
                                        _16205 = _16206;
                                        _16200 = _16201;
                                    }
                                    float2 _9738 = float2(0.5) / _9669;
                                    float2 _9741 = _9676 + _9738;
                                    float2 _9747 = (_9676 + float2(0.03125)) - _9738;
                                    float _9754 = _9492 * fast::clamp(1.0 - (_3447 * 0.00048828125), 0.0, 1.0);
                                    int _16210;
                                    if (_9754 > 0.300000011920928955078125)
                                    {
                                        _16210 = 1;
                                    }
                                    else
                                    {
                                        _16210 = (_9754 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9767 = max(1, (_332._m18 / _16210));
                                    float _16212;
                                    _16212 = 0.0;
                                    float _9841;
                                    for (int _16211 = 0; _16211 < _9767; _16212 = _9841, _16211++)
                                    {
                                        float3 _9813 = _9720 + (((_16200 * ((_8856 * _2447[_16211].x) - (_8854 * _2447[_16211].y))) - (_16205 * ((_8854 * _2447[_16211].x) + (_8856 * _2447[_16211].y)))) * _9698);
                                        float3 _9985 = abs(_9813);
                                        float _9987 = _9985.x;
                                        float _9989 = _9985.y;
                                        bool _9990 = _9987 >= _9989;
                                        bool _9998;
                                        if (_9990)
                                        {
                                            _9998 = _9987 >= _9985.z;
                                        }
                                        else
                                        {
                                            _9998 = _9990;
                                        }
                                        float _16213;
                                        float _16218;
                                        float _16223;
                                        int _16228;
                                        if (_9998)
                                        {
                                            bool _10004 = _9813.x > 0.0;
                                            float _16214;
                                            if (_10004)
                                            {
                                                _16214 = -_9813.z;
                                            }
                                            else
                                            {
                                                _16214 = _9813.z;
                                            }
                                            _16228 = _10004 ? 0 : 1;
                                            _16223 = _9987;
                                            _16218 = -_9813.y;
                                            _16213 = _16214;
                                        }
                                        else
                                        {
                                            bool _10024 = _9989 >= _9987;
                                            bool _10032;
                                            if (_10024)
                                            {
                                                _10032 = _9989 >= _9985.z;
                                            }
                                            else
                                            {
                                                _10032 = _10024;
                                            }
                                            float _16215;
                                            float _16220;
                                            float _16225;
                                            int _16230;
                                            if (_10032)
                                            {
                                                bool _10038 = _9813.y > 0.0;
                                                float _16221;
                                                if (_10038)
                                                {
                                                    _16221 = _9813.z;
                                                }
                                                else
                                                {
                                                    _16221 = -_9813.z;
                                                }
                                                _16230 = _10038 ? 2 : 3;
                                                _16225 = _9989;
                                                _16220 = _16221;
                                                _16215 = _9813.x;
                                            }
                                            else
                                            {
                                                bool _10056 = _9813.z > 0.0;
                                                float _16217;
                                                if (_10056)
                                                {
                                                    _16217 = _9813.x;
                                                }
                                                else
                                                {
                                                    _16217 = -_9813.x;
                                                }
                                                _16230 = _10056 ? 4 : 5;
                                                _16225 = _9985.z;
                                                _16220 = -_9813.y;
                                                _16215 = _16217;
                                            }
                                            _16228 = _16230;
                                            _16223 = _16225;
                                            _16218 = _16220;
                                            _16213 = _16215;
                                        }
                                        float2 _10081 = (float2(_16213, _16218) / float2(2.0 * _16223)) + float2(0.5);
                                        _10081.y = 1.0 - _10081.y;
                                        float3 _9837 = float3(fast::clamp(_9676 + (_10081 * float2(0.03125)), _9741, _9747), _9726);
                                        float _16233;
                                        do
                                        {
                                            if (_16228 == 0)
                                            {
                                                _16233 = _2180.sample_compare(_2180Smplr, _9837.xy, _9726);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16228 == 1)
                                                {
                                                    _16233 = _2191.sample_compare(_2191Smplr, _9837.xy, _9726);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16228 == 2)
                                                    {
                                                        _16233 = _2202.sample_compare(_2202Smplr, _9837.xy, _9726);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16228 == 3)
                                                        {
                                                            _16233 = _2213.sample_compare(_2213Smplr, _9837.xy, _9726);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16228 == 4)
                                                            {
                                                                _16233 = _2224.sample_compare(_2224Smplr, _9837.xy, _9726);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16233 = _2231.sample_compare(_2231Smplr, _9837.xy, _9726);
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
                                        _9841 = _16212 + _16233;
                                    }
                                    _16250 = _16212 / float(_9767);
                                    break;
                                } while(false);
                                if (_16250 <= 0.0)
                                {
                                    _16345 = _15728;
                                    _16344 = _15725;
                                    break;
                                }
                                _16345 = _15728 + ((_9606 * _16192) * _16250);
                                _16344 = _15725 + (((_9606 * _16250) * _15322.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9506 + _3442), _15710)), _15709.w));
                                break;
                            } while(false);
                        }
                        _15727 = _15728;
                        _15724 = _15725;
                    }
                    else
                    {
                        _15727 = float3(0.0);
                        _15724 = float3(0.0);
                    }
                    float3 _15723;
                    float3 _15726;
                    _15726 = _15727;
                    _15723 = _15724;
                    spvUnsafeArray<uint4, 4> _9157;
                    float3 _17076;
                    float3 _17077;
                    for (int _15714 = 0; _15714 < _2862._m0; _15726 = _17077, _15723 = _17076, _15714++)
                    {
                        _9157[0] = _2869._m0[0u];
                        _9157[1] = _2869._m0[1u];
                        _9157[2] = _2869._m0[2u];
                        _9157[3] = _2869._m0[3u];
                        if ((_9157[_15714 >> 7][(_15714 >> 5) & 3] & (1u << uint(_15714 & 31))) != 0u)
                        {
                            float3 _16164;
                            float3 _16165;
                            do
                            {
                                float3 _10207 = _2862._m1[_15714]._m0.xyz - _3437._m0;
                                float _10216 = fast::clamp(1.0 - (length(_10207) / _2862._m1[_15714]._m0.w), 0.0, 1.0);
                                if (_10216 <= 0.0)
                                {
                                    _16165 = _15726;
                                    _16164 = _15723;
                                    break;
                                }
                                float3 _10230 = fast::normalize(_332._m2 * float4(_10207, 0.0)).xyz;
                                float _10245 = dot(_10230, _15710);
                                float _16012;
                                if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                                {
                                    _16012 = abs(_10245);
                                }
                                else
                                {
                                    _16012 = fast::max(0.0, _10245);
                                }
                                if ((_10216 * _16012) <= 0.0)
                                {
                                    _16165 = _15726;
                                    _16164 = _15723;
                                    break;
                                }
                                float3 _10317 = (_2862._m1[_15714]._m1.xyz * _2862._m1[_15714]._m1.w) * _332._m13;
                                float3 _10330 = powr(fast::max(mix(float3(dot(_10317, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10317, float3(_332._m14)) * _10216, float3(0.0)), float3(2.2000000476837158203125));
                                float _16070;
                                do
                                {
                                    if (_2862._m1[_15714]._m2.x < 0.0)
                                    {
                                        _16070 = 1.0;
                                        break;
                                    }
                                    float2 _10393 = float2(int2(_2180.get_width(), _2180.get_height()));
                                    float2 _10400 = _2862._m1[_15714]._m2 / _10393;
                                    float3 _10410 = _3437._m0 - _2862._m1[_15714]._m0.xyz;
                                    float _10422 = ((_2862._m1[_15714]._m0.w * 3.0) * (length(_10410) / _2862._m1[_15714]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10444 = (_3437._m0 + ((_3437._m1 * _10422) * (1.0 - fast::max(dot(_3437._m1, fast::normalize(-_10410)), 0.0)))) - _2862._m1[_15714]._m0.xyz;
                                    float _10450 = length(_10444) / _2862._m1[_15714]._m0.w;
                                    float3 _10581 = abs(_10444);
                                    float _10583 = _10581.x;
                                    float _10585 = _10581.y;
                                    bool _10586 = _10583 >= _10585;
                                    bool _10594;
                                    if (_10586)
                                    {
                                        _10594 = _10583 >= _10581.z;
                                    }
                                    else
                                    {
                                        _10594 = _10586;
                                    }
                                    int _16015;
                                    if (_10594)
                                    {
                                        _16015 = (_10444.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10620 = _10585 >= _10583;
                                        bool _10628;
                                        if (_10620)
                                        {
                                            _10628 = _10585 >= _10581.z;
                                        }
                                        else
                                        {
                                            _10628 = _10620;
                                        }
                                        int _16017;
                                        if (_10628)
                                        {
                                            _16017 = (_10444.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16017 = (_10444.z > 0.0) ? 4 : 5;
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
                                                bool _10692 = _16015 == 3;
                                                float3 _16023;
                                                if (_10692)
                                                {
                                                    _16023 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16023 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16015 == 4));
                                                }
                                                _16027 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10692));
                                                _16022 = _16023;
                                            }
                                            _16026 = _16027;
                                            _16021 = _16022;
                                        }
                                        _16025 = _16026;
                                        _16020 = _16021;
                                    }
                                    float2 _10462 = float2(0.5) / _10393;
                                    float2 _10465 = _10400 + _10462;
                                    float2 _10471 = (_10400 + float2(0.03125)) - _10462;
                                    float _10478 = _10216 * fast::clamp(1.0 - (_3447 * 0.00048828125), 0.0, 1.0);
                                    int _16030;
                                    if (_10478 > 0.300000011920928955078125)
                                    {
                                        _16030 = 1;
                                    }
                                    else
                                    {
                                        _16030 = (_10478 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10491 = max(1, (_332._m18 / _16030));
                                    float _16032;
                                    _16032 = 0.0;
                                    float _10565;
                                    for (int _16031 = 0; _16031 < _10491; _16032 = _10565, _16031++)
                                    {
                                        float3 _10537 = _10444 + (((_16020 * ((_8856 * _2447[_16031].x) - (_8854 * _2447[_16031].y))) - (_16025 * ((_8854 * _2447[_16031].x) + (_8856 * _2447[_16031].y)))) * _10422);
                                        float3 _10709 = abs(_10537);
                                        float _10711 = _10709.x;
                                        float _10713 = _10709.y;
                                        bool _10714 = _10711 >= _10713;
                                        bool _10722;
                                        if (_10714)
                                        {
                                            _10722 = _10711 >= _10709.z;
                                        }
                                        else
                                        {
                                            _10722 = _10714;
                                        }
                                        float _16033;
                                        float _16038;
                                        float _16043;
                                        int _16048;
                                        if (_10722)
                                        {
                                            bool _10728 = _10537.x > 0.0;
                                            float _16034;
                                            if (_10728)
                                            {
                                                _16034 = -_10537.z;
                                            }
                                            else
                                            {
                                                _16034 = _10537.z;
                                            }
                                            _16048 = _10728 ? 0 : 1;
                                            _16043 = _10711;
                                            _16038 = -_10537.y;
                                            _16033 = _16034;
                                        }
                                        else
                                        {
                                            bool _10748 = _10713 >= _10711;
                                            bool _10756;
                                            if (_10748)
                                            {
                                                _10756 = _10713 >= _10709.z;
                                            }
                                            else
                                            {
                                                _10756 = _10748;
                                            }
                                            float _16035;
                                            float _16040;
                                            float _16045;
                                            int _16050;
                                            if (_10756)
                                            {
                                                bool _10762 = _10537.y > 0.0;
                                                float _16041;
                                                if (_10762)
                                                {
                                                    _16041 = _10537.z;
                                                }
                                                else
                                                {
                                                    _16041 = -_10537.z;
                                                }
                                                _16050 = _10762 ? 2 : 3;
                                                _16045 = _10713;
                                                _16040 = _16041;
                                                _16035 = _10537.x;
                                            }
                                            else
                                            {
                                                bool _10780 = _10537.z > 0.0;
                                                float _16037;
                                                if (_10780)
                                                {
                                                    _16037 = _10537.x;
                                                }
                                                else
                                                {
                                                    _16037 = -_10537.x;
                                                }
                                                _16050 = _10780 ? 4 : 5;
                                                _16045 = _10709.z;
                                                _16040 = -_10537.y;
                                                _16035 = _16037;
                                            }
                                            _16048 = _16050;
                                            _16043 = _16045;
                                            _16038 = _16040;
                                            _16033 = _16035;
                                        }
                                        float2 _10805 = (float2(_16033, _16038) / float2(2.0 * _16043)) + float2(0.5);
                                        _10805.y = 1.0 - _10805.y;
                                        float3 _10561 = float3(fast::clamp(_10400 + (_10805 * float2(0.03125)), _10465, _10471), _10450);
                                        float _16053;
                                        do
                                        {
                                            if (_16048 == 0)
                                            {
                                                _16053 = _2180.sample_compare(_2180Smplr, _10561.xy, _10450);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16048 == 1)
                                                {
                                                    _16053 = _2191.sample_compare(_2191Smplr, _10561.xy, _10450);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16048 == 2)
                                                    {
                                                        _16053 = _2202.sample_compare(_2202Smplr, _10561.xy, _10450);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16048 == 3)
                                                        {
                                                            _16053 = _2213.sample_compare(_2213Smplr, _10561.xy, _10450);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16048 == 4)
                                                            {
                                                                _16053 = _2224.sample_compare(_2224Smplr, _10561.xy, _10450);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16053 = _2231.sample_compare(_2231Smplr, _10561.xy, _10450);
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
                                        _10565 = _16032 + _16053;
                                    }
                                    _16070 = _16032 / float(_10491);
                                    break;
                                } while(false);
                                if (_16070 <= 0.0)
                                {
                                    _16165 = _15726;
                                    _16164 = _15723;
                                    break;
                                }
                                _16165 = _15726 + ((_10330 * _16012) * _16070);
                                _16164 = _15723 + (((_10330 * _16070) * _15322.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10230 + _3442), _15710)), _15709.w));
                                break;
                            } while(false);
                            _17077 = _16165;
                            _17076 = _16164;
                        }
                        else
                        {
                            _17077 = _15726;
                            _17076 = _15723;
                        }
                    }
                    float3 _15777;
                    do
                    {
                        float4 _10981 = _1443.sample(_1443Smplr, _3437._m7);
                        float3 _10989 = ((_10981.xyz * 2.0) - float3(1.0)) * _332._m15;
                        float _10907 = length(_10989);
                        if (_10907 == 0.0)
                        {
                            _15777 = _15726;
                            break;
                        }
                        float _10933 = _10907 * ((dot(_3437._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _10989)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10933 == 0.0)
                        {
                            _15777 = _15726;
                            break;
                        }
                        float3 _10949 = (_3437._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                        float3 _11004 = floor(_10949);
                        float3 _11007 = _10949 - _11004;
                        float3 _11015 = (_11007 * _11007) * (float3(3.0) - (_11007 * 2.0));
                        float3 _11089 = fract(_11004 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11098 = _11089 + float3(dot(_11089, _11089.yxz + float3(19.1900005340576171875)));
                        float _11100 = _11098.x;
                        float _11102 = _11098.y;
                        float _11105 = _11098.z;
                        float3 _11132 = fract((_11004 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11141 = _11132 + float3(dot(_11132, _11132.yxz + float3(19.1900005340576171875)));
                        float _11143 = _11141.x;
                        float _11145 = _11141.y;
                        float _11148 = _11141.z;
                        float _11029 = _11015.x;
                        float3 _11175 = fract((_11004 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11184 = _11175 + float3(dot(_11175, _11175.yxz + float3(19.1900005340576171875)));
                        float _11186 = _11184.x;
                        float _11188 = _11184.y;
                        float _11191 = _11184.z;
                        float3 _11218 = fract((_11004 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11227 = _11218 + float3(dot(_11218, _11218.yxz + float3(19.1900005340576171875)));
                        float _11229 = _11227.x;
                        float _11231 = _11227.y;
                        float _11234 = _11227.z;
                        float _11047 = _11015.z;
                        float3 _11261 = fract((_11004 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11270 = _11261 + float3(dot(_11261, _11261.yxz + float3(19.1900005340576171875)));
                        float _11272 = _11270.x;
                        float _11274 = _11270.y;
                        float _11277 = _11270.z;
                        float3 _11304 = fract((_11004 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11313 = _11304 + float3(dot(_11304, _11304.yxz + float3(19.1900005340576171875)));
                        float _11315 = _11313.x;
                        float _11317 = _11313.y;
                        float _11320 = _11313.z;
                        float3 _11347 = fract((_11004 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11356 = _11347 + float3(dot(_11347, _11347.yxz + float3(19.1900005340576171875)));
                        float _11358 = _11356.x;
                        float _11360 = _11356.y;
                        float _11363 = _11356.z;
                        float3 _11390 = fract((_11004 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11399 = _11390 + float3(dot(_11390, _11390.yxz + float3(19.1900005340576171875)));
                        float _11401 = _11399.x;
                        float _11403 = _11399.y;
                        float _11406 = _11399.z;
                        float _11084 = mix(mix(mix(dot(_11007, float3(-1.0) + (fract(float3((_11100 + _11102) * _11105, (_11100 + _11105) * _11102, (_11102 + _11105) * _11100)) * 2.0)), dot(_11007 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11143 + _11145) * _11148, (_11143 + _11148) * _11145, (_11145 + _11148) * _11143)) * 2.0)), _11029), mix(dot(_11007 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11186 + _11188) * _11191, (_11186 + _11191) * _11188, (_11188 + _11191) * _11186)) * 2.0)), dot(_11007 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11229 + _11231) * _11234, (_11229 + _11234) * _11231, (_11231 + _11234) * _11229)) * 2.0)), _11029), _11047), mix(mix(dot(_11007 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11272 + _11274) * _11277, (_11272 + _11277) * _11274, (_11274 + _11277) * _11272)) * 2.0)), dot(_11007 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11315 + _11317) * _11320, (_11315 + _11320) * _11317, (_11317 + _11320) * _11315)) * 2.0)), _11029), mix(dot(_11007 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11358 + _11360) * _11363, (_11358 + _11363) * _11360, (_11360 + _11363) * _11358)) * 2.0)), dot(_11007 - float3(1.0), float3(-1.0) + (fract(float3((_11401 + _11403) * _11406, (_11401 + _11406) * _11403, (_11403 + _11406) * _11401)) * 2.0)), _11029), _11047), _11015.y);
                        _15777 = _15726 + fast::max(float3(0.0), ((_9313 + _15726) * _10933) * fast::clamp(powr(1.019999980926513671875 - abs(_11084), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11451 = (_1024._m7 & 112) != int(0u);
                    bool _11455 = (_1024._m7 & 8) != int(0u);
                    bool _11458 = _1024._m14 != 0;
                    float3 _15779;
                    float3 _15780;
                    _15780 = _15777;
                    _15779 = _15723;
                    float3 _17090;
                    float3 _17091;
                    float _17236;
                    float _15927;
                    for (int _15778 = 0; _15778 < _332._m27; _15927 = _17236, _15780 = _17091, _15779 = _17090, _15778++)
                    {
                        float3 _11478 = fast::normalize(_332._m2 * float4(_332._m29[_15778]._m0.xyz, 0.0)).xyz;
                        float _11482 = dot(_11478, _15710);
                        float _15895;
                        if ((_11451 || _11455) || _11458)
                        {
                            _15895 = abs(_11482);
                        }
                        else
                        {
                            _15895 = fast::max(0.0, _11482);
                        }
                        if (_15895 <= 0.0)
                        {
                            _17236 = _15927;
                            _17091 = _15780;
                            _17090 = _15779;
                            continue;
                        }
                        float _15941;
                        if (_332._m29[_15778]._m5 > 0.0)
                        {
                            float _11597 = mix(1.0, _1635.sample(_1635Smplr, (((_3437._m0.xy + (_332._m41.xy * (_332._m41.z - _3437._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_15778]._m5 * fast::clamp(1.0 - ((_3437._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                            if (_11597 <= 0.0)
                            {
                                _17236 = _15927;
                                _17091 = _15780;
                                _17090 = _15779;
                                continue;
                            }
                            _15941 = _11597;
                        }
                        else
                        {
                            _15941 = 1.0;
                        }
                        float _15922;
                        do
                        {
                            if (_332._m29[_15778]._m3 == 0)
                            {
                                _15922 = 1.0;
                                break;
                            }
                            float2 _11649 = float2(1.0) / float2(int3(_1750.get_width(), _1750.get_height(), _1750.get_array_size()).xy);
                            bool _15914;
                            float _15923;
                            int _15898 = 0;
                            for (;;)
                            {
                                if (_15898 < _332._m29[_15778]._m3)
                                {
                                    int _11732 = _15898 / 4;
                                    int _11734 = spvSMod(_15898, 4);
                                    float4 _11750 = _332._m29[_15778]._m7[_15898] * float4(_3437._m0 + (_9259 * _332._m29[_15778]._m2[_11732][_11734]), 1.0);
                                    float _11753 = _11750.x * 0.5;
                                    float _11754 = _11753 + 0.5;
                                    float _11757 = _11750.y * 0.5;
                                    float _11758 = 0.5 - _11757;
                                    float _11760 = _11750.z;
                                    float3 _11761 = float3(_11754, _11758, _11760);
                                    float _11777 = _11649.x * 2.0;
                                    float _11778 = fast::min(fast::min(_11754, _11758), fast::min(0.5 - _11753, _11757 + 0.5)) - _11777;
                                    if ((isunordered(_11778, 0.0) || _11778 < 0.0))
                                    {
                                        _15898++;
                                        continue;
                                    }
                                    float _11826 = float(_332._m29[_15778]._m4 + _15898);
                                    int _15899;
                                    float _15900;
                                    _15900 = 0.0;
                                    _15899 = -1;
                                    float _15921;
                                    for (; _15899 <= 1; _15900 = _15921, _15899++)
                                    {
                                        _15921 = _15900;
                                        for (int _15919 = -1; _15919 <= 1; )
                                        {
                                            float4 _11853 = float4(_11761.xy + (float2(float(_15899), float(_15919)) * _11649), _11826, _11760);
                                            _15921 += _1750.sample_compare(_1750Smplr, _11853.xy, uint(rint(_11853.z)), _11760);
                                            _15919++;
                                            continue;
                                        }
                                    }
                                    float _11867 = _15900 * 0.111111111938953399658203125;
                                    int _11798 = _15898 + 1;
                                    bool _11804 = _332._m29[_15778]._m6 > 0.0;
                                    float _15901;
                                    if ((_11798 == _332._m29[_15778]._m3) && _11804)
                                    {
                                        _15901 = mix(1.0, _11867, fast::clamp(_11778 / _332._m29[_15778]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15901 = _11867;
                                    }
                                    float _11674 = _11778 * 10.0;
                                    bool _11676 = _11674 < 1.0;
                                    bool _11683;
                                    if (_11676)
                                    {
                                        _11683 = _11798 < _332._m29[_15778]._m3;
                                    }
                                    else
                                    {
                                        _11683 = _11676;
                                    }
                                    float _15911;
                                    if (_11683)
                                    {
                                        float4 _11892 = _332._m29[_15778]._m7[_11798] * float4(_3437._m0 + (_9259 * _332._m29[_15778]._m2[_11798 / 4][spvSMod(_11798, 4)]), 1.0);
                                        float _11895 = _11892.x * 0.5;
                                        float _11896 = _11895 + 0.5;
                                        float _11899 = _11892.y * 0.5;
                                        float _11900 = 0.5 - _11899;
                                        float _11902 = _11892.z;
                                        float3 _11903 = float3(_11896, _11900, _11902);
                                        float _11920 = fast::min(fast::min(_11896, _11900), fast::min(0.5 - _11895, _11899 + 0.5)) - _11777;
                                        float _15912;
                                        if (_11920 >= 0.0)
                                        {
                                            float _11968 = float(_332._m29[_15778]._m4 + _11798);
                                            int _15906;
                                            float _15907;
                                            _15907 = 0.0;
                                            _15906 = -1;
                                            float _15918;
                                            for (; _15906 <= 1; _15907 = _15918, _15906++)
                                            {
                                                _15918 = _15907;
                                                for (int _15916 = -1; _15916 <= 1; )
                                                {
                                                    float4 _11995 = float4(_11903.xy + (float2(float(_15906), float(_15916)) * _11649), _11968, _11902);
                                                    _15918 += _1750.sample_compare(_1750Smplr, _11995.xy, uint(rint(_11995.z)), _11902);
                                                    _15916++;
                                                    continue;
                                                }
                                            }
                                            float _12009 = _15907 * 0.111111111938953399658203125;
                                            float _15908;
                                            if (((_15898 + 2) == _332._m29[_15778]._m3) && _11804)
                                            {
                                                _15908 = mix(1.0, _12009, fast::clamp(_11920 / _332._m29[_15778]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15908 = _12009;
                                            }
                                            _15912 = mix(_15908, _15901, _11674);
                                        }
                                        else
                                        {
                                            float _15913;
                                            if (_11804)
                                            {
                                                _15913 = mix(1.0, _15901, _11674);
                                            }
                                            else
                                            {
                                                _15913 = _15901;
                                            }
                                            _15912 = _15913;
                                        }
                                        _15911 = _15912;
                                    }
                                    else
                                    {
                                        _15911 = _15901;
                                    }
                                    _15923 = _15911;
                                    _15914 = true;
                                    break;
                                }
                                else
                                {
                                    _15923 = _15927;
                                    _15914 = false;
                                    break;
                                }
                            }
                            if (_15914)
                            {
                                _15922 = _15923;
                                break;
                            }
                            _15922 = 1.0;
                            break;
                        } while(false);
                        float _11524 = _15941 * _15922;
                        if (_11524 <= 0.0)
                        {
                            _17236 = _15922;
                            _17091 = _15780;
                            _17090 = _15779;
                            continue;
                        }
                        float3 _12029 = (_332._m29[_15778]._m1.xyz * _332._m29[_15778]._m1.w) * _332._m13;
                        float3 _12042 = powr(fast::max(mix(float3(dot(_12029, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12029, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17236 = _15922;
                        _17091 = _15780 + ((_12042 * _15895) * _11524);
                        _17090 = _15779 + (((_12042 * _11524) * _15322.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11478 + _3442), _15710)), _15709.w));
                    }
                    _15787 = _15779;
                    _15782 = _15780;
                    _15781 = _9313;
                }
                else
                {
                    _15787 = float3(0.0);
                    _15782 = float3(0.0);
                    _15781 = float3(0.0);
                }
                float3 _15796;
                float3 _15797;
                float3 _15798;
                if (_8842 > 0.0)
                {
                    float3 _8880 = float3(_8842);
                    bool _12094;
                    if (_3457)
                    {
                        _12094 = (_1024._m7 & 120) == 0;
                    }
                    else
                    {
                        _12094 = _3457;
                    }
                    float3 _12097 = fast::normalize(_3437._m1);
                    float3 _15784;
                    _15784 = float3(0.0);
                    float3 _17092;
                    for (int _15783 = 0; _15783 < _332._m27; _15784 = _17092, _15783++)
                    {
                        float _12110 = dot(_332._m29[_15783]._m0.xyz, _12097);
                        float _15873;
                        if (_12094)
                        {
                            _15873 = fast::max(0.0, _12110);
                        }
                        else
                        {
                            _15873 = abs(_12110);
                        }
                        if (_15873 <= 0.0)
                        {
                            _17092 = _15784;
                            continue;
                        }
                        float _15875;
                        if (_332._m29[_15783]._m5 > 0.0)
                        {
                            _15875 = mix(1.0, _1635.sample(_1635Smplr, (((_3437._m0.xy + (_332._m41.xy * (_332._m41.z - _3437._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_15783]._m5 * fast::clamp(1.0 - ((_3437._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15875 = 1.0;
                        }
                        float _15888;
                        if (_15875 > 0.0)
                        {
                            float _15878;
                            do
                            {
                                int _12226 = _332._m29[_15783]._m3 - 1;
                                if (_12226 < 0)
                                {
                                    _15878 = 1.0;
                                    break;
                                }
                                float4 _12307 = _332._m29[_15783]._m7[_12226] * float4(_3437._m0 + (_12097 * _332._m29[_15783]._m2[_12226 / 4][spvSMod(_12226, 4)]), 1.0);
                                float _12310 = _12307.x * 0.5;
                                float _12311 = _12310 + 0.5;
                                float _12314 = _12307.y * 0.5;
                                float _12315 = 0.5 - _12314;
                                float _12317 = _12307.z;
                                float _12335 = fast::min(fast::min(_12311, _12315), fast::min(0.5 - _12310, _12314 + 0.5)) - ((float2(1.0) / float2(int3(_1750.get_width(), _1750.get_height(), _1750.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12335, 0.0) || _12335 < 0.0))
                                {
                                    _15878 = 1.0;
                                    break;
                                }
                                float4 _12262 = float4(_12311, _12315, float(_332._m29[_15783]._m4 + _12226), _12317);
                                float _12264 = _1750.sample_compare(_1750Smplr, _12262.xy, uint(rint(_12262.z)), _12317);
                                float _15877;
                                if (_332._m29[_15783]._m6 > 0.0)
                                {
                                    _15877 = mix(1.0, _12264, fast::clamp(_12335 / _332._m29[_15783]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15877 = _12264;
                                }
                                _15878 = _15877;
                                break;
                            } while(false);
                            _15888 = _15875 * _15878;
                        }
                        else
                        {
                            _15888 = _15875;
                        }
                        float3 _12357 = (_332._m29[_15783]._m1.xyz * _332._m29[_15783]._m1.w) * _332._m13;
                        _17092 = _15784 + ((powr(fast::max(mix(float3(dot(_12357, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12357, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15873) * _15888);
                    }
                    _15798 = mix(_15781, _3437._m9, _8880);
                    _15797 = mix(_15782, _3437._m10 + _15784, _8880);
                    _15796 = _15787 * (1.0 - _8842);
                }
                else
                {
                    _15798 = _15781;
                    _15797 = _15782;
                    _15796 = _15787;
                }
                float4 _3733 = out.m_3431;
                float3 _12391 = powr(fast::max((powr(fast::max(_3733.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15798 * (1.0 - (in.m_3409 * _332._m16))) + _15797, float3(_1024._m19))) + (_15796 * _1024._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3431.x = _12391.x;
                out.m_3431.y = _12391.y;
                out.m_3431.z = _12391.z;
            }
            if ((_1024._m14 & 262144) == 262144)
            {
                float4 _3759 = out.m_3431;
                float3 _3761 = _3759.xyz + (_15607.xyz * _1024._m20);
                out.m_3431.x = _3761.x;
                out.m_3431.y = _3761.y;
                out.m_3431.z = _3761.z;
            }
            float4 _3769 = out.m_3431;
            float4 _15871;
            do
            {
                float _12519 = _332._m6.w * _332._m34;
                float3 _12593 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _12594 = -_12593;
                float _12546 = _12594.z;
                float _12550 = fast::min(_12546, _3437._m0.z);
                float _12554 = fast::max(_12546, _3437._m0.z);
                float _12557 = _12554 - _12550;
                float _15848;
                if (_12557 > 1.0)
                {
                    _15848 = ((fast::min(_12554, _332._m35) - fast::min(_12550, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_12550, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_12554, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _12557;
                }
                else
                {
                    _15848 = exp((-fast::max((0.5 * (_12550 + _12554)) - _332._m35, 0.0)) / _332._m37);
                }
                float _12533 = _12519 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3447 * mix(_15848, 1.0, _332._m36));
                float _15853;
                do
                {
                    if (_332._m6.w <= 0.0)
                    {
                        _15853 = 0.0;
                        break;
                    }
                    float _15849;
                    do
                    {
                        if (_332._m28.y <= 0.0)
                        {
                            _15849 = 0.0;
                            break;
                        }
                        _15849 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_12594, _3437._m0));
                        break;
                    } while(false);
                    float _15852;
                    do
                    {
                        if (_332._m7.w <= 0.0)
                        {
                            _15852 = 0.0;
                            break;
                        }
                        float _15851;
                        _15851 = 0.0;
                        for (int _15850 = 0; _15850 < 16; )
                        {
                            float2 _12761 = mix(_12594.xy, _3437._m0.xy, float2((float(_15850) + 0.5) * 0.0625));
                            float2 _12772 = fast::min(_12761 - _332._m8.xy, _332._m8.zw - _12761);
                            _15851 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_12772.x, _12772.y)));
                            _15850++;
                            continue;
                        }
                        _15852 = 1.0 - exp(-(((_15851 * 0.375) * distance(_12594.xy, _3437._m0.xy)) / _332._m7.w));
                        break;
                    } while(false);
                    _15853 = _332._m6.w * fast::max(_15849, _15852);
                    break;
                } while(false);
                float _15860;
                if ((_1024._m14 & 16777216) == 16777216)
                {
                    _15860 = 1.0 - smoothstep(_1024._m24, _1024._m25, _3447);
                }
                else
                {
                    _15860 = 1.0;
                }
                if ((_1024._m14 & 67108864) == 67108864)
                {
                    float3 _12433 = mix(_3769.xyz, _332._m6.xyz, float3(_12533));
                    float4 _15558;
                    _15558.x = _12433.x;
                    _15558.y = _12433.y;
                    _15558.z = _12433.z;
                    float3 _12812 = fast::normalize(_3437._m0 + _12593);
                    float4 _12846 = _894.sample(_894Smplr, float3(-_12812.x, _12812.yz));
                    float _12869 = fast::max(dot(_12812, _332._m31.xyz), 0.0);
                    float _12873 = 1.0 - abs(_12812.z);
                    float _15866;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _15866 = 0.0;
                            break;
                        }
                        float3 _12928 = fast::normalize(_12812);
                        float _12930 = _12928.z;
                        float _15865;
                        if (_12930 > 0.0)
                        {
                            _15865 = fast::clamp((fast::max(_332._m35 - _12546, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12546, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_12930 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15865 = 1.0;
                        }
                        _15866 = (_12519 * (1.0 - smoothstep(0.0, _332._m7.z, _12930))) * mix(_15865, 1.0, _332._m36);
                        break;
                    } while(false);
                    _15871 = float4(mix(_15558.xyz, mix((_12846.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_12869 * _12869) * _12869) * _12869) * _12873) * _12873) + (0.5 * powr(_12869, 64.0)))), _332._m6.xyz, float3(fast::max(_15866, _332._m6.w * _332._m30.w))), float3(_15853)), _3769.w * _15860);
                    break;
                }
                float4 _15872;
                if (_1024._m26 < 0.0)
                {
                    float3 _12470 = mix(_3769.xyz, _332._m6.xyz, float3(_12533));
                    float4 _15580 = _3769;
                    _15580.x = _12470.x;
                    _15580.y = _12470.y;
                    _15580.z = _12470.z;
                    float3 _13013 = fast::normalize(_3437._m0 + _12593);
                    float4 _13047 = _894.sample(_894Smplr, float3(-_13013.x, _13013.yz));
                    float _13070 = fast::max(dot(_13013, _332._m31.xyz), 0.0);
                    float _13074 = 1.0 - abs(_13013.z);
                    float _15862;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _15862 = 0.0;
                            break;
                        }
                        float3 _13129 = fast::normalize(_13013);
                        float _13131 = _13129.z;
                        float _15861;
                        if (_13131 > 0.0)
                        {
                            _15861 = fast::clamp((fast::max(_332._m35 - _12546, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12546, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_13131 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15861 = 1.0;
                        }
                        _15862 = (_12519 * (1.0 - smoothstep(0.0, _332._m7.z, _13131))) * mix(_15861, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _12483 = mix(_15580.xyz, mix((_13047.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_13070 * _13070) * _13070) * _13070) * _13074) * _13074) + (0.5 * powr(_13070, 64.0)))), _332._m6.xyz, float3(fast::max(_15862, _332._m6.w * _332._m30.w))), float3(_15853));
                    float4 _15593 = _15580;
                    _15593.x = _12483.x;
                    _15593.y = _12483.y;
                    _15593.z = _12483.z;
                    _15872 = _15593;
                }
                else
                {
                    _15872 = mix(float4(_1024._m26, _1024._m26, _1024._m26, _1024._m27), _3769, float4(((1.0 - _12533) * (1.0 - _15853)) * _15860));
                }
                _15871 = _15872;
                break;
            } while(false);
            out.m_3431 = _15871;
        }
        if (_332._m26 == 1)
        {
            float3 _16578;
            do
            {
                int3 _13258 = clamp(int3(floor(((_3437._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                int _13285 = (((((_13258.z * int(_332._m5._m3.y)) + _13258.y) * int(_332._m5._m3.x)) + _13258.x) * 2) + 1;
                if (_1369._m0[_13285] < 3)
                {
                    _16578 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1369._m0[_13285] < 6)
                    {
                        _16578 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1369._m0[_13285] < 9)
                        {
                            _16578 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16578 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3431.x = _16578.x;
            out.m_3431.y = _16578.y;
            out.m_3431.z = _16578.z;
        }
        break;
    } while(false);
    return out;
}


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

struct _357
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _362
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

struct _364
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _357 _m5;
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
    _362 _m29[2];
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
    float _m31;
    int _m32;
    float4 _m33[2];
};

struct _1382
{
    int _m0[1];
};

struct _1399
{
    int _m0[1];
};

struct _3915
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3917
{
    int _m0;
    _3915 _m1[1];
};

struct _3947
{
    int _m0;
    _3915 _m1[1];
};

struct _3954
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _34226 = {};
constant float4 _37010 = {};

constant spvUnsafeArray<float2, 16> _3368 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_4692 [[color(0)]];
    float m_4838 [[color(1)]];
};

struct main0_in
{
    float3 m_4660_m0 [[user(locn0)]];
    float3 m_4660_m1 [[user(locn1)]];
    float3 m_4660_m2 [[user(locn2)]];
    float3 m_4660_m3 [[user(locn3)]];
    float3 m_4660_m4 [[user(locn4)]];
    float3 m_4660_m5 [[user(locn5)]];
    float2 m_4660_m6 [[user(locn6)]];
    float3 m_4660_m7 [[user(locn7)]];
    float4 m_4660_m8 [[user(locn8)]];
    float3 m_4660_m9 [[user(locn9)]];
    float3 m_4660_m10 [[user(locn10)]];
    float m_4660_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _364& _366 [[buffer(0)]], constant _3954& _3956 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _3917& _3919 [[buffer(3)]], const device _3947& _3949 [[buffer(4)]], const device _1382& _1384 [[buffer(5)]], const device _1399& _1401 [[buffer(6)]], texture2d_array<float> _1015 [[texture(0)]], depth2d<float> _3103 [[texture(1)]], depth2d<float> _3114 [[texture(2)]], depth2d<float> _3125 [[texture(3)]], depth2d<float> _3136 [[texture(4)]], depth2d<float> _3147 [[texture(5)]], depth2d<float> _3154 [[texture(6)]], texture3d<float> _1458 [[texture(7)]], texture3d<float> _1473 [[texture(8)]], texturecube<float> _938 [[texture(9)]], texture2d<float> _1194 [[texture(10)]], texture2d<float> _1198 [[texture(11)]], texture2d<float> _4657 [[texture(12)]], texture2d_array<float> _4894 [[texture(13)]], depth2d_array<float> _2663 [[texture(14)]], texture2d<float> _2547 [[texture(15)]], sampler _1015Smplr [[sampler(0)]], sampler _3103Smplr [[sampler(1)]], sampler _3114Smplr [[sampler(2)]], sampler _3125Smplr [[sampler(3)]], sampler _3136Smplr [[sampler(4)]], sampler _3147Smplr [[sampler(5)]], sampler _3154Smplr [[sampler(6)]], sampler _1458Smplr [[sampler(7)]], sampler _1473Smplr [[sampler(8)]], sampler _938Smplr [[sampler(9)]], sampler _1194Smplr [[sampler(10)]], sampler _1198Smplr [[sampler(11)]], sampler _4657Smplr [[sampler(12)]], sampler _4894Smplr [[sampler(13)]], sampler _2663Smplr [[sampler(14)]], sampler _2547Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _286 _4660 = {};
    _4660._m0 = in.m_4660_m0;
    _4660._m1 = in.m_4660_m1;
    _4660._m2 = in.m_4660_m2;
    _4660._m3 = in.m_4660_m3;
    _4660._m4 = in.m_4660_m4;
    _4660._m5 = in.m_4660_m5;
    _4660._m6 = in.m_4660_m6;
    _4660._m7 = in.m_4660_m7;
    _4660._m8 = in.m_4660_m8;
    _4660._m9 = in.m_4660_m9;
    _4660._m10 = in.m_4660_m10;
    _4660._m11 = in.m_4660_m11;
    do
    {
        out.m_4838 = gl_FragCoord.z;
        if (_366._m25 != 0)
        {
            out.m_4692 = float4(1.0);
            break;
        }
        bool _4852 = _1039._m14 == 0;
        bool _4860;
        if (_4852)
        {
            _4860 = (_1039._m7 & 24576) != 0;
        }
        else
        {
            _4860 = _4852;
        }
        bool _4867;
        if (_4860)
        {
            _4867 = (_1039._m7 & 112) == 0;
        }
        else
        {
            _4867 = _4860;
        }
        bool _4873;
        if (_4867)
        {
            _4873 = _3956._m2 >= 0;
        }
        else
        {
            _4873 = _4867;
        }
        if (_4873)
        {
            float2 _4884 = gl_FragCoord.xy / float2(_366._m0.zw);
            float2 _36206;
            if (_3956._m3 != 0)
            {
                float2 _30624 = _4884;
                _30624.x = 1.0 - _4884.x;
                _36206 = _30624;
            }
            else
            {
                _36206 = _4884;
            }
            float3 _4902 = float3(_36206, float(_3956._m2));
            out.m_4692 = float4(_4894.sample(_4894Smplr, _4902.xy, uint(rint(_4902.z))).xyz, 1.0);
            break;
        }
        float _5472;
        float3 _4913 = fast::normalize(-_4660._m2);
        float _4917 = length(_4660._m2);
        float2 _4922;
        _4922.x = _1015.calculate_clamped_lod(_1015Smplr, _4660._m6);
        _4922.y = _1015.calculate_unclamped_lod(_1015Smplr, _4660._m6);
        float2 _34278;
        do
        {
            _5472 = _1039._m12;
            if (_5472 == 0.0)
            {
                _34278 = _4660._m6;
                break;
            }
            float _5671 = 1.0 - fast::clamp((_4917 - _366._m17) * 0.001953125, 0.0, 1.0);
            if (_5671 <= 0.0)
            {
                _34278 = _4660._m6;
                break;
            }
            float3 _5504 = fast::normalize(_4913 * float3x3(_4660._m4, _4660._m5, _4660._m3));
            float2 _5517 = ((_5504.xy / float2(fast::max(_5504.z, 0.100000001490116119384765625))) * _5472) * _5472;
            float _5523 = length(_5517) / exp2(_4922.y);
            float _5527 = fast::clamp((_5523 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _5671;
            if (_5527 <= 0.0)
            {
                _34278 = _4660._m6;
                break;
            }
            float _5547 = fast::clamp(ceil(((_5523 * _5527) * 2.0) * _366._m20), 1.0, 64.0 * _366._m20);
            float2 _5557 = (_5517 * _5527) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy));
            float2 _5560 = _5557 / float2(_5547);
            float _5562 = 1.0 / _5547;
            float2 _5572 = _4660._m6 + (_5557 * (1.0 - _1039._m13));
            float3 _5696 = float3(_5572, 1.0);
            float _5689 = 1.0 - _1015.sample(_1015Smplr, _5696.xy, uint(rint(_5696.z)), level(_4922.y)).w;
            float _34264;
            float _34265;
            float _34268;
            float _34270;
            float2 _34274;
            float2 _34276;
            float2 _34276_copy;
            _34276 = _5572;
            _34274 = _5572;
            _34270 = 0.0;
            _34268 = _5689;
            _34265 = _5689;
            _34264 = 0.0;
            for (int _34263 = 0; (_34263 < int(_5547)) && (_34264 < _34265); )
            {
                float2 _5596 = _34276 - _5560;
                float3 _5714 = float3(_5596, 1.0);
                _34276_copy = _34276;
                _34276 = _5596;
                _34274 = _34276_copy;
                _34270 = _34264;
                _34268 = _34265;
                _34265 = 1.0 - _1015.sample(_1015Smplr, _5714.xy, uint(rint(_5714.z)), level(_4922.y)).w;
                _34264 += _5562;
                _34263++;
                continue;
            }
            float _34267;
            float _34269;
            float _34271;
            float _34272;
            float2 _34273;
            float2 _34275;
            _34275 = _34276;
            _34273 = _34274;
            _34272 = _34264;
            _34271 = _34265;
            _34269 = _34270;
            _34267 = _34268;
            for (int _34266 = 0; _34266 < _366._m22; )
            {
                float2 _5617 = _34273 + _34275;
                float2 _5618 = _5617 * 0.5;
                float _5621 = _34269 + _34272;
                float _5622 = _5621 * 0.5;
                float3 _5732 = float3(_5618, 1.0);
                float _5725 = 1.0 - _1015.sample(_1015Smplr, _5732.xy, uint(rint(_5732.z)), level(_4922.y)).w;
                bool _5629 = _5622 < _5725;
                bool2 _37012 = bool2(_5629);
                _34275 = select(_5618, _34275, _37012);
                _34273 = select(_34273, _5618, _37012);
                _34272 = _5629 ? _34272 : _5622;
                _34271 = _5629 ? _34271 : _5725;
                _34269 = _5629 ? _5622 : _34269;
                _34267 = _5629 ? _5725 : _34267;
                _34266++;
                continue;
            }
            float _5645 = _34267 - _34269;
            _34278 = mix(_34273, _34275, float2(fast::clamp(_5645 / fast::max(_5645 - (_34271 - _34272), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_4852)
        {
            float3 _5742 = float3(_34278, 0.0);
            float4 _5743 = _1015.sample(_1015Smplr, _5742.xy, uint(rint(_5742.z)));
            float4 _35349;
            if (_366._m26 == 2)
            {
                float3 _35347;
                do
                {
                    int3 _5803 = clamp(int3(floor(((_4660._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                    int _5830 = (((((_5803.z * int(_366._m5._m3.y)) + _5803.y) * int(_366._m5._m3.x)) + _5803.x) * 2) + 1;
                    if (_1384._m0[_5830] < 3)
                    {
                        _35347 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1384._m0[_5830] < 6)
                        {
                            _35347 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1384._m0[_5830] < 9)
                            {
                                _35347 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _35347 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5752 = _35347 * (0.5 + dot(_5743.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _30630 = _5743;
                _30630.x = _5752.x;
                _30630.y = _5752.y;
                _30630.z = _5752.z;
                _35349 = _30630;
            }
            else
            {
                _35349 = _5743;
            }
            out.m_4692 = _35349;
            out.m_4692 *= _4660._m8;
            float _5849 = _4917 - _366._m17;
            float _5851 = fast::clamp(_5849 * 0.0078125, 0.0, 1.0);
            float3 _35461;
            float3 _35462;
            float3 _35467;
            if (_5851 < 1.0)
            {
                float4 _35389;
                float3 _35390;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _35390 = fast::normalize(_4660._m3);
                    _35389 = float4(_35349.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _5983 = float3(_34278, 1.0);
                    float3 _5994 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _6019 = float3(_34278, 2.0);
                    float4 _6020 = _1015.sample(_1015Smplr, _6019.xy, uint(rint(_6019.z)));
                    float3 _6025 = _6020.xyz * _1039._m10;
                    float4 _30636;
                    _30636.x = _6025.x;
                    _30636.y = _6025.y;
                    _30636.z = _6025.z;
                    float2 _6052;
                    _6052.x = _1015.calculate_clamped_lod(_1015Smplr, _34278);
                    _6052.y = _1015.calculate_unclamped_lod(_1015Smplr, _34278);
                    float _6074 = powr(1.0 + (_1039._m11 * _6020.w), 4.0);
                    _35390 = fast::normalize(float3x3(_4660._m4, _4660._m5, _4660._m3) * (((_1015.sample(_1015Smplr, _5983.xy, uint(rint(_5983.z))).xyz * 2.0) - float3(1.0)) * _5994));
                    _35389 = float4(_30636.xyz * powr((_6074 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _6074 * fast::min(1.0 / (1.0 + (_6074 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _5983.xy, uint(rint(_5983.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5994), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6074 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _5983.xy, uint(rint(_5983.z)), level(fast::max(1.0, _6052.x))).xyz * 2.0) - float3(1.0)) * _5994), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6145 = powr(fast::max(_35389.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _30651;
                _30651.x = _6145.x;
                _30651.y = _6145.y;
                _30651.z = _6145.z;
                float _6153 = fract(sin(dot(_4660._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5863 = sin(_6153);
                float _5865 = cos(_6153);
                float3 _6268 = fast::normalize(_4660._m1);
                float _6289 = 0.5 * _6268.z;
                float4 _6327 = _1473.sample(_1473Smplr, _4660._m7);
                float4 _6334 = _1473.sample(_1473Smplr, _4660._m7);
                float _6299 = fast::max(0.25, _6327.y) * (1.0 - (_6334.x * _366._m16));
                float3 _35392;
                _35392 = float3(0.0);
                for (int _35391 = 0; _35391 < _366._m27; )
                {
                    float3 _6387 = (_366._m29[_35391]._m1.xyz * _366._m29[_35391]._m1.w) * _366._m13;
                    _35392 += (powr(fast::max(mix(float3(dot(_6387, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6387, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_366._m29[_35391]._m0.z, 0.0));
                    _35391++;
                    continue;
                }
                float3 _6322 = (powr(fast::max((powr(float3(2.0) + _938.sample(_938Smplr, _6268, level(6.0)).xyz, float3(2.0)) * float3(_366._m12)) * _6299, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6289)) + (((_35392 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6299), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6289));
                float3 _35404;
                float3 _35407;
                if (_366._m23 == 0)
                {
                    int3 _6428 = clamp(int3(floor(((_4660._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                    int _6449 = ((((_6428.z * int(_366._m5._m3.y)) + _6428.y) * int(_366._m5._m3.x)) + _6428.x) * 2;
                    int _6455 = _6449 + 1;
                    float3 _35405;
                    float3 _35408;
                    _35408 = float3(0.0);
                    _35405 = float3(0.0);
                    float3 _36174;
                    float3 _36175;
                    for (int _35393 = 0; _35393 < _1384._m0[_6455]; _35408 = _36175, _35405 = _36174, _35393++)
                    {
                        int _6198 = _1384._m0[_6449] + _35393;
                        do
                        {
                            float3 _6495 = _3919._m1[_1401._m0[_6198]]._m0.xyz - _4660._m0;
                            float _6504 = fast::clamp(1.0 - (length(_6495) / _3919._m1[_1401._m0[_6198]]._m0.w), 0.0, 1.0);
                            if (_6504 <= 0.0)
                            {
                                _36175 = _35408;
                                _36174 = _35405;
                                break;
                            }
                            float3 _6518 = fast::normalize(_366._m2 * float4(_6495, 0.0)).xyz;
                            bool _6529 = _1039._m14 != 0;
                            float _6533 = dot(_6518, _35390);
                            float _35990;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _6529)
                            {
                                _35990 = abs(_6533);
                            }
                            else
                            {
                                _35990 = fast::max(0.0, _6533);
                            }
                            if ((_6504 * _35990) <= 0.0)
                            {
                                _36175 = _35408;
                                _36174 = _35405;
                                break;
                            }
                            float3 _6625 = (_3919._m1[_1401._m0[_6198]]._m1.xyz * _3919._m1[_1401._m0[_6198]]._m1.w) * _366._m13;
                            float3 _6638 = powr(fast::max(mix(float3(dot(_6625, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6625, float3(_366._m14)) * _6504, float3(0.0)), float3(2.2000000476837158203125));
                            float _36048;
                            do
                            {
                                if (_3919._m1[_1401._m0[_6198]]._m2.x < 0.0)
                                {
                                    _36048 = 1.0;
                                    break;
                                }
                                float2 _6701 = float2(int2(_3103.get_width(), _3103.get_height()));
                                float2 _6708 = _3919._m1[_1401._m0[_6198]]._m2 / _6701;
                                float3 _6718 = _4660._m0 - _3919._m1[_1401._m0[_6198]]._m0.xyz;
                                float _6730 = ((_3919._m1[_1401._m0[_6198]]._m0.w * 3.0) * (length(_6718) / _3919._m1[_1401._m0[_6198]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6752 = (_4660._m0 + ((_4660._m1 * _6730) * (1.0 - fast::max(dot(_4660._m1, fast::normalize(-_6718)), 0.0)))) - _3919._m1[_1401._m0[_6198]]._m0.xyz;
                                float _6758 = length(_6752) / _3919._m1[_1401._m0[_6198]]._m0.w;
                                float3 _6889 = abs(_6752);
                                float _6891 = _6889.x;
                                float _6893 = _6889.y;
                                bool _6894 = _6891 >= _6893;
                                bool _6902;
                                if (_6894)
                                {
                                    _6902 = _6891 >= _6889.z;
                                }
                                else
                                {
                                    _6902 = _6894;
                                }
                                int _35993;
                                if (_6902)
                                {
                                    _35993 = (_6752.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6928 = _6893 >= _6891;
                                    bool _6936;
                                    if (_6928)
                                    {
                                        _6936 = _6893 >= _6889.z;
                                    }
                                    else
                                    {
                                        _6936 = _6928;
                                    }
                                    int _35995;
                                    if (_6936)
                                    {
                                        _35995 = (_6752.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _35995 = (_6752.z > 0.0) ? 4 : 5;
                                    }
                                    _35993 = _35995;
                                }
                                float3 _35998;
                                float3 _36003;
                                if (_35993 == 0)
                                {
                                    _36003 = float3(0.0, -1.0, 0.0);
                                    _35998 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _35999;
                                    float3 _36004;
                                    if (_35993 == 1)
                                    {
                                        _36004 = float3(0.0, -1.0, 0.0);
                                        _35999 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _36000;
                                        float3 _36005;
                                        if (_35993 == 2)
                                        {
                                            _36005 = float3(0.0, 0.0, 1.0);
                                            _36000 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7000 = _35993 == 3;
                                            float3 _36001;
                                            if (_7000)
                                            {
                                                _36001 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _36001 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35993 == 4));
                                            }
                                            _36005 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7000));
                                            _36000 = _36001;
                                        }
                                        _36004 = _36005;
                                        _35999 = _36000;
                                    }
                                    _36003 = _36004;
                                    _35998 = _35999;
                                }
                                float2 _6770 = float2(0.5) / _6701;
                                float2 _6773 = _6708 + _6770;
                                float2 _6779 = (_6708 + float2(0.03125)) - _6770;
                                float _6786 = _6504 * fast::clamp(1.0 - (_4917 * 0.00048828125), 0.0, 1.0);
                                int _36008;
                                if (_6786 > 0.300000011920928955078125)
                                {
                                    _36008 = 1;
                                }
                                else
                                {
                                    _36008 = (_6786 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6799 = max(1, (_366._m18 / _36008));
                                float _36010;
                                _36010 = 0.0;
                                float _6873;
                                for (int _36009 = 0; _36009 < _6799; _36010 = _6873, _36009++)
                                {
                                    float3 _6845 = _6752 + (((_35998 * ((_5865 * _3368[_36009].x) - (_5863 * _3368[_36009].y))) - (_36003 * ((_5863 * _3368[_36009].x) + (_5865 * _3368[_36009].y)))) * _6730);
                                    float3 _7017 = abs(_6845);
                                    float _7019 = _7017.x;
                                    float _7021 = _7017.y;
                                    bool _7022 = _7019 >= _7021;
                                    bool _7030;
                                    if (_7022)
                                    {
                                        _7030 = _7019 >= _7017.z;
                                    }
                                    else
                                    {
                                        _7030 = _7022;
                                    }
                                    float _36011;
                                    float _36016;
                                    float _36021;
                                    int _36026;
                                    if (_7030)
                                    {
                                        bool _7036 = _6845.x > 0.0;
                                        float _36012;
                                        if (_7036)
                                        {
                                            _36012 = -_6845.z;
                                        }
                                        else
                                        {
                                            _36012 = _6845.z;
                                        }
                                        _36026 = _7036 ? 0 : 1;
                                        _36021 = _7019;
                                        _36016 = -_6845.y;
                                        _36011 = _36012;
                                    }
                                    else
                                    {
                                        bool _7056 = _7021 >= _7019;
                                        bool _7064;
                                        if (_7056)
                                        {
                                            _7064 = _7021 >= _7017.z;
                                        }
                                        else
                                        {
                                            _7064 = _7056;
                                        }
                                        float _36013;
                                        float _36018;
                                        float _36023;
                                        int _36028;
                                        if (_7064)
                                        {
                                            bool _7070 = _6845.y > 0.0;
                                            float _36019;
                                            if (_7070)
                                            {
                                                _36019 = _6845.z;
                                            }
                                            else
                                            {
                                                _36019 = -_6845.z;
                                            }
                                            _36028 = _7070 ? 2 : 3;
                                            _36023 = _7021;
                                            _36018 = _36019;
                                            _36013 = _6845.x;
                                        }
                                        else
                                        {
                                            bool _7088 = _6845.z > 0.0;
                                            float _36015;
                                            if (_7088)
                                            {
                                                _36015 = _6845.x;
                                            }
                                            else
                                            {
                                                _36015 = -_6845.x;
                                            }
                                            _36028 = _7088 ? 4 : 5;
                                            _36023 = _7017.z;
                                            _36018 = -_6845.y;
                                            _36013 = _36015;
                                        }
                                        _36026 = _36028;
                                        _36021 = _36023;
                                        _36016 = _36018;
                                        _36011 = _36013;
                                    }
                                    float2 _7113 = (float2(_36011, _36016) / float2(2.0 * _36021)) + float2(0.5);
                                    _7113.y = 1.0 - _7113.y;
                                    float3 _6869 = float3(fast::clamp(_6708 + (_7113 * float2(0.03125)), _6773, _6779), _6758);
                                    float _36031;
                                    do
                                    {
                                        if (_36026 == 0)
                                        {
                                            _36031 = _3103.sample_compare(_3103Smplr, _6869.xy, _6758);
                                            break;
                                        }
                                        else
                                        {
                                            if (_36026 == 1)
                                            {
                                                _36031 = _3114.sample_compare(_3114Smplr, _6869.xy, _6758);
                                                break;
                                            }
                                            else
                                            {
                                                if (_36026 == 2)
                                                {
                                                    _36031 = _3125.sample_compare(_3125Smplr, _6869.xy, _6758);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_36026 == 3)
                                                    {
                                                        _36031 = _3136.sample_compare(_3136Smplr, _6869.xy, _6758);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_36026 == 4)
                                                        {
                                                            _36031 = _3147.sample_compare(_3147Smplr, _6869.xy, _6758);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _36031 = _3154.sample_compare(_3154Smplr, _6869.xy, _6758);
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
                                    _6873 = _36010 + _36031;
                                }
                                _36048 = _36010 / float(_6799);
                                break;
                            } while(false);
                            if (_36048 <= 0.0)
                            {
                                _36175 = _35408;
                                _36174 = _35405;
                                break;
                            }
                            bool _6566 = !_6529;
                            bool _6572;
                            if (_6566)
                            {
                                _6572 = _366._m19 != 0;
                            }
                            else
                            {
                                _6572 = _6566;
                            }
                            float _36161;
                            if (_6572)
                            {
                                float _36128;
                                do
                                {
                                    float3 _7207 = fast::normalize(float3(dot(_6518, _4660._m4), dot(_6518, _4660._m5), dot(_6518, _4660._m3)));
                                    float2 _7220 = ((_7207.xy / float2(fast::max(_7207.z, 0.100000001490116119384765625))) * _5472) * _5472;
                                    float _7226 = length(_7220) / exp2(_4922.y);
                                    float _7328 = fast::clamp((_7226 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7328 <= 0.0)
                                    {
                                        _36128 = 1.0;
                                        break;
                                    }
                                    float3 _7335 = float3(_34278, 1.0);
                                    float4 _7337 = _1015.sample(_1015Smplr, _7335.xy, uint(rint(_7335.z)), level(_4922.y));
                                    float _7338 = _7337.w;
                                    float _7239 = 1.0 - _7338;
                                    float _7242 = _7328 * _7239;
                                    float _7259 = fast::clamp(ceil(((_7226 * _7242) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                    float3 _7276 = float3((_7220 * _7242) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _7239) / float3(_7259);
                                    float _36123;
                                    float3 _36126;
                                    _36126 = float3(_34278, _7338);
                                    _36123 = 0.0;
                                    int _36122 = 0;
                                    for (;;)
                                    {
                                        bool _7288 = _36122 < int(_7259);
                                        bool _7294;
                                        if (_7288)
                                        {
                                            _7294 = (_36123 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7294 = _7288;
                                        }
                                        if (_7294)
                                        {
                                            float3 _7298 = _36126 + _7276;
                                            float3 _7345 = float3(_7298.xy, 1.0);
                                            _36126 = _7298;
                                            _36123 = fast::max(_36123, _1015.sample(_1015Smplr, _7345.xy, uint(rint(_7345.z)), level(_4922.y)).w - _7298.z);
                                            _36122++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36128 = fast::clamp(1.0 - (_36123 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6579 = _36048 * _36128;
                                if (_6579 <= 0.0)
                                {
                                    _36175 = _35408;
                                    _36174 = _35405;
                                    break;
                                }
                                _36161 = _6579;
                            }
                            else
                            {
                                _36161 = _36048;
                            }
                            _36175 = _35408 + ((_6638 * _35990) * _36161);
                            _36174 = _35405 + (((_6638 * _36161) * _30651.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6518 + _4913), _35390)), _35389.w));
                            break;
                        } while(false);
                    }
                    _35407 = _35408;
                    _35404 = _35405;
                }
                else
                {
                    _35407 = float3(0.0);
                    _35404 = float3(0.0);
                }
                float3 _35403;
                float3 _35406;
                _35406 = _35407;
                _35403 = _35404;
                spvUnsafeArray<uint4, 4> _6166;
                float3 _36395;
                float3 _36396;
                for (int _35394 = 0; _35394 < _3949._m0; _35406 = _36396, _35403 = _36395, _35394++)
                {
                    _6166[0] = _3956._m1[0u];
                    _6166[1] = _3956._m1[1u];
                    _6166[2] = _3956._m1[2u];
                    _6166[3] = _3956._m1[3u];
                    if ((_6166[_35394 >> 7][(_35394 >> 5) & 3] & (1u << uint(_35394 & 31))) != 0u)
                    {
                        float3 _35957;
                        float3 _35958;
                        do
                        {
                            float3 _7421 = _3949._m1[_35394]._m0.xyz - _4660._m0;
                            float _7430 = fast::clamp(1.0 - (length(_7421) / _3949._m1[_35394]._m0.w), 0.0, 1.0);
                            if (_7430 <= 0.0)
                            {
                                _35958 = _35406;
                                _35957 = _35403;
                                break;
                            }
                            float3 _7444 = fast::normalize(_366._m2 * float4(_7421, 0.0)).xyz;
                            bool _7455 = _1039._m14 != 0;
                            float _7459 = dot(_7444, _35390);
                            float _35773;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _7455)
                            {
                                _35773 = abs(_7459);
                            }
                            else
                            {
                                _35773 = fast::max(0.0, _7459);
                            }
                            if ((_7430 * _35773) <= 0.0)
                            {
                                _35958 = _35406;
                                _35957 = _35403;
                                break;
                            }
                            float3 _7551 = (_3949._m1[_35394]._m1.xyz * _3949._m1[_35394]._m1.w) * _366._m13;
                            float3 _7564 = powr(fast::max(mix(float3(dot(_7551, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7551, float3(_366._m14)) * _7430, float3(0.0)), float3(2.2000000476837158203125));
                            float _35831;
                            do
                            {
                                if (_3949._m1[_35394]._m2.x < 0.0)
                                {
                                    _35831 = 1.0;
                                    break;
                                }
                                float2 _7627 = float2(int2(_3103.get_width(), _3103.get_height()));
                                float2 _7634 = _3949._m1[_35394]._m2 / _7627;
                                float3 _7644 = _4660._m0 - _3949._m1[_35394]._m0.xyz;
                                float _7656 = ((_3949._m1[_35394]._m0.w * 3.0) * (length(_7644) / _3949._m1[_35394]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7678 = (_4660._m0 + ((_4660._m1 * _7656) * (1.0 - fast::max(dot(_4660._m1, fast::normalize(-_7644)), 0.0)))) - _3949._m1[_35394]._m0.xyz;
                                float _7684 = length(_7678) / _3949._m1[_35394]._m0.w;
                                float3 _7815 = abs(_7678);
                                float _7817 = _7815.x;
                                float _7819 = _7815.y;
                                bool _7820 = _7817 >= _7819;
                                bool _7828;
                                if (_7820)
                                {
                                    _7828 = _7817 >= _7815.z;
                                }
                                else
                                {
                                    _7828 = _7820;
                                }
                                int _35776;
                                if (_7828)
                                {
                                    _35776 = (_7678.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7854 = _7819 >= _7817;
                                    bool _7862;
                                    if (_7854)
                                    {
                                        _7862 = _7819 >= _7815.z;
                                    }
                                    else
                                    {
                                        _7862 = _7854;
                                    }
                                    int _35778;
                                    if (_7862)
                                    {
                                        _35778 = (_7678.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _35778 = (_7678.z > 0.0) ? 4 : 5;
                                    }
                                    _35776 = _35778;
                                }
                                float3 _35781;
                                float3 _35786;
                                if (_35776 == 0)
                                {
                                    _35786 = float3(0.0, -1.0, 0.0);
                                    _35781 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _35782;
                                    float3 _35787;
                                    if (_35776 == 1)
                                    {
                                        _35787 = float3(0.0, -1.0, 0.0);
                                        _35782 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _35783;
                                        float3 _35788;
                                        if (_35776 == 2)
                                        {
                                            _35788 = float3(0.0, 0.0, 1.0);
                                            _35783 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7926 = _35776 == 3;
                                            float3 _35784;
                                            if (_7926)
                                            {
                                                _35784 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _35784 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35776 == 4));
                                            }
                                            _35788 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7926));
                                            _35783 = _35784;
                                        }
                                        _35787 = _35788;
                                        _35782 = _35783;
                                    }
                                    _35786 = _35787;
                                    _35781 = _35782;
                                }
                                float2 _7696 = float2(0.5) / _7627;
                                float2 _7699 = _7634 + _7696;
                                float2 _7705 = (_7634 + float2(0.03125)) - _7696;
                                float _7712 = _7430 * fast::clamp(1.0 - (_4917 * 0.00048828125), 0.0, 1.0);
                                int _35791;
                                if (_7712 > 0.300000011920928955078125)
                                {
                                    _35791 = 1;
                                }
                                else
                                {
                                    _35791 = (_7712 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7725 = max(1, (_366._m18 / _35791));
                                float _35793;
                                _35793 = 0.0;
                                float _7799;
                                for (int _35792 = 0; _35792 < _7725; _35793 = _7799, _35792++)
                                {
                                    float3 _7771 = _7678 + (((_35781 * ((_5865 * _3368[_35792].x) - (_5863 * _3368[_35792].y))) - (_35786 * ((_5863 * _3368[_35792].x) + (_5865 * _3368[_35792].y)))) * _7656);
                                    float3 _7943 = abs(_7771);
                                    float _7945 = _7943.x;
                                    float _7947 = _7943.y;
                                    bool _7948 = _7945 >= _7947;
                                    bool _7956;
                                    if (_7948)
                                    {
                                        _7956 = _7945 >= _7943.z;
                                    }
                                    else
                                    {
                                        _7956 = _7948;
                                    }
                                    float _35794;
                                    float _35799;
                                    float _35804;
                                    int _35809;
                                    if (_7956)
                                    {
                                        bool _7962 = _7771.x > 0.0;
                                        float _35795;
                                        if (_7962)
                                        {
                                            _35795 = -_7771.z;
                                        }
                                        else
                                        {
                                            _35795 = _7771.z;
                                        }
                                        _35809 = _7962 ? 0 : 1;
                                        _35804 = _7945;
                                        _35799 = -_7771.y;
                                        _35794 = _35795;
                                    }
                                    else
                                    {
                                        bool _7982 = _7947 >= _7945;
                                        bool _7990;
                                        if (_7982)
                                        {
                                            _7990 = _7947 >= _7943.z;
                                        }
                                        else
                                        {
                                            _7990 = _7982;
                                        }
                                        float _35796;
                                        float _35801;
                                        float _35806;
                                        int _35811;
                                        if (_7990)
                                        {
                                            bool _7996 = _7771.y > 0.0;
                                            float _35802;
                                            if (_7996)
                                            {
                                                _35802 = _7771.z;
                                            }
                                            else
                                            {
                                                _35802 = -_7771.z;
                                            }
                                            _35811 = _7996 ? 2 : 3;
                                            _35806 = _7947;
                                            _35801 = _35802;
                                            _35796 = _7771.x;
                                        }
                                        else
                                        {
                                            bool _8014 = _7771.z > 0.0;
                                            float _35798;
                                            if (_8014)
                                            {
                                                _35798 = _7771.x;
                                            }
                                            else
                                            {
                                                _35798 = -_7771.x;
                                            }
                                            _35811 = _8014 ? 4 : 5;
                                            _35806 = _7943.z;
                                            _35801 = -_7771.y;
                                            _35796 = _35798;
                                        }
                                        _35809 = _35811;
                                        _35804 = _35806;
                                        _35799 = _35801;
                                        _35794 = _35796;
                                    }
                                    float2 _8039 = (float2(_35794, _35799) / float2(2.0 * _35804)) + float2(0.5);
                                    _8039.y = 1.0 - _8039.y;
                                    float3 _7795 = float3(fast::clamp(_7634 + (_8039 * float2(0.03125)), _7699, _7705), _7684);
                                    float _35814;
                                    do
                                    {
                                        if (_35809 == 0)
                                        {
                                            _35814 = _3103.sample_compare(_3103Smplr, _7795.xy, _7684);
                                            break;
                                        }
                                        else
                                        {
                                            if (_35809 == 1)
                                            {
                                                _35814 = _3114.sample_compare(_3114Smplr, _7795.xy, _7684);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35809 == 2)
                                                {
                                                    _35814 = _3125.sample_compare(_3125Smplr, _7795.xy, _7684);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35809 == 3)
                                                    {
                                                        _35814 = _3136.sample_compare(_3136Smplr, _7795.xy, _7684);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35809 == 4)
                                                        {
                                                            _35814 = _3147.sample_compare(_3147Smplr, _7795.xy, _7684);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _35814 = _3154.sample_compare(_3154Smplr, _7795.xy, _7684);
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
                                    _7799 = _35793 + _35814;
                                }
                                _35831 = _35793 / float(_7725);
                                break;
                            } while(false);
                            if (_35831 <= 0.0)
                            {
                                _35958 = _35406;
                                _35957 = _35403;
                                break;
                            }
                            bool _7492 = !_7455;
                            bool _7498;
                            if (_7492)
                            {
                                _7498 = _366._m19 != 0;
                            }
                            else
                            {
                                _7498 = _7492;
                            }
                            float _35944;
                            if (_7498)
                            {
                                float _35911;
                                do
                                {
                                    float3 _8133 = fast::normalize(float3(dot(_7444, _4660._m4), dot(_7444, _4660._m5), dot(_7444, _4660._m3)));
                                    float2 _8146 = ((_8133.xy / float2(fast::max(_8133.z, 0.100000001490116119384765625))) * _5472) * _5472;
                                    float _8152 = length(_8146) / exp2(_4922.y);
                                    float _8254 = fast::clamp((_8152 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8254 <= 0.0)
                                    {
                                        _35911 = 1.0;
                                        break;
                                    }
                                    float3 _8261 = float3(_34278, 1.0);
                                    float4 _8263 = _1015.sample(_1015Smplr, _8261.xy, uint(rint(_8261.z)), level(_4922.y));
                                    float _8264 = _8263.w;
                                    float _8165 = 1.0 - _8264;
                                    float _8168 = _8254 * _8165;
                                    float _8185 = fast::clamp(ceil(((_8152 * _8168) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                    float3 _8202 = float3((_8146 * _8168) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _8165) / float3(_8185);
                                    float _35906;
                                    float3 _35909;
                                    _35909 = float3(_34278, _8264);
                                    _35906 = 0.0;
                                    int _35905 = 0;
                                    for (;;)
                                    {
                                        bool _8214 = _35905 < int(_8185);
                                        bool _8220;
                                        if (_8214)
                                        {
                                            _8220 = (_35906 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8220 = _8214;
                                        }
                                        if (_8220)
                                        {
                                            float3 _8224 = _35909 + _8202;
                                            float3 _8271 = float3(_8224.xy, 1.0);
                                            _35909 = _8224;
                                            _35906 = fast::max(_35906, _1015.sample(_1015Smplr, _8271.xy, uint(rint(_8271.z)), level(_4922.y)).w - _8224.z);
                                            _35905++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _35911 = fast::clamp(1.0 - (_35906 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7505 = _35831 * _35911;
                                if (_7505 <= 0.0)
                                {
                                    _35958 = _35406;
                                    _35957 = _35403;
                                    break;
                                }
                                _35944 = _7505;
                            }
                            else
                            {
                                _35944 = _35831;
                            }
                            _35958 = _35406 + ((_7564 * _35773) * _35944);
                            _35957 = _35403 + (((_7564 * _35944) * _30651.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7444 + _4913), _35390)), _35389.w));
                            break;
                        } while(false);
                        _36396 = _35958;
                        _36395 = _35957;
                    }
                    else
                    {
                        _36396 = _35406;
                        _36395 = _35403;
                    }
                }
                float3 _35457;
                do
                {
                    float4 _8394 = _1458.sample(_1458Smplr, _4660._m7);
                    float3 _8402 = ((_8394.xyz * 2.0) - float3(1.0)) * _366._m15;
                    float _8320 = length(_8402);
                    if (_8320 == 0.0)
                    {
                        _35457 = _35406;
                        break;
                    }
                    float _8346 = _8320 * ((dot(_4660._m3, fast::normalize(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz) * _8402)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8346 == 0.0)
                    {
                        _35457 = _35406;
                        break;
                    }
                    float3 _8362 = (_4660._m0 * 0.0500000007450580596923828125) + float3(float(_366._m11) * 0.0005000000237487256526947021484375);
                    float3 _8417 = floor(_8362);
                    float3 _8420 = _8362 - _8417;
                    float3 _8428 = (_8420 * _8420) * (float3(3.0) - (_8420 * 2.0));
                    float3 _8502 = fract(_8417 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8511 = _8502 + float3(dot(_8502, _8502.yxz + float3(19.1900005340576171875)));
                    float _8513 = _8511.x;
                    float _8515 = _8511.y;
                    float _8518 = _8511.z;
                    float3 _8545 = fract((_8417 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8554 = _8545 + float3(dot(_8545, _8545.yxz + float3(19.1900005340576171875)));
                    float _8556 = _8554.x;
                    float _8558 = _8554.y;
                    float _8561 = _8554.z;
                    float _8442 = _8428.x;
                    float3 _8588 = fract((_8417 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8597 = _8588 + float3(dot(_8588, _8588.yxz + float3(19.1900005340576171875)));
                    float _8599 = _8597.x;
                    float _8601 = _8597.y;
                    float _8604 = _8597.z;
                    float3 _8631 = fract((_8417 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8640 = _8631 + float3(dot(_8631, _8631.yxz + float3(19.1900005340576171875)));
                    float _8642 = _8640.x;
                    float _8644 = _8640.y;
                    float _8647 = _8640.z;
                    float _8460 = _8428.z;
                    float3 _8674 = fract((_8417 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8683 = _8674 + float3(dot(_8674, _8674.yxz + float3(19.1900005340576171875)));
                    float _8685 = _8683.x;
                    float _8687 = _8683.y;
                    float _8690 = _8683.z;
                    float3 _8717 = fract((_8417 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8726 = _8717 + float3(dot(_8717, _8717.yxz + float3(19.1900005340576171875)));
                    float _8728 = _8726.x;
                    float _8730 = _8726.y;
                    float _8733 = _8726.z;
                    float3 _8760 = fract((_8417 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8769 = _8760 + float3(dot(_8760, _8760.yxz + float3(19.1900005340576171875)));
                    float _8771 = _8769.x;
                    float _8773 = _8769.y;
                    float _8776 = _8769.z;
                    float3 _8803 = fract((_8417 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8812 = _8803 + float3(dot(_8803, _8803.yxz + float3(19.1900005340576171875)));
                    float _8814 = _8812.x;
                    float _8816 = _8812.y;
                    float _8819 = _8812.z;
                    float _8497 = mix(mix(mix(dot(_8420, float3(-1.0) + (fract(float3((_8513 + _8515) * _8518, (_8513 + _8518) * _8515, (_8515 + _8518) * _8513)) * 2.0)), dot(_8420 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8556 + _8558) * _8561, (_8556 + _8561) * _8558, (_8558 + _8561) * _8556)) * 2.0)), _8442), mix(dot(_8420 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8599 + _8601) * _8604, (_8599 + _8604) * _8601, (_8601 + _8604) * _8599)) * 2.0)), dot(_8420 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8642 + _8644) * _8647, (_8642 + _8647) * _8644, (_8644 + _8647) * _8642)) * 2.0)), _8442), _8460), mix(mix(dot(_8420 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8685 + _8687) * _8690, (_8685 + _8690) * _8687, (_8687 + _8690) * _8685)) * 2.0)), dot(_8420 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8728 + _8730) * _8733, (_8728 + _8733) * _8730, (_8730 + _8733) * _8728)) * 2.0)), _8442), mix(dot(_8420 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8771 + _8773) * _8776, (_8771 + _8776) * _8773, (_8773 + _8776) * _8771)) * 2.0)), dot(_8420 - float3(1.0), float3(-1.0) + (fract(float3((_8814 + _8816) * _8819, (_8814 + _8819) * _8816, (_8816 + _8819) * _8814)) * 2.0)), _8442), _8460), _8428.y);
                    _35457 = _35406 + fast::max(float3(0.0), ((_6322 + _35406) * _8346) * fast::clamp(powr(1.019999980926513671875 - abs(_8497), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8869 = (_1039._m7 & 112) != int(0u);
                bool _8873 = (_1039._m7 & 8) != int(0u);
                bool _8876 = _1039._m14 != 0;
                float _9014 = 1.0 - fast::clamp(_5849 * 0.001953125, 0.0, 1.0);
                float3 _35459;
                float3 _35460;
                _35460 = _35457;
                _35459 = _35403;
                float3 _36409;
                float3 _36410;
                float _36573;
                float _35648;
                for (int _35458 = 0; _35458 < _366._m27; _35648 = _36573, _35460 = _36410, _35459 = _36409, _35458++)
                {
                    float3 _8898 = fast::normalize(_366._m2 * float4(_366._m29[_35458]._m0.xyz, 0.0)).xyz;
                    float _8902 = dot(_8898, _35390);
                    float _35616;
                    if ((_8869 || _8873) || _8876)
                    {
                        _35616 = abs(_8902);
                    }
                    else
                    {
                        _35616 = fast::max(0.0, _8902);
                    }
                    if (_35616 <= 0.0)
                    {
                        _36573 = _35648;
                        _36410 = _35460;
                        _36409 = _35459;
                        continue;
                    }
                    float _35665;
                    if (_366._m29[_35458]._m5 > 0.0)
                    {
                        float _9058 = mix(1.0, _2547.sample(_2547Smplr, (((_4660._m0.xy + (_366._m41.xy * (_366._m41.z - _4660._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_35458]._m5 * fast::clamp(1.0 - ((_4660._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                        if (_9058 <= 0.0)
                        {
                            _36573 = _35648;
                            _36410 = _35460;
                            _36409 = _35459;
                            continue;
                        }
                        _35665 = _9058;
                    }
                    else
                    {
                        _35665 = 1.0;
                    }
                    float _35643;
                    do
                    {
                        if (_366._m29[_35458]._m3 == 0)
                        {
                            _35643 = 1.0;
                            break;
                        }
                        float2 _9110 = float2(1.0) / float2(int3(_2663.get_width(), _2663.get_height(), _2663.get_array_size()).xy);
                        bool _35635;
                        float _35644;
                        int _35619 = 0;
                        for (;;)
                        {
                            if (_35619 < _366._m29[_35458]._m3)
                            {
                                int _9193 = _35619 / 4;
                                int _9195 = spvSMod(_35619, 4);
                                float4 _9211 = _366._m29[_35458]._m7[_35619] * float4(_4660._m0 + (_6268 * _366._m29[_35458]._m2[_9193][_9195]), 1.0);
                                float _9214 = _9211.x * 0.5;
                                float _9215 = _9214 + 0.5;
                                float _9218 = _9211.y * 0.5;
                                float _9219 = 0.5 - _9218;
                                float _9221 = _9211.z;
                                float3 _9222 = float3(_9215, _9219, _9221);
                                float _9238 = _9110.x * 2.0;
                                float _9239 = fast::min(fast::min(_9215, _9219), fast::min(0.5 - _9214, _9218 + 0.5)) - _9238;
                                if ((isunordered(_9239, 0.0) || _9239 < 0.0))
                                {
                                    _35619++;
                                    continue;
                                }
                                float _9287 = float(_366._m29[_35458]._m4 + _35619);
                                int _35620;
                                float _35621;
                                _35621 = 0.0;
                                _35620 = -1;
                                float _35642;
                                for (; _35620 <= 1; _35621 = _35642, _35620++)
                                {
                                    _35642 = _35621;
                                    for (int _35640 = -1; _35640 <= 1; )
                                    {
                                        float4 _9314 = float4(_9222.xy + (float2(float(_35620), float(_35640)) * _9110), _9287, _9221);
                                        _35642 += _2663.sample_compare(_2663Smplr, _9314.xy, uint(rint(_9314.z)), _9221);
                                        _35640++;
                                        continue;
                                    }
                                }
                                float _9328 = _35621 * 0.111111111938953399658203125;
                                int _9259 = _35619 + 1;
                                bool _9265 = _366._m29[_35458]._m6 > 0.0;
                                float _35622;
                                if ((_9259 == _366._m29[_35458]._m3) && _9265)
                                {
                                    _35622 = mix(1.0, _9328, fast::clamp(_9239 / _366._m29[_35458]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _35622 = _9328;
                                }
                                float _9135 = _9239 * 10.0;
                                bool _9137 = _9135 < 1.0;
                                bool _9144;
                                if (_9137)
                                {
                                    _9144 = _9259 < _366._m29[_35458]._m3;
                                }
                                else
                                {
                                    _9144 = _9137;
                                }
                                float _35632;
                                if (_9144)
                                {
                                    float4 _9353 = _366._m29[_35458]._m7[_9259] * float4(_4660._m0 + (_6268 * _366._m29[_35458]._m2[_9259 / 4][spvSMod(_9259, 4)]), 1.0);
                                    float _9356 = _9353.x * 0.5;
                                    float _9357 = _9356 + 0.5;
                                    float _9360 = _9353.y * 0.5;
                                    float _9361 = 0.5 - _9360;
                                    float _9363 = _9353.z;
                                    float3 _9364 = float3(_9357, _9361, _9363);
                                    float _9381 = fast::min(fast::min(_9357, _9361), fast::min(0.5 - _9356, _9360 + 0.5)) - _9238;
                                    float _35633;
                                    if (_9381 >= 0.0)
                                    {
                                        float _9429 = float(_366._m29[_35458]._m4 + _9259);
                                        int _35627;
                                        float _35628;
                                        _35628 = 0.0;
                                        _35627 = -1;
                                        float _35639;
                                        for (; _35627 <= 1; _35628 = _35639, _35627++)
                                        {
                                            _35639 = _35628;
                                            for (int _35637 = -1; _35637 <= 1; )
                                            {
                                                float4 _9456 = float4(_9364.xy + (float2(float(_35627), float(_35637)) * _9110), _9429, _9363);
                                                _35639 += _2663.sample_compare(_2663Smplr, _9456.xy, uint(rint(_9456.z)), _9363);
                                                _35637++;
                                                continue;
                                            }
                                        }
                                        float _9470 = _35628 * 0.111111111938953399658203125;
                                        float _35629;
                                        if (((_35619 + 2) == _366._m29[_35458]._m3) && _9265)
                                        {
                                            _35629 = mix(1.0, _9470, fast::clamp(_9381 / _366._m29[_35458]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _35629 = _9470;
                                        }
                                        _35633 = mix(_35629, _35622, _9135);
                                    }
                                    else
                                    {
                                        float _35634;
                                        if (_9265)
                                        {
                                            _35634 = mix(1.0, _35622, _9135);
                                        }
                                        else
                                        {
                                            _35634 = _35622;
                                        }
                                        _35633 = _35634;
                                    }
                                    _35632 = _35633;
                                }
                                else
                                {
                                    _35632 = _35622;
                                }
                                _35644 = _35632;
                                _35635 = true;
                                break;
                            }
                            else
                            {
                                _35644 = _35648;
                                _35635 = false;
                                break;
                            }
                        }
                        if (_35635)
                        {
                            _35643 = _35644;
                            break;
                        }
                        _35643 = 1.0;
                        break;
                    } while(false);
                    float _8944 = _35665 * _35643;
                    if (_8944 <= 0.0)
                    {
                        _36573 = _35643;
                        _36410 = _35460;
                        _36409 = _35459;
                        continue;
                    }
                    bool _8950 = !_8876;
                    bool _8956;
                    if (_8950)
                    {
                        _8956 = _366._m19 != 0;
                    }
                    else
                    {
                        _8956 = _8950;
                    }
                    bool _8962;
                    if (_8956)
                    {
                        _8962 = _5472 != 0.0;
                    }
                    else
                    {
                        _8962 = _8956;
                    }
                    float _35763;
                    if (_8962 && (_9014 > 0.0))
                    {
                        float _35718;
                        do
                        {
                            float3 _9508 = fast::normalize(float3(dot(_8898, _4660._m4), dot(_8898, _4660._m5), dot(_8898, _4660._m3)));
                            float2 _9521 = ((_9508.xy / float2(fast::max(_9508.z, 0.100000001490116119384765625))) * _5472) * _5472;
                            float _9527 = length(_9521) / exp2(_4922.y);
                            float _9629 = fast::clamp((_9527 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9629 <= 0.0)
                            {
                                _35718 = 1.0;
                                break;
                            }
                            float3 _9636 = float3(_34278, 1.0);
                            float4 _9638 = _1015.sample(_1015Smplr, _9636.xy, uint(rint(_9636.z)), level(_4922.y));
                            float _9639 = _9638.w;
                            float _9540 = 1.0 - _9639;
                            float _9543 = _9629 * _9540;
                            float _9560 = fast::clamp(ceil(((_9527 * _9543) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                            float3 _9577 = float3((_9521 * _9543) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _9540) / float3(_9560);
                            float _35713;
                            float3 _35716;
                            _35716 = float3(_34278, _9639);
                            _35713 = 0.0;
                            int _35712 = 0;
                            for (;;)
                            {
                                bool _9589 = _35712 < int(_9560);
                                bool _9595;
                                if (_9589)
                                {
                                    _9595 = (_35713 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9595 = _9589;
                                }
                                if (_9595)
                                {
                                    float3 _9599 = _35716 + _9577;
                                    float3 _9646 = float3(_9599.xy, 1.0);
                                    _35716 = _9599;
                                    _35713 = fast::max(_35713, _1015.sample(_1015Smplr, _9646.xy, uint(rint(_9646.z)), level(_4922.y)).w - _9599.z);
                                    _35712++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _35718 = fast::clamp(1.0 - (_35713 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8974 = _8944 * mix(1.0, _35718, _9014);
                        if (_8974 <= 0.0)
                        {
                            _36573 = _35643;
                            _36410 = _35460;
                            _36409 = _35459;
                            continue;
                        }
                        _35763 = _8974;
                    }
                    else
                    {
                        _35763 = _8944;
                    }
                    float3 _9669 = (_366._m29[_35458]._m1.xyz * _366._m29[_35458]._m1.w) * _366._m13;
                    float3 _9682 = powr(fast::max(mix(float3(dot(_9669, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9669, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _36573 = _35643;
                    _36410 = _35460 + ((_9682 * _35616) * _35763);
                    _36409 = _35459 + (((_9682 * _35763) * _30651.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8898 + _4913), _35390)), _35389.w));
                }
                _35467 = _35459;
                _35462 = _35460;
                _35461 = _6322;
            }
            else
            {
                _35467 = float3(0.0);
                _35462 = float3(0.0);
                _35461 = float3(0.0);
            }
            float3 _35476;
            float3 _35477;
            float3 _35478;
            if (_5851 > 0.0)
            {
                float3 _5889 = float3(_5851);
                bool _9734;
                if (_4852)
                {
                    _9734 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _9734 = _4852;
                }
                float3 _9737 = fast::normalize(_4660._m1);
                float3 _35464;
                _35464 = float3(0.0);
                float3 _36411;
                for (int _35463 = 0; _35463 < _366._m27; _35464 = _36411, _35463++)
                {
                    float _9750 = dot(_366._m29[_35463]._m0.xyz, _9737);
                    float _35594;
                    if (_9734)
                    {
                        _35594 = fast::max(0.0, _9750);
                    }
                    else
                    {
                        _35594 = abs(_9750);
                    }
                    if (_35594 <= 0.0)
                    {
                        _36411 = _35464;
                        continue;
                    }
                    float _35596;
                    if (_366._m29[_35463]._m5 > 0.0)
                    {
                        _35596 = mix(1.0, _2547.sample(_2547Smplr, (((_4660._m0.xy + (_366._m41.xy * (_366._m41.z - _4660._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_35463]._m5 * fast::clamp(1.0 - ((_4660._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _35596 = 1.0;
                    }
                    float _35609;
                    if (_35596 > 0.0)
                    {
                        float _35599;
                        do
                        {
                            int _9866 = _366._m29[_35463]._m3 - 1;
                            if (_9866 < 0)
                            {
                                _35599 = 1.0;
                                break;
                            }
                            float4 _9947 = _366._m29[_35463]._m7[_9866] * float4(_4660._m0 + (_9737 * _366._m29[_35463]._m2[_9866 / 4][spvSMod(_9866, 4)]), 1.0);
                            float _9950 = _9947.x * 0.5;
                            float _9951 = _9950 + 0.5;
                            float _9954 = _9947.y * 0.5;
                            float _9955 = 0.5 - _9954;
                            float _9957 = _9947.z;
                            float _9975 = fast::min(fast::min(_9951, _9955), fast::min(0.5 - _9950, _9954 + 0.5)) - ((float2(1.0) / float2(int3(_2663.get_width(), _2663.get_height(), _2663.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9975, 0.0) || _9975 < 0.0))
                            {
                                _35599 = 1.0;
                                break;
                            }
                            float4 _9902 = float4(_9951, _9955, float(_366._m29[_35463]._m4 + _9866), _9957);
                            float _9904 = _2663.sample_compare(_2663Smplr, _9902.xy, uint(rint(_9902.z)), _9957);
                            float _35598;
                            if (_366._m29[_35463]._m6 > 0.0)
                            {
                                _35598 = mix(1.0, _9904, fast::clamp(_9975 / _366._m29[_35463]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _35598 = _9904;
                            }
                            _35599 = _35598;
                            break;
                        } while(false);
                        _35609 = _35596 * _35599;
                    }
                    else
                    {
                        _35609 = _35596;
                    }
                    float3 _9997 = (_366._m29[_35463]._m1.xyz * _366._m29[_35463]._m1.w) * _366._m13;
                    _36411 = _35464 + ((powr(fast::max(mix(float3(dot(_9997, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9997, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _35594) * _35609);
                }
                _35478 = mix(_35461, _4660._m9, _5889);
                _35477 = mix(_35462, _4660._m10 + _35464, _5889);
                _35476 = _35467 * (1.0 - _5851);
            }
            else
            {
                _35478 = _35461;
                _35477 = _35462;
                _35476 = _35467;
            }
            float3 _4978 = _35478 + _35477;
            float4 _4980 = out.m_4692;
            float3 _10031 = powr(fast::max((powr(fast::max(_4980.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _4978) + _35476, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_4692.x = _10031.x;
            out.m_4692.y = _10031.y;
            out.m_4692.z = _10031.z;
            float _10039 = _366._m6.w * _366._m34;
            float3 _10113 = transpose(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz)) * _366._m2[3].xyz;
            float3 _10114 = -_10113;
            float _10066 = _10114.z;
            float _10070 = fast::min(_10066, _4660._m0.z);
            float _10074 = fast::max(_10066, _4660._m0.z);
            float _10077 = _10074 - _10070;
            float _35525;
            if (_10077 > 1.0)
            {
                _35525 = ((fast::min(_10074, _366._m35) - fast::min(_10070, _366._m35)) + (_366._m37 * (exp((-fast::max(fast::max(_10070, _366._m35) - _366._m35, 0.0)) / _366._m37) - exp((-fast::max(fast::max(_10074, _366._m35) - _366._m35, 0.0)) / _366._m37)))) / _10077;
            }
            else
            {
                _35525 = exp((-fast::max((0.5 * (_10070 + _10074)) - _366._m35, 0.0)) / _366._m37);
            }
            float _10053 = _10039 * smoothstep(_366._m7.x, fast::max(_366._m7.y, _366._m7.x + 1.0), _4917 * mix(_35525, 1.0, _366._m36));
            float4 _5001 = out.m_4692;
            float3 _5007 = float3(_10053);
            float3 _5008 = mix(_5001.xyz, _366._m6.xyz, _5007);
            out.m_4692.x = _5008.x;
            out.m_4692.y = _5008.y;
            out.m_4692.z = _5008.z;
            float _35530;
            do
            {
                if (_366._m6.w <= 0.0)
                {
                    _35530 = 0.0;
                    break;
                }
                float _35526;
                do
                {
                    if (_366._m28.y <= 0.0)
                    {
                        _35526 = 0.0;
                        break;
                    }
                    _35526 = smoothstep(_366._m28.x, fast::max(_366._m28.y, _366._m28.x + 1.0), distance(_10114, _4660._m0));
                    break;
                } while(false);
                float _35529;
                do
                {
                    if (_366._m7.w <= 0.0)
                    {
                        _35529 = 0.0;
                        break;
                    }
                    float _35528;
                    _35528 = 0.0;
                    for (int _35527 = 0; _35527 < 16; )
                    {
                        float2 _10281 = mix(_10114.xy, _4660._m0.xy, float2((float(_35527) + 0.5) * 0.0625));
                        float2 _10292 = fast::min(_10281 - _366._m8.xy, _366._m8.zw - _10281);
                        _35528 += (1.0 - smoothstep(0.0, _366._m7.w, fast::min(_10292.x, _10292.y)));
                        _35527++;
                        continue;
                    }
                    _35529 = 1.0 - exp(-(((_35528 * 0.375) * distance(_10114.xy, _4660._m0.xy)) / _366._m7.w));
                    break;
                } while(false);
                _35530 = _366._m6.w * fast::max(_35526, _35529);
                break;
            } while(false);
            bool _5021 = _35530 > 0.0;
            if (_5021)
            {
                float4 _5024 = out.m_4692;
                float3 _10332 = fast::normalize(_4660._m0 + _10113);
                float4 _10366 = _938.sample(_938Smplr, float3(-_10332.x, _10332.yz));
                float _10389 = fast::max(dot(_10332, _366._m31.xyz), 0.0);
                float _10393 = 1.0 - abs(_10332.z);
                float _35532;
                do
                {
                    if (_366._m7.z <= 0.0)
                    {
                        _35532 = 0.0;
                        break;
                    }
                    float3 _10448 = fast::normalize(_10332);
                    float _10450 = _10448.z;
                    float _35531;
                    if (_10450 > 0.0)
                    {
                        _35531 = fast::clamp((fast::max(_366._m35 - _10066, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_10066, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_10450 * _366._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _35531 = 1.0;
                    }
                    _35532 = (_10039 * (1.0 - smoothstep(0.0, _366._m7.z, _10450))) * mix(_35531, 1.0, _366._m36);
                    break;
                } while(false);
                float3 _5032 = mix(_5024.xyz, mix((_10366.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_10389 * _10389) * _10389) * _10389) * _10393) * _10393) + (0.5 * powr(_10389, 64.0)))), _366._m6.xyz, float3(fast::max(_35532, _366._m6.w * _366._m30.w))), float3(_35530));
                out.m_4692.x = _5032.x;
                out.m_4692.y = _5032.y;
                out.m_4692.z = _5032.z;
            }
            if (_1039._m32 != 0)
            {
                do
                {
                    float _10549 = (1.0 - _10053) * (1.0 - _35530);
                    for (int _35533 = 0; _35533 < 2; _35533++)
                    {
                        if ((_1039._m32 & (1 << _35533)) == 0)
                        {
                            continue;
                        }
                        float4 _10572 = _4657.sample(_4657Smplr, (_4660._m6 * _1039._m33[_35533].xy));
                        float _35591;
                        if (_1039._m33[_35533].w > 0.0)
                        {
                            _35591 = 1.0 - smoothstep(_1039._m33[_35533].z, _1039._m33[_35533].w, _4917);
                        }
                        else
                        {
                            _35591 = 1.0;
                        }
                        float4 _10598 = out.m_4692;
                        float3 _10600 = _10598.xyz * (float3(1.0) - ((_10572.xyz * _4660._m8.xyz) * (_10549 * _35591)));
                        out.m_4692.x = _10600.x;
                        out.m_4692.y = _10600.y;
                        out.m_4692.z = _10600.z;
                    }
                    if ((_1039._m32 & 4) == 0)
                    {
                        break;
                    }
                    bool _10619 = _1039._m25 > 0.0;
                    bool _10627;
                    if (_10619)
                    {
                        _10627 = _4917 >= _1039._m25;
                    }
                    else
                    {
                        _10627 = _10619;
                    }
                    if (_10627)
                    {
                        break;
                    }
                    float2 _10822 = float2(_4660._m0.x - _1039._m28, _1039._m29 - _4660._m0.y) * _1039._m30;
                    float2 _10826 = fast::clamp(_10822, float2(0.0), float2(1.0));
                    float4 _10829 = _1198.sample(_1198Smplr, _10826);
                    float2 _10831 = _4660._m0.xy * 1.7000000476837158203125;
                    float2 _11380 = fract(_10831);
                    int2 _11383 = int2(floor(_10831));
                    float2 _11391 = (_11380 * _11380) * (float2(3.0) - (_11380 * 2.0));
                    uint2 _11436 = (uint2(_11383) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11438 = _11436.y;
                    uint _11442 = _11436.x + (_11438 * 1664525u);
                    uint2 _36838 = uint2(_11442, _11438 + (_11442 * 1664525u));
                    uint2 _11455 = _36838 ^ (_36838 >> uint2(16u));
                    uint _11457 = _11455.y;
                    uint _11461 = _11455.x + (_11457 * 1664525u);
                    uint2 _36839 = uint2(_11461, _11457 + (_11461 * 1664525u));
                    uint2 _11474 = _36839 ^ (_36839 >> uint2(16u));
                    uint2 _11488 = (uint2(_11383 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11490 = _11488.y;
                    uint _11494 = _11488.x + (_11490 * 1664525u);
                    uint2 _36840 = uint2(_11494, _11490 + (_11494 * 1664525u));
                    uint2 _11507 = _36840 ^ (_36840 >> uint2(16u));
                    uint _11509 = _11507.y;
                    uint _11513 = _11507.x + (_11509 * 1664525u);
                    uint2 _36841 = uint2(_11513, _11509 + (_11513 * 1664525u));
                    uint2 _11526 = _36841 ^ (_36841 >> uint2(16u));
                    uint2 _11540 = (uint2(_11383 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11542 = _11540.y;
                    uint _11546 = _11540.x + (_11542 * 1664525u);
                    uint2 _36842 = uint2(_11546, _11542 + (_11546 * 1664525u));
                    uint2 _11559 = _36842 ^ (_36842 >> uint2(16u));
                    uint _11561 = _11559.y;
                    uint _11565 = _11559.x + (_11561 * 1664525u);
                    uint2 _36843 = uint2(_11565, _11561 + (_11565 * 1664525u));
                    uint2 _11578 = _36843 ^ (_36843 >> uint2(16u));
                    uint2 _11592 = (uint2(_11383 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11594 = _11592.y;
                    uint _11598 = _11592.x + (_11594 * 1664525u);
                    uint2 _36844 = uint2(_11598, _11594 + (_11598 * 1664525u));
                    uint2 _11611 = _36844 ^ (_36844 >> uint2(16u));
                    uint _11613 = _11611.y;
                    uint _11617 = _11611.x + (_11613 * 1664525u);
                    uint2 _36845 = uint2(_11617, _11613 + (_11617 * 1664525u));
                    uint2 _11630 = _36845 ^ (_36845 >> uint2(16u));
                    float _11418 = _11391.x;
                    float2 _10838 = (_4660._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _11650 = fract(_10838);
                    int2 _11653 = int2(floor(_10838));
                    float2 _11661 = (_11650 * _11650) * (float2(3.0) - (_11650 * 2.0));
                    uint2 _11706 = (uint2(_11653) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11708 = _11706.y;
                    uint _11712 = _11706.x + (_11708 * 1664525u);
                    uint2 _36846 = uint2(_11712, _11708 + (_11712 * 1664525u));
                    uint2 _11725 = _36846 ^ (_36846 >> uint2(16u));
                    uint _11727 = _11725.y;
                    uint _11731 = _11725.x + (_11727 * 1664525u);
                    uint2 _36847 = uint2(_11731, _11727 + (_11731 * 1664525u));
                    uint2 _11744 = _36847 ^ (_36847 >> uint2(16u));
                    uint2 _11758 = (uint2(_11653 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11760 = _11758.y;
                    uint _11764 = _11758.x + (_11760 * 1664525u);
                    uint2 _36848 = uint2(_11764, _11760 + (_11764 * 1664525u));
                    uint2 _11777 = _36848 ^ (_36848 >> uint2(16u));
                    uint _11779 = _11777.y;
                    uint _11783 = _11777.x + (_11779 * 1664525u);
                    uint2 _36849 = uint2(_11783, _11779 + (_11783 * 1664525u));
                    uint2 _11796 = _36849 ^ (_36849 >> uint2(16u));
                    uint2 _11810 = (uint2(_11653 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11812 = _11810.y;
                    uint _11816 = _11810.x + (_11812 * 1664525u);
                    uint2 _36850 = uint2(_11816, _11812 + (_11816 * 1664525u));
                    uint2 _11829 = _36850 ^ (_36850 >> uint2(16u));
                    uint _11831 = _11829.y;
                    uint _11835 = _11829.x + (_11831 * 1664525u);
                    uint2 _36851 = uint2(_11835, _11831 + (_11835 * 1664525u));
                    uint2 _11848 = _36851 ^ (_36851 >> uint2(16u));
                    uint2 _11862 = (uint2(_11653 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11864 = _11862.y;
                    uint _11868 = _11862.x + (_11864 * 1664525u);
                    uint2 _36852 = uint2(_11868, _11864 + (_11868 * 1664525u));
                    uint2 _11881 = _36852 ^ (_36852 >> uint2(16u));
                    uint _11883 = _11881.y;
                    uint _11887 = _11881.x + (_11883 * 1664525u);
                    uint2 _36853 = uint2(_11887, _11883 + (_11887 * 1664525u));
                    uint2 _11900 = _36853 ^ (_36853 >> uint2(16u));
                    float _11688 = _11661.x;
                    float _10847 = ((_10829.z * 255.0) - 128.0) * 0.25;
                    float _10850 = _10847 + (((mix(mix(float((_11474.x ^ _11474.y) >> 8u) * 5.9604644775390625e-08, float((_11526.x ^ _11526.y) >> 8u) * 5.9604644775390625e-08, _11418), mix(float((_11578.x ^ _11578.y) >> 8u) * 5.9604644775390625e-08, float((_11630.x ^ _11630.y) >> 8u) * 5.9604644775390625e-08, _11418), _11391.y) - 0.5) * 0.5) + ((mix(mix(float((_11744.x ^ _11744.y) >> 8u) * 5.9604644775390625e-08, float((_11796.x ^ _11796.y) >> 8u) * 5.9604644775390625e-08, _11688), mix(float((_11848.x ^ _11848.y) >> 8u) * 5.9604644775390625e-08, float((_11900.x ^ _11900.y) >> 8u) * 5.9604644775390625e-08, _11688), _11661.y) - 0.5) * 0.89999997615814208984375));
                    float _10853 = fast::max(fwidth(_10850), 0.0199999995529651641845703125);
                    float _10857 = _10829.x * 15.9375;
                    float _10862 = smoothstep(-_10853, _10853, _10850);
                    float2 _10866 = (_4660._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _11920 = fract(_10866);
                    int2 _11923 = int2(floor(_10866));
                    float2 _11931 = (_11920 * _11920) * (float2(3.0) - (_11920 * 2.0));
                    uint2 _11976 = (uint2(_11923) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11978 = _11976.y;
                    uint _11982 = _11976.x + (_11978 * 1664525u);
                    uint2 _36854 = uint2(_11982, _11978 + (_11982 * 1664525u));
                    uint2 _11995 = _36854 ^ (_36854 >> uint2(16u));
                    uint _11997 = _11995.y;
                    uint _12001 = _11995.x + (_11997 * 1664525u);
                    uint2 _36855 = uint2(_12001, _11997 + (_12001 * 1664525u));
                    uint2 _12014 = _36855 ^ (_36855 >> uint2(16u));
                    uint2 _12028 = (uint2(_11923 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12030 = _12028.y;
                    uint _12034 = _12028.x + (_12030 * 1664525u);
                    uint2 _36856 = uint2(_12034, _12030 + (_12034 * 1664525u));
                    uint2 _12047 = _36856 ^ (_36856 >> uint2(16u));
                    uint _12049 = _12047.y;
                    uint _12053 = _12047.x + (_12049 * 1664525u);
                    uint2 _36857 = uint2(_12053, _12049 + (_12053 * 1664525u));
                    uint2 _12066 = _36857 ^ (_36857 >> uint2(16u));
                    uint2 _12080 = (uint2(_11923 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12082 = _12080.y;
                    uint _12086 = _12080.x + (_12082 * 1664525u);
                    uint2 _36858 = uint2(_12086, _12082 + (_12086 * 1664525u));
                    uint2 _12099 = _36858 ^ (_36858 >> uint2(16u));
                    uint _12101 = _12099.y;
                    uint _12105 = _12099.x + (_12101 * 1664525u);
                    uint2 _36859 = uint2(_12105, _12101 + (_12105 * 1664525u));
                    uint2 _12118 = _36859 ^ (_36859 >> uint2(16u));
                    uint2 _12132 = (uint2(_11923 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12134 = _12132.y;
                    uint _12138 = _12132.x + (_12134 * 1664525u);
                    uint2 _36860 = uint2(_12138, _12134 + (_12138 * 1664525u));
                    uint2 _12151 = _36860 ^ (_36860 >> uint2(16u));
                    uint _12153 = _12151.y;
                    uint _12157 = _12151.x + (_12153 * 1664525u);
                    uint2 _36861 = uint2(_12157, _12153 + (_12157 * 1664525u));
                    uint2 _12170 = _36861 ^ (_36861 >> uint2(16u));
                    float _11958 = _11931.x;
                    float _11967 = mix(mix(float((_12014.x ^ _12014.y) >> 8u) * 5.9604644775390625e-08, float((_12066.x ^ _12066.y) >> 8u) * 5.9604644775390625e-08, _11958), mix(float((_12118.x ^ _12118.y) >> 8u) * 5.9604644775390625e-08, float((_12170.x ^ _12170.y) >> 8u) * 5.9604644775390625e-08, _11958), _11931.y);
                    float2 _10882 = (_4660._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _12190 = fract(_10882);
                    int2 _12193 = int2(floor(_10882));
                    float2 _12201 = (_12190 * _12190) * (float2(3.0) - (_12190 * 2.0));
                    uint2 _12246 = (uint2(_12193) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12248 = _12246.y;
                    uint _12252 = _12246.x + (_12248 * 1664525u);
                    uint2 _36862 = uint2(_12252, _12248 + (_12252 * 1664525u));
                    uint2 _12265 = _36862 ^ (_36862 >> uint2(16u));
                    uint _12267 = _12265.y;
                    uint _12271 = _12265.x + (_12267 * 1664525u);
                    uint2 _36863 = uint2(_12271, _12267 + (_12271 * 1664525u));
                    uint2 _12284 = _36863 ^ (_36863 >> uint2(16u));
                    uint2 _12298 = (uint2(_12193 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12300 = _12298.y;
                    uint _12304 = _12298.x + (_12300 * 1664525u);
                    uint2 _36864 = uint2(_12304, _12300 + (_12304 * 1664525u));
                    uint2 _12317 = _36864 ^ (_36864 >> uint2(16u));
                    uint _12319 = _12317.y;
                    uint _12323 = _12317.x + (_12319 * 1664525u);
                    uint2 _36865 = uint2(_12323, _12319 + (_12323 * 1664525u));
                    uint2 _12336 = _36865 ^ (_36865 >> uint2(16u));
                    uint2 _12350 = (uint2(_12193 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12352 = _12350.y;
                    uint _12356 = _12350.x + (_12352 * 1664525u);
                    uint2 _36866 = uint2(_12356, _12352 + (_12356 * 1664525u));
                    uint2 _12369 = _36866 ^ (_36866 >> uint2(16u));
                    uint _12371 = _12369.y;
                    uint _12375 = _12369.x + (_12371 * 1664525u);
                    uint2 _36867 = uint2(_12375, _12371 + (_12375 * 1664525u));
                    uint2 _12388 = _36867 ^ (_36867 >> uint2(16u));
                    uint2 _12402 = (uint2(_12193 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12404 = _12402.y;
                    uint _12408 = _12402.x + (_12404 * 1664525u);
                    uint2 _36868 = uint2(_12408, _12404 + (_12408 * 1664525u));
                    uint2 _12421 = _36868 ^ (_36868 >> uint2(16u));
                    uint _12423 = _12421.y;
                    uint _12427 = _12421.x + (_12423 * 1664525u);
                    uint2 _36869 = uint2(_12427, _12423 + (_12427 * 1664525u));
                    uint2 _12440 = _36869 ^ (_36869 >> uint2(16u));
                    float _12228 = _12201.x;
                    float _10886 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _11967), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _11967), _10850) * (1.0 - _10862)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_12284.x ^ _12284.y) >> 8u) * 5.9604644775390625e-08, float((_12336.x ^ _12336.y) >> 8u) * 5.9604644775390625e-08, _12228), mix(float((_12388.x ^ _12388.y) >> 8u) * 5.9604644775390625e-08, float((_12440.x ^ _12440.y) >> 8u) * 5.9604644775390625e-08, _12228), _12201.y)));
                    float2 _10888 = _4660._m0.xy * 0.23299999535083770751953125;
                    float2 _12455 = dfdx(_10888);
                    float2 _12457 = dfdy(_10888);
                    float _12462 = float(int2(_1194.get_width(), _1194.get_height()).x);
                    float _12476 = (0.5 * exp2(log2(fast::max(fast::max(length(_12455), length(_12457)) * _12462, 1.0)))) / _12462;
                    float2 _12484 = fast::clamp(fract(_10888), float2(_12476), float2(1.0 - _12476));
                    float3 _12499 = _1194.sample(_1194Smplr, float2(_12484.x, _12484.y * 0.5), gradient2d(_12455 * float2(1.0, 0.5), _12457 * float2(1.0, 0.5))).xyz;
                    float2 _10898 = (float2(_4660._m0.y, -_4660._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _12509 = dfdx(_10898);
                    float2 _12511 = dfdy(_10898);
                    float _12516 = float(int2(_1194.get_width(), _1194.get_height()).x);
                    float _12530 = (0.5 * exp2(log2(fast::max(fast::max(length(_12509), length(_12511)) * _12516, 1.0)))) / _12516;
                    float2 _12538 = fast::clamp(fract(_10898), float2(_12530), float2(1.0 - _12530));
                    float2 _10912 = float2(1.0) / float2(int2(_1198.get_width(), _1198.get_height()));
                    float2 _10917 = float2(_10912.x, 0.0);
                    float2 _10934 = float2(0.0, _10912.y);
                    float _10952 = floor((_10829.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _10973 = (_4660._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _12568 = fract(_10973);
                    int2 _12571 = int2(floor(_10973));
                    float2 _12579 = (_12568 * _12568) * (float2(3.0) - (_12568 * 2.0));
                    uint2 _12624 = (uint2(_12571) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12626 = _12624.y;
                    uint _12630 = _12624.x + (_12626 * 1664525u);
                    uint2 _36870 = uint2(_12630, _12626 + (_12630 * 1664525u));
                    uint2 _12643 = _36870 ^ (_36870 >> uint2(16u));
                    uint _12645 = _12643.y;
                    uint _12649 = _12643.x + (_12645 * 1664525u);
                    uint2 _36871 = uint2(_12649, _12645 + (_12649 * 1664525u));
                    uint2 _12662 = _36871 ^ (_36871 >> uint2(16u));
                    uint2 _12676 = (uint2(_12571 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12678 = _12676.y;
                    uint _12682 = _12676.x + (_12678 * 1664525u);
                    uint2 _36872 = uint2(_12682, _12678 + (_12682 * 1664525u));
                    uint2 _12695 = _36872 ^ (_36872 >> uint2(16u));
                    uint _12697 = _12695.y;
                    uint _12701 = _12695.x + (_12697 * 1664525u);
                    uint2 _36873 = uint2(_12701, _12697 + (_12701 * 1664525u));
                    uint2 _12714 = _36873 ^ (_36873 >> uint2(16u));
                    uint2 _12728 = (uint2(_12571 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12730 = _12728.y;
                    uint _12734 = _12728.x + (_12730 * 1664525u);
                    uint2 _36874 = uint2(_12734, _12730 + (_12734 * 1664525u));
                    uint2 _12747 = _36874 ^ (_36874 >> uint2(16u));
                    uint _12749 = _12747.y;
                    uint _12753 = _12747.x + (_12749 * 1664525u);
                    uint2 _36875 = uint2(_12753, _12749 + (_12753 * 1664525u));
                    uint2 _12766 = _36875 ^ (_36875 >> uint2(16u));
                    uint2 _12780 = (uint2(_12571 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12782 = _12780.y;
                    uint _12786 = _12780.x + (_12782 * 1664525u);
                    uint2 _36876 = uint2(_12786, _12782 + (_12786 * 1664525u));
                    uint2 _12799 = _36876 ^ (_36876 >> uint2(16u));
                    uint _12801 = _12799.y;
                    uint _12805 = _12799.x + (_12801 * 1664525u);
                    uint2 _36877 = uint2(_12805, _12801 + (_12805 * 1664525u));
                    uint2 _12818 = _36877 ^ (_36877 >> uint2(16u));
                    float _12606 = _12579.x;
                    float _10977 = ((_10857 - _10847) * ((dot(float2(_1198.sample(_1198Smplr, (_10826 + _10917)).z - _1198.sample(_1198Smplr, (_10826 - _10917)).z, _1198.sample(_1198Smplr, (_10826 - _10934)).z - _1198.sample(_1198Smplr, (_10826 + _10934)).z), float2(-sin(_10952), cos(_10952))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_12662.x ^ _12662.y) >> 8u) * 5.9604644775390625e-08, float((_12714.x ^ _12714.y) >> 8u) * 5.9604644775390625e-08, _12606), mix(float((_12766.x ^ _12766.y) >> 8u) * 5.9604644775390625e-08, float((_12818.x ^ _12818.y) >> 8u) * 5.9604644775390625e-08, _12606), _12579.y) - 0.5));
                    float _10980 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _10857);
                    float2 _10994 = (_4660._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _12838 = fract(_10994);
                    int2 _12841 = int2(floor(_10994));
                    float2 _12849 = (_12838 * _12838) * (float2(3.0) - (_12838 * 2.0));
                    uint2 _12894 = (uint2(_12841) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12896 = _12894.y;
                    uint _12900 = _12894.x + (_12896 * 1664525u);
                    uint2 _36878 = uint2(_12900, _12896 + (_12900 * 1664525u));
                    uint2 _12913 = _36878 ^ (_36878 >> uint2(16u));
                    uint _12915 = _12913.y;
                    uint _12919 = _12913.x + (_12915 * 1664525u);
                    uint2 _36879 = uint2(_12919, _12915 + (_12919 * 1664525u));
                    uint2 _12932 = _36879 ^ (_36879 >> uint2(16u));
                    uint2 _12946 = (uint2(_12841 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12948 = _12946.y;
                    uint _12952 = _12946.x + (_12948 * 1664525u);
                    uint2 _36880 = uint2(_12952, _12948 + (_12952 * 1664525u));
                    uint2 _12965 = _36880 ^ (_36880 >> uint2(16u));
                    uint _12967 = _12965.y;
                    uint _12971 = _12965.x + (_12967 * 1664525u);
                    uint2 _36881 = uint2(_12971, _12967 + (_12971 * 1664525u));
                    uint2 _12984 = _36881 ^ (_36881 >> uint2(16u));
                    uint2 _12998 = (uint2(_12841 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13000 = _12998.y;
                    uint _13004 = _12998.x + (_13000 * 1664525u);
                    uint2 _36882 = uint2(_13004, _13000 + (_13004 * 1664525u));
                    uint2 _13017 = _36882 ^ (_36882 >> uint2(16u));
                    uint _13019 = _13017.y;
                    uint _13023 = _13017.x + (_13019 * 1664525u);
                    uint2 _36883 = uint2(_13023, _13019 + (_13023 * 1664525u));
                    uint2 _13036 = _36883 ^ (_36883 >> uint2(16u));
                    uint2 _13050 = (uint2(_12841 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13052 = _13050.y;
                    uint _13056 = _13050.x + (_13052 * 1664525u);
                    uint2 _36884 = uint2(_13056, _13052 + (_13056 * 1664525u));
                    uint2 _13069 = _36884 ^ (_36884 >> uint2(16u));
                    uint _13071 = _13069.y;
                    uint _13075 = _13069.x + (_13071 * 1664525u);
                    uint2 _36885 = uint2(_13075, _13071 + (_13075 * 1664525u));
                    uint2 _13088 = _36885 ^ (_36885 >> uint2(16u));
                    float _12876 = _12849.x;
                    float2 _11009 = (_4660._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _13108 = fract(_11009);
                    int2 _13111 = int2(floor(_11009));
                    float2 _13119 = (_13108 * _13108) * (float2(3.0) - (_13108 * 2.0));
                    uint2 _13164 = (uint2(_13111) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13166 = _13164.y;
                    uint _13170 = _13164.x + (_13166 * 1664525u);
                    uint2 _36886 = uint2(_13170, _13166 + (_13170 * 1664525u));
                    uint2 _13183 = _36886 ^ (_36886 >> uint2(16u));
                    uint _13185 = _13183.y;
                    uint _13189 = _13183.x + (_13185 * 1664525u);
                    uint2 _36887 = uint2(_13189, _13185 + (_13189 * 1664525u));
                    uint2 _13202 = _36887 ^ (_36887 >> uint2(16u));
                    uint2 _13216 = (uint2(_13111 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13218 = _13216.y;
                    uint _13222 = _13216.x + (_13218 * 1664525u);
                    uint2 _36888 = uint2(_13222, _13218 + (_13222 * 1664525u));
                    uint2 _13235 = _36888 ^ (_36888 >> uint2(16u));
                    uint _13237 = _13235.y;
                    uint _13241 = _13235.x + (_13237 * 1664525u);
                    uint2 _36889 = uint2(_13241, _13237 + (_13241 * 1664525u));
                    uint2 _13254 = _36889 ^ (_36889 >> uint2(16u));
                    uint2 _13268 = (uint2(_13111 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13270 = _13268.y;
                    uint _13274 = _13268.x + (_13270 * 1664525u);
                    uint2 _36890 = uint2(_13274, _13270 + (_13274 * 1664525u));
                    uint2 _13287 = _36890 ^ (_36890 >> uint2(16u));
                    uint _13289 = _13287.y;
                    uint _13293 = _13287.x + (_13289 * 1664525u);
                    uint2 _36891 = uint2(_13293, _13289 + (_13293 * 1664525u));
                    uint2 _13306 = _36891 ^ (_36891 >> uint2(16u));
                    uint2 _13320 = (uint2(_13111 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13322 = _13320.y;
                    uint _13326 = _13320.x + (_13322 * 1664525u);
                    uint2 _36892 = uint2(_13326, _13322 + (_13326 * 1664525u));
                    uint2 _13339 = _36892 ^ (_36892 >> uint2(16u));
                    uint _13341 = _13339.y;
                    uint _13345 = _13339.x + (_13341 * 1664525u);
                    uint2 _36893 = uint2(_13345, _13341 + (_13345 * 1664525u));
                    uint2 _13358 = _36893 ^ (_36893 >> uint2(16u));
                    float _13146 = _13119.x;
                    float2 _11015 = (_4660._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _13378 = fract(_11015);
                    int2 _13381 = int2(floor(_11015));
                    float2 _13389 = (_13378 * _13378) * (float2(3.0) - (_13378 * 2.0));
                    uint2 _13434 = (uint2(_13381) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13436 = _13434.y;
                    uint _13440 = _13434.x + (_13436 * 1664525u);
                    uint2 _36894 = uint2(_13440, _13436 + (_13440 * 1664525u));
                    uint2 _13453 = _36894 ^ (_36894 >> uint2(16u));
                    uint _13455 = _13453.y;
                    uint _13459 = _13453.x + (_13455 * 1664525u);
                    uint2 _36895 = uint2(_13459, _13455 + (_13459 * 1664525u));
                    uint2 _13472 = _36895 ^ (_36895 >> uint2(16u));
                    uint2 _13486 = (uint2(_13381 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13488 = _13486.y;
                    uint _13492 = _13486.x + (_13488 * 1664525u);
                    uint2 _36896 = uint2(_13492, _13488 + (_13492 * 1664525u));
                    uint2 _13505 = _36896 ^ (_36896 >> uint2(16u));
                    uint _13507 = _13505.y;
                    uint _13511 = _13505.x + (_13507 * 1664525u);
                    uint2 _36897 = uint2(_13511, _13507 + (_13511 * 1664525u));
                    uint2 _13524 = _36897 ^ (_36897 >> uint2(16u));
                    uint2 _13538 = (uint2(_13381 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13540 = _13538.y;
                    uint _13544 = _13538.x + (_13540 * 1664525u);
                    uint2 _36898 = uint2(_13544, _13540 + (_13544 * 1664525u));
                    uint2 _13557 = _36898 ^ (_36898 >> uint2(16u));
                    uint _13559 = _13557.y;
                    uint _13563 = _13557.x + (_13559 * 1664525u);
                    uint2 _36899 = uint2(_13563, _13559 + (_13563 * 1664525u));
                    uint2 _13576 = _36899 ^ (_36899 >> uint2(16u));
                    uint2 _13590 = (uint2(_13381 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13592 = _13590.y;
                    uint _13596 = _13590.x + (_13592 * 1664525u);
                    uint2 _36900 = uint2(_13596, _13592 + (_13596 * 1664525u));
                    uint2 _13609 = _36900 ^ (_36900 >> uint2(16u));
                    uint _13611 = _13609.y;
                    uint _13615 = _13609.x + (_13611 * 1664525u);
                    uint2 _36901 = uint2(_13615, _13611 + (_13615 * 1664525u));
                    uint2 _13628 = _36901 ^ (_36901 >> uint2(16u));
                    float _13416 = _13389.x;
                    float _11032 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_10977))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _10857))) * _10980) * _10862) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_13202.x ^ _13202.y) >> 8u) * 5.9604644775390625e-08, float((_13254.x ^ _13254.y) >> 8u) * 5.9604644775390625e-08, _13146), mix(float((_13306.x ^ _13306.y) >> 8u) * 5.9604644775390625e-08, float((_13358.x ^ _13358.y) >> 8u) * 5.9604644775390625e-08, _13146), _13119.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_13472.x ^ _13472.y) >> 8u) * 5.9604644775390625e-08, float((_13524.x ^ _13524.y) >> 8u) * 5.9604644775390625e-08, _13416), mix(float((_13576.x ^ _13576.y) >> 8u) * 5.9604644775390625e-08, float((_13628.x ^ _13628.y) >> 8u) * 5.9604644775390625e-08, _13416), _13389.y)));
                    float3 _11037 = (_12499 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1194.sample(_1194Smplr, float2(_12538.x, _12538.y * 0.5), gradient2d(_12509 * float2(1.0, 0.5), _12511 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_10977 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_10977 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_12932.x ^ _12932.y) >> 8u) * 5.9604644775390625e-08, float((_12984.x ^ _12984.y) >> 8u) * 5.9604644775390625e-08, _12876), mix(float((_13036.x ^ _13036.y) >> 8u) * 5.9604644775390625e-08, float((_13088.x ^ _13088.y) >> 8u) * 5.9604644775390625e-08, _12876), _12849.y))) * _10980) * _10862)));
                    float3 _11044 = mix(_11037, _11037 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _11032));
                    float _11058 = _10822.x;
                    float _11065 = _10822.y;
                    float _11077 = _10829.w * 63.75;
                    float2 _11081 = (_4660._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _13648 = fract(_11081);
                    int2 _13651 = int2(floor(_11081));
                    float2 _13659 = (_13648 * _13648) * (float2(3.0) - (_13648 * 2.0));
                    uint2 _13704 = (uint2(_13651) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13706 = _13704.y;
                    uint _13710 = _13704.x + (_13706 * 1664525u);
                    uint2 _36902 = uint2(_13710, _13706 + (_13710 * 1664525u));
                    uint2 _13723 = _36902 ^ (_36902 >> uint2(16u));
                    uint _13725 = _13723.y;
                    uint _13729 = _13723.x + (_13725 * 1664525u);
                    uint2 _36903 = uint2(_13729, _13725 + (_13729 * 1664525u));
                    uint2 _13742 = _36903 ^ (_36903 >> uint2(16u));
                    uint2 _13756 = (uint2(_13651 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13758 = _13756.y;
                    uint _13762 = _13756.x + (_13758 * 1664525u);
                    uint2 _36904 = uint2(_13762, _13758 + (_13762 * 1664525u));
                    uint2 _13775 = _36904 ^ (_36904 >> uint2(16u));
                    uint _13777 = _13775.y;
                    uint _13781 = _13775.x + (_13777 * 1664525u);
                    uint2 _36905 = uint2(_13781, _13777 + (_13781 * 1664525u));
                    uint2 _13794 = _36905 ^ (_36905 >> uint2(16u));
                    uint2 _13808 = (uint2(_13651 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13810 = _13808.y;
                    uint _13814 = _13808.x + (_13810 * 1664525u);
                    uint2 _36906 = uint2(_13814, _13810 + (_13814 * 1664525u));
                    uint2 _13827 = _36906 ^ (_36906 >> uint2(16u));
                    uint _13829 = _13827.y;
                    uint _13833 = _13827.x + (_13829 * 1664525u);
                    uint2 _36907 = uint2(_13833, _13829 + (_13833 * 1664525u));
                    uint2 _13846 = _36907 ^ (_36907 >> uint2(16u));
                    uint2 _13860 = (uint2(_13651 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13862 = _13860.y;
                    uint _13866 = _13860.x + (_13862 * 1664525u);
                    uint2 _36908 = uint2(_13866, _13862 + (_13866 * 1664525u));
                    uint2 _13879 = _36908 ^ (_36908 >> uint2(16u));
                    uint _13881 = _13879.y;
                    uint _13885 = _13879.x + (_13881 * 1664525u);
                    uint2 _36909 = uint2(_13885, _13881 + (_13885 * 1664525u));
                    uint2 _13898 = _36909 ^ (_36909 >> uint2(16u));
                    float _13686 = _13659.x;
                    float _11084 = (mix(mix(float((_13742.x ^ _13742.y) >> 8u) * 5.9604644775390625e-08, float((_13794.x ^ _13794.y) >> 8u) * 5.9604644775390625e-08, _13686), mix(float((_13846.x ^ _13846.y) >> 8u) * 5.9604644775390625e-08, float((_13898.x ^ _13898.y) >> 8u) * 5.9604644775390625e-08, _13686), _13659.y) - 0.5) * 1.60000002384185791015625;
                    float _11095 = (1.0 - smoothstep(1.0 + _11084, 3.0 + _11084, _11077)) * (1.0 - step(60.0, _11077));
                    float3 _11107 = fast::normalize(_4660._m1);
                    float2 _11111 = (_4660._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _13918 = fract(_11111);
                    int2 _13921 = int2(floor(_11111));
                    float2 _13929 = (_13918 * _13918) * (float2(3.0) - (_13918 * 2.0));
                    uint2 _13974 = (uint2(_13921) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13976 = _13974.y;
                    uint _13980 = _13974.x + (_13976 * 1664525u);
                    uint2 _36910 = uint2(_13980, _13976 + (_13980 * 1664525u));
                    uint2 _13993 = _36910 ^ (_36910 >> uint2(16u));
                    uint _13995 = _13993.y;
                    uint _13999 = _13993.x + (_13995 * 1664525u);
                    uint2 _36911 = uint2(_13999, _13995 + (_13999 * 1664525u));
                    uint2 _14012 = _36911 ^ (_36911 >> uint2(16u));
                    uint2 _14026 = (uint2(_13921 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14028 = _14026.y;
                    uint _14032 = _14026.x + (_14028 * 1664525u);
                    uint2 _36912 = uint2(_14032, _14028 + (_14032 * 1664525u));
                    uint2 _14045 = _36912 ^ (_36912 >> uint2(16u));
                    uint _14047 = _14045.y;
                    uint _14051 = _14045.x + (_14047 * 1664525u);
                    uint2 _36913 = uint2(_14051, _14047 + (_14051 * 1664525u));
                    uint2 _14064 = _36913 ^ (_36913 >> uint2(16u));
                    uint2 _14078 = (uint2(_13921 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14080 = _14078.y;
                    uint _14084 = _14078.x + (_14080 * 1664525u);
                    uint2 _36914 = uint2(_14084, _14080 + (_14084 * 1664525u));
                    uint2 _14097 = _36914 ^ (_36914 >> uint2(16u));
                    uint _14099 = _14097.y;
                    uint _14103 = _14097.x + (_14099 * 1664525u);
                    uint2 _36915 = uint2(_14103, _14099 + (_14103 * 1664525u));
                    uint2 _14116 = _36915 ^ (_36915 >> uint2(16u));
                    uint2 _14130 = (uint2(_13921 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14132 = _14130.y;
                    uint _14136 = _14130.x + (_14132 * 1664525u);
                    uint2 _36916 = uint2(_14136, _14132 + (_14136 * 1664525u));
                    uint2 _14149 = _36916 ^ (_36916 >> uint2(16u));
                    uint _14151 = _14149.y;
                    uint _14155 = _14149.x + (_14151 * 1664525u);
                    uint2 _36917 = uint2(_14155, _14151 + (_14155 * 1664525u));
                    uint2 _14168 = _36917 ^ (_36917 >> uint2(16u));
                    float _13956 = _13929.x;
                    float2 _11118 = (_4660._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _14188 = fract(_11118);
                    int2 _14191 = int2(floor(_11118));
                    float2 _14199 = (_14188 * _14188) * (float2(3.0) - (_14188 * 2.0));
                    uint2 _14244 = (uint2(_14191) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14246 = _14244.y;
                    uint _14250 = _14244.x + (_14246 * 1664525u);
                    uint2 _36918 = uint2(_14250, _14246 + (_14250 * 1664525u));
                    uint2 _14263 = _36918 ^ (_36918 >> uint2(16u));
                    uint _14265 = _14263.y;
                    uint _14269 = _14263.x + (_14265 * 1664525u);
                    uint2 _36919 = uint2(_14269, _14265 + (_14269 * 1664525u));
                    uint2 _14282 = _36919 ^ (_36919 >> uint2(16u));
                    uint2 _14296 = (uint2(_14191 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14298 = _14296.y;
                    uint _14302 = _14296.x + (_14298 * 1664525u);
                    uint2 _36920 = uint2(_14302, _14298 + (_14302 * 1664525u));
                    uint2 _14315 = _36920 ^ (_36920 >> uint2(16u));
                    uint _14317 = _14315.y;
                    uint _14321 = _14315.x + (_14317 * 1664525u);
                    uint2 _36921 = uint2(_14321, _14317 + (_14321 * 1664525u));
                    uint2 _14334 = _36921 ^ (_36921 >> uint2(16u));
                    uint2 _14348 = (uint2(_14191 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14350 = _14348.y;
                    uint _14354 = _14348.x + (_14350 * 1664525u);
                    uint2 _36922 = uint2(_14354, _14350 + (_14354 * 1664525u));
                    uint2 _14367 = _36922 ^ (_36922 >> uint2(16u));
                    uint _14369 = _14367.y;
                    uint _14373 = _14367.x + (_14369 * 1664525u);
                    uint2 _36923 = uint2(_14373, _14369 + (_14373 * 1664525u));
                    uint2 _14386 = _36923 ^ (_36923 >> uint2(16u));
                    uint2 _14400 = (uint2(_14191 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14402 = _14400.y;
                    uint _14406 = _14400.x + (_14402 * 1664525u);
                    uint2 _36924 = uint2(_14406, _14402 + (_14406 * 1664525u));
                    uint2 _14419 = _36924 ^ (_36924 >> uint2(16u));
                    uint _14421 = _14419.y;
                    uint _14425 = _14419.x + (_14421 * 1664525u);
                    uint2 _36925 = uint2(_14425, _14421 + (_14425 * 1664525u));
                    uint2 _14438 = _36925 ^ (_36925 >> uint2(16u));
                    float _14226 = _14199.x;
                    float2 _11126 = (_4660._m0.xy * 9.0) + float2(71.0);
                    float2 _14458 = fract(_11126);
                    int2 _14461 = int2(floor(_11126));
                    float2 _14469 = (_14458 * _14458) * (float2(3.0) - (_14458 * 2.0));
                    uint2 _14514 = (uint2(_14461) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14516 = _14514.y;
                    uint _14520 = _14514.x + (_14516 * 1664525u);
                    uint2 _36926 = uint2(_14520, _14516 + (_14520 * 1664525u));
                    uint2 _14533 = _36926 ^ (_36926 >> uint2(16u));
                    uint _14535 = _14533.y;
                    uint _14539 = _14533.x + (_14535 * 1664525u);
                    uint2 _36927 = uint2(_14539, _14535 + (_14539 * 1664525u));
                    uint2 _14552 = _36927 ^ (_36927 >> uint2(16u));
                    uint2 _14566 = (uint2(_14461 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14568 = _14566.y;
                    uint _14572 = _14566.x + (_14568 * 1664525u);
                    uint2 _36928 = uint2(_14572, _14568 + (_14572 * 1664525u));
                    uint2 _14585 = _36928 ^ (_36928 >> uint2(16u));
                    uint _14587 = _14585.y;
                    uint _14591 = _14585.x + (_14587 * 1664525u);
                    uint2 _36929 = uint2(_14591, _14587 + (_14591 * 1664525u));
                    uint2 _14604 = _36929 ^ (_36929 >> uint2(16u));
                    uint2 _14618 = (uint2(_14461 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14620 = _14618.y;
                    uint _14624 = _14618.x + (_14620 * 1664525u);
                    uint2 _36930 = uint2(_14624, _14620 + (_14624 * 1664525u));
                    uint2 _14637 = _36930 ^ (_36930 >> uint2(16u));
                    uint _14639 = _14637.y;
                    uint _14643 = _14637.x + (_14639 * 1664525u);
                    uint2 _36931 = uint2(_14643, _14639 + (_14643 * 1664525u));
                    uint2 _14656 = _36931 ^ (_36931 >> uint2(16u));
                    uint2 _14670 = (uint2(_14461 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14672 = _14670.y;
                    uint _14676 = _14670.x + (_14672 * 1664525u);
                    uint2 _36932 = uint2(_14676, _14672 + (_14676 * 1664525u));
                    uint2 _14689 = _36932 ^ (_36932 >> uint2(16u));
                    uint _14691 = _14689.y;
                    uint _14695 = _14689.x + (_14691 * 1664525u);
                    uint2 _36933 = uint2(_14695, _14691 + (_14695 * 1664525u));
                    uint2 _14708 = _36933 ^ (_36933 >> uint2(16u));
                    float _14496 = _14469.x;
                    float _11130 = (((mix(mix(float((_14012.x ^ _14012.y) >> 8u) * 5.9604644775390625e-08, float((_14064.x ^ _14064.y) >> 8u) * 5.9604644775390625e-08, _13956), mix(float((_14116.x ^ _14116.y) >> 8u) * 5.9604644775390625e-08, float((_14168.x ^ _14168.y) >> 8u) * 5.9604644775390625e-08, _13956), _13929.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_14282.x ^ _14282.y) >> 8u) * 5.9604644775390625e-08, float((_14334.x ^ _14334.y) >> 8u) * 5.9604644775390625e-08, _14226), mix(float((_14386.x ^ _14386.y) >> 8u) * 5.9604644775390625e-08, float((_14438.x ^ _14438.y) >> 8u) * 5.9604644775390625e-08, _14226), _14199.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_14552.x ^ _14552.y) >> 8u) * 5.9604644775390625e-08, float((_14604.x ^ _14604.y) >> 8u) * 5.9604644775390625e-08, _14496), mix(float((_14656.x ^ _14656.y) >> 8u) * 5.9604644775390625e-08, float((_14708.x ^ _14708.y) >> 8u) * 5.9604644775390625e-08, _14496), _14469.y) - 0.5) * 0.02999999932944774627685546875);
                    float _11133 = _11107.z;
                    float _11136 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _11133 + fast::clamp(_11130, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _11140 = powr(abs(_11107.xy), float2(4.0));
                    float2 _11149 = _11140 / float2((_11140.x + _11140.y) + 9.9999997473787516355514526367188e-05);
                    float _11155 = _11149.x;
                    float _11156 = mix(_4660._m0.y, _4660._m0.x, _11155);
                    float2 _11167 = float2(_4660._m0.xz);
                    float2 _11168 = _11167 * 0.20000000298023223876953125;
                    float2 _14723 = dfdx(_11168);
                    float2 _14725 = dfdy(_11168);
                    float _14730 = float(int2(_1194.get_width(), _1194.get_height()).x);
                    float _14744 = (0.5 * exp2(log2(fast::max(fast::max(length(_14723), length(_14725)) * _14730, 1.0)))) / _14730;
                    float2 _14752 = fast::clamp(fract(_11168), float2(_14744), float2(1.0 - _14744));
                    float2 _11174 = float2(_4660._m0.yz);
                    float2 _11175 = _11174 * 0.20000000298023223876953125;
                    float2 _14777 = dfdx(_11175);
                    float2 _14779 = dfdy(_11175);
                    float _14784 = float(int2(_1194.get_width(), _1194.get_height()).x);
                    float _14798 = (0.5 * exp2(log2(fast::max(fast::max(length(_14777), length(_14779)) * _14784, 1.0)))) / _14784;
                    float2 _14806 = fast::clamp(fract(_11175), float2(_14798), float2(1.0 - _14798));
                    float3 _11179 = float3(_11155);
                    float2 _11182 = _4660._m0.xy * 0.20000000298023223876953125;
                    float2 _14831 = dfdx(_11182);
                    float2 _14833 = dfdy(_11182);
                    float _14838 = float(int2(_1194.get_width(), _1194.get_height()).x);
                    float _14852 = (0.5 * exp2(log2(fast::max(fast::max(length(_14831), length(_14833)) * _14838, 1.0)))) / _14838;
                    float2 _14860 = fast::clamp(fract(_11182), float2(_14852), float2(1.0 - _14852));
                    float3 _11185 = float3(smoothstep(0.5, 0.800000011920928955078125, _11133));
                    float2 _11194 = (_11167 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _14885 = dfdx(_11194);
                    float2 _14887 = dfdy(_11194);
                    float _14892 = float(int2(_1194.get_width(), _1194.get_height()).x);
                    float _14906 = (0.5 * exp2(log2(fast::max(fast::max(length(_14885), length(_14887)) * _14892, 1.0)))) / _14892;
                    float2 _14914 = fast::clamp(fract(_11194), float2(_14906), float2(1.0 - _14906));
                    float2 _11203 = (_11174 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _14939 = dfdx(_11203);
                    float2 _14941 = dfdy(_11203);
                    float _14946 = float(int2(_1194.get_width(), _1194.get_height()).x);
                    float _14960 = (0.5 * exp2(log2(fast::max(fast::max(length(_14939), length(_14941)) * _14946, 1.0)))) / _14946;
                    float2 _14968 = fast::clamp(fract(_11203), float2(_14960), float2(1.0 - _14960));
                    float2 _11212 = (_4660._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _14993 = dfdx(_11212);
                    float2 _14995 = dfdy(_11212);
                    float _15000 = float(int2(_1194.get_width(), _1194.get_height()).x);
                    float _15014 = (0.5 * exp2(log2(fast::max(fast::max(length(_14993), length(_14995)) * _15000, 1.0)))) / _15000;
                    float2 _15022 = fast::clamp(fract(_11212), float2(_15014), float2(1.0 - _15014));
                    float2 _11220 = (_4660._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _15052 = fract(_11220);
                    int2 _15055 = int2(floor(_11220));
                    float2 _15063 = (_15052 * _15052) * (float2(3.0) - (_15052 * 2.0));
                    uint2 _15108 = (uint2(_15055) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15110 = _15108.y;
                    uint _15114 = _15108.x + (_15110 * 1664525u);
                    uint2 _36934 = uint2(_15114, _15110 + (_15114 * 1664525u));
                    uint2 _15127 = _36934 ^ (_36934 >> uint2(16u));
                    uint _15129 = _15127.y;
                    uint _15133 = _15127.x + (_15129 * 1664525u);
                    uint2 _36935 = uint2(_15133, _15129 + (_15133 * 1664525u));
                    uint2 _15146 = _36935 ^ (_36935 >> uint2(16u));
                    uint2 _15160 = (uint2(_15055 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15162 = _15160.y;
                    uint _15166 = _15160.x + (_15162 * 1664525u);
                    uint2 _36936 = uint2(_15166, _15162 + (_15166 * 1664525u));
                    uint2 _15179 = _36936 ^ (_36936 >> uint2(16u));
                    uint _15181 = _15179.y;
                    uint _15185 = _15179.x + (_15181 * 1664525u);
                    uint2 _36937 = uint2(_15185, _15181 + (_15185 * 1664525u));
                    uint2 _15198 = _36937 ^ (_36937 >> uint2(16u));
                    uint2 _15212 = (uint2(_15055 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15214 = _15212.y;
                    uint _15218 = _15212.x + (_15214 * 1664525u);
                    uint2 _36938 = uint2(_15218, _15214 + (_15218 * 1664525u));
                    uint2 _15231 = _36938 ^ (_36938 >> uint2(16u));
                    uint _15233 = _15231.y;
                    uint _15237 = _15231.x + (_15233 * 1664525u);
                    uint2 _36939 = uint2(_15237, _15233 + (_15237 * 1664525u));
                    uint2 _15250 = _36939 ^ (_36939 >> uint2(16u));
                    uint2 _15264 = (uint2(_15055 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15266 = _15264.y;
                    uint _15270 = _15264.x + (_15266 * 1664525u);
                    uint2 _36940 = uint2(_15270, _15266 + (_15270 * 1664525u));
                    uint2 _15283 = _36940 ^ (_36940 >> uint2(16u));
                    uint _15285 = _15283.y;
                    uint _15289 = _15283.x + (_15285 * 1664525u);
                    uint2 _36941 = uint2(_15289, _15285 + (_15289 * 1664525u));
                    uint2 _15302 = _36941 ^ (_36941 >> uint2(16u));
                    float _15090 = _15063.x;
                    float2 _11233 = (float2(_4660._m0.x + _4660._m0.y, _4660._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _15322 = fract(_11233);
                    int2 _15325 = int2(floor(_11233));
                    float2 _15333 = (_15322 * _15322) * (float2(3.0) - (_15322 * 2.0));
                    uint2 _15378 = (uint2(_15325) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15380 = _15378.y;
                    uint _15384 = _15378.x + (_15380 * 1664525u);
                    uint2 _36942 = uint2(_15384, _15380 + (_15384 * 1664525u));
                    uint2 _15397 = _36942 ^ (_36942 >> uint2(16u));
                    uint _15399 = _15397.y;
                    uint _15403 = _15397.x + (_15399 * 1664525u);
                    uint2 _36943 = uint2(_15403, _15399 + (_15403 * 1664525u));
                    uint2 _15416 = _36943 ^ (_36943 >> uint2(16u));
                    uint2 _15430 = (uint2(_15325 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15432 = _15430.y;
                    uint _15436 = _15430.x + (_15432 * 1664525u);
                    uint2 _36944 = uint2(_15436, _15432 + (_15436 * 1664525u));
                    uint2 _15449 = _36944 ^ (_36944 >> uint2(16u));
                    uint _15451 = _15449.y;
                    uint _15455 = _15449.x + (_15451 * 1664525u);
                    uint2 _36945 = uint2(_15455, _15451 + (_15455 * 1664525u));
                    uint2 _15468 = _36945 ^ (_36945 >> uint2(16u));
                    uint2 _15482 = (uint2(_15325 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15484 = _15482.y;
                    uint _15488 = _15482.x + (_15484 * 1664525u);
                    uint2 _36946 = uint2(_15488, _15484 + (_15488 * 1664525u));
                    uint2 _15501 = _36946 ^ (_36946 >> uint2(16u));
                    uint _15503 = _15501.y;
                    uint _15507 = _15501.x + (_15503 * 1664525u);
                    uint2 _36947 = uint2(_15507, _15503 + (_15507 * 1664525u));
                    uint2 _15520 = _36947 ^ (_36947 >> uint2(16u));
                    uint2 _15534 = (uint2(_15325 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15536 = _15534.y;
                    uint _15540 = _15534.x + (_15536 * 1664525u);
                    uint2 _36948 = uint2(_15540, _15536 + (_15540 * 1664525u));
                    uint2 _15553 = _36948 ^ (_36948 >> uint2(16u));
                    uint _15555 = _15553.y;
                    uint _15559 = _15553.x + (_15555 * 1664525u);
                    uint2 _36949 = uint2(_15559, _15555 + (_15559 * 1664525u));
                    uint2 _15572 = _36949 ^ (_36949 >> uint2(16u));
                    float _15360 = _15333.x;
                    float2 _11256 = float2(_11156 * 0.17000000178813934326171875, _4660._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _15592 = fract(_11256);
                    int2 _15595 = int2(floor(_11256));
                    float2 _15603 = (_15592 * _15592) * (float2(3.0) - (_15592 * 2.0));
                    uint2 _15648 = (uint2(_15595) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15650 = _15648.y;
                    uint _15654 = _15648.x + (_15650 * 1664525u);
                    uint2 _36950 = uint2(_15654, _15650 + (_15654 * 1664525u));
                    uint2 _15667 = _36950 ^ (_36950 >> uint2(16u));
                    uint _15669 = _15667.y;
                    uint _15673 = _15667.x + (_15669 * 1664525u);
                    uint2 _36951 = uint2(_15673, _15669 + (_15673 * 1664525u));
                    uint2 _15686 = _36951 ^ (_36951 >> uint2(16u));
                    uint2 _15700 = (uint2(_15595 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15702 = _15700.y;
                    uint _15706 = _15700.x + (_15702 * 1664525u);
                    uint2 _36952 = uint2(_15706, _15702 + (_15706 * 1664525u));
                    uint2 _15719 = _36952 ^ (_36952 >> uint2(16u));
                    uint _15721 = _15719.y;
                    uint _15725 = _15719.x + (_15721 * 1664525u);
                    uint2 _36953 = uint2(_15725, _15721 + (_15725 * 1664525u));
                    uint2 _15738 = _36953 ^ (_36953 >> uint2(16u));
                    uint2 _15752 = (uint2(_15595 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15754 = _15752.y;
                    uint _15758 = _15752.x + (_15754 * 1664525u);
                    uint2 _36954 = uint2(_15758, _15754 + (_15758 * 1664525u));
                    uint2 _15771 = _36954 ^ (_36954 >> uint2(16u));
                    uint _15773 = _15771.y;
                    uint _15777 = _15771.x + (_15773 * 1664525u);
                    uint2 _36955 = uint2(_15777, _15773 + (_15777 * 1664525u));
                    uint2 _15790 = _36955 ^ (_36955 >> uint2(16u));
                    uint2 _15804 = (uint2(_15595 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15806 = _15804.y;
                    uint _15810 = _15804.x + (_15806 * 1664525u);
                    uint2 _36956 = uint2(_15810, _15806 + (_15810 * 1664525u));
                    uint2 _15823 = _36956 ^ (_36956 >> uint2(16u));
                    uint _15825 = _15823.y;
                    uint _15829 = _15823.x + (_15825 * 1664525u);
                    uint2 _36957 = uint2(_15829, _15825 + (_15829 * 1664525u));
                    uint2 _15842 = _36957 ^ (_36957 >> uint2(16u));
                    float _15630 = _15603.x;
                    float2 _11267 = float2(_11156 * 0.300000011920928955078125, 3.0);
                    float2 _15862 = fract(_11267);
                    int2 _15865 = int2(floor(_11267));
                    float2 _15873 = (_15862 * _15862) * (float2(3.0) - (_15862 * 2.0));
                    uint2 _15918 = (uint2(_15865) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15920 = _15918.y;
                    uint _15924 = _15918.x + (_15920 * 1664525u);
                    uint2 _36958 = uint2(_15924, _15920 + (_15924 * 1664525u));
                    uint2 _15937 = _36958 ^ (_36958 >> uint2(16u));
                    uint _15939 = _15937.y;
                    uint _15943 = _15937.x + (_15939 * 1664525u);
                    uint2 _36959 = uint2(_15943, _15939 + (_15943 * 1664525u));
                    uint2 _15956 = _36959 ^ (_36959 >> uint2(16u));
                    uint2 _15970 = (uint2(_15865 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15972 = _15970.y;
                    uint _15976 = _15970.x + (_15972 * 1664525u);
                    uint2 _36960 = uint2(_15976, _15972 + (_15976 * 1664525u));
                    uint2 _15989 = _36960 ^ (_36960 >> uint2(16u));
                    uint _15991 = _15989.y;
                    uint _15995 = _15989.x + (_15991 * 1664525u);
                    uint2 _36961 = uint2(_15995, _15991 + (_15995 * 1664525u));
                    uint2 _16008 = _36961 ^ (_36961 >> uint2(16u));
                    uint2 _16022 = (uint2(_15865 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16024 = _16022.y;
                    uint _16028 = _16022.x + (_16024 * 1664525u);
                    uint2 _36962 = uint2(_16028, _16024 + (_16028 * 1664525u));
                    uint2 _16041 = _36962 ^ (_36962 >> uint2(16u));
                    uint _16043 = _16041.y;
                    uint _16047 = _16041.x + (_16043 * 1664525u);
                    uint2 _36963 = uint2(_16047, _16043 + (_16047 * 1664525u));
                    uint2 _16060 = _36963 ^ (_36963 >> uint2(16u));
                    uint2 _16074 = (uint2(_15865 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16076 = _16074.y;
                    uint _16080 = _16074.x + (_16076 * 1664525u);
                    uint2 _36964 = uint2(_16080, _16076 + (_16080 * 1664525u));
                    uint2 _16093 = _36964 ^ (_36964 >> uint2(16u));
                    uint _16095 = _16093.y;
                    uint _16099 = _16093.x + (_16095 * 1664525u);
                    uint2 _36965 = uint2(_16099, _16095 + (_16099 * 1664525u));
                    uint2 _16112 = _36965 ^ (_36965 >> uint2(16u));
                    float _15900 = _15873.x;
                    float _11271 = fract(((_4660._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_15686.x ^ _15686.y) >> 8u) * 5.9604644775390625e-08, float((_15738.x ^ _15738.y) >> 8u) * 5.9604644775390625e-08, _15630), mix(float((_15790.x ^ _15790.y) >> 8u) * 5.9604644775390625e-08, float((_15842.x ^ _15842.y) >> 8u) * 5.9604644775390625e-08, _15630), _15603.y))) + (0.5 * mix(mix(float((_15956.x ^ _15956.y) >> 8u) * 5.9604644775390625e-08, float((_16008.x ^ _16008.y) >> 8u) * 5.9604644775390625e-08, _15900), mix(float((_16060.x ^ _16060.y) >> 8u) * 5.9604644775390625e-08, float((_16112.x ^ _16112.y) >> 8u) * 5.9604644775390625e-08, _15900), _15873.y)));
                    float2 _11280 = float2(_11156 * 0.3300000131130218505859375, _4660._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _16132 = fract(_11280);
                    int2 _16135 = int2(floor(_11280));
                    float2 _16143 = (_16132 * _16132) * (float2(3.0) - (_16132 * 2.0));
                    uint2 _16188 = (uint2(_16135) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16190 = _16188.y;
                    uint _16194 = _16188.x + (_16190 * 1664525u);
                    uint2 _36966 = uint2(_16194, _16190 + (_16194 * 1664525u));
                    uint2 _16207 = _36966 ^ (_36966 >> uint2(16u));
                    uint _16209 = _16207.y;
                    uint _16213 = _16207.x + (_16209 * 1664525u);
                    uint2 _36967 = uint2(_16213, _16209 + (_16213 * 1664525u));
                    uint2 _16226 = _36967 ^ (_36967 >> uint2(16u));
                    uint2 _16240 = (uint2(_16135 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16242 = _16240.y;
                    uint _16246 = _16240.x + (_16242 * 1664525u);
                    uint2 _36968 = uint2(_16246, _16242 + (_16246 * 1664525u));
                    uint2 _16259 = _36968 ^ (_36968 >> uint2(16u));
                    uint _16261 = _16259.y;
                    uint _16265 = _16259.x + (_16261 * 1664525u);
                    uint2 _36969 = uint2(_16265, _16261 + (_16265 * 1664525u));
                    uint2 _16278 = _36969 ^ (_36969 >> uint2(16u));
                    uint2 _16292 = (uint2(_16135 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16294 = _16292.y;
                    uint _16298 = _16292.x + (_16294 * 1664525u);
                    uint2 _36970 = uint2(_16298, _16294 + (_16298 * 1664525u));
                    uint2 _16311 = _36970 ^ (_36970 >> uint2(16u));
                    uint _16313 = _16311.y;
                    uint _16317 = _16311.x + (_16313 * 1664525u);
                    uint2 _36971 = uint2(_16317, _16313 + (_16317 * 1664525u));
                    uint2 _16330 = _36971 ^ (_36971 >> uint2(16u));
                    uint2 _16344 = (uint2(_16135 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16346 = _16344.y;
                    uint _16350 = _16344.x + (_16346 * 1664525u);
                    uint2 _36972 = uint2(_16350, _16346 + (_16350 * 1664525u));
                    uint2 _16363 = _36972 ^ (_36972 >> uint2(16u));
                    uint _16365 = _16363.y;
                    uint _16369 = _16363.x + (_16365 * 1664525u);
                    uint2 _36973 = uint2(_16369, _16365 + (_16369 * 1664525u));
                    uint2 _16382 = _36973 ^ (_36973 >> uint2(16u));
                    float _16170 = _16143.x;
                    float2 _11308 = float2((_11156 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4660._m0.z), _4660._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _16402 = fract(_11308);
                    int2 _16405 = int2(floor(_11308));
                    float2 _16413 = (_16402 * _16402) * (float2(3.0) - (_16402 * 2.0));
                    uint2 _16458 = (uint2(_16405) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16460 = _16458.y;
                    uint _16464 = _16458.x + (_16460 * 1664525u);
                    uint2 _36974 = uint2(_16464, _16460 + (_16464 * 1664525u));
                    uint2 _16477 = _36974 ^ (_36974 >> uint2(16u));
                    uint _16479 = _16477.y;
                    uint _16483 = _16477.x + (_16479 * 1664525u);
                    uint2 _36975 = uint2(_16483, _16479 + (_16483 * 1664525u));
                    uint2 _16496 = _36975 ^ (_36975 >> uint2(16u));
                    uint2 _16510 = (uint2(_16405 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16512 = _16510.y;
                    uint _16516 = _16510.x + (_16512 * 1664525u);
                    uint2 _36976 = uint2(_16516, _16512 + (_16516 * 1664525u));
                    uint2 _16529 = _36976 ^ (_36976 >> uint2(16u));
                    uint _16531 = _16529.y;
                    uint _16535 = _16529.x + (_16531 * 1664525u);
                    uint2 _36977 = uint2(_16535, _16531 + (_16535 * 1664525u));
                    uint2 _16548 = _36977 ^ (_36977 >> uint2(16u));
                    uint2 _16562 = (uint2(_16405 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16564 = _16562.y;
                    uint _16568 = _16562.x + (_16564 * 1664525u);
                    uint2 _36978 = uint2(_16568, _16564 + (_16568 * 1664525u));
                    uint2 _16581 = _36978 ^ (_36978 >> uint2(16u));
                    uint _16583 = _16581.y;
                    uint _16587 = _16581.x + (_16583 * 1664525u);
                    uint2 _36979 = uint2(_16587, _16583 + (_16587 * 1664525u));
                    uint2 _16600 = _36979 ^ (_36979 >> uint2(16u));
                    uint2 _16614 = (uint2(_16405 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16616 = _16614.y;
                    uint _16620 = _16614.x + (_16616 * 1664525u);
                    uint2 _36980 = uint2(_16620, _16616 + (_16620 * 1664525u));
                    uint2 _16633 = _36980 ^ (_36980 >> uint2(16u));
                    uint _16635 = _16633.y;
                    uint _16639 = _16633.x + (_16635 * 1664525u);
                    uint2 _36981 = uint2(_16639, _16635 + (_16639 * 1664525u));
                    uint2 _16652 = _36981 ^ (_36981 >> uint2(16u));
                    float _16440 = _16413.x;
                    float2 _11322 = float2(_11156 * 2.099999904632568359375, _4660._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _16672 = fract(_11322);
                    int2 _16675 = int2(floor(_11322));
                    float2 _16683 = (_16672 * _16672) * (float2(3.0) - (_16672 * 2.0));
                    uint2 _16728 = (uint2(_16675) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16730 = _16728.y;
                    uint _16734 = _16728.x + (_16730 * 1664525u);
                    uint2 _36982 = uint2(_16734, _16730 + (_16734 * 1664525u));
                    uint2 _16747 = _36982 ^ (_36982 >> uint2(16u));
                    uint _16749 = _16747.y;
                    uint _16753 = _16747.x + (_16749 * 1664525u);
                    uint2 _36983 = uint2(_16753, _16749 + (_16753 * 1664525u));
                    uint2 _16766 = _36983 ^ (_36983 >> uint2(16u));
                    uint2 _16780 = (uint2(_16675 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16782 = _16780.y;
                    uint _16786 = _16780.x + (_16782 * 1664525u);
                    uint2 _36984 = uint2(_16786, _16782 + (_16786 * 1664525u));
                    uint2 _16799 = _36984 ^ (_36984 >> uint2(16u));
                    uint _16801 = _16799.y;
                    uint _16805 = _16799.x + (_16801 * 1664525u);
                    uint2 _36985 = uint2(_16805, _16801 + (_16805 * 1664525u));
                    uint2 _16818 = _36985 ^ (_36985 >> uint2(16u));
                    uint2 _16832 = (uint2(_16675 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16834 = _16832.y;
                    uint _16838 = _16832.x + (_16834 * 1664525u);
                    uint2 _36986 = uint2(_16838, _16834 + (_16838 * 1664525u));
                    uint2 _16851 = _36986 ^ (_36986 >> uint2(16u));
                    uint _16853 = _16851.y;
                    uint _16857 = _16851.x + (_16853 * 1664525u);
                    uint2 _36987 = uint2(_16857, _16853 + (_16857 * 1664525u));
                    uint2 _16870 = _36987 ^ (_36987 >> uint2(16u));
                    uint2 _16884 = (uint2(_16675 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16886 = _16884.y;
                    uint _16890 = _16884.x + (_16886 * 1664525u);
                    uint2 _36988 = uint2(_16890, _16886 + (_16890 * 1664525u));
                    uint2 _16903 = _36988 ^ (_36988 >> uint2(16u));
                    uint _16905 = _16903.y;
                    uint _16909 = _16903.x + (_16905 * 1664525u);
                    uint2 _36989 = uint2(_16909, _16905 + (_16909 * 1664525u));
                    uint2 _16922 = _36989 ^ (_36989 >> uint2(16u));
                    float _16710 = _16683.x;
                    float3 _11332 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1194.sample(_1194Smplr, float2(_14752.x, (_14752.y + 1.0) * 0.5), gradient2d(_14723 * float2(1.0, 0.5), _14725 * float2(1.0, 0.5))).xyz, _1194.sample(_1194Smplr, float2(_14806.x, (_14806.y + 1.0) * 0.5), gradient2d(_14777 * float2(1.0, 0.5), _14779 * float2(1.0, 0.5))).xyz, _11179), _1194.sample(_1194Smplr, float2(_14860.x, (_14860.y + 1.0) * 0.5), gradient2d(_14831 * float2(1.0, 0.5), _14833 * float2(1.0, 0.5))).xyz, _11185), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1194.sample(_1194Smplr, float2(_14914.x, (_14914.y + 1.0) * 0.5), gradient2d(_14885 * float2(1.0, 0.5), _14887 * float2(1.0, 0.5))).xyz, _1194.sample(_1194Smplr, float2(_14968.x, (_14968.y + 1.0) * 0.5), gradient2d(_14939 * float2(1.0, 0.5), _14941 * float2(1.0, 0.5))).xyz, _11179), _1194.sample(_1194Smplr, float2(_15022.x, (_15022.y + 1.0) * 0.5), gradient2d(_14993 * float2(1.0, 0.5), _14995 * float2(1.0, 0.5))).xyz, _11185), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _11271) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _11271))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _11271) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_16226.x ^ _16226.y) >> 8u) * 5.9604644775390625e-08, float((_16278.x ^ _16278.y) >> 8u) * 5.9604644775390625e-08, _16170), mix(float((_16330.x ^ _16330.y) >> 8u) * 5.9604644775390625e-08, float((_16382.x ^ _16382.y) >> 8u) * 5.9604644775390625e-08, _16170), _16143.y)))));
                    float _11337 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_16496.x ^ _16496.y) >> 8u) * 5.9604644775390625e-08, float((_16548.x ^ _16548.y) >> 8u) * 5.9604644775390625e-08, _16440), mix(float((_16600.x ^ _16600.y) >> 8u) * 5.9604644775390625e-08, float((_16652.x ^ _16652.y) >> 8u) * 5.9604644775390625e-08, _16440), _16413.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_16766.x ^ _16766.y) >> 8u) * 5.9604644775390625e-08, float((_16818.x ^ _16818.y) >> 8u) * 5.9604644775390625e-08, _16710), mix(float((_16870.x ^ _16870.y) >> 8u) * 5.9604644775390625e-08, float((_16922.x ^ _16922.y) >> 8u) * 5.9604644775390625e-08, _16710), _16683.y) - 0.5))));
                    float _11342 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_15146.x ^ _15146.y) >> 8u) * 5.9604644775390625e-08, float((_15198.x ^ _15198.y) >> 8u) * 5.9604644775390625e-08, _15090), mix(float((_15250.x ^ _15250.y) >> 8u) * 5.9604644775390625e-08, float((_15302.x ^ _15302.y) >> 8u) * 5.9604644775390625e-08, _15090), _15063.y)) + (0.4000000059604644775390625 * mix(mix(float((_15416.x ^ _15416.y) >> 8u) * 5.9604644775390625e-08, float((_15468.x ^ _15468.y) >> 8u) * 5.9604644775390625e-08, _15360), mix(float((_15520.x ^ _15520.y) >> 8u) * 5.9604644775390625e-08, float((_15572.x ^ _15572.y) >> 8u) * 5.9604644775390625e-08, _15360), _15333.y)));
                    float3 _11355 = mix(mix(mix(_11044, _11044 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_10886 * 0.89999997615814208984375)), _12499 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_11095)), ((_11332 * (1.0 - _11337)) * (0.800000011920928955078125 + _11342)) / fast::max(_1039._m0.xyz, float3(0.0500000007450580596923828125)), float3(_11136));
                    float4 _10648 = float4(_11355, fast::max(fast::max(fast::max(_10862 * 0.949999988079071044921875, _10886 * 0.550000011920928955078125) * (((step(0.0, _11058) * step(_11058, 1.0)) * step(0.0, _11065)) * step(_11065, 1.0)), _11095 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _11136))) * select(_4660._m8, _1039._m0, bool4((_1039._m32 & 8) != 0));
                    float4 _35547;
                    if (_10619)
                    {
                        float4 _32393 = _10648;
                        _32393.w = _10648.w * (1.0 - smoothstep(_1039._m24, _1039._m25, _4917));
                        _35547 = _32393;
                    }
                    else
                    {
                        _35547 = _10648;
                    }
                    if ((isunordered(_35547.w, 0.0040000001899898052215576171875) || _35547.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _10696 = mix(powr(fast::max((powr(fast::max(_35547.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _4978, float3(_1039._m19))) + (_35476 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875)), _366._m6.xyz, _5007);
                    float3 _35586;
                    if (_5021)
                    {
                        float3 _16955 = fast::normalize(_4660._m0 + _10113);
                        float4 _16989 = _938.sample(_938Smplr, float3(-_16955.x, _16955.yz));
                        float _17012 = fast::max(dot(_16955, _366._m31.xyz), 0.0);
                        float _17016 = 1.0 - abs(_16955.z);
                        float _35585;
                        do
                        {
                            if (_366._m7.z <= 0.0)
                            {
                                _35585 = 0.0;
                                break;
                            }
                            float3 _17071 = fast::normalize(_16955);
                            float _17073 = _17071.z;
                            float _35584;
                            if (_17073 > 0.0)
                            {
                                _35584 = fast::clamp((fast::max(_366._m35 - _10066, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_10066, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_17073 * _366._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _35584 = 1.0;
                            }
                            _35585 = (_10039 * (1.0 - smoothstep(0.0, _366._m7.z, _17073))) * mix(_35584, 1.0, _366._m36);
                            break;
                        } while(false);
                        _35586 = mix(_10696, mix((_16989.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_17012 * _17012) * _17012) * _17012) * _17016) * _17016) + (0.5 * powr(_17012, 64.0)))), _366._m6.xyz, float3(fast::max(_35585, _366._m6.w * _366._m30.w))), float3(_35530));
                    }
                    else
                    {
                        _35586 = _10696;
                    }
                    float4 _10708 = out.m_4692;
                    float3 _10714 = mix(_10708.xyz, _35586, float3(_35547.w));
                    out.m_4692.x = _10714.x;
                    out.m_4692.y = _10714.y;
                    out.m_4692.z = _10714.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5055 = (_1039._m14 & 6291456) != 0;
            bool _5061;
            if (_5055)
            {
                _5061 = _3956._m2 >= 0;
            }
            else
            {
                _5061 = _5055;
            }
            bool _5069;
            if (_5061)
            {
                _5069 = _3956._m3 != 0;
            }
            else
            {
                _5069 = _5061;
            }
            float2 _34281;
            if (_5061)
            {
                _34281 = gl_FragCoord.xy / float2(_366._m0.zw);
            }
            else
            {
                _34281 = _34278;
            }
            float2 _34288;
            if (_5069)
            {
                float2 _32405 = _34281;
                _32405.x = 1.0 - _34281.x;
                _34288 = _32405;
            }
            else
            {
                _34288 = _34281;
            }
            bool _5101;
            if (_5061)
            {
                _5101 = (_1039._m14 & 16384) == 16384;
            }
            else
            {
                _5101 = _5061;
            }
            float2 _34289;
            if (_5101)
            {
                float3 _5107 = fast::normalize(_4660._m3);
                float3 _17158 = float3(_34278, 1.0);
                float4 _17159 = _1015.sample(_1015Smplr, _17158.xy, uint(rint(_17158.z)));
                float2 _5139 = (fast::normalize(float3x3(_4660._m4, _4660._m5, _5107) * (((_17159.xyz * 2.0) - float3(1.0)) * float3(_1039._m9, _1039._m9, 1.0))) - _5107).xy * _1039._m23;
                float _5142 = -_5139.y;
                float2 _32408 = _5139;
                _32408.y = _5142;
                float2 _34285;
                if (_5069)
                {
                    _34285 = float2(-_5139.x, _5142);
                }
                else
                {
                    _34285 = _32408;
                }
                _34289 = _34288 + _34285;
            }
            else
            {
                _34289 = _34288;
            }
            float4 _34300;
            if (_5061)
            {
                float3 _5164 = float3(_34289, float(_3956._m2));
                _34300 = float4(_4894.sample(_4894Smplr, _5164.xy, uint(rint(_5164.z))).xyz, 1.0);
            }
            else
            {
                float4 _34301;
                if ((_1039._m14 & 33554432) == 33554432)
                {
                    float3 _17229 = transpose(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz)) * _366._m2[3].xyz;
                    float3 _17230 = -_17229;
                    float3 _17185 = fast::normalize(_4660._m0 + _17229);
                    float3 _17190 = faceforward(fast::normalize(_4660._m1), _17185, _4660._m1);
                    float _17195 = fast::clamp(1.0 + dot(_17190, _17185), 0.0, 1.0);
                    float3 _17198 = reflect(_17185, _17190);
                    float4 _17246 = _938.sample(_938Smplr, float3(-_17198.x, _17198.yz));
                    float _17269 = fast::max(dot(_17198, _366._m31.xyz), 0.0);
                    float _17273 = 1.0 - abs(_17198.z);
                    float _34299;
                    do
                    {
                        if (_366._m7.z <= 0.0)
                        {
                            _34299 = 0.0;
                            break;
                        }
                        float3 _17328 = fast::normalize(_17198);
                        float _17330 = _17328.z;
                        float _34298;
                        if (_17330 > 0.0)
                        {
                            float _17334 = _17230.z;
                            _34298 = fast::clamp((fast::max(_366._m35 - _17334, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_17334, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_17330 * _366._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34298 = 1.0;
                        }
                        _34299 = ((_366._m6.w * _366._m34) * (1.0 - smoothstep(0.0, _366._m7.z, _17330))) * mix(_34298, 1.0, _366._m36);
                        break;
                    } while(false);
                    float3 _17257 = mix((_17246.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_17269 * _17269) * _17269) * _17269) * _17273) * _17273) + (0.5 * powr(_17269, 64.0)))), _366._m6.xyz, float3(fast::max(_34299, _366._m6.w * _366._m30.w)));
                    _34301 = float4(_17257, mix(0.07999999821186065673828125, 1.0, (((_17195 * _17195) * _17195) * _17195) * _17195));
                }
                else
                {
                    float4 _34302;
                    if ((_1039._m14 & 67108864) == 67108864)
                    {
                        bool _5198 = (_1039._m14 & 16777216) == 16777216;
                        bool _5206;
                        if (_5198)
                        {
                            _5206 = _4917 >= _1039._m25;
                        }
                        else
                        {
                            _5206 = _5198;
                        }
                        if (_5206)
                        {
                            out.m_4692 = float4(0.0);
                            break;
                        }
                        float2 _17507 = float2(_4660._m0.x - _1039._m28, _1039._m29 - _4660._m0.y) * _1039._m30;
                        float2 _17511 = fast::clamp(_17507, float2(0.0), float2(1.0));
                        float4 _17514 = _1198.sample(_1198Smplr, _17511);
                        float2 _17516 = _4660._m0.xy * 1.7000000476837158203125;
                        float2 _18065 = fract(_17516);
                        int2 _18068 = int2(floor(_17516));
                        float2 _18076 = (_18065 * _18065) * (float2(3.0) - (_18065 * 2.0));
                        uint2 _18121 = (uint2(_18068) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18123 = _18121.y;
                        uint _18127 = _18121.x + (_18123 * 1664525u);
                        uint2 _36621 = uint2(_18127, _18123 + (_18127 * 1664525u));
                        uint2 _18140 = _36621 ^ (_36621 >> uint2(16u));
                        uint _18142 = _18140.y;
                        uint _18146 = _18140.x + (_18142 * 1664525u);
                        uint2 _36622 = uint2(_18146, _18142 + (_18146 * 1664525u));
                        uint2 _18159 = _36622 ^ (_36622 >> uint2(16u));
                        uint2 _18173 = (uint2(_18068 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18175 = _18173.y;
                        uint _18179 = _18173.x + (_18175 * 1664525u);
                        uint2 _36623 = uint2(_18179, _18175 + (_18179 * 1664525u));
                        uint2 _18192 = _36623 ^ (_36623 >> uint2(16u));
                        uint _18194 = _18192.y;
                        uint _18198 = _18192.x + (_18194 * 1664525u);
                        uint2 _36624 = uint2(_18198, _18194 + (_18198 * 1664525u));
                        uint2 _18211 = _36624 ^ (_36624 >> uint2(16u));
                        uint2 _18225 = (uint2(_18068 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18227 = _18225.y;
                        uint _18231 = _18225.x + (_18227 * 1664525u);
                        uint2 _36625 = uint2(_18231, _18227 + (_18231 * 1664525u));
                        uint2 _18244 = _36625 ^ (_36625 >> uint2(16u));
                        uint _18246 = _18244.y;
                        uint _18250 = _18244.x + (_18246 * 1664525u);
                        uint2 _36626 = uint2(_18250, _18246 + (_18250 * 1664525u));
                        uint2 _18263 = _36626 ^ (_36626 >> uint2(16u));
                        uint2 _18277 = (uint2(_18068 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18279 = _18277.y;
                        uint _18283 = _18277.x + (_18279 * 1664525u);
                        uint2 _36627 = uint2(_18283, _18279 + (_18283 * 1664525u));
                        uint2 _18296 = _36627 ^ (_36627 >> uint2(16u));
                        uint _18298 = _18296.y;
                        uint _18302 = _18296.x + (_18298 * 1664525u);
                        uint2 _36628 = uint2(_18302, _18298 + (_18302 * 1664525u));
                        uint2 _18315 = _36628 ^ (_36628 >> uint2(16u));
                        float _18103 = _18076.x;
                        float2 _17523 = (_4660._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _18335 = fract(_17523);
                        int2 _18338 = int2(floor(_17523));
                        float2 _18346 = (_18335 * _18335) * (float2(3.0) - (_18335 * 2.0));
                        uint2 _18391 = (uint2(_18338) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18393 = _18391.y;
                        uint _18397 = _18391.x + (_18393 * 1664525u);
                        uint2 _36629 = uint2(_18397, _18393 + (_18397 * 1664525u));
                        uint2 _18410 = _36629 ^ (_36629 >> uint2(16u));
                        uint _18412 = _18410.y;
                        uint _18416 = _18410.x + (_18412 * 1664525u);
                        uint2 _36630 = uint2(_18416, _18412 + (_18416 * 1664525u));
                        uint2 _18429 = _36630 ^ (_36630 >> uint2(16u));
                        uint2 _18443 = (uint2(_18338 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18445 = _18443.y;
                        uint _18449 = _18443.x + (_18445 * 1664525u);
                        uint2 _36631 = uint2(_18449, _18445 + (_18449 * 1664525u));
                        uint2 _18462 = _36631 ^ (_36631 >> uint2(16u));
                        uint _18464 = _18462.y;
                        uint _18468 = _18462.x + (_18464 * 1664525u);
                        uint2 _36632 = uint2(_18468, _18464 + (_18468 * 1664525u));
                        uint2 _18481 = _36632 ^ (_36632 >> uint2(16u));
                        uint2 _18495 = (uint2(_18338 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18497 = _18495.y;
                        uint _18501 = _18495.x + (_18497 * 1664525u);
                        uint2 _36633 = uint2(_18501, _18497 + (_18501 * 1664525u));
                        uint2 _18514 = _36633 ^ (_36633 >> uint2(16u));
                        uint _18516 = _18514.y;
                        uint _18520 = _18514.x + (_18516 * 1664525u);
                        uint2 _36634 = uint2(_18520, _18516 + (_18520 * 1664525u));
                        uint2 _18533 = _36634 ^ (_36634 >> uint2(16u));
                        uint2 _18547 = (uint2(_18338 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18549 = _18547.y;
                        uint _18553 = _18547.x + (_18549 * 1664525u);
                        uint2 _36635 = uint2(_18553, _18549 + (_18553 * 1664525u));
                        uint2 _18566 = _36635 ^ (_36635 >> uint2(16u));
                        uint _18568 = _18566.y;
                        uint _18572 = _18566.x + (_18568 * 1664525u);
                        uint2 _36636 = uint2(_18572, _18568 + (_18572 * 1664525u));
                        uint2 _18585 = _36636 ^ (_36636 >> uint2(16u));
                        float _18373 = _18346.x;
                        float _17532 = ((_17514.z * 255.0) - 128.0) * 0.25;
                        float _17535 = _17532 + (((mix(mix(float((_18159.x ^ _18159.y) >> 8u) * 5.9604644775390625e-08, float((_18211.x ^ _18211.y) >> 8u) * 5.9604644775390625e-08, _18103), mix(float((_18263.x ^ _18263.y) >> 8u) * 5.9604644775390625e-08, float((_18315.x ^ _18315.y) >> 8u) * 5.9604644775390625e-08, _18103), _18076.y) - 0.5) * 0.5) + ((mix(mix(float((_18429.x ^ _18429.y) >> 8u) * 5.9604644775390625e-08, float((_18481.x ^ _18481.y) >> 8u) * 5.9604644775390625e-08, _18373), mix(float((_18533.x ^ _18533.y) >> 8u) * 5.9604644775390625e-08, float((_18585.x ^ _18585.y) >> 8u) * 5.9604644775390625e-08, _18373), _18346.y) - 0.5) * 0.89999997615814208984375));
                        float _17538 = fast::max(fwidth(_17535), 0.0199999995529651641845703125);
                        float _17542 = _17514.x * 15.9375;
                        float _17547 = smoothstep(-_17538, _17538, _17535);
                        float2 _17551 = (_4660._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _18605 = fract(_17551);
                        int2 _18608 = int2(floor(_17551));
                        float2 _18616 = (_18605 * _18605) * (float2(3.0) - (_18605 * 2.0));
                        uint2 _18661 = (uint2(_18608) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18663 = _18661.y;
                        uint _18667 = _18661.x + (_18663 * 1664525u);
                        uint2 _36639 = uint2(_18667, _18663 + (_18667 * 1664525u));
                        uint2 _18680 = _36639 ^ (_36639 >> uint2(16u));
                        uint _18682 = _18680.y;
                        uint _18686 = _18680.x + (_18682 * 1664525u);
                        uint2 _36640 = uint2(_18686, _18682 + (_18686 * 1664525u));
                        uint2 _18699 = _36640 ^ (_36640 >> uint2(16u));
                        uint2 _18713 = (uint2(_18608 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18715 = _18713.y;
                        uint _18719 = _18713.x + (_18715 * 1664525u);
                        uint2 _36641 = uint2(_18719, _18715 + (_18719 * 1664525u));
                        uint2 _18732 = _36641 ^ (_36641 >> uint2(16u));
                        uint _18734 = _18732.y;
                        uint _18738 = _18732.x + (_18734 * 1664525u);
                        uint2 _36642 = uint2(_18738, _18734 + (_18738 * 1664525u));
                        uint2 _18751 = _36642 ^ (_36642 >> uint2(16u));
                        uint2 _18765 = (uint2(_18608 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18767 = _18765.y;
                        uint _18771 = _18765.x + (_18767 * 1664525u);
                        uint2 _36643 = uint2(_18771, _18767 + (_18771 * 1664525u));
                        uint2 _18784 = _36643 ^ (_36643 >> uint2(16u));
                        uint _18786 = _18784.y;
                        uint _18790 = _18784.x + (_18786 * 1664525u);
                        uint2 _36644 = uint2(_18790, _18786 + (_18790 * 1664525u));
                        uint2 _18803 = _36644 ^ (_36644 >> uint2(16u));
                        uint2 _18817 = (uint2(_18608 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18819 = _18817.y;
                        uint _18823 = _18817.x + (_18819 * 1664525u);
                        uint2 _36645 = uint2(_18823, _18819 + (_18823 * 1664525u));
                        uint2 _18836 = _36645 ^ (_36645 >> uint2(16u));
                        uint _18838 = _18836.y;
                        uint _18842 = _18836.x + (_18838 * 1664525u);
                        uint2 _36646 = uint2(_18842, _18838 + (_18842 * 1664525u));
                        uint2 _18855 = _36646 ^ (_36646 >> uint2(16u));
                        float _18643 = _18616.x;
                        float _18652 = mix(mix(float((_18699.x ^ _18699.y) >> 8u) * 5.9604644775390625e-08, float((_18751.x ^ _18751.y) >> 8u) * 5.9604644775390625e-08, _18643), mix(float((_18803.x ^ _18803.y) >> 8u) * 5.9604644775390625e-08, float((_18855.x ^ _18855.y) >> 8u) * 5.9604644775390625e-08, _18643), _18616.y);
                        float2 _17567 = (_4660._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _18875 = fract(_17567);
                        int2 _18878 = int2(floor(_17567));
                        float2 _18886 = (_18875 * _18875) * (float2(3.0) - (_18875 * 2.0));
                        uint2 _18931 = (uint2(_18878) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18933 = _18931.y;
                        uint _18937 = _18931.x + (_18933 * 1664525u);
                        uint2 _36647 = uint2(_18937, _18933 + (_18937 * 1664525u));
                        uint2 _18950 = _36647 ^ (_36647 >> uint2(16u));
                        uint _18952 = _18950.y;
                        uint _18956 = _18950.x + (_18952 * 1664525u);
                        uint2 _36648 = uint2(_18956, _18952 + (_18956 * 1664525u));
                        uint2 _18969 = _36648 ^ (_36648 >> uint2(16u));
                        uint2 _18983 = (uint2(_18878 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18985 = _18983.y;
                        uint _18989 = _18983.x + (_18985 * 1664525u);
                        uint2 _36649 = uint2(_18989, _18985 + (_18989 * 1664525u));
                        uint2 _19002 = _36649 ^ (_36649 >> uint2(16u));
                        uint _19004 = _19002.y;
                        uint _19008 = _19002.x + (_19004 * 1664525u);
                        uint2 _36650 = uint2(_19008, _19004 + (_19008 * 1664525u));
                        uint2 _19021 = _36650 ^ (_36650 >> uint2(16u));
                        uint2 _19035 = (uint2(_18878 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19037 = _19035.y;
                        uint _19041 = _19035.x + (_19037 * 1664525u);
                        uint2 _36651 = uint2(_19041, _19037 + (_19041 * 1664525u));
                        uint2 _19054 = _36651 ^ (_36651 >> uint2(16u));
                        uint _19056 = _19054.y;
                        uint _19060 = _19054.x + (_19056 * 1664525u);
                        uint2 _36652 = uint2(_19060, _19056 + (_19060 * 1664525u));
                        uint2 _19073 = _36652 ^ (_36652 >> uint2(16u));
                        uint2 _19087 = (uint2(_18878 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19089 = _19087.y;
                        uint _19093 = _19087.x + (_19089 * 1664525u);
                        uint2 _36653 = uint2(_19093, _19089 + (_19093 * 1664525u));
                        uint2 _19106 = _36653 ^ (_36653 >> uint2(16u));
                        uint _19108 = _19106.y;
                        uint _19112 = _19106.x + (_19108 * 1664525u);
                        uint2 _36654 = uint2(_19112, _19108 + (_19112 * 1664525u));
                        uint2 _19125 = _36654 ^ (_36654 >> uint2(16u));
                        float _18913 = _18886.x;
                        float _17571 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _18652), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _18652), _17535) * (1.0 - _17547)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_18969.x ^ _18969.y) >> 8u) * 5.9604644775390625e-08, float((_19021.x ^ _19021.y) >> 8u) * 5.9604644775390625e-08, _18913), mix(float((_19073.x ^ _19073.y) >> 8u) * 5.9604644775390625e-08, float((_19125.x ^ _19125.y) >> 8u) * 5.9604644775390625e-08, _18913), _18886.y)));
                        float2 _17573 = _4660._m0.xy * 0.23299999535083770751953125;
                        float2 _19140 = dfdx(_17573);
                        float2 _19142 = dfdy(_17573);
                        float _19147 = float(int2(_1194.get_width(), _1194.get_height()).x);
                        float _19161 = (0.5 * exp2(log2(fast::max(fast::max(length(_19140), length(_19142)) * _19147, 1.0)))) / _19147;
                        float2 _19169 = fast::clamp(fract(_17573), float2(_19161), float2(1.0 - _19161));
                        float3 _19184 = _1194.sample(_1194Smplr, float2(_19169.x, _19169.y * 0.5), gradient2d(_19140 * float2(1.0, 0.5), _19142 * float2(1.0, 0.5))).xyz;
                        float2 _17583 = (float2(_4660._m0.y, -_4660._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _19194 = dfdx(_17583);
                        float2 _19196 = dfdy(_17583);
                        float _19201 = float(int2(_1194.get_width(), _1194.get_height()).x);
                        float _19215 = (0.5 * exp2(log2(fast::max(fast::max(length(_19194), length(_19196)) * _19201, 1.0)))) / _19201;
                        float2 _19223 = fast::clamp(fract(_17583), float2(_19215), float2(1.0 - _19215));
                        float2 _17597 = float2(1.0) / float2(int2(_1198.get_width(), _1198.get_height()));
                        float2 _17602 = float2(_17597.x, 0.0);
                        float2 _17619 = float2(0.0, _17597.y);
                        float _17637 = floor((_17514.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _17658 = (_4660._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _19253 = fract(_17658);
                        int2 _19256 = int2(floor(_17658));
                        float2 _19264 = (_19253 * _19253) * (float2(3.0) - (_19253 * 2.0));
                        uint2 _19309 = (uint2(_19256) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19311 = _19309.y;
                        uint _19315 = _19309.x + (_19311 * 1664525u);
                        uint2 _36655 = uint2(_19315, _19311 + (_19315 * 1664525u));
                        uint2 _19328 = _36655 ^ (_36655 >> uint2(16u));
                        uint _19330 = _19328.y;
                        uint _19334 = _19328.x + (_19330 * 1664525u);
                        uint2 _36656 = uint2(_19334, _19330 + (_19334 * 1664525u));
                        uint2 _19347 = _36656 ^ (_36656 >> uint2(16u));
                        uint2 _19361 = (uint2(_19256 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19363 = _19361.y;
                        uint _19367 = _19361.x + (_19363 * 1664525u);
                        uint2 _36657 = uint2(_19367, _19363 + (_19367 * 1664525u));
                        uint2 _19380 = _36657 ^ (_36657 >> uint2(16u));
                        uint _19382 = _19380.y;
                        uint _19386 = _19380.x + (_19382 * 1664525u);
                        uint2 _36658 = uint2(_19386, _19382 + (_19386 * 1664525u));
                        uint2 _19399 = _36658 ^ (_36658 >> uint2(16u));
                        uint2 _19413 = (uint2(_19256 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19415 = _19413.y;
                        uint _19419 = _19413.x + (_19415 * 1664525u);
                        uint2 _36659 = uint2(_19419, _19415 + (_19419 * 1664525u));
                        uint2 _19432 = _36659 ^ (_36659 >> uint2(16u));
                        uint _19434 = _19432.y;
                        uint _19438 = _19432.x + (_19434 * 1664525u);
                        uint2 _36660 = uint2(_19438, _19434 + (_19438 * 1664525u));
                        uint2 _19451 = _36660 ^ (_36660 >> uint2(16u));
                        uint2 _19465 = (uint2(_19256 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19467 = _19465.y;
                        uint _19471 = _19465.x + (_19467 * 1664525u);
                        uint2 _36661 = uint2(_19471, _19467 + (_19471 * 1664525u));
                        uint2 _19484 = _36661 ^ (_36661 >> uint2(16u));
                        uint _19486 = _19484.y;
                        uint _19490 = _19484.x + (_19486 * 1664525u);
                        uint2 _36662 = uint2(_19490, _19486 + (_19490 * 1664525u));
                        uint2 _19503 = _36662 ^ (_36662 >> uint2(16u));
                        float _19291 = _19264.x;
                        float _17662 = ((_17542 - _17532) * ((dot(float2(_1198.sample(_1198Smplr, (_17511 + _17602)).z - _1198.sample(_1198Smplr, (_17511 - _17602)).z, _1198.sample(_1198Smplr, (_17511 - _17619)).z - _1198.sample(_1198Smplr, (_17511 + _17619)).z), float2(-sin(_17637), cos(_17637))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_19347.x ^ _19347.y) >> 8u) * 5.9604644775390625e-08, float((_19399.x ^ _19399.y) >> 8u) * 5.9604644775390625e-08, _19291), mix(float((_19451.x ^ _19451.y) >> 8u) * 5.9604644775390625e-08, float((_19503.x ^ _19503.y) >> 8u) * 5.9604644775390625e-08, _19291), _19264.y) - 0.5));
                        float _17665 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _17542);
                        float2 _17679 = (_4660._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _19523 = fract(_17679);
                        int2 _19526 = int2(floor(_17679));
                        float2 _19534 = (_19523 * _19523) * (float2(3.0) - (_19523 * 2.0));
                        uint2 _19579 = (uint2(_19526) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19581 = _19579.y;
                        uint _19585 = _19579.x + (_19581 * 1664525u);
                        uint2 _36663 = uint2(_19585, _19581 + (_19585 * 1664525u));
                        uint2 _19598 = _36663 ^ (_36663 >> uint2(16u));
                        uint _19600 = _19598.y;
                        uint _19604 = _19598.x + (_19600 * 1664525u);
                        uint2 _36664 = uint2(_19604, _19600 + (_19604 * 1664525u));
                        uint2 _19617 = _36664 ^ (_36664 >> uint2(16u));
                        uint2 _19631 = (uint2(_19526 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19633 = _19631.y;
                        uint _19637 = _19631.x + (_19633 * 1664525u);
                        uint2 _36665 = uint2(_19637, _19633 + (_19637 * 1664525u));
                        uint2 _19650 = _36665 ^ (_36665 >> uint2(16u));
                        uint _19652 = _19650.y;
                        uint _19656 = _19650.x + (_19652 * 1664525u);
                        uint2 _36666 = uint2(_19656, _19652 + (_19656 * 1664525u));
                        uint2 _19669 = _36666 ^ (_36666 >> uint2(16u));
                        uint2 _19683 = (uint2(_19526 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19685 = _19683.y;
                        uint _19689 = _19683.x + (_19685 * 1664525u);
                        uint2 _36667 = uint2(_19689, _19685 + (_19689 * 1664525u));
                        uint2 _19702 = _36667 ^ (_36667 >> uint2(16u));
                        uint _19704 = _19702.y;
                        uint _19708 = _19702.x + (_19704 * 1664525u);
                        uint2 _36668 = uint2(_19708, _19704 + (_19708 * 1664525u));
                        uint2 _19721 = _36668 ^ (_36668 >> uint2(16u));
                        uint2 _19735 = (uint2(_19526 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19737 = _19735.y;
                        uint _19741 = _19735.x + (_19737 * 1664525u);
                        uint2 _36669 = uint2(_19741, _19737 + (_19741 * 1664525u));
                        uint2 _19754 = _36669 ^ (_36669 >> uint2(16u));
                        uint _19756 = _19754.y;
                        uint _19760 = _19754.x + (_19756 * 1664525u);
                        uint2 _36670 = uint2(_19760, _19756 + (_19760 * 1664525u));
                        uint2 _19773 = _36670 ^ (_36670 >> uint2(16u));
                        float _19561 = _19534.x;
                        float2 _17694 = (_4660._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _19793 = fract(_17694);
                        int2 _19796 = int2(floor(_17694));
                        float2 _19804 = (_19793 * _19793) * (float2(3.0) - (_19793 * 2.0));
                        uint2 _19849 = (uint2(_19796) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19851 = _19849.y;
                        uint _19855 = _19849.x + (_19851 * 1664525u);
                        uint2 _36671 = uint2(_19855, _19851 + (_19855 * 1664525u));
                        uint2 _19868 = _36671 ^ (_36671 >> uint2(16u));
                        uint _19870 = _19868.y;
                        uint _19874 = _19868.x + (_19870 * 1664525u);
                        uint2 _36672 = uint2(_19874, _19870 + (_19874 * 1664525u));
                        uint2 _19887 = _36672 ^ (_36672 >> uint2(16u));
                        uint2 _19901 = (uint2(_19796 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19903 = _19901.y;
                        uint _19907 = _19901.x + (_19903 * 1664525u);
                        uint2 _36673 = uint2(_19907, _19903 + (_19907 * 1664525u));
                        uint2 _19920 = _36673 ^ (_36673 >> uint2(16u));
                        uint _19922 = _19920.y;
                        uint _19926 = _19920.x + (_19922 * 1664525u);
                        uint2 _36674 = uint2(_19926, _19922 + (_19926 * 1664525u));
                        uint2 _19939 = _36674 ^ (_36674 >> uint2(16u));
                        uint2 _19953 = (uint2(_19796 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19955 = _19953.y;
                        uint _19959 = _19953.x + (_19955 * 1664525u);
                        uint2 _36675 = uint2(_19959, _19955 + (_19959 * 1664525u));
                        uint2 _19972 = _36675 ^ (_36675 >> uint2(16u));
                        uint _19974 = _19972.y;
                        uint _19978 = _19972.x + (_19974 * 1664525u);
                        uint2 _36676 = uint2(_19978, _19974 + (_19978 * 1664525u));
                        uint2 _19991 = _36676 ^ (_36676 >> uint2(16u));
                        uint2 _20005 = (uint2(_19796 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20007 = _20005.y;
                        uint _20011 = _20005.x + (_20007 * 1664525u);
                        uint2 _36677 = uint2(_20011, _20007 + (_20011 * 1664525u));
                        uint2 _20024 = _36677 ^ (_36677 >> uint2(16u));
                        uint _20026 = _20024.y;
                        uint _20030 = _20024.x + (_20026 * 1664525u);
                        uint2 _36678 = uint2(_20030, _20026 + (_20030 * 1664525u));
                        uint2 _20043 = _36678 ^ (_36678 >> uint2(16u));
                        float _19831 = _19804.x;
                        float2 _17700 = (_4660._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _20063 = fract(_17700);
                        int2 _20066 = int2(floor(_17700));
                        float2 _20074 = (_20063 * _20063) * (float2(3.0) - (_20063 * 2.0));
                        uint2 _20119 = (uint2(_20066) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20121 = _20119.y;
                        uint _20125 = _20119.x + (_20121 * 1664525u);
                        uint2 _36679 = uint2(_20125, _20121 + (_20125 * 1664525u));
                        uint2 _20138 = _36679 ^ (_36679 >> uint2(16u));
                        uint _20140 = _20138.y;
                        uint _20144 = _20138.x + (_20140 * 1664525u);
                        uint2 _36680 = uint2(_20144, _20140 + (_20144 * 1664525u));
                        uint2 _20157 = _36680 ^ (_36680 >> uint2(16u));
                        uint2 _20171 = (uint2(_20066 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20173 = _20171.y;
                        uint _20177 = _20171.x + (_20173 * 1664525u);
                        uint2 _36681 = uint2(_20177, _20173 + (_20177 * 1664525u));
                        uint2 _20190 = _36681 ^ (_36681 >> uint2(16u));
                        uint _20192 = _20190.y;
                        uint _20196 = _20190.x + (_20192 * 1664525u);
                        uint2 _36682 = uint2(_20196, _20192 + (_20196 * 1664525u));
                        uint2 _20209 = _36682 ^ (_36682 >> uint2(16u));
                        uint2 _20223 = (uint2(_20066 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20225 = _20223.y;
                        uint _20229 = _20223.x + (_20225 * 1664525u);
                        uint2 _36683 = uint2(_20229, _20225 + (_20229 * 1664525u));
                        uint2 _20242 = _36683 ^ (_36683 >> uint2(16u));
                        uint _20244 = _20242.y;
                        uint _20248 = _20242.x + (_20244 * 1664525u);
                        uint2 _36684 = uint2(_20248, _20244 + (_20248 * 1664525u));
                        uint2 _20261 = _36684 ^ (_36684 >> uint2(16u));
                        uint2 _20275 = (uint2(_20066 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20277 = _20275.y;
                        uint _20281 = _20275.x + (_20277 * 1664525u);
                        uint2 _36685 = uint2(_20281, _20277 + (_20281 * 1664525u));
                        uint2 _20294 = _36685 ^ (_36685 >> uint2(16u));
                        uint _20296 = _20294.y;
                        uint _20300 = _20294.x + (_20296 * 1664525u);
                        uint2 _36686 = uint2(_20300, _20296 + (_20300 * 1664525u));
                        uint2 _20313 = _36686 ^ (_36686 >> uint2(16u));
                        float _20101 = _20074.x;
                        float _17717 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_17662))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _17542))) * _17665) * _17547) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_19887.x ^ _19887.y) >> 8u) * 5.9604644775390625e-08, float((_19939.x ^ _19939.y) >> 8u) * 5.9604644775390625e-08, _19831), mix(float((_19991.x ^ _19991.y) >> 8u) * 5.9604644775390625e-08, float((_20043.x ^ _20043.y) >> 8u) * 5.9604644775390625e-08, _19831), _19804.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_20157.x ^ _20157.y) >> 8u) * 5.9604644775390625e-08, float((_20209.x ^ _20209.y) >> 8u) * 5.9604644775390625e-08, _20101), mix(float((_20261.x ^ _20261.y) >> 8u) * 5.9604644775390625e-08, float((_20313.x ^ _20313.y) >> 8u) * 5.9604644775390625e-08, _20101), _20074.y)));
                        float3 _17722 = (_19184 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1194.sample(_1194Smplr, float2(_19223.x, _19223.y * 0.5), gradient2d(_19194 * float2(1.0, 0.5), _19196 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_17662 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_17662 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_19617.x ^ _19617.y) >> 8u) * 5.9604644775390625e-08, float((_19669.x ^ _19669.y) >> 8u) * 5.9604644775390625e-08, _19561), mix(float((_19721.x ^ _19721.y) >> 8u) * 5.9604644775390625e-08, float((_19773.x ^ _19773.y) >> 8u) * 5.9604644775390625e-08, _19561), _19534.y))) * _17665) * _17547)));
                        float3 _17729 = mix(_17722, _17722 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _17717));
                        float _17743 = _17507.x;
                        float _17750 = _17507.y;
                        float _17762 = _17514.w * 63.75;
                        float2 _17766 = (_4660._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _20333 = fract(_17766);
                        int2 _20336 = int2(floor(_17766));
                        float2 _20344 = (_20333 * _20333) * (float2(3.0) - (_20333 * 2.0));
                        uint2 _20389 = (uint2(_20336) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20391 = _20389.y;
                        uint _20395 = _20389.x + (_20391 * 1664525u);
                        uint2 _36688 = uint2(_20395, _20391 + (_20395 * 1664525u));
                        uint2 _20408 = _36688 ^ (_36688 >> uint2(16u));
                        uint _20410 = _20408.y;
                        uint _20414 = _20408.x + (_20410 * 1664525u);
                        uint2 _36689 = uint2(_20414, _20410 + (_20414 * 1664525u));
                        uint2 _20427 = _36689 ^ (_36689 >> uint2(16u));
                        uint2 _20441 = (uint2(_20336 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20443 = _20441.y;
                        uint _20447 = _20441.x + (_20443 * 1664525u);
                        uint2 _36690 = uint2(_20447, _20443 + (_20447 * 1664525u));
                        uint2 _20460 = _36690 ^ (_36690 >> uint2(16u));
                        uint _20462 = _20460.y;
                        uint _20466 = _20460.x + (_20462 * 1664525u);
                        uint2 _36691 = uint2(_20466, _20462 + (_20466 * 1664525u));
                        uint2 _20479 = _36691 ^ (_36691 >> uint2(16u));
                        uint2 _20493 = (uint2(_20336 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20495 = _20493.y;
                        uint _20499 = _20493.x + (_20495 * 1664525u);
                        uint2 _36692 = uint2(_20499, _20495 + (_20499 * 1664525u));
                        uint2 _20512 = _36692 ^ (_36692 >> uint2(16u));
                        uint _20514 = _20512.y;
                        uint _20518 = _20512.x + (_20514 * 1664525u);
                        uint2 _36693 = uint2(_20518, _20514 + (_20518 * 1664525u));
                        uint2 _20531 = _36693 ^ (_36693 >> uint2(16u));
                        uint2 _20545 = (uint2(_20336 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20547 = _20545.y;
                        uint _20551 = _20545.x + (_20547 * 1664525u);
                        uint2 _36694 = uint2(_20551, _20547 + (_20551 * 1664525u));
                        uint2 _20564 = _36694 ^ (_36694 >> uint2(16u));
                        uint _20566 = _20564.y;
                        uint _20570 = _20564.x + (_20566 * 1664525u);
                        uint2 _36695 = uint2(_20570, _20566 + (_20570 * 1664525u));
                        uint2 _20583 = _36695 ^ (_36695 >> uint2(16u));
                        float _20371 = _20344.x;
                        float _17769 = (mix(mix(float((_20427.x ^ _20427.y) >> 8u) * 5.9604644775390625e-08, float((_20479.x ^ _20479.y) >> 8u) * 5.9604644775390625e-08, _20371), mix(float((_20531.x ^ _20531.y) >> 8u) * 5.9604644775390625e-08, float((_20583.x ^ _20583.y) >> 8u) * 5.9604644775390625e-08, _20371), _20344.y) - 0.5) * 1.60000002384185791015625;
                        float _17780 = (1.0 - smoothstep(1.0 + _17769, 3.0 + _17769, _17762)) * (1.0 - step(60.0, _17762));
                        float3 _17792 = fast::normalize(_4660._m1);
                        float2 _17796 = (_4660._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _20603 = fract(_17796);
                        int2 _20606 = int2(floor(_17796));
                        float2 _20614 = (_20603 * _20603) * (float2(3.0) - (_20603 * 2.0));
                        uint2 _20659 = (uint2(_20606) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20661 = _20659.y;
                        uint _20665 = _20659.x + (_20661 * 1664525u);
                        uint2 _36696 = uint2(_20665, _20661 + (_20665 * 1664525u));
                        uint2 _20678 = _36696 ^ (_36696 >> uint2(16u));
                        uint _20680 = _20678.y;
                        uint _20684 = _20678.x + (_20680 * 1664525u);
                        uint2 _36697 = uint2(_20684, _20680 + (_20684 * 1664525u));
                        uint2 _20697 = _36697 ^ (_36697 >> uint2(16u));
                        uint2 _20711 = (uint2(_20606 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20713 = _20711.y;
                        uint _20717 = _20711.x + (_20713 * 1664525u);
                        uint2 _36698 = uint2(_20717, _20713 + (_20717 * 1664525u));
                        uint2 _20730 = _36698 ^ (_36698 >> uint2(16u));
                        uint _20732 = _20730.y;
                        uint _20736 = _20730.x + (_20732 * 1664525u);
                        uint2 _36699 = uint2(_20736, _20732 + (_20736 * 1664525u));
                        uint2 _20749 = _36699 ^ (_36699 >> uint2(16u));
                        uint2 _20763 = (uint2(_20606 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20765 = _20763.y;
                        uint _20769 = _20763.x + (_20765 * 1664525u);
                        uint2 _36700 = uint2(_20769, _20765 + (_20769 * 1664525u));
                        uint2 _20782 = _36700 ^ (_36700 >> uint2(16u));
                        uint _20784 = _20782.y;
                        uint _20788 = _20782.x + (_20784 * 1664525u);
                        uint2 _36701 = uint2(_20788, _20784 + (_20788 * 1664525u));
                        uint2 _20801 = _36701 ^ (_36701 >> uint2(16u));
                        uint2 _20815 = (uint2(_20606 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20817 = _20815.y;
                        uint _20821 = _20815.x + (_20817 * 1664525u);
                        uint2 _36702 = uint2(_20821, _20817 + (_20821 * 1664525u));
                        uint2 _20834 = _36702 ^ (_36702 >> uint2(16u));
                        uint _20836 = _20834.y;
                        uint _20840 = _20834.x + (_20836 * 1664525u);
                        uint2 _36703 = uint2(_20840, _20836 + (_20840 * 1664525u));
                        uint2 _20853 = _36703 ^ (_36703 >> uint2(16u));
                        float _20641 = _20614.x;
                        float2 _17803 = (_4660._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _20873 = fract(_17803);
                        int2 _20876 = int2(floor(_17803));
                        float2 _20884 = (_20873 * _20873) * (float2(3.0) - (_20873 * 2.0));
                        uint2 _20929 = (uint2(_20876) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20931 = _20929.y;
                        uint _20935 = _20929.x + (_20931 * 1664525u);
                        uint2 _36704 = uint2(_20935, _20931 + (_20935 * 1664525u));
                        uint2 _20948 = _36704 ^ (_36704 >> uint2(16u));
                        uint _20950 = _20948.y;
                        uint _20954 = _20948.x + (_20950 * 1664525u);
                        uint2 _36705 = uint2(_20954, _20950 + (_20954 * 1664525u));
                        uint2 _20967 = _36705 ^ (_36705 >> uint2(16u));
                        uint2 _20981 = (uint2(_20876 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20983 = _20981.y;
                        uint _20987 = _20981.x + (_20983 * 1664525u);
                        uint2 _36706 = uint2(_20987, _20983 + (_20987 * 1664525u));
                        uint2 _21000 = _36706 ^ (_36706 >> uint2(16u));
                        uint _21002 = _21000.y;
                        uint _21006 = _21000.x + (_21002 * 1664525u);
                        uint2 _36707 = uint2(_21006, _21002 + (_21006 * 1664525u));
                        uint2 _21019 = _36707 ^ (_36707 >> uint2(16u));
                        uint2 _21033 = (uint2(_20876 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21035 = _21033.y;
                        uint _21039 = _21033.x + (_21035 * 1664525u);
                        uint2 _36708 = uint2(_21039, _21035 + (_21039 * 1664525u));
                        uint2 _21052 = _36708 ^ (_36708 >> uint2(16u));
                        uint _21054 = _21052.y;
                        uint _21058 = _21052.x + (_21054 * 1664525u);
                        uint2 _36709 = uint2(_21058, _21054 + (_21058 * 1664525u));
                        uint2 _21071 = _36709 ^ (_36709 >> uint2(16u));
                        uint2 _21085 = (uint2(_20876 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21087 = _21085.y;
                        uint _21091 = _21085.x + (_21087 * 1664525u);
                        uint2 _36710 = uint2(_21091, _21087 + (_21091 * 1664525u));
                        uint2 _21104 = _36710 ^ (_36710 >> uint2(16u));
                        uint _21106 = _21104.y;
                        uint _21110 = _21104.x + (_21106 * 1664525u);
                        uint2 _36711 = uint2(_21110, _21106 + (_21110 * 1664525u));
                        uint2 _21123 = _36711 ^ (_36711 >> uint2(16u));
                        float _20911 = _20884.x;
                        float2 _17811 = (_4660._m0.xy * 9.0) + float2(71.0);
                        float2 _21143 = fract(_17811);
                        int2 _21146 = int2(floor(_17811));
                        float2 _21154 = (_21143 * _21143) * (float2(3.0) - (_21143 * 2.0));
                        uint2 _21199 = (uint2(_21146) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21201 = _21199.y;
                        uint _21205 = _21199.x + (_21201 * 1664525u);
                        uint2 _36712 = uint2(_21205, _21201 + (_21205 * 1664525u));
                        uint2 _21218 = _36712 ^ (_36712 >> uint2(16u));
                        uint _21220 = _21218.y;
                        uint _21224 = _21218.x + (_21220 * 1664525u);
                        uint2 _36713 = uint2(_21224, _21220 + (_21224 * 1664525u));
                        uint2 _21237 = _36713 ^ (_36713 >> uint2(16u));
                        uint2 _21251 = (uint2(_21146 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21253 = _21251.y;
                        uint _21257 = _21251.x + (_21253 * 1664525u);
                        uint2 _36714 = uint2(_21257, _21253 + (_21257 * 1664525u));
                        uint2 _21270 = _36714 ^ (_36714 >> uint2(16u));
                        uint _21272 = _21270.y;
                        uint _21276 = _21270.x + (_21272 * 1664525u);
                        uint2 _36715 = uint2(_21276, _21272 + (_21276 * 1664525u));
                        uint2 _21289 = _36715 ^ (_36715 >> uint2(16u));
                        uint2 _21303 = (uint2(_21146 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21305 = _21303.y;
                        uint _21309 = _21303.x + (_21305 * 1664525u);
                        uint2 _36716 = uint2(_21309, _21305 + (_21309 * 1664525u));
                        uint2 _21322 = _36716 ^ (_36716 >> uint2(16u));
                        uint _21324 = _21322.y;
                        uint _21328 = _21322.x + (_21324 * 1664525u);
                        uint2 _36717 = uint2(_21328, _21324 + (_21328 * 1664525u));
                        uint2 _21341 = _36717 ^ (_36717 >> uint2(16u));
                        uint2 _21355 = (uint2(_21146 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21357 = _21355.y;
                        uint _21361 = _21355.x + (_21357 * 1664525u);
                        uint2 _36718 = uint2(_21361, _21357 + (_21361 * 1664525u));
                        uint2 _21374 = _36718 ^ (_36718 >> uint2(16u));
                        uint _21376 = _21374.y;
                        uint _21380 = _21374.x + (_21376 * 1664525u);
                        uint2 _36719 = uint2(_21380, _21376 + (_21380 * 1664525u));
                        uint2 _21393 = _36719 ^ (_36719 >> uint2(16u));
                        float _21181 = _21154.x;
                        float _17815 = (((mix(mix(float((_20697.x ^ _20697.y) >> 8u) * 5.9604644775390625e-08, float((_20749.x ^ _20749.y) >> 8u) * 5.9604644775390625e-08, _20641), mix(float((_20801.x ^ _20801.y) >> 8u) * 5.9604644775390625e-08, float((_20853.x ^ _20853.y) >> 8u) * 5.9604644775390625e-08, _20641), _20614.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_20967.x ^ _20967.y) >> 8u) * 5.9604644775390625e-08, float((_21019.x ^ _21019.y) >> 8u) * 5.9604644775390625e-08, _20911), mix(float((_21071.x ^ _21071.y) >> 8u) * 5.9604644775390625e-08, float((_21123.x ^ _21123.y) >> 8u) * 5.9604644775390625e-08, _20911), _20884.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_21237.x ^ _21237.y) >> 8u) * 5.9604644775390625e-08, float((_21289.x ^ _21289.y) >> 8u) * 5.9604644775390625e-08, _21181), mix(float((_21341.x ^ _21341.y) >> 8u) * 5.9604644775390625e-08, float((_21393.x ^ _21393.y) >> 8u) * 5.9604644775390625e-08, _21181), _21154.y) - 0.5) * 0.02999999932944774627685546875);
                        float _17818 = _17792.z;
                        float _17821 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _17818 + fast::clamp(_17815, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _17825 = powr(abs(_17792.xy), float2(4.0));
                        float2 _17834 = _17825 / float2((_17825.x + _17825.y) + 9.9999997473787516355514526367188e-05);
                        float _17840 = _17834.x;
                        float _17841 = mix(_4660._m0.y, _4660._m0.x, _17840);
                        float2 _17852 = float2(_4660._m0.xz);
                        float2 _17853 = _17852 * 0.20000000298023223876953125;
                        float2 _21408 = dfdx(_17853);
                        float2 _21410 = dfdy(_17853);
                        float _21415 = float(int2(_1194.get_width(), _1194.get_height()).x);
                        float _21429 = (0.5 * exp2(log2(fast::max(fast::max(length(_21408), length(_21410)) * _21415, 1.0)))) / _21415;
                        float2 _21437 = fast::clamp(fract(_17853), float2(_21429), float2(1.0 - _21429));
                        float2 _17859 = float2(_4660._m0.yz);
                        float2 _17860 = _17859 * 0.20000000298023223876953125;
                        float2 _21462 = dfdx(_17860);
                        float2 _21464 = dfdy(_17860);
                        float _21469 = float(int2(_1194.get_width(), _1194.get_height()).x);
                        float _21483 = (0.5 * exp2(log2(fast::max(fast::max(length(_21462), length(_21464)) * _21469, 1.0)))) / _21469;
                        float2 _21491 = fast::clamp(fract(_17860), float2(_21483), float2(1.0 - _21483));
                        float3 _17864 = float3(_17840);
                        float2 _17867 = _4660._m0.xy * 0.20000000298023223876953125;
                        float2 _21516 = dfdx(_17867);
                        float2 _21518 = dfdy(_17867);
                        float _21523 = float(int2(_1194.get_width(), _1194.get_height()).x);
                        float _21537 = (0.5 * exp2(log2(fast::max(fast::max(length(_21516), length(_21518)) * _21523, 1.0)))) / _21523;
                        float2 _21545 = fast::clamp(fract(_17867), float2(_21537), float2(1.0 - _21537));
                        float3 _17870 = float3(smoothstep(0.5, 0.800000011920928955078125, _17818));
                        float2 _17879 = (_17852 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _21570 = dfdx(_17879);
                        float2 _21572 = dfdy(_17879);
                        float _21577 = float(int2(_1194.get_width(), _1194.get_height()).x);
                        float _21591 = (0.5 * exp2(log2(fast::max(fast::max(length(_21570), length(_21572)) * _21577, 1.0)))) / _21577;
                        float2 _21599 = fast::clamp(fract(_17879), float2(_21591), float2(1.0 - _21591));
                        float2 _17888 = (_17859 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _21624 = dfdx(_17888);
                        float2 _21626 = dfdy(_17888);
                        float _21631 = float(int2(_1194.get_width(), _1194.get_height()).x);
                        float _21645 = (0.5 * exp2(log2(fast::max(fast::max(length(_21624), length(_21626)) * _21631, 1.0)))) / _21631;
                        float2 _21653 = fast::clamp(fract(_17888), float2(_21645), float2(1.0 - _21645));
                        float2 _17897 = (_4660._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _21678 = dfdx(_17897);
                        float2 _21680 = dfdy(_17897);
                        float _21685 = float(int2(_1194.get_width(), _1194.get_height()).x);
                        float _21699 = (0.5 * exp2(log2(fast::max(fast::max(length(_21678), length(_21680)) * _21685, 1.0)))) / _21685;
                        float2 _21707 = fast::clamp(fract(_17897), float2(_21699), float2(1.0 - _21699));
                        float2 _17905 = (_4660._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _21737 = fract(_17905);
                        int2 _21740 = int2(floor(_17905));
                        float2 _21748 = (_21737 * _21737) * (float2(3.0) - (_21737 * 2.0));
                        uint2 _21793 = (uint2(_21740) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21795 = _21793.y;
                        uint _21799 = _21793.x + (_21795 * 1664525u);
                        uint2 _36720 = uint2(_21799, _21795 + (_21799 * 1664525u));
                        uint2 _21812 = _36720 ^ (_36720 >> uint2(16u));
                        uint _21814 = _21812.y;
                        uint _21818 = _21812.x + (_21814 * 1664525u);
                        uint2 _36721 = uint2(_21818, _21814 + (_21818 * 1664525u));
                        uint2 _21831 = _36721 ^ (_36721 >> uint2(16u));
                        uint2 _21845 = (uint2(_21740 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21847 = _21845.y;
                        uint _21851 = _21845.x + (_21847 * 1664525u);
                        uint2 _36722 = uint2(_21851, _21847 + (_21851 * 1664525u));
                        uint2 _21864 = _36722 ^ (_36722 >> uint2(16u));
                        uint _21866 = _21864.y;
                        uint _21870 = _21864.x + (_21866 * 1664525u);
                        uint2 _36723 = uint2(_21870, _21866 + (_21870 * 1664525u));
                        uint2 _21883 = _36723 ^ (_36723 >> uint2(16u));
                        uint2 _21897 = (uint2(_21740 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21899 = _21897.y;
                        uint _21903 = _21897.x + (_21899 * 1664525u);
                        uint2 _36724 = uint2(_21903, _21899 + (_21903 * 1664525u));
                        uint2 _21916 = _36724 ^ (_36724 >> uint2(16u));
                        uint _21918 = _21916.y;
                        uint _21922 = _21916.x + (_21918 * 1664525u);
                        uint2 _36725 = uint2(_21922, _21918 + (_21922 * 1664525u));
                        uint2 _21935 = _36725 ^ (_36725 >> uint2(16u));
                        uint2 _21949 = (uint2(_21740 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21951 = _21949.y;
                        uint _21955 = _21949.x + (_21951 * 1664525u);
                        uint2 _36726 = uint2(_21955, _21951 + (_21955 * 1664525u));
                        uint2 _21968 = _36726 ^ (_36726 >> uint2(16u));
                        uint _21970 = _21968.y;
                        uint _21974 = _21968.x + (_21970 * 1664525u);
                        uint2 _36727 = uint2(_21974, _21970 + (_21974 * 1664525u));
                        uint2 _21987 = _36727 ^ (_36727 >> uint2(16u));
                        float _21775 = _21748.x;
                        float2 _17918 = (float2(_4660._m0.x + _4660._m0.y, _4660._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _22007 = fract(_17918);
                        int2 _22010 = int2(floor(_17918));
                        float2 _22018 = (_22007 * _22007) * (float2(3.0) - (_22007 * 2.0));
                        uint2 _22063 = (uint2(_22010) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22065 = _22063.y;
                        uint _22069 = _22063.x + (_22065 * 1664525u);
                        uint2 _36728 = uint2(_22069, _22065 + (_22069 * 1664525u));
                        uint2 _22082 = _36728 ^ (_36728 >> uint2(16u));
                        uint _22084 = _22082.y;
                        uint _22088 = _22082.x + (_22084 * 1664525u);
                        uint2 _36729 = uint2(_22088, _22084 + (_22088 * 1664525u));
                        uint2 _22101 = _36729 ^ (_36729 >> uint2(16u));
                        uint2 _22115 = (uint2(_22010 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22117 = _22115.y;
                        uint _22121 = _22115.x + (_22117 * 1664525u);
                        uint2 _36730 = uint2(_22121, _22117 + (_22121 * 1664525u));
                        uint2 _22134 = _36730 ^ (_36730 >> uint2(16u));
                        uint _22136 = _22134.y;
                        uint _22140 = _22134.x + (_22136 * 1664525u);
                        uint2 _36731 = uint2(_22140, _22136 + (_22140 * 1664525u));
                        uint2 _22153 = _36731 ^ (_36731 >> uint2(16u));
                        uint2 _22167 = (uint2(_22010 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22169 = _22167.y;
                        uint _22173 = _22167.x + (_22169 * 1664525u);
                        uint2 _36732 = uint2(_22173, _22169 + (_22173 * 1664525u));
                        uint2 _22186 = _36732 ^ (_36732 >> uint2(16u));
                        uint _22188 = _22186.y;
                        uint _22192 = _22186.x + (_22188 * 1664525u);
                        uint2 _36733 = uint2(_22192, _22188 + (_22192 * 1664525u));
                        uint2 _22205 = _36733 ^ (_36733 >> uint2(16u));
                        uint2 _22219 = (uint2(_22010 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22221 = _22219.y;
                        uint _22225 = _22219.x + (_22221 * 1664525u);
                        uint2 _36734 = uint2(_22225, _22221 + (_22225 * 1664525u));
                        uint2 _22238 = _36734 ^ (_36734 >> uint2(16u));
                        uint _22240 = _22238.y;
                        uint _22244 = _22238.x + (_22240 * 1664525u);
                        uint2 _36735 = uint2(_22244, _22240 + (_22244 * 1664525u));
                        uint2 _22257 = _36735 ^ (_36735 >> uint2(16u));
                        float _22045 = _22018.x;
                        float2 _17941 = float2(_17841 * 0.17000000178813934326171875, _4660._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _22277 = fract(_17941);
                        int2 _22280 = int2(floor(_17941));
                        float2 _22288 = (_22277 * _22277) * (float2(3.0) - (_22277 * 2.0));
                        uint2 _22333 = (uint2(_22280) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22335 = _22333.y;
                        uint _22339 = _22333.x + (_22335 * 1664525u);
                        uint2 _36736 = uint2(_22339, _22335 + (_22339 * 1664525u));
                        uint2 _22352 = _36736 ^ (_36736 >> uint2(16u));
                        uint _22354 = _22352.y;
                        uint _22358 = _22352.x + (_22354 * 1664525u);
                        uint2 _36737 = uint2(_22358, _22354 + (_22358 * 1664525u));
                        uint2 _22371 = _36737 ^ (_36737 >> uint2(16u));
                        uint2 _22385 = (uint2(_22280 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22387 = _22385.y;
                        uint _22391 = _22385.x + (_22387 * 1664525u);
                        uint2 _36738 = uint2(_22391, _22387 + (_22391 * 1664525u));
                        uint2 _22404 = _36738 ^ (_36738 >> uint2(16u));
                        uint _22406 = _22404.y;
                        uint _22410 = _22404.x + (_22406 * 1664525u);
                        uint2 _36739 = uint2(_22410, _22406 + (_22410 * 1664525u));
                        uint2 _22423 = _36739 ^ (_36739 >> uint2(16u));
                        uint2 _22437 = (uint2(_22280 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22439 = _22437.y;
                        uint _22443 = _22437.x + (_22439 * 1664525u);
                        uint2 _36740 = uint2(_22443, _22439 + (_22443 * 1664525u));
                        uint2 _22456 = _36740 ^ (_36740 >> uint2(16u));
                        uint _22458 = _22456.y;
                        uint _22462 = _22456.x + (_22458 * 1664525u);
                        uint2 _36741 = uint2(_22462, _22458 + (_22462 * 1664525u));
                        uint2 _22475 = _36741 ^ (_36741 >> uint2(16u));
                        uint2 _22489 = (uint2(_22280 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22491 = _22489.y;
                        uint _22495 = _22489.x + (_22491 * 1664525u);
                        uint2 _36742 = uint2(_22495, _22491 + (_22495 * 1664525u));
                        uint2 _22508 = _36742 ^ (_36742 >> uint2(16u));
                        uint _22510 = _22508.y;
                        uint _22514 = _22508.x + (_22510 * 1664525u);
                        uint2 _36743 = uint2(_22514, _22510 + (_22514 * 1664525u));
                        uint2 _22527 = _36743 ^ (_36743 >> uint2(16u));
                        float _22315 = _22288.x;
                        float2 _17952 = float2(_17841 * 0.300000011920928955078125, 3.0);
                        float2 _22547 = fract(_17952);
                        int2 _22550 = int2(floor(_17952));
                        float2 _22558 = (_22547 * _22547) * (float2(3.0) - (_22547 * 2.0));
                        uint2 _22603 = (uint2(_22550) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22605 = _22603.y;
                        uint _22609 = _22603.x + (_22605 * 1664525u);
                        uint2 _36744 = uint2(_22609, _22605 + (_22609 * 1664525u));
                        uint2 _22622 = _36744 ^ (_36744 >> uint2(16u));
                        uint _22624 = _22622.y;
                        uint _22628 = _22622.x + (_22624 * 1664525u);
                        uint2 _36745 = uint2(_22628, _22624 + (_22628 * 1664525u));
                        uint2 _22641 = _36745 ^ (_36745 >> uint2(16u));
                        uint2 _22655 = (uint2(_22550 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22657 = _22655.y;
                        uint _22661 = _22655.x + (_22657 * 1664525u);
                        uint2 _36746 = uint2(_22661, _22657 + (_22661 * 1664525u));
                        uint2 _22674 = _36746 ^ (_36746 >> uint2(16u));
                        uint _22676 = _22674.y;
                        uint _22680 = _22674.x + (_22676 * 1664525u);
                        uint2 _36747 = uint2(_22680, _22676 + (_22680 * 1664525u));
                        uint2 _22693 = _36747 ^ (_36747 >> uint2(16u));
                        uint2 _22707 = (uint2(_22550 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22709 = _22707.y;
                        uint _22713 = _22707.x + (_22709 * 1664525u);
                        uint2 _36748 = uint2(_22713, _22709 + (_22713 * 1664525u));
                        uint2 _22726 = _36748 ^ (_36748 >> uint2(16u));
                        uint _22728 = _22726.y;
                        uint _22732 = _22726.x + (_22728 * 1664525u);
                        uint2 _36749 = uint2(_22732, _22728 + (_22732 * 1664525u));
                        uint2 _22745 = _36749 ^ (_36749 >> uint2(16u));
                        uint2 _22759 = (uint2(_22550 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22761 = _22759.y;
                        uint _22765 = _22759.x + (_22761 * 1664525u);
                        uint2 _36750 = uint2(_22765, _22761 + (_22765 * 1664525u));
                        uint2 _22778 = _36750 ^ (_36750 >> uint2(16u));
                        uint _22780 = _22778.y;
                        uint _22784 = _22778.x + (_22780 * 1664525u);
                        uint2 _36751 = uint2(_22784, _22780 + (_22784 * 1664525u));
                        uint2 _22797 = _36751 ^ (_36751 >> uint2(16u));
                        float _22585 = _22558.x;
                        float _17956 = fract(((_4660._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_22371.x ^ _22371.y) >> 8u) * 5.9604644775390625e-08, float((_22423.x ^ _22423.y) >> 8u) * 5.9604644775390625e-08, _22315), mix(float((_22475.x ^ _22475.y) >> 8u) * 5.9604644775390625e-08, float((_22527.x ^ _22527.y) >> 8u) * 5.9604644775390625e-08, _22315), _22288.y))) + (0.5 * mix(mix(float((_22641.x ^ _22641.y) >> 8u) * 5.9604644775390625e-08, float((_22693.x ^ _22693.y) >> 8u) * 5.9604644775390625e-08, _22585), mix(float((_22745.x ^ _22745.y) >> 8u) * 5.9604644775390625e-08, float((_22797.x ^ _22797.y) >> 8u) * 5.9604644775390625e-08, _22585), _22558.y)));
                        float2 _17965 = float2(_17841 * 0.3300000131130218505859375, _4660._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _22817 = fract(_17965);
                        int2 _22820 = int2(floor(_17965));
                        float2 _22828 = (_22817 * _22817) * (float2(3.0) - (_22817 * 2.0));
                        uint2 _22873 = (uint2(_22820) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22875 = _22873.y;
                        uint _22879 = _22873.x + (_22875 * 1664525u);
                        uint2 _36752 = uint2(_22879, _22875 + (_22879 * 1664525u));
                        uint2 _22892 = _36752 ^ (_36752 >> uint2(16u));
                        uint _22894 = _22892.y;
                        uint _22898 = _22892.x + (_22894 * 1664525u);
                        uint2 _36753 = uint2(_22898, _22894 + (_22898 * 1664525u));
                        uint2 _22911 = _36753 ^ (_36753 >> uint2(16u));
                        uint2 _22925 = (uint2(_22820 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22927 = _22925.y;
                        uint _22931 = _22925.x + (_22927 * 1664525u);
                        uint2 _36754 = uint2(_22931, _22927 + (_22931 * 1664525u));
                        uint2 _22944 = _36754 ^ (_36754 >> uint2(16u));
                        uint _22946 = _22944.y;
                        uint _22950 = _22944.x + (_22946 * 1664525u);
                        uint2 _36755 = uint2(_22950, _22946 + (_22950 * 1664525u));
                        uint2 _22963 = _36755 ^ (_36755 >> uint2(16u));
                        uint2 _22977 = (uint2(_22820 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22979 = _22977.y;
                        uint _22983 = _22977.x + (_22979 * 1664525u);
                        uint2 _36756 = uint2(_22983, _22979 + (_22983 * 1664525u));
                        uint2 _22996 = _36756 ^ (_36756 >> uint2(16u));
                        uint _22998 = _22996.y;
                        uint _23002 = _22996.x + (_22998 * 1664525u);
                        uint2 _36757 = uint2(_23002, _22998 + (_23002 * 1664525u));
                        uint2 _23015 = _36757 ^ (_36757 >> uint2(16u));
                        uint2 _23029 = (uint2(_22820 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23031 = _23029.y;
                        uint _23035 = _23029.x + (_23031 * 1664525u);
                        uint2 _36758 = uint2(_23035, _23031 + (_23035 * 1664525u));
                        uint2 _23048 = _36758 ^ (_36758 >> uint2(16u));
                        uint _23050 = _23048.y;
                        uint _23054 = _23048.x + (_23050 * 1664525u);
                        uint2 _36759 = uint2(_23054, _23050 + (_23054 * 1664525u));
                        uint2 _23067 = _36759 ^ (_36759 >> uint2(16u));
                        float _22855 = _22828.x;
                        float2 _17993 = float2((_17841 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4660._m0.z), _4660._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _23087 = fract(_17993);
                        int2 _23090 = int2(floor(_17993));
                        float2 _23098 = (_23087 * _23087) * (float2(3.0) - (_23087 * 2.0));
                        uint2 _23143 = (uint2(_23090) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23145 = _23143.y;
                        uint _23149 = _23143.x + (_23145 * 1664525u);
                        uint2 _36760 = uint2(_23149, _23145 + (_23149 * 1664525u));
                        uint2 _23162 = _36760 ^ (_36760 >> uint2(16u));
                        uint _23164 = _23162.y;
                        uint _23168 = _23162.x + (_23164 * 1664525u);
                        uint2 _36761 = uint2(_23168, _23164 + (_23168 * 1664525u));
                        uint2 _23181 = _36761 ^ (_36761 >> uint2(16u));
                        uint2 _23195 = (uint2(_23090 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23197 = _23195.y;
                        uint _23201 = _23195.x + (_23197 * 1664525u);
                        uint2 _36762 = uint2(_23201, _23197 + (_23201 * 1664525u));
                        uint2 _23214 = _36762 ^ (_36762 >> uint2(16u));
                        uint _23216 = _23214.y;
                        uint _23220 = _23214.x + (_23216 * 1664525u);
                        uint2 _36763 = uint2(_23220, _23216 + (_23220 * 1664525u));
                        uint2 _23233 = _36763 ^ (_36763 >> uint2(16u));
                        uint2 _23247 = (uint2(_23090 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23249 = _23247.y;
                        uint _23253 = _23247.x + (_23249 * 1664525u);
                        uint2 _36764 = uint2(_23253, _23249 + (_23253 * 1664525u));
                        uint2 _23266 = _36764 ^ (_36764 >> uint2(16u));
                        uint _23268 = _23266.y;
                        uint _23272 = _23266.x + (_23268 * 1664525u);
                        uint2 _36765 = uint2(_23272, _23268 + (_23272 * 1664525u));
                        uint2 _23285 = _36765 ^ (_36765 >> uint2(16u));
                        uint2 _23299 = (uint2(_23090 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23301 = _23299.y;
                        uint _23305 = _23299.x + (_23301 * 1664525u);
                        uint2 _36766 = uint2(_23305, _23301 + (_23305 * 1664525u));
                        uint2 _23318 = _36766 ^ (_36766 >> uint2(16u));
                        uint _23320 = _23318.y;
                        uint _23324 = _23318.x + (_23320 * 1664525u);
                        uint2 _36767 = uint2(_23324, _23320 + (_23324 * 1664525u));
                        uint2 _23337 = _36767 ^ (_36767 >> uint2(16u));
                        float _23125 = _23098.x;
                        float2 _18007 = float2(_17841 * 2.099999904632568359375, _4660._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _23357 = fract(_18007);
                        int2 _23360 = int2(floor(_18007));
                        float2 _23368 = (_23357 * _23357) * (float2(3.0) - (_23357 * 2.0));
                        uint2 _23413 = (uint2(_23360) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23415 = _23413.y;
                        uint _23419 = _23413.x + (_23415 * 1664525u);
                        uint2 _36768 = uint2(_23419, _23415 + (_23419 * 1664525u));
                        uint2 _23432 = _36768 ^ (_36768 >> uint2(16u));
                        uint _23434 = _23432.y;
                        uint _23438 = _23432.x + (_23434 * 1664525u);
                        uint2 _36769 = uint2(_23438, _23434 + (_23438 * 1664525u));
                        uint2 _23451 = _36769 ^ (_36769 >> uint2(16u));
                        uint2 _23465 = (uint2(_23360 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23467 = _23465.y;
                        uint _23471 = _23465.x + (_23467 * 1664525u);
                        uint2 _36770 = uint2(_23471, _23467 + (_23471 * 1664525u));
                        uint2 _23484 = _36770 ^ (_36770 >> uint2(16u));
                        uint _23486 = _23484.y;
                        uint _23490 = _23484.x + (_23486 * 1664525u);
                        uint2 _36771 = uint2(_23490, _23486 + (_23490 * 1664525u));
                        uint2 _23503 = _36771 ^ (_36771 >> uint2(16u));
                        uint2 _23517 = (uint2(_23360 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23519 = _23517.y;
                        uint _23523 = _23517.x + (_23519 * 1664525u);
                        uint2 _36772 = uint2(_23523, _23519 + (_23523 * 1664525u));
                        uint2 _23536 = _36772 ^ (_36772 >> uint2(16u));
                        uint _23538 = _23536.y;
                        uint _23542 = _23536.x + (_23538 * 1664525u);
                        uint2 _36773 = uint2(_23542, _23538 + (_23542 * 1664525u));
                        uint2 _23555 = _36773 ^ (_36773 >> uint2(16u));
                        uint2 _23569 = (uint2(_23360 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23571 = _23569.y;
                        uint _23575 = _23569.x + (_23571 * 1664525u);
                        uint2 _36774 = uint2(_23575, _23571 + (_23575 * 1664525u));
                        uint2 _23588 = _36774 ^ (_36774 >> uint2(16u));
                        uint _23590 = _23588.y;
                        uint _23594 = _23588.x + (_23590 * 1664525u);
                        uint2 _36775 = uint2(_23594, _23590 + (_23594 * 1664525u));
                        uint2 _23607 = _36775 ^ (_36775 >> uint2(16u));
                        float _23395 = _23368.x;
                        float3 _18017 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1194.sample(_1194Smplr, float2(_21437.x, (_21437.y + 1.0) * 0.5), gradient2d(_21408 * float2(1.0, 0.5), _21410 * float2(1.0, 0.5))).xyz, _1194.sample(_1194Smplr, float2(_21491.x, (_21491.y + 1.0) * 0.5), gradient2d(_21462 * float2(1.0, 0.5), _21464 * float2(1.0, 0.5))).xyz, _17864), _1194.sample(_1194Smplr, float2(_21545.x, (_21545.y + 1.0) * 0.5), gradient2d(_21516 * float2(1.0, 0.5), _21518 * float2(1.0, 0.5))).xyz, _17870), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1194.sample(_1194Smplr, float2(_21599.x, (_21599.y + 1.0) * 0.5), gradient2d(_21570 * float2(1.0, 0.5), _21572 * float2(1.0, 0.5))).xyz, _1194.sample(_1194Smplr, float2(_21653.x, (_21653.y + 1.0) * 0.5), gradient2d(_21624 * float2(1.0, 0.5), _21626 * float2(1.0, 0.5))).xyz, _17864), _1194.sample(_1194Smplr, float2(_21707.x, (_21707.y + 1.0) * 0.5), gradient2d(_21678 * float2(1.0, 0.5), _21680 * float2(1.0, 0.5))).xyz, _17870), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _17956) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _17956))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _17956) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_22911.x ^ _22911.y) >> 8u) * 5.9604644775390625e-08, float((_22963.x ^ _22963.y) >> 8u) * 5.9604644775390625e-08, _22855), mix(float((_23015.x ^ _23015.y) >> 8u) * 5.9604644775390625e-08, float((_23067.x ^ _23067.y) >> 8u) * 5.9604644775390625e-08, _22855), _22828.y)))));
                        float _18022 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_23181.x ^ _23181.y) >> 8u) * 5.9604644775390625e-08, float((_23233.x ^ _23233.y) >> 8u) * 5.9604644775390625e-08, _23125), mix(float((_23285.x ^ _23285.y) >> 8u) * 5.9604644775390625e-08, float((_23337.x ^ _23337.y) >> 8u) * 5.9604644775390625e-08, _23125), _23098.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_23451.x ^ _23451.y) >> 8u) * 5.9604644775390625e-08, float((_23503.x ^ _23503.y) >> 8u) * 5.9604644775390625e-08, _23395), mix(float((_23555.x ^ _23555.y) >> 8u) * 5.9604644775390625e-08, float((_23607.x ^ _23607.y) >> 8u) * 5.9604644775390625e-08, _23395), _23368.y) - 0.5))));
                        float _18027 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_21831.x ^ _21831.y) >> 8u) * 5.9604644775390625e-08, float((_21883.x ^ _21883.y) >> 8u) * 5.9604644775390625e-08, _21775), mix(float((_21935.x ^ _21935.y) >> 8u) * 5.9604644775390625e-08, float((_21987.x ^ _21987.y) >> 8u) * 5.9604644775390625e-08, _21775), _21748.y)) + (0.4000000059604644775390625 * mix(mix(float((_22101.x ^ _22101.y) >> 8u) * 5.9604644775390625e-08, float((_22153.x ^ _22153.y) >> 8u) * 5.9604644775390625e-08, _22045), mix(float((_22205.x ^ _22205.y) >> 8u) * 5.9604644775390625e-08, float((_22257.x ^ _22257.y) >> 8u) * 5.9604644775390625e-08, _22045), _22018.y)));
                        float3 _18040 = mix(mix(mix(_17729, _17729 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_17571 * 0.89999997615814208984375)), _19184 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_17780)), ((_18017 * (1.0 - _18022)) * (0.800000011920928955078125 + _18027)) / fast::max(_1039._m0.xyz, float3(0.0500000007450580596923828125)), float3(_17821));
                        float _18044 = fast::max(fast::max(fast::max(_17547 * 0.949999988079071044921875, _17571 * 0.550000011920928955078125) * (((step(0.0, _17743) * step(_17743, 1.0)) * step(0.0, _17750)) * step(_17750, 1.0)), _17780 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _17821));
                        if ((_18044 * _4660._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_4692 = float4(0.0);
                            break;
                        }
                        _34302 = float4(_18040, _18044);
                    }
                    else
                    {
                        float4 _34290;
                        do
                        {
                            if ((_1039._m14 & 2048) == 2048)
                            {
                                _34290 = mix(_1194.sample(_1194Smplr, _34289), _1198.sample(_1198Smplr, _34289), float4(_1039._m21));
                                break;
                            }
                            _34290 = _1194.sample(_1194Smplr, _34289);
                            break;
                        } while(false);
                        _34302 = _34290;
                    }
                    _34301 = _34302;
                }
                _34300 = _34301;
            }
            float4 _5237 = _34300 * _4660._m8;
            float4 _34305;
            if (_366._m26 == 2)
            {
                float3 _34303;
                do
                {
                    int3 _23698 = clamp(int3(floor(((_4660._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                    int _23725 = (((((_23698.z * int(_366._m5._m3.y)) + _23698.y) * int(_366._m5._m3.x)) + _23698.x) * 2) + 1;
                    if (_1384._m0[_23725] < 3)
                    {
                        _34303 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1384._m0[_23725] < 6)
                        {
                            _34303 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1384._m0[_23725] < 9)
                            {
                                _34303 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _34303 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _23647 = _34303 * (0.5 + dot(_5237.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _33913 = _5237;
                _33913.x = _23647.x;
                _33913.y = _23647.y;
                _33913.z = _23647.z;
                _34305 = _33913;
            }
            else
            {
                _34305 = _5237;
            }
            out.m_4692 = _34305;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _23744 = _4917 - _366._m17;
                float _23746 = fast::clamp(_23744 * 0.0078125, 0.0, 1.0);
                float3 _34629;
                float3 _34630;
                float3 _34635;
                if (_23746 < 1.0)
                {
                    float4 _34557;
                    float3 _34558;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _34558 = fast::normalize(_4660._m3);
                        _34557 = float4(_34305.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _23878 = float3(_34278, 1.0);
                        float3 _23889 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _23914 = float3(_34278, 2.0);
                        float4 _23915 = _1015.sample(_1015Smplr, _23914.xy, uint(rint(_23914.z)));
                        float3 _23920 = _23915.xyz * _1039._m10;
                        float4 _33919;
                        _33919.x = _23920.x;
                        _33919.y = _23920.y;
                        _33919.z = _23920.z;
                        float2 _23947;
                        _23947.x = _1015.calculate_clamped_lod(_1015Smplr, _34278);
                        _23947.y = _1015.calculate_unclamped_lod(_1015Smplr, _34278);
                        float _23969 = powr(1.0 + (_1039._m11 * _23915.w), 4.0);
                        _34558 = fast::normalize(float3x3(_4660._m4, _4660._m5, _4660._m3) * (((_1015.sample(_1015Smplr, _23878.xy, uint(rint(_23878.z))).xyz * 2.0) - float3(1.0)) * _23889));
                        _34557 = float4(_33919.xyz * powr((_23969 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _23969 * fast::min(1.0 / (1.0 + (_23969 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _23878.xy, uint(rint(_23878.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _23889), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_23969 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _23878.xy, uint(rint(_23878.z)), level(fast::max(1.0, _23947.x))).xyz * 2.0) - float3(1.0)) * _23889), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _24040 = powr(fast::max(_34557.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _33934;
                    _33934.x = _24040.x;
                    _33934.y = _24040.y;
                    _33934.z = _24040.z;
                    float _24048 = fract(sin(dot(_4660._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _23758 = sin(_24048);
                    float _23760 = cos(_24048);
                    float3 _24163 = fast::normalize(_4660._m1);
                    float _24184 = 0.5 * _24163.z;
                    float4 _24222 = _1473.sample(_1473Smplr, _4660._m7);
                    float4 _24229 = _1473.sample(_1473Smplr, _4660._m7);
                    float _24194 = fast::max(0.25, _24222.y) * (1.0 - (_24229.x * _366._m16));
                    float3 _34560;
                    _34560 = float3(0.0);
                    for (int _34559 = 0; _34559 < _366._m27; )
                    {
                        float3 _24282 = (_366._m29[_34559]._m1.xyz * _366._m29[_34559]._m1.w) * _366._m13;
                        _34560 += (powr(fast::max(mix(float3(dot(_24282, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _24282, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_366._m29[_34559]._m0.z, 0.0));
                        _34559++;
                        continue;
                    }
                    float3 _24217 = (powr(fast::max((powr(float3(2.0) + _938.sample(_938Smplr, _24163, level(6.0)).xyz, float3(2.0)) * float3(_366._m12)) * _24194, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _24184)) + (((_34560 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_24194), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _24184));
                    float3 _34572;
                    float3 _34575;
                    if (_366._m23 == 0)
                    {
                        int3 _24323 = clamp(int3(floor(((_4660._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                        int _24344 = ((((_24323.z * int(_366._m5._m3.y)) + _24323.y) * int(_366._m5._m3.x)) + _24323.x) * 2;
                        int _24350 = _24344 + 1;
                        float3 _34573;
                        float3 _34576;
                        _34576 = float3(0.0);
                        _34573 = float3(0.0);
                        float3 _35315;
                        float3 _35316;
                        for (int _34561 = 0; _34561 < _1384._m0[_24350]; _34576 = _35316, _34573 = _35315, _34561++)
                        {
                            int _24093 = _1384._m0[_24344] + _34561;
                            do
                            {
                                float3 _24390 = _3919._m1[_1401._m0[_24093]]._m0.xyz - _4660._m0;
                                float _24399 = fast::clamp(1.0 - (length(_24390) / _3919._m1[_1401._m0[_24093]]._m0.w), 0.0, 1.0);
                                if (_24399 <= 0.0)
                                {
                                    _35316 = _34576;
                                    _35315 = _34573;
                                    break;
                                }
                                float3 _24413 = fast::normalize(_366._m2 * float4(_24390, 0.0)).xyz;
                                bool _24424 = _1039._m14 != 0;
                                float _24428 = dot(_24413, _34558);
                                float _35131;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _24424)
                                {
                                    _35131 = abs(_24428);
                                }
                                else
                                {
                                    _35131 = fast::max(0.0, _24428);
                                }
                                if ((_24399 * _35131) <= 0.0)
                                {
                                    _35316 = _34576;
                                    _35315 = _34573;
                                    break;
                                }
                                float3 _24520 = (_3919._m1[_1401._m0[_24093]]._m1.xyz * _3919._m1[_1401._m0[_24093]]._m1.w) * _366._m13;
                                float3 _24533 = powr(fast::max(mix(float3(dot(_24520, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _24520, float3(_366._m14)) * _24399, float3(0.0)), float3(2.2000000476837158203125));
                                float _35189;
                                do
                                {
                                    if (_3919._m1[_1401._m0[_24093]]._m2.x < 0.0)
                                    {
                                        _35189 = 1.0;
                                        break;
                                    }
                                    float2 _24596 = float2(int2(_3103.get_width(), _3103.get_height()));
                                    float2 _24603 = _3919._m1[_1401._m0[_24093]]._m2 / _24596;
                                    float3 _24613 = _4660._m0 - _3919._m1[_1401._m0[_24093]]._m0.xyz;
                                    float _24625 = ((_3919._m1[_1401._m0[_24093]]._m0.w * 3.0) * (length(_24613) / _3919._m1[_1401._m0[_24093]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _24647 = (_4660._m0 + ((_4660._m1 * _24625) * (1.0 - fast::max(dot(_4660._m1, fast::normalize(-_24613)), 0.0)))) - _3919._m1[_1401._m0[_24093]]._m0.xyz;
                                    float _24653 = length(_24647) / _3919._m1[_1401._m0[_24093]]._m0.w;
                                    float3 _24784 = abs(_24647);
                                    float _24786 = _24784.x;
                                    float _24788 = _24784.y;
                                    bool _24789 = _24786 >= _24788;
                                    bool _24797;
                                    if (_24789)
                                    {
                                        _24797 = _24786 >= _24784.z;
                                    }
                                    else
                                    {
                                        _24797 = _24789;
                                    }
                                    int _35134;
                                    if (_24797)
                                    {
                                        _35134 = (_24647.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _24823 = _24788 >= _24786;
                                        bool _24831;
                                        if (_24823)
                                        {
                                            _24831 = _24788 >= _24784.z;
                                        }
                                        else
                                        {
                                            _24831 = _24823;
                                        }
                                        int _35136;
                                        if (_24831)
                                        {
                                            _35136 = (_24647.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35136 = (_24647.z > 0.0) ? 4 : 5;
                                        }
                                        _35134 = _35136;
                                    }
                                    float3 _35139;
                                    float3 _35144;
                                    if (_35134 == 0)
                                    {
                                        _35144 = float3(0.0, -1.0, 0.0);
                                        _35139 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35140;
                                        float3 _35145;
                                        if (_35134 == 1)
                                        {
                                            _35145 = float3(0.0, -1.0, 0.0);
                                            _35140 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35141;
                                            float3 _35146;
                                            if (_35134 == 2)
                                            {
                                                _35146 = float3(0.0, 0.0, 1.0);
                                                _35141 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _24895 = _35134 == 3;
                                                float3 _35142;
                                                if (_24895)
                                                {
                                                    _35142 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35142 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35134 == 4));
                                                }
                                                _35146 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_24895));
                                                _35141 = _35142;
                                            }
                                            _35145 = _35146;
                                            _35140 = _35141;
                                        }
                                        _35144 = _35145;
                                        _35139 = _35140;
                                    }
                                    float2 _24665 = float2(0.5) / _24596;
                                    float2 _24668 = _24603 + _24665;
                                    float2 _24674 = (_24603 + float2(0.03125)) - _24665;
                                    float _24681 = _24399 * fast::clamp(1.0 - (_4917 * 0.00048828125), 0.0, 1.0);
                                    int _35149;
                                    if (_24681 > 0.300000011920928955078125)
                                    {
                                        _35149 = 1;
                                    }
                                    else
                                    {
                                        _35149 = (_24681 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _24694 = max(1, (_366._m18 / _35149));
                                    float _35151;
                                    _35151 = 0.0;
                                    float _24768;
                                    for (int _35150 = 0; _35150 < _24694; _35151 = _24768, _35150++)
                                    {
                                        float3 _24740 = _24647 + (((_35139 * ((_23760 * _3368[_35150].x) - (_23758 * _3368[_35150].y))) - (_35144 * ((_23758 * _3368[_35150].x) + (_23760 * _3368[_35150].y)))) * _24625);
                                        float3 _24912 = abs(_24740);
                                        float _24914 = _24912.x;
                                        float _24916 = _24912.y;
                                        bool _24917 = _24914 >= _24916;
                                        bool _24925;
                                        if (_24917)
                                        {
                                            _24925 = _24914 >= _24912.z;
                                        }
                                        else
                                        {
                                            _24925 = _24917;
                                        }
                                        float _35152;
                                        float _35157;
                                        float _35162;
                                        int _35167;
                                        if (_24925)
                                        {
                                            bool _24931 = _24740.x > 0.0;
                                            float _35153;
                                            if (_24931)
                                            {
                                                _35153 = -_24740.z;
                                            }
                                            else
                                            {
                                                _35153 = _24740.z;
                                            }
                                            _35167 = _24931 ? 0 : 1;
                                            _35162 = _24914;
                                            _35157 = -_24740.y;
                                            _35152 = _35153;
                                        }
                                        else
                                        {
                                            bool _24951 = _24916 >= _24914;
                                            bool _24959;
                                            if (_24951)
                                            {
                                                _24959 = _24916 >= _24912.z;
                                            }
                                            else
                                            {
                                                _24959 = _24951;
                                            }
                                            float _35154;
                                            float _35159;
                                            float _35164;
                                            int _35169;
                                            if (_24959)
                                            {
                                                bool _24965 = _24740.y > 0.0;
                                                float _35160;
                                                if (_24965)
                                                {
                                                    _35160 = _24740.z;
                                                }
                                                else
                                                {
                                                    _35160 = -_24740.z;
                                                }
                                                _35169 = _24965 ? 2 : 3;
                                                _35164 = _24916;
                                                _35159 = _35160;
                                                _35154 = _24740.x;
                                            }
                                            else
                                            {
                                                bool _24983 = _24740.z > 0.0;
                                                float _35156;
                                                if (_24983)
                                                {
                                                    _35156 = _24740.x;
                                                }
                                                else
                                                {
                                                    _35156 = -_24740.x;
                                                }
                                                _35169 = _24983 ? 4 : 5;
                                                _35164 = _24912.z;
                                                _35159 = -_24740.y;
                                                _35154 = _35156;
                                            }
                                            _35167 = _35169;
                                            _35162 = _35164;
                                            _35157 = _35159;
                                            _35152 = _35154;
                                        }
                                        float2 _25008 = (float2(_35152, _35157) / float2(2.0 * _35162)) + float2(0.5);
                                        _25008.y = 1.0 - _25008.y;
                                        float3 _24764 = float3(fast::clamp(_24603 + (_25008 * float2(0.03125)), _24668, _24674), _24653);
                                        float _35172;
                                        do
                                        {
                                            if (_35167 == 0)
                                            {
                                                _35172 = _3103.sample_compare(_3103Smplr, _24764.xy, _24653);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35167 == 1)
                                                {
                                                    _35172 = _3114.sample_compare(_3114Smplr, _24764.xy, _24653);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35167 == 2)
                                                    {
                                                        _35172 = _3125.sample_compare(_3125Smplr, _24764.xy, _24653);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35167 == 3)
                                                        {
                                                            _35172 = _3136.sample_compare(_3136Smplr, _24764.xy, _24653);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35167 == 4)
                                                            {
                                                                _35172 = _3147.sample_compare(_3147Smplr, _24764.xy, _24653);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35172 = _3154.sample_compare(_3154Smplr, _24764.xy, _24653);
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
                                        _24768 = _35151 + _35172;
                                    }
                                    _35189 = _35151 / float(_24694);
                                    break;
                                } while(false);
                                if (_35189 <= 0.0)
                                {
                                    _35316 = _34576;
                                    _35315 = _34573;
                                    break;
                                }
                                bool _24461 = !_24424;
                                bool _24467;
                                if (_24461)
                                {
                                    _24467 = _366._m19 != 0;
                                }
                                else
                                {
                                    _24467 = _24461;
                                }
                                float _35302;
                                if (_24467)
                                {
                                    float _35269;
                                    do
                                    {
                                        float3 _25102 = fast::normalize(float3(dot(_24413, _4660._m4), dot(_24413, _4660._m5), dot(_24413, _4660._m3)));
                                        float2 _25115 = ((_25102.xy / float2(fast::max(_25102.z, 0.100000001490116119384765625))) * _5472) * _5472;
                                        float _25121 = length(_25115) / exp2(_4922.y);
                                        float _25223 = fast::clamp((_25121 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_25223 <= 0.0)
                                        {
                                            _35269 = 1.0;
                                            break;
                                        }
                                        float3 _25230 = float3(_34278, 1.0);
                                        float4 _25232 = _1015.sample(_1015Smplr, _25230.xy, uint(rint(_25230.z)), level(_4922.y));
                                        float _25233 = _25232.w;
                                        float _25134 = 1.0 - _25233;
                                        float _25137 = _25223 * _25134;
                                        float _25154 = fast::clamp(ceil(((_25121 * _25137) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                        float3 _25171 = float3((_25115 * _25137) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _25134) / float3(_25154);
                                        float _35264;
                                        float3 _35267;
                                        _35267 = float3(_34278, _25233);
                                        _35264 = 0.0;
                                        int _35263 = 0;
                                        for (;;)
                                        {
                                            bool _25183 = _35263 < int(_25154);
                                            bool _25189;
                                            if (_25183)
                                            {
                                                _25189 = (_35264 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _25189 = _25183;
                                            }
                                            if (_25189)
                                            {
                                                float3 _25193 = _35267 + _25171;
                                                float3 _25240 = float3(_25193.xy, 1.0);
                                                _35267 = _25193;
                                                _35264 = fast::max(_35264, _1015.sample(_1015Smplr, _25240.xy, uint(rint(_25240.z)), level(_4922.y)).w - _25193.z);
                                                _35263++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35269 = fast::clamp(1.0 - (_35264 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _24474 = _35189 * _35269;
                                    if (_24474 <= 0.0)
                                    {
                                        _35316 = _34576;
                                        _35315 = _34573;
                                        break;
                                    }
                                    _35302 = _24474;
                                }
                                else
                                {
                                    _35302 = _35189;
                                }
                                _35316 = _34576 + ((_24533 * _35131) * _35302);
                                _35315 = _34573 + (((_24533 * _35302) * _33934.xyz) * powr(fast::max(0.0, dot(fast::normalize(_24413 + _4913), _34558)), _34557.w));
                                break;
                            } while(false);
                        }
                        _34575 = _34576;
                        _34572 = _34573;
                    }
                    else
                    {
                        _34575 = float3(0.0);
                        _34572 = float3(0.0);
                    }
                    float3 _34571;
                    float3 _34574;
                    _34574 = _34575;
                    _34571 = _34572;
                    spvUnsafeArray<uint4, 4> _24061;
                    float3 _36215;
                    float3 _36216;
                    for (int _34562 = 0; _34562 < _3949._m0; _34574 = _36216, _34571 = _36215, _34562++)
                    {
                        _24061[0] = _3956._m1[0u];
                        _24061[1] = _3956._m1[1u];
                        _24061[2] = _3956._m1[2u];
                        _24061[3] = _3956._m1[3u];
                        if ((_24061[_34562 >> 7][(_34562 >> 5) & 3] & (1u << uint(_34562 & 31))) != 0u)
                        {
                            float3 _35098;
                            float3 _35099;
                            do
                            {
                                float3 _25316 = _3949._m1[_34562]._m0.xyz - _4660._m0;
                                float _25325 = fast::clamp(1.0 - (length(_25316) / _3949._m1[_34562]._m0.w), 0.0, 1.0);
                                if (_25325 <= 0.0)
                                {
                                    _35099 = _34574;
                                    _35098 = _34571;
                                    break;
                                }
                                float3 _25339 = fast::normalize(_366._m2 * float4(_25316, 0.0)).xyz;
                                bool _25350 = _1039._m14 != 0;
                                float _25354 = dot(_25339, _34558);
                                float _34914;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _25350)
                                {
                                    _34914 = abs(_25354);
                                }
                                else
                                {
                                    _34914 = fast::max(0.0, _25354);
                                }
                                if ((_25325 * _34914) <= 0.0)
                                {
                                    _35099 = _34574;
                                    _35098 = _34571;
                                    break;
                                }
                                float3 _25446 = (_3949._m1[_34562]._m1.xyz * _3949._m1[_34562]._m1.w) * _366._m13;
                                float3 _25459 = powr(fast::max(mix(float3(dot(_25446, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _25446, float3(_366._m14)) * _25325, float3(0.0)), float3(2.2000000476837158203125));
                                float _34972;
                                do
                                {
                                    if (_3949._m1[_34562]._m2.x < 0.0)
                                    {
                                        _34972 = 1.0;
                                        break;
                                    }
                                    float2 _25522 = float2(int2(_3103.get_width(), _3103.get_height()));
                                    float2 _25529 = _3949._m1[_34562]._m2 / _25522;
                                    float3 _25539 = _4660._m0 - _3949._m1[_34562]._m0.xyz;
                                    float _25551 = ((_3949._m1[_34562]._m0.w * 3.0) * (length(_25539) / _3949._m1[_34562]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _25573 = (_4660._m0 + ((_4660._m1 * _25551) * (1.0 - fast::max(dot(_4660._m1, fast::normalize(-_25539)), 0.0)))) - _3949._m1[_34562]._m0.xyz;
                                    float _25579 = length(_25573) / _3949._m1[_34562]._m0.w;
                                    float3 _25710 = abs(_25573);
                                    float _25712 = _25710.x;
                                    float _25714 = _25710.y;
                                    bool _25715 = _25712 >= _25714;
                                    bool _25723;
                                    if (_25715)
                                    {
                                        _25723 = _25712 >= _25710.z;
                                    }
                                    else
                                    {
                                        _25723 = _25715;
                                    }
                                    int _34917;
                                    if (_25723)
                                    {
                                        _34917 = (_25573.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _25749 = _25714 >= _25712;
                                        bool _25757;
                                        if (_25749)
                                        {
                                            _25757 = _25714 >= _25710.z;
                                        }
                                        else
                                        {
                                            _25757 = _25749;
                                        }
                                        int _34919;
                                        if (_25757)
                                        {
                                            _34919 = (_25573.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _34919 = (_25573.z > 0.0) ? 4 : 5;
                                        }
                                        _34917 = _34919;
                                    }
                                    float3 _34922;
                                    float3 _34927;
                                    if (_34917 == 0)
                                    {
                                        _34927 = float3(0.0, -1.0, 0.0);
                                        _34922 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _34923;
                                        float3 _34928;
                                        if (_34917 == 1)
                                        {
                                            _34928 = float3(0.0, -1.0, 0.0);
                                            _34923 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _34924;
                                            float3 _34929;
                                            if (_34917 == 2)
                                            {
                                                _34929 = float3(0.0, 0.0, 1.0);
                                                _34924 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _25821 = _34917 == 3;
                                                float3 _34925;
                                                if (_25821)
                                                {
                                                    _34925 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _34925 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_34917 == 4));
                                                }
                                                _34929 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_25821));
                                                _34924 = _34925;
                                            }
                                            _34928 = _34929;
                                            _34923 = _34924;
                                        }
                                        _34927 = _34928;
                                        _34922 = _34923;
                                    }
                                    float2 _25591 = float2(0.5) / _25522;
                                    float2 _25594 = _25529 + _25591;
                                    float2 _25600 = (_25529 + float2(0.03125)) - _25591;
                                    float _25607 = _25325 * fast::clamp(1.0 - (_4917 * 0.00048828125), 0.0, 1.0);
                                    int _34932;
                                    if (_25607 > 0.300000011920928955078125)
                                    {
                                        _34932 = 1;
                                    }
                                    else
                                    {
                                        _34932 = (_25607 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _25620 = max(1, (_366._m18 / _34932));
                                    float _34934;
                                    _34934 = 0.0;
                                    float _25694;
                                    for (int _34933 = 0; _34933 < _25620; _34934 = _25694, _34933++)
                                    {
                                        float3 _25666 = _25573 + (((_34922 * ((_23760 * _3368[_34933].x) - (_23758 * _3368[_34933].y))) - (_34927 * ((_23758 * _3368[_34933].x) + (_23760 * _3368[_34933].y)))) * _25551);
                                        float3 _25838 = abs(_25666);
                                        float _25840 = _25838.x;
                                        float _25842 = _25838.y;
                                        bool _25843 = _25840 >= _25842;
                                        bool _25851;
                                        if (_25843)
                                        {
                                            _25851 = _25840 >= _25838.z;
                                        }
                                        else
                                        {
                                            _25851 = _25843;
                                        }
                                        float _34935;
                                        float _34940;
                                        float _34945;
                                        int _34950;
                                        if (_25851)
                                        {
                                            bool _25857 = _25666.x > 0.0;
                                            float _34936;
                                            if (_25857)
                                            {
                                                _34936 = -_25666.z;
                                            }
                                            else
                                            {
                                                _34936 = _25666.z;
                                            }
                                            _34950 = _25857 ? 0 : 1;
                                            _34945 = _25840;
                                            _34940 = -_25666.y;
                                            _34935 = _34936;
                                        }
                                        else
                                        {
                                            bool _25877 = _25842 >= _25840;
                                            bool _25885;
                                            if (_25877)
                                            {
                                                _25885 = _25842 >= _25838.z;
                                            }
                                            else
                                            {
                                                _25885 = _25877;
                                            }
                                            float _34937;
                                            float _34942;
                                            float _34947;
                                            int _34952;
                                            if (_25885)
                                            {
                                                bool _25891 = _25666.y > 0.0;
                                                float _34943;
                                                if (_25891)
                                                {
                                                    _34943 = _25666.z;
                                                }
                                                else
                                                {
                                                    _34943 = -_25666.z;
                                                }
                                                _34952 = _25891 ? 2 : 3;
                                                _34947 = _25842;
                                                _34942 = _34943;
                                                _34937 = _25666.x;
                                            }
                                            else
                                            {
                                                bool _25909 = _25666.z > 0.0;
                                                float _34939;
                                                if (_25909)
                                                {
                                                    _34939 = _25666.x;
                                                }
                                                else
                                                {
                                                    _34939 = -_25666.x;
                                                }
                                                _34952 = _25909 ? 4 : 5;
                                                _34947 = _25838.z;
                                                _34942 = -_25666.y;
                                                _34937 = _34939;
                                            }
                                            _34950 = _34952;
                                            _34945 = _34947;
                                            _34940 = _34942;
                                            _34935 = _34937;
                                        }
                                        float2 _25934 = (float2(_34935, _34940) / float2(2.0 * _34945)) + float2(0.5);
                                        _25934.y = 1.0 - _25934.y;
                                        float3 _25690 = float3(fast::clamp(_25529 + (_25934 * float2(0.03125)), _25594, _25600), _25579);
                                        float _34955;
                                        do
                                        {
                                            if (_34950 == 0)
                                            {
                                                _34955 = _3103.sample_compare(_3103Smplr, _25690.xy, _25579);
                                                break;
                                            }
                                            else
                                            {
                                                if (_34950 == 1)
                                                {
                                                    _34955 = _3114.sample_compare(_3114Smplr, _25690.xy, _25579);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_34950 == 2)
                                                    {
                                                        _34955 = _3125.sample_compare(_3125Smplr, _25690.xy, _25579);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_34950 == 3)
                                                        {
                                                            _34955 = _3136.sample_compare(_3136Smplr, _25690.xy, _25579);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_34950 == 4)
                                                            {
                                                                _34955 = _3147.sample_compare(_3147Smplr, _25690.xy, _25579);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _34955 = _3154.sample_compare(_3154Smplr, _25690.xy, _25579);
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
                                        _25694 = _34934 + _34955;
                                    }
                                    _34972 = _34934 / float(_25620);
                                    break;
                                } while(false);
                                if (_34972 <= 0.0)
                                {
                                    _35099 = _34574;
                                    _35098 = _34571;
                                    break;
                                }
                                bool _25387 = !_25350;
                                bool _25393;
                                if (_25387)
                                {
                                    _25393 = _366._m19 != 0;
                                }
                                else
                                {
                                    _25393 = _25387;
                                }
                                float _35085;
                                if (_25393)
                                {
                                    float _35052;
                                    do
                                    {
                                        float3 _26028 = fast::normalize(float3(dot(_25339, _4660._m4), dot(_25339, _4660._m5), dot(_25339, _4660._m3)));
                                        float2 _26041 = ((_26028.xy / float2(fast::max(_26028.z, 0.100000001490116119384765625))) * _5472) * _5472;
                                        float _26047 = length(_26041) / exp2(_4922.y);
                                        float _26149 = fast::clamp((_26047 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_26149 <= 0.0)
                                        {
                                            _35052 = 1.0;
                                            break;
                                        }
                                        float3 _26156 = float3(_34278, 1.0);
                                        float4 _26158 = _1015.sample(_1015Smplr, _26156.xy, uint(rint(_26156.z)), level(_4922.y));
                                        float _26159 = _26158.w;
                                        float _26060 = 1.0 - _26159;
                                        float _26063 = _26149 * _26060;
                                        float _26080 = fast::clamp(ceil(((_26047 * _26063) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                        float3 _26097 = float3((_26041 * _26063) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _26060) / float3(_26080);
                                        float _35047;
                                        float3 _35050;
                                        _35050 = float3(_34278, _26159);
                                        _35047 = 0.0;
                                        int _35046 = 0;
                                        for (;;)
                                        {
                                            bool _26109 = _35046 < int(_26080);
                                            bool _26115;
                                            if (_26109)
                                            {
                                                _26115 = (_35047 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _26115 = _26109;
                                            }
                                            if (_26115)
                                            {
                                                float3 _26119 = _35050 + _26097;
                                                float3 _26166 = float3(_26119.xy, 1.0);
                                                _35050 = _26119;
                                                _35047 = fast::max(_35047, _1015.sample(_1015Smplr, _26166.xy, uint(rint(_26166.z)), level(_4922.y)).w - _26119.z);
                                                _35046++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35052 = fast::clamp(1.0 - (_35047 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _25400 = _34972 * _35052;
                                    if (_25400 <= 0.0)
                                    {
                                        _35099 = _34574;
                                        _35098 = _34571;
                                        break;
                                    }
                                    _35085 = _25400;
                                }
                                else
                                {
                                    _35085 = _34972;
                                }
                                _35099 = _34574 + ((_25459 * _34914) * _35085);
                                _35098 = _34571 + (((_25459 * _35085) * _33934.xyz) * powr(fast::max(0.0, dot(fast::normalize(_25339 + _4913), _34558)), _34557.w));
                                break;
                            } while(false);
                            _36216 = _35099;
                            _36215 = _35098;
                        }
                        else
                        {
                            _36216 = _34574;
                            _36215 = _34571;
                        }
                    }
                    float3 _34625;
                    do
                    {
                        float4 _26289 = _1458.sample(_1458Smplr, _4660._m7);
                        float3 _26297 = ((_26289.xyz * 2.0) - float3(1.0)) * _366._m15;
                        float _26215 = length(_26297);
                        if (_26215 == 0.0)
                        {
                            _34625 = _34574;
                            break;
                        }
                        float _26241 = _26215 * ((dot(_4660._m3, fast::normalize(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz) * _26297)) < (-0.25)) ? 0.25 : 1.0);
                        if (_26241 == 0.0)
                        {
                            _34625 = _34574;
                            break;
                        }
                        float3 _26257 = (_4660._m0 * 0.0500000007450580596923828125) + float3(float(_366._m11) * 0.0005000000237487256526947021484375);
                        float3 _26312 = floor(_26257);
                        float3 _26315 = _26257 - _26312;
                        float3 _26323 = (_26315 * _26315) * (float3(3.0) - (_26315 * 2.0));
                        float3 _26397 = fract(_26312 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26406 = _26397 + float3(dot(_26397, _26397.yxz + float3(19.1900005340576171875)));
                        float _26408 = _26406.x;
                        float _26410 = _26406.y;
                        float _26413 = _26406.z;
                        float3 _26440 = fract((_26312 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26449 = _26440 + float3(dot(_26440, _26440.yxz + float3(19.1900005340576171875)));
                        float _26451 = _26449.x;
                        float _26453 = _26449.y;
                        float _26456 = _26449.z;
                        float _26337 = _26323.x;
                        float3 _26483 = fract((_26312 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26492 = _26483 + float3(dot(_26483, _26483.yxz + float3(19.1900005340576171875)));
                        float _26494 = _26492.x;
                        float _26496 = _26492.y;
                        float _26499 = _26492.z;
                        float3 _26526 = fract((_26312 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26535 = _26526 + float3(dot(_26526, _26526.yxz + float3(19.1900005340576171875)));
                        float _26537 = _26535.x;
                        float _26539 = _26535.y;
                        float _26542 = _26535.z;
                        float _26355 = _26323.z;
                        float3 _26569 = fract((_26312 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26578 = _26569 + float3(dot(_26569, _26569.yxz + float3(19.1900005340576171875)));
                        float _26580 = _26578.x;
                        float _26582 = _26578.y;
                        float _26585 = _26578.z;
                        float3 _26612 = fract((_26312 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26621 = _26612 + float3(dot(_26612, _26612.yxz + float3(19.1900005340576171875)));
                        float _26623 = _26621.x;
                        float _26625 = _26621.y;
                        float _26628 = _26621.z;
                        float3 _26655 = fract((_26312 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26664 = _26655 + float3(dot(_26655, _26655.yxz + float3(19.1900005340576171875)));
                        float _26666 = _26664.x;
                        float _26668 = _26664.y;
                        float _26671 = _26664.z;
                        float3 _26698 = fract((_26312 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26707 = _26698 + float3(dot(_26698, _26698.yxz + float3(19.1900005340576171875)));
                        float _26709 = _26707.x;
                        float _26711 = _26707.y;
                        float _26714 = _26707.z;
                        float _26392 = mix(mix(mix(dot(_26315, float3(-1.0) + (fract(float3((_26408 + _26410) * _26413, (_26408 + _26413) * _26410, (_26410 + _26413) * _26408)) * 2.0)), dot(_26315 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_26451 + _26453) * _26456, (_26451 + _26456) * _26453, (_26453 + _26456) * _26451)) * 2.0)), _26337), mix(dot(_26315 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_26494 + _26496) * _26499, (_26494 + _26499) * _26496, (_26496 + _26499) * _26494)) * 2.0)), dot(_26315 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_26537 + _26539) * _26542, (_26537 + _26542) * _26539, (_26539 + _26542) * _26537)) * 2.0)), _26337), _26355), mix(mix(dot(_26315 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_26580 + _26582) * _26585, (_26580 + _26585) * _26582, (_26582 + _26585) * _26580)) * 2.0)), dot(_26315 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_26623 + _26625) * _26628, (_26623 + _26628) * _26625, (_26625 + _26628) * _26623)) * 2.0)), _26337), mix(dot(_26315 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_26666 + _26668) * _26671, (_26666 + _26671) * _26668, (_26668 + _26671) * _26666)) * 2.0)), dot(_26315 - float3(1.0), float3(-1.0) + (fract(float3((_26709 + _26711) * _26714, (_26709 + _26714) * _26711, (_26711 + _26714) * _26709)) * 2.0)), _26337), _26355), _26323.y);
                        _34625 = _34574 + fast::max(float3(0.0), ((_24217 + _34574) * _26241) * fast::clamp(powr(1.019999980926513671875 - abs(_26392), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _26764 = (_1039._m7 & 112) != int(0u);
                    bool _26768 = (_1039._m7 & 8) != int(0u);
                    bool _26771 = _1039._m14 != 0;
                    float _26909 = 1.0 - fast::clamp(_23744 * 0.001953125, 0.0, 1.0);
                    float3 _34627;
                    float3 _34628;
                    _34628 = _34625;
                    _34627 = _34571;
                    float3 _36229;
                    float3 _36230;
                    float _36385;
                    float _34775;
                    for (int _34626 = 0; _34626 < _366._m27; _34775 = _36385, _34628 = _36230, _34627 = _36229, _34626++)
                    {
                        float3 _26793 = fast::normalize(_366._m2 * float4(_366._m29[_34626]._m0.xyz, 0.0)).xyz;
                        float _26797 = dot(_26793, _34558);
                        float _34743;
                        if ((_26764 || _26768) || _26771)
                        {
                            _34743 = abs(_26797);
                        }
                        else
                        {
                            _34743 = fast::max(0.0, _26797);
                        }
                        if (_34743 <= 0.0)
                        {
                            _36385 = _34775;
                            _36230 = _34628;
                            _36229 = _34627;
                            continue;
                        }
                        float _34806;
                        if (_366._m29[_34626]._m5 > 0.0)
                        {
                            float _26953 = mix(1.0, _2547.sample(_2547Smplr, (((_4660._m0.xy + (_366._m41.xy * (_366._m41.z - _4660._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_34626]._m5 * fast::clamp(1.0 - ((_4660._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                            if (_26953 <= 0.0)
                            {
                                _36385 = _34775;
                                _36230 = _34628;
                                _36229 = _34627;
                                continue;
                            }
                            _34806 = _26953;
                        }
                        else
                        {
                            _34806 = 1.0;
                        }
                        float _34770;
                        do
                        {
                            if (_366._m29[_34626]._m3 == 0)
                            {
                                _34770 = 1.0;
                                break;
                            }
                            float2 _27005 = float2(1.0) / float2(int3(_2663.get_width(), _2663.get_height(), _2663.get_array_size()).xy);
                            bool _34762;
                            float _34771;
                            int _34746 = 0;
                            for (;;)
                            {
                                if (_34746 < _366._m29[_34626]._m3)
                                {
                                    int _27088 = _34746 / 4;
                                    int _27090 = spvSMod(_34746, 4);
                                    float4 _27106 = _366._m29[_34626]._m7[_34746] * float4(_4660._m0 + (_24163 * _366._m29[_34626]._m2[_27088][_27090]), 1.0);
                                    float _27109 = _27106.x * 0.5;
                                    float _27110 = _27109 + 0.5;
                                    float _27113 = _27106.y * 0.5;
                                    float _27114 = 0.5 - _27113;
                                    float _27116 = _27106.z;
                                    float3 _27117 = float3(_27110, _27114, _27116);
                                    float _27133 = _27005.x * 2.0;
                                    float _27134 = fast::min(fast::min(_27110, _27114), fast::min(0.5 - _27109, _27113 + 0.5)) - _27133;
                                    if ((isunordered(_27134, 0.0) || _27134 < 0.0))
                                    {
                                        _34746++;
                                        continue;
                                    }
                                    float _27182 = float(_366._m29[_34626]._m4 + _34746);
                                    int _34747;
                                    float _34748;
                                    _34748 = 0.0;
                                    _34747 = -1;
                                    float _34769;
                                    for (; _34747 <= 1; _34748 = _34769, _34747++)
                                    {
                                        _34769 = _34748;
                                        for (int _34767 = -1; _34767 <= 1; )
                                        {
                                            float4 _27209 = float4(_27117.xy + (float2(float(_34747), float(_34767)) * _27005), _27182, _27116);
                                            _34769 += _2663.sample_compare(_2663Smplr, _27209.xy, uint(rint(_27209.z)), _27116);
                                            _34767++;
                                            continue;
                                        }
                                    }
                                    float _27223 = _34748 * 0.111111111938953399658203125;
                                    int _27154 = _34746 + 1;
                                    bool _27160 = _366._m29[_34626]._m6 > 0.0;
                                    float _34749;
                                    if ((_27154 == _366._m29[_34626]._m3) && _27160)
                                    {
                                        _34749 = mix(1.0, _27223, fast::clamp(_27134 / _366._m29[_34626]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _34749 = _27223;
                                    }
                                    float _27030 = _27134 * 10.0;
                                    bool _27032 = _27030 < 1.0;
                                    bool _27039;
                                    if (_27032)
                                    {
                                        _27039 = _27154 < _366._m29[_34626]._m3;
                                    }
                                    else
                                    {
                                        _27039 = _27032;
                                    }
                                    float _34759;
                                    if (_27039)
                                    {
                                        float4 _27248 = _366._m29[_34626]._m7[_27154] * float4(_4660._m0 + (_24163 * _366._m29[_34626]._m2[_27154 / 4][spvSMod(_27154, 4)]), 1.0);
                                        float _27251 = _27248.x * 0.5;
                                        float _27252 = _27251 + 0.5;
                                        float _27255 = _27248.y * 0.5;
                                        float _27256 = 0.5 - _27255;
                                        float _27258 = _27248.z;
                                        float3 _27259 = float3(_27252, _27256, _27258);
                                        float _27276 = fast::min(fast::min(_27252, _27256), fast::min(0.5 - _27251, _27255 + 0.5)) - _27133;
                                        float _34760;
                                        if (_27276 >= 0.0)
                                        {
                                            float _27324 = float(_366._m29[_34626]._m4 + _27154);
                                            int _34754;
                                            float _34755;
                                            _34755 = 0.0;
                                            _34754 = -1;
                                            float _34766;
                                            for (; _34754 <= 1; _34755 = _34766, _34754++)
                                            {
                                                _34766 = _34755;
                                                for (int _34764 = -1; _34764 <= 1; )
                                                {
                                                    float4 _27351 = float4(_27259.xy + (float2(float(_34754), float(_34764)) * _27005), _27324, _27258);
                                                    _34766 += _2663.sample_compare(_2663Smplr, _27351.xy, uint(rint(_27351.z)), _27258);
                                                    _34764++;
                                                    continue;
                                                }
                                            }
                                            float _27365 = _34755 * 0.111111111938953399658203125;
                                            float _34756;
                                            if (((_34746 + 2) == _366._m29[_34626]._m3) && _27160)
                                            {
                                                _34756 = mix(1.0, _27365, fast::clamp(_27276 / _366._m29[_34626]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _34756 = _27365;
                                            }
                                            _34760 = mix(_34756, _34749, _27030);
                                        }
                                        else
                                        {
                                            float _34761;
                                            if (_27160)
                                            {
                                                _34761 = mix(1.0, _34749, _27030);
                                            }
                                            else
                                            {
                                                _34761 = _34749;
                                            }
                                            _34760 = _34761;
                                        }
                                        _34759 = _34760;
                                    }
                                    else
                                    {
                                        _34759 = _34749;
                                    }
                                    _34771 = _34759;
                                    _34762 = true;
                                    break;
                                }
                                else
                                {
                                    _34771 = _34775;
                                    _34762 = false;
                                    break;
                                }
                            }
                            if (_34762)
                            {
                                _34770 = _34771;
                                break;
                            }
                            _34770 = 1.0;
                            break;
                        } while(false);
                        float _26839 = _34806 * _34770;
                        if (_26839 <= 0.0)
                        {
                            _36385 = _34770;
                            _36230 = _34628;
                            _36229 = _34627;
                            continue;
                        }
                        bool _26845 = !_26771;
                        bool _26851;
                        if (_26845)
                        {
                            _26851 = _366._m19 != 0;
                        }
                        else
                        {
                            _26851 = _26845;
                        }
                        bool _26857;
                        if (_26851)
                        {
                            _26857 = _5472 != 0.0;
                        }
                        else
                        {
                            _26857 = _26851;
                        }
                        float _34904;
                        if (_26857 && (_26909 > 0.0))
                        {
                            float _34859;
                            do
                            {
                                float3 _27403 = fast::normalize(float3(dot(_26793, _4660._m4), dot(_26793, _4660._m5), dot(_26793, _4660._m3)));
                                float2 _27416 = ((_27403.xy / float2(fast::max(_27403.z, 0.100000001490116119384765625))) * _5472) * _5472;
                                float _27422 = length(_27416) / exp2(_4922.y);
                                float _27524 = fast::clamp((_27422 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_27524 <= 0.0)
                                {
                                    _34859 = 1.0;
                                    break;
                                }
                                float3 _27531 = float3(_34278, 1.0);
                                float4 _27533 = _1015.sample(_1015Smplr, _27531.xy, uint(rint(_27531.z)), level(_4922.y));
                                float _27534 = _27533.w;
                                float _27435 = 1.0 - _27534;
                                float _27438 = _27524 * _27435;
                                float _27455 = fast::clamp(ceil(((_27422 * _27438) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                float3 _27472 = float3((_27416 * _27438) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _27435) / float3(_27455);
                                float _34854;
                                float3 _34857;
                                _34857 = float3(_34278, _27534);
                                _34854 = 0.0;
                                int _34853 = 0;
                                for (;;)
                                {
                                    bool _27484 = _34853 < int(_27455);
                                    bool _27490;
                                    if (_27484)
                                    {
                                        _27490 = (_34854 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _27490 = _27484;
                                    }
                                    if (_27490)
                                    {
                                        float3 _27494 = _34857 + _27472;
                                        float3 _27541 = float3(_27494.xy, 1.0);
                                        _34857 = _27494;
                                        _34854 = fast::max(_34854, _1015.sample(_1015Smplr, _27541.xy, uint(rint(_27541.z)), level(_4922.y)).w - _27494.z);
                                        _34853++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _34859 = fast::clamp(1.0 - (_34854 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _26869 = _26839 * mix(1.0, _34859, _26909);
                            if (_26869 <= 0.0)
                            {
                                _36385 = _34770;
                                _36230 = _34628;
                                _36229 = _34627;
                                continue;
                            }
                            _34904 = _26869;
                        }
                        else
                        {
                            _34904 = _26839;
                        }
                        float3 _27564 = (_366._m29[_34626]._m1.xyz * _366._m29[_34626]._m1.w) * _366._m13;
                        float3 _27577 = powr(fast::max(mix(float3(dot(_27564, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27564, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _36385 = _34770;
                        _36230 = _34628 + ((_27577 * _34743) * _34904);
                        _36229 = _34627 + (((_27577 * _34904) * _33934.xyz) * powr(fast::max(0.0, dot(fast::normalize(_26793 + _4913), _34558)), _34557.w));
                    }
                    _34635 = _34627;
                    _34630 = _34628;
                    _34629 = _24217;
                }
                else
                {
                    _34635 = float3(0.0);
                    _34630 = float3(0.0);
                    _34629 = float3(0.0);
                }
                float3 _34644;
                float3 _34645;
                float3 _34646;
                if (_23746 > 0.0)
                {
                    float3 _23784 = float3(_23746);
                    bool _27629;
                    if (_4852)
                    {
                        _27629 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _27629 = _4852;
                    }
                    float3 _27632 = fast::normalize(_4660._m1);
                    float3 _34632;
                    _34632 = float3(0.0);
                    float3 _36231;
                    for (int _34631 = 0; _34631 < _366._m27; _34632 = _36231, _34631++)
                    {
                        float _27645 = dot(_366._m29[_34631]._m0.xyz, _27632);
                        float _34721;
                        if (_27629)
                        {
                            _34721 = fast::max(0.0, _27645);
                        }
                        else
                        {
                            _34721 = abs(_27645);
                        }
                        if (_34721 <= 0.0)
                        {
                            _36231 = _34632;
                            continue;
                        }
                        float _34723;
                        if (_366._m29[_34631]._m5 > 0.0)
                        {
                            _34723 = mix(1.0, _2547.sample(_2547Smplr, (((_4660._m0.xy + (_366._m41.xy * (_366._m41.z - _4660._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_34631]._m5 * fast::clamp(1.0 - ((_4660._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _34723 = 1.0;
                        }
                        float _34736;
                        if (_34723 > 0.0)
                        {
                            float _34726;
                            do
                            {
                                int _27761 = _366._m29[_34631]._m3 - 1;
                                if (_27761 < 0)
                                {
                                    _34726 = 1.0;
                                    break;
                                }
                                float4 _27842 = _366._m29[_34631]._m7[_27761] * float4(_4660._m0 + (_27632 * _366._m29[_34631]._m2[_27761 / 4][spvSMod(_27761, 4)]), 1.0);
                                float _27845 = _27842.x * 0.5;
                                float _27846 = _27845 + 0.5;
                                float _27849 = _27842.y * 0.5;
                                float _27850 = 0.5 - _27849;
                                float _27852 = _27842.z;
                                float _27870 = fast::min(fast::min(_27846, _27850), fast::min(0.5 - _27845, _27849 + 0.5)) - ((float2(1.0) / float2(int3(_2663.get_width(), _2663.get_height(), _2663.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_27870, 0.0) || _27870 < 0.0))
                                {
                                    _34726 = 1.0;
                                    break;
                                }
                                float4 _27797 = float4(_27846, _27850, float(_366._m29[_34631]._m4 + _27761), _27852);
                                float _27799 = _2663.sample_compare(_2663Smplr, _27797.xy, uint(rint(_27797.z)), _27852);
                                float _34725;
                                if (_366._m29[_34631]._m6 > 0.0)
                                {
                                    _34725 = mix(1.0, _27799, fast::clamp(_27870 / _366._m29[_34631]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _34725 = _27799;
                                }
                                _34726 = _34725;
                                break;
                            } while(false);
                            _34736 = _34723 * _34726;
                        }
                        else
                        {
                            _34736 = _34723;
                        }
                        float3 _27892 = (_366._m29[_34631]._m1.xyz * _366._m29[_34631]._m1.w) * _366._m13;
                        _36231 = _34632 + ((powr(fast::max(mix(float3(dot(_27892, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27892, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _34721) * _34736);
                    }
                    _34646 = mix(_34629, _4660._m9, _23784);
                    _34645 = mix(_34630, _4660._m10 + _34632, _23784);
                    _34644 = _34635 * (1.0 - _23746);
                }
                else
                {
                    _34646 = _34629;
                    _34645 = _34630;
                    _34644 = _34635;
                }
                float4 _5289 = out.m_4692;
                float3 _27926 = powr(fast::max((powr(fast::max(_5289.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _34646 + _34645, float3(_1039._m19))) + (_34644 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_4692.x = _27926.x;
                out.m_4692.y = _27926.y;
                out.m_4692.z = _27926.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _5314 = out.m_4692;
                float3 _5316 = _5314.xyz + (_34305.xyz * _1039._m20);
                out.m_4692.x = _5316.x;
                out.m_4692.y = _5316.y;
                out.m_4692.z = _5316.z;
            }
            float4 _5324 = out.m_4692;
            float4 _34719;
            do
            {
                float _28054 = _366._m6.w * _366._m34;
                float3 _28128 = transpose(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz)) * _366._m2[3].xyz;
                float3 _28129 = -_28128;
                float _28081 = _28129.z;
                float _28085 = fast::min(_28081, _4660._m0.z);
                float _28089 = fast::max(_28081, _4660._m0.z);
                float _28092 = _28089 - _28085;
                float _34696;
                if (_28092 > 1.0)
                {
                    _34696 = ((fast::min(_28089, _366._m35) - fast::min(_28085, _366._m35)) + (_366._m37 * (exp((-fast::max(fast::max(_28085, _366._m35) - _366._m35, 0.0)) / _366._m37) - exp((-fast::max(fast::max(_28089, _366._m35) - _366._m35, 0.0)) / _366._m37)))) / _28092;
                }
                else
                {
                    _34696 = exp((-fast::max((0.5 * (_28085 + _28089)) - _366._m35, 0.0)) / _366._m37);
                }
                float _28068 = _28054 * smoothstep(_366._m7.x, fast::max(_366._m7.y, _366._m7.x + 1.0), _4917 * mix(_34696, 1.0, _366._m36));
                float _34701;
                do
                {
                    if (_366._m6.w <= 0.0)
                    {
                        _34701 = 0.0;
                        break;
                    }
                    float _34697;
                    do
                    {
                        if (_366._m28.y <= 0.0)
                        {
                            _34697 = 0.0;
                            break;
                        }
                        _34697 = smoothstep(_366._m28.x, fast::max(_366._m28.y, _366._m28.x + 1.0), distance(_28129, _4660._m0));
                        break;
                    } while(false);
                    float _34700;
                    do
                    {
                        if (_366._m7.w <= 0.0)
                        {
                            _34700 = 0.0;
                            break;
                        }
                        float _34699;
                        _34699 = 0.0;
                        for (int _34698 = 0; _34698 < 16; )
                        {
                            float2 _28296 = mix(_28129.xy, _4660._m0.xy, float2((float(_34698) + 0.5) * 0.0625));
                            float2 _28307 = fast::min(_28296 - _366._m8.xy, _366._m8.zw - _28296);
                            _34699 += (1.0 - smoothstep(0.0, _366._m7.w, fast::min(_28307.x, _28307.y)));
                            _34698++;
                            continue;
                        }
                        _34700 = 1.0 - exp(-(((_34699 * 0.375) * distance(_28129.xy, _4660._m0.xy)) / _366._m7.w));
                        break;
                    } while(false);
                    _34701 = _366._m6.w * fast::max(_34697, _34700);
                    break;
                } while(false);
                float _34708;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _34708 = 1.0 - smoothstep(_1039._m24, _1039._m25, _4917);
                }
                else
                {
                    _34708 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _27968 = mix(_5324.xyz, _366._m6.xyz, float3(_28068));
                    float4 _34176;
                    _34176.x = _27968.x;
                    _34176.y = _27968.y;
                    _34176.z = _27968.z;
                    float3 _28347 = fast::normalize(_4660._m0 + _28128);
                    float4 _28381 = _938.sample(_938Smplr, float3(-_28347.x, _28347.yz));
                    float _28404 = fast::max(dot(_28347, _366._m31.xyz), 0.0);
                    float _28408 = 1.0 - abs(_28347.z);
                    float _34714;
                    do
                    {
                        if (_366._m7.z <= 0.0)
                        {
                            _34714 = 0.0;
                            break;
                        }
                        float3 _28463 = fast::normalize(_28347);
                        float _28465 = _28463.z;
                        float _34713;
                        if (_28465 > 0.0)
                        {
                            _34713 = fast::clamp((fast::max(_366._m35 - _28081, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_28081, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_28465 * _366._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34713 = 1.0;
                        }
                        _34714 = (_28054 * (1.0 - smoothstep(0.0, _366._m7.z, _28465))) * mix(_34713, 1.0, _366._m36);
                        break;
                    } while(false);
                    _34719 = float4(mix(_34176.xyz, mix((_28381.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_28404 * _28404) * _28404) * _28404) * _28408) * _28408) + (0.5 * powr(_28404, 64.0)))), _366._m6.xyz, float3(fast::max(_34714, _366._m6.w * _366._m30.w))), float3(_34701)), _5324.w * _34708);
                    break;
                }
                float4 _34720;
                if (_1039._m26 < 0.0)
                {
                    float3 _28005 = mix(_5324.xyz, _366._m6.xyz, float3(_28068));
                    float4 _34198 = _5324;
                    _34198.x = _28005.x;
                    _34198.y = _28005.y;
                    _34198.z = _28005.z;
                    float3 _28548 = fast::normalize(_4660._m0 + _28128);
                    float4 _28582 = _938.sample(_938Smplr, float3(-_28548.x, _28548.yz));
                    float _28605 = fast::max(dot(_28548, _366._m31.xyz), 0.0);
                    float _28609 = 1.0 - abs(_28548.z);
                    float _34710;
                    do
                    {
                        if (_366._m7.z <= 0.0)
                        {
                            _34710 = 0.0;
                            break;
                        }
                        float3 _28664 = fast::normalize(_28548);
                        float _28666 = _28664.z;
                        float _34709;
                        if (_28666 > 0.0)
                        {
                            _34709 = fast::clamp((fast::max(_366._m35 - _28081, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_28081, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_28666 * _366._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34709 = 1.0;
                        }
                        _34710 = (_28054 * (1.0 - smoothstep(0.0, _366._m7.z, _28666))) * mix(_34709, 1.0, _366._m36);
                        break;
                    } while(false);
                    float3 _28018 = mix(_34198.xyz, mix((_28582.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_28605 * _28605) * _28605) * _28605) * _28609) * _28609) + (0.5 * powr(_28605, 64.0)))), _366._m6.xyz, float3(fast::max(_34710, _366._m6.w * _366._m30.w))), float3(_34701));
                    float4 _34211 = _34198;
                    _34211.x = _28018.x;
                    _34211.y = _28018.y;
                    _34211.z = _28018.z;
                    _34720 = _34211;
                }
                else
                {
                    _34720 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _5324, float4(((1.0 - _28068) * (1.0 - _34701)) * _34708));
                }
                _34719 = _34720;
                break;
            } while(false);
            out.m_4692 = _34719;
        }
        if (_366._m26 == 1)
        {
            float3 _35590;
            do
            {
                int3 _28793 = clamp(int3(floor(((_4660._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                int _28820 = (((((_28793.z * int(_366._m5._m3.y)) + _28793.y) * int(_366._m5._m3.x)) + _28793.x) * 2) + 1;
                if (_1384._m0[_28820] < 3)
                {
                    _35590 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1384._m0[_28820] < 6)
                    {
                        _35590 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1384._m0[_28820] < 9)
                        {
                            _35590 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _35590 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_4692.x = _35590.x;
            out.m_4692.y = _35590.y;
            out.m_4692.z = _35590.z;
        }
        break;
    } while(false);
    return out;
}


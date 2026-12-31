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

struct _281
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

struct _344
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _349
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

struct _351
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _344 _m5;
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
    _349 _m29[2];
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

struct _1023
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

struct _1351
{
    int _m0[1];
};

struct _1368
{
    int _m0[1];
};

struct _3809
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3811
{
    int _m0;
    _3809 _m1[1];
};

struct _3841
{
    int _m0;
    _3809 _m1[1];
};

struct _3848
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _25142 = {};
constant float3 _25146 = {};
constant float4 _25156 = {};
constant float4 _27512 = {};

constant spvUnsafeArray<float2, 16> _3262 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_4447 [[color(0)]];
    float m_4435 [[color(1)]];
};

struct main0_in
{
    float3 m_4513_m0 [[user(locn0)]];
    float3 m_4513_m1 [[user(locn1)]];
    float3 m_4513_m2 [[user(locn2)]];
    float3 m_4513_m3 [[user(locn3)]];
    float3 m_4513_m4 [[user(locn4)]];
    float3 m_4513_m5 [[user(locn5)]];
    float2 m_4513_m6 [[user(locn6)]];
    float3 m_4513_m7 [[user(locn7)]];
    float4 m_4513_m8 [[user(locn8)]];
    float3 m_4513_m9 [[user(locn9)]];
    float3 m_4513_m10 [[user(locn10)]];
    float m_4513_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _351& _353 [[buffer(0)]], constant _3848& _3850 [[buffer(1)]], constant _1023& _1025 [[buffer(2)]], const device _3811& _3813 [[buffer(3)]], const device _3841& _3843 [[buffer(4)]], const device _1351& _1353 [[buffer(5)]], const device _1368& _1370 [[buffer(6)]], texture2d_array<float> _1002 [[texture(0)]], depth2d<float> _2997 [[texture(1)]], depth2d<float> _3008 [[texture(2)]], depth2d<float> _3019 [[texture(3)]], depth2d<float> _3030 [[texture(4)]], depth2d<float> _3041 [[texture(5)]], depth2d<float> _3048 [[texture(6)]], texture3d<float> _1427 [[texture(7)]], texture3d<float> _1442 [[texture(8)]], texturecube<float> _925 [[texture(9)]], texture2d<float> _1158 [[texture(10)]], texture2d<float> _1162 [[texture(11)]], texture2d<float> _4768 [[texture(12)]], texture2d_array<float> _4494 [[texture(13)]], depth2d_array<float> _2633 [[texture(14)]], texture2d<float> _2517 [[texture(15)]], sampler _1002Smplr [[sampler(0)]], sampler _2997Smplr [[sampler(1)]], sampler _3008Smplr [[sampler(2)]], sampler _3019Smplr [[sampler(3)]], sampler _3030Smplr [[sampler(4)]], sampler _3041Smplr [[sampler(5)]], sampler _3048Smplr [[sampler(6)]], sampler _1427Smplr [[sampler(7)]], sampler _1442Smplr [[sampler(8)]], sampler _925Smplr [[sampler(9)]], sampler _1158Smplr [[sampler(10)]], sampler _1162Smplr [[sampler(11)]], sampler _4768Smplr [[sampler(12)]], sampler _4494Smplr [[sampler(13)]], sampler _2633Smplr [[sampler(14)]], sampler _2517Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _281 _4513 = {};
    _4513._m0 = in.m_4513_m0;
    _4513._m1 = in.m_4513_m1;
    _4513._m2 = in.m_4513_m2;
    _4513._m3 = in.m_4513_m3;
    _4513._m4 = in.m_4513_m4;
    _4513._m5 = in.m_4513_m5;
    _4513._m6 = in.m_4513_m6;
    _4513._m7 = in.m_4513_m7;
    _4513._m8 = in.m_4513_m8;
    _4513._m9 = in.m_4513_m9;
    _4513._m10 = in.m_4513_m10;
    _4513._m11 = in.m_4513_m11;
    do
    {
        out.m_4435 = gl_FragCoord.z;
        if (_353._m25 != 0)
        {
            out.m_4447 = float4(1.0);
            break;
        }
        bool _4452 = _1025._m14 == 0;
        bool _4460;
        if (_4452)
        {
            _4460 = (_1025._m7 & 24576) != 0;
        }
        else
        {
            _4460 = _4452;
        }
        bool _4467;
        if (_4460)
        {
            _4467 = (_1025._m7 & 112) == 0;
        }
        else
        {
            _4467 = _4460;
        }
        bool _4473;
        if (_4467)
        {
            _4473 = _3850._m2 >= 0;
        }
        else
        {
            _4473 = _4467;
        }
        if (_4473)
        {
            float2 _4484 = gl_FragCoord.xy / float2(_353._m0.zw);
            float2 _27050;
            if (_3850._m3 != 0)
            {
                float2 _23065 = _4484;
                _23065.x = 1.0 - _4484.x;
                _27050 = _23065;
            }
            else
            {
                _27050 = _4484;
            }
            float3 _4502 = float3(_27050, float(_3850._m2));
            out.m_4447 = float4(_4494.sample(_4494Smplr, _4502.xy, uint(rint(_4502.z))).xyz, 1.0);
            break;
        }
        float _5173;
        float3 _4518 = fast::normalize(-_4513._m2);
        float _4523 = length(_4513._m2);
        float2 _4530;
        _4530.x = _1002.calculate_clamped_lod(_1002Smplr, _4513._m6);
        _4530.y = _1002.calculate_unclamped_lod(_1002Smplr, _4513._m6);
        float2 _25194;
        do
        {
            _5173 = _1025._m12;
            if (_5173 == 0.0)
            {
                _25194 = _4513._m6;
                break;
            }
            float _5372 = 1.0 - fast::clamp((_4523 - _353._m17) * 0.001953125, 0.0, 1.0);
            if (_5372 <= 0.0)
            {
                _25194 = _4513._m6;
                break;
            }
            float3 _5205 = fast::normalize(_4518 * float3x3(_4513._m4, _4513._m5, _4513._m3));
            float2 _5218 = ((_5205.xy / float2(fast::max(_5205.z, 0.100000001490116119384765625))) * _5173) * _5173;
            float _5224 = length(_5218) / exp2(_4530.y);
            float _5228 = fast::clamp((_5224 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _5372;
            if (_5228 <= 0.0)
            {
                _25194 = _4513._m6;
                break;
            }
            float _5248 = fast::clamp(ceil(((_5224 * _5228) * 2.0) * _353._m20), 1.0, 64.0 * _353._m20);
            float2 _5258 = (_5218 * _5228) * (float2(1.0) / float2(int3(_1002.get_width(), _1002.get_height(), _1002.get_array_size()).xy));
            float2 _5261 = _5258 / float2(_5248);
            float _5263 = 1.0 / _5248;
            float2 _5273 = _4513._m6 + (_5258 * (1.0 - _1025._m13));
            float3 _5397 = float3(_5273, 1.0);
            float _5390 = 1.0 - _1002.sample(_1002Smplr, _5397.xy, uint(rint(_5397.z)), level(_4530.y)).w;
            float _25180;
            float _25181;
            float _25184;
            float _25186;
            float2 _25190;
            float2 _25192;
            float2 _25192_copy;
            _25192 = _5273;
            _25190 = _5273;
            _25186 = 0.0;
            _25184 = _5390;
            _25181 = _5390;
            _25180 = 0.0;
            for (int _25179 = 0; (_25179 < int(_5248)) && (_25180 < _25181); )
            {
                float2 _5297 = _25192 - _5261;
                float3 _5415 = float3(_5297, 1.0);
                _25192_copy = _25192;
                _25192 = _5297;
                _25190 = _25192_copy;
                _25186 = _25180;
                _25184 = _25181;
                _25181 = 1.0 - _1002.sample(_1002Smplr, _5415.xy, uint(rint(_5415.z)), level(_4530.y)).w;
                _25180 += _5263;
                _25179++;
                continue;
            }
            float _25183;
            float _25185;
            float _25187;
            float _25188;
            float2 _25189;
            float2 _25191;
            _25191 = _25192;
            _25189 = _25190;
            _25188 = _25180;
            _25187 = _25181;
            _25185 = _25186;
            _25183 = _25184;
            for (int _25182 = 0; _25182 < _353._m22; )
            {
                float2 _5318 = _25189 + _25191;
                float2 _5319 = _5318 * 0.5;
                float _5322 = _25185 + _25188;
                float _5323 = _5322 * 0.5;
                float3 _5433 = float3(_5319, 1.0);
                float _5426 = 1.0 - _1002.sample(_1002Smplr, _5433.xy, uint(rint(_5433.z)), level(_4530.y)).w;
                bool _5330 = _5323 < _5426;
                bool2 _27514 = bool2(_5330);
                _25191 = select(_5319, _25191, _27514);
                _25189 = select(_25189, _5319, _27514);
                _25188 = _5330 ? _25188 : _5323;
                _25187 = _5330 ? _25187 : _5426;
                _25185 = _5330 ? _5323 : _25185;
                _25183 = _5330 ? _5426 : _25183;
                _25182++;
                continue;
            }
            float _5346 = _25183 - _25185;
            _25194 = mix(_25189, _25191, float2(fast::clamp(_5346 / fast::max(_5346 - (_25187 - _25188), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_4452)
        {
            float3 _5443 = float3(_25194, 0.0);
            float4 _5444 = _1002.sample(_1002Smplr, _5443.xy, uint(rint(_5443.z)));
            float4 _26305;
            if (_353._m26 == 2)
            {
                float3 _26303;
                do
                {
                    int3 _5504 = clamp(int3(floor(((_4513._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _5531 = (((((_5504.z * int(_353._m5._m3.y)) + _5504.y) * int(_353._m5._m3.x)) + _5504.x) * 2) + 1;
                    if (_1353._m0[_5531] < 3)
                    {
                        _26303 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1353._m0[_5531] < 6)
                        {
                            _26303 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1353._m0[_5531] < 9)
                            {
                                _26303 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _26303 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5453 = _26303 * (0.5 + dot(_5444.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _23071 = _5444;
                _23071.x = _5453.x;
                _23071.y = _5453.y;
                _23071.z = _5453.z;
                _26305 = _23071;
            }
            else
            {
                _26305 = _5444;
            }
            out.m_4447 = _26305;
            out.m_4447 *= _4513._m8;
            float _5549 = _4523 - _353._m17;
            float _5551 = fast::clamp(_5549 * 0.0078125, 0.0, 1.0);
            bool _5556 = _5551 < 1.0;
            float4 _26351;
            float3 _26352;
            if ((_353._m27 > 0) || _5556)
            {
                float4 _26345;
                float3 _26346;
                if ((_1025._m14 & 131072) == 131072)
                {
                    _26346 = fast::normalize(_4513._m3);
                    _26345 = float4(_26305.xyz, powr(1.0 + _1025._m11, 4.0));
                }
                else
                {
                    float3 _5688 = float3(_25194, 1.0);
                    float3 _5699 = float3(_1025._m9, _1025._m9, 1.0);
                    float3 _5723 = float3(_25194, 2.0);
                    float4 _5724 = _1002.sample(_1002Smplr, _5723.xy, uint(rint(_5723.z)));
                    float2 _5756;
                    _5756.x = _1002.calculate_clamped_lod(_1002Smplr, _25194);
                    _5756.y = _1002.calculate_unclamped_lod(_1002Smplr, _25194);
                    float _5778 = powr(1.0 + (_1025._m11 * _5724.w), 4.0);
                    _26346 = fast::normalize(float3x3(_4513._m4, _4513._m5, _4513._m3) * (((_1002.sample(_1002Smplr, _5688.xy, uint(rint(_5688.z))).xyz * 2.0) - float3(1.0)) * _5699));
                    _26345 = float4(_5724.xyz * _1025._m10, _5778 * fast::min(1.0 / (1.0 + (_5778 * ((1.0 / fast::clamp(length(((_1002.sample(_1002Smplr, _5688.xy, uint(rint(_5688.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5699), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5778 * ((1.0 / fast::clamp(length(((_1002.sample(_1002Smplr, _5688.xy, uint(rint(_5688.z)), level(fast::max(1.0, _5756.x))).xyz * 2.0) - float3(1.0)) * _5699), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5830 = powr(fast::max(_26345.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _23086 = _26345;
                _23086.x = _5830.x;
                _23086.y = _5830.y;
                _23086.z = _5830.z;
                _26352 = _26346;
                _26351 = _23086;
            }
            else
            {
                _26352 = _25146;
                _26351 = _25156;
            }
            float3 _26432;
            float3 _26433;
            float3 _26434;
            if (_5556)
            {
                float _5838 = fract(sin(dot(_4513._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5571 = sin(_5838);
                float _5573 = cos(_5838);
                float3 _5953 = fast::normalize(_4513._m1);
                float _5974 = 0.5 * _5953.z;
                float4 _6012 = _1442.sample(_1442Smplr, _4513._m7);
                float4 _6019 = _1442.sample(_1442Smplr, _4513._m7);
                float _5984 = fast::max(0.25, _6012.y) * (1.0 - (_6019.x * _353._m16));
                float3 _26363;
                _26363 = float3(0.0);
                for (int _26362 = 0; _26362 < _353._m27; )
                {
                    float3 _6072 = (_353._m29[_26362]._m1.xyz * _353._m29[_26362]._m1.w) * _353._m13;
                    _26363 += (powr(fast::max(mix(float3(dot(_6072, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6072, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_26362]._m0.z, 0.0));
                    _26362++;
                    continue;
                }
                float3 _6007 = (powr(fast::max((powr(float3(2.0) + _925.sample(_925Smplr, _5953, level(6.0)).xyz, float3(2.0)) * float3(_353._m12)) * _5984, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5974)) + (((_26363 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5984), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5974));
                float3 _26375;
                float3 _26378;
                if (_353._m23 == 0)
                {
                    int3 _6113 = clamp(int3(floor(((_4513._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _6134 = ((((_6113.z * int(_353._m5._m3.y)) + _6113.y) * int(_353._m5._m3.x)) + _6113.x) * 2;
                    int _6140 = _6134 + 1;
                    float3 _26376;
                    float3 _26379;
                    _26379 = float3(0.0);
                    _26376 = float3(0.0);
                    float3 _27018;
                    float3 _27019;
                    for (int _26364 = 0; _26364 < _1353._m0[_6140]; _26379 = _27019, _26376 = _27018, _26364++)
                    {
                        int _5883 = _1353._m0[_6134] + _26364;
                        do
                        {
                            float3 _6180 = _3813._m1[_1370._m0[_5883]]._m0.xyz - _4513._m0;
                            float _6189 = fast::clamp(1.0 - (length(_6180) / _3813._m1[_1370._m0[_5883]]._m0.w), 0.0, 1.0);
                            if (_6189 <= 0.0)
                            {
                                _27019 = _26379;
                                _27018 = _26376;
                                break;
                            }
                            float3 _6203 = fast::normalize(_353._m2 * float4(_6180, 0.0)).xyz;
                            bool _6214 = _1025._m14 != 0;
                            float _6218 = dot(_6203, _26352);
                            float _26834;
                            if ((((_1025._m7 & 112) != int(0u)) || ((_1025._m7 & 8) != int(0u))) || _6214)
                            {
                                _26834 = abs(_6218);
                            }
                            else
                            {
                                _26834 = fast::max(0.0, _6218);
                            }
                            if ((_6189 * _26834) <= 0.0)
                            {
                                _27019 = _26379;
                                _27018 = _26376;
                                break;
                            }
                            float3 _6310 = (_3813._m1[_1370._m0[_5883]]._m1.xyz * _3813._m1[_1370._m0[_5883]]._m1.w) * _353._m13;
                            float3 _6323 = powr(fast::max(mix(float3(dot(_6310, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6310, float3(_353._m14)) * _6189, float3(0.0)), float3(2.2000000476837158203125));
                            float _26892;
                            do
                            {
                                if (_3813._m1[_1370._m0[_5883]]._m2.x < 0.0)
                                {
                                    _26892 = 1.0;
                                    break;
                                }
                                float2 _6386 = float2(int2(_2997.get_width(), _2997.get_height()));
                                float2 _6393 = _3813._m1[_1370._m0[_5883]]._m2 / _6386;
                                float3 _6403 = _4513._m0 - _3813._m1[_1370._m0[_5883]]._m0.xyz;
                                float _6415 = ((_3813._m1[_1370._m0[_5883]]._m0.w * 3.0) * (length(_6403) / _3813._m1[_1370._m0[_5883]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6437 = (_4513._m0 + ((_4513._m1 * _6415) * (1.0 - fast::max(dot(_4513._m1, fast::normalize(-_6403)), 0.0)))) - _3813._m1[_1370._m0[_5883]]._m0.xyz;
                                float _6443 = length(_6437) / _3813._m1[_1370._m0[_5883]]._m0.w;
                                float3 _6574 = abs(_6437);
                                float _6576 = _6574.x;
                                float _6578 = _6574.y;
                                bool _6579 = _6576 >= _6578;
                                bool _6587;
                                if (_6579)
                                {
                                    _6587 = _6576 >= _6574.z;
                                }
                                else
                                {
                                    _6587 = _6579;
                                }
                                int _26837;
                                if (_6587)
                                {
                                    _26837 = (_6437.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6613 = _6578 >= _6576;
                                    bool _6621;
                                    if (_6613)
                                    {
                                        _6621 = _6578 >= _6574.z;
                                    }
                                    else
                                    {
                                        _6621 = _6613;
                                    }
                                    int _26839;
                                    if (_6621)
                                    {
                                        _26839 = (_6437.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _26839 = (_6437.z > 0.0) ? 4 : 5;
                                    }
                                    _26837 = _26839;
                                }
                                float3 _26842;
                                float3 _26847;
                                if (_26837 == 0)
                                {
                                    _26847 = float3(0.0, -1.0, 0.0);
                                    _26842 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _26843;
                                    float3 _26848;
                                    if (_26837 == 1)
                                    {
                                        _26848 = float3(0.0, -1.0, 0.0);
                                        _26843 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _26844;
                                        float3 _26849;
                                        if (_26837 == 2)
                                        {
                                            _26849 = float3(0.0, 0.0, 1.0);
                                            _26844 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6685 = _26837 == 3;
                                            float3 _26845;
                                            if (_6685)
                                            {
                                                _26845 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _26845 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_26837 == 4));
                                            }
                                            _26849 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6685));
                                            _26844 = _26845;
                                        }
                                        _26848 = _26849;
                                        _26843 = _26844;
                                    }
                                    _26847 = _26848;
                                    _26842 = _26843;
                                }
                                float2 _6455 = float2(0.5) / _6386;
                                float2 _6458 = _6393 + _6455;
                                float2 _6464 = (_6393 + float2(0.03125)) - _6455;
                                float _6471 = _6189 * fast::clamp(1.0 - (_4523 * 0.00048828125), 0.0, 1.0);
                                int _26852;
                                if (_6471 > 0.300000011920928955078125)
                                {
                                    _26852 = 1;
                                }
                                else
                                {
                                    _26852 = (_6471 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6484 = max(1, (_353._m18 / _26852));
                                float _26854;
                                _26854 = 0.0;
                                float _6558;
                                for (int _26853 = 0; _26853 < _6484; _26854 = _6558, _26853++)
                                {
                                    float3 _6530 = _6437 + (((_26842 * ((_5573 * _3262[_26853].x) - (_5571 * _3262[_26853].y))) - (_26847 * ((_5571 * _3262[_26853].x) + (_5573 * _3262[_26853].y)))) * _6415);
                                    float3 _6702 = abs(_6530);
                                    float _6704 = _6702.x;
                                    float _6706 = _6702.y;
                                    bool _6707 = _6704 >= _6706;
                                    bool _6715;
                                    if (_6707)
                                    {
                                        _6715 = _6704 >= _6702.z;
                                    }
                                    else
                                    {
                                        _6715 = _6707;
                                    }
                                    float _26855;
                                    float _26860;
                                    float _26865;
                                    int _26870;
                                    if (_6715)
                                    {
                                        bool _6721 = _6530.x > 0.0;
                                        float _26856;
                                        if (_6721)
                                        {
                                            _26856 = -_6530.z;
                                        }
                                        else
                                        {
                                            _26856 = _6530.z;
                                        }
                                        _26870 = _6721 ? 0 : 1;
                                        _26865 = _6704;
                                        _26860 = -_6530.y;
                                        _26855 = _26856;
                                    }
                                    else
                                    {
                                        bool _6741 = _6706 >= _6704;
                                        bool _6749;
                                        if (_6741)
                                        {
                                            _6749 = _6706 >= _6702.z;
                                        }
                                        else
                                        {
                                            _6749 = _6741;
                                        }
                                        float _26857;
                                        float _26862;
                                        float _26867;
                                        int _26872;
                                        if (_6749)
                                        {
                                            bool _6755 = _6530.y > 0.0;
                                            float _26863;
                                            if (_6755)
                                            {
                                                _26863 = _6530.z;
                                            }
                                            else
                                            {
                                                _26863 = -_6530.z;
                                            }
                                            _26872 = _6755 ? 2 : 3;
                                            _26867 = _6706;
                                            _26862 = _26863;
                                            _26857 = _6530.x;
                                        }
                                        else
                                        {
                                            bool _6773 = _6530.z > 0.0;
                                            float _26859;
                                            if (_6773)
                                            {
                                                _26859 = _6530.x;
                                            }
                                            else
                                            {
                                                _26859 = -_6530.x;
                                            }
                                            _26872 = _6773 ? 4 : 5;
                                            _26867 = _6702.z;
                                            _26862 = -_6530.y;
                                            _26857 = _26859;
                                        }
                                        _26870 = _26872;
                                        _26865 = _26867;
                                        _26860 = _26862;
                                        _26855 = _26857;
                                    }
                                    float2 _6798 = (float2(_26855, _26860) / float2(2.0 * _26865)) + float2(0.5);
                                    _6798.y = 1.0 - _6798.y;
                                    float3 _6554 = float3(fast::clamp(_6393 + (_6798 * float2(0.03125)), _6458, _6464), _6443);
                                    float _26875;
                                    do
                                    {
                                        if (_26870 == 0)
                                        {
                                            _26875 = _2997.sample_compare(_2997Smplr, _6554.xy, _6443);
                                            break;
                                        }
                                        else
                                        {
                                            if (_26870 == 1)
                                            {
                                                _26875 = _3008.sample_compare(_3008Smplr, _6554.xy, _6443);
                                                break;
                                            }
                                            else
                                            {
                                                if (_26870 == 2)
                                                {
                                                    _26875 = _3019.sample_compare(_3019Smplr, _6554.xy, _6443);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_26870 == 3)
                                                    {
                                                        _26875 = _3030.sample_compare(_3030Smplr, _6554.xy, _6443);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_26870 == 4)
                                                        {
                                                            _26875 = _3041.sample_compare(_3041Smplr, _6554.xy, _6443);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _26875 = _3048.sample_compare(_3048Smplr, _6554.xy, _6443);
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
                                    _6558 = _26854 + _26875;
                                }
                                _26892 = _26854 / float(_6484);
                                break;
                            } while(false);
                            if (_26892 <= 0.0)
                            {
                                _27019 = _26379;
                                _27018 = _26376;
                                break;
                            }
                            bool _6251 = !_6214;
                            bool _6257;
                            if (_6251)
                            {
                                _6257 = _353._m19 != 0;
                            }
                            else
                            {
                                _6257 = _6251;
                            }
                            float _27005;
                            if (_6257)
                            {
                                float _26972;
                                do
                                {
                                    float3 _6892 = fast::normalize(float3(dot(_6203, _4513._m4), dot(_6203, _4513._m5), dot(_6203, _4513._m3)));
                                    float2 _6905 = ((_6892.xy / float2(fast::max(_6892.z, 0.100000001490116119384765625))) * _5173) * _5173;
                                    float _6911 = length(_6905) / exp2(_4530.y);
                                    float _7013 = fast::clamp((_6911 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7013 <= 0.0)
                                    {
                                        _26972 = 1.0;
                                        break;
                                    }
                                    float3 _7020 = float3(_25194, 1.0);
                                    float4 _7022 = _1002.sample(_1002Smplr, _7020.xy, uint(rint(_7020.z)), level(_4530.y));
                                    float _7023 = _7022.w;
                                    float _6924 = 1.0 - _7023;
                                    float _6927 = _7013 * _6924;
                                    float _6944 = fast::clamp(ceil(((_6911 * _6927) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                    float3 _6961 = float3((_6905 * _6927) * (float2(1.0) / float2(int3(_1002.get_width(), _1002.get_height(), _1002.get_array_size()).xy)), _6924) / float3(_6944);
                                    float _26967;
                                    float3 _26970;
                                    _26970 = float3(_25194, _7023);
                                    _26967 = 0.0;
                                    int _26966 = 0;
                                    for (;;)
                                    {
                                        bool _6973 = _26966 < int(_6944);
                                        bool _6979;
                                        if (_6973)
                                        {
                                            _6979 = (_26967 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6979 = _6973;
                                        }
                                        if (_6979)
                                        {
                                            float3 _6983 = _26970 + _6961;
                                            float3 _7030 = float3(_6983.xy, 1.0);
                                            _26970 = _6983;
                                            _26967 = fast::max(_26967, _1002.sample(_1002Smplr, _7030.xy, uint(rint(_7030.z)), level(_4530.y)).w - _6983.z);
                                            _26966++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _26972 = fast::clamp(1.0 - (_26967 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6264 = _26892 * _26972;
                                if (_6264 <= 0.0)
                                {
                                    _27019 = _26379;
                                    _27018 = _26376;
                                    break;
                                }
                                _27005 = _6264;
                            }
                            else
                            {
                                _27005 = _26892;
                            }
                            _27019 = _26379 + ((_6323 * _26834) * _27005);
                            _27018 = _26376 + (((_6323 * _27005) * _26351.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6203 + _4518), _26352)), _26351.w));
                            break;
                        } while(false);
                    }
                    _26378 = _26379;
                    _26375 = _26376;
                }
                else
                {
                    _26378 = float3(0.0);
                    _26375 = float3(0.0);
                }
                float3 _26374;
                float3 _26377;
                _26377 = _26378;
                _26374 = _26375;
                spvUnsafeArray<uint4, 4> _5851;
                float3 _27148;
                float3 _27149;
                for (int _26365 = 0; _26365 < _3843._m0; _26377 = _27149, _26374 = _27148, _26365++)
                {
                    _5851[0] = _3850._m1[0u];
                    _5851[1] = _3850._m1[1u];
                    _5851[2] = _3850._m1[2u];
                    _5851[3] = _3850._m1[3u];
                    if ((_5851[_26365 >> 7][(_26365 >> 5) & 3] & (1u << uint(_26365 & 31))) != 0u)
                    {
                        float3 _26801;
                        float3 _26802;
                        do
                        {
                            float3 _7106 = _3843._m1[_26365]._m0.xyz - _4513._m0;
                            float _7115 = fast::clamp(1.0 - (length(_7106) / _3843._m1[_26365]._m0.w), 0.0, 1.0);
                            if (_7115 <= 0.0)
                            {
                                _26802 = _26377;
                                _26801 = _26374;
                                break;
                            }
                            float3 _7129 = fast::normalize(_353._m2 * float4(_7106, 0.0)).xyz;
                            bool _7140 = _1025._m14 != 0;
                            float _7144 = dot(_7129, _26352);
                            float _26617;
                            if ((((_1025._m7 & 112) != int(0u)) || ((_1025._m7 & 8) != int(0u))) || _7140)
                            {
                                _26617 = abs(_7144);
                            }
                            else
                            {
                                _26617 = fast::max(0.0, _7144);
                            }
                            if ((_7115 * _26617) <= 0.0)
                            {
                                _26802 = _26377;
                                _26801 = _26374;
                                break;
                            }
                            float3 _7236 = (_3843._m1[_26365]._m1.xyz * _3843._m1[_26365]._m1.w) * _353._m13;
                            float3 _7249 = powr(fast::max(mix(float3(dot(_7236, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7236, float3(_353._m14)) * _7115, float3(0.0)), float3(2.2000000476837158203125));
                            float _26675;
                            do
                            {
                                if (_3843._m1[_26365]._m2.x < 0.0)
                                {
                                    _26675 = 1.0;
                                    break;
                                }
                                float2 _7312 = float2(int2(_2997.get_width(), _2997.get_height()));
                                float2 _7319 = _3843._m1[_26365]._m2 / _7312;
                                float3 _7329 = _4513._m0 - _3843._m1[_26365]._m0.xyz;
                                float _7341 = ((_3843._m1[_26365]._m0.w * 3.0) * (length(_7329) / _3843._m1[_26365]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7363 = (_4513._m0 + ((_4513._m1 * _7341) * (1.0 - fast::max(dot(_4513._m1, fast::normalize(-_7329)), 0.0)))) - _3843._m1[_26365]._m0.xyz;
                                float _7369 = length(_7363) / _3843._m1[_26365]._m0.w;
                                float3 _7500 = abs(_7363);
                                float _7502 = _7500.x;
                                float _7504 = _7500.y;
                                bool _7505 = _7502 >= _7504;
                                bool _7513;
                                if (_7505)
                                {
                                    _7513 = _7502 >= _7500.z;
                                }
                                else
                                {
                                    _7513 = _7505;
                                }
                                int _26620;
                                if (_7513)
                                {
                                    _26620 = (_7363.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7539 = _7504 >= _7502;
                                    bool _7547;
                                    if (_7539)
                                    {
                                        _7547 = _7504 >= _7500.z;
                                    }
                                    else
                                    {
                                        _7547 = _7539;
                                    }
                                    int _26622;
                                    if (_7547)
                                    {
                                        _26622 = (_7363.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _26622 = (_7363.z > 0.0) ? 4 : 5;
                                    }
                                    _26620 = _26622;
                                }
                                float3 _26625;
                                float3 _26630;
                                if (_26620 == 0)
                                {
                                    _26630 = float3(0.0, -1.0, 0.0);
                                    _26625 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _26626;
                                    float3 _26631;
                                    if (_26620 == 1)
                                    {
                                        _26631 = float3(0.0, -1.0, 0.0);
                                        _26626 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _26627;
                                        float3 _26632;
                                        if (_26620 == 2)
                                        {
                                            _26632 = float3(0.0, 0.0, 1.0);
                                            _26627 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7611 = _26620 == 3;
                                            float3 _26628;
                                            if (_7611)
                                            {
                                                _26628 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _26628 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_26620 == 4));
                                            }
                                            _26632 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7611));
                                            _26627 = _26628;
                                        }
                                        _26631 = _26632;
                                        _26626 = _26627;
                                    }
                                    _26630 = _26631;
                                    _26625 = _26626;
                                }
                                float2 _7381 = float2(0.5) / _7312;
                                float2 _7384 = _7319 + _7381;
                                float2 _7390 = (_7319 + float2(0.03125)) - _7381;
                                float _7397 = _7115 * fast::clamp(1.0 - (_4523 * 0.00048828125), 0.0, 1.0);
                                int _26635;
                                if (_7397 > 0.300000011920928955078125)
                                {
                                    _26635 = 1;
                                }
                                else
                                {
                                    _26635 = (_7397 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7410 = max(1, (_353._m18 / _26635));
                                float _26637;
                                _26637 = 0.0;
                                float _7484;
                                for (int _26636 = 0; _26636 < _7410; _26637 = _7484, _26636++)
                                {
                                    float3 _7456 = _7363 + (((_26625 * ((_5573 * _3262[_26636].x) - (_5571 * _3262[_26636].y))) - (_26630 * ((_5571 * _3262[_26636].x) + (_5573 * _3262[_26636].y)))) * _7341);
                                    float3 _7628 = abs(_7456);
                                    float _7630 = _7628.x;
                                    float _7632 = _7628.y;
                                    bool _7633 = _7630 >= _7632;
                                    bool _7641;
                                    if (_7633)
                                    {
                                        _7641 = _7630 >= _7628.z;
                                    }
                                    else
                                    {
                                        _7641 = _7633;
                                    }
                                    float _26638;
                                    float _26643;
                                    float _26648;
                                    int _26653;
                                    if (_7641)
                                    {
                                        bool _7647 = _7456.x > 0.0;
                                        float _26639;
                                        if (_7647)
                                        {
                                            _26639 = -_7456.z;
                                        }
                                        else
                                        {
                                            _26639 = _7456.z;
                                        }
                                        _26653 = _7647 ? 0 : 1;
                                        _26648 = _7630;
                                        _26643 = -_7456.y;
                                        _26638 = _26639;
                                    }
                                    else
                                    {
                                        bool _7667 = _7632 >= _7630;
                                        bool _7675;
                                        if (_7667)
                                        {
                                            _7675 = _7632 >= _7628.z;
                                        }
                                        else
                                        {
                                            _7675 = _7667;
                                        }
                                        float _26640;
                                        float _26645;
                                        float _26650;
                                        int _26655;
                                        if (_7675)
                                        {
                                            bool _7681 = _7456.y > 0.0;
                                            float _26646;
                                            if (_7681)
                                            {
                                                _26646 = _7456.z;
                                            }
                                            else
                                            {
                                                _26646 = -_7456.z;
                                            }
                                            _26655 = _7681 ? 2 : 3;
                                            _26650 = _7632;
                                            _26645 = _26646;
                                            _26640 = _7456.x;
                                        }
                                        else
                                        {
                                            bool _7699 = _7456.z > 0.0;
                                            float _26642;
                                            if (_7699)
                                            {
                                                _26642 = _7456.x;
                                            }
                                            else
                                            {
                                                _26642 = -_7456.x;
                                            }
                                            _26655 = _7699 ? 4 : 5;
                                            _26650 = _7628.z;
                                            _26645 = -_7456.y;
                                            _26640 = _26642;
                                        }
                                        _26653 = _26655;
                                        _26648 = _26650;
                                        _26643 = _26645;
                                        _26638 = _26640;
                                    }
                                    float2 _7724 = (float2(_26638, _26643) / float2(2.0 * _26648)) + float2(0.5);
                                    _7724.y = 1.0 - _7724.y;
                                    float3 _7480 = float3(fast::clamp(_7319 + (_7724 * float2(0.03125)), _7384, _7390), _7369);
                                    float _26658;
                                    do
                                    {
                                        if (_26653 == 0)
                                        {
                                            _26658 = _2997.sample_compare(_2997Smplr, _7480.xy, _7369);
                                            break;
                                        }
                                        else
                                        {
                                            if (_26653 == 1)
                                            {
                                                _26658 = _3008.sample_compare(_3008Smplr, _7480.xy, _7369);
                                                break;
                                            }
                                            else
                                            {
                                                if (_26653 == 2)
                                                {
                                                    _26658 = _3019.sample_compare(_3019Smplr, _7480.xy, _7369);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_26653 == 3)
                                                    {
                                                        _26658 = _3030.sample_compare(_3030Smplr, _7480.xy, _7369);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_26653 == 4)
                                                        {
                                                            _26658 = _3041.sample_compare(_3041Smplr, _7480.xy, _7369);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _26658 = _3048.sample_compare(_3048Smplr, _7480.xy, _7369);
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
                                    _7484 = _26637 + _26658;
                                }
                                _26675 = _26637 / float(_7410);
                                break;
                            } while(false);
                            if (_26675 <= 0.0)
                            {
                                _26802 = _26377;
                                _26801 = _26374;
                                break;
                            }
                            bool _7177 = !_7140;
                            bool _7183;
                            if (_7177)
                            {
                                _7183 = _353._m19 != 0;
                            }
                            else
                            {
                                _7183 = _7177;
                            }
                            float _26788;
                            if (_7183)
                            {
                                float _26755;
                                do
                                {
                                    float3 _7818 = fast::normalize(float3(dot(_7129, _4513._m4), dot(_7129, _4513._m5), dot(_7129, _4513._m3)));
                                    float2 _7831 = ((_7818.xy / float2(fast::max(_7818.z, 0.100000001490116119384765625))) * _5173) * _5173;
                                    float _7837 = length(_7831) / exp2(_4530.y);
                                    float _7939 = fast::clamp((_7837 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7939 <= 0.0)
                                    {
                                        _26755 = 1.0;
                                        break;
                                    }
                                    float3 _7946 = float3(_25194, 1.0);
                                    float4 _7948 = _1002.sample(_1002Smplr, _7946.xy, uint(rint(_7946.z)), level(_4530.y));
                                    float _7949 = _7948.w;
                                    float _7850 = 1.0 - _7949;
                                    float _7853 = _7939 * _7850;
                                    float _7870 = fast::clamp(ceil(((_7837 * _7853) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                    float3 _7887 = float3((_7831 * _7853) * (float2(1.0) / float2(int3(_1002.get_width(), _1002.get_height(), _1002.get_array_size()).xy)), _7850) / float3(_7870);
                                    float _26750;
                                    float3 _26753;
                                    _26753 = float3(_25194, _7949);
                                    _26750 = 0.0;
                                    int _26749 = 0;
                                    for (;;)
                                    {
                                        bool _7899 = _26749 < int(_7870);
                                        bool _7905;
                                        if (_7899)
                                        {
                                            _7905 = (_26750 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7905 = _7899;
                                        }
                                        if (_7905)
                                        {
                                            float3 _7909 = _26753 + _7887;
                                            float3 _7956 = float3(_7909.xy, 1.0);
                                            _26753 = _7909;
                                            _26750 = fast::max(_26750, _1002.sample(_1002Smplr, _7956.xy, uint(rint(_7956.z)), level(_4530.y)).w - _7909.z);
                                            _26749++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _26755 = fast::clamp(1.0 - (_26750 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7190 = _26675 * _26755;
                                if (_7190 <= 0.0)
                                {
                                    _26802 = _26377;
                                    _26801 = _26374;
                                    break;
                                }
                                _26788 = _7190;
                            }
                            else
                            {
                                _26788 = _26675;
                            }
                            _26802 = _26377 + ((_7249 * _26617) * _26788);
                            _26801 = _26374 + (((_7249 * _26788) * _26351.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7129 + _4518), _26352)), _26351.w));
                            break;
                        } while(false);
                        _27149 = _26802;
                        _27148 = _26801;
                    }
                    else
                    {
                        _27149 = _26377;
                        _27148 = _26374;
                    }
                }
                float3 _26428;
                do
                {
                    float4 _8079 = _1427.sample(_1427Smplr, _4513._m7);
                    float3 _8087 = ((_8079.xyz * 2.0) - float3(1.0)) * _353._m15;
                    float _8005 = length(_8087);
                    if (_8005 == 0.0)
                    {
                        _26428 = _26377;
                        break;
                    }
                    float _8031 = _8005 * ((dot(_4513._m3, fast::normalize(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz) * _8087)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8031 == 0.0)
                    {
                        _26428 = _26377;
                        break;
                    }
                    float3 _8047 = (_4513._m0 * 0.0500000007450580596923828125) + float3(float(_353._m11) * 0.0005000000237487256526947021484375);
                    float3 _8102 = floor(_8047);
                    float3 _8105 = _8047 - _8102;
                    float3 _8113 = (_8105 * _8105) * (float3(3.0) - (_8105 * 2.0));
                    float3 _8187 = fract(_8102 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8196 = _8187 + float3(dot(_8187, _8187.yxz + float3(19.1900005340576171875)));
                    float _8198 = _8196.x;
                    float _8200 = _8196.y;
                    float _8203 = _8196.z;
                    float3 _8230 = fract((_8102 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8239 = _8230 + float3(dot(_8230, _8230.yxz + float3(19.1900005340576171875)));
                    float _8241 = _8239.x;
                    float _8243 = _8239.y;
                    float _8246 = _8239.z;
                    float _8127 = _8113.x;
                    float3 _8273 = fract((_8102 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8282 = _8273 + float3(dot(_8273, _8273.yxz + float3(19.1900005340576171875)));
                    float _8284 = _8282.x;
                    float _8286 = _8282.y;
                    float _8289 = _8282.z;
                    float3 _8316 = fract((_8102 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8325 = _8316 + float3(dot(_8316, _8316.yxz + float3(19.1900005340576171875)));
                    float _8327 = _8325.x;
                    float _8329 = _8325.y;
                    float _8332 = _8325.z;
                    float _8145 = _8113.z;
                    float3 _8359 = fract((_8102 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8368 = _8359 + float3(dot(_8359, _8359.yxz + float3(19.1900005340576171875)));
                    float _8370 = _8368.x;
                    float _8372 = _8368.y;
                    float _8375 = _8368.z;
                    float3 _8402 = fract((_8102 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8411 = _8402 + float3(dot(_8402, _8402.yxz + float3(19.1900005340576171875)));
                    float _8413 = _8411.x;
                    float _8415 = _8411.y;
                    float _8418 = _8411.z;
                    float3 _8445 = fract((_8102 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8454 = _8445 + float3(dot(_8445, _8445.yxz + float3(19.1900005340576171875)));
                    float _8456 = _8454.x;
                    float _8458 = _8454.y;
                    float _8461 = _8454.z;
                    float3 _8488 = fract((_8102 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8497 = _8488 + float3(dot(_8488, _8488.yxz + float3(19.1900005340576171875)));
                    float _8499 = _8497.x;
                    float _8501 = _8497.y;
                    float _8504 = _8497.z;
                    float _8182 = mix(mix(mix(dot(_8105, float3(-1.0) + (fract(float3((_8198 + _8200) * _8203, (_8198 + _8203) * _8200, (_8200 + _8203) * _8198)) * 2.0)), dot(_8105 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8241 + _8243) * _8246, (_8241 + _8246) * _8243, (_8243 + _8246) * _8241)) * 2.0)), _8127), mix(dot(_8105 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8284 + _8286) * _8289, (_8284 + _8289) * _8286, (_8286 + _8289) * _8284)) * 2.0)), dot(_8105 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8327 + _8329) * _8332, (_8327 + _8332) * _8329, (_8329 + _8332) * _8327)) * 2.0)), _8127), _8145), mix(mix(dot(_8105 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8370 + _8372) * _8375, (_8370 + _8375) * _8372, (_8372 + _8375) * _8370)) * 2.0)), dot(_8105 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8413 + _8415) * _8418, (_8413 + _8418) * _8415, (_8415 + _8418) * _8413)) * 2.0)), _8127), mix(dot(_8105 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8456 + _8458) * _8461, (_8456 + _8461) * _8458, (_8458 + _8461) * _8456)) * 2.0)), dot(_8105 - float3(1.0), float3(-1.0) + (fract(float3((_8499 + _8501) * _8504, (_8499 + _8504) * _8501, (_8501 + _8504) * _8499)) * 2.0)), _8127), _8145), _8113.y);
                    _26428 = _26377 + fast::max(float3(0.0), ((_6007 + _26377) * _8031) * fast::clamp(powr(1.019999980926513671875 - abs(_8182), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _5585 = float3(_5551);
                _26434 = mix(_6007, _4513._m9, _5585);
                _26433 = mix(_26428, _4513._m10, _5585);
                _26432 = _26374 * (1.0 - _5551);
            }
            else
            {
                _26434 = _4513._m9;
                _26433 = _4513._m10;
                _26432 = float3(0.0);
            }
            bool _8554 = (_1025._m7 & 112) != int(0u);
            bool _8558 = (_1025._m7 & 8) != int(0u);
            bool _8561 = _1025._m14 != 0;
            float _8699 = 1.0 - fast::clamp(_5549 * 0.001953125, 0.0, 1.0);
            float3 _26447;
            float3 _26448;
            _26448 = _26433;
            _26447 = _26432;
            float3 _27162;
            float3 _27163;
            float _27227;
            float _26490;
            for (int _26446 = 0; _26446 < _353._m27; _26490 = _27227, _26448 = _27163, _26447 = _27162, _26446++)
            {
                float3 _8583 = fast::normalize(_353._m2 * float4(_353._m29[_26446]._m0.xyz, 0.0)).xyz;
                float _8587 = dot(_8583, _26352);
                float _26458;
                if ((_8554 || _8558) || _8561)
                {
                    _26458 = abs(_8587);
                }
                else
                {
                    _26458 = fast::max(0.0, _8587);
                }
                if (_26458 <= 0.0)
                {
                    _27227 = _26490;
                    _27163 = _26448;
                    _27162 = _26447;
                    continue;
                }
                float _26509;
                if (_353._m29[_26446]._m5 > 0.0)
                {
                    float _8743 = mix(1.0, _2517.sample(_2517Smplr, (((_4513._m0.xy + (_353._m41.xy * (_353._m41.z - _4513._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_26446]._m5 * fast::clamp(1.0 - ((_4513._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                    if (_8743 <= 0.0)
                    {
                        _27227 = _26490;
                        _27163 = _26448;
                        _27162 = _26447;
                        continue;
                    }
                    _26509 = _8743;
                }
                else
                {
                    _26509 = 1.0;
                }
                float3 _8623 = fast::normalize(_4513._m1);
                float _26485;
                do
                {
                    if (_353._m29[_26446]._m3 == 0)
                    {
                        _26485 = 1.0;
                        break;
                    }
                    float2 _8795 = float2(1.0) / float2(int3(_2633.get_width(), _2633.get_height(), _2633.get_array_size()).xy);
                    bool _26477;
                    float _26486;
                    int _26461 = 0;
                    for (;;)
                    {
                        if (_26461 < _353._m29[_26446]._m3)
                        {
                            int _8878 = _26461 / 4;
                            int _8880 = spvSMod(_26461, 4);
                            float4 _8896 = _353._m29[_26446]._m7[_26461] * float4(_4513._m0 + (_8623 * _353._m29[_26446]._m2[_8878][_8880]), 1.0);
                            float _8899 = _8896.x * 0.5;
                            float _8900 = _8899 + 0.5;
                            float _8903 = _8896.y * 0.5;
                            float _8904 = 0.5 - _8903;
                            float _8906 = _8896.z;
                            float3 _8907 = float3(_8900, _8904, _8906);
                            float _8923 = _8795.x * 2.0;
                            float _8924 = fast::min(fast::min(_8900, _8904), fast::min(0.5 - _8899, _8903 + 0.5)) - _8923;
                            if ((isunordered(_8924, 0.0) || _8924 < 0.0))
                            {
                                _26461++;
                                continue;
                            }
                            float _8972 = float(_353._m29[_26446]._m4 + _26461);
                            int _26462;
                            float _26463;
                            _26463 = 0.0;
                            _26462 = -1;
                            float _26484;
                            for (; _26462 <= 1; _26463 = _26484, _26462++)
                            {
                                _26484 = _26463;
                                for (int _26482 = -1; _26482 <= 1; )
                                {
                                    float4 _8999 = float4(_8907.xy + (float2(float(_26462), float(_26482)) * _8795), _8972, _8906);
                                    _26484 += _2633.sample_compare(_2633Smplr, _8999.xy, uint(rint(_8999.z)), _8906);
                                    _26482++;
                                    continue;
                                }
                            }
                            float _9013 = _26463 * 0.111111111938953399658203125;
                            int _8944 = _26461 + 1;
                            bool _8950 = _353._m29[_26446]._m6 > 0.0;
                            float _26464;
                            if ((_8944 == _353._m29[_26446]._m3) && _8950)
                            {
                                _26464 = mix(1.0, _9013, fast::clamp(_8924 / _353._m29[_26446]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _26464 = _9013;
                            }
                            float _8820 = _8924 * 10.0;
                            bool _8822 = _8820 < 1.0;
                            bool _8829;
                            if (_8822)
                            {
                                _8829 = _8944 < _353._m29[_26446]._m3;
                            }
                            else
                            {
                                _8829 = _8822;
                            }
                            float _26474;
                            if (_8829)
                            {
                                float4 _9038 = _353._m29[_26446]._m7[_8944] * float4(_4513._m0 + (_8623 * _353._m29[_26446]._m2[_8944 / 4][spvSMod(_8944, 4)]), 1.0);
                                float _9041 = _9038.x * 0.5;
                                float _9042 = _9041 + 0.5;
                                float _9045 = _9038.y * 0.5;
                                float _9046 = 0.5 - _9045;
                                float _9048 = _9038.z;
                                float3 _9049 = float3(_9042, _9046, _9048);
                                float _9066 = fast::min(fast::min(_9042, _9046), fast::min(0.5 - _9041, _9045 + 0.5)) - _8923;
                                float _26475;
                                if (_9066 >= 0.0)
                                {
                                    float _9114 = float(_353._m29[_26446]._m4 + _8944);
                                    int _26469;
                                    float _26470;
                                    _26470 = 0.0;
                                    _26469 = -1;
                                    float _26481;
                                    for (; _26469 <= 1; _26470 = _26481, _26469++)
                                    {
                                        _26481 = _26470;
                                        for (int _26479 = -1; _26479 <= 1; )
                                        {
                                            float4 _9141 = float4(_9049.xy + (float2(float(_26469), float(_26479)) * _8795), _9114, _9048);
                                            _26481 += _2633.sample_compare(_2633Smplr, _9141.xy, uint(rint(_9141.z)), _9048);
                                            _26479++;
                                            continue;
                                        }
                                    }
                                    float _9155 = _26470 * 0.111111111938953399658203125;
                                    float _26471;
                                    if (((_26461 + 2) == _353._m29[_26446]._m3) && _8950)
                                    {
                                        _26471 = mix(1.0, _9155, fast::clamp(_9066 / _353._m29[_26446]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _26471 = _9155;
                                    }
                                    _26475 = mix(_26471, _26464, _8820);
                                }
                                else
                                {
                                    float _26476;
                                    if (_8950)
                                    {
                                        _26476 = mix(1.0, _26464, _8820);
                                    }
                                    else
                                    {
                                        _26476 = _26464;
                                    }
                                    _26475 = _26476;
                                }
                                _26474 = _26475;
                            }
                            else
                            {
                                _26474 = _26464;
                            }
                            _26486 = _26474;
                            _26477 = true;
                            break;
                        }
                        else
                        {
                            _26486 = _26490;
                            _26477 = false;
                            break;
                        }
                    }
                    if (_26477)
                    {
                        _26485 = _26486;
                        break;
                    }
                    _26485 = 1.0;
                    break;
                } while(false);
                float _8629 = _26509 * _26485;
                if (_8629 <= 0.0)
                {
                    _27227 = _26485;
                    _27163 = _26448;
                    _27162 = _26447;
                    continue;
                }
                bool _8635 = !_8561;
                bool _8641;
                if (_8635)
                {
                    _8641 = _353._m19 != 0;
                }
                else
                {
                    _8641 = _8635;
                }
                bool _8647;
                if (_8641)
                {
                    _8647 = _5173 != 0.0;
                }
                else
                {
                    _8647 = _8641;
                }
                float _26607;
                if (_8647 && (_8699 > 0.0))
                {
                    float _26562;
                    do
                    {
                        float3 _9193 = fast::normalize(float3(dot(_8583, _4513._m4), dot(_8583, _4513._m5), dot(_8583, _4513._m3)));
                        float2 _9206 = ((_9193.xy / float2(fast::max(_9193.z, 0.100000001490116119384765625))) * _5173) * _5173;
                        float _9212 = length(_9206) / exp2(_4530.y);
                        float _9314 = fast::clamp((_9212 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                        if (_9314 <= 0.0)
                        {
                            _26562 = 1.0;
                            break;
                        }
                        float3 _9321 = float3(_25194, 1.0);
                        float4 _9323 = _1002.sample(_1002Smplr, _9321.xy, uint(rint(_9321.z)), level(_4530.y));
                        float _9324 = _9323.w;
                        float _9225 = 1.0 - _9324;
                        float _9228 = _9314 * _9225;
                        float _9245 = fast::clamp(ceil(((_9212 * _9228) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                        float3 _9262 = float3((_9206 * _9228) * (float2(1.0) / float2(int3(_1002.get_width(), _1002.get_height(), _1002.get_array_size()).xy)), _9225) / float3(_9245);
                        float _26557;
                        float3 _26560;
                        _26560 = float3(_25194, _9324);
                        _26557 = 0.0;
                        int _26556 = 0;
                        for (;;)
                        {
                            bool _9274 = _26556 < int(_9245);
                            bool _9280;
                            if (_9274)
                            {
                                _9280 = (_26557 * 32.0) < 1.0;
                            }
                            else
                            {
                                _9280 = _9274;
                            }
                            if (_9280)
                            {
                                float3 _9284 = _26560 + _9262;
                                float3 _9331 = float3(_9284.xy, 1.0);
                                _26560 = _9284;
                                _26557 = fast::max(_26557, _1002.sample(_1002Smplr, _9331.xy, uint(rint(_9331.z)), level(_4530.y)).w - _9284.z);
                                _26556++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        _26562 = fast::clamp(1.0 - (_26557 * 32.0), 0.0, 1.0);
                        break;
                    } while(false);
                    float _8659 = _8629 * mix(1.0, _26562, _8699);
                    if (_8659 <= 0.0)
                    {
                        _27227 = _26485;
                        _27163 = _26448;
                        _27162 = _26447;
                        continue;
                    }
                    _26607 = _8659;
                }
                else
                {
                    _26607 = _8629;
                }
                float3 _9354 = (_353._m29[_26446]._m1.xyz * _353._m29[_26446]._m1.w) * _353._m13;
                float3 _9367 = powr(fast::max(mix(float3(dot(_9354, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9354, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _27227 = _26485;
                _27163 = _26448 + ((_9367 * _26458) * _26607);
                _27162 = _26447 + (((_9367 * _26607) * _26351.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8583 + _4518), _26352)), _26351.w));
            }
            float4 _4588 = out.m_4447;
            float3 _9415 = powr(fast::max((powr(fast::max(_4588.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_26434 + _26448)) + _26447, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_4447.x = _9415.x;
            out.m_4447.y = _9415.y;
            out.m_4447.z = _9415.z;
            float4 _4601 = out.m_4447;
            float _9423 = _353._m6.w * _353._m34;
            float3 _9497 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
            float3 _9498 = -_9497;
            float _9450 = _9498.z;
            float _9454 = fast::min(_9450, _4513._m0.z);
            float _9458 = fast::max(_9450, _4513._m0.z);
            float _9461 = _9458 - _9454;
            float _26449;
            if (_9461 > 1.0)
            {
                _26449 = ((fast::min(_9458, _353._m35) - fast::min(_9454, _353._m35)) + (_353._m37 * (exp((-fast::max(fast::max(_9454, _353._m35) - _353._m35, 0.0)) / _353._m37) - exp((-fast::max(fast::max(_9458, _353._m35) - _353._m35, 0.0)) / _353._m37)))) / _9461;
            }
            else
            {
                _26449 = exp((-fast::max((0.5 * (_9454 + _9458)) - _353._m35, 0.0)) / _353._m37);
            }
            float3 _4614 = mix(_4601.xyz, _353._m6.xyz, float3(_9423 * smoothstep(_353._m7.x, fast::max(_353._m7.y, _353._m7.x + 1.0), _4523 * mix(_26449, 1.0, _353._m36))));
            out.m_4447.x = _4614.x;
            out.m_4447.y = _4614.y;
            out.m_4447.z = _4614.z;
            float _26454;
            do
            {
                if (_353._m6.w <= 0.0)
                {
                    _26454 = 0.0;
                    break;
                }
                float _26450;
                do
                {
                    if (_353._m28.y <= 0.0)
                    {
                        _26450 = 0.0;
                        break;
                    }
                    _26450 = smoothstep(_353._m28.x, fast::max(_353._m28.y, _353._m28.x + 1.0), distance(_9498, _4513._m0));
                    break;
                } while(false);
                float _26453;
                do
                {
                    if (_353._m7.w <= 0.0)
                    {
                        _26453 = 0.0;
                        break;
                    }
                    float _26452;
                    _26452 = 0.0;
                    for (int _26451 = 0; _26451 < 16; )
                    {
                        float2 _9665 = mix(_9498.xy, _4513._m0.xy, float2((float(_26451) + 0.5) * 0.0625));
                        float2 _9676 = fast::min(_9665 - _353._m8.xy, _353._m8.zw - _9665);
                        _26452 += (1.0 - smoothstep(0.0, _353._m7.w, fast::min(_9676.x, _9676.y)));
                        _26451++;
                        continue;
                    }
                    _26453 = 1.0 - exp(-(((_26452 * 0.375) * distance(_9498.xy, _4513._m0.xy)) / _353._m7.w));
                    break;
                } while(false);
                _26454 = _353._m6.w * fast::max(_26450, _26453);
                break;
            } while(false);
            if (_26454 > 0.0)
            {
                float4 _4630 = out.m_4447;
                float3 _9716 = fast::normalize(_4513._m0 + _9497);
                float4 _9750 = _925.sample(_925Smplr, float3(-_9716.x, _9716.yz));
                float _9773 = fast::max(dot(_9716, _353._m31.xyz), 0.0);
                float _9777 = 1.0 - abs(_9716.z);
                float _26456;
                do
                {
                    if (_353._m7.z <= 0.0)
                    {
                        _26456 = 0.0;
                        break;
                    }
                    float3 _9832 = fast::normalize(_9716);
                    float _9834 = _9832.z;
                    float _26455;
                    if (_9834 > 0.0)
                    {
                        _26455 = fast::clamp((fast::max(_353._m35 - _9450, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_9450, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_9834 * _353._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _26455 = 1.0;
                    }
                    _26456 = (_9423 * (1.0 - smoothstep(0.0, _353._m7.z, _9834))) * mix(_26455, 1.0, _353._m36);
                    break;
                } while(false);
                float3 _4638 = mix(_4630.xyz, mix((_9750.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_9773 * _9773) * _9773) * _9773) * _9777) * _9777) + (0.5 * powr(_9773, 64.0)))), _353._m6.xyz, float3(fast::max(_26456, _353._m6.w * _353._m30.w))), float3(_26454));
                out.m_4447.x = _4638.x;
                out.m_4447.y = _4638.y;
                out.m_4447.z = _4638.z;
            }
        }
        else
        {
            bool _4651 = (_1025._m14 & 6291456) != 0;
            bool _4657;
            if (_4651)
            {
                _4657 = _3850._m2 >= 0;
            }
            else
            {
                _4657 = _4651;
            }
            bool _4665;
            if (_4657)
            {
                _4665 = _3850._m3 != 0;
            }
            else
            {
                _4665 = _4657;
            }
            float2 _25197;
            if (_4657)
            {
                _25197 = gl_FragCoord.xy / float2(_353._m0.zw);
            }
            else
            {
                _25197 = _25194;
            }
            float2 _25204;
            if (_4665)
            {
                float2 _23324 = _25197;
                _23324.x = 1.0 - _25197.x;
                _25204 = _23324;
            }
            else
            {
                _25204 = _25197;
            }
            bool _4697;
            if (_4657)
            {
                _4697 = (_1025._m14 & 16384) == 16384;
            }
            else
            {
                _4697 = _4657;
            }
            float2 _25205;
            if (_4697)
            {
                float3 _4703 = fast::normalize(_4513._m3);
                float3 _9919 = float3(_25194, 1.0);
                float4 _9920 = _1002.sample(_1002Smplr, _9919.xy, uint(rint(_9919.z)));
                float2 _4735 = (fast::normalize(float3x3(_4513._m4, _4513._m5, _4703) * (((_9920.xyz * 2.0) - float3(1.0)) * float3(_1025._m9, _1025._m9, 1.0))) - _4703).xy * _1025._m23;
                float _4738 = -_4735.y;
                float2 _23327 = _4735;
                _23327.y = _4738;
                float2 _25201;
                if (_4665)
                {
                    _25201 = float2(-_4735.x, _4738);
                }
                else
                {
                    _25201 = _23327;
                }
                _25205 = _25204 + _25201;
            }
            else
            {
                _25205 = _25204;
            }
            float2 _25210;
            if ((_1025._m14 & 32768) == 32768)
            {
                float4 _4781 = _4768.sample(_4768Smplr, (select(_25205, _4513._m6, bool2(_4657)) + float2((float(_353._m11) * _1025._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4787 = (_4781.xy - float2(0.5)) * _1025._m6.y;
                float2 _25211;
                if (_4657)
                {
                    float2 _4794 = dfdx(_4513._m6);
                    float2 _4798 = dfdy(_4513._m6);
                    float _4801 = _4794.x;
                    float _4803 = _4798.y;
                    float _4806 = _4798.x;
                    float _4808 = _4794.y;
                    float _4810 = (_4801 * _4803) - (_4806 * _4808);
                    float2 _25212;
                    if (abs(_4810) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4821 = _4787.x;
                        float _4826 = _4787.y;
                        float2 _4843 = float2((_4803 * _4821) - (_4806 * _4826), (_4801 * _4826) - (_4808 * _4821)) / float2(_4810);
                        float2 _25208;
                        if (_4665)
                        {
                            float2 _23345 = _4843;
                            _23345.x = -_4843.x;
                            _25208 = _23345;
                        }
                        else
                        {
                            _25208 = _4843;
                        }
                        _25212 = _25205 + (_25208 / float2(_353._m0.zw));
                    }
                    else
                    {
                        _25212 = _25205;
                    }
                    _25211 = _25212;
                }
                else
                {
                    _25211 = _25205 + _4787;
                }
                _25210 = _25211;
            }
            else
            {
                _25210 = _25205;
            }
            float4 _25228;
            if (_4657)
            {
                float3 _4873 = float3(_25210, float(_3850._m2));
                _25228 = float4(_4494.sample(_4494Smplr, _4873.xy, uint(rint(_4873.z))).xyz, 1.0);
            }
            else
            {
                float4 _25229;
                if ((_1025._m14 & 33554432) == 33554432)
                {
                    float3 _9990 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
                    float3 _9991 = -_9990;
                    float3 _9946 = fast::normalize(_4513._m0 + _9990);
                    float3 _9951 = faceforward(fast::normalize(_4513._m1), _9946, _4513._m1);
                    float _9956 = fast::clamp(1.0 + dot(_9951, _9946), 0.0, 1.0);
                    float3 _9959 = reflect(_9946, _9951);
                    float4 _10007 = _925.sample(_925Smplr, float3(-_9959.x, _9959.yz));
                    float _10030 = fast::max(dot(_9959, _353._m31.xyz), 0.0);
                    float _10034 = 1.0 - abs(_9959.z);
                    float _25227;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _25227 = 0.0;
                            break;
                        }
                        float3 _10089 = fast::normalize(_9959);
                        float _10091 = _10089.z;
                        float _25226;
                        if (_10091 > 0.0)
                        {
                            float _10095 = _9991.z;
                            _25226 = fast::clamp((fast::max(_353._m35 - _10095, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_10095, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_10091 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _25226 = 1.0;
                        }
                        _25227 = ((_353._m6.w * _353._m34) * (1.0 - smoothstep(0.0, _353._m7.z, _10091))) * mix(_25226, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _10018 = mix((_10007.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_10030 * _10030) * _10030) * _10030) * _10034) * _10034) + (0.5 * powr(_10030, 64.0)))), _353._m6.xyz, float3(fast::max(_25227, _353._m6.w * _353._m30.w)));
                    _25229 = float4(_10018, mix(0.07999999821186065673828125, 1.0, (((_9956 * _9956) * _9956) * _9956) * _9956));
                }
                else
                {
                    float4 _25230;
                    if ((_1025._m14 & 67108864) == 67108864)
                    {
                        bool _4907 = (_1025._m14 & 16777216) == 16777216;
                        bool _4915;
                        if (_4907)
                        {
                            _4915 = _4523 >= _1025._m25;
                        }
                        else
                        {
                            _4915 = _4907;
                        }
                        if (_4915)
                        {
                            discard_fragment();
                        }
                        float2 _10268 = float2(_4513._m0.x - _1025._m28, _1025._m29 - _4513._m0.y) * _1025._m30;
                        float2 _10272 = fast::clamp(_10268, float2(0.0), float2(1.0));
                        float4 _10275 = _1162.sample(_1162Smplr, _10272);
                        float2 _10277 = _4513._m0.xy * 1.7000000476837158203125;
                        float2 _10826 = fract(_10277);
                        int2 _10829 = int2(floor(_10277));
                        float2 _10837 = (_10826 * _10826) * (float2(3.0) - (_10826 * 2.0));
                        uint2 _10882 = (uint2(_10829) * uint2(1664525u)) + uint2(1013904223u);
                        uint _10884 = _10882.y;
                        uint _10888 = _10882.x + (_10884 * 1664525u);
                        uint2 _27275 = uint2(_10888, _10884 + (_10888 * 1664525u));
                        uint2 _10901 = _27275 ^ (_27275 >> uint2(16u));
                        uint _10903 = _10901.y;
                        uint _10907 = _10901.x + (_10903 * 1664525u);
                        uint2 _27276 = uint2(_10907, _10903 + (_10907 * 1664525u));
                        uint2 _10920 = _27276 ^ (_27276 >> uint2(16u));
                        uint2 _10934 = (uint2(_10829 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _10936 = _10934.y;
                        uint _10940 = _10934.x + (_10936 * 1664525u);
                        uint2 _27277 = uint2(_10940, _10936 + (_10940 * 1664525u));
                        uint2 _10953 = _27277 ^ (_27277 >> uint2(16u));
                        uint _10955 = _10953.y;
                        uint _10959 = _10953.x + (_10955 * 1664525u);
                        uint2 _27278 = uint2(_10959, _10955 + (_10959 * 1664525u));
                        uint2 _10972 = _27278 ^ (_27278 >> uint2(16u));
                        uint2 _10986 = (uint2(_10829 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _10988 = _10986.y;
                        uint _10992 = _10986.x + (_10988 * 1664525u);
                        uint2 _27279 = uint2(_10992, _10988 + (_10992 * 1664525u));
                        uint2 _11005 = _27279 ^ (_27279 >> uint2(16u));
                        uint _11007 = _11005.y;
                        uint _11011 = _11005.x + (_11007 * 1664525u);
                        uint2 _27280 = uint2(_11011, _11007 + (_11011 * 1664525u));
                        uint2 _11024 = _27280 ^ (_27280 >> uint2(16u));
                        uint2 _11038 = (uint2(_10829 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11040 = _11038.y;
                        uint _11044 = _11038.x + (_11040 * 1664525u);
                        uint2 _27281 = uint2(_11044, _11040 + (_11044 * 1664525u));
                        uint2 _11057 = _27281 ^ (_27281 >> uint2(16u));
                        uint _11059 = _11057.y;
                        uint _11063 = _11057.x + (_11059 * 1664525u);
                        uint2 _27282 = uint2(_11063, _11059 + (_11063 * 1664525u));
                        uint2 _11076 = _27282 ^ (_27282 >> uint2(16u));
                        float _10864 = _10837.x;
                        float2 _10284 = (_4513._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _11096 = fract(_10284);
                        int2 _11099 = int2(floor(_10284));
                        float2 _11107 = (_11096 * _11096) * (float2(3.0) - (_11096 * 2.0));
                        uint2 _11152 = (uint2(_11099) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11154 = _11152.y;
                        uint _11158 = _11152.x + (_11154 * 1664525u);
                        uint2 _27283 = uint2(_11158, _11154 + (_11158 * 1664525u));
                        uint2 _11171 = _27283 ^ (_27283 >> uint2(16u));
                        uint _11173 = _11171.y;
                        uint _11177 = _11171.x + (_11173 * 1664525u);
                        uint2 _27284 = uint2(_11177, _11173 + (_11177 * 1664525u));
                        uint2 _11190 = _27284 ^ (_27284 >> uint2(16u));
                        uint2 _11204 = (uint2(_11099 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11206 = _11204.y;
                        uint _11210 = _11204.x + (_11206 * 1664525u);
                        uint2 _27285 = uint2(_11210, _11206 + (_11210 * 1664525u));
                        uint2 _11223 = _27285 ^ (_27285 >> uint2(16u));
                        uint _11225 = _11223.y;
                        uint _11229 = _11223.x + (_11225 * 1664525u);
                        uint2 _27286 = uint2(_11229, _11225 + (_11229 * 1664525u));
                        uint2 _11242 = _27286 ^ (_27286 >> uint2(16u));
                        uint2 _11256 = (uint2(_11099 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11258 = _11256.y;
                        uint _11262 = _11256.x + (_11258 * 1664525u);
                        uint2 _27287 = uint2(_11262, _11258 + (_11262 * 1664525u));
                        uint2 _11275 = _27287 ^ (_27287 >> uint2(16u));
                        uint _11277 = _11275.y;
                        uint _11281 = _11275.x + (_11277 * 1664525u);
                        uint2 _27288 = uint2(_11281, _11277 + (_11281 * 1664525u));
                        uint2 _11294 = _27288 ^ (_27288 >> uint2(16u));
                        uint2 _11308 = (uint2(_11099 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11310 = _11308.y;
                        uint _11314 = _11308.x + (_11310 * 1664525u);
                        uint2 _27289 = uint2(_11314, _11310 + (_11314 * 1664525u));
                        uint2 _11327 = _27289 ^ (_27289 >> uint2(16u));
                        uint _11329 = _11327.y;
                        uint _11333 = _11327.x + (_11329 * 1664525u);
                        uint2 _27290 = uint2(_11333, _11329 + (_11333 * 1664525u));
                        uint2 _11346 = _27290 ^ (_27290 >> uint2(16u));
                        float _11134 = _11107.x;
                        float _10293 = ((_10275.z * 255.0) - 128.0) * 0.25;
                        float _10296 = _10293 + (((mix(mix(float((_10920.x ^ _10920.y) >> 8u) * 5.9604644775390625e-08, float((_10972.x ^ _10972.y) >> 8u) * 5.9604644775390625e-08, _10864), mix(float((_11024.x ^ _11024.y) >> 8u) * 5.9604644775390625e-08, float((_11076.x ^ _11076.y) >> 8u) * 5.9604644775390625e-08, _10864), _10837.y) - 0.5) * 0.5) + ((mix(mix(float((_11190.x ^ _11190.y) >> 8u) * 5.9604644775390625e-08, float((_11242.x ^ _11242.y) >> 8u) * 5.9604644775390625e-08, _11134), mix(float((_11294.x ^ _11294.y) >> 8u) * 5.9604644775390625e-08, float((_11346.x ^ _11346.y) >> 8u) * 5.9604644775390625e-08, _11134), _11107.y) - 0.5) * 0.89999997615814208984375));
                        float _10299 = fast::max(fwidth(_10296), 0.0199999995529651641845703125);
                        float _10303 = _10275.x * 15.9375;
                        float _10308 = smoothstep(-_10299, _10299, _10296);
                        float2 _10312 = (_4513._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _11366 = fract(_10312);
                        int2 _11369 = int2(floor(_10312));
                        float2 _11377 = (_11366 * _11366) * (float2(3.0) - (_11366 * 2.0));
                        uint2 _11422 = (uint2(_11369) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11424 = _11422.y;
                        uint _11428 = _11422.x + (_11424 * 1664525u);
                        uint2 _27293 = uint2(_11428, _11424 + (_11428 * 1664525u));
                        uint2 _11441 = _27293 ^ (_27293 >> uint2(16u));
                        uint _11443 = _11441.y;
                        uint _11447 = _11441.x + (_11443 * 1664525u);
                        uint2 _27294 = uint2(_11447, _11443 + (_11447 * 1664525u));
                        uint2 _11460 = _27294 ^ (_27294 >> uint2(16u));
                        uint2 _11474 = (uint2(_11369 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11476 = _11474.y;
                        uint _11480 = _11474.x + (_11476 * 1664525u);
                        uint2 _27295 = uint2(_11480, _11476 + (_11480 * 1664525u));
                        uint2 _11493 = _27295 ^ (_27295 >> uint2(16u));
                        uint _11495 = _11493.y;
                        uint _11499 = _11493.x + (_11495 * 1664525u);
                        uint2 _27296 = uint2(_11499, _11495 + (_11499 * 1664525u));
                        uint2 _11512 = _27296 ^ (_27296 >> uint2(16u));
                        uint2 _11526 = (uint2(_11369 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11528 = _11526.y;
                        uint _11532 = _11526.x + (_11528 * 1664525u);
                        uint2 _27297 = uint2(_11532, _11528 + (_11532 * 1664525u));
                        uint2 _11545 = _27297 ^ (_27297 >> uint2(16u));
                        uint _11547 = _11545.y;
                        uint _11551 = _11545.x + (_11547 * 1664525u);
                        uint2 _27298 = uint2(_11551, _11547 + (_11551 * 1664525u));
                        uint2 _11564 = _27298 ^ (_27298 >> uint2(16u));
                        uint2 _11578 = (uint2(_11369 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11580 = _11578.y;
                        uint _11584 = _11578.x + (_11580 * 1664525u);
                        uint2 _27299 = uint2(_11584, _11580 + (_11584 * 1664525u));
                        uint2 _11597 = _27299 ^ (_27299 >> uint2(16u));
                        uint _11599 = _11597.y;
                        uint _11603 = _11597.x + (_11599 * 1664525u);
                        uint2 _27300 = uint2(_11603, _11599 + (_11603 * 1664525u));
                        uint2 _11616 = _27300 ^ (_27300 >> uint2(16u));
                        float _11404 = _11377.x;
                        float _11413 = mix(mix(float((_11460.x ^ _11460.y) >> 8u) * 5.9604644775390625e-08, float((_11512.x ^ _11512.y) >> 8u) * 5.9604644775390625e-08, _11404), mix(float((_11564.x ^ _11564.y) >> 8u) * 5.9604644775390625e-08, float((_11616.x ^ _11616.y) >> 8u) * 5.9604644775390625e-08, _11404), _11377.y);
                        float2 _10328 = (_4513._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _11636 = fract(_10328);
                        int2 _11639 = int2(floor(_10328));
                        float2 _11647 = (_11636 * _11636) * (float2(3.0) - (_11636 * 2.0));
                        uint2 _11692 = (uint2(_11639) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11694 = _11692.y;
                        uint _11698 = _11692.x + (_11694 * 1664525u);
                        uint2 _27301 = uint2(_11698, _11694 + (_11698 * 1664525u));
                        uint2 _11711 = _27301 ^ (_27301 >> uint2(16u));
                        uint _11713 = _11711.y;
                        uint _11717 = _11711.x + (_11713 * 1664525u);
                        uint2 _27302 = uint2(_11717, _11713 + (_11717 * 1664525u));
                        uint2 _11730 = _27302 ^ (_27302 >> uint2(16u));
                        uint2 _11744 = (uint2(_11639 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11746 = _11744.y;
                        uint _11750 = _11744.x + (_11746 * 1664525u);
                        uint2 _27303 = uint2(_11750, _11746 + (_11750 * 1664525u));
                        uint2 _11763 = _27303 ^ (_27303 >> uint2(16u));
                        uint _11765 = _11763.y;
                        uint _11769 = _11763.x + (_11765 * 1664525u);
                        uint2 _27304 = uint2(_11769, _11765 + (_11769 * 1664525u));
                        uint2 _11782 = _27304 ^ (_27304 >> uint2(16u));
                        uint2 _11796 = (uint2(_11639 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11798 = _11796.y;
                        uint _11802 = _11796.x + (_11798 * 1664525u);
                        uint2 _27305 = uint2(_11802, _11798 + (_11802 * 1664525u));
                        uint2 _11815 = _27305 ^ (_27305 >> uint2(16u));
                        uint _11817 = _11815.y;
                        uint _11821 = _11815.x + (_11817 * 1664525u);
                        uint2 _27306 = uint2(_11821, _11817 + (_11821 * 1664525u));
                        uint2 _11834 = _27306 ^ (_27306 >> uint2(16u));
                        uint2 _11848 = (uint2(_11639 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _11850 = _11848.y;
                        uint _11854 = _11848.x + (_11850 * 1664525u);
                        uint2 _27307 = uint2(_11854, _11850 + (_11854 * 1664525u));
                        uint2 _11867 = _27307 ^ (_27307 >> uint2(16u));
                        uint _11869 = _11867.y;
                        uint _11873 = _11867.x + (_11869 * 1664525u);
                        uint2 _27308 = uint2(_11873, _11869 + (_11873 * 1664525u));
                        uint2 _11886 = _27308 ^ (_27308 >> uint2(16u));
                        float _11674 = _11647.x;
                        float _10332 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _11413), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _11413), _10296) * (1.0 - _10308)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_11730.x ^ _11730.y) >> 8u) * 5.9604644775390625e-08, float((_11782.x ^ _11782.y) >> 8u) * 5.9604644775390625e-08, _11674), mix(float((_11834.x ^ _11834.y) >> 8u) * 5.9604644775390625e-08, float((_11886.x ^ _11886.y) >> 8u) * 5.9604644775390625e-08, _11674), _11647.y)));
                        float2 _10334 = _4513._m0.xy * 0.23299999535083770751953125;
                        float2 _11901 = dfdx(_10334);
                        float2 _11903 = dfdy(_10334);
                        float _11908 = float(int2(_1158.get_width(), _1158.get_height()).x);
                        float _11922 = (0.5 * exp2(log2(fast::max(fast::max(length(_11901), length(_11903)) * _11908, 1.0)))) / _11908;
                        float2 _11930 = fast::clamp(fract(_10334), float2(_11922), float2(1.0 - _11922));
                        float3 _11945 = _1158.sample(_1158Smplr, float2(_11930.x, _11930.y * 0.5), gradient2d(_11901 * float2(1.0, 0.5), _11903 * float2(1.0, 0.5))).xyz;
                        float2 _10344 = (float2(_4513._m0.y, -_4513._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _11955 = dfdx(_10344);
                        float2 _11957 = dfdy(_10344);
                        float _11962 = float(int2(_1158.get_width(), _1158.get_height()).x);
                        float _11976 = (0.5 * exp2(log2(fast::max(fast::max(length(_11955), length(_11957)) * _11962, 1.0)))) / _11962;
                        float2 _11984 = fast::clamp(fract(_10344), float2(_11976), float2(1.0 - _11976));
                        float2 _10358 = float2(1.0) / float2(int2(_1162.get_width(), _1162.get_height()));
                        float2 _10363 = float2(_10358.x, 0.0);
                        float2 _10380 = float2(0.0, _10358.y);
                        float _10398 = floor((_10275.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _10419 = (_4513._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _12014 = fract(_10419);
                        int2 _12017 = int2(floor(_10419));
                        float2 _12025 = (_12014 * _12014) * (float2(3.0) - (_12014 * 2.0));
                        uint2 _12070 = (uint2(_12017) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12072 = _12070.y;
                        uint _12076 = _12070.x + (_12072 * 1664525u);
                        uint2 _27309 = uint2(_12076, _12072 + (_12076 * 1664525u));
                        uint2 _12089 = _27309 ^ (_27309 >> uint2(16u));
                        uint _12091 = _12089.y;
                        uint _12095 = _12089.x + (_12091 * 1664525u);
                        uint2 _27310 = uint2(_12095, _12091 + (_12095 * 1664525u));
                        uint2 _12108 = _27310 ^ (_27310 >> uint2(16u));
                        uint2 _12122 = (uint2(_12017 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12124 = _12122.y;
                        uint _12128 = _12122.x + (_12124 * 1664525u);
                        uint2 _27311 = uint2(_12128, _12124 + (_12128 * 1664525u));
                        uint2 _12141 = _27311 ^ (_27311 >> uint2(16u));
                        uint _12143 = _12141.y;
                        uint _12147 = _12141.x + (_12143 * 1664525u);
                        uint2 _27312 = uint2(_12147, _12143 + (_12147 * 1664525u));
                        uint2 _12160 = _27312 ^ (_27312 >> uint2(16u));
                        uint2 _12174 = (uint2(_12017 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12176 = _12174.y;
                        uint _12180 = _12174.x + (_12176 * 1664525u);
                        uint2 _27313 = uint2(_12180, _12176 + (_12180 * 1664525u));
                        uint2 _12193 = _27313 ^ (_27313 >> uint2(16u));
                        uint _12195 = _12193.y;
                        uint _12199 = _12193.x + (_12195 * 1664525u);
                        uint2 _27314 = uint2(_12199, _12195 + (_12199 * 1664525u));
                        uint2 _12212 = _27314 ^ (_27314 >> uint2(16u));
                        uint2 _12226 = (uint2(_12017 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12228 = _12226.y;
                        uint _12232 = _12226.x + (_12228 * 1664525u);
                        uint2 _27315 = uint2(_12232, _12228 + (_12232 * 1664525u));
                        uint2 _12245 = _27315 ^ (_27315 >> uint2(16u));
                        uint _12247 = _12245.y;
                        uint _12251 = _12245.x + (_12247 * 1664525u);
                        uint2 _27316 = uint2(_12251, _12247 + (_12251 * 1664525u));
                        uint2 _12264 = _27316 ^ (_27316 >> uint2(16u));
                        float _12052 = _12025.x;
                        float _10423 = ((_10303 - _10293) * ((dot(float2(_1162.sample(_1162Smplr, (_10272 + _10363)).z - _1162.sample(_1162Smplr, (_10272 - _10363)).z, _1162.sample(_1162Smplr, (_10272 - _10380)).z - _1162.sample(_1162Smplr, (_10272 + _10380)).z), float2(-sin(_10398), cos(_10398))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_12108.x ^ _12108.y) >> 8u) * 5.9604644775390625e-08, float((_12160.x ^ _12160.y) >> 8u) * 5.9604644775390625e-08, _12052), mix(float((_12212.x ^ _12212.y) >> 8u) * 5.9604644775390625e-08, float((_12264.x ^ _12264.y) >> 8u) * 5.9604644775390625e-08, _12052), _12025.y) - 0.5));
                        float _10426 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _10303);
                        float2 _10440 = (_4513._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _12284 = fract(_10440);
                        int2 _12287 = int2(floor(_10440));
                        float2 _12295 = (_12284 * _12284) * (float2(3.0) - (_12284 * 2.0));
                        uint2 _12340 = (uint2(_12287) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12342 = _12340.y;
                        uint _12346 = _12340.x + (_12342 * 1664525u);
                        uint2 _27317 = uint2(_12346, _12342 + (_12346 * 1664525u));
                        uint2 _12359 = _27317 ^ (_27317 >> uint2(16u));
                        uint _12361 = _12359.y;
                        uint _12365 = _12359.x + (_12361 * 1664525u);
                        uint2 _27318 = uint2(_12365, _12361 + (_12365 * 1664525u));
                        uint2 _12378 = _27318 ^ (_27318 >> uint2(16u));
                        uint2 _12392 = (uint2(_12287 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12394 = _12392.y;
                        uint _12398 = _12392.x + (_12394 * 1664525u);
                        uint2 _27319 = uint2(_12398, _12394 + (_12398 * 1664525u));
                        uint2 _12411 = _27319 ^ (_27319 >> uint2(16u));
                        uint _12413 = _12411.y;
                        uint _12417 = _12411.x + (_12413 * 1664525u);
                        uint2 _27320 = uint2(_12417, _12413 + (_12417 * 1664525u));
                        uint2 _12430 = _27320 ^ (_27320 >> uint2(16u));
                        uint2 _12444 = (uint2(_12287 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12446 = _12444.y;
                        uint _12450 = _12444.x + (_12446 * 1664525u);
                        uint2 _27321 = uint2(_12450, _12446 + (_12450 * 1664525u));
                        uint2 _12463 = _27321 ^ (_27321 >> uint2(16u));
                        uint _12465 = _12463.y;
                        uint _12469 = _12463.x + (_12465 * 1664525u);
                        uint2 _27322 = uint2(_12469, _12465 + (_12469 * 1664525u));
                        uint2 _12482 = _27322 ^ (_27322 >> uint2(16u));
                        uint2 _12496 = (uint2(_12287 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12498 = _12496.y;
                        uint _12502 = _12496.x + (_12498 * 1664525u);
                        uint2 _27323 = uint2(_12502, _12498 + (_12502 * 1664525u));
                        uint2 _12515 = _27323 ^ (_27323 >> uint2(16u));
                        uint _12517 = _12515.y;
                        uint _12521 = _12515.x + (_12517 * 1664525u);
                        uint2 _27324 = uint2(_12521, _12517 + (_12521 * 1664525u));
                        uint2 _12534 = _27324 ^ (_27324 >> uint2(16u));
                        float _12322 = _12295.x;
                        float2 _10455 = (_4513._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _12554 = fract(_10455);
                        int2 _12557 = int2(floor(_10455));
                        float2 _12565 = (_12554 * _12554) * (float2(3.0) - (_12554 * 2.0));
                        uint2 _12610 = (uint2(_12557) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12612 = _12610.y;
                        uint _12616 = _12610.x + (_12612 * 1664525u);
                        uint2 _27325 = uint2(_12616, _12612 + (_12616 * 1664525u));
                        uint2 _12629 = _27325 ^ (_27325 >> uint2(16u));
                        uint _12631 = _12629.y;
                        uint _12635 = _12629.x + (_12631 * 1664525u);
                        uint2 _27326 = uint2(_12635, _12631 + (_12635 * 1664525u));
                        uint2 _12648 = _27326 ^ (_27326 >> uint2(16u));
                        uint2 _12662 = (uint2(_12557 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12664 = _12662.y;
                        uint _12668 = _12662.x + (_12664 * 1664525u);
                        uint2 _27327 = uint2(_12668, _12664 + (_12668 * 1664525u));
                        uint2 _12681 = _27327 ^ (_27327 >> uint2(16u));
                        uint _12683 = _12681.y;
                        uint _12687 = _12681.x + (_12683 * 1664525u);
                        uint2 _27328 = uint2(_12687, _12683 + (_12687 * 1664525u));
                        uint2 _12700 = _27328 ^ (_27328 >> uint2(16u));
                        uint2 _12714 = (uint2(_12557 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12716 = _12714.y;
                        uint _12720 = _12714.x + (_12716 * 1664525u);
                        uint2 _27329 = uint2(_12720, _12716 + (_12720 * 1664525u));
                        uint2 _12733 = _27329 ^ (_27329 >> uint2(16u));
                        uint _12735 = _12733.y;
                        uint _12739 = _12733.x + (_12735 * 1664525u);
                        uint2 _27330 = uint2(_12739, _12735 + (_12739 * 1664525u));
                        uint2 _12752 = _27330 ^ (_27330 >> uint2(16u));
                        uint2 _12766 = (uint2(_12557 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12768 = _12766.y;
                        uint _12772 = _12766.x + (_12768 * 1664525u);
                        uint2 _27331 = uint2(_12772, _12768 + (_12772 * 1664525u));
                        uint2 _12785 = _27331 ^ (_27331 >> uint2(16u));
                        uint _12787 = _12785.y;
                        uint _12791 = _12785.x + (_12787 * 1664525u);
                        uint2 _27332 = uint2(_12791, _12787 + (_12791 * 1664525u));
                        uint2 _12804 = _27332 ^ (_27332 >> uint2(16u));
                        float _12592 = _12565.x;
                        float2 _10461 = (_4513._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _12824 = fract(_10461);
                        int2 _12827 = int2(floor(_10461));
                        float2 _12835 = (_12824 * _12824) * (float2(3.0) - (_12824 * 2.0));
                        uint2 _12880 = (uint2(_12827) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12882 = _12880.y;
                        uint _12886 = _12880.x + (_12882 * 1664525u);
                        uint2 _27333 = uint2(_12886, _12882 + (_12886 * 1664525u));
                        uint2 _12899 = _27333 ^ (_27333 >> uint2(16u));
                        uint _12901 = _12899.y;
                        uint _12905 = _12899.x + (_12901 * 1664525u);
                        uint2 _27334 = uint2(_12905, _12901 + (_12905 * 1664525u));
                        uint2 _12918 = _27334 ^ (_27334 >> uint2(16u));
                        uint2 _12932 = (uint2(_12827 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12934 = _12932.y;
                        uint _12938 = _12932.x + (_12934 * 1664525u);
                        uint2 _27335 = uint2(_12938, _12934 + (_12938 * 1664525u));
                        uint2 _12951 = _27335 ^ (_27335 >> uint2(16u));
                        uint _12953 = _12951.y;
                        uint _12957 = _12951.x + (_12953 * 1664525u);
                        uint2 _27336 = uint2(_12957, _12953 + (_12957 * 1664525u));
                        uint2 _12970 = _27336 ^ (_27336 >> uint2(16u));
                        uint2 _12984 = (uint2(_12827 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _12986 = _12984.y;
                        uint _12990 = _12984.x + (_12986 * 1664525u);
                        uint2 _27337 = uint2(_12990, _12986 + (_12990 * 1664525u));
                        uint2 _13003 = _27337 ^ (_27337 >> uint2(16u));
                        uint _13005 = _13003.y;
                        uint _13009 = _13003.x + (_13005 * 1664525u);
                        uint2 _27338 = uint2(_13009, _13005 + (_13009 * 1664525u));
                        uint2 _13022 = _27338 ^ (_27338 >> uint2(16u));
                        uint2 _13036 = (uint2(_12827 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13038 = _13036.y;
                        uint _13042 = _13036.x + (_13038 * 1664525u);
                        uint2 _27339 = uint2(_13042, _13038 + (_13042 * 1664525u));
                        uint2 _13055 = _27339 ^ (_27339 >> uint2(16u));
                        uint _13057 = _13055.y;
                        uint _13061 = _13055.x + (_13057 * 1664525u);
                        uint2 _27340 = uint2(_13061, _13057 + (_13061 * 1664525u));
                        uint2 _13074 = _27340 ^ (_27340 >> uint2(16u));
                        float _12862 = _12835.x;
                        float _10478 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_10423))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _10303))) * _10426) * _10308) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_12648.x ^ _12648.y) >> 8u) * 5.9604644775390625e-08, float((_12700.x ^ _12700.y) >> 8u) * 5.9604644775390625e-08, _12592), mix(float((_12752.x ^ _12752.y) >> 8u) * 5.9604644775390625e-08, float((_12804.x ^ _12804.y) >> 8u) * 5.9604644775390625e-08, _12592), _12565.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_12918.x ^ _12918.y) >> 8u) * 5.9604644775390625e-08, float((_12970.x ^ _12970.y) >> 8u) * 5.9604644775390625e-08, _12862), mix(float((_13022.x ^ _13022.y) >> 8u) * 5.9604644775390625e-08, float((_13074.x ^ _13074.y) >> 8u) * 5.9604644775390625e-08, _12862), _12835.y)));
                        float3 _10483 = (_11945 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1158.sample(_1158Smplr, float2(_11984.x, _11984.y * 0.5), gradient2d(_11955 * float2(1.0, 0.5), _11957 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_10423 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_10423 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_12378.x ^ _12378.y) >> 8u) * 5.9604644775390625e-08, float((_12430.x ^ _12430.y) >> 8u) * 5.9604644775390625e-08, _12322), mix(float((_12482.x ^ _12482.y) >> 8u) * 5.9604644775390625e-08, float((_12534.x ^ _12534.y) >> 8u) * 5.9604644775390625e-08, _12322), _12295.y))) * _10426) * _10308)));
                        float3 _10490 = mix(_10483, _10483 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _10478));
                        float _10504 = _10268.x;
                        float _10511 = _10268.y;
                        float _10523 = _10275.w * 63.75;
                        float2 _10527 = (_4513._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _13094 = fract(_10527);
                        int2 _13097 = int2(floor(_10527));
                        float2 _13105 = (_13094 * _13094) * (float2(3.0) - (_13094 * 2.0));
                        uint2 _13150 = (uint2(_13097) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13152 = _13150.y;
                        uint _13156 = _13150.x + (_13152 * 1664525u);
                        uint2 _27342 = uint2(_13156, _13152 + (_13156 * 1664525u));
                        uint2 _13169 = _27342 ^ (_27342 >> uint2(16u));
                        uint _13171 = _13169.y;
                        uint _13175 = _13169.x + (_13171 * 1664525u);
                        uint2 _27343 = uint2(_13175, _13171 + (_13175 * 1664525u));
                        uint2 _13188 = _27343 ^ (_27343 >> uint2(16u));
                        uint2 _13202 = (uint2(_13097 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13204 = _13202.y;
                        uint _13208 = _13202.x + (_13204 * 1664525u);
                        uint2 _27344 = uint2(_13208, _13204 + (_13208 * 1664525u));
                        uint2 _13221 = _27344 ^ (_27344 >> uint2(16u));
                        uint _13223 = _13221.y;
                        uint _13227 = _13221.x + (_13223 * 1664525u);
                        uint2 _27345 = uint2(_13227, _13223 + (_13227 * 1664525u));
                        uint2 _13240 = _27345 ^ (_27345 >> uint2(16u));
                        uint2 _13254 = (uint2(_13097 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13256 = _13254.y;
                        uint _13260 = _13254.x + (_13256 * 1664525u);
                        uint2 _27346 = uint2(_13260, _13256 + (_13260 * 1664525u));
                        uint2 _13273 = _27346 ^ (_27346 >> uint2(16u));
                        uint _13275 = _13273.y;
                        uint _13279 = _13273.x + (_13275 * 1664525u);
                        uint2 _27347 = uint2(_13279, _13275 + (_13279 * 1664525u));
                        uint2 _13292 = _27347 ^ (_27347 >> uint2(16u));
                        uint2 _13306 = (uint2(_13097 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13308 = _13306.y;
                        uint _13312 = _13306.x + (_13308 * 1664525u);
                        uint2 _27348 = uint2(_13312, _13308 + (_13312 * 1664525u));
                        uint2 _13325 = _27348 ^ (_27348 >> uint2(16u));
                        uint _13327 = _13325.y;
                        uint _13331 = _13325.x + (_13327 * 1664525u);
                        uint2 _27349 = uint2(_13331, _13327 + (_13331 * 1664525u));
                        uint2 _13344 = _27349 ^ (_27349 >> uint2(16u));
                        float _13132 = _13105.x;
                        float _10530 = (mix(mix(float((_13188.x ^ _13188.y) >> 8u) * 5.9604644775390625e-08, float((_13240.x ^ _13240.y) >> 8u) * 5.9604644775390625e-08, _13132), mix(float((_13292.x ^ _13292.y) >> 8u) * 5.9604644775390625e-08, float((_13344.x ^ _13344.y) >> 8u) * 5.9604644775390625e-08, _13132), _13105.y) - 0.5) * 1.60000002384185791015625;
                        float _10541 = (1.0 - smoothstep(1.0 + _10530, 3.0 + _10530, _10523)) * (1.0 - step(60.0, _10523));
                        float3 _10553 = fast::normalize(_4513._m1);
                        float2 _10557 = (_4513._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _13364 = fract(_10557);
                        int2 _13367 = int2(floor(_10557));
                        float2 _13375 = (_13364 * _13364) * (float2(3.0) - (_13364 * 2.0));
                        uint2 _13420 = (uint2(_13367) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13422 = _13420.y;
                        uint _13426 = _13420.x + (_13422 * 1664525u);
                        uint2 _27350 = uint2(_13426, _13422 + (_13426 * 1664525u));
                        uint2 _13439 = _27350 ^ (_27350 >> uint2(16u));
                        uint _13441 = _13439.y;
                        uint _13445 = _13439.x + (_13441 * 1664525u);
                        uint2 _27351 = uint2(_13445, _13441 + (_13445 * 1664525u));
                        uint2 _13458 = _27351 ^ (_27351 >> uint2(16u));
                        uint2 _13472 = (uint2(_13367 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13474 = _13472.y;
                        uint _13478 = _13472.x + (_13474 * 1664525u);
                        uint2 _27352 = uint2(_13478, _13474 + (_13478 * 1664525u));
                        uint2 _13491 = _27352 ^ (_27352 >> uint2(16u));
                        uint _13493 = _13491.y;
                        uint _13497 = _13491.x + (_13493 * 1664525u);
                        uint2 _27353 = uint2(_13497, _13493 + (_13497 * 1664525u));
                        uint2 _13510 = _27353 ^ (_27353 >> uint2(16u));
                        uint2 _13524 = (uint2(_13367 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13526 = _13524.y;
                        uint _13530 = _13524.x + (_13526 * 1664525u);
                        uint2 _27354 = uint2(_13530, _13526 + (_13530 * 1664525u));
                        uint2 _13543 = _27354 ^ (_27354 >> uint2(16u));
                        uint _13545 = _13543.y;
                        uint _13549 = _13543.x + (_13545 * 1664525u);
                        uint2 _27355 = uint2(_13549, _13545 + (_13549 * 1664525u));
                        uint2 _13562 = _27355 ^ (_27355 >> uint2(16u));
                        uint2 _13576 = (uint2(_13367 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13578 = _13576.y;
                        uint _13582 = _13576.x + (_13578 * 1664525u);
                        uint2 _27356 = uint2(_13582, _13578 + (_13582 * 1664525u));
                        uint2 _13595 = _27356 ^ (_27356 >> uint2(16u));
                        uint _13597 = _13595.y;
                        uint _13601 = _13595.x + (_13597 * 1664525u);
                        uint2 _27357 = uint2(_13601, _13597 + (_13601 * 1664525u));
                        uint2 _13614 = _27357 ^ (_27357 >> uint2(16u));
                        float _13402 = _13375.x;
                        float2 _10564 = (_4513._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _13634 = fract(_10564);
                        int2 _13637 = int2(floor(_10564));
                        float2 _13645 = (_13634 * _13634) * (float2(3.0) - (_13634 * 2.0));
                        uint2 _13690 = (uint2(_13637) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13692 = _13690.y;
                        uint _13696 = _13690.x + (_13692 * 1664525u);
                        uint2 _27358 = uint2(_13696, _13692 + (_13696 * 1664525u));
                        uint2 _13709 = _27358 ^ (_27358 >> uint2(16u));
                        uint _13711 = _13709.y;
                        uint _13715 = _13709.x + (_13711 * 1664525u);
                        uint2 _27359 = uint2(_13715, _13711 + (_13715 * 1664525u));
                        uint2 _13728 = _27359 ^ (_27359 >> uint2(16u));
                        uint2 _13742 = (uint2(_13637 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13744 = _13742.y;
                        uint _13748 = _13742.x + (_13744 * 1664525u);
                        uint2 _27360 = uint2(_13748, _13744 + (_13748 * 1664525u));
                        uint2 _13761 = _27360 ^ (_27360 >> uint2(16u));
                        uint _13763 = _13761.y;
                        uint _13767 = _13761.x + (_13763 * 1664525u);
                        uint2 _27361 = uint2(_13767, _13763 + (_13767 * 1664525u));
                        uint2 _13780 = _27361 ^ (_27361 >> uint2(16u));
                        uint2 _13794 = (uint2(_13637 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13796 = _13794.y;
                        uint _13800 = _13794.x + (_13796 * 1664525u);
                        uint2 _27362 = uint2(_13800, _13796 + (_13800 * 1664525u));
                        uint2 _13813 = _27362 ^ (_27362 >> uint2(16u));
                        uint _13815 = _13813.y;
                        uint _13819 = _13813.x + (_13815 * 1664525u);
                        uint2 _27363 = uint2(_13819, _13815 + (_13819 * 1664525u));
                        uint2 _13832 = _27363 ^ (_27363 >> uint2(16u));
                        uint2 _13846 = (uint2(_13637 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13848 = _13846.y;
                        uint _13852 = _13846.x + (_13848 * 1664525u);
                        uint2 _27364 = uint2(_13852, _13848 + (_13852 * 1664525u));
                        uint2 _13865 = _27364 ^ (_27364 >> uint2(16u));
                        uint _13867 = _13865.y;
                        uint _13871 = _13865.x + (_13867 * 1664525u);
                        uint2 _27365 = uint2(_13871, _13867 + (_13871 * 1664525u));
                        uint2 _13884 = _27365 ^ (_27365 >> uint2(16u));
                        float _13672 = _13645.x;
                        float2 _10572 = (_4513._m0.xy * 9.0) + float2(71.0);
                        float2 _13904 = fract(_10572);
                        int2 _13907 = int2(floor(_10572));
                        float2 _13915 = (_13904 * _13904) * (float2(3.0) - (_13904 * 2.0));
                        uint2 _13960 = (uint2(_13907) * uint2(1664525u)) + uint2(1013904223u);
                        uint _13962 = _13960.y;
                        uint _13966 = _13960.x + (_13962 * 1664525u);
                        uint2 _27366 = uint2(_13966, _13962 + (_13966 * 1664525u));
                        uint2 _13979 = _27366 ^ (_27366 >> uint2(16u));
                        uint _13981 = _13979.y;
                        uint _13985 = _13979.x + (_13981 * 1664525u);
                        uint2 _27367 = uint2(_13985, _13981 + (_13985 * 1664525u));
                        uint2 _13998 = _27367 ^ (_27367 >> uint2(16u));
                        uint2 _14012 = (uint2(_13907 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14014 = _14012.y;
                        uint _14018 = _14012.x + (_14014 * 1664525u);
                        uint2 _27368 = uint2(_14018, _14014 + (_14018 * 1664525u));
                        uint2 _14031 = _27368 ^ (_27368 >> uint2(16u));
                        uint _14033 = _14031.y;
                        uint _14037 = _14031.x + (_14033 * 1664525u);
                        uint2 _27369 = uint2(_14037, _14033 + (_14037 * 1664525u));
                        uint2 _14050 = _27369 ^ (_27369 >> uint2(16u));
                        uint2 _14064 = (uint2(_13907 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14066 = _14064.y;
                        uint _14070 = _14064.x + (_14066 * 1664525u);
                        uint2 _27370 = uint2(_14070, _14066 + (_14070 * 1664525u));
                        uint2 _14083 = _27370 ^ (_27370 >> uint2(16u));
                        uint _14085 = _14083.y;
                        uint _14089 = _14083.x + (_14085 * 1664525u);
                        uint2 _27371 = uint2(_14089, _14085 + (_14089 * 1664525u));
                        uint2 _14102 = _27371 ^ (_27371 >> uint2(16u));
                        uint2 _14116 = (uint2(_13907 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14118 = _14116.y;
                        uint _14122 = _14116.x + (_14118 * 1664525u);
                        uint2 _27372 = uint2(_14122, _14118 + (_14122 * 1664525u));
                        uint2 _14135 = _27372 ^ (_27372 >> uint2(16u));
                        uint _14137 = _14135.y;
                        uint _14141 = _14135.x + (_14137 * 1664525u);
                        uint2 _27373 = uint2(_14141, _14137 + (_14141 * 1664525u));
                        uint2 _14154 = _27373 ^ (_27373 >> uint2(16u));
                        float _13942 = _13915.x;
                        float _10576 = (((mix(mix(float((_13458.x ^ _13458.y) >> 8u) * 5.9604644775390625e-08, float((_13510.x ^ _13510.y) >> 8u) * 5.9604644775390625e-08, _13402), mix(float((_13562.x ^ _13562.y) >> 8u) * 5.9604644775390625e-08, float((_13614.x ^ _13614.y) >> 8u) * 5.9604644775390625e-08, _13402), _13375.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_13728.x ^ _13728.y) >> 8u) * 5.9604644775390625e-08, float((_13780.x ^ _13780.y) >> 8u) * 5.9604644775390625e-08, _13672), mix(float((_13832.x ^ _13832.y) >> 8u) * 5.9604644775390625e-08, float((_13884.x ^ _13884.y) >> 8u) * 5.9604644775390625e-08, _13672), _13645.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_13998.x ^ _13998.y) >> 8u) * 5.9604644775390625e-08, float((_14050.x ^ _14050.y) >> 8u) * 5.9604644775390625e-08, _13942), mix(float((_14102.x ^ _14102.y) >> 8u) * 5.9604644775390625e-08, float((_14154.x ^ _14154.y) >> 8u) * 5.9604644775390625e-08, _13942), _13915.y) - 0.5) * 0.02999999932944774627685546875);
                        float _10579 = _10553.z;
                        float _10582 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _10579 + fast::clamp(_10576, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _10586 = powr(abs(_10553.xy), float2(4.0));
                        float2 _10595 = _10586 / float2((_10586.x + _10586.y) + 9.9999997473787516355514526367188e-05);
                        float _10601 = _10595.x;
                        float _10602 = mix(_4513._m0.y, _4513._m0.x, _10601);
                        float2 _10613 = float2(_4513._m0.xz);
                        float2 _10614 = _10613 * 0.20000000298023223876953125;
                        float2 _14169 = dfdx(_10614);
                        float2 _14171 = dfdy(_10614);
                        float _14176 = float(int2(_1158.get_width(), _1158.get_height()).x);
                        float _14190 = (0.5 * exp2(log2(fast::max(fast::max(length(_14169), length(_14171)) * _14176, 1.0)))) / _14176;
                        float2 _14198 = fast::clamp(fract(_10614), float2(_14190), float2(1.0 - _14190));
                        float2 _10620 = float2(_4513._m0.yz);
                        float2 _10621 = _10620 * 0.20000000298023223876953125;
                        float2 _14223 = dfdx(_10621);
                        float2 _14225 = dfdy(_10621);
                        float _14230 = float(int2(_1158.get_width(), _1158.get_height()).x);
                        float _14244 = (0.5 * exp2(log2(fast::max(fast::max(length(_14223), length(_14225)) * _14230, 1.0)))) / _14230;
                        float2 _14252 = fast::clamp(fract(_10621), float2(_14244), float2(1.0 - _14244));
                        float3 _10625 = float3(_10601);
                        float2 _10628 = _4513._m0.xy * 0.20000000298023223876953125;
                        float2 _14277 = dfdx(_10628);
                        float2 _14279 = dfdy(_10628);
                        float _14284 = float(int2(_1158.get_width(), _1158.get_height()).x);
                        float _14298 = (0.5 * exp2(log2(fast::max(fast::max(length(_14277), length(_14279)) * _14284, 1.0)))) / _14284;
                        float2 _14306 = fast::clamp(fract(_10628), float2(_14298), float2(1.0 - _14298));
                        float3 _10631 = float3(smoothstep(0.5, 0.800000011920928955078125, _10579));
                        float2 _10640 = (_10613 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _14331 = dfdx(_10640);
                        float2 _14333 = dfdy(_10640);
                        float _14338 = float(int2(_1158.get_width(), _1158.get_height()).x);
                        float _14352 = (0.5 * exp2(log2(fast::max(fast::max(length(_14331), length(_14333)) * _14338, 1.0)))) / _14338;
                        float2 _14360 = fast::clamp(fract(_10640), float2(_14352), float2(1.0 - _14352));
                        float2 _10649 = (_10620 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _14385 = dfdx(_10649);
                        float2 _14387 = dfdy(_10649);
                        float _14392 = float(int2(_1158.get_width(), _1158.get_height()).x);
                        float _14406 = (0.5 * exp2(log2(fast::max(fast::max(length(_14385), length(_14387)) * _14392, 1.0)))) / _14392;
                        float2 _14414 = fast::clamp(fract(_10649), float2(_14406), float2(1.0 - _14406));
                        float2 _10658 = (_4513._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _14439 = dfdx(_10658);
                        float2 _14441 = dfdy(_10658);
                        float _14446 = float(int2(_1158.get_width(), _1158.get_height()).x);
                        float _14460 = (0.5 * exp2(log2(fast::max(fast::max(length(_14439), length(_14441)) * _14446, 1.0)))) / _14446;
                        float2 _14468 = fast::clamp(fract(_10658), float2(_14460), float2(1.0 - _14460));
                        float2 _10666 = (_4513._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _14498 = fract(_10666);
                        int2 _14501 = int2(floor(_10666));
                        float2 _14509 = (_14498 * _14498) * (float2(3.0) - (_14498 * 2.0));
                        uint2 _14554 = (uint2(_14501) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14556 = _14554.y;
                        uint _14560 = _14554.x + (_14556 * 1664525u);
                        uint2 _27374 = uint2(_14560, _14556 + (_14560 * 1664525u));
                        uint2 _14573 = _27374 ^ (_27374 >> uint2(16u));
                        uint _14575 = _14573.y;
                        uint _14579 = _14573.x + (_14575 * 1664525u);
                        uint2 _27375 = uint2(_14579, _14575 + (_14579 * 1664525u));
                        uint2 _14592 = _27375 ^ (_27375 >> uint2(16u));
                        uint2 _14606 = (uint2(_14501 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14608 = _14606.y;
                        uint _14612 = _14606.x + (_14608 * 1664525u);
                        uint2 _27376 = uint2(_14612, _14608 + (_14612 * 1664525u));
                        uint2 _14625 = _27376 ^ (_27376 >> uint2(16u));
                        uint _14627 = _14625.y;
                        uint _14631 = _14625.x + (_14627 * 1664525u);
                        uint2 _27377 = uint2(_14631, _14627 + (_14631 * 1664525u));
                        uint2 _14644 = _27377 ^ (_27377 >> uint2(16u));
                        uint2 _14658 = (uint2(_14501 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14660 = _14658.y;
                        uint _14664 = _14658.x + (_14660 * 1664525u);
                        uint2 _27378 = uint2(_14664, _14660 + (_14664 * 1664525u));
                        uint2 _14677 = _27378 ^ (_27378 >> uint2(16u));
                        uint _14679 = _14677.y;
                        uint _14683 = _14677.x + (_14679 * 1664525u);
                        uint2 _27379 = uint2(_14683, _14679 + (_14683 * 1664525u));
                        uint2 _14696 = _27379 ^ (_27379 >> uint2(16u));
                        uint2 _14710 = (uint2(_14501 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14712 = _14710.y;
                        uint _14716 = _14710.x + (_14712 * 1664525u);
                        uint2 _27380 = uint2(_14716, _14712 + (_14716 * 1664525u));
                        uint2 _14729 = _27380 ^ (_27380 >> uint2(16u));
                        uint _14731 = _14729.y;
                        uint _14735 = _14729.x + (_14731 * 1664525u);
                        uint2 _27381 = uint2(_14735, _14731 + (_14735 * 1664525u));
                        uint2 _14748 = _27381 ^ (_27381 >> uint2(16u));
                        float _14536 = _14509.x;
                        float2 _10679 = (float2(_4513._m0.x + _4513._m0.y, _4513._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _14768 = fract(_10679);
                        int2 _14771 = int2(floor(_10679));
                        float2 _14779 = (_14768 * _14768) * (float2(3.0) - (_14768 * 2.0));
                        uint2 _14824 = (uint2(_14771) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14826 = _14824.y;
                        uint _14830 = _14824.x + (_14826 * 1664525u);
                        uint2 _27382 = uint2(_14830, _14826 + (_14830 * 1664525u));
                        uint2 _14843 = _27382 ^ (_27382 >> uint2(16u));
                        uint _14845 = _14843.y;
                        uint _14849 = _14843.x + (_14845 * 1664525u);
                        uint2 _27383 = uint2(_14849, _14845 + (_14849 * 1664525u));
                        uint2 _14862 = _27383 ^ (_27383 >> uint2(16u));
                        uint2 _14876 = (uint2(_14771 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14878 = _14876.y;
                        uint _14882 = _14876.x + (_14878 * 1664525u);
                        uint2 _27384 = uint2(_14882, _14878 + (_14882 * 1664525u));
                        uint2 _14895 = _27384 ^ (_27384 >> uint2(16u));
                        uint _14897 = _14895.y;
                        uint _14901 = _14895.x + (_14897 * 1664525u);
                        uint2 _27385 = uint2(_14901, _14897 + (_14901 * 1664525u));
                        uint2 _14914 = _27385 ^ (_27385 >> uint2(16u));
                        uint2 _14928 = (uint2(_14771 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14930 = _14928.y;
                        uint _14934 = _14928.x + (_14930 * 1664525u);
                        uint2 _27386 = uint2(_14934, _14930 + (_14934 * 1664525u));
                        uint2 _14947 = _27386 ^ (_27386 >> uint2(16u));
                        uint _14949 = _14947.y;
                        uint _14953 = _14947.x + (_14949 * 1664525u);
                        uint2 _27387 = uint2(_14953, _14949 + (_14953 * 1664525u));
                        uint2 _14966 = _27387 ^ (_27387 >> uint2(16u));
                        uint2 _14980 = (uint2(_14771 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _14982 = _14980.y;
                        uint _14986 = _14980.x + (_14982 * 1664525u);
                        uint2 _27388 = uint2(_14986, _14982 + (_14986 * 1664525u));
                        uint2 _14999 = _27388 ^ (_27388 >> uint2(16u));
                        uint _15001 = _14999.y;
                        uint _15005 = _14999.x + (_15001 * 1664525u);
                        uint2 _27389 = uint2(_15005, _15001 + (_15005 * 1664525u));
                        uint2 _15018 = _27389 ^ (_27389 >> uint2(16u));
                        float _14806 = _14779.x;
                        float2 _10702 = float2(_10602 * 0.17000000178813934326171875, _4513._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _15038 = fract(_10702);
                        int2 _15041 = int2(floor(_10702));
                        float2 _15049 = (_15038 * _15038) * (float2(3.0) - (_15038 * 2.0));
                        uint2 _15094 = (uint2(_15041) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15096 = _15094.y;
                        uint _15100 = _15094.x + (_15096 * 1664525u);
                        uint2 _27390 = uint2(_15100, _15096 + (_15100 * 1664525u));
                        uint2 _15113 = _27390 ^ (_27390 >> uint2(16u));
                        uint _15115 = _15113.y;
                        uint _15119 = _15113.x + (_15115 * 1664525u);
                        uint2 _27391 = uint2(_15119, _15115 + (_15119 * 1664525u));
                        uint2 _15132 = _27391 ^ (_27391 >> uint2(16u));
                        uint2 _15146 = (uint2(_15041 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15148 = _15146.y;
                        uint _15152 = _15146.x + (_15148 * 1664525u);
                        uint2 _27392 = uint2(_15152, _15148 + (_15152 * 1664525u));
                        uint2 _15165 = _27392 ^ (_27392 >> uint2(16u));
                        uint _15167 = _15165.y;
                        uint _15171 = _15165.x + (_15167 * 1664525u);
                        uint2 _27393 = uint2(_15171, _15167 + (_15171 * 1664525u));
                        uint2 _15184 = _27393 ^ (_27393 >> uint2(16u));
                        uint2 _15198 = (uint2(_15041 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15200 = _15198.y;
                        uint _15204 = _15198.x + (_15200 * 1664525u);
                        uint2 _27394 = uint2(_15204, _15200 + (_15204 * 1664525u));
                        uint2 _15217 = _27394 ^ (_27394 >> uint2(16u));
                        uint _15219 = _15217.y;
                        uint _15223 = _15217.x + (_15219 * 1664525u);
                        uint2 _27395 = uint2(_15223, _15219 + (_15223 * 1664525u));
                        uint2 _15236 = _27395 ^ (_27395 >> uint2(16u));
                        uint2 _15250 = (uint2(_15041 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15252 = _15250.y;
                        uint _15256 = _15250.x + (_15252 * 1664525u);
                        uint2 _27396 = uint2(_15256, _15252 + (_15256 * 1664525u));
                        uint2 _15269 = _27396 ^ (_27396 >> uint2(16u));
                        uint _15271 = _15269.y;
                        uint _15275 = _15269.x + (_15271 * 1664525u);
                        uint2 _27397 = uint2(_15275, _15271 + (_15275 * 1664525u));
                        uint2 _15288 = _27397 ^ (_27397 >> uint2(16u));
                        float _15076 = _15049.x;
                        float2 _10713 = float2(_10602 * 0.300000011920928955078125, 3.0);
                        float2 _15308 = fract(_10713);
                        int2 _15311 = int2(floor(_10713));
                        float2 _15319 = (_15308 * _15308) * (float2(3.0) - (_15308 * 2.0));
                        uint2 _15364 = (uint2(_15311) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15366 = _15364.y;
                        uint _15370 = _15364.x + (_15366 * 1664525u);
                        uint2 _27398 = uint2(_15370, _15366 + (_15370 * 1664525u));
                        uint2 _15383 = _27398 ^ (_27398 >> uint2(16u));
                        uint _15385 = _15383.y;
                        uint _15389 = _15383.x + (_15385 * 1664525u);
                        uint2 _27399 = uint2(_15389, _15385 + (_15389 * 1664525u));
                        uint2 _15402 = _27399 ^ (_27399 >> uint2(16u));
                        uint2 _15416 = (uint2(_15311 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15418 = _15416.y;
                        uint _15422 = _15416.x + (_15418 * 1664525u);
                        uint2 _27400 = uint2(_15422, _15418 + (_15422 * 1664525u));
                        uint2 _15435 = _27400 ^ (_27400 >> uint2(16u));
                        uint _15437 = _15435.y;
                        uint _15441 = _15435.x + (_15437 * 1664525u);
                        uint2 _27401 = uint2(_15441, _15437 + (_15441 * 1664525u));
                        uint2 _15454 = _27401 ^ (_27401 >> uint2(16u));
                        uint2 _15468 = (uint2(_15311 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15470 = _15468.y;
                        uint _15474 = _15468.x + (_15470 * 1664525u);
                        uint2 _27402 = uint2(_15474, _15470 + (_15474 * 1664525u));
                        uint2 _15487 = _27402 ^ (_27402 >> uint2(16u));
                        uint _15489 = _15487.y;
                        uint _15493 = _15487.x + (_15489 * 1664525u);
                        uint2 _27403 = uint2(_15493, _15489 + (_15493 * 1664525u));
                        uint2 _15506 = _27403 ^ (_27403 >> uint2(16u));
                        uint2 _15520 = (uint2(_15311 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15522 = _15520.y;
                        uint _15526 = _15520.x + (_15522 * 1664525u);
                        uint2 _27404 = uint2(_15526, _15522 + (_15526 * 1664525u));
                        uint2 _15539 = _27404 ^ (_27404 >> uint2(16u));
                        uint _15541 = _15539.y;
                        uint _15545 = _15539.x + (_15541 * 1664525u);
                        uint2 _27405 = uint2(_15545, _15541 + (_15545 * 1664525u));
                        uint2 _15558 = _27405 ^ (_27405 >> uint2(16u));
                        float _15346 = _15319.x;
                        float _10717 = fract(((_4513._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_15132.x ^ _15132.y) >> 8u) * 5.9604644775390625e-08, float((_15184.x ^ _15184.y) >> 8u) * 5.9604644775390625e-08, _15076), mix(float((_15236.x ^ _15236.y) >> 8u) * 5.9604644775390625e-08, float((_15288.x ^ _15288.y) >> 8u) * 5.9604644775390625e-08, _15076), _15049.y))) + (0.5 * mix(mix(float((_15402.x ^ _15402.y) >> 8u) * 5.9604644775390625e-08, float((_15454.x ^ _15454.y) >> 8u) * 5.9604644775390625e-08, _15346), mix(float((_15506.x ^ _15506.y) >> 8u) * 5.9604644775390625e-08, float((_15558.x ^ _15558.y) >> 8u) * 5.9604644775390625e-08, _15346), _15319.y)));
                        float2 _10726 = float2(_10602 * 0.3300000131130218505859375, _4513._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _15578 = fract(_10726);
                        int2 _15581 = int2(floor(_10726));
                        float2 _15589 = (_15578 * _15578) * (float2(3.0) - (_15578 * 2.0));
                        uint2 _15634 = (uint2(_15581) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15636 = _15634.y;
                        uint _15640 = _15634.x + (_15636 * 1664525u);
                        uint2 _27406 = uint2(_15640, _15636 + (_15640 * 1664525u));
                        uint2 _15653 = _27406 ^ (_27406 >> uint2(16u));
                        uint _15655 = _15653.y;
                        uint _15659 = _15653.x + (_15655 * 1664525u);
                        uint2 _27407 = uint2(_15659, _15655 + (_15659 * 1664525u));
                        uint2 _15672 = _27407 ^ (_27407 >> uint2(16u));
                        uint2 _15686 = (uint2(_15581 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15688 = _15686.y;
                        uint _15692 = _15686.x + (_15688 * 1664525u);
                        uint2 _27408 = uint2(_15692, _15688 + (_15692 * 1664525u));
                        uint2 _15705 = _27408 ^ (_27408 >> uint2(16u));
                        uint _15707 = _15705.y;
                        uint _15711 = _15705.x + (_15707 * 1664525u);
                        uint2 _27409 = uint2(_15711, _15707 + (_15711 * 1664525u));
                        uint2 _15724 = _27409 ^ (_27409 >> uint2(16u));
                        uint2 _15738 = (uint2(_15581 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15740 = _15738.y;
                        uint _15744 = _15738.x + (_15740 * 1664525u);
                        uint2 _27410 = uint2(_15744, _15740 + (_15744 * 1664525u));
                        uint2 _15757 = _27410 ^ (_27410 >> uint2(16u));
                        uint _15759 = _15757.y;
                        uint _15763 = _15757.x + (_15759 * 1664525u);
                        uint2 _27411 = uint2(_15763, _15759 + (_15763 * 1664525u));
                        uint2 _15776 = _27411 ^ (_27411 >> uint2(16u));
                        uint2 _15790 = (uint2(_15581 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15792 = _15790.y;
                        uint _15796 = _15790.x + (_15792 * 1664525u);
                        uint2 _27412 = uint2(_15796, _15792 + (_15796 * 1664525u));
                        uint2 _15809 = _27412 ^ (_27412 >> uint2(16u));
                        uint _15811 = _15809.y;
                        uint _15815 = _15809.x + (_15811 * 1664525u);
                        uint2 _27413 = uint2(_15815, _15811 + (_15815 * 1664525u));
                        uint2 _15828 = _27413 ^ (_27413 >> uint2(16u));
                        float _15616 = _15589.x;
                        float2 _10754 = float2((_10602 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4513._m0.z), _4513._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _15848 = fract(_10754);
                        int2 _15851 = int2(floor(_10754));
                        float2 _15859 = (_15848 * _15848) * (float2(3.0) - (_15848 * 2.0));
                        uint2 _15904 = (uint2(_15851) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15906 = _15904.y;
                        uint _15910 = _15904.x + (_15906 * 1664525u);
                        uint2 _27414 = uint2(_15910, _15906 + (_15910 * 1664525u));
                        uint2 _15923 = _27414 ^ (_27414 >> uint2(16u));
                        uint _15925 = _15923.y;
                        uint _15929 = _15923.x + (_15925 * 1664525u);
                        uint2 _27415 = uint2(_15929, _15925 + (_15929 * 1664525u));
                        uint2 _15942 = _27415 ^ (_27415 >> uint2(16u));
                        uint2 _15956 = (uint2(_15851 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _15958 = _15956.y;
                        uint _15962 = _15956.x + (_15958 * 1664525u);
                        uint2 _27416 = uint2(_15962, _15958 + (_15962 * 1664525u));
                        uint2 _15975 = _27416 ^ (_27416 >> uint2(16u));
                        uint _15977 = _15975.y;
                        uint _15981 = _15975.x + (_15977 * 1664525u);
                        uint2 _27417 = uint2(_15981, _15977 + (_15981 * 1664525u));
                        uint2 _15994 = _27417 ^ (_27417 >> uint2(16u));
                        uint2 _16008 = (uint2(_15851 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16010 = _16008.y;
                        uint _16014 = _16008.x + (_16010 * 1664525u);
                        uint2 _27418 = uint2(_16014, _16010 + (_16014 * 1664525u));
                        uint2 _16027 = _27418 ^ (_27418 >> uint2(16u));
                        uint _16029 = _16027.y;
                        uint _16033 = _16027.x + (_16029 * 1664525u);
                        uint2 _27419 = uint2(_16033, _16029 + (_16033 * 1664525u));
                        uint2 _16046 = _27419 ^ (_27419 >> uint2(16u));
                        uint2 _16060 = (uint2(_15851 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16062 = _16060.y;
                        uint _16066 = _16060.x + (_16062 * 1664525u);
                        uint2 _27420 = uint2(_16066, _16062 + (_16066 * 1664525u));
                        uint2 _16079 = _27420 ^ (_27420 >> uint2(16u));
                        uint _16081 = _16079.y;
                        uint _16085 = _16079.x + (_16081 * 1664525u);
                        uint2 _27421 = uint2(_16085, _16081 + (_16085 * 1664525u));
                        uint2 _16098 = _27421 ^ (_27421 >> uint2(16u));
                        float _15886 = _15859.x;
                        float2 _10768 = float2(_10602 * 2.099999904632568359375, _4513._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _16118 = fract(_10768);
                        int2 _16121 = int2(floor(_10768));
                        float2 _16129 = (_16118 * _16118) * (float2(3.0) - (_16118 * 2.0));
                        uint2 _16174 = (uint2(_16121) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16176 = _16174.y;
                        uint _16180 = _16174.x + (_16176 * 1664525u);
                        uint2 _27422 = uint2(_16180, _16176 + (_16180 * 1664525u));
                        uint2 _16193 = _27422 ^ (_27422 >> uint2(16u));
                        uint _16195 = _16193.y;
                        uint _16199 = _16193.x + (_16195 * 1664525u);
                        uint2 _27423 = uint2(_16199, _16195 + (_16199 * 1664525u));
                        uint2 _16212 = _27423 ^ (_27423 >> uint2(16u));
                        uint2 _16226 = (uint2(_16121 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16228 = _16226.y;
                        uint _16232 = _16226.x + (_16228 * 1664525u);
                        uint2 _27424 = uint2(_16232, _16228 + (_16232 * 1664525u));
                        uint2 _16245 = _27424 ^ (_27424 >> uint2(16u));
                        uint _16247 = _16245.y;
                        uint _16251 = _16245.x + (_16247 * 1664525u);
                        uint2 _27425 = uint2(_16251, _16247 + (_16251 * 1664525u));
                        uint2 _16264 = _27425 ^ (_27425 >> uint2(16u));
                        uint2 _16278 = (uint2(_16121 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16280 = _16278.y;
                        uint _16284 = _16278.x + (_16280 * 1664525u);
                        uint2 _27426 = uint2(_16284, _16280 + (_16284 * 1664525u));
                        uint2 _16297 = _27426 ^ (_27426 >> uint2(16u));
                        uint _16299 = _16297.y;
                        uint _16303 = _16297.x + (_16299 * 1664525u);
                        uint2 _27427 = uint2(_16303, _16299 + (_16303 * 1664525u));
                        uint2 _16316 = _27427 ^ (_27427 >> uint2(16u));
                        uint2 _16330 = (uint2(_16121 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _16332 = _16330.y;
                        uint _16336 = _16330.x + (_16332 * 1664525u);
                        uint2 _27428 = uint2(_16336, _16332 + (_16336 * 1664525u));
                        uint2 _16349 = _27428 ^ (_27428 >> uint2(16u));
                        uint _16351 = _16349.y;
                        uint _16355 = _16349.x + (_16351 * 1664525u);
                        uint2 _27429 = uint2(_16355, _16351 + (_16355 * 1664525u));
                        uint2 _16368 = _27429 ^ (_27429 >> uint2(16u));
                        float _16156 = _16129.x;
                        float3 _10778 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1158.sample(_1158Smplr, float2(_14198.x, (_14198.y + 1.0) * 0.5), gradient2d(_14169 * float2(1.0, 0.5), _14171 * float2(1.0, 0.5))).xyz, _1158.sample(_1158Smplr, float2(_14252.x, (_14252.y + 1.0) * 0.5), gradient2d(_14223 * float2(1.0, 0.5), _14225 * float2(1.0, 0.5))).xyz, _10625), _1158.sample(_1158Smplr, float2(_14306.x, (_14306.y + 1.0) * 0.5), gradient2d(_14277 * float2(1.0, 0.5), _14279 * float2(1.0, 0.5))).xyz, _10631), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1158.sample(_1158Smplr, float2(_14360.x, (_14360.y + 1.0) * 0.5), gradient2d(_14331 * float2(1.0, 0.5), _14333 * float2(1.0, 0.5))).xyz, _1158.sample(_1158Smplr, float2(_14414.x, (_14414.y + 1.0) * 0.5), gradient2d(_14385 * float2(1.0, 0.5), _14387 * float2(1.0, 0.5))).xyz, _10625), _1158.sample(_1158Smplr, float2(_14468.x, (_14468.y + 1.0) * 0.5), gradient2d(_14439 * float2(1.0, 0.5), _14441 * float2(1.0, 0.5))).xyz, _10631), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _10717) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _10717))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _10717) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_15672.x ^ _15672.y) >> 8u) * 5.9604644775390625e-08, float((_15724.x ^ _15724.y) >> 8u) * 5.9604644775390625e-08, _15616), mix(float((_15776.x ^ _15776.y) >> 8u) * 5.9604644775390625e-08, float((_15828.x ^ _15828.y) >> 8u) * 5.9604644775390625e-08, _15616), _15589.y)))));
                        float _10783 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_15942.x ^ _15942.y) >> 8u) * 5.9604644775390625e-08, float((_15994.x ^ _15994.y) >> 8u) * 5.9604644775390625e-08, _15886), mix(float((_16046.x ^ _16046.y) >> 8u) * 5.9604644775390625e-08, float((_16098.x ^ _16098.y) >> 8u) * 5.9604644775390625e-08, _15886), _15859.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_16212.x ^ _16212.y) >> 8u) * 5.9604644775390625e-08, float((_16264.x ^ _16264.y) >> 8u) * 5.9604644775390625e-08, _16156), mix(float((_16316.x ^ _16316.y) >> 8u) * 5.9604644775390625e-08, float((_16368.x ^ _16368.y) >> 8u) * 5.9604644775390625e-08, _16156), _16129.y) - 0.5))));
                        float _10788 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_14592.x ^ _14592.y) >> 8u) * 5.9604644775390625e-08, float((_14644.x ^ _14644.y) >> 8u) * 5.9604644775390625e-08, _14536), mix(float((_14696.x ^ _14696.y) >> 8u) * 5.9604644775390625e-08, float((_14748.x ^ _14748.y) >> 8u) * 5.9604644775390625e-08, _14536), _14509.y)) + (0.4000000059604644775390625 * mix(mix(float((_14862.x ^ _14862.y) >> 8u) * 5.9604644775390625e-08, float((_14914.x ^ _14914.y) >> 8u) * 5.9604644775390625e-08, _14806), mix(float((_14966.x ^ _14966.y) >> 8u) * 5.9604644775390625e-08, float((_15018.x ^ _15018.y) >> 8u) * 5.9604644775390625e-08, _14806), _14779.y)));
                        float3 _10801 = mix(mix(mix(_10490, _10490 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_10332 * 0.89999997615814208984375)), _11945 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_10541)), ((_10778 * (1.0 - _10783)) * (0.800000011920928955078125 + _10788)) / fast::max(_1025._m0.xyz, float3(0.0500000007450580596923828125)), float3(_10582));
                        float _10805 = fast::max(fast::max(fast::max(_10308 * 0.949999988079071044921875, _10332 * 0.550000011920928955078125) * (((step(0.0, _10504) * step(_10504, 1.0)) * step(0.0, _10511)) * step(_10511, 1.0)), _10541 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _10582));
                        if ((_10805 * _4513._m8.w) < 0.0040000001899898052215576171875)
                        {
                            discard_fragment();
                        }
                        _25230 = float4(_10801, _10805);
                    }
                    else
                    {
                        float4 _25213;
                        do
                        {
                            if ((_1025._m14 & 2048) == 2048)
                            {
                                _25213 = mix(_1158.sample(_1158Smplr, _25210), _1162.sample(_1162Smplr, _25210), float4(_1025._m21));
                                break;
                            }
                            _25213 = _1158.sample(_1158Smplr, _25210);
                            break;
                        } while(false);
                        _25230 = _25213;
                    }
                    _25229 = _25230;
                }
                _25228 = _25229;
            }
            float4 _4946 = _25228 * _4513._m8;
            float4 _25233;
            if (_353._m26 == 2)
            {
                float3 _25231;
                do
                {
                    int3 _16459 = clamp(int3(floor(((_4513._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _16486 = (((((_16459.z * int(_353._m5._m3.y)) + _16459.y) * int(_353._m5._m3.x)) + _16459.x) * 2) + 1;
                    if (_1353._m0[_16486] < 3)
                    {
                        _25231 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1353._m0[_16486] < 6)
                        {
                            _25231 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1353._m0[_16486] < 9)
                            {
                                _25231 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _25231 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _16408 = _25231 * (0.5 + dot(_4946.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _24847 = _4946;
                _24847.x = _16408.x;
                _24847.y = _16408.y;
                _24847.z = _16408.z;
                _25233 = _24847;
            }
            else
            {
                _25233 = _4946;
            }
            out.m_4447 = _25233;
            if ((_1025._m14 & 65536) == 65536)
            {
                float _16504 = _4523 - _353._m17;
                float _16506 = fast::clamp(_16504 * 0.0078125, 0.0, 1.0);
                bool _16511 = _16506 < 1.0;
                float4 _25566;
                float3 _25567;
                if ((_353._m27 > 0) || _16511)
                {
                    float4 _25560;
                    float3 _25561;
                    if ((_1025._m14 & 131072) == 131072)
                    {
                        _25561 = fast::normalize(_4513._m3);
                        _25560 = float4(_25233.xyz, powr(1.0 + _1025._m11, 4.0));
                    }
                    else
                    {
                        float3 _16643 = float3(_25194, 1.0);
                        float3 _16654 = float3(_1025._m9, _1025._m9, 1.0);
                        float3 _16678 = float3(_25194, 2.0);
                        float4 _16679 = _1002.sample(_1002Smplr, _16678.xy, uint(rint(_16678.z)));
                        float2 _16711;
                        _16711.x = _1002.calculate_clamped_lod(_1002Smplr, _25194);
                        _16711.y = _1002.calculate_unclamped_lod(_1002Smplr, _25194);
                        float _16733 = powr(1.0 + (_1025._m11 * _16679.w), 4.0);
                        _25561 = fast::normalize(float3x3(_4513._m4, _4513._m5, _4513._m3) * (((_1002.sample(_1002Smplr, _16643.xy, uint(rint(_16643.z))).xyz * 2.0) - float3(1.0)) * _16654));
                        _25560 = float4(_16679.xyz * _1025._m10, _16733 * fast::min(1.0 / (1.0 + (_16733 * ((1.0 / fast::clamp(length(((_1002.sample(_1002Smplr, _16643.xy, uint(rint(_16643.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _16654), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_16733 * ((1.0 / fast::clamp(length(((_1002.sample(_1002Smplr, _16643.xy, uint(rint(_16643.z)), level(fast::max(1.0, _16711.x))).xyz * 2.0) - float3(1.0)) * _16654), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _16785 = powr(fast::max(_25560.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _24862 = _25560;
                    _24862.x = _16785.x;
                    _24862.y = _16785.y;
                    _24862.z = _16785.z;
                    _25567 = _25561;
                    _25566 = _24862;
                }
                else
                {
                    _25567 = _25146;
                    _25566 = _25156;
                }
                float3 _25647;
                float3 _25648;
                float3 _25649;
                if (_16511)
                {
                    float _16793 = fract(sin(dot(_4513._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _16526 = sin(_16793);
                    float _16528 = cos(_16793);
                    float3 _16908 = fast::normalize(_4513._m1);
                    float _16929 = 0.5 * _16908.z;
                    float4 _16967 = _1442.sample(_1442Smplr, _4513._m7);
                    float4 _16974 = _1442.sample(_1442Smplr, _4513._m7);
                    float _16939 = fast::max(0.25, _16967.y) * (1.0 - (_16974.x * _353._m16));
                    float3 _25578;
                    _25578 = float3(0.0);
                    for (int _25577 = 0; _25577 < _353._m27; )
                    {
                        float3 _17027 = (_353._m29[_25577]._m1.xyz * _353._m29[_25577]._m1.w) * _353._m13;
                        _25578 += (powr(fast::max(mix(float3(dot(_17027, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _17027, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_25577]._m0.z, 0.0));
                        _25577++;
                        continue;
                    }
                    float3 _16962 = (powr(fast::max((powr(float3(2.0) + _925.sample(_925Smplr, _16908, level(6.0)).xyz, float3(2.0)) * float3(_353._m12)) * _16939, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _16929)) + (((_25578 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_16939), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _16929));
                    float3 _25590;
                    float3 _25593;
                    if (_353._m23 == 0)
                    {
                        int3 _17068 = clamp(int3(floor(((_4513._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                        int _17089 = ((((_17068.z * int(_353._m5._m3.y)) + _17068.y) * int(_353._m5._m3.x)) + _17068.x) * 2;
                        int _17095 = _17089 + 1;
                        float3 _25591;
                        float3 _25594;
                        _25594 = float3(0.0);
                        _25591 = float3(0.0);
                        float3 _26271;
                        float3 _26272;
                        for (int _25579 = 0; _25579 < _1353._m0[_17095]; _25594 = _26272, _25591 = _26271, _25579++)
                        {
                            int _16838 = _1353._m0[_17089] + _25579;
                            do
                            {
                                float3 _17135 = _3813._m1[_1370._m0[_16838]]._m0.xyz - _4513._m0;
                                float _17144 = fast::clamp(1.0 - (length(_17135) / _3813._m1[_1370._m0[_16838]]._m0.w), 0.0, 1.0);
                                if (_17144 <= 0.0)
                                {
                                    _26272 = _25594;
                                    _26271 = _25591;
                                    break;
                                }
                                float3 _17158 = fast::normalize(_353._m2 * float4(_17135, 0.0)).xyz;
                                bool _17169 = _1025._m14 != 0;
                                float _17173 = dot(_17158, _25567);
                                float _26087;
                                if ((((_1025._m7 & 112) != int(0u)) || ((_1025._m7 & 8) != int(0u))) || _17169)
                                {
                                    _26087 = abs(_17173);
                                }
                                else
                                {
                                    _26087 = fast::max(0.0, _17173);
                                }
                                if ((_17144 * _26087) <= 0.0)
                                {
                                    _26272 = _25594;
                                    _26271 = _25591;
                                    break;
                                }
                                float3 _17265 = (_3813._m1[_1370._m0[_16838]]._m1.xyz * _3813._m1[_1370._m0[_16838]]._m1.w) * _353._m13;
                                float3 _17278 = powr(fast::max(mix(float3(dot(_17265, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _17265, float3(_353._m14)) * _17144, float3(0.0)), float3(2.2000000476837158203125));
                                float _26145;
                                do
                                {
                                    if (_3813._m1[_1370._m0[_16838]]._m2.x < 0.0)
                                    {
                                        _26145 = 1.0;
                                        break;
                                    }
                                    float2 _17341 = float2(int2(_2997.get_width(), _2997.get_height()));
                                    float2 _17348 = _3813._m1[_1370._m0[_16838]]._m2 / _17341;
                                    float3 _17358 = _4513._m0 - _3813._m1[_1370._m0[_16838]]._m0.xyz;
                                    float _17370 = ((_3813._m1[_1370._m0[_16838]]._m0.w * 3.0) * (length(_17358) / _3813._m1[_1370._m0[_16838]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _17392 = (_4513._m0 + ((_4513._m1 * _17370) * (1.0 - fast::max(dot(_4513._m1, fast::normalize(-_17358)), 0.0)))) - _3813._m1[_1370._m0[_16838]]._m0.xyz;
                                    float _17398 = length(_17392) / _3813._m1[_1370._m0[_16838]]._m0.w;
                                    float3 _17529 = abs(_17392);
                                    float _17531 = _17529.x;
                                    float _17533 = _17529.y;
                                    bool _17534 = _17531 >= _17533;
                                    bool _17542;
                                    if (_17534)
                                    {
                                        _17542 = _17531 >= _17529.z;
                                    }
                                    else
                                    {
                                        _17542 = _17534;
                                    }
                                    int _26090;
                                    if (_17542)
                                    {
                                        _26090 = (_17392.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _17568 = _17533 >= _17531;
                                        bool _17576;
                                        if (_17568)
                                        {
                                            _17576 = _17533 >= _17529.z;
                                        }
                                        else
                                        {
                                            _17576 = _17568;
                                        }
                                        int _26092;
                                        if (_17576)
                                        {
                                            _26092 = (_17392.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _26092 = (_17392.z > 0.0) ? 4 : 5;
                                        }
                                        _26090 = _26092;
                                    }
                                    float3 _26095;
                                    float3 _26100;
                                    if (_26090 == 0)
                                    {
                                        _26100 = float3(0.0, -1.0, 0.0);
                                        _26095 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _26096;
                                        float3 _26101;
                                        if (_26090 == 1)
                                        {
                                            _26101 = float3(0.0, -1.0, 0.0);
                                            _26096 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _26097;
                                            float3 _26102;
                                            if (_26090 == 2)
                                            {
                                                _26102 = float3(0.0, 0.0, 1.0);
                                                _26097 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _17640 = _26090 == 3;
                                                float3 _26098;
                                                if (_17640)
                                                {
                                                    _26098 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _26098 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_26090 == 4));
                                                }
                                                _26102 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_17640));
                                                _26097 = _26098;
                                            }
                                            _26101 = _26102;
                                            _26096 = _26097;
                                        }
                                        _26100 = _26101;
                                        _26095 = _26096;
                                    }
                                    float2 _17410 = float2(0.5) / _17341;
                                    float2 _17413 = _17348 + _17410;
                                    float2 _17419 = (_17348 + float2(0.03125)) - _17410;
                                    float _17426 = _17144 * fast::clamp(1.0 - (_4523 * 0.00048828125), 0.0, 1.0);
                                    int _26105;
                                    if (_17426 > 0.300000011920928955078125)
                                    {
                                        _26105 = 1;
                                    }
                                    else
                                    {
                                        _26105 = (_17426 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _17439 = max(1, (_353._m18 / _26105));
                                    float _26107;
                                    _26107 = 0.0;
                                    float _17513;
                                    for (int _26106 = 0; _26106 < _17439; _26107 = _17513, _26106++)
                                    {
                                        float3 _17485 = _17392 + (((_26095 * ((_16528 * _3262[_26106].x) - (_16526 * _3262[_26106].y))) - (_26100 * ((_16526 * _3262[_26106].x) + (_16528 * _3262[_26106].y)))) * _17370);
                                        float3 _17657 = abs(_17485);
                                        float _17659 = _17657.x;
                                        float _17661 = _17657.y;
                                        bool _17662 = _17659 >= _17661;
                                        bool _17670;
                                        if (_17662)
                                        {
                                            _17670 = _17659 >= _17657.z;
                                        }
                                        else
                                        {
                                            _17670 = _17662;
                                        }
                                        float _26108;
                                        float _26113;
                                        float _26118;
                                        int _26123;
                                        if (_17670)
                                        {
                                            bool _17676 = _17485.x > 0.0;
                                            float _26109;
                                            if (_17676)
                                            {
                                                _26109 = -_17485.z;
                                            }
                                            else
                                            {
                                                _26109 = _17485.z;
                                            }
                                            _26123 = _17676 ? 0 : 1;
                                            _26118 = _17659;
                                            _26113 = -_17485.y;
                                            _26108 = _26109;
                                        }
                                        else
                                        {
                                            bool _17696 = _17661 >= _17659;
                                            bool _17704;
                                            if (_17696)
                                            {
                                                _17704 = _17661 >= _17657.z;
                                            }
                                            else
                                            {
                                                _17704 = _17696;
                                            }
                                            float _26110;
                                            float _26115;
                                            float _26120;
                                            int _26125;
                                            if (_17704)
                                            {
                                                bool _17710 = _17485.y > 0.0;
                                                float _26116;
                                                if (_17710)
                                                {
                                                    _26116 = _17485.z;
                                                }
                                                else
                                                {
                                                    _26116 = -_17485.z;
                                                }
                                                _26125 = _17710 ? 2 : 3;
                                                _26120 = _17661;
                                                _26115 = _26116;
                                                _26110 = _17485.x;
                                            }
                                            else
                                            {
                                                bool _17728 = _17485.z > 0.0;
                                                float _26112;
                                                if (_17728)
                                                {
                                                    _26112 = _17485.x;
                                                }
                                                else
                                                {
                                                    _26112 = -_17485.x;
                                                }
                                                _26125 = _17728 ? 4 : 5;
                                                _26120 = _17657.z;
                                                _26115 = -_17485.y;
                                                _26110 = _26112;
                                            }
                                            _26123 = _26125;
                                            _26118 = _26120;
                                            _26113 = _26115;
                                            _26108 = _26110;
                                        }
                                        float2 _17753 = (float2(_26108, _26113) / float2(2.0 * _26118)) + float2(0.5);
                                        _17753.y = 1.0 - _17753.y;
                                        float3 _17509 = float3(fast::clamp(_17348 + (_17753 * float2(0.03125)), _17413, _17419), _17398);
                                        float _26128;
                                        do
                                        {
                                            if (_26123 == 0)
                                            {
                                                _26128 = _2997.sample_compare(_2997Smplr, _17509.xy, _17398);
                                                break;
                                            }
                                            else
                                            {
                                                if (_26123 == 1)
                                                {
                                                    _26128 = _3008.sample_compare(_3008Smplr, _17509.xy, _17398);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_26123 == 2)
                                                    {
                                                        _26128 = _3019.sample_compare(_3019Smplr, _17509.xy, _17398);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_26123 == 3)
                                                        {
                                                            _26128 = _3030.sample_compare(_3030Smplr, _17509.xy, _17398);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_26123 == 4)
                                                            {
                                                                _26128 = _3041.sample_compare(_3041Smplr, _17509.xy, _17398);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _26128 = _3048.sample_compare(_3048Smplr, _17509.xy, _17398);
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
                                        _17513 = _26107 + _26128;
                                    }
                                    _26145 = _26107 / float(_17439);
                                    break;
                                } while(false);
                                if (_26145 <= 0.0)
                                {
                                    _26272 = _25594;
                                    _26271 = _25591;
                                    break;
                                }
                                bool _17206 = !_17169;
                                bool _17212;
                                if (_17206)
                                {
                                    _17212 = _353._m19 != 0;
                                }
                                else
                                {
                                    _17212 = _17206;
                                }
                                float _26258;
                                if (_17212)
                                {
                                    float _26225;
                                    do
                                    {
                                        float3 _17847 = fast::normalize(float3(dot(_17158, _4513._m4), dot(_17158, _4513._m5), dot(_17158, _4513._m3)));
                                        float2 _17860 = ((_17847.xy / float2(fast::max(_17847.z, 0.100000001490116119384765625))) * _5173) * _5173;
                                        float _17866 = length(_17860) / exp2(_4530.y);
                                        float _17968 = fast::clamp((_17866 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_17968 <= 0.0)
                                        {
                                            _26225 = 1.0;
                                            break;
                                        }
                                        float3 _17975 = float3(_25194, 1.0);
                                        float4 _17977 = _1002.sample(_1002Smplr, _17975.xy, uint(rint(_17975.z)), level(_4530.y));
                                        float _17978 = _17977.w;
                                        float _17879 = 1.0 - _17978;
                                        float _17882 = _17968 * _17879;
                                        float _17899 = fast::clamp(ceil(((_17866 * _17882) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                        float3 _17916 = float3((_17860 * _17882) * (float2(1.0) / float2(int3(_1002.get_width(), _1002.get_height(), _1002.get_array_size()).xy)), _17879) / float3(_17899);
                                        float _26220;
                                        float3 _26223;
                                        _26223 = float3(_25194, _17978);
                                        _26220 = 0.0;
                                        int _26219 = 0;
                                        for (;;)
                                        {
                                            bool _17928 = _26219 < int(_17899);
                                            bool _17934;
                                            if (_17928)
                                            {
                                                _17934 = (_26220 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _17934 = _17928;
                                            }
                                            if (_17934)
                                            {
                                                float3 _17938 = _26223 + _17916;
                                                float3 _17985 = float3(_17938.xy, 1.0);
                                                _26223 = _17938;
                                                _26220 = fast::max(_26220, _1002.sample(_1002Smplr, _17985.xy, uint(rint(_17985.z)), level(_4530.y)).w - _17938.z);
                                                _26219++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _26225 = fast::clamp(1.0 - (_26220 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _17219 = _26145 * _26225;
                                    if (_17219 <= 0.0)
                                    {
                                        _26272 = _25594;
                                        _26271 = _25591;
                                        break;
                                    }
                                    _26258 = _17219;
                                }
                                else
                                {
                                    _26258 = _26145;
                                }
                                _26272 = _25594 + ((_17278 * _26087) * _26258);
                                _26271 = _25591 + (((_17278 * _26258) * _25566.xyz) * powr(fast::max(0.0, dot(fast::normalize(_17158 + _4518), _25567)), _25566.w));
                                break;
                            } while(false);
                        }
                        _25593 = _25594;
                        _25590 = _25591;
                    }
                    else
                    {
                        _25593 = float3(0.0);
                        _25590 = float3(0.0);
                    }
                    float3 _25589;
                    float3 _25592;
                    _25592 = _25593;
                    _25589 = _25590;
                    spvUnsafeArray<uint4, 4> _16806;
                    float3 _27059;
                    float3 _27060;
                    for (int _25580 = 0; _25580 < _3843._m0; _25592 = _27060, _25589 = _27059, _25580++)
                    {
                        _16806[0] = _3850._m1[0u];
                        _16806[1] = _3850._m1[1u];
                        _16806[2] = _3850._m1[2u];
                        _16806[3] = _3850._m1[3u];
                        if ((_16806[_25580 >> 7][(_25580 >> 5) & 3] & (1u << uint(_25580 & 31))) != 0u)
                        {
                            float3 _26054;
                            float3 _26055;
                            do
                            {
                                float3 _18061 = _3843._m1[_25580]._m0.xyz - _4513._m0;
                                float _18070 = fast::clamp(1.0 - (length(_18061) / _3843._m1[_25580]._m0.w), 0.0, 1.0);
                                if (_18070 <= 0.0)
                                {
                                    _26055 = _25592;
                                    _26054 = _25589;
                                    break;
                                }
                                float3 _18084 = fast::normalize(_353._m2 * float4(_18061, 0.0)).xyz;
                                bool _18095 = _1025._m14 != 0;
                                float _18099 = dot(_18084, _25567);
                                float _25870;
                                if ((((_1025._m7 & 112) != int(0u)) || ((_1025._m7 & 8) != int(0u))) || _18095)
                                {
                                    _25870 = abs(_18099);
                                }
                                else
                                {
                                    _25870 = fast::max(0.0, _18099);
                                }
                                if ((_18070 * _25870) <= 0.0)
                                {
                                    _26055 = _25592;
                                    _26054 = _25589;
                                    break;
                                }
                                float3 _18191 = (_3843._m1[_25580]._m1.xyz * _3843._m1[_25580]._m1.w) * _353._m13;
                                float3 _18204 = powr(fast::max(mix(float3(dot(_18191, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _18191, float3(_353._m14)) * _18070, float3(0.0)), float3(2.2000000476837158203125));
                                float _25928;
                                do
                                {
                                    if (_3843._m1[_25580]._m2.x < 0.0)
                                    {
                                        _25928 = 1.0;
                                        break;
                                    }
                                    float2 _18267 = float2(int2(_2997.get_width(), _2997.get_height()));
                                    float2 _18274 = _3843._m1[_25580]._m2 / _18267;
                                    float3 _18284 = _4513._m0 - _3843._m1[_25580]._m0.xyz;
                                    float _18296 = ((_3843._m1[_25580]._m0.w * 3.0) * (length(_18284) / _3843._m1[_25580]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _18318 = (_4513._m0 + ((_4513._m1 * _18296) * (1.0 - fast::max(dot(_4513._m1, fast::normalize(-_18284)), 0.0)))) - _3843._m1[_25580]._m0.xyz;
                                    float _18324 = length(_18318) / _3843._m1[_25580]._m0.w;
                                    float3 _18455 = abs(_18318);
                                    float _18457 = _18455.x;
                                    float _18459 = _18455.y;
                                    bool _18460 = _18457 >= _18459;
                                    bool _18468;
                                    if (_18460)
                                    {
                                        _18468 = _18457 >= _18455.z;
                                    }
                                    else
                                    {
                                        _18468 = _18460;
                                    }
                                    int _25873;
                                    if (_18468)
                                    {
                                        _25873 = (_18318.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _18494 = _18459 >= _18457;
                                        bool _18502;
                                        if (_18494)
                                        {
                                            _18502 = _18459 >= _18455.z;
                                        }
                                        else
                                        {
                                            _18502 = _18494;
                                        }
                                        int _25875;
                                        if (_18502)
                                        {
                                            _25875 = (_18318.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _25875 = (_18318.z > 0.0) ? 4 : 5;
                                        }
                                        _25873 = _25875;
                                    }
                                    float3 _25878;
                                    float3 _25883;
                                    if (_25873 == 0)
                                    {
                                        _25883 = float3(0.0, -1.0, 0.0);
                                        _25878 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _25879;
                                        float3 _25884;
                                        if (_25873 == 1)
                                        {
                                            _25884 = float3(0.0, -1.0, 0.0);
                                            _25879 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _25880;
                                            float3 _25885;
                                            if (_25873 == 2)
                                            {
                                                _25885 = float3(0.0, 0.0, 1.0);
                                                _25880 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _18566 = _25873 == 3;
                                                float3 _25881;
                                                if (_18566)
                                                {
                                                    _25881 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _25881 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_25873 == 4));
                                                }
                                                _25885 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_18566));
                                                _25880 = _25881;
                                            }
                                            _25884 = _25885;
                                            _25879 = _25880;
                                        }
                                        _25883 = _25884;
                                        _25878 = _25879;
                                    }
                                    float2 _18336 = float2(0.5) / _18267;
                                    float2 _18339 = _18274 + _18336;
                                    float2 _18345 = (_18274 + float2(0.03125)) - _18336;
                                    float _18352 = _18070 * fast::clamp(1.0 - (_4523 * 0.00048828125), 0.0, 1.0);
                                    int _25888;
                                    if (_18352 > 0.300000011920928955078125)
                                    {
                                        _25888 = 1;
                                    }
                                    else
                                    {
                                        _25888 = (_18352 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _18365 = max(1, (_353._m18 / _25888));
                                    float _25890;
                                    _25890 = 0.0;
                                    float _18439;
                                    for (int _25889 = 0; _25889 < _18365; _25890 = _18439, _25889++)
                                    {
                                        float3 _18411 = _18318 + (((_25878 * ((_16528 * _3262[_25889].x) - (_16526 * _3262[_25889].y))) - (_25883 * ((_16526 * _3262[_25889].x) + (_16528 * _3262[_25889].y)))) * _18296);
                                        float3 _18583 = abs(_18411);
                                        float _18585 = _18583.x;
                                        float _18587 = _18583.y;
                                        bool _18588 = _18585 >= _18587;
                                        bool _18596;
                                        if (_18588)
                                        {
                                            _18596 = _18585 >= _18583.z;
                                        }
                                        else
                                        {
                                            _18596 = _18588;
                                        }
                                        float _25891;
                                        float _25896;
                                        float _25901;
                                        int _25906;
                                        if (_18596)
                                        {
                                            bool _18602 = _18411.x > 0.0;
                                            float _25892;
                                            if (_18602)
                                            {
                                                _25892 = -_18411.z;
                                            }
                                            else
                                            {
                                                _25892 = _18411.z;
                                            }
                                            _25906 = _18602 ? 0 : 1;
                                            _25901 = _18585;
                                            _25896 = -_18411.y;
                                            _25891 = _25892;
                                        }
                                        else
                                        {
                                            bool _18622 = _18587 >= _18585;
                                            bool _18630;
                                            if (_18622)
                                            {
                                                _18630 = _18587 >= _18583.z;
                                            }
                                            else
                                            {
                                                _18630 = _18622;
                                            }
                                            float _25893;
                                            float _25898;
                                            float _25903;
                                            int _25908;
                                            if (_18630)
                                            {
                                                bool _18636 = _18411.y > 0.0;
                                                float _25899;
                                                if (_18636)
                                                {
                                                    _25899 = _18411.z;
                                                }
                                                else
                                                {
                                                    _25899 = -_18411.z;
                                                }
                                                _25908 = _18636 ? 2 : 3;
                                                _25903 = _18587;
                                                _25898 = _25899;
                                                _25893 = _18411.x;
                                            }
                                            else
                                            {
                                                bool _18654 = _18411.z > 0.0;
                                                float _25895;
                                                if (_18654)
                                                {
                                                    _25895 = _18411.x;
                                                }
                                                else
                                                {
                                                    _25895 = -_18411.x;
                                                }
                                                _25908 = _18654 ? 4 : 5;
                                                _25903 = _18583.z;
                                                _25898 = -_18411.y;
                                                _25893 = _25895;
                                            }
                                            _25906 = _25908;
                                            _25901 = _25903;
                                            _25896 = _25898;
                                            _25891 = _25893;
                                        }
                                        float2 _18679 = (float2(_25891, _25896) / float2(2.0 * _25901)) + float2(0.5);
                                        _18679.y = 1.0 - _18679.y;
                                        float3 _18435 = float3(fast::clamp(_18274 + (_18679 * float2(0.03125)), _18339, _18345), _18324);
                                        float _25911;
                                        do
                                        {
                                            if (_25906 == 0)
                                            {
                                                _25911 = _2997.sample_compare(_2997Smplr, _18435.xy, _18324);
                                                break;
                                            }
                                            else
                                            {
                                                if (_25906 == 1)
                                                {
                                                    _25911 = _3008.sample_compare(_3008Smplr, _18435.xy, _18324);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_25906 == 2)
                                                    {
                                                        _25911 = _3019.sample_compare(_3019Smplr, _18435.xy, _18324);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_25906 == 3)
                                                        {
                                                            _25911 = _3030.sample_compare(_3030Smplr, _18435.xy, _18324);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_25906 == 4)
                                                            {
                                                                _25911 = _3041.sample_compare(_3041Smplr, _18435.xy, _18324);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _25911 = _3048.sample_compare(_3048Smplr, _18435.xy, _18324);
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
                                        _18439 = _25890 + _25911;
                                    }
                                    _25928 = _25890 / float(_18365);
                                    break;
                                } while(false);
                                if (_25928 <= 0.0)
                                {
                                    _26055 = _25592;
                                    _26054 = _25589;
                                    break;
                                }
                                bool _18132 = !_18095;
                                bool _18138;
                                if (_18132)
                                {
                                    _18138 = _353._m19 != 0;
                                }
                                else
                                {
                                    _18138 = _18132;
                                }
                                float _26041;
                                if (_18138)
                                {
                                    float _26008;
                                    do
                                    {
                                        float3 _18773 = fast::normalize(float3(dot(_18084, _4513._m4), dot(_18084, _4513._m5), dot(_18084, _4513._m3)));
                                        float2 _18786 = ((_18773.xy / float2(fast::max(_18773.z, 0.100000001490116119384765625))) * _5173) * _5173;
                                        float _18792 = length(_18786) / exp2(_4530.y);
                                        float _18894 = fast::clamp((_18792 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_18894 <= 0.0)
                                        {
                                            _26008 = 1.0;
                                            break;
                                        }
                                        float3 _18901 = float3(_25194, 1.0);
                                        float4 _18903 = _1002.sample(_1002Smplr, _18901.xy, uint(rint(_18901.z)), level(_4530.y));
                                        float _18904 = _18903.w;
                                        float _18805 = 1.0 - _18904;
                                        float _18808 = _18894 * _18805;
                                        float _18825 = fast::clamp(ceil(((_18792 * _18808) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                        float3 _18842 = float3((_18786 * _18808) * (float2(1.0) / float2(int3(_1002.get_width(), _1002.get_height(), _1002.get_array_size()).xy)), _18805) / float3(_18825);
                                        float _26003;
                                        float3 _26006;
                                        _26006 = float3(_25194, _18904);
                                        _26003 = 0.0;
                                        int _26002 = 0;
                                        for (;;)
                                        {
                                            bool _18854 = _26002 < int(_18825);
                                            bool _18860;
                                            if (_18854)
                                            {
                                                _18860 = (_26003 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _18860 = _18854;
                                            }
                                            if (_18860)
                                            {
                                                float3 _18864 = _26006 + _18842;
                                                float3 _18911 = float3(_18864.xy, 1.0);
                                                _26006 = _18864;
                                                _26003 = fast::max(_26003, _1002.sample(_1002Smplr, _18911.xy, uint(rint(_18911.z)), level(_4530.y)).w - _18864.z);
                                                _26002++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _26008 = fast::clamp(1.0 - (_26003 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _18145 = _25928 * _26008;
                                    if (_18145 <= 0.0)
                                    {
                                        _26055 = _25592;
                                        _26054 = _25589;
                                        break;
                                    }
                                    _26041 = _18145;
                                }
                                else
                                {
                                    _26041 = _25928;
                                }
                                _26055 = _25592 + ((_18204 * _25870) * _26041);
                                _26054 = _25589 + (((_18204 * _26041) * _25566.xyz) * powr(fast::max(0.0, dot(fast::normalize(_18084 + _4518), _25567)), _25566.w));
                                break;
                            } while(false);
                            _27060 = _26055;
                            _27059 = _26054;
                        }
                        else
                        {
                            _27060 = _25592;
                            _27059 = _25589;
                        }
                    }
                    float3 _25643;
                    do
                    {
                        float4 _19034 = _1427.sample(_1427Smplr, _4513._m7);
                        float3 _19042 = ((_19034.xyz * 2.0) - float3(1.0)) * _353._m15;
                        float _18960 = length(_19042);
                        if (_18960 == 0.0)
                        {
                            _25643 = _25592;
                            break;
                        }
                        float _18986 = _18960 * ((dot(_4513._m3, fast::normalize(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz) * _19042)) < (-0.25)) ? 0.25 : 1.0);
                        if (_18986 == 0.0)
                        {
                            _25643 = _25592;
                            break;
                        }
                        float3 _19002 = (_4513._m0 * 0.0500000007450580596923828125) + float3(float(_353._m11) * 0.0005000000237487256526947021484375);
                        float3 _19057 = floor(_19002);
                        float3 _19060 = _19002 - _19057;
                        float3 _19068 = (_19060 * _19060) * (float3(3.0) - (_19060 * 2.0));
                        float3 _19142 = fract(_19057 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19151 = _19142 + float3(dot(_19142, _19142.yxz + float3(19.1900005340576171875)));
                        float _19153 = _19151.x;
                        float _19155 = _19151.y;
                        float _19158 = _19151.z;
                        float3 _19185 = fract((_19057 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19194 = _19185 + float3(dot(_19185, _19185.yxz + float3(19.1900005340576171875)));
                        float _19196 = _19194.x;
                        float _19198 = _19194.y;
                        float _19201 = _19194.z;
                        float _19082 = _19068.x;
                        float3 _19228 = fract((_19057 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19237 = _19228 + float3(dot(_19228, _19228.yxz + float3(19.1900005340576171875)));
                        float _19239 = _19237.x;
                        float _19241 = _19237.y;
                        float _19244 = _19237.z;
                        float3 _19271 = fract((_19057 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19280 = _19271 + float3(dot(_19271, _19271.yxz + float3(19.1900005340576171875)));
                        float _19282 = _19280.x;
                        float _19284 = _19280.y;
                        float _19287 = _19280.z;
                        float _19100 = _19068.z;
                        float3 _19314 = fract((_19057 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19323 = _19314 + float3(dot(_19314, _19314.yxz + float3(19.1900005340576171875)));
                        float _19325 = _19323.x;
                        float _19327 = _19323.y;
                        float _19330 = _19323.z;
                        float3 _19357 = fract((_19057 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19366 = _19357 + float3(dot(_19357, _19357.yxz + float3(19.1900005340576171875)));
                        float _19368 = _19366.x;
                        float _19370 = _19366.y;
                        float _19373 = _19366.z;
                        float3 _19400 = fract((_19057 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19409 = _19400 + float3(dot(_19400, _19400.yxz + float3(19.1900005340576171875)));
                        float _19411 = _19409.x;
                        float _19413 = _19409.y;
                        float _19416 = _19409.z;
                        float3 _19443 = fract((_19057 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _19452 = _19443 + float3(dot(_19443, _19443.yxz + float3(19.1900005340576171875)));
                        float _19454 = _19452.x;
                        float _19456 = _19452.y;
                        float _19459 = _19452.z;
                        float _19137 = mix(mix(mix(dot(_19060, float3(-1.0) + (fract(float3((_19153 + _19155) * _19158, (_19153 + _19158) * _19155, (_19155 + _19158) * _19153)) * 2.0)), dot(_19060 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_19196 + _19198) * _19201, (_19196 + _19201) * _19198, (_19198 + _19201) * _19196)) * 2.0)), _19082), mix(dot(_19060 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_19239 + _19241) * _19244, (_19239 + _19244) * _19241, (_19241 + _19244) * _19239)) * 2.0)), dot(_19060 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_19282 + _19284) * _19287, (_19282 + _19287) * _19284, (_19284 + _19287) * _19282)) * 2.0)), _19082), _19100), mix(mix(dot(_19060 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_19325 + _19327) * _19330, (_19325 + _19330) * _19327, (_19327 + _19330) * _19325)) * 2.0)), dot(_19060 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_19368 + _19370) * _19373, (_19368 + _19373) * _19370, (_19370 + _19373) * _19368)) * 2.0)), _19082), mix(dot(_19060 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_19411 + _19413) * _19416, (_19411 + _19416) * _19413, (_19413 + _19416) * _19411)) * 2.0)), dot(_19060 - float3(1.0), float3(-1.0) + (fract(float3((_19454 + _19456) * _19459, (_19454 + _19459) * _19456, (_19456 + _19459) * _19454)) * 2.0)), _19082), _19100), _19068.y);
                        _25643 = _25592 + fast::max(float3(0.0), ((_16962 + _25592) * _18986) * fast::clamp(powr(1.019999980926513671875 - abs(_19137), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _16540 = float3(_16506);
                    _25649 = mix(_16962, _4513._m9, _16540);
                    _25648 = mix(_25643, _4513._m10, _16540);
                    _25647 = _25589 * (1.0 - _16506);
                }
                else
                {
                    _25649 = _4513._m9;
                    _25648 = _4513._m10;
                    _25647 = float3(0.0);
                }
                bool _19509 = (_1025._m7 & 112) != int(0u);
                bool _19513 = (_1025._m7 & 8) != int(0u);
                bool _19516 = _1025._m14 != 0;
                float _19654 = 1.0 - fast::clamp(_16504 * 0.001953125, 0.0, 1.0);
                float3 _25662;
                float3 _25663;
                _25663 = _25648;
                _25662 = _25647;
                float3 _27073;
                float3 _27074;
                float _27138;
                float _25724;
                for (int _25661 = 0; _25661 < _353._m27; _25724 = _27138, _25663 = _27074, _25662 = _27073, _25661++)
                {
                    float3 _19538 = fast::normalize(_353._m2 * float4(_353._m29[_25661]._m0.xyz, 0.0)).xyz;
                    float _19542 = dot(_19538, _25567);
                    float _25692;
                    if ((_19509 || _19513) || _19516)
                    {
                        _25692 = abs(_19542);
                    }
                    else
                    {
                        _25692 = fast::max(0.0, _19542);
                    }
                    if (_25692 <= 0.0)
                    {
                        _27138 = _25724;
                        _27074 = _25663;
                        _27073 = _25662;
                        continue;
                    }
                    float _25762;
                    if (_353._m29[_25661]._m5 > 0.0)
                    {
                        float _19698 = mix(1.0, _2517.sample(_2517Smplr, (((_4513._m0.xy + (_353._m41.xy * (_353._m41.z - _4513._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_25661]._m5 * fast::clamp(1.0 - ((_4513._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                        if (_19698 <= 0.0)
                        {
                            _27138 = _25724;
                            _27074 = _25663;
                            _27073 = _25662;
                            continue;
                        }
                        _25762 = _19698;
                    }
                    else
                    {
                        _25762 = 1.0;
                    }
                    float3 _19578 = fast::normalize(_4513._m1);
                    float _25719;
                    do
                    {
                        if (_353._m29[_25661]._m3 == 0)
                        {
                            _25719 = 1.0;
                            break;
                        }
                        float2 _19750 = float2(1.0) / float2(int3(_2633.get_width(), _2633.get_height(), _2633.get_array_size()).xy);
                        bool _25711;
                        float _25720;
                        int _25695 = 0;
                        for (;;)
                        {
                            if (_25695 < _353._m29[_25661]._m3)
                            {
                                int _19833 = _25695 / 4;
                                int _19835 = spvSMod(_25695, 4);
                                float4 _19851 = _353._m29[_25661]._m7[_25695] * float4(_4513._m0 + (_19578 * _353._m29[_25661]._m2[_19833][_19835]), 1.0);
                                float _19854 = _19851.x * 0.5;
                                float _19855 = _19854 + 0.5;
                                float _19858 = _19851.y * 0.5;
                                float _19859 = 0.5 - _19858;
                                float _19861 = _19851.z;
                                float3 _19862 = float3(_19855, _19859, _19861);
                                float _19878 = _19750.x * 2.0;
                                float _19879 = fast::min(fast::min(_19855, _19859), fast::min(0.5 - _19854, _19858 + 0.5)) - _19878;
                                if ((isunordered(_19879, 0.0) || _19879 < 0.0))
                                {
                                    _25695++;
                                    continue;
                                }
                                float _19927 = float(_353._m29[_25661]._m4 + _25695);
                                int _25696;
                                float _25697;
                                _25697 = 0.0;
                                _25696 = -1;
                                float _25718;
                                for (; _25696 <= 1; _25697 = _25718, _25696++)
                                {
                                    _25718 = _25697;
                                    for (int _25716 = -1; _25716 <= 1; )
                                    {
                                        float4 _19954 = float4(_19862.xy + (float2(float(_25696), float(_25716)) * _19750), _19927, _19861);
                                        _25718 += _2633.sample_compare(_2633Smplr, _19954.xy, uint(rint(_19954.z)), _19861);
                                        _25716++;
                                        continue;
                                    }
                                }
                                float _19968 = _25697 * 0.111111111938953399658203125;
                                int _19899 = _25695 + 1;
                                bool _19905 = _353._m29[_25661]._m6 > 0.0;
                                float _25698;
                                if ((_19899 == _353._m29[_25661]._m3) && _19905)
                                {
                                    _25698 = mix(1.0, _19968, fast::clamp(_19879 / _353._m29[_25661]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _25698 = _19968;
                                }
                                float _19775 = _19879 * 10.0;
                                bool _19777 = _19775 < 1.0;
                                bool _19784;
                                if (_19777)
                                {
                                    _19784 = _19899 < _353._m29[_25661]._m3;
                                }
                                else
                                {
                                    _19784 = _19777;
                                }
                                float _25708;
                                if (_19784)
                                {
                                    float4 _19993 = _353._m29[_25661]._m7[_19899] * float4(_4513._m0 + (_19578 * _353._m29[_25661]._m2[_19899 / 4][spvSMod(_19899, 4)]), 1.0);
                                    float _19996 = _19993.x * 0.5;
                                    float _19997 = _19996 + 0.5;
                                    float _20000 = _19993.y * 0.5;
                                    float _20001 = 0.5 - _20000;
                                    float _20003 = _19993.z;
                                    float3 _20004 = float3(_19997, _20001, _20003);
                                    float _20021 = fast::min(fast::min(_19997, _20001), fast::min(0.5 - _19996, _20000 + 0.5)) - _19878;
                                    float _25709;
                                    if (_20021 >= 0.0)
                                    {
                                        float _20069 = float(_353._m29[_25661]._m4 + _19899);
                                        int _25703;
                                        float _25704;
                                        _25704 = 0.0;
                                        _25703 = -1;
                                        float _25715;
                                        for (; _25703 <= 1; _25704 = _25715, _25703++)
                                        {
                                            _25715 = _25704;
                                            for (int _25713 = -1; _25713 <= 1; )
                                            {
                                                float4 _20096 = float4(_20004.xy + (float2(float(_25703), float(_25713)) * _19750), _20069, _20003);
                                                _25715 += _2633.sample_compare(_2633Smplr, _20096.xy, uint(rint(_20096.z)), _20003);
                                                _25713++;
                                                continue;
                                            }
                                        }
                                        float _20110 = _25704 * 0.111111111938953399658203125;
                                        float _25705;
                                        if (((_25695 + 2) == _353._m29[_25661]._m3) && _19905)
                                        {
                                            _25705 = mix(1.0, _20110, fast::clamp(_20021 / _353._m29[_25661]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _25705 = _20110;
                                        }
                                        _25709 = mix(_25705, _25698, _19775);
                                    }
                                    else
                                    {
                                        float _25710;
                                        if (_19905)
                                        {
                                            _25710 = mix(1.0, _25698, _19775);
                                        }
                                        else
                                        {
                                            _25710 = _25698;
                                        }
                                        _25709 = _25710;
                                    }
                                    _25708 = _25709;
                                }
                                else
                                {
                                    _25708 = _25698;
                                }
                                _25720 = _25708;
                                _25711 = true;
                                break;
                            }
                            else
                            {
                                _25720 = _25724;
                                _25711 = false;
                                break;
                            }
                        }
                        if (_25711)
                        {
                            _25719 = _25720;
                            break;
                        }
                        _25719 = 1.0;
                        break;
                    } while(false);
                    float _19584 = _25762 * _25719;
                    if (_19584 <= 0.0)
                    {
                        _27138 = _25719;
                        _27074 = _25663;
                        _27073 = _25662;
                        continue;
                    }
                    bool _19590 = !_19516;
                    bool _19596;
                    if (_19590)
                    {
                        _19596 = _353._m19 != 0;
                    }
                    else
                    {
                        _19596 = _19590;
                    }
                    bool _19602;
                    if (_19596)
                    {
                        _19602 = _5173 != 0.0;
                    }
                    else
                    {
                        _19602 = _19596;
                    }
                    float _25860;
                    if (_19602 && (_19654 > 0.0))
                    {
                        float _25815;
                        do
                        {
                            float3 _20148 = fast::normalize(float3(dot(_19538, _4513._m4), dot(_19538, _4513._m5), dot(_19538, _4513._m3)));
                            float2 _20161 = ((_20148.xy / float2(fast::max(_20148.z, 0.100000001490116119384765625))) * _5173) * _5173;
                            float _20167 = length(_20161) / exp2(_4530.y);
                            float _20269 = fast::clamp((_20167 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_20269 <= 0.0)
                            {
                                _25815 = 1.0;
                                break;
                            }
                            float3 _20276 = float3(_25194, 1.0);
                            float4 _20278 = _1002.sample(_1002Smplr, _20276.xy, uint(rint(_20276.z)), level(_4530.y));
                            float _20279 = _20278.w;
                            float _20180 = 1.0 - _20279;
                            float _20183 = _20269 * _20180;
                            float _20200 = fast::clamp(ceil(((_20167 * _20183) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                            float3 _20217 = float3((_20161 * _20183) * (float2(1.0) / float2(int3(_1002.get_width(), _1002.get_height(), _1002.get_array_size()).xy)), _20180) / float3(_20200);
                            float _25810;
                            float3 _25813;
                            _25813 = float3(_25194, _20279);
                            _25810 = 0.0;
                            int _25809 = 0;
                            for (;;)
                            {
                                bool _20229 = _25809 < int(_20200);
                                bool _20235;
                                if (_20229)
                                {
                                    _20235 = (_25810 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _20235 = _20229;
                                }
                                if (_20235)
                                {
                                    float3 _20239 = _25813 + _20217;
                                    float3 _20286 = float3(_20239.xy, 1.0);
                                    _25813 = _20239;
                                    _25810 = fast::max(_25810, _1002.sample(_1002Smplr, _20286.xy, uint(rint(_20286.z)), level(_4530.y)).w - _20239.z);
                                    _25809++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _25815 = fast::clamp(1.0 - (_25810 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _19614 = _19584 * mix(1.0, _25815, _19654);
                        if (_19614 <= 0.0)
                        {
                            _27138 = _25719;
                            _27074 = _25663;
                            _27073 = _25662;
                            continue;
                        }
                        _25860 = _19614;
                    }
                    else
                    {
                        _25860 = _19584;
                    }
                    float3 _20309 = (_353._m29[_25661]._m1.xyz * _353._m29[_25661]._m1.w) * _353._m13;
                    float3 _20322 = powr(fast::max(mix(float3(dot(_20309, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _20309, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _27138 = _25719;
                    _27074 = _25663 + ((_20322 * _25692) * _25860);
                    _27073 = _25662 + (((_20322 * _25860) * _25566.xyz) * powr(fast::max(0.0, dot(fast::normalize(_19538 + _4518), _25567)), _25566.w));
                }
                float4 _4998 = out.m_4447;
                float3 _20370 = powr(fast::max((powr(fast::max(_4998.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _25649 + _25663, float3(_1025._m19))) + (_25662 * _1025._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_4447.x = _20370.x;
                out.m_4447.y = _20370.y;
                out.m_4447.z = _20370.z;
            }
            if ((_1025._m14 & 262144) == 262144)
            {
                float4 _5023 = out.m_4447;
                float3 _5025 = _5023.xyz + (_25233.xyz * _1025._m20);
                out.m_4447.x = _5025.x;
                out.m_4447.y = _5025.y;
                out.m_4447.z = _5025.z;
            }
            float4 _5033 = out.m_4447;
            float4 _25690;
            do
            {
                float _20503 = _353._m6.w * _353._m34;
                float3 _20577 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
                float3 _20578 = -_20577;
                float _20530 = _20578.z;
                float _20534 = fast::min(_20530, _4513._m0.z);
                float _20538 = fast::max(_20530, _4513._m0.z);
                float _20541 = _20538 - _20534;
                float _25667;
                if (_20541 > 1.0)
                {
                    _25667 = ((fast::min(_20538, _353._m35) - fast::min(_20534, _353._m35)) + (_353._m37 * (exp((-fast::max(fast::max(_20534, _353._m35) - _353._m35, 0.0)) / _353._m37) - exp((-fast::max(fast::max(_20538, _353._m35) - _353._m35, 0.0)) / _353._m37)))) / _20541;
                }
                else
                {
                    _25667 = exp((-fast::max((0.5 * (_20534 + _20538)) - _353._m35, 0.0)) / _353._m37);
                }
                float _20517 = _20503 * smoothstep(_353._m7.x, fast::max(_353._m7.y, _353._m7.x + 1.0), _4523 * mix(_25667, 1.0, _353._m36));
                float _25672;
                do
                {
                    if (_353._m6.w <= 0.0)
                    {
                        _25672 = 0.0;
                        break;
                    }
                    float _25668;
                    do
                    {
                        if (_353._m28.y <= 0.0)
                        {
                            _25668 = 0.0;
                            break;
                        }
                        _25668 = smoothstep(_353._m28.x, fast::max(_353._m28.y, _353._m28.x + 1.0), distance(_20578, _4513._m0));
                        break;
                    } while(false);
                    float _25671;
                    do
                    {
                        if (_353._m7.w <= 0.0)
                        {
                            _25671 = 0.0;
                            break;
                        }
                        float _25670;
                        _25670 = 0.0;
                        for (int _25669 = 0; _25669 < 16; )
                        {
                            float2 _20745 = mix(_20578.xy, _4513._m0.xy, float2((float(_25669) + 0.5) * 0.0625));
                            float2 _20756 = fast::min(_20745 - _353._m8.xy, _353._m8.zw - _20745);
                            _25670 += (1.0 - smoothstep(0.0, _353._m7.w, fast::min(_20756.x, _20756.y)));
                            _25669++;
                            continue;
                        }
                        _25671 = 1.0 - exp(-(((_25670 * 0.375) * distance(_20578.xy, _4513._m0.xy)) / _353._m7.w));
                        break;
                    } while(false);
                    _25672 = _353._m6.w * fast::max(_25668, _25671);
                    break;
                } while(false);
                float _25679;
                if ((_1025._m14 & 16777216) == 16777216)
                {
                    _25679 = 1.0 - smoothstep(_1025._m24, _1025._m25, _4523);
                }
                else
                {
                    _25679 = 1.0;
                }
                if ((_1025._m14 & 67108864) == 67108864)
                {
                    float3 _20412 = mix(_5033.xyz, _353._m6.xyz, float3(_20517));
                    float4 _25092;
                    _25092.x = _20412.x;
                    _25092.y = _20412.y;
                    _25092.z = _20412.z;
                    float3 _20796 = fast::normalize(_4513._m0 + _20577);
                    float4 _20830 = _925.sample(_925Smplr, float3(-_20796.x, _20796.yz));
                    float _20853 = fast::max(dot(_20796, _353._m31.xyz), 0.0);
                    float _20857 = 1.0 - abs(_20796.z);
                    float _25685;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _25685 = 0.0;
                            break;
                        }
                        float3 _20912 = fast::normalize(_20796);
                        float _20914 = _20912.z;
                        float _25684;
                        if (_20914 > 0.0)
                        {
                            _25684 = fast::clamp((fast::max(_353._m35 - _20530, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_20530, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_20914 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _25684 = 1.0;
                        }
                        _25685 = (_20503 * (1.0 - smoothstep(0.0, _353._m7.z, _20914))) * mix(_25684, 1.0, _353._m36);
                        break;
                    } while(false);
                    _25690 = float4(mix(_25092.xyz, mix((_20830.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_20853 * _20853) * _20853) * _20853) * _20857) * _20857) + (0.5 * powr(_20853, 64.0)))), _353._m6.xyz, float3(fast::max(_25685, _353._m6.w * _353._m30.w))), float3(_25672)), _5033.w * _25679);
                    break;
                }
                float4 _25691;
                if (_1025._m26 < 0.0)
                {
                    if (_25679 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _20453 = mix(_5033.xyz, _353._m6.xyz, float3(_20517));
                    float4 _25114 = _5033;
                    _25114.x = _20453.x;
                    _25114.y = _20453.y;
                    _25114.z = _20453.z;
                    float3 _20997 = fast::normalize(_4513._m0 + _20577);
                    float4 _21031 = _925.sample(_925Smplr, float3(-_20997.x, _20997.yz));
                    float _21054 = fast::max(dot(_20997, _353._m31.xyz), 0.0);
                    float _21058 = 1.0 - abs(_20997.z);
                    float _25681;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _25681 = 0.0;
                            break;
                        }
                        float3 _21113 = fast::normalize(_20997);
                        float _21115 = _21113.z;
                        float _25680;
                        if (_21115 > 0.0)
                        {
                            _25680 = fast::clamp((fast::max(_353._m35 - _20530, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_20530, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_21115 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _25680 = 1.0;
                        }
                        _25681 = (_20503 * (1.0 - smoothstep(0.0, _353._m7.z, _21115))) * mix(_25680, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _20466 = mix(_25114.xyz, mix((_21031.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_21054 * _21054) * _21054) * _21054) * _21058) * _21058) + (0.5 * powr(_21054, 64.0)))), _353._m6.xyz, float3(fast::max(_25681, _353._m6.w * _353._m30.w))), float3(_25672));
                    float4 _25127 = _25114;
                    _25127.x = _20466.x;
                    _25127.y = _20466.y;
                    _25127.z = _20466.z;
                    _25691 = _25127;
                }
                else
                {
                    _25691 = mix(float4(_1025._m26, _1025._m26, _1025._m26, _1025._m27), _5033, float4(((1.0 - _20517) * (1.0 - _25672)) * _25679));
                }
                _25690 = _25691;
                break;
            } while(false);
            out.m_4447 = _25690;
        }
        if (_353._m26 == 1)
        {
            float3 _26457;
            do
            {
                int3 _21242 = clamp(int3(floor(((_4513._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                int _21269 = (((((_21242.z * int(_353._m5._m3.y)) + _21242.y) * int(_353._m5._m3.x)) + _21242.x) * 2) + 1;
                if (_1353._m0[_21269] < 3)
                {
                    _26457 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1353._m0[_21269] < 6)
                    {
                        _26457 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1353._m0[_21269] < 9)
                        {
                            _26457 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _26457 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_4447.x = _26457.x;
            out.m_4447.y = _26457.y;
            out.m_4447.z = _26457.z;
        }
        break;
    } while(false);
    return out;
}


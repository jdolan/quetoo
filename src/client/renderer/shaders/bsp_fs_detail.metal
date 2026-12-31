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
    float4x4 _m42;
    float4 _m43;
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
};

struct _1360
{
    int _m0[1];
};

struct _1377
{
    int _m0[1];
};

struct _3894
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3896
{
    int _m0;
    _3894 _m1[1];
};

struct _3926
{
    int _m0;
    _3894 _m1[1];
};

struct _3933
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _34153 = {};
constant float4 _36937 = {};

constant spvUnsafeArray<float2, 16> _3347 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_4671 [[color(0)]];
    float m_4817 [[color(1)]];
};

struct main0_in
{
    float3 m_4639_m0 [[user(locn0)]];
    float3 m_4639_m1 [[user(locn1)]];
    float3 m_4639_m2 [[user(locn2)]];
    float3 m_4639_m3 [[user(locn3)]];
    float3 m_4639_m4 [[user(locn4)]];
    float3 m_4639_m5 [[user(locn5)]];
    float2 m_4639_m6 [[user(locn6)]];
    float3 m_4639_m7 [[user(locn7)]];
    float4 m_4639_m8 [[user(locn8)]];
    float3 m_4639_m9 [[user(locn9)]];
    float3 m_4639_m10 [[user(locn10)]];
    float m_4639_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _364& _366 [[buffer(0)]], constant _3933& _3935 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _3896& _3898 [[buffer(3)]], const device _3926& _3928 [[buffer(4)]], const device _1360& _1362 [[buffer(5)]], const device _1377& _1379 [[buffer(6)]], texture2d_array<float> _1015 [[texture(0)]], depth2d<float> _3082 [[texture(1)]], depth2d<float> _3093 [[texture(2)]], depth2d<float> _3104 [[texture(3)]], depth2d<float> _3115 [[texture(4)]], depth2d<float> _3126 [[texture(5)]], depth2d<float> _3133 [[texture(6)]], texture3d<float> _1436 [[texture(7)]], texture3d<float> _1451 [[texture(8)]], texturecube<float> _938 [[texture(9)]], texture2d<float> _1172 [[texture(10)]], texture2d<float> _1176 [[texture(11)]], texture2d<float> _4636 [[texture(12)]], texture2d_array<float> _4873 [[texture(13)]], depth2d_array<float> _2642 [[texture(14)]], texture2d<float> _2526 [[texture(15)]], sampler _1015Smplr [[sampler(0)]], sampler _3082Smplr [[sampler(1)]], sampler _3093Smplr [[sampler(2)]], sampler _3104Smplr [[sampler(3)]], sampler _3115Smplr [[sampler(4)]], sampler _3126Smplr [[sampler(5)]], sampler _3133Smplr [[sampler(6)]], sampler _1436Smplr [[sampler(7)]], sampler _1451Smplr [[sampler(8)]], sampler _938Smplr [[sampler(9)]], sampler _1172Smplr [[sampler(10)]], sampler _1176Smplr [[sampler(11)]], sampler _4636Smplr [[sampler(12)]], sampler _4873Smplr [[sampler(13)]], sampler _2642Smplr [[sampler(14)]], sampler _2526Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _286 _4639 = {};
    _4639._m0 = in.m_4639_m0;
    _4639._m1 = in.m_4639_m1;
    _4639._m2 = in.m_4639_m2;
    _4639._m3 = in.m_4639_m3;
    _4639._m4 = in.m_4639_m4;
    _4639._m5 = in.m_4639_m5;
    _4639._m6 = in.m_4639_m6;
    _4639._m7 = in.m_4639_m7;
    _4639._m8 = in.m_4639_m8;
    _4639._m9 = in.m_4639_m9;
    _4639._m10 = in.m_4639_m10;
    _4639._m11 = in.m_4639_m11;
    do
    {
        out.m_4817 = gl_FragCoord.z;
        if (_366._m25 != 0)
        {
            out.m_4671 = float4(1.0);
            break;
        }
        bool _4831 = _1039._m14 == 0;
        bool _4839;
        if (_4831)
        {
            _4839 = (_1039._m7 & 24576) != 0;
        }
        else
        {
            _4839 = _4831;
        }
        bool _4846;
        if (_4839)
        {
            _4846 = (_1039._m7 & 112) == 0;
        }
        else
        {
            _4846 = _4839;
        }
        bool _4852;
        if (_4846)
        {
            _4852 = _3935._m2 >= 0;
        }
        else
        {
            _4852 = _4846;
        }
        if (_4852)
        {
            float2 _4863 = gl_FragCoord.xy / float2(_366._m0.zw);
            float2 _36133;
            if (_3935._m3 != 0)
            {
                float2 _30563 = _4863;
                _30563.x = 1.0 - _4863.x;
                _36133 = _30563;
            }
            else
            {
                _36133 = _4863;
            }
            float3 _4881 = float3(_36133, float(_3935._m2));
            out.m_4671 = float4(_4873.sample(_4873Smplr, _4881.xy, uint(rint(_4881.z))).xyz, 1.0);
            break;
        }
        float _5451;
        float3 _4892 = fast::normalize(-_4639._m2);
        float _4896 = length(_4639._m2);
        float2 _4901;
        _4901.x = _1015.calculate_clamped_lod(_1015Smplr, _4639._m6);
        _4901.y = _1015.calculate_unclamped_lod(_1015Smplr, _4639._m6);
        float2 _34205;
        do
        {
            _5451 = _1039._m12;
            if (_5451 == 0.0)
            {
                _34205 = _4639._m6;
                break;
            }
            float _5650 = 1.0 - fast::clamp((_4896 - _366._m17) * 0.001953125, 0.0, 1.0);
            if (_5650 <= 0.0)
            {
                _34205 = _4639._m6;
                break;
            }
            float3 _5483 = fast::normalize(_4892 * float3x3(_4639._m4, _4639._m5, _4639._m3));
            float2 _5496 = ((_5483.xy / float2(fast::max(_5483.z, 0.100000001490116119384765625))) * _5451) * _5451;
            float _5502 = length(_5496) / exp2(_4901.y);
            float _5506 = fast::clamp((_5502 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _5650;
            if (_5506 <= 0.0)
            {
                _34205 = _4639._m6;
                break;
            }
            float _5526 = fast::clamp(ceil(((_5502 * _5506) * 2.0) * _366._m20), 1.0, 64.0 * _366._m20);
            float2 _5536 = (_5496 * _5506) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy));
            float2 _5539 = _5536 / float2(_5526);
            float _5541 = 1.0 / _5526;
            float2 _5551 = _4639._m6 + (_5536 * (1.0 - _1039._m13));
            float3 _5675 = float3(_5551, 1.0);
            float _5668 = 1.0 - _1015.sample(_1015Smplr, _5675.xy, uint(rint(_5675.z)), level(_4901.y)).w;
            float _34191;
            float _34192;
            float _34195;
            float _34197;
            float2 _34201;
            float2 _34203;
            float2 _34203_copy;
            _34203 = _5551;
            _34201 = _5551;
            _34197 = 0.0;
            _34195 = _5668;
            _34192 = _5668;
            _34191 = 0.0;
            for (int _34190 = 0; (_34190 < int(_5526)) && (_34191 < _34192); )
            {
                float2 _5575 = _34203 - _5539;
                float3 _5693 = float3(_5575, 1.0);
                _34203_copy = _34203;
                _34203 = _5575;
                _34201 = _34203_copy;
                _34197 = _34191;
                _34195 = _34192;
                _34192 = 1.0 - _1015.sample(_1015Smplr, _5693.xy, uint(rint(_5693.z)), level(_4901.y)).w;
                _34191 += _5541;
                _34190++;
                continue;
            }
            float _34194;
            float _34196;
            float _34198;
            float _34199;
            float2 _34200;
            float2 _34202;
            _34202 = _34203;
            _34200 = _34201;
            _34199 = _34191;
            _34198 = _34192;
            _34196 = _34197;
            _34194 = _34195;
            for (int _34193 = 0; _34193 < _366._m22; )
            {
                float2 _5596 = _34200 + _34202;
                float2 _5597 = _5596 * 0.5;
                float _5600 = _34196 + _34199;
                float _5601 = _5600 * 0.5;
                float3 _5711 = float3(_5597, 1.0);
                float _5704 = 1.0 - _1015.sample(_1015Smplr, _5711.xy, uint(rint(_5711.z)), level(_4901.y)).w;
                bool _5608 = _5601 < _5704;
                bool2 _36939 = bool2(_5608);
                _34202 = select(_5597, _34202, _36939);
                _34200 = select(_34200, _5597, _36939);
                _34199 = _5608 ? _34199 : _5601;
                _34198 = _5608 ? _34198 : _5704;
                _34196 = _5608 ? _5601 : _34196;
                _34194 = _5608 ? _5704 : _34194;
                _34193++;
                continue;
            }
            float _5624 = _34194 - _34196;
            _34205 = mix(_34200, _34202, float2(fast::clamp(_5624 / fast::max(_5624 - (_34198 - _34199), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_4831)
        {
            float3 _5721 = float3(_34205, 0.0);
            float4 _5722 = _1015.sample(_1015Smplr, _5721.xy, uint(rint(_5721.z)));
            float4 _35276;
            if (_366._m26 == 2)
            {
                float3 _35274;
                do
                {
                    int3 _5782 = clamp(int3(floor(((_4639._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                    int _5809 = (((((_5782.z * int(_366._m5._m3.y)) + _5782.y) * int(_366._m5._m3.x)) + _5782.x) * 2) + 1;
                    if (_1362._m0[_5809] < 3)
                    {
                        _35274 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1362._m0[_5809] < 6)
                        {
                            _35274 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1362._m0[_5809] < 9)
                            {
                                _35274 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _35274 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5731 = _35274 * (0.5 + dot(_5722.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _30569 = _5722;
                _30569.x = _5731.x;
                _30569.y = _5731.y;
                _30569.z = _5731.z;
                _35276 = _30569;
            }
            else
            {
                _35276 = _5722;
            }
            out.m_4671 = _35276;
            out.m_4671 *= _4639._m8;
            float _5828 = _4896 - _366._m17;
            float _5830 = fast::clamp(_5828 * 0.0078125, 0.0, 1.0);
            float3 _35388;
            float3 _35389;
            float3 _35394;
            if (_5830 < 1.0)
            {
                float4 _35316;
                float3 _35317;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _35317 = fast::normalize(_4639._m3);
                    _35316 = float4(_35276.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _5962 = float3(_34205, 1.0);
                    float3 _5973 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _5997 = float3(_34205, 2.0);
                    float4 _5998 = _1015.sample(_1015Smplr, _5997.xy, uint(rint(_5997.z)));
                    float2 _6030;
                    _6030.x = _1015.calculate_clamped_lod(_1015Smplr, _34205);
                    _6030.y = _1015.calculate_unclamped_lod(_1015Smplr, _34205);
                    float _6052 = powr(1.0 + (_1039._m11 * _5998.w), 4.0);
                    _35317 = fast::normalize(float3x3(_4639._m4, _4639._m5, _4639._m3) * (((_1015.sample(_1015Smplr, _5962.xy, uint(rint(_5962.z))).xyz * 2.0) - float3(1.0)) * _5973));
                    _35316 = float4(_5998.xyz * _1039._m10, _6052 * fast::min(1.0 / (1.0 + (_6052 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _5962.xy, uint(rint(_5962.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5973), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6052 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _5962.xy, uint(rint(_5962.z)), level(fast::max(1.0, _6030.x))).xyz * 2.0) - float3(1.0)) * _5973), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6104 = powr(fast::max(_35316.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _30584;
                _30584.x = _6104.x;
                _30584.y = _6104.y;
                _30584.z = _6104.z;
                float _6112 = fract(sin(dot(_4639._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5842 = sin(_6112);
                float _5844 = cos(_6112);
                float3 _6227 = fast::normalize(_4639._m1);
                float _6248 = 0.5 * _6227.z;
                float4 _6286 = _1451.sample(_1451Smplr, _4639._m7);
                float4 _6293 = _1451.sample(_1451Smplr, _4639._m7);
                float _6258 = fast::max(0.25, _6286.y) * (1.0 - (_6293.x * _366._m16));
                float3 _35319;
                _35319 = float3(0.0);
                for (int _35318 = 0; _35318 < _366._m27; )
                {
                    float3 _6346 = (_366._m29[_35318]._m1.xyz * _366._m29[_35318]._m1.w) * _366._m13;
                    _35319 += (powr(fast::max(mix(float3(dot(_6346, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6346, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_366._m29[_35318]._m0.z, 0.0));
                    _35318++;
                    continue;
                }
                float3 _6281 = (powr(fast::max((powr(float3(2.0) + _938.sample(_938Smplr, _6227, level(6.0)).xyz, float3(2.0)) * float3(_366._m12)) * _6258, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6248)) + (((_35319 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6258), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6248));
                float3 _35331;
                float3 _35334;
                if (_366._m23 == 0)
                {
                    int3 _6387 = clamp(int3(floor(((_4639._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                    int _6408 = ((((_6387.z * int(_366._m5._m3.y)) + _6387.y) * int(_366._m5._m3.x)) + _6387.x) * 2;
                    int _6414 = _6408 + 1;
                    float3 _35332;
                    float3 _35335;
                    _35335 = float3(0.0);
                    _35332 = float3(0.0);
                    float3 _36101;
                    float3 _36102;
                    for (int _35320 = 0; _35320 < _1362._m0[_6414]; _35335 = _36102, _35332 = _36101, _35320++)
                    {
                        int _6157 = _1362._m0[_6408] + _35320;
                        do
                        {
                            float3 _6454 = _3898._m1[_1379._m0[_6157]]._m0.xyz - _4639._m0;
                            float _6463 = fast::clamp(1.0 - (length(_6454) / _3898._m1[_1379._m0[_6157]]._m0.w), 0.0, 1.0);
                            if (_6463 <= 0.0)
                            {
                                _36102 = _35335;
                                _36101 = _35332;
                                break;
                            }
                            float3 _6477 = fast::normalize(_366._m2 * float4(_6454, 0.0)).xyz;
                            bool _6488 = _1039._m14 != 0;
                            float _6492 = dot(_6477, _35317);
                            float _35917;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _6488)
                            {
                                _35917 = abs(_6492);
                            }
                            else
                            {
                                _35917 = fast::max(0.0, _6492);
                            }
                            if ((_6463 * _35917) <= 0.0)
                            {
                                _36102 = _35335;
                                _36101 = _35332;
                                break;
                            }
                            float3 _6584 = (_3898._m1[_1379._m0[_6157]]._m1.xyz * _3898._m1[_1379._m0[_6157]]._m1.w) * _366._m13;
                            float3 _6597 = powr(fast::max(mix(float3(dot(_6584, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6584, float3(_366._m14)) * _6463, float3(0.0)), float3(2.2000000476837158203125));
                            float _35975;
                            do
                            {
                                if (_3898._m1[_1379._m0[_6157]]._m2.x < 0.0)
                                {
                                    _35975 = 1.0;
                                    break;
                                }
                                float2 _6660 = float2(int2(_3082.get_width(), _3082.get_height()));
                                float2 _6667 = _3898._m1[_1379._m0[_6157]]._m2 / _6660;
                                float3 _6677 = _4639._m0 - _3898._m1[_1379._m0[_6157]]._m0.xyz;
                                float _6689 = ((_3898._m1[_1379._m0[_6157]]._m0.w * 3.0) * (length(_6677) / _3898._m1[_1379._m0[_6157]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6711 = (_4639._m0 + ((_4639._m1 * _6689) * (1.0 - fast::max(dot(_4639._m1, fast::normalize(-_6677)), 0.0)))) - _3898._m1[_1379._m0[_6157]]._m0.xyz;
                                float _6717 = length(_6711) / _3898._m1[_1379._m0[_6157]]._m0.w;
                                float3 _6848 = abs(_6711);
                                float _6850 = _6848.x;
                                float _6852 = _6848.y;
                                bool _6853 = _6850 >= _6852;
                                bool _6861;
                                if (_6853)
                                {
                                    _6861 = _6850 >= _6848.z;
                                }
                                else
                                {
                                    _6861 = _6853;
                                }
                                int _35920;
                                if (_6861)
                                {
                                    _35920 = (_6711.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6887 = _6852 >= _6850;
                                    bool _6895;
                                    if (_6887)
                                    {
                                        _6895 = _6852 >= _6848.z;
                                    }
                                    else
                                    {
                                        _6895 = _6887;
                                    }
                                    int _35922;
                                    if (_6895)
                                    {
                                        _35922 = (_6711.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _35922 = (_6711.z > 0.0) ? 4 : 5;
                                    }
                                    _35920 = _35922;
                                }
                                float3 _35925;
                                float3 _35930;
                                if (_35920 == 0)
                                {
                                    _35930 = float3(0.0, -1.0, 0.0);
                                    _35925 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _35926;
                                    float3 _35931;
                                    if (_35920 == 1)
                                    {
                                        _35931 = float3(0.0, -1.0, 0.0);
                                        _35926 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _35927;
                                        float3 _35932;
                                        if (_35920 == 2)
                                        {
                                            _35932 = float3(0.0, 0.0, 1.0);
                                            _35927 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6959 = _35920 == 3;
                                            float3 _35928;
                                            if (_6959)
                                            {
                                                _35928 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _35928 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35920 == 4));
                                            }
                                            _35932 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6959));
                                            _35927 = _35928;
                                        }
                                        _35931 = _35932;
                                        _35926 = _35927;
                                    }
                                    _35930 = _35931;
                                    _35925 = _35926;
                                }
                                float2 _6729 = float2(0.5) / _6660;
                                float2 _6732 = _6667 + _6729;
                                float2 _6738 = (_6667 + float2(0.03125)) - _6729;
                                float _6745 = _6463 * fast::clamp(1.0 - (_4896 * 0.00048828125), 0.0, 1.0);
                                int _35935;
                                if (_6745 > 0.300000011920928955078125)
                                {
                                    _35935 = 1;
                                }
                                else
                                {
                                    _35935 = (_6745 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6758 = max(1, (_366._m18 / _35935));
                                float _35937;
                                _35937 = 0.0;
                                float _6832;
                                for (int _35936 = 0; _35936 < _6758; _35937 = _6832, _35936++)
                                {
                                    float3 _6804 = _6711 + (((_35925 * ((_5844 * _3347[_35936].x) - (_5842 * _3347[_35936].y))) - (_35930 * ((_5842 * _3347[_35936].x) + (_5844 * _3347[_35936].y)))) * _6689);
                                    float3 _6976 = abs(_6804);
                                    float _6978 = _6976.x;
                                    float _6980 = _6976.y;
                                    bool _6981 = _6978 >= _6980;
                                    bool _6989;
                                    if (_6981)
                                    {
                                        _6989 = _6978 >= _6976.z;
                                    }
                                    else
                                    {
                                        _6989 = _6981;
                                    }
                                    float _35938;
                                    float _35943;
                                    float _35948;
                                    int _35953;
                                    if (_6989)
                                    {
                                        bool _6995 = _6804.x > 0.0;
                                        float _35939;
                                        if (_6995)
                                        {
                                            _35939 = -_6804.z;
                                        }
                                        else
                                        {
                                            _35939 = _6804.z;
                                        }
                                        _35953 = _6995 ? 0 : 1;
                                        _35948 = _6978;
                                        _35943 = -_6804.y;
                                        _35938 = _35939;
                                    }
                                    else
                                    {
                                        bool _7015 = _6980 >= _6978;
                                        bool _7023;
                                        if (_7015)
                                        {
                                            _7023 = _6980 >= _6976.z;
                                        }
                                        else
                                        {
                                            _7023 = _7015;
                                        }
                                        float _35940;
                                        float _35945;
                                        float _35950;
                                        int _35955;
                                        if (_7023)
                                        {
                                            bool _7029 = _6804.y > 0.0;
                                            float _35946;
                                            if (_7029)
                                            {
                                                _35946 = _6804.z;
                                            }
                                            else
                                            {
                                                _35946 = -_6804.z;
                                            }
                                            _35955 = _7029 ? 2 : 3;
                                            _35950 = _6980;
                                            _35945 = _35946;
                                            _35940 = _6804.x;
                                        }
                                        else
                                        {
                                            bool _7047 = _6804.z > 0.0;
                                            float _35942;
                                            if (_7047)
                                            {
                                                _35942 = _6804.x;
                                            }
                                            else
                                            {
                                                _35942 = -_6804.x;
                                            }
                                            _35955 = _7047 ? 4 : 5;
                                            _35950 = _6976.z;
                                            _35945 = -_6804.y;
                                            _35940 = _35942;
                                        }
                                        _35953 = _35955;
                                        _35948 = _35950;
                                        _35943 = _35945;
                                        _35938 = _35940;
                                    }
                                    float2 _7072 = (float2(_35938, _35943) / float2(2.0 * _35948)) + float2(0.5);
                                    _7072.y = 1.0 - _7072.y;
                                    float3 _6828 = float3(fast::clamp(_6667 + (_7072 * float2(0.03125)), _6732, _6738), _6717);
                                    float _35958;
                                    do
                                    {
                                        if (_35953 == 0)
                                        {
                                            _35958 = _3082.sample_compare(_3082Smplr, _6828.xy, _6717);
                                            break;
                                        }
                                        else
                                        {
                                            if (_35953 == 1)
                                            {
                                                _35958 = _3093.sample_compare(_3093Smplr, _6828.xy, _6717);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35953 == 2)
                                                {
                                                    _35958 = _3104.sample_compare(_3104Smplr, _6828.xy, _6717);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35953 == 3)
                                                    {
                                                        _35958 = _3115.sample_compare(_3115Smplr, _6828.xy, _6717);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35953 == 4)
                                                        {
                                                            _35958 = _3126.sample_compare(_3126Smplr, _6828.xy, _6717);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _35958 = _3133.sample_compare(_3133Smplr, _6828.xy, _6717);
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
                                    _6832 = _35937 + _35958;
                                }
                                _35975 = _35937 / float(_6758);
                                break;
                            } while(false);
                            if (_35975 <= 0.0)
                            {
                                _36102 = _35335;
                                _36101 = _35332;
                                break;
                            }
                            bool _6525 = !_6488;
                            bool _6531;
                            if (_6525)
                            {
                                _6531 = _366._m19 != 0;
                            }
                            else
                            {
                                _6531 = _6525;
                            }
                            float _36088;
                            if (_6531)
                            {
                                float _36055;
                                do
                                {
                                    float3 _7166 = fast::normalize(float3(dot(_6477, _4639._m4), dot(_6477, _4639._m5), dot(_6477, _4639._m3)));
                                    float2 _7179 = ((_7166.xy / float2(fast::max(_7166.z, 0.100000001490116119384765625))) * _5451) * _5451;
                                    float _7185 = length(_7179) / exp2(_4901.y);
                                    float _7287 = fast::clamp((_7185 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7287 <= 0.0)
                                    {
                                        _36055 = 1.0;
                                        break;
                                    }
                                    float3 _7294 = float3(_34205, 1.0);
                                    float4 _7296 = _1015.sample(_1015Smplr, _7294.xy, uint(rint(_7294.z)), level(_4901.y));
                                    float _7297 = _7296.w;
                                    float _7198 = 1.0 - _7297;
                                    float _7201 = _7287 * _7198;
                                    float _7218 = fast::clamp(ceil(((_7185 * _7201) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                    float3 _7235 = float3((_7179 * _7201) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _7198) / float3(_7218);
                                    float _36050;
                                    float3 _36053;
                                    _36053 = float3(_34205, _7297);
                                    _36050 = 0.0;
                                    int _36049 = 0;
                                    for (;;)
                                    {
                                        bool _7247 = _36049 < int(_7218);
                                        bool _7253;
                                        if (_7247)
                                        {
                                            _7253 = (_36050 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7253 = _7247;
                                        }
                                        if (_7253)
                                        {
                                            float3 _7257 = _36053 + _7235;
                                            float3 _7304 = float3(_7257.xy, 1.0);
                                            _36053 = _7257;
                                            _36050 = fast::max(_36050, _1015.sample(_1015Smplr, _7304.xy, uint(rint(_7304.z)), level(_4901.y)).w - _7257.z);
                                            _36049++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36055 = fast::clamp(1.0 - (_36050 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6538 = _35975 * _36055;
                                if (_6538 <= 0.0)
                                {
                                    _36102 = _35335;
                                    _36101 = _35332;
                                    break;
                                }
                                _36088 = _6538;
                            }
                            else
                            {
                                _36088 = _35975;
                            }
                            _36102 = _35335 + ((_6597 * _35917) * _36088);
                            _36101 = _35332 + (((_6597 * _36088) * _30584.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6477 + _4892), _35317)), _35316.w));
                            break;
                        } while(false);
                    }
                    _35334 = _35335;
                    _35331 = _35332;
                }
                else
                {
                    _35334 = float3(0.0);
                    _35331 = float3(0.0);
                }
                float3 _35330;
                float3 _35333;
                _35333 = _35334;
                _35330 = _35331;
                spvUnsafeArray<uint4, 4> _6125;
                float3 _36322;
                float3 _36323;
                for (int _35321 = 0; _35321 < _3928._m0; _35333 = _36323, _35330 = _36322, _35321++)
                {
                    _6125[0] = _3935._m1[0u];
                    _6125[1] = _3935._m1[1u];
                    _6125[2] = _3935._m1[2u];
                    _6125[3] = _3935._m1[3u];
                    if ((_6125[_35321 >> 7][(_35321 >> 5) & 3] & (1u << uint(_35321 & 31))) != 0u)
                    {
                        float3 _35884;
                        float3 _35885;
                        do
                        {
                            float3 _7380 = _3928._m1[_35321]._m0.xyz - _4639._m0;
                            float _7389 = fast::clamp(1.0 - (length(_7380) / _3928._m1[_35321]._m0.w), 0.0, 1.0);
                            if (_7389 <= 0.0)
                            {
                                _35885 = _35333;
                                _35884 = _35330;
                                break;
                            }
                            float3 _7403 = fast::normalize(_366._m2 * float4(_7380, 0.0)).xyz;
                            bool _7414 = _1039._m14 != 0;
                            float _7418 = dot(_7403, _35317);
                            float _35700;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _7414)
                            {
                                _35700 = abs(_7418);
                            }
                            else
                            {
                                _35700 = fast::max(0.0, _7418);
                            }
                            if ((_7389 * _35700) <= 0.0)
                            {
                                _35885 = _35333;
                                _35884 = _35330;
                                break;
                            }
                            float3 _7510 = (_3928._m1[_35321]._m1.xyz * _3928._m1[_35321]._m1.w) * _366._m13;
                            float3 _7523 = powr(fast::max(mix(float3(dot(_7510, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7510, float3(_366._m14)) * _7389, float3(0.0)), float3(2.2000000476837158203125));
                            float _35758;
                            do
                            {
                                if (_3928._m1[_35321]._m2.x < 0.0)
                                {
                                    _35758 = 1.0;
                                    break;
                                }
                                float2 _7586 = float2(int2(_3082.get_width(), _3082.get_height()));
                                float2 _7593 = _3928._m1[_35321]._m2 / _7586;
                                float3 _7603 = _4639._m0 - _3928._m1[_35321]._m0.xyz;
                                float _7615 = ((_3928._m1[_35321]._m0.w * 3.0) * (length(_7603) / _3928._m1[_35321]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7637 = (_4639._m0 + ((_4639._m1 * _7615) * (1.0 - fast::max(dot(_4639._m1, fast::normalize(-_7603)), 0.0)))) - _3928._m1[_35321]._m0.xyz;
                                float _7643 = length(_7637) / _3928._m1[_35321]._m0.w;
                                float3 _7774 = abs(_7637);
                                float _7776 = _7774.x;
                                float _7778 = _7774.y;
                                bool _7779 = _7776 >= _7778;
                                bool _7787;
                                if (_7779)
                                {
                                    _7787 = _7776 >= _7774.z;
                                }
                                else
                                {
                                    _7787 = _7779;
                                }
                                int _35703;
                                if (_7787)
                                {
                                    _35703 = (_7637.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7813 = _7778 >= _7776;
                                    bool _7821;
                                    if (_7813)
                                    {
                                        _7821 = _7778 >= _7774.z;
                                    }
                                    else
                                    {
                                        _7821 = _7813;
                                    }
                                    int _35705;
                                    if (_7821)
                                    {
                                        _35705 = (_7637.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _35705 = (_7637.z > 0.0) ? 4 : 5;
                                    }
                                    _35703 = _35705;
                                }
                                float3 _35708;
                                float3 _35713;
                                if (_35703 == 0)
                                {
                                    _35713 = float3(0.0, -1.0, 0.0);
                                    _35708 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _35709;
                                    float3 _35714;
                                    if (_35703 == 1)
                                    {
                                        _35714 = float3(0.0, -1.0, 0.0);
                                        _35709 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _35710;
                                        float3 _35715;
                                        if (_35703 == 2)
                                        {
                                            _35715 = float3(0.0, 0.0, 1.0);
                                            _35710 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7885 = _35703 == 3;
                                            float3 _35711;
                                            if (_7885)
                                            {
                                                _35711 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _35711 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35703 == 4));
                                            }
                                            _35715 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7885));
                                            _35710 = _35711;
                                        }
                                        _35714 = _35715;
                                        _35709 = _35710;
                                    }
                                    _35713 = _35714;
                                    _35708 = _35709;
                                }
                                float2 _7655 = float2(0.5) / _7586;
                                float2 _7658 = _7593 + _7655;
                                float2 _7664 = (_7593 + float2(0.03125)) - _7655;
                                float _7671 = _7389 * fast::clamp(1.0 - (_4896 * 0.00048828125), 0.0, 1.0);
                                int _35718;
                                if (_7671 > 0.300000011920928955078125)
                                {
                                    _35718 = 1;
                                }
                                else
                                {
                                    _35718 = (_7671 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7684 = max(1, (_366._m18 / _35718));
                                float _35720;
                                _35720 = 0.0;
                                float _7758;
                                for (int _35719 = 0; _35719 < _7684; _35720 = _7758, _35719++)
                                {
                                    float3 _7730 = _7637 + (((_35708 * ((_5844 * _3347[_35719].x) - (_5842 * _3347[_35719].y))) - (_35713 * ((_5842 * _3347[_35719].x) + (_5844 * _3347[_35719].y)))) * _7615);
                                    float3 _7902 = abs(_7730);
                                    float _7904 = _7902.x;
                                    float _7906 = _7902.y;
                                    bool _7907 = _7904 >= _7906;
                                    bool _7915;
                                    if (_7907)
                                    {
                                        _7915 = _7904 >= _7902.z;
                                    }
                                    else
                                    {
                                        _7915 = _7907;
                                    }
                                    float _35721;
                                    float _35726;
                                    float _35731;
                                    int _35736;
                                    if (_7915)
                                    {
                                        bool _7921 = _7730.x > 0.0;
                                        float _35722;
                                        if (_7921)
                                        {
                                            _35722 = -_7730.z;
                                        }
                                        else
                                        {
                                            _35722 = _7730.z;
                                        }
                                        _35736 = _7921 ? 0 : 1;
                                        _35731 = _7904;
                                        _35726 = -_7730.y;
                                        _35721 = _35722;
                                    }
                                    else
                                    {
                                        bool _7941 = _7906 >= _7904;
                                        bool _7949;
                                        if (_7941)
                                        {
                                            _7949 = _7906 >= _7902.z;
                                        }
                                        else
                                        {
                                            _7949 = _7941;
                                        }
                                        float _35723;
                                        float _35728;
                                        float _35733;
                                        int _35738;
                                        if (_7949)
                                        {
                                            bool _7955 = _7730.y > 0.0;
                                            float _35729;
                                            if (_7955)
                                            {
                                                _35729 = _7730.z;
                                            }
                                            else
                                            {
                                                _35729 = -_7730.z;
                                            }
                                            _35738 = _7955 ? 2 : 3;
                                            _35733 = _7906;
                                            _35728 = _35729;
                                            _35723 = _7730.x;
                                        }
                                        else
                                        {
                                            bool _7973 = _7730.z > 0.0;
                                            float _35725;
                                            if (_7973)
                                            {
                                                _35725 = _7730.x;
                                            }
                                            else
                                            {
                                                _35725 = -_7730.x;
                                            }
                                            _35738 = _7973 ? 4 : 5;
                                            _35733 = _7902.z;
                                            _35728 = -_7730.y;
                                            _35723 = _35725;
                                        }
                                        _35736 = _35738;
                                        _35731 = _35733;
                                        _35726 = _35728;
                                        _35721 = _35723;
                                    }
                                    float2 _7998 = (float2(_35721, _35726) / float2(2.0 * _35731)) + float2(0.5);
                                    _7998.y = 1.0 - _7998.y;
                                    float3 _7754 = float3(fast::clamp(_7593 + (_7998 * float2(0.03125)), _7658, _7664), _7643);
                                    float _35741;
                                    do
                                    {
                                        if (_35736 == 0)
                                        {
                                            _35741 = _3082.sample_compare(_3082Smplr, _7754.xy, _7643);
                                            break;
                                        }
                                        else
                                        {
                                            if (_35736 == 1)
                                            {
                                                _35741 = _3093.sample_compare(_3093Smplr, _7754.xy, _7643);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35736 == 2)
                                                {
                                                    _35741 = _3104.sample_compare(_3104Smplr, _7754.xy, _7643);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35736 == 3)
                                                    {
                                                        _35741 = _3115.sample_compare(_3115Smplr, _7754.xy, _7643);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35736 == 4)
                                                        {
                                                            _35741 = _3126.sample_compare(_3126Smplr, _7754.xy, _7643);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _35741 = _3133.sample_compare(_3133Smplr, _7754.xy, _7643);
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
                                    _7758 = _35720 + _35741;
                                }
                                _35758 = _35720 / float(_7684);
                                break;
                            } while(false);
                            if (_35758 <= 0.0)
                            {
                                _35885 = _35333;
                                _35884 = _35330;
                                break;
                            }
                            bool _7451 = !_7414;
                            bool _7457;
                            if (_7451)
                            {
                                _7457 = _366._m19 != 0;
                            }
                            else
                            {
                                _7457 = _7451;
                            }
                            float _35871;
                            if (_7457)
                            {
                                float _35838;
                                do
                                {
                                    float3 _8092 = fast::normalize(float3(dot(_7403, _4639._m4), dot(_7403, _4639._m5), dot(_7403, _4639._m3)));
                                    float2 _8105 = ((_8092.xy / float2(fast::max(_8092.z, 0.100000001490116119384765625))) * _5451) * _5451;
                                    float _8111 = length(_8105) / exp2(_4901.y);
                                    float _8213 = fast::clamp((_8111 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8213 <= 0.0)
                                    {
                                        _35838 = 1.0;
                                        break;
                                    }
                                    float3 _8220 = float3(_34205, 1.0);
                                    float4 _8222 = _1015.sample(_1015Smplr, _8220.xy, uint(rint(_8220.z)), level(_4901.y));
                                    float _8223 = _8222.w;
                                    float _8124 = 1.0 - _8223;
                                    float _8127 = _8213 * _8124;
                                    float _8144 = fast::clamp(ceil(((_8111 * _8127) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                    float3 _8161 = float3((_8105 * _8127) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _8124) / float3(_8144);
                                    float _35833;
                                    float3 _35836;
                                    _35836 = float3(_34205, _8223);
                                    _35833 = 0.0;
                                    int _35832 = 0;
                                    for (;;)
                                    {
                                        bool _8173 = _35832 < int(_8144);
                                        bool _8179;
                                        if (_8173)
                                        {
                                            _8179 = (_35833 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8179 = _8173;
                                        }
                                        if (_8179)
                                        {
                                            float3 _8183 = _35836 + _8161;
                                            float3 _8230 = float3(_8183.xy, 1.0);
                                            _35836 = _8183;
                                            _35833 = fast::max(_35833, _1015.sample(_1015Smplr, _8230.xy, uint(rint(_8230.z)), level(_4901.y)).w - _8183.z);
                                            _35832++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _35838 = fast::clamp(1.0 - (_35833 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7464 = _35758 * _35838;
                                if (_7464 <= 0.0)
                                {
                                    _35885 = _35333;
                                    _35884 = _35330;
                                    break;
                                }
                                _35871 = _7464;
                            }
                            else
                            {
                                _35871 = _35758;
                            }
                            _35885 = _35333 + ((_7523 * _35700) * _35871);
                            _35884 = _35330 + (((_7523 * _35871) * _30584.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7403 + _4892), _35317)), _35316.w));
                            break;
                        } while(false);
                        _36323 = _35885;
                        _36322 = _35884;
                    }
                    else
                    {
                        _36323 = _35333;
                        _36322 = _35330;
                    }
                }
                float3 _35384;
                do
                {
                    float4 _8353 = _1436.sample(_1436Smplr, _4639._m7);
                    float3 _8361 = ((_8353.xyz * 2.0) - float3(1.0)) * _366._m15;
                    float _8279 = length(_8361);
                    if (_8279 == 0.0)
                    {
                        _35384 = _35333;
                        break;
                    }
                    float _8305 = _8279 * ((dot(_4639._m3, fast::normalize(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz) * _8361)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8305 == 0.0)
                    {
                        _35384 = _35333;
                        break;
                    }
                    float3 _8321 = (_4639._m0 * 0.0500000007450580596923828125) + float3(float(_366._m11) * 0.0005000000237487256526947021484375);
                    float3 _8376 = floor(_8321);
                    float3 _8379 = _8321 - _8376;
                    float3 _8387 = (_8379 * _8379) * (float3(3.0) - (_8379 * 2.0));
                    float3 _8461 = fract(_8376 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8470 = _8461 + float3(dot(_8461, _8461.yxz + float3(19.1900005340576171875)));
                    float _8472 = _8470.x;
                    float _8474 = _8470.y;
                    float _8477 = _8470.z;
                    float3 _8504 = fract((_8376 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8513 = _8504 + float3(dot(_8504, _8504.yxz + float3(19.1900005340576171875)));
                    float _8515 = _8513.x;
                    float _8517 = _8513.y;
                    float _8520 = _8513.z;
                    float _8401 = _8387.x;
                    float3 _8547 = fract((_8376 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8556 = _8547 + float3(dot(_8547, _8547.yxz + float3(19.1900005340576171875)));
                    float _8558 = _8556.x;
                    float _8560 = _8556.y;
                    float _8563 = _8556.z;
                    float3 _8590 = fract((_8376 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8599 = _8590 + float3(dot(_8590, _8590.yxz + float3(19.1900005340576171875)));
                    float _8601 = _8599.x;
                    float _8603 = _8599.y;
                    float _8606 = _8599.z;
                    float _8419 = _8387.z;
                    float3 _8633 = fract((_8376 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8642 = _8633 + float3(dot(_8633, _8633.yxz + float3(19.1900005340576171875)));
                    float _8644 = _8642.x;
                    float _8646 = _8642.y;
                    float _8649 = _8642.z;
                    float3 _8676 = fract((_8376 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8685 = _8676 + float3(dot(_8676, _8676.yxz + float3(19.1900005340576171875)));
                    float _8687 = _8685.x;
                    float _8689 = _8685.y;
                    float _8692 = _8685.z;
                    float3 _8719 = fract((_8376 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8728 = _8719 + float3(dot(_8719, _8719.yxz + float3(19.1900005340576171875)));
                    float _8730 = _8728.x;
                    float _8732 = _8728.y;
                    float _8735 = _8728.z;
                    float3 _8762 = fract((_8376 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8771 = _8762 + float3(dot(_8762, _8762.yxz + float3(19.1900005340576171875)));
                    float _8773 = _8771.x;
                    float _8775 = _8771.y;
                    float _8778 = _8771.z;
                    float _8456 = mix(mix(mix(dot(_8379, float3(-1.0) + (fract(float3((_8472 + _8474) * _8477, (_8472 + _8477) * _8474, (_8474 + _8477) * _8472)) * 2.0)), dot(_8379 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8515 + _8517) * _8520, (_8515 + _8520) * _8517, (_8517 + _8520) * _8515)) * 2.0)), _8401), mix(dot(_8379 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8558 + _8560) * _8563, (_8558 + _8563) * _8560, (_8560 + _8563) * _8558)) * 2.0)), dot(_8379 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8601 + _8603) * _8606, (_8601 + _8606) * _8603, (_8603 + _8606) * _8601)) * 2.0)), _8401), _8419), mix(mix(dot(_8379 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8644 + _8646) * _8649, (_8644 + _8649) * _8646, (_8646 + _8649) * _8644)) * 2.0)), dot(_8379 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8687 + _8689) * _8692, (_8687 + _8692) * _8689, (_8689 + _8692) * _8687)) * 2.0)), _8401), mix(dot(_8379 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8730 + _8732) * _8735, (_8730 + _8735) * _8732, (_8732 + _8735) * _8730)) * 2.0)), dot(_8379 - float3(1.0), float3(-1.0) + (fract(float3((_8773 + _8775) * _8778, (_8773 + _8778) * _8775, (_8775 + _8778) * _8773)) * 2.0)), _8401), _8419), _8387.y);
                    _35384 = _35333 + fast::max(float3(0.0), ((_6281 + _35333) * _8305) * fast::clamp(powr(1.019999980926513671875 - abs(_8456), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8828 = (_1039._m7 & 112) != int(0u);
                bool _8832 = (_1039._m7 & 8) != int(0u);
                bool _8835 = _1039._m14 != 0;
                float _8973 = 1.0 - fast::clamp(_5828 * 0.001953125, 0.0, 1.0);
                float3 _35386;
                float3 _35387;
                _35387 = _35384;
                _35386 = _35330;
                float3 _36336;
                float3 _36337;
                float _36500;
                float _35575;
                for (int _35385 = 0; _35385 < _366._m27; _35575 = _36500, _35387 = _36337, _35386 = _36336, _35385++)
                {
                    float3 _8857 = fast::normalize(_366._m2 * float4(_366._m29[_35385]._m0.xyz, 0.0)).xyz;
                    float _8861 = dot(_8857, _35317);
                    float _35543;
                    if ((_8828 || _8832) || _8835)
                    {
                        _35543 = abs(_8861);
                    }
                    else
                    {
                        _35543 = fast::max(0.0, _8861);
                    }
                    if (_35543 <= 0.0)
                    {
                        _36500 = _35575;
                        _36337 = _35387;
                        _36336 = _35386;
                        continue;
                    }
                    float _35592;
                    if (_366._m29[_35385]._m5 > 0.0)
                    {
                        float _9017 = mix(1.0, _2526.sample(_2526Smplr, (((_4639._m0.xy + (_366._m41.xy * (_366._m41.z - _4639._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_35385]._m5 * fast::clamp(1.0 - ((_4639._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                        if (_9017 <= 0.0)
                        {
                            _36500 = _35575;
                            _36337 = _35387;
                            _36336 = _35386;
                            continue;
                        }
                        _35592 = _9017;
                    }
                    else
                    {
                        _35592 = 1.0;
                    }
                    float _35570;
                    do
                    {
                        if (_366._m29[_35385]._m3 == 0)
                        {
                            _35570 = 1.0;
                            break;
                        }
                        float2 _9069 = float2(1.0) / float2(int3(_2642.get_width(), _2642.get_height(), _2642.get_array_size()).xy);
                        bool _35562;
                        float _35571;
                        int _35546 = 0;
                        for (;;)
                        {
                            if (_35546 < _366._m29[_35385]._m3)
                            {
                                int _9152 = _35546 / 4;
                                int _9154 = spvSMod(_35546, 4);
                                float4 _9170 = _366._m29[_35385]._m7[_35546] * float4(_4639._m0 + (_6227 * _366._m29[_35385]._m2[_9152][_9154]), 1.0);
                                float _9173 = _9170.x * 0.5;
                                float _9174 = _9173 + 0.5;
                                float _9177 = _9170.y * 0.5;
                                float _9178 = 0.5 - _9177;
                                float _9180 = _9170.z;
                                float3 _9181 = float3(_9174, _9178, _9180);
                                float _9197 = _9069.x * 2.0;
                                float _9198 = fast::min(fast::min(_9174, _9178), fast::min(0.5 - _9173, _9177 + 0.5)) - _9197;
                                if ((isunordered(_9198, 0.0) || _9198 < 0.0))
                                {
                                    _35546++;
                                    continue;
                                }
                                float _9246 = float(_366._m29[_35385]._m4 + _35546);
                                int _35547;
                                float _35548;
                                _35548 = 0.0;
                                _35547 = -1;
                                float _35569;
                                for (; _35547 <= 1; _35548 = _35569, _35547++)
                                {
                                    _35569 = _35548;
                                    for (int _35567 = -1; _35567 <= 1; )
                                    {
                                        float4 _9273 = float4(_9181.xy + (float2(float(_35547), float(_35567)) * _9069), _9246, _9180);
                                        _35569 += _2642.sample_compare(_2642Smplr, _9273.xy, uint(rint(_9273.z)), _9180);
                                        _35567++;
                                        continue;
                                    }
                                }
                                float _9287 = _35548 * 0.111111111938953399658203125;
                                int _9218 = _35546 + 1;
                                bool _9224 = _366._m29[_35385]._m6 > 0.0;
                                float _35549;
                                if ((_9218 == _366._m29[_35385]._m3) && _9224)
                                {
                                    _35549 = mix(1.0, _9287, fast::clamp(_9198 / _366._m29[_35385]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _35549 = _9287;
                                }
                                float _9094 = _9198 * 10.0;
                                bool _9096 = _9094 < 1.0;
                                bool _9103;
                                if (_9096)
                                {
                                    _9103 = _9218 < _366._m29[_35385]._m3;
                                }
                                else
                                {
                                    _9103 = _9096;
                                }
                                float _35559;
                                if (_9103)
                                {
                                    float4 _9312 = _366._m29[_35385]._m7[_9218] * float4(_4639._m0 + (_6227 * _366._m29[_35385]._m2[_9218 / 4][spvSMod(_9218, 4)]), 1.0);
                                    float _9315 = _9312.x * 0.5;
                                    float _9316 = _9315 + 0.5;
                                    float _9319 = _9312.y * 0.5;
                                    float _9320 = 0.5 - _9319;
                                    float _9322 = _9312.z;
                                    float3 _9323 = float3(_9316, _9320, _9322);
                                    float _9340 = fast::min(fast::min(_9316, _9320), fast::min(0.5 - _9315, _9319 + 0.5)) - _9197;
                                    float _35560;
                                    if (_9340 >= 0.0)
                                    {
                                        float _9388 = float(_366._m29[_35385]._m4 + _9218);
                                        int _35554;
                                        float _35555;
                                        _35555 = 0.0;
                                        _35554 = -1;
                                        float _35566;
                                        for (; _35554 <= 1; _35555 = _35566, _35554++)
                                        {
                                            _35566 = _35555;
                                            for (int _35564 = -1; _35564 <= 1; )
                                            {
                                                float4 _9415 = float4(_9323.xy + (float2(float(_35554), float(_35564)) * _9069), _9388, _9322);
                                                _35566 += _2642.sample_compare(_2642Smplr, _9415.xy, uint(rint(_9415.z)), _9322);
                                                _35564++;
                                                continue;
                                            }
                                        }
                                        float _9429 = _35555 * 0.111111111938953399658203125;
                                        float _35556;
                                        if (((_35546 + 2) == _366._m29[_35385]._m3) && _9224)
                                        {
                                            _35556 = mix(1.0, _9429, fast::clamp(_9340 / _366._m29[_35385]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _35556 = _9429;
                                        }
                                        _35560 = mix(_35556, _35549, _9094);
                                    }
                                    else
                                    {
                                        float _35561;
                                        if (_9224)
                                        {
                                            _35561 = mix(1.0, _35549, _9094);
                                        }
                                        else
                                        {
                                            _35561 = _35549;
                                        }
                                        _35560 = _35561;
                                    }
                                    _35559 = _35560;
                                }
                                else
                                {
                                    _35559 = _35549;
                                }
                                _35571 = _35559;
                                _35562 = true;
                                break;
                            }
                            else
                            {
                                _35571 = _35575;
                                _35562 = false;
                                break;
                            }
                        }
                        if (_35562)
                        {
                            _35570 = _35571;
                            break;
                        }
                        _35570 = 1.0;
                        break;
                    } while(false);
                    float _8903 = _35592 * _35570;
                    if (_8903 <= 0.0)
                    {
                        _36500 = _35570;
                        _36337 = _35387;
                        _36336 = _35386;
                        continue;
                    }
                    bool _8909 = !_8835;
                    bool _8915;
                    if (_8909)
                    {
                        _8915 = _366._m19 != 0;
                    }
                    else
                    {
                        _8915 = _8909;
                    }
                    bool _8921;
                    if (_8915)
                    {
                        _8921 = _5451 != 0.0;
                    }
                    else
                    {
                        _8921 = _8915;
                    }
                    float _35690;
                    if (_8921 && (_8973 > 0.0))
                    {
                        float _35645;
                        do
                        {
                            float3 _9467 = fast::normalize(float3(dot(_8857, _4639._m4), dot(_8857, _4639._m5), dot(_8857, _4639._m3)));
                            float2 _9480 = ((_9467.xy / float2(fast::max(_9467.z, 0.100000001490116119384765625))) * _5451) * _5451;
                            float _9486 = length(_9480) / exp2(_4901.y);
                            float _9588 = fast::clamp((_9486 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9588 <= 0.0)
                            {
                                _35645 = 1.0;
                                break;
                            }
                            float3 _9595 = float3(_34205, 1.0);
                            float4 _9597 = _1015.sample(_1015Smplr, _9595.xy, uint(rint(_9595.z)), level(_4901.y));
                            float _9598 = _9597.w;
                            float _9499 = 1.0 - _9598;
                            float _9502 = _9588 * _9499;
                            float _9519 = fast::clamp(ceil(((_9486 * _9502) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                            float3 _9536 = float3((_9480 * _9502) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _9499) / float3(_9519);
                            float _35640;
                            float3 _35643;
                            _35643 = float3(_34205, _9598);
                            _35640 = 0.0;
                            int _35639 = 0;
                            for (;;)
                            {
                                bool _9548 = _35639 < int(_9519);
                                bool _9554;
                                if (_9548)
                                {
                                    _9554 = (_35640 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9554 = _9548;
                                }
                                if (_9554)
                                {
                                    float3 _9558 = _35643 + _9536;
                                    float3 _9605 = float3(_9558.xy, 1.0);
                                    _35643 = _9558;
                                    _35640 = fast::max(_35640, _1015.sample(_1015Smplr, _9605.xy, uint(rint(_9605.z)), level(_4901.y)).w - _9558.z);
                                    _35639++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _35645 = fast::clamp(1.0 - (_35640 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8933 = _8903 * mix(1.0, _35645, _8973);
                        if (_8933 <= 0.0)
                        {
                            _36500 = _35570;
                            _36337 = _35387;
                            _36336 = _35386;
                            continue;
                        }
                        _35690 = _8933;
                    }
                    else
                    {
                        _35690 = _8903;
                    }
                    float3 _9628 = (_366._m29[_35385]._m1.xyz * _366._m29[_35385]._m1.w) * _366._m13;
                    float3 _9641 = powr(fast::max(mix(float3(dot(_9628, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9628, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _36500 = _35570;
                    _36337 = _35387 + ((_9641 * _35543) * _35690);
                    _36336 = _35386 + (((_9641 * _35690) * _30584.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8857 + _4892), _35317)), _35316.w));
                }
                _35394 = _35386;
                _35389 = _35387;
                _35388 = _6281;
            }
            else
            {
                _35394 = float3(0.0);
                _35389 = float3(0.0);
                _35388 = float3(0.0);
            }
            float3 _35403;
            float3 _35404;
            float3 _35405;
            if (_5830 > 0.0)
            {
                float3 _5868 = float3(_5830);
                bool _9693;
                if (_4831)
                {
                    _9693 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _9693 = _4831;
                }
                float3 _9696 = fast::normalize(_4639._m1);
                float3 _35391;
                _35391 = float3(0.0);
                float3 _36338;
                for (int _35390 = 0; _35390 < _366._m27; _35391 = _36338, _35390++)
                {
                    float _9709 = dot(_366._m29[_35390]._m0.xyz, _9696);
                    float _35521;
                    if (_9693)
                    {
                        _35521 = fast::max(0.0, _9709);
                    }
                    else
                    {
                        _35521 = abs(_9709);
                    }
                    if (_35521 <= 0.0)
                    {
                        _36338 = _35391;
                        continue;
                    }
                    float _35523;
                    if (_366._m29[_35390]._m5 > 0.0)
                    {
                        _35523 = mix(1.0, _2526.sample(_2526Smplr, (((_4639._m0.xy + (_366._m41.xy * (_366._m41.z - _4639._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_35390]._m5 * fast::clamp(1.0 - ((_4639._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _35523 = 1.0;
                    }
                    float _35536;
                    if (_35523 > 0.0)
                    {
                        float _35526;
                        do
                        {
                            int _9825 = _366._m29[_35390]._m3 - 1;
                            if (_9825 < 0)
                            {
                                _35526 = 1.0;
                                break;
                            }
                            float4 _9906 = _366._m29[_35390]._m7[_9825] * float4(_4639._m0 + (_9696 * _366._m29[_35390]._m2[_9825 / 4][spvSMod(_9825, 4)]), 1.0);
                            float _9909 = _9906.x * 0.5;
                            float _9910 = _9909 + 0.5;
                            float _9913 = _9906.y * 0.5;
                            float _9914 = 0.5 - _9913;
                            float _9916 = _9906.z;
                            float _9934 = fast::min(fast::min(_9910, _9914), fast::min(0.5 - _9909, _9913 + 0.5)) - ((float2(1.0) / float2(int3(_2642.get_width(), _2642.get_height(), _2642.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9934, 0.0) || _9934 < 0.0))
                            {
                                _35526 = 1.0;
                                break;
                            }
                            float4 _9861 = float4(_9910, _9914, float(_366._m29[_35390]._m4 + _9825), _9916);
                            float _9863 = _2642.sample_compare(_2642Smplr, _9861.xy, uint(rint(_9861.z)), _9916);
                            float _35525;
                            if (_366._m29[_35390]._m6 > 0.0)
                            {
                                _35525 = mix(1.0, _9863, fast::clamp(_9934 / _366._m29[_35390]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _35525 = _9863;
                            }
                            _35526 = _35525;
                            break;
                        } while(false);
                        _35536 = _35523 * _35526;
                    }
                    else
                    {
                        _35536 = _35523;
                    }
                    float3 _9956 = (_366._m29[_35390]._m1.xyz * _366._m29[_35390]._m1.w) * _366._m13;
                    _36338 = _35391 + ((powr(fast::max(mix(float3(dot(_9956, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9956, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _35521) * _35536);
                }
                _35405 = mix(_35388, _4639._m9, _5868);
                _35404 = mix(_35389, _4639._m10 + _35391, _5868);
                _35403 = _35394 * (1.0 - _5830);
            }
            else
            {
                _35405 = _35388;
                _35404 = _35389;
                _35403 = _35394;
            }
            float3 _4957 = _35405 + _35404;
            float4 _4959 = out.m_4671;
            float3 _9990 = powr(fast::max((powr(fast::max(_4959.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _4957) + _35403, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_4671.x = _9990.x;
            out.m_4671.y = _9990.y;
            out.m_4671.z = _9990.z;
            float _9998 = _366._m6.w * _366._m34;
            float3 _10072 = transpose(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz)) * _366._m2[3].xyz;
            float3 _10073 = -_10072;
            float _10025 = _10073.z;
            float _10029 = fast::min(_10025, _4639._m0.z);
            float _10033 = fast::max(_10025, _4639._m0.z);
            float _10036 = _10033 - _10029;
            float _35452;
            if (_10036 > 1.0)
            {
                _35452 = ((fast::min(_10033, _366._m35) - fast::min(_10029, _366._m35)) + (_366._m37 * (exp((-fast::max(fast::max(_10029, _366._m35) - _366._m35, 0.0)) / _366._m37) - exp((-fast::max(fast::max(_10033, _366._m35) - _366._m35, 0.0)) / _366._m37)))) / _10036;
            }
            else
            {
                _35452 = exp((-fast::max((0.5 * (_10029 + _10033)) - _366._m35, 0.0)) / _366._m37);
            }
            float _10012 = _9998 * smoothstep(_366._m7.x, fast::max(_366._m7.y, _366._m7.x + 1.0), _4896 * mix(_35452, 1.0, _366._m36));
            float4 _4980 = out.m_4671;
            float3 _4986 = float3(_10012);
            float3 _4987 = mix(_4980.xyz, _366._m6.xyz, _4986);
            out.m_4671.x = _4987.x;
            out.m_4671.y = _4987.y;
            out.m_4671.z = _4987.z;
            float _35457;
            do
            {
                if (_366._m6.w <= 0.0)
                {
                    _35457 = 0.0;
                    break;
                }
                float _35453;
                do
                {
                    if (_366._m28.y <= 0.0)
                    {
                        _35453 = 0.0;
                        break;
                    }
                    _35453 = smoothstep(_366._m28.x, fast::max(_366._m28.y, _366._m28.x + 1.0), distance(_10073, _4639._m0));
                    break;
                } while(false);
                float _35456;
                do
                {
                    if (_366._m7.w <= 0.0)
                    {
                        _35456 = 0.0;
                        break;
                    }
                    float _35455;
                    _35455 = 0.0;
                    for (int _35454 = 0; _35454 < 16; )
                    {
                        float2 _10240 = mix(_10073.xy, _4639._m0.xy, float2((float(_35454) + 0.5) * 0.0625));
                        float2 _10251 = fast::min(_10240 - _366._m8.xy, _366._m8.zw - _10240);
                        _35455 += (1.0 - smoothstep(0.0, _366._m7.w, fast::min(_10251.x, _10251.y)));
                        _35454++;
                        continue;
                    }
                    _35456 = 1.0 - exp(-(((_35455 * 0.375) * distance(_10073.xy, _4639._m0.xy)) / _366._m7.w));
                    break;
                } while(false);
                _35457 = _366._m6.w * fast::max(_35453, _35456);
                break;
            } while(false);
            bool _5000 = _35457 > 0.0;
            if (_5000)
            {
                float4 _5003 = out.m_4671;
                float3 _10291 = fast::normalize(_4639._m0 + _10072);
                float4 _10325 = _938.sample(_938Smplr, float3(-_10291.x, _10291.yz));
                float _10348 = fast::max(dot(_10291, _366._m31.xyz), 0.0);
                float _10352 = 1.0 - abs(_10291.z);
                float _35459;
                do
                {
                    if (_366._m7.z <= 0.0)
                    {
                        _35459 = 0.0;
                        break;
                    }
                    float3 _10407 = fast::normalize(_10291);
                    float _10409 = _10407.z;
                    float _35458;
                    if (_10409 > 0.0)
                    {
                        _35458 = fast::clamp((fast::max(_366._m35 - _10025, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_10025, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_10409 * _366._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _35458 = 1.0;
                    }
                    _35459 = (_9998 * (1.0 - smoothstep(0.0, _366._m7.z, _10409))) * mix(_35458, 1.0, _366._m36);
                    break;
                } while(false);
                float3 _5011 = mix(_5003.xyz, mix((_10325.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_10348 * _10348) * _10348) * _10348) * _10352) * _10352) + (0.5 * powr(_10348, 64.0)))), _366._m6.xyz, float3(fast::max(_35459, _366._m6.w * _366._m30.w))), float3(_35457));
                out.m_4671.x = _5011.x;
                out.m_4671.y = _5011.y;
                out.m_4671.z = _5011.z;
            }
            if (_1039._m31 != 0)
            {
                do
                {
                    float _10508 = (1.0 - _10012) * (1.0 - _35457);
                    for (int _35460 = 0; _35460 < 2; _35460++)
                    {
                        if ((_1039._m31 & (1 << _35460)) == 0)
                        {
                            continue;
                        }
                        float4 _10531 = _4636.sample(_4636Smplr, (_4639._m6 * _1039._m32[_35460].xy));
                        float _35518;
                        if (_1039._m32[_35460].w > 0.0)
                        {
                            _35518 = 1.0 - smoothstep(_1039._m32[_35460].z, _1039._m32[_35460].w, _4896);
                        }
                        else
                        {
                            _35518 = 1.0;
                        }
                        float4 _10557 = out.m_4671;
                        float3 _10559 = _10557.xyz * (float3(1.0) - ((_10531.xyz * _4639._m8.xyz) * (_10508 * _35518)));
                        out.m_4671.x = _10559.x;
                        out.m_4671.y = _10559.y;
                        out.m_4671.z = _10559.z;
                    }
                    if ((_1039._m31 & 4) == 0)
                    {
                        break;
                    }
                    bool _10578 = _1039._m25 > 0.0;
                    bool _10586;
                    if (_10578)
                    {
                        _10586 = _4896 >= _1039._m25;
                    }
                    else
                    {
                        _10586 = _10578;
                    }
                    if (_10586)
                    {
                        break;
                    }
                    float2 _10781 = float2(_4639._m0.x - _1039._m28, _1039._m29 - _4639._m0.y) * _1039._m30;
                    float2 _10785 = fast::clamp(_10781, float2(0.0), float2(1.0));
                    float4 _10788 = _1176.sample(_1176Smplr, _10785);
                    float2 _10790 = _4639._m0.xy * 1.7000000476837158203125;
                    float2 _11339 = fract(_10790);
                    int2 _11342 = int2(floor(_10790));
                    float2 _11350 = (_11339 * _11339) * (float2(3.0) - (_11339 * 2.0));
                    uint2 _11395 = (uint2(_11342) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11397 = _11395.y;
                    uint _11401 = _11395.x + (_11397 * 1664525u);
                    uint2 _36765 = uint2(_11401, _11397 + (_11401 * 1664525u));
                    uint2 _11414 = _36765 ^ (_36765 >> uint2(16u));
                    uint _11416 = _11414.y;
                    uint _11420 = _11414.x + (_11416 * 1664525u);
                    uint2 _36766 = uint2(_11420, _11416 + (_11420 * 1664525u));
                    uint2 _11433 = _36766 ^ (_36766 >> uint2(16u));
                    uint2 _11447 = (uint2(_11342 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11449 = _11447.y;
                    uint _11453 = _11447.x + (_11449 * 1664525u);
                    uint2 _36767 = uint2(_11453, _11449 + (_11453 * 1664525u));
                    uint2 _11466 = _36767 ^ (_36767 >> uint2(16u));
                    uint _11468 = _11466.y;
                    uint _11472 = _11466.x + (_11468 * 1664525u);
                    uint2 _36768 = uint2(_11472, _11468 + (_11472 * 1664525u));
                    uint2 _11485 = _36768 ^ (_36768 >> uint2(16u));
                    uint2 _11499 = (uint2(_11342 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11501 = _11499.y;
                    uint _11505 = _11499.x + (_11501 * 1664525u);
                    uint2 _36769 = uint2(_11505, _11501 + (_11505 * 1664525u));
                    uint2 _11518 = _36769 ^ (_36769 >> uint2(16u));
                    uint _11520 = _11518.y;
                    uint _11524 = _11518.x + (_11520 * 1664525u);
                    uint2 _36770 = uint2(_11524, _11520 + (_11524 * 1664525u));
                    uint2 _11537 = _36770 ^ (_36770 >> uint2(16u));
                    uint2 _11551 = (uint2(_11342 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11553 = _11551.y;
                    uint _11557 = _11551.x + (_11553 * 1664525u);
                    uint2 _36771 = uint2(_11557, _11553 + (_11557 * 1664525u));
                    uint2 _11570 = _36771 ^ (_36771 >> uint2(16u));
                    uint _11572 = _11570.y;
                    uint _11576 = _11570.x + (_11572 * 1664525u);
                    uint2 _36772 = uint2(_11576, _11572 + (_11576 * 1664525u));
                    uint2 _11589 = _36772 ^ (_36772 >> uint2(16u));
                    float _11377 = _11350.x;
                    float2 _10797 = (_4639._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _11609 = fract(_10797);
                    int2 _11612 = int2(floor(_10797));
                    float2 _11620 = (_11609 * _11609) * (float2(3.0) - (_11609 * 2.0));
                    uint2 _11665 = (uint2(_11612) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11667 = _11665.y;
                    uint _11671 = _11665.x + (_11667 * 1664525u);
                    uint2 _36773 = uint2(_11671, _11667 + (_11671 * 1664525u));
                    uint2 _11684 = _36773 ^ (_36773 >> uint2(16u));
                    uint _11686 = _11684.y;
                    uint _11690 = _11684.x + (_11686 * 1664525u);
                    uint2 _36774 = uint2(_11690, _11686 + (_11690 * 1664525u));
                    uint2 _11703 = _36774 ^ (_36774 >> uint2(16u));
                    uint2 _11717 = (uint2(_11612 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11719 = _11717.y;
                    uint _11723 = _11717.x + (_11719 * 1664525u);
                    uint2 _36775 = uint2(_11723, _11719 + (_11723 * 1664525u));
                    uint2 _11736 = _36775 ^ (_36775 >> uint2(16u));
                    uint _11738 = _11736.y;
                    uint _11742 = _11736.x + (_11738 * 1664525u);
                    uint2 _36776 = uint2(_11742, _11738 + (_11742 * 1664525u));
                    uint2 _11755 = _36776 ^ (_36776 >> uint2(16u));
                    uint2 _11769 = (uint2(_11612 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11771 = _11769.y;
                    uint _11775 = _11769.x + (_11771 * 1664525u);
                    uint2 _36777 = uint2(_11775, _11771 + (_11775 * 1664525u));
                    uint2 _11788 = _36777 ^ (_36777 >> uint2(16u));
                    uint _11790 = _11788.y;
                    uint _11794 = _11788.x + (_11790 * 1664525u);
                    uint2 _36778 = uint2(_11794, _11790 + (_11794 * 1664525u));
                    uint2 _11807 = _36778 ^ (_36778 >> uint2(16u));
                    uint2 _11821 = (uint2(_11612 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11823 = _11821.y;
                    uint _11827 = _11821.x + (_11823 * 1664525u);
                    uint2 _36779 = uint2(_11827, _11823 + (_11827 * 1664525u));
                    uint2 _11840 = _36779 ^ (_36779 >> uint2(16u));
                    uint _11842 = _11840.y;
                    uint _11846 = _11840.x + (_11842 * 1664525u);
                    uint2 _36780 = uint2(_11846, _11842 + (_11846 * 1664525u));
                    uint2 _11859 = _36780 ^ (_36780 >> uint2(16u));
                    float _11647 = _11620.x;
                    float _10806 = ((_10788.z * 255.0) - 128.0) * 0.25;
                    float _10809 = _10806 + (((mix(mix(float((_11433.x ^ _11433.y) >> 8u) * 5.9604644775390625e-08, float((_11485.x ^ _11485.y) >> 8u) * 5.9604644775390625e-08, _11377), mix(float((_11537.x ^ _11537.y) >> 8u) * 5.9604644775390625e-08, float((_11589.x ^ _11589.y) >> 8u) * 5.9604644775390625e-08, _11377), _11350.y) - 0.5) * 0.5) + ((mix(mix(float((_11703.x ^ _11703.y) >> 8u) * 5.9604644775390625e-08, float((_11755.x ^ _11755.y) >> 8u) * 5.9604644775390625e-08, _11647), mix(float((_11807.x ^ _11807.y) >> 8u) * 5.9604644775390625e-08, float((_11859.x ^ _11859.y) >> 8u) * 5.9604644775390625e-08, _11647), _11620.y) - 0.5) * 0.89999997615814208984375));
                    float _10812 = fast::max(fwidth(_10809), 0.0199999995529651641845703125);
                    float _10816 = _10788.x * 15.9375;
                    float _10821 = smoothstep(-_10812, _10812, _10809);
                    float2 _10825 = (_4639._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _11879 = fract(_10825);
                    int2 _11882 = int2(floor(_10825));
                    float2 _11890 = (_11879 * _11879) * (float2(3.0) - (_11879 * 2.0));
                    uint2 _11935 = (uint2(_11882) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11937 = _11935.y;
                    uint _11941 = _11935.x + (_11937 * 1664525u);
                    uint2 _36781 = uint2(_11941, _11937 + (_11941 * 1664525u));
                    uint2 _11954 = _36781 ^ (_36781 >> uint2(16u));
                    uint _11956 = _11954.y;
                    uint _11960 = _11954.x + (_11956 * 1664525u);
                    uint2 _36782 = uint2(_11960, _11956 + (_11960 * 1664525u));
                    uint2 _11973 = _36782 ^ (_36782 >> uint2(16u));
                    uint2 _11987 = (uint2(_11882 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11989 = _11987.y;
                    uint _11993 = _11987.x + (_11989 * 1664525u);
                    uint2 _36783 = uint2(_11993, _11989 + (_11993 * 1664525u));
                    uint2 _12006 = _36783 ^ (_36783 >> uint2(16u));
                    uint _12008 = _12006.y;
                    uint _12012 = _12006.x + (_12008 * 1664525u);
                    uint2 _36784 = uint2(_12012, _12008 + (_12012 * 1664525u));
                    uint2 _12025 = _36784 ^ (_36784 >> uint2(16u));
                    uint2 _12039 = (uint2(_11882 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12041 = _12039.y;
                    uint _12045 = _12039.x + (_12041 * 1664525u);
                    uint2 _36785 = uint2(_12045, _12041 + (_12045 * 1664525u));
                    uint2 _12058 = _36785 ^ (_36785 >> uint2(16u));
                    uint _12060 = _12058.y;
                    uint _12064 = _12058.x + (_12060 * 1664525u);
                    uint2 _36786 = uint2(_12064, _12060 + (_12064 * 1664525u));
                    uint2 _12077 = _36786 ^ (_36786 >> uint2(16u));
                    uint2 _12091 = (uint2(_11882 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12093 = _12091.y;
                    uint _12097 = _12091.x + (_12093 * 1664525u);
                    uint2 _36787 = uint2(_12097, _12093 + (_12097 * 1664525u));
                    uint2 _12110 = _36787 ^ (_36787 >> uint2(16u));
                    uint _12112 = _12110.y;
                    uint _12116 = _12110.x + (_12112 * 1664525u);
                    uint2 _36788 = uint2(_12116, _12112 + (_12116 * 1664525u));
                    uint2 _12129 = _36788 ^ (_36788 >> uint2(16u));
                    float _11917 = _11890.x;
                    float _11926 = mix(mix(float((_11973.x ^ _11973.y) >> 8u) * 5.9604644775390625e-08, float((_12025.x ^ _12025.y) >> 8u) * 5.9604644775390625e-08, _11917), mix(float((_12077.x ^ _12077.y) >> 8u) * 5.9604644775390625e-08, float((_12129.x ^ _12129.y) >> 8u) * 5.9604644775390625e-08, _11917), _11890.y);
                    float2 _10841 = (_4639._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _12149 = fract(_10841);
                    int2 _12152 = int2(floor(_10841));
                    float2 _12160 = (_12149 * _12149) * (float2(3.0) - (_12149 * 2.0));
                    uint2 _12205 = (uint2(_12152) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12207 = _12205.y;
                    uint _12211 = _12205.x + (_12207 * 1664525u);
                    uint2 _36789 = uint2(_12211, _12207 + (_12211 * 1664525u));
                    uint2 _12224 = _36789 ^ (_36789 >> uint2(16u));
                    uint _12226 = _12224.y;
                    uint _12230 = _12224.x + (_12226 * 1664525u);
                    uint2 _36790 = uint2(_12230, _12226 + (_12230 * 1664525u));
                    uint2 _12243 = _36790 ^ (_36790 >> uint2(16u));
                    uint2 _12257 = (uint2(_12152 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12259 = _12257.y;
                    uint _12263 = _12257.x + (_12259 * 1664525u);
                    uint2 _36791 = uint2(_12263, _12259 + (_12263 * 1664525u));
                    uint2 _12276 = _36791 ^ (_36791 >> uint2(16u));
                    uint _12278 = _12276.y;
                    uint _12282 = _12276.x + (_12278 * 1664525u);
                    uint2 _36792 = uint2(_12282, _12278 + (_12282 * 1664525u));
                    uint2 _12295 = _36792 ^ (_36792 >> uint2(16u));
                    uint2 _12309 = (uint2(_12152 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12311 = _12309.y;
                    uint _12315 = _12309.x + (_12311 * 1664525u);
                    uint2 _36793 = uint2(_12315, _12311 + (_12315 * 1664525u));
                    uint2 _12328 = _36793 ^ (_36793 >> uint2(16u));
                    uint _12330 = _12328.y;
                    uint _12334 = _12328.x + (_12330 * 1664525u);
                    uint2 _36794 = uint2(_12334, _12330 + (_12334 * 1664525u));
                    uint2 _12347 = _36794 ^ (_36794 >> uint2(16u));
                    uint2 _12361 = (uint2(_12152 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12363 = _12361.y;
                    uint _12367 = _12361.x + (_12363 * 1664525u);
                    uint2 _36795 = uint2(_12367, _12363 + (_12367 * 1664525u));
                    uint2 _12380 = _36795 ^ (_36795 >> uint2(16u));
                    uint _12382 = _12380.y;
                    uint _12386 = _12380.x + (_12382 * 1664525u);
                    uint2 _36796 = uint2(_12386, _12382 + (_12386 * 1664525u));
                    uint2 _12399 = _36796 ^ (_36796 >> uint2(16u));
                    float _12187 = _12160.x;
                    float _10845 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _11926), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _11926), _10809) * (1.0 - _10821)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_12243.x ^ _12243.y) >> 8u) * 5.9604644775390625e-08, float((_12295.x ^ _12295.y) >> 8u) * 5.9604644775390625e-08, _12187), mix(float((_12347.x ^ _12347.y) >> 8u) * 5.9604644775390625e-08, float((_12399.x ^ _12399.y) >> 8u) * 5.9604644775390625e-08, _12187), _12160.y)));
                    float2 _10847 = _4639._m0.xy * 0.23299999535083770751953125;
                    float2 _12414 = dfdx(_10847);
                    float2 _12416 = dfdy(_10847);
                    float _12421 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _12435 = (0.5 * exp2(log2(fast::max(fast::max(length(_12414), length(_12416)) * _12421, 1.0)))) / _12421;
                    float2 _12443 = fast::clamp(fract(_10847), float2(_12435), float2(1.0 - _12435));
                    float3 _12458 = _1172.sample(_1172Smplr, float2(_12443.x, _12443.y * 0.5), gradient2d(_12414 * float2(1.0, 0.5), _12416 * float2(1.0, 0.5))).xyz;
                    float2 _10857 = (float2(_4639._m0.y, -_4639._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _12468 = dfdx(_10857);
                    float2 _12470 = dfdy(_10857);
                    float _12475 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _12489 = (0.5 * exp2(log2(fast::max(fast::max(length(_12468), length(_12470)) * _12475, 1.0)))) / _12475;
                    float2 _12497 = fast::clamp(fract(_10857), float2(_12489), float2(1.0 - _12489));
                    float2 _10871 = float2(1.0) / float2(int2(_1176.get_width(), _1176.get_height()));
                    float2 _10876 = float2(_10871.x, 0.0);
                    float2 _10893 = float2(0.0, _10871.y);
                    float _10911 = floor((_10788.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _10932 = (_4639._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _12527 = fract(_10932);
                    int2 _12530 = int2(floor(_10932));
                    float2 _12538 = (_12527 * _12527) * (float2(3.0) - (_12527 * 2.0));
                    uint2 _12583 = (uint2(_12530) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12585 = _12583.y;
                    uint _12589 = _12583.x + (_12585 * 1664525u);
                    uint2 _36797 = uint2(_12589, _12585 + (_12589 * 1664525u));
                    uint2 _12602 = _36797 ^ (_36797 >> uint2(16u));
                    uint _12604 = _12602.y;
                    uint _12608 = _12602.x + (_12604 * 1664525u);
                    uint2 _36798 = uint2(_12608, _12604 + (_12608 * 1664525u));
                    uint2 _12621 = _36798 ^ (_36798 >> uint2(16u));
                    uint2 _12635 = (uint2(_12530 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12637 = _12635.y;
                    uint _12641 = _12635.x + (_12637 * 1664525u);
                    uint2 _36799 = uint2(_12641, _12637 + (_12641 * 1664525u));
                    uint2 _12654 = _36799 ^ (_36799 >> uint2(16u));
                    uint _12656 = _12654.y;
                    uint _12660 = _12654.x + (_12656 * 1664525u);
                    uint2 _36800 = uint2(_12660, _12656 + (_12660 * 1664525u));
                    uint2 _12673 = _36800 ^ (_36800 >> uint2(16u));
                    uint2 _12687 = (uint2(_12530 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12689 = _12687.y;
                    uint _12693 = _12687.x + (_12689 * 1664525u);
                    uint2 _36801 = uint2(_12693, _12689 + (_12693 * 1664525u));
                    uint2 _12706 = _36801 ^ (_36801 >> uint2(16u));
                    uint _12708 = _12706.y;
                    uint _12712 = _12706.x + (_12708 * 1664525u);
                    uint2 _36802 = uint2(_12712, _12708 + (_12712 * 1664525u));
                    uint2 _12725 = _36802 ^ (_36802 >> uint2(16u));
                    uint2 _12739 = (uint2(_12530 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12741 = _12739.y;
                    uint _12745 = _12739.x + (_12741 * 1664525u);
                    uint2 _36803 = uint2(_12745, _12741 + (_12745 * 1664525u));
                    uint2 _12758 = _36803 ^ (_36803 >> uint2(16u));
                    uint _12760 = _12758.y;
                    uint _12764 = _12758.x + (_12760 * 1664525u);
                    uint2 _36804 = uint2(_12764, _12760 + (_12764 * 1664525u));
                    uint2 _12777 = _36804 ^ (_36804 >> uint2(16u));
                    float _12565 = _12538.x;
                    float _10936 = ((_10816 - _10806) * ((dot(float2(_1176.sample(_1176Smplr, (_10785 + _10876)).z - _1176.sample(_1176Smplr, (_10785 - _10876)).z, _1176.sample(_1176Smplr, (_10785 - _10893)).z - _1176.sample(_1176Smplr, (_10785 + _10893)).z), float2(-sin(_10911), cos(_10911))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_12621.x ^ _12621.y) >> 8u) * 5.9604644775390625e-08, float((_12673.x ^ _12673.y) >> 8u) * 5.9604644775390625e-08, _12565), mix(float((_12725.x ^ _12725.y) >> 8u) * 5.9604644775390625e-08, float((_12777.x ^ _12777.y) >> 8u) * 5.9604644775390625e-08, _12565), _12538.y) - 0.5));
                    float _10939 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _10816);
                    float2 _10953 = (_4639._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _12797 = fract(_10953);
                    int2 _12800 = int2(floor(_10953));
                    float2 _12808 = (_12797 * _12797) * (float2(3.0) - (_12797 * 2.0));
                    uint2 _12853 = (uint2(_12800) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12855 = _12853.y;
                    uint _12859 = _12853.x + (_12855 * 1664525u);
                    uint2 _36805 = uint2(_12859, _12855 + (_12859 * 1664525u));
                    uint2 _12872 = _36805 ^ (_36805 >> uint2(16u));
                    uint _12874 = _12872.y;
                    uint _12878 = _12872.x + (_12874 * 1664525u);
                    uint2 _36806 = uint2(_12878, _12874 + (_12878 * 1664525u));
                    uint2 _12891 = _36806 ^ (_36806 >> uint2(16u));
                    uint2 _12905 = (uint2(_12800 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12907 = _12905.y;
                    uint _12911 = _12905.x + (_12907 * 1664525u);
                    uint2 _36807 = uint2(_12911, _12907 + (_12911 * 1664525u));
                    uint2 _12924 = _36807 ^ (_36807 >> uint2(16u));
                    uint _12926 = _12924.y;
                    uint _12930 = _12924.x + (_12926 * 1664525u);
                    uint2 _36808 = uint2(_12930, _12926 + (_12930 * 1664525u));
                    uint2 _12943 = _36808 ^ (_36808 >> uint2(16u));
                    uint2 _12957 = (uint2(_12800 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12959 = _12957.y;
                    uint _12963 = _12957.x + (_12959 * 1664525u);
                    uint2 _36809 = uint2(_12963, _12959 + (_12963 * 1664525u));
                    uint2 _12976 = _36809 ^ (_36809 >> uint2(16u));
                    uint _12978 = _12976.y;
                    uint _12982 = _12976.x + (_12978 * 1664525u);
                    uint2 _36810 = uint2(_12982, _12978 + (_12982 * 1664525u));
                    uint2 _12995 = _36810 ^ (_36810 >> uint2(16u));
                    uint2 _13009 = (uint2(_12800 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13011 = _13009.y;
                    uint _13015 = _13009.x + (_13011 * 1664525u);
                    uint2 _36811 = uint2(_13015, _13011 + (_13015 * 1664525u));
                    uint2 _13028 = _36811 ^ (_36811 >> uint2(16u));
                    uint _13030 = _13028.y;
                    uint _13034 = _13028.x + (_13030 * 1664525u);
                    uint2 _36812 = uint2(_13034, _13030 + (_13034 * 1664525u));
                    uint2 _13047 = _36812 ^ (_36812 >> uint2(16u));
                    float _12835 = _12808.x;
                    float2 _10968 = (_4639._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _13067 = fract(_10968);
                    int2 _13070 = int2(floor(_10968));
                    float2 _13078 = (_13067 * _13067) * (float2(3.0) - (_13067 * 2.0));
                    uint2 _13123 = (uint2(_13070) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13125 = _13123.y;
                    uint _13129 = _13123.x + (_13125 * 1664525u);
                    uint2 _36813 = uint2(_13129, _13125 + (_13129 * 1664525u));
                    uint2 _13142 = _36813 ^ (_36813 >> uint2(16u));
                    uint _13144 = _13142.y;
                    uint _13148 = _13142.x + (_13144 * 1664525u);
                    uint2 _36814 = uint2(_13148, _13144 + (_13148 * 1664525u));
                    uint2 _13161 = _36814 ^ (_36814 >> uint2(16u));
                    uint2 _13175 = (uint2(_13070 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13177 = _13175.y;
                    uint _13181 = _13175.x + (_13177 * 1664525u);
                    uint2 _36815 = uint2(_13181, _13177 + (_13181 * 1664525u));
                    uint2 _13194 = _36815 ^ (_36815 >> uint2(16u));
                    uint _13196 = _13194.y;
                    uint _13200 = _13194.x + (_13196 * 1664525u);
                    uint2 _36816 = uint2(_13200, _13196 + (_13200 * 1664525u));
                    uint2 _13213 = _36816 ^ (_36816 >> uint2(16u));
                    uint2 _13227 = (uint2(_13070 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13229 = _13227.y;
                    uint _13233 = _13227.x + (_13229 * 1664525u);
                    uint2 _36817 = uint2(_13233, _13229 + (_13233 * 1664525u));
                    uint2 _13246 = _36817 ^ (_36817 >> uint2(16u));
                    uint _13248 = _13246.y;
                    uint _13252 = _13246.x + (_13248 * 1664525u);
                    uint2 _36818 = uint2(_13252, _13248 + (_13252 * 1664525u));
                    uint2 _13265 = _36818 ^ (_36818 >> uint2(16u));
                    uint2 _13279 = (uint2(_13070 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13281 = _13279.y;
                    uint _13285 = _13279.x + (_13281 * 1664525u);
                    uint2 _36819 = uint2(_13285, _13281 + (_13285 * 1664525u));
                    uint2 _13298 = _36819 ^ (_36819 >> uint2(16u));
                    uint _13300 = _13298.y;
                    uint _13304 = _13298.x + (_13300 * 1664525u);
                    uint2 _36820 = uint2(_13304, _13300 + (_13304 * 1664525u));
                    uint2 _13317 = _36820 ^ (_36820 >> uint2(16u));
                    float _13105 = _13078.x;
                    float2 _10974 = (_4639._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _13337 = fract(_10974);
                    int2 _13340 = int2(floor(_10974));
                    float2 _13348 = (_13337 * _13337) * (float2(3.0) - (_13337 * 2.0));
                    uint2 _13393 = (uint2(_13340) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13395 = _13393.y;
                    uint _13399 = _13393.x + (_13395 * 1664525u);
                    uint2 _36821 = uint2(_13399, _13395 + (_13399 * 1664525u));
                    uint2 _13412 = _36821 ^ (_36821 >> uint2(16u));
                    uint _13414 = _13412.y;
                    uint _13418 = _13412.x + (_13414 * 1664525u);
                    uint2 _36822 = uint2(_13418, _13414 + (_13418 * 1664525u));
                    uint2 _13431 = _36822 ^ (_36822 >> uint2(16u));
                    uint2 _13445 = (uint2(_13340 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13447 = _13445.y;
                    uint _13451 = _13445.x + (_13447 * 1664525u);
                    uint2 _36823 = uint2(_13451, _13447 + (_13451 * 1664525u));
                    uint2 _13464 = _36823 ^ (_36823 >> uint2(16u));
                    uint _13466 = _13464.y;
                    uint _13470 = _13464.x + (_13466 * 1664525u);
                    uint2 _36824 = uint2(_13470, _13466 + (_13470 * 1664525u));
                    uint2 _13483 = _36824 ^ (_36824 >> uint2(16u));
                    uint2 _13497 = (uint2(_13340 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13499 = _13497.y;
                    uint _13503 = _13497.x + (_13499 * 1664525u);
                    uint2 _36825 = uint2(_13503, _13499 + (_13503 * 1664525u));
                    uint2 _13516 = _36825 ^ (_36825 >> uint2(16u));
                    uint _13518 = _13516.y;
                    uint _13522 = _13516.x + (_13518 * 1664525u);
                    uint2 _36826 = uint2(_13522, _13518 + (_13522 * 1664525u));
                    uint2 _13535 = _36826 ^ (_36826 >> uint2(16u));
                    uint2 _13549 = (uint2(_13340 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13551 = _13549.y;
                    uint _13555 = _13549.x + (_13551 * 1664525u);
                    uint2 _36827 = uint2(_13555, _13551 + (_13555 * 1664525u));
                    uint2 _13568 = _36827 ^ (_36827 >> uint2(16u));
                    uint _13570 = _13568.y;
                    uint _13574 = _13568.x + (_13570 * 1664525u);
                    uint2 _36828 = uint2(_13574, _13570 + (_13574 * 1664525u));
                    uint2 _13587 = _36828 ^ (_36828 >> uint2(16u));
                    float _13375 = _13348.x;
                    float _10991 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_10936))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _10816))) * _10939) * _10821) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_13161.x ^ _13161.y) >> 8u) * 5.9604644775390625e-08, float((_13213.x ^ _13213.y) >> 8u) * 5.9604644775390625e-08, _13105), mix(float((_13265.x ^ _13265.y) >> 8u) * 5.9604644775390625e-08, float((_13317.x ^ _13317.y) >> 8u) * 5.9604644775390625e-08, _13105), _13078.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_13431.x ^ _13431.y) >> 8u) * 5.9604644775390625e-08, float((_13483.x ^ _13483.y) >> 8u) * 5.9604644775390625e-08, _13375), mix(float((_13535.x ^ _13535.y) >> 8u) * 5.9604644775390625e-08, float((_13587.x ^ _13587.y) >> 8u) * 5.9604644775390625e-08, _13375), _13348.y)));
                    float3 _10996 = (_12458 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1172.sample(_1172Smplr, float2(_12497.x, _12497.y * 0.5), gradient2d(_12468 * float2(1.0, 0.5), _12470 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_10936 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_10936 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_12891.x ^ _12891.y) >> 8u) * 5.9604644775390625e-08, float((_12943.x ^ _12943.y) >> 8u) * 5.9604644775390625e-08, _12835), mix(float((_12995.x ^ _12995.y) >> 8u) * 5.9604644775390625e-08, float((_13047.x ^ _13047.y) >> 8u) * 5.9604644775390625e-08, _12835), _12808.y))) * _10939) * _10821)));
                    float3 _11003 = mix(_10996, _10996 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _10991));
                    float _11017 = _10781.x;
                    float _11024 = _10781.y;
                    float _11036 = _10788.w * 63.75;
                    float2 _11040 = (_4639._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _13607 = fract(_11040);
                    int2 _13610 = int2(floor(_11040));
                    float2 _13618 = (_13607 * _13607) * (float2(3.0) - (_13607 * 2.0));
                    uint2 _13663 = (uint2(_13610) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13665 = _13663.y;
                    uint _13669 = _13663.x + (_13665 * 1664525u);
                    uint2 _36829 = uint2(_13669, _13665 + (_13669 * 1664525u));
                    uint2 _13682 = _36829 ^ (_36829 >> uint2(16u));
                    uint _13684 = _13682.y;
                    uint _13688 = _13682.x + (_13684 * 1664525u);
                    uint2 _36830 = uint2(_13688, _13684 + (_13688 * 1664525u));
                    uint2 _13701 = _36830 ^ (_36830 >> uint2(16u));
                    uint2 _13715 = (uint2(_13610 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13717 = _13715.y;
                    uint _13721 = _13715.x + (_13717 * 1664525u);
                    uint2 _36831 = uint2(_13721, _13717 + (_13721 * 1664525u));
                    uint2 _13734 = _36831 ^ (_36831 >> uint2(16u));
                    uint _13736 = _13734.y;
                    uint _13740 = _13734.x + (_13736 * 1664525u);
                    uint2 _36832 = uint2(_13740, _13736 + (_13740 * 1664525u));
                    uint2 _13753 = _36832 ^ (_36832 >> uint2(16u));
                    uint2 _13767 = (uint2(_13610 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13769 = _13767.y;
                    uint _13773 = _13767.x + (_13769 * 1664525u);
                    uint2 _36833 = uint2(_13773, _13769 + (_13773 * 1664525u));
                    uint2 _13786 = _36833 ^ (_36833 >> uint2(16u));
                    uint _13788 = _13786.y;
                    uint _13792 = _13786.x + (_13788 * 1664525u);
                    uint2 _36834 = uint2(_13792, _13788 + (_13792 * 1664525u));
                    uint2 _13805 = _36834 ^ (_36834 >> uint2(16u));
                    uint2 _13819 = (uint2(_13610 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13821 = _13819.y;
                    uint _13825 = _13819.x + (_13821 * 1664525u);
                    uint2 _36835 = uint2(_13825, _13821 + (_13825 * 1664525u));
                    uint2 _13838 = _36835 ^ (_36835 >> uint2(16u));
                    uint _13840 = _13838.y;
                    uint _13844 = _13838.x + (_13840 * 1664525u);
                    uint2 _36836 = uint2(_13844, _13840 + (_13844 * 1664525u));
                    uint2 _13857 = _36836 ^ (_36836 >> uint2(16u));
                    float _13645 = _13618.x;
                    float _11043 = (mix(mix(float((_13701.x ^ _13701.y) >> 8u) * 5.9604644775390625e-08, float((_13753.x ^ _13753.y) >> 8u) * 5.9604644775390625e-08, _13645), mix(float((_13805.x ^ _13805.y) >> 8u) * 5.9604644775390625e-08, float((_13857.x ^ _13857.y) >> 8u) * 5.9604644775390625e-08, _13645), _13618.y) - 0.5) * 1.60000002384185791015625;
                    float _11054 = (1.0 - smoothstep(1.0 + _11043, 3.0 + _11043, _11036)) * (1.0 - step(60.0, _11036));
                    float3 _11066 = fast::normalize(_4639._m1);
                    float2 _11070 = (_4639._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _13877 = fract(_11070);
                    int2 _13880 = int2(floor(_11070));
                    float2 _13888 = (_13877 * _13877) * (float2(3.0) - (_13877 * 2.0));
                    uint2 _13933 = (uint2(_13880) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13935 = _13933.y;
                    uint _13939 = _13933.x + (_13935 * 1664525u);
                    uint2 _36837 = uint2(_13939, _13935 + (_13939 * 1664525u));
                    uint2 _13952 = _36837 ^ (_36837 >> uint2(16u));
                    uint _13954 = _13952.y;
                    uint _13958 = _13952.x + (_13954 * 1664525u);
                    uint2 _36838 = uint2(_13958, _13954 + (_13958 * 1664525u));
                    uint2 _13971 = _36838 ^ (_36838 >> uint2(16u));
                    uint2 _13985 = (uint2(_13880 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13987 = _13985.y;
                    uint _13991 = _13985.x + (_13987 * 1664525u);
                    uint2 _36839 = uint2(_13991, _13987 + (_13991 * 1664525u));
                    uint2 _14004 = _36839 ^ (_36839 >> uint2(16u));
                    uint _14006 = _14004.y;
                    uint _14010 = _14004.x + (_14006 * 1664525u);
                    uint2 _36840 = uint2(_14010, _14006 + (_14010 * 1664525u));
                    uint2 _14023 = _36840 ^ (_36840 >> uint2(16u));
                    uint2 _14037 = (uint2(_13880 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14039 = _14037.y;
                    uint _14043 = _14037.x + (_14039 * 1664525u);
                    uint2 _36841 = uint2(_14043, _14039 + (_14043 * 1664525u));
                    uint2 _14056 = _36841 ^ (_36841 >> uint2(16u));
                    uint _14058 = _14056.y;
                    uint _14062 = _14056.x + (_14058 * 1664525u);
                    uint2 _36842 = uint2(_14062, _14058 + (_14062 * 1664525u));
                    uint2 _14075 = _36842 ^ (_36842 >> uint2(16u));
                    uint2 _14089 = (uint2(_13880 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14091 = _14089.y;
                    uint _14095 = _14089.x + (_14091 * 1664525u);
                    uint2 _36843 = uint2(_14095, _14091 + (_14095 * 1664525u));
                    uint2 _14108 = _36843 ^ (_36843 >> uint2(16u));
                    uint _14110 = _14108.y;
                    uint _14114 = _14108.x + (_14110 * 1664525u);
                    uint2 _36844 = uint2(_14114, _14110 + (_14114 * 1664525u));
                    uint2 _14127 = _36844 ^ (_36844 >> uint2(16u));
                    float _13915 = _13888.x;
                    float2 _11077 = (_4639._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _14147 = fract(_11077);
                    int2 _14150 = int2(floor(_11077));
                    float2 _14158 = (_14147 * _14147) * (float2(3.0) - (_14147 * 2.0));
                    uint2 _14203 = (uint2(_14150) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14205 = _14203.y;
                    uint _14209 = _14203.x + (_14205 * 1664525u);
                    uint2 _36845 = uint2(_14209, _14205 + (_14209 * 1664525u));
                    uint2 _14222 = _36845 ^ (_36845 >> uint2(16u));
                    uint _14224 = _14222.y;
                    uint _14228 = _14222.x + (_14224 * 1664525u);
                    uint2 _36846 = uint2(_14228, _14224 + (_14228 * 1664525u));
                    uint2 _14241 = _36846 ^ (_36846 >> uint2(16u));
                    uint2 _14255 = (uint2(_14150 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14257 = _14255.y;
                    uint _14261 = _14255.x + (_14257 * 1664525u);
                    uint2 _36847 = uint2(_14261, _14257 + (_14261 * 1664525u));
                    uint2 _14274 = _36847 ^ (_36847 >> uint2(16u));
                    uint _14276 = _14274.y;
                    uint _14280 = _14274.x + (_14276 * 1664525u);
                    uint2 _36848 = uint2(_14280, _14276 + (_14280 * 1664525u));
                    uint2 _14293 = _36848 ^ (_36848 >> uint2(16u));
                    uint2 _14307 = (uint2(_14150 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14309 = _14307.y;
                    uint _14313 = _14307.x + (_14309 * 1664525u);
                    uint2 _36849 = uint2(_14313, _14309 + (_14313 * 1664525u));
                    uint2 _14326 = _36849 ^ (_36849 >> uint2(16u));
                    uint _14328 = _14326.y;
                    uint _14332 = _14326.x + (_14328 * 1664525u);
                    uint2 _36850 = uint2(_14332, _14328 + (_14332 * 1664525u));
                    uint2 _14345 = _36850 ^ (_36850 >> uint2(16u));
                    uint2 _14359 = (uint2(_14150 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14361 = _14359.y;
                    uint _14365 = _14359.x + (_14361 * 1664525u);
                    uint2 _36851 = uint2(_14365, _14361 + (_14365 * 1664525u));
                    uint2 _14378 = _36851 ^ (_36851 >> uint2(16u));
                    uint _14380 = _14378.y;
                    uint _14384 = _14378.x + (_14380 * 1664525u);
                    uint2 _36852 = uint2(_14384, _14380 + (_14384 * 1664525u));
                    uint2 _14397 = _36852 ^ (_36852 >> uint2(16u));
                    float _14185 = _14158.x;
                    float2 _11085 = (_4639._m0.xy * 9.0) + float2(71.0);
                    float2 _14417 = fract(_11085);
                    int2 _14420 = int2(floor(_11085));
                    float2 _14428 = (_14417 * _14417) * (float2(3.0) - (_14417 * 2.0));
                    uint2 _14473 = (uint2(_14420) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14475 = _14473.y;
                    uint _14479 = _14473.x + (_14475 * 1664525u);
                    uint2 _36853 = uint2(_14479, _14475 + (_14479 * 1664525u));
                    uint2 _14492 = _36853 ^ (_36853 >> uint2(16u));
                    uint _14494 = _14492.y;
                    uint _14498 = _14492.x + (_14494 * 1664525u);
                    uint2 _36854 = uint2(_14498, _14494 + (_14498 * 1664525u));
                    uint2 _14511 = _36854 ^ (_36854 >> uint2(16u));
                    uint2 _14525 = (uint2(_14420 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14527 = _14525.y;
                    uint _14531 = _14525.x + (_14527 * 1664525u);
                    uint2 _36855 = uint2(_14531, _14527 + (_14531 * 1664525u));
                    uint2 _14544 = _36855 ^ (_36855 >> uint2(16u));
                    uint _14546 = _14544.y;
                    uint _14550 = _14544.x + (_14546 * 1664525u);
                    uint2 _36856 = uint2(_14550, _14546 + (_14550 * 1664525u));
                    uint2 _14563 = _36856 ^ (_36856 >> uint2(16u));
                    uint2 _14577 = (uint2(_14420 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14579 = _14577.y;
                    uint _14583 = _14577.x + (_14579 * 1664525u);
                    uint2 _36857 = uint2(_14583, _14579 + (_14583 * 1664525u));
                    uint2 _14596 = _36857 ^ (_36857 >> uint2(16u));
                    uint _14598 = _14596.y;
                    uint _14602 = _14596.x + (_14598 * 1664525u);
                    uint2 _36858 = uint2(_14602, _14598 + (_14602 * 1664525u));
                    uint2 _14615 = _36858 ^ (_36858 >> uint2(16u));
                    uint2 _14629 = (uint2(_14420 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14631 = _14629.y;
                    uint _14635 = _14629.x + (_14631 * 1664525u);
                    uint2 _36859 = uint2(_14635, _14631 + (_14635 * 1664525u));
                    uint2 _14648 = _36859 ^ (_36859 >> uint2(16u));
                    uint _14650 = _14648.y;
                    uint _14654 = _14648.x + (_14650 * 1664525u);
                    uint2 _36860 = uint2(_14654, _14650 + (_14654 * 1664525u));
                    uint2 _14667 = _36860 ^ (_36860 >> uint2(16u));
                    float _14455 = _14428.x;
                    float _11089 = (((mix(mix(float((_13971.x ^ _13971.y) >> 8u) * 5.9604644775390625e-08, float((_14023.x ^ _14023.y) >> 8u) * 5.9604644775390625e-08, _13915), mix(float((_14075.x ^ _14075.y) >> 8u) * 5.9604644775390625e-08, float((_14127.x ^ _14127.y) >> 8u) * 5.9604644775390625e-08, _13915), _13888.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_14241.x ^ _14241.y) >> 8u) * 5.9604644775390625e-08, float((_14293.x ^ _14293.y) >> 8u) * 5.9604644775390625e-08, _14185), mix(float((_14345.x ^ _14345.y) >> 8u) * 5.9604644775390625e-08, float((_14397.x ^ _14397.y) >> 8u) * 5.9604644775390625e-08, _14185), _14158.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_14511.x ^ _14511.y) >> 8u) * 5.9604644775390625e-08, float((_14563.x ^ _14563.y) >> 8u) * 5.9604644775390625e-08, _14455), mix(float((_14615.x ^ _14615.y) >> 8u) * 5.9604644775390625e-08, float((_14667.x ^ _14667.y) >> 8u) * 5.9604644775390625e-08, _14455), _14428.y) - 0.5) * 0.02999999932944774627685546875);
                    float _11092 = _11066.z;
                    float _11095 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _11092 + fast::clamp(_11089, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _11099 = powr(abs(_11066.xy), float2(4.0));
                    float2 _11108 = _11099 / float2((_11099.x + _11099.y) + 9.9999997473787516355514526367188e-05);
                    float _11114 = _11108.x;
                    float _11115 = mix(_4639._m0.y, _4639._m0.x, _11114);
                    float2 _11126 = float2(_4639._m0.xz);
                    float2 _11127 = _11126 * 0.20000000298023223876953125;
                    float2 _14682 = dfdx(_11127);
                    float2 _14684 = dfdy(_11127);
                    float _14689 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14703 = (0.5 * exp2(log2(fast::max(fast::max(length(_14682), length(_14684)) * _14689, 1.0)))) / _14689;
                    float2 _14711 = fast::clamp(fract(_11127), float2(_14703), float2(1.0 - _14703));
                    float2 _11133 = float2(_4639._m0.yz);
                    float2 _11134 = _11133 * 0.20000000298023223876953125;
                    float2 _14736 = dfdx(_11134);
                    float2 _14738 = dfdy(_11134);
                    float _14743 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14757 = (0.5 * exp2(log2(fast::max(fast::max(length(_14736), length(_14738)) * _14743, 1.0)))) / _14743;
                    float2 _14765 = fast::clamp(fract(_11134), float2(_14757), float2(1.0 - _14757));
                    float3 _11138 = float3(_11114);
                    float2 _11141 = _4639._m0.xy * 0.20000000298023223876953125;
                    float2 _14790 = dfdx(_11141);
                    float2 _14792 = dfdy(_11141);
                    float _14797 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14811 = (0.5 * exp2(log2(fast::max(fast::max(length(_14790), length(_14792)) * _14797, 1.0)))) / _14797;
                    float2 _14819 = fast::clamp(fract(_11141), float2(_14811), float2(1.0 - _14811));
                    float3 _11144 = float3(smoothstep(0.5, 0.800000011920928955078125, _11092));
                    float2 _11153 = (_11126 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _14844 = dfdx(_11153);
                    float2 _14846 = dfdy(_11153);
                    float _14851 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14865 = (0.5 * exp2(log2(fast::max(fast::max(length(_14844), length(_14846)) * _14851, 1.0)))) / _14851;
                    float2 _14873 = fast::clamp(fract(_11153), float2(_14865), float2(1.0 - _14865));
                    float2 _11162 = (_11133 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _14898 = dfdx(_11162);
                    float2 _14900 = dfdy(_11162);
                    float _14905 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14919 = (0.5 * exp2(log2(fast::max(fast::max(length(_14898), length(_14900)) * _14905, 1.0)))) / _14905;
                    float2 _14927 = fast::clamp(fract(_11162), float2(_14919), float2(1.0 - _14919));
                    float2 _11171 = (_4639._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _14952 = dfdx(_11171);
                    float2 _14954 = dfdy(_11171);
                    float _14959 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14973 = (0.5 * exp2(log2(fast::max(fast::max(length(_14952), length(_14954)) * _14959, 1.0)))) / _14959;
                    float2 _14981 = fast::clamp(fract(_11171), float2(_14973), float2(1.0 - _14973));
                    float2 _11179 = (_4639._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _15011 = fract(_11179);
                    int2 _15014 = int2(floor(_11179));
                    float2 _15022 = (_15011 * _15011) * (float2(3.0) - (_15011 * 2.0));
                    uint2 _15067 = (uint2(_15014) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15069 = _15067.y;
                    uint _15073 = _15067.x + (_15069 * 1664525u);
                    uint2 _36861 = uint2(_15073, _15069 + (_15073 * 1664525u));
                    uint2 _15086 = _36861 ^ (_36861 >> uint2(16u));
                    uint _15088 = _15086.y;
                    uint _15092 = _15086.x + (_15088 * 1664525u);
                    uint2 _36862 = uint2(_15092, _15088 + (_15092 * 1664525u));
                    uint2 _15105 = _36862 ^ (_36862 >> uint2(16u));
                    uint2 _15119 = (uint2(_15014 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15121 = _15119.y;
                    uint _15125 = _15119.x + (_15121 * 1664525u);
                    uint2 _36863 = uint2(_15125, _15121 + (_15125 * 1664525u));
                    uint2 _15138 = _36863 ^ (_36863 >> uint2(16u));
                    uint _15140 = _15138.y;
                    uint _15144 = _15138.x + (_15140 * 1664525u);
                    uint2 _36864 = uint2(_15144, _15140 + (_15144 * 1664525u));
                    uint2 _15157 = _36864 ^ (_36864 >> uint2(16u));
                    uint2 _15171 = (uint2(_15014 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15173 = _15171.y;
                    uint _15177 = _15171.x + (_15173 * 1664525u);
                    uint2 _36865 = uint2(_15177, _15173 + (_15177 * 1664525u));
                    uint2 _15190 = _36865 ^ (_36865 >> uint2(16u));
                    uint _15192 = _15190.y;
                    uint _15196 = _15190.x + (_15192 * 1664525u);
                    uint2 _36866 = uint2(_15196, _15192 + (_15196 * 1664525u));
                    uint2 _15209 = _36866 ^ (_36866 >> uint2(16u));
                    uint2 _15223 = (uint2(_15014 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15225 = _15223.y;
                    uint _15229 = _15223.x + (_15225 * 1664525u);
                    uint2 _36867 = uint2(_15229, _15225 + (_15229 * 1664525u));
                    uint2 _15242 = _36867 ^ (_36867 >> uint2(16u));
                    uint _15244 = _15242.y;
                    uint _15248 = _15242.x + (_15244 * 1664525u);
                    uint2 _36868 = uint2(_15248, _15244 + (_15248 * 1664525u));
                    uint2 _15261 = _36868 ^ (_36868 >> uint2(16u));
                    float _15049 = _15022.x;
                    float2 _11192 = (float2(_4639._m0.x + _4639._m0.y, _4639._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _15281 = fract(_11192);
                    int2 _15284 = int2(floor(_11192));
                    float2 _15292 = (_15281 * _15281) * (float2(3.0) - (_15281 * 2.0));
                    uint2 _15337 = (uint2(_15284) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15339 = _15337.y;
                    uint _15343 = _15337.x + (_15339 * 1664525u);
                    uint2 _36869 = uint2(_15343, _15339 + (_15343 * 1664525u));
                    uint2 _15356 = _36869 ^ (_36869 >> uint2(16u));
                    uint _15358 = _15356.y;
                    uint _15362 = _15356.x + (_15358 * 1664525u);
                    uint2 _36870 = uint2(_15362, _15358 + (_15362 * 1664525u));
                    uint2 _15375 = _36870 ^ (_36870 >> uint2(16u));
                    uint2 _15389 = (uint2(_15284 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15391 = _15389.y;
                    uint _15395 = _15389.x + (_15391 * 1664525u);
                    uint2 _36871 = uint2(_15395, _15391 + (_15395 * 1664525u));
                    uint2 _15408 = _36871 ^ (_36871 >> uint2(16u));
                    uint _15410 = _15408.y;
                    uint _15414 = _15408.x + (_15410 * 1664525u);
                    uint2 _36872 = uint2(_15414, _15410 + (_15414 * 1664525u));
                    uint2 _15427 = _36872 ^ (_36872 >> uint2(16u));
                    uint2 _15441 = (uint2(_15284 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15443 = _15441.y;
                    uint _15447 = _15441.x + (_15443 * 1664525u);
                    uint2 _36873 = uint2(_15447, _15443 + (_15447 * 1664525u));
                    uint2 _15460 = _36873 ^ (_36873 >> uint2(16u));
                    uint _15462 = _15460.y;
                    uint _15466 = _15460.x + (_15462 * 1664525u);
                    uint2 _36874 = uint2(_15466, _15462 + (_15466 * 1664525u));
                    uint2 _15479 = _36874 ^ (_36874 >> uint2(16u));
                    uint2 _15493 = (uint2(_15284 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15495 = _15493.y;
                    uint _15499 = _15493.x + (_15495 * 1664525u);
                    uint2 _36875 = uint2(_15499, _15495 + (_15499 * 1664525u));
                    uint2 _15512 = _36875 ^ (_36875 >> uint2(16u));
                    uint _15514 = _15512.y;
                    uint _15518 = _15512.x + (_15514 * 1664525u);
                    uint2 _36876 = uint2(_15518, _15514 + (_15518 * 1664525u));
                    uint2 _15531 = _36876 ^ (_36876 >> uint2(16u));
                    float _15319 = _15292.x;
                    float2 _11215 = float2(_11115 * 0.17000000178813934326171875, _4639._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _15551 = fract(_11215);
                    int2 _15554 = int2(floor(_11215));
                    float2 _15562 = (_15551 * _15551) * (float2(3.0) - (_15551 * 2.0));
                    uint2 _15607 = (uint2(_15554) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15609 = _15607.y;
                    uint _15613 = _15607.x + (_15609 * 1664525u);
                    uint2 _36877 = uint2(_15613, _15609 + (_15613 * 1664525u));
                    uint2 _15626 = _36877 ^ (_36877 >> uint2(16u));
                    uint _15628 = _15626.y;
                    uint _15632 = _15626.x + (_15628 * 1664525u);
                    uint2 _36878 = uint2(_15632, _15628 + (_15632 * 1664525u));
                    uint2 _15645 = _36878 ^ (_36878 >> uint2(16u));
                    uint2 _15659 = (uint2(_15554 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15661 = _15659.y;
                    uint _15665 = _15659.x + (_15661 * 1664525u);
                    uint2 _36879 = uint2(_15665, _15661 + (_15665 * 1664525u));
                    uint2 _15678 = _36879 ^ (_36879 >> uint2(16u));
                    uint _15680 = _15678.y;
                    uint _15684 = _15678.x + (_15680 * 1664525u);
                    uint2 _36880 = uint2(_15684, _15680 + (_15684 * 1664525u));
                    uint2 _15697 = _36880 ^ (_36880 >> uint2(16u));
                    uint2 _15711 = (uint2(_15554 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15713 = _15711.y;
                    uint _15717 = _15711.x + (_15713 * 1664525u);
                    uint2 _36881 = uint2(_15717, _15713 + (_15717 * 1664525u));
                    uint2 _15730 = _36881 ^ (_36881 >> uint2(16u));
                    uint _15732 = _15730.y;
                    uint _15736 = _15730.x + (_15732 * 1664525u);
                    uint2 _36882 = uint2(_15736, _15732 + (_15736 * 1664525u));
                    uint2 _15749 = _36882 ^ (_36882 >> uint2(16u));
                    uint2 _15763 = (uint2(_15554 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15765 = _15763.y;
                    uint _15769 = _15763.x + (_15765 * 1664525u);
                    uint2 _36883 = uint2(_15769, _15765 + (_15769 * 1664525u));
                    uint2 _15782 = _36883 ^ (_36883 >> uint2(16u));
                    uint _15784 = _15782.y;
                    uint _15788 = _15782.x + (_15784 * 1664525u);
                    uint2 _36884 = uint2(_15788, _15784 + (_15788 * 1664525u));
                    uint2 _15801 = _36884 ^ (_36884 >> uint2(16u));
                    float _15589 = _15562.x;
                    float2 _11226 = float2(_11115 * 0.300000011920928955078125, 3.0);
                    float2 _15821 = fract(_11226);
                    int2 _15824 = int2(floor(_11226));
                    float2 _15832 = (_15821 * _15821) * (float2(3.0) - (_15821 * 2.0));
                    uint2 _15877 = (uint2(_15824) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15879 = _15877.y;
                    uint _15883 = _15877.x + (_15879 * 1664525u);
                    uint2 _36885 = uint2(_15883, _15879 + (_15883 * 1664525u));
                    uint2 _15896 = _36885 ^ (_36885 >> uint2(16u));
                    uint _15898 = _15896.y;
                    uint _15902 = _15896.x + (_15898 * 1664525u);
                    uint2 _36886 = uint2(_15902, _15898 + (_15902 * 1664525u));
                    uint2 _15915 = _36886 ^ (_36886 >> uint2(16u));
                    uint2 _15929 = (uint2(_15824 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15931 = _15929.y;
                    uint _15935 = _15929.x + (_15931 * 1664525u);
                    uint2 _36887 = uint2(_15935, _15931 + (_15935 * 1664525u));
                    uint2 _15948 = _36887 ^ (_36887 >> uint2(16u));
                    uint _15950 = _15948.y;
                    uint _15954 = _15948.x + (_15950 * 1664525u);
                    uint2 _36888 = uint2(_15954, _15950 + (_15954 * 1664525u));
                    uint2 _15967 = _36888 ^ (_36888 >> uint2(16u));
                    uint2 _15981 = (uint2(_15824 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15983 = _15981.y;
                    uint _15987 = _15981.x + (_15983 * 1664525u);
                    uint2 _36889 = uint2(_15987, _15983 + (_15987 * 1664525u));
                    uint2 _16000 = _36889 ^ (_36889 >> uint2(16u));
                    uint _16002 = _16000.y;
                    uint _16006 = _16000.x + (_16002 * 1664525u);
                    uint2 _36890 = uint2(_16006, _16002 + (_16006 * 1664525u));
                    uint2 _16019 = _36890 ^ (_36890 >> uint2(16u));
                    uint2 _16033 = (uint2(_15824 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16035 = _16033.y;
                    uint _16039 = _16033.x + (_16035 * 1664525u);
                    uint2 _36891 = uint2(_16039, _16035 + (_16039 * 1664525u));
                    uint2 _16052 = _36891 ^ (_36891 >> uint2(16u));
                    uint _16054 = _16052.y;
                    uint _16058 = _16052.x + (_16054 * 1664525u);
                    uint2 _36892 = uint2(_16058, _16054 + (_16058 * 1664525u));
                    uint2 _16071 = _36892 ^ (_36892 >> uint2(16u));
                    float _15859 = _15832.x;
                    float _11230 = fract(((_4639._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_15645.x ^ _15645.y) >> 8u) * 5.9604644775390625e-08, float((_15697.x ^ _15697.y) >> 8u) * 5.9604644775390625e-08, _15589), mix(float((_15749.x ^ _15749.y) >> 8u) * 5.9604644775390625e-08, float((_15801.x ^ _15801.y) >> 8u) * 5.9604644775390625e-08, _15589), _15562.y))) + (0.5 * mix(mix(float((_15915.x ^ _15915.y) >> 8u) * 5.9604644775390625e-08, float((_15967.x ^ _15967.y) >> 8u) * 5.9604644775390625e-08, _15859), mix(float((_16019.x ^ _16019.y) >> 8u) * 5.9604644775390625e-08, float((_16071.x ^ _16071.y) >> 8u) * 5.9604644775390625e-08, _15859), _15832.y)));
                    float2 _11239 = float2(_11115 * 0.3300000131130218505859375, _4639._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _16091 = fract(_11239);
                    int2 _16094 = int2(floor(_11239));
                    float2 _16102 = (_16091 * _16091) * (float2(3.0) - (_16091 * 2.0));
                    uint2 _16147 = (uint2(_16094) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16149 = _16147.y;
                    uint _16153 = _16147.x + (_16149 * 1664525u);
                    uint2 _36893 = uint2(_16153, _16149 + (_16153 * 1664525u));
                    uint2 _16166 = _36893 ^ (_36893 >> uint2(16u));
                    uint _16168 = _16166.y;
                    uint _16172 = _16166.x + (_16168 * 1664525u);
                    uint2 _36894 = uint2(_16172, _16168 + (_16172 * 1664525u));
                    uint2 _16185 = _36894 ^ (_36894 >> uint2(16u));
                    uint2 _16199 = (uint2(_16094 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16201 = _16199.y;
                    uint _16205 = _16199.x + (_16201 * 1664525u);
                    uint2 _36895 = uint2(_16205, _16201 + (_16205 * 1664525u));
                    uint2 _16218 = _36895 ^ (_36895 >> uint2(16u));
                    uint _16220 = _16218.y;
                    uint _16224 = _16218.x + (_16220 * 1664525u);
                    uint2 _36896 = uint2(_16224, _16220 + (_16224 * 1664525u));
                    uint2 _16237 = _36896 ^ (_36896 >> uint2(16u));
                    uint2 _16251 = (uint2(_16094 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16253 = _16251.y;
                    uint _16257 = _16251.x + (_16253 * 1664525u);
                    uint2 _36897 = uint2(_16257, _16253 + (_16257 * 1664525u));
                    uint2 _16270 = _36897 ^ (_36897 >> uint2(16u));
                    uint _16272 = _16270.y;
                    uint _16276 = _16270.x + (_16272 * 1664525u);
                    uint2 _36898 = uint2(_16276, _16272 + (_16276 * 1664525u));
                    uint2 _16289 = _36898 ^ (_36898 >> uint2(16u));
                    uint2 _16303 = (uint2(_16094 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16305 = _16303.y;
                    uint _16309 = _16303.x + (_16305 * 1664525u);
                    uint2 _36899 = uint2(_16309, _16305 + (_16309 * 1664525u));
                    uint2 _16322 = _36899 ^ (_36899 >> uint2(16u));
                    uint _16324 = _16322.y;
                    uint _16328 = _16322.x + (_16324 * 1664525u);
                    uint2 _36900 = uint2(_16328, _16324 + (_16328 * 1664525u));
                    uint2 _16341 = _36900 ^ (_36900 >> uint2(16u));
                    float _16129 = _16102.x;
                    float2 _11267 = float2((_11115 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4639._m0.z), _4639._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _16361 = fract(_11267);
                    int2 _16364 = int2(floor(_11267));
                    float2 _16372 = (_16361 * _16361) * (float2(3.0) - (_16361 * 2.0));
                    uint2 _16417 = (uint2(_16364) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16419 = _16417.y;
                    uint _16423 = _16417.x + (_16419 * 1664525u);
                    uint2 _36901 = uint2(_16423, _16419 + (_16423 * 1664525u));
                    uint2 _16436 = _36901 ^ (_36901 >> uint2(16u));
                    uint _16438 = _16436.y;
                    uint _16442 = _16436.x + (_16438 * 1664525u);
                    uint2 _36902 = uint2(_16442, _16438 + (_16442 * 1664525u));
                    uint2 _16455 = _36902 ^ (_36902 >> uint2(16u));
                    uint2 _16469 = (uint2(_16364 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16471 = _16469.y;
                    uint _16475 = _16469.x + (_16471 * 1664525u);
                    uint2 _36903 = uint2(_16475, _16471 + (_16475 * 1664525u));
                    uint2 _16488 = _36903 ^ (_36903 >> uint2(16u));
                    uint _16490 = _16488.y;
                    uint _16494 = _16488.x + (_16490 * 1664525u);
                    uint2 _36904 = uint2(_16494, _16490 + (_16494 * 1664525u));
                    uint2 _16507 = _36904 ^ (_36904 >> uint2(16u));
                    uint2 _16521 = (uint2(_16364 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16523 = _16521.y;
                    uint _16527 = _16521.x + (_16523 * 1664525u);
                    uint2 _36905 = uint2(_16527, _16523 + (_16527 * 1664525u));
                    uint2 _16540 = _36905 ^ (_36905 >> uint2(16u));
                    uint _16542 = _16540.y;
                    uint _16546 = _16540.x + (_16542 * 1664525u);
                    uint2 _36906 = uint2(_16546, _16542 + (_16546 * 1664525u));
                    uint2 _16559 = _36906 ^ (_36906 >> uint2(16u));
                    uint2 _16573 = (uint2(_16364 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16575 = _16573.y;
                    uint _16579 = _16573.x + (_16575 * 1664525u);
                    uint2 _36907 = uint2(_16579, _16575 + (_16579 * 1664525u));
                    uint2 _16592 = _36907 ^ (_36907 >> uint2(16u));
                    uint _16594 = _16592.y;
                    uint _16598 = _16592.x + (_16594 * 1664525u);
                    uint2 _36908 = uint2(_16598, _16594 + (_16598 * 1664525u));
                    uint2 _16611 = _36908 ^ (_36908 >> uint2(16u));
                    float _16399 = _16372.x;
                    float2 _11281 = float2(_11115 * 2.099999904632568359375, _4639._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _16631 = fract(_11281);
                    int2 _16634 = int2(floor(_11281));
                    float2 _16642 = (_16631 * _16631) * (float2(3.0) - (_16631 * 2.0));
                    uint2 _16687 = (uint2(_16634) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16689 = _16687.y;
                    uint _16693 = _16687.x + (_16689 * 1664525u);
                    uint2 _36909 = uint2(_16693, _16689 + (_16693 * 1664525u));
                    uint2 _16706 = _36909 ^ (_36909 >> uint2(16u));
                    uint _16708 = _16706.y;
                    uint _16712 = _16706.x + (_16708 * 1664525u);
                    uint2 _36910 = uint2(_16712, _16708 + (_16712 * 1664525u));
                    uint2 _16725 = _36910 ^ (_36910 >> uint2(16u));
                    uint2 _16739 = (uint2(_16634 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16741 = _16739.y;
                    uint _16745 = _16739.x + (_16741 * 1664525u);
                    uint2 _36911 = uint2(_16745, _16741 + (_16745 * 1664525u));
                    uint2 _16758 = _36911 ^ (_36911 >> uint2(16u));
                    uint _16760 = _16758.y;
                    uint _16764 = _16758.x + (_16760 * 1664525u);
                    uint2 _36912 = uint2(_16764, _16760 + (_16764 * 1664525u));
                    uint2 _16777 = _36912 ^ (_36912 >> uint2(16u));
                    uint2 _16791 = (uint2(_16634 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16793 = _16791.y;
                    uint _16797 = _16791.x + (_16793 * 1664525u);
                    uint2 _36913 = uint2(_16797, _16793 + (_16797 * 1664525u));
                    uint2 _16810 = _36913 ^ (_36913 >> uint2(16u));
                    uint _16812 = _16810.y;
                    uint _16816 = _16810.x + (_16812 * 1664525u);
                    uint2 _36914 = uint2(_16816, _16812 + (_16816 * 1664525u));
                    uint2 _16829 = _36914 ^ (_36914 >> uint2(16u));
                    uint2 _16843 = (uint2(_16634 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16845 = _16843.y;
                    uint _16849 = _16843.x + (_16845 * 1664525u);
                    uint2 _36915 = uint2(_16849, _16845 + (_16849 * 1664525u));
                    uint2 _16862 = _36915 ^ (_36915 >> uint2(16u));
                    uint _16864 = _16862.y;
                    uint _16868 = _16862.x + (_16864 * 1664525u);
                    uint2 _36916 = uint2(_16868, _16864 + (_16868 * 1664525u));
                    uint2 _16881 = _36916 ^ (_36916 >> uint2(16u));
                    float _16669 = _16642.x;
                    float3 _11291 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1172.sample(_1172Smplr, float2(_14711.x, (_14711.y + 1.0) * 0.5), gradient2d(_14682 * float2(1.0, 0.5), _14684 * float2(1.0, 0.5))).xyz, _1172.sample(_1172Smplr, float2(_14765.x, (_14765.y + 1.0) * 0.5), gradient2d(_14736 * float2(1.0, 0.5), _14738 * float2(1.0, 0.5))).xyz, _11138), _1172.sample(_1172Smplr, float2(_14819.x, (_14819.y + 1.0) * 0.5), gradient2d(_14790 * float2(1.0, 0.5), _14792 * float2(1.0, 0.5))).xyz, _11144), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1172.sample(_1172Smplr, float2(_14873.x, (_14873.y + 1.0) * 0.5), gradient2d(_14844 * float2(1.0, 0.5), _14846 * float2(1.0, 0.5))).xyz, _1172.sample(_1172Smplr, float2(_14927.x, (_14927.y + 1.0) * 0.5), gradient2d(_14898 * float2(1.0, 0.5), _14900 * float2(1.0, 0.5))).xyz, _11138), _1172.sample(_1172Smplr, float2(_14981.x, (_14981.y + 1.0) * 0.5), gradient2d(_14952 * float2(1.0, 0.5), _14954 * float2(1.0, 0.5))).xyz, _11144), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _11230) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _11230))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _11230) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_16185.x ^ _16185.y) >> 8u) * 5.9604644775390625e-08, float((_16237.x ^ _16237.y) >> 8u) * 5.9604644775390625e-08, _16129), mix(float((_16289.x ^ _16289.y) >> 8u) * 5.9604644775390625e-08, float((_16341.x ^ _16341.y) >> 8u) * 5.9604644775390625e-08, _16129), _16102.y)))));
                    float _11296 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_16455.x ^ _16455.y) >> 8u) * 5.9604644775390625e-08, float((_16507.x ^ _16507.y) >> 8u) * 5.9604644775390625e-08, _16399), mix(float((_16559.x ^ _16559.y) >> 8u) * 5.9604644775390625e-08, float((_16611.x ^ _16611.y) >> 8u) * 5.9604644775390625e-08, _16399), _16372.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_16725.x ^ _16725.y) >> 8u) * 5.9604644775390625e-08, float((_16777.x ^ _16777.y) >> 8u) * 5.9604644775390625e-08, _16669), mix(float((_16829.x ^ _16829.y) >> 8u) * 5.9604644775390625e-08, float((_16881.x ^ _16881.y) >> 8u) * 5.9604644775390625e-08, _16669), _16642.y) - 0.5))));
                    float _11301 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_15105.x ^ _15105.y) >> 8u) * 5.9604644775390625e-08, float((_15157.x ^ _15157.y) >> 8u) * 5.9604644775390625e-08, _15049), mix(float((_15209.x ^ _15209.y) >> 8u) * 5.9604644775390625e-08, float((_15261.x ^ _15261.y) >> 8u) * 5.9604644775390625e-08, _15049), _15022.y)) + (0.4000000059604644775390625 * mix(mix(float((_15375.x ^ _15375.y) >> 8u) * 5.9604644775390625e-08, float((_15427.x ^ _15427.y) >> 8u) * 5.9604644775390625e-08, _15319), mix(float((_15479.x ^ _15479.y) >> 8u) * 5.9604644775390625e-08, float((_15531.x ^ _15531.y) >> 8u) * 5.9604644775390625e-08, _15319), _15292.y)));
                    float3 _11314 = mix(mix(mix(_11003, _11003 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_10845 * 0.89999997615814208984375)), _12458 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_11054)), ((_11291 * (1.0 - _11296)) * (0.800000011920928955078125 + _11301)) / fast::max(_1039._m0.xyz, float3(0.0500000007450580596923828125)), float3(_11095));
                    float4 _10607 = float4(_11314, fast::max(fast::max(fast::max(_10821 * 0.949999988079071044921875, _10845 * 0.550000011920928955078125) * (((step(0.0, _11017) * step(_11017, 1.0)) * step(0.0, _11024)) * step(_11024, 1.0)), _11054 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _11095))) * select(_4639._m8, _1039._m0, bool4((_1039._m31 & 8) != 0));
                    float4 _35474;
                    if (_10578)
                    {
                        float4 _32326 = _10607;
                        _32326.w = _10607.w * (1.0 - smoothstep(_1039._m24, _1039._m25, _4896));
                        _35474 = _32326;
                    }
                    else
                    {
                        _35474 = _10607;
                    }
                    if ((isunordered(_35474.w, 0.0040000001899898052215576171875) || _35474.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _10655 = mix(powr(fast::max((powr(fast::max(_35474.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _4957, float3(_1039._m19))) + (_35403 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875)), _366._m6.xyz, _4986);
                    float3 _35513;
                    if (_5000)
                    {
                        float3 _16914 = fast::normalize(_4639._m0 + _10072);
                        float4 _16948 = _938.sample(_938Smplr, float3(-_16914.x, _16914.yz));
                        float _16971 = fast::max(dot(_16914, _366._m31.xyz), 0.0);
                        float _16975 = 1.0 - abs(_16914.z);
                        float _35512;
                        do
                        {
                            if (_366._m7.z <= 0.0)
                            {
                                _35512 = 0.0;
                                break;
                            }
                            float3 _17030 = fast::normalize(_16914);
                            float _17032 = _17030.z;
                            float _35511;
                            if (_17032 > 0.0)
                            {
                                _35511 = fast::clamp((fast::max(_366._m35 - _10025, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_10025, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_17032 * _366._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _35511 = 1.0;
                            }
                            _35512 = (_9998 * (1.0 - smoothstep(0.0, _366._m7.z, _17032))) * mix(_35511, 1.0, _366._m36);
                            break;
                        } while(false);
                        _35513 = mix(_10655, mix((_16948.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_16971 * _16971) * _16971) * _16971) * _16975) * _16975) + (0.5 * powr(_16971, 64.0)))), _366._m6.xyz, float3(fast::max(_35512, _366._m6.w * _366._m30.w))), float3(_35457));
                    }
                    else
                    {
                        _35513 = _10655;
                    }
                    float4 _10667 = out.m_4671;
                    float3 _10673 = mix(_10667.xyz, _35513, float3(_35474.w));
                    out.m_4671.x = _10673.x;
                    out.m_4671.y = _10673.y;
                    out.m_4671.z = _10673.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5034 = (_1039._m14 & 6291456) != 0;
            bool _5040;
            if (_5034)
            {
                _5040 = _3935._m2 >= 0;
            }
            else
            {
                _5040 = _5034;
            }
            bool _5048;
            if (_5040)
            {
                _5048 = _3935._m3 != 0;
            }
            else
            {
                _5048 = _5040;
            }
            float2 _34208;
            if (_5040)
            {
                _34208 = gl_FragCoord.xy / float2(_366._m0.zw);
            }
            else
            {
                _34208 = _34205;
            }
            float2 _34215;
            if (_5048)
            {
                float2 _32338 = _34208;
                _32338.x = 1.0 - _34208.x;
                _34215 = _32338;
            }
            else
            {
                _34215 = _34208;
            }
            bool _5080;
            if (_5040)
            {
                _5080 = (_1039._m14 & 16384) == 16384;
            }
            else
            {
                _5080 = _5040;
            }
            float2 _34216;
            if (_5080)
            {
                float3 _5086 = fast::normalize(_4639._m3);
                float3 _17117 = float3(_34205, 1.0);
                float4 _17118 = _1015.sample(_1015Smplr, _17117.xy, uint(rint(_17117.z)));
                float2 _5118 = (fast::normalize(float3x3(_4639._m4, _4639._m5, _5086) * (((_17118.xyz * 2.0) - float3(1.0)) * float3(_1039._m9, _1039._m9, 1.0))) - _5086).xy * _1039._m23;
                float _5121 = -_5118.y;
                float2 _32341 = _5118;
                _32341.y = _5121;
                float2 _34212;
                if (_5048)
                {
                    _34212 = float2(-_5118.x, _5121);
                }
                else
                {
                    _34212 = _32341;
                }
                _34216 = _34215 + _34212;
            }
            else
            {
                _34216 = _34215;
            }
            float4 _34227;
            if (_5040)
            {
                float3 _5143 = float3(_34216, float(_3935._m2));
                _34227 = float4(_4873.sample(_4873Smplr, _5143.xy, uint(rint(_5143.z))).xyz, 1.0);
            }
            else
            {
                float4 _34228;
                if ((_1039._m14 & 33554432) == 33554432)
                {
                    float3 _17188 = transpose(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz)) * _366._m2[3].xyz;
                    float3 _17189 = -_17188;
                    float3 _17144 = fast::normalize(_4639._m0 + _17188);
                    float3 _17149 = faceforward(fast::normalize(_4639._m1), _17144, _4639._m1);
                    float _17154 = fast::clamp(1.0 + dot(_17149, _17144), 0.0, 1.0);
                    float3 _17157 = reflect(_17144, _17149);
                    float4 _17205 = _938.sample(_938Smplr, float3(-_17157.x, _17157.yz));
                    float _17228 = fast::max(dot(_17157, _366._m31.xyz), 0.0);
                    float _17232 = 1.0 - abs(_17157.z);
                    float _34226;
                    do
                    {
                        if (_366._m7.z <= 0.0)
                        {
                            _34226 = 0.0;
                            break;
                        }
                        float3 _17287 = fast::normalize(_17157);
                        float _17289 = _17287.z;
                        float _34225;
                        if (_17289 > 0.0)
                        {
                            float _17293 = _17189.z;
                            _34225 = fast::clamp((fast::max(_366._m35 - _17293, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_17293, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_17289 * _366._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34225 = 1.0;
                        }
                        _34226 = ((_366._m6.w * _366._m34) * (1.0 - smoothstep(0.0, _366._m7.z, _17289))) * mix(_34225, 1.0, _366._m36);
                        break;
                    } while(false);
                    float3 _17216 = mix((_17205.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_17228 * _17228) * _17228) * _17228) * _17232) * _17232) + (0.5 * powr(_17228, 64.0)))), _366._m6.xyz, float3(fast::max(_34226, _366._m6.w * _366._m30.w)));
                    _34228 = float4(_17216, mix(0.07999999821186065673828125, 1.0, (((_17154 * _17154) * _17154) * _17154) * _17154));
                }
                else
                {
                    float4 _34229;
                    if ((_1039._m14 & 67108864) == 67108864)
                    {
                        bool _5177 = (_1039._m14 & 16777216) == 16777216;
                        bool _5185;
                        if (_5177)
                        {
                            _5185 = _4896 >= _1039._m25;
                        }
                        else
                        {
                            _5185 = _5177;
                        }
                        if (_5185)
                        {
                            out.m_4671 = float4(0.0);
                            break;
                        }
                        float2 _17466 = float2(_4639._m0.x - _1039._m28, _1039._m29 - _4639._m0.y) * _1039._m30;
                        float2 _17470 = fast::clamp(_17466, float2(0.0), float2(1.0));
                        float4 _17473 = _1176.sample(_1176Smplr, _17470);
                        float2 _17475 = _4639._m0.xy * 1.7000000476837158203125;
                        float2 _18024 = fract(_17475);
                        int2 _18027 = int2(floor(_17475));
                        float2 _18035 = (_18024 * _18024) * (float2(3.0) - (_18024 * 2.0));
                        uint2 _18080 = (uint2(_18027) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18082 = _18080.y;
                        uint _18086 = _18080.x + (_18082 * 1664525u);
                        uint2 _36548 = uint2(_18086, _18082 + (_18086 * 1664525u));
                        uint2 _18099 = _36548 ^ (_36548 >> uint2(16u));
                        uint _18101 = _18099.y;
                        uint _18105 = _18099.x + (_18101 * 1664525u);
                        uint2 _36549 = uint2(_18105, _18101 + (_18105 * 1664525u));
                        uint2 _18118 = _36549 ^ (_36549 >> uint2(16u));
                        uint2 _18132 = (uint2(_18027 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18134 = _18132.y;
                        uint _18138 = _18132.x + (_18134 * 1664525u);
                        uint2 _36550 = uint2(_18138, _18134 + (_18138 * 1664525u));
                        uint2 _18151 = _36550 ^ (_36550 >> uint2(16u));
                        uint _18153 = _18151.y;
                        uint _18157 = _18151.x + (_18153 * 1664525u);
                        uint2 _36551 = uint2(_18157, _18153 + (_18157 * 1664525u));
                        uint2 _18170 = _36551 ^ (_36551 >> uint2(16u));
                        uint2 _18184 = (uint2(_18027 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18186 = _18184.y;
                        uint _18190 = _18184.x + (_18186 * 1664525u);
                        uint2 _36552 = uint2(_18190, _18186 + (_18190 * 1664525u));
                        uint2 _18203 = _36552 ^ (_36552 >> uint2(16u));
                        uint _18205 = _18203.y;
                        uint _18209 = _18203.x + (_18205 * 1664525u);
                        uint2 _36553 = uint2(_18209, _18205 + (_18209 * 1664525u));
                        uint2 _18222 = _36553 ^ (_36553 >> uint2(16u));
                        uint2 _18236 = (uint2(_18027 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18238 = _18236.y;
                        uint _18242 = _18236.x + (_18238 * 1664525u);
                        uint2 _36554 = uint2(_18242, _18238 + (_18242 * 1664525u));
                        uint2 _18255 = _36554 ^ (_36554 >> uint2(16u));
                        uint _18257 = _18255.y;
                        uint _18261 = _18255.x + (_18257 * 1664525u);
                        uint2 _36555 = uint2(_18261, _18257 + (_18261 * 1664525u));
                        uint2 _18274 = _36555 ^ (_36555 >> uint2(16u));
                        float _18062 = _18035.x;
                        float2 _17482 = (_4639._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _18294 = fract(_17482);
                        int2 _18297 = int2(floor(_17482));
                        float2 _18305 = (_18294 * _18294) * (float2(3.0) - (_18294 * 2.0));
                        uint2 _18350 = (uint2(_18297) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18352 = _18350.y;
                        uint _18356 = _18350.x + (_18352 * 1664525u);
                        uint2 _36556 = uint2(_18356, _18352 + (_18356 * 1664525u));
                        uint2 _18369 = _36556 ^ (_36556 >> uint2(16u));
                        uint _18371 = _18369.y;
                        uint _18375 = _18369.x + (_18371 * 1664525u);
                        uint2 _36557 = uint2(_18375, _18371 + (_18375 * 1664525u));
                        uint2 _18388 = _36557 ^ (_36557 >> uint2(16u));
                        uint2 _18402 = (uint2(_18297 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18404 = _18402.y;
                        uint _18408 = _18402.x + (_18404 * 1664525u);
                        uint2 _36558 = uint2(_18408, _18404 + (_18408 * 1664525u));
                        uint2 _18421 = _36558 ^ (_36558 >> uint2(16u));
                        uint _18423 = _18421.y;
                        uint _18427 = _18421.x + (_18423 * 1664525u);
                        uint2 _36559 = uint2(_18427, _18423 + (_18427 * 1664525u));
                        uint2 _18440 = _36559 ^ (_36559 >> uint2(16u));
                        uint2 _18454 = (uint2(_18297 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18456 = _18454.y;
                        uint _18460 = _18454.x + (_18456 * 1664525u);
                        uint2 _36560 = uint2(_18460, _18456 + (_18460 * 1664525u));
                        uint2 _18473 = _36560 ^ (_36560 >> uint2(16u));
                        uint _18475 = _18473.y;
                        uint _18479 = _18473.x + (_18475 * 1664525u);
                        uint2 _36561 = uint2(_18479, _18475 + (_18479 * 1664525u));
                        uint2 _18492 = _36561 ^ (_36561 >> uint2(16u));
                        uint2 _18506 = (uint2(_18297 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18508 = _18506.y;
                        uint _18512 = _18506.x + (_18508 * 1664525u);
                        uint2 _36562 = uint2(_18512, _18508 + (_18512 * 1664525u));
                        uint2 _18525 = _36562 ^ (_36562 >> uint2(16u));
                        uint _18527 = _18525.y;
                        uint _18531 = _18525.x + (_18527 * 1664525u);
                        uint2 _36563 = uint2(_18531, _18527 + (_18531 * 1664525u));
                        uint2 _18544 = _36563 ^ (_36563 >> uint2(16u));
                        float _18332 = _18305.x;
                        float _17491 = ((_17473.z * 255.0) - 128.0) * 0.25;
                        float _17494 = _17491 + (((mix(mix(float((_18118.x ^ _18118.y) >> 8u) * 5.9604644775390625e-08, float((_18170.x ^ _18170.y) >> 8u) * 5.9604644775390625e-08, _18062), mix(float((_18222.x ^ _18222.y) >> 8u) * 5.9604644775390625e-08, float((_18274.x ^ _18274.y) >> 8u) * 5.9604644775390625e-08, _18062), _18035.y) - 0.5) * 0.5) + ((mix(mix(float((_18388.x ^ _18388.y) >> 8u) * 5.9604644775390625e-08, float((_18440.x ^ _18440.y) >> 8u) * 5.9604644775390625e-08, _18332), mix(float((_18492.x ^ _18492.y) >> 8u) * 5.9604644775390625e-08, float((_18544.x ^ _18544.y) >> 8u) * 5.9604644775390625e-08, _18332), _18305.y) - 0.5) * 0.89999997615814208984375));
                        float _17497 = fast::max(fwidth(_17494), 0.0199999995529651641845703125);
                        float _17501 = _17473.x * 15.9375;
                        float _17506 = smoothstep(-_17497, _17497, _17494);
                        float2 _17510 = (_4639._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _18564 = fract(_17510);
                        int2 _18567 = int2(floor(_17510));
                        float2 _18575 = (_18564 * _18564) * (float2(3.0) - (_18564 * 2.0));
                        uint2 _18620 = (uint2(_18567) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18622 = _18620.y;
                        uint _18626 = _18620.x + (_18622 * 1664525u);
                        uint2 _36566 = uint2(_18626, _18622 + (_18626 * 1664525u));
                        uint2 _18639 = _36566 ^ (_36566 >> uint2(16u));
                        uint _18641 = _18639.y;
                        uint _18645 = _18639.x + (_18641 * 1664525u);
                        uint2 _36567 = uint2(_18645, _18641 + (_18645 * 1664525u));
                        uint2 _18658 = _36567 ^ (_36567 >> uint2(16u));
                        uint2 _18672 = (uint2(_18567 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18674 = _18672.y;
                        uint _18678 = _18672.x + (_18674 * 1664525u);
                        uint2 _36568 = uint2(_18678, _18674 + (_18678 * 1664525u));
                        uint2 _18691 = _36568 ^ (_36568 >> uint2(16u));
                        uint _18693 = _18691.y;
                        uint _18697 = _18691.x + (_18693 * 1664525u);
                        uint2 _36569 = uint2(_18697, _18693 + (_18697 * 1664525u));
                        uint2 _18710 = _36569 ^ (_36569 >> uint2(16u));
                        uint2 _18724 = (uint2(_18567 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18726 = _18724.y;
                        uint _18730 = _18724.x + (_18726 * 1664525u);
                        uint2 _36570 = uint2(_18730, _18726 + (_18730 * 1664525u));
                        uint2 _18743 = _36570 ^ (_36570 >> uint2(16u));
                        uint _18745 = _18743.y;
                        uint _18749 = _18743.x + (_18745 * 1664525u);
                        uint2 _36571 = uint2(_18749, _18745 + (_18749 * 1664525u));
                        uint2 _18762 = _36571 ^ (_36571 >> uint2(16u));
                        uint2 _18776 = (uint2(_18567 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18778 = _18776.y;
                        uint _18782 = _18776.x + (_18778 * 1664525u);
                        uint2 _36572 = uint2(_18782, _18778 + (_18782 * 1664525u));
                        uint2 _18795 = _36572 ^ (_36572 >> uint2(16u));
                        uint _18797 = _18795.y;
                        uint _18801 = _18795.x + (_18797 * 1664525u);
                        uint2 _36573 = uint2(_18801, _18797 + (_18801 * 1664525u));
                        uint2 _18814 = _36573 ^ (_36573 >> uint2(16u));
                        float _18602 = _18575.x;
                        float _18611 = mix(mix(float((_18658.x ^ _18658.y) >> 8u) * 5.9604644775390625e-08, float((_18710.x ^ _18710.y) >> 8u) * 5.9604644775390625e-08, _18602), mix(float((_18762.x ^ _18762.y) >> 8u) * 5.9604644775390625e-08, float((_18814.x ^ _18814.y) >> 8u) * 5.9604644775390625e-08, _18602), _18575.y);
                        float2 _17526 = (_4639._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _18834 = fract(_17526);
                        int2 _18837 = int2(floor(_17526));
                        float2 _18845 = (_18834 * _18834) * (float2(3.0) - (_18834 * 2.0));
                        uint2 _18890 = (uint2(_18837) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18892 = _18890.y;
                        uint _18896 = _18890.x + (_18892 * 1664525u);
                        uint2 _36574 = uint2(_18896, _18892 + (_18896 * 1664525u));
                        uint2 _18909 = _36574 ^ (_36574 >> uint2(16u));
                        uint _18911 = _18909.y;
                        uint _18915 = _18909.x + (_18911 * 1664525u);
                        uint2 _36575 = uint2(_18915, _18911 + (_18915 * 1664525u));
                        uint2 _18928 = _36575 ^ (_36575 >> uint2(16u));
                        uint2 _18942 = (uint2(_18837 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18944 = _18942.y;
                        uint _18948 = _18942.x + (_18944 * 1664525u);
                        uint2 _36576 = uint2(_18948, _18944 + (_18948 * 1664525u));
                        uint2 _18961 = _36576 ^ (_36576 >> uint2(16u));
                        uint _18963 = _18961.y;
                        uint _18967 = _18961.x + (_18963 * 1664525u);
                        uint2 _36577 = uint2(_18967, _18963 + (_18967 * 1664525u));
                        uint2 _18980 = _36577 ^ (_36577 >> uint2(16u));
                        uint2 _18994 = (uint2(_18837 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18996 = _18994.y;
                        uint _19000 = _18994.x + (_18996 * 1664525u);
                        uint2 _36578 = uint2(_19000, _18996 + (_19000 * 1664525u));
                        uint2 _19013 = _36578 ^ (_36578 >> uint2(16u));
                        uint _19015 = _19013.y;
                        uint _19019 = _19013.x + (_19015 * 1664525u);
                        uint2 _36579 = uint2(_19019, _19015 + (_19019 * 1664525u));
                        uint2 _19032 = _36579 ^ (_36579 >> uint2(16u));
                        uint2 _19046 = (uint2(_18837 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19048 = _19046.y;
                        uint _19052 = _19046.x + (_19048 * 1664525u);
                        uint2 _36580 = uint2(_19052, _19048 + (_19052 * 1664525u));
                        uint2 _19065 = _36580 ^ (_36580 >> uint2(16u));
                        uint _19067 = _19065.y;
                        uint _19071 = _19065.x + (_19067 * 1664525u);
                        uint2 _36581 = uint2(_19071, _19067 + (_19071 * 1664525u));
                        uint2 _19084 = _36581 ^ (_36581 >> uint2(16u));
                        float _18872 = _18845.x;
                        float _17530 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _18611), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _18611), _17494) * (1.0 - _17506)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_18928.x ^ _18928.y) >> 8u) * 5.9604644775390625e-08, float((_18980.x ^ _18980.y) >> 8u) * 5.9604644775390625e-08, _18872), mix(float((_19032.x ^ _19032.y) >> 8u) * 5.9604644775390625e-08, float((_19084.x ^ _19084.y) >> 8u) * 5.9604644775390625e-08, _18872), _18845.y)));
                        float2 _17532 = _4639._m0.xy * 0.23299999535083770751953125;
                        float2 _19099 = dfdx(_17532);
                        float2 _19101 = dfdy(_17532);
                        float _19106 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _19120 = (0.5 * exp2(log2(fast::max(fast::max(length(_19099), length(_19101)) * _19106, 1.0)))) / _19106;
                        float2 _19128 = fast::clamp(fract(_17532), float2(_19120), float2(1.0 - _19120));
                        float3 _19143 = _1172.sample(_1172Smplr, float2(_19128.x, _19128.y * 0.5), gradient2d(_19099 * float2(1.0, 0.5), _19101 * float2(1.0, 0.5))).xyz;
                        float2 _17542 = (float2(_4639._m0.y, -_4639._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _19153 = dfdx(_17542);
                        float2 _19155 = dfdy(_17542);
                        float _19160 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _19174 = (0.5 * exp2(log2(fast::max(fast::max(length(_19153), length(_19155)) * _19160, 1.0)))) / _19160;
                        float2 _19182 = fast::clamp(fract(_17542), float2(_19174), float2(1.0 - _19174));
                        float2 _17556 = float2(1.0) / float2(int2(_1176.get_width(), _1176.get_height()));
                        float2 _17561 = float2(_17556.x, 0.0);
                        float2 _17578 = float2(0.0, _17556.y);
                        float _17596 = floor((_17473.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _17617 = (_4639._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _19212 = fract(_17617);
                        int2 _19215 = int2(floor(_17617));
                        float2 _19223 = (_19212 * _19212) * (float2(3.0) - (_19212 * 2.0));
                        uint2 _19268 = (uint2(_19215) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19270 = _19268.y;
                        uint _19274 = _19268.x + (_19270 * 1664525u);
                        uint2 _36582 = uint2(_19274, _19270 + (_19274 * 1664525u));
                        uint2 _19287 = _36582 ^ (_36582 >> uint2(16u));
                        uint _19289 = _19287.y;
                        uint _19293 = _19287.x + (_19289 * 1664525u);
                        uint2 _36583 = uint2(_19293, _19289 + (_19293 * 1664525u));
                        uint2 _19306 = _36583 ^ (_36583 >> uint2(16u));
                        uint2 _19320 = (uint2(_19215 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19322 = _19320.y;
                        uint _19326 = _19320.x + (_19322 * 1664525u);
                        uint2 _36584 = uint2(_19326, _19322 + (_19326 * 1664525u));
                        uint2 _19339 = _36584 ^ (_36584 >> uint2(16u));
                        uint _19341 = _19339.y;
                        uint _19345 = _19339.x + (_19341 * 1664525u);
                        uint2 _36585 = uint2(_19345, _19341 + (_19345 * 1664525u));
                        uint2 _19358 = _36585 ^ (_36585 >> uint2(16u));
                        uint2 _19372 = (uint2(_19215 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19374 = _19372.y;
                        uint _19378 = _19372.x + (_19374 * 1664525u);
                        uint2 _36586 = uint2(_19378, _19374 + (_19378 * 1664525u));
                        uint2 _19391 = _36586 ^ (_36586 >> uint2(16u));
                        uint _19393 = _19391.y;
                        uint _19397 = _19391.x + (_19393 * 1664525u);
                        uint2 _36587 = uint2(_19397, _19393 + (_19397 * 1664525u));
                        uint2 _19410 = _36587 ^ (_36587 >> uint2(16u));
                        uint2 _19424 = (uint2(_19215 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19426 = _19424.y;
                        uint _19430 = _19424.x + (_19426 * 1664525u);
                        uint2 _36588 = uint2(_19430, _19426 + (_19430 * 1664525u));
                        uint2 _19443 = _36588 ^ (_36588 >> uint2(16u));
                        uint _19445 = _19443.y;
                        uint _19449 = _19443.x + (_19445 * 1664525u);
                        uint2 _36589 = uint2(_19449, _19445 + (_19449 * 1664525u));
                        uint2 _19462 = _36589 ^ (_36589 >> uint2(16u));
                        float _19250 = _19223.x;
                        float _17621 = ((_17501 - _17491) * ((dot(float2(_1176.sample(_1176Smplr, (_17470 + _17561)).z - _1176.sample(_1176Smplr, (_17470 - _17561)).z, _1176.sample(_1176Smplr, (_17470 - _17578)).z - _1176.sample(_1176Smplr, (_17470 + _17578)).z), float2(-sin(_17596), cos(_17596))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_19306.x ^ _19306.y) >> 8u) * 5.9604644775390625e-08, float((_19358.x ^ _19358.y) >> 8u) * 5.9604644775390625e-08, _19250), mix(float((_19410.x ^ _19410.y) >> 8u) * 5.9604644775390625e-08, float((_19462.x ^ _19462.y) >> 8u) * 5.9604644775390625e-08, _19250), _19223.y) - 0.5));
                        float _17624 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _17501);
                        float2 _17638 = (_4639._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _19482 = fract(_17638);
                        int2 _19485 = int2(floor(_17638));
                        float2 _19493 = (_19482 * _19482) * (float2(3.0) - (_19482 * 2.0));
                        uint2 _19538 = (uint2(_19485) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19540 = _19538.y;
                        uint _19544 = _19538.x + (_19540 * 1664525u);
                        uint2 _36590 = uint2(_19544, _19540 + (_19544 * 1664525u));
                        uint2 _19557 = _36590 ^ (_36590 >> uint2(16u));
                        uint _19559 = _19557.y;
                        uint _19563 = _19557.x + (_19559 * 1664525u);
                        uint2 _36591 = uint2(_19563, _19559 + (_19563 * 1664525u));
                        uint2 _19576 = _36591 ^ (_36591 >> uint2(16u));
                        uint2 _19590 = (uint2(_19485 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19592 = _19590.y;
                        uint _19596 = _19590.x + (_19592 * 1664525u);
                        uint2 _36592 = uint2(_19596, _19592 + (_19596 * 1664525u));
                        uint2 _19609 = _36592 ^ (_36592 >> uint2(16u));
                        uint _19611 = _19609.y;
                        uint _19615 = _19609.x + (_19611 * 1664525u);
                        uint2 _36593 = uint2(_19615, _19611 + (_19615 * 1664525u));
                        uint2 _19628 = _36593 ^ (_36593 >> uint2(16u));
                        uint2 _19642 = (uint2(_19485 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19644 = _19642.y;
                        uint _19648 = _19642.x + (_19644 * 1664525u);
                        uint2 _36594 = uint2(_19648, _19644 + (_19648 * 1664525u));
                        uint2 _19661 = _36594 ^ (_36594 >> uint2(16u));
                        uint _19663 = _19661.y;
                        uint _19667 = _19661.x + (_19663 * 1664525u);
                        uint2 _36595 = uint2(_19667, _19663 + (_19667 * 1664525u));
                        uint2 _19680 = _36595 ^ (_36595 >> uint2(16u));
                        uint2 _19694 = (uint2(_19485 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19696 = _19694.y;
                        uint _19700 = _19694.x + (_19696 * 1664525u);
                        uint2 _36596 = uint2(_19700, _19696 + (_19700 * 1664525u));
                        uint2 _19713 = _36596 ^ (_36596 >> uint2(16u));
                        uint _19715 = _19713.y;
                        uint _19719 = _19713.x + (_19715 * 1664525u);
                        uint2 _36597 = uint2(_19719, _19715 + (_19719 * 1664525u));
                        uint2 _19732 = _36597 ^ (_36597 >> uint2(16u));
                        float _19520 = _19493.x;
                        float2 _17653 = (_4639._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _19752 = fract(_17653);
                        int2 _19755 = int2(floor(_17653));
                        float2 _19763 = (_19752 * _19752) * (float2(3.0) - (_19752 * 2.0));
                        uint2 _19808 = (uint2(_19755) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19810 = _19808.y;
                        uint _19814 = _19808.x + (_19810 * 1664525u);
                        uint2 _36598 = uint2(_19814, _19810 + (_19814 * 1664525u));
                        uint2 _19827 = _36598 ^ (_36598 >> uint2(16u));
                        uint _19829 = _19827.y;
                        uint _19833 = _19827.x + (_19829 * 1664525u);
                        uint2 _36599 = uint2(_19833, _19829 + (_19833 * 1664525u));
                        uint2 _19846 = _36599 ^ (_36599 >> uint2(16u));
                        uint2 _19860 = (uint2(_19755 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19862 = _19860.y;
                        uint _19866 = _19860.x + (_19862 * 1664525u);
                        uint2 _36600 = uint2(_19866, _19862 + (_19866 * 1664525u));
                        uint2 _19879 = _36600 ^ (_36600 >> uint2(16u));
                        uint _19881 = _19879.y;
                        uint _19885 = _19879.x + (_19881 * 1664525u);
                        uint2 _36601 = uint2(_19885, _19881 + (_19885 * 1664525u));
                        uint2 _19898 = _36601 ^ (_36601 >> uint2(16u));
                        uint2 _19912 = (uint2(_19755 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19914 = _19912.y;
                        uint _19918 = _19912.x + (_19914 * 1664525u);
                        uint2 _36602 = uint2(_19918, _19914 + (_19918 * 1664525u));
                        uint2 _19931 = _36602 ^ (_36602 >> uint2(16u));
                        uint _19933 = _19931.y;
                        uint _19937 = _19931.x + (_19933 * 1664525u);
                        uint2 _36603 = uint2(_19937, _19933 + (_19937 * 1664525u));
                        uint2 _19950 = _36603 ^ (_36603 >> uint2(16u));
                        uint2 _19964 = (uint2(_19755 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19966 = _19964.y;
                        uint _19970 = _19964.x + (_19966 * 1664525u);
                        uint2 _36604 = uint2(_19970, _19966 + (_19970 * 1664525u));
                        uint2 _19983 = _36604 ^ (_36604 >> uint2(16u));
                        uint _19985 = _19983.y;
                        uint _19989 = _19983.x + (_19985 * 1664525u);
                        uint2 _36605 = uint2(_19989, _19985 + (_19989 * 1664525u));
                        uint2 _20002 = _36605 ^ (_36605 >> uint2(16u));
                        float _19790 = _19763.x;
                        float2 _17659 = (_4639._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _20022 = fract(_17659);
                        int2 _20025 = int2(floor(_17659));
                        float2 _20033 = (_20022 * _20022) * (float2(3.0) - (_20022 * 2.0));
                        uint2 _20078 = (uint2(_20025) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20080 = _20078.y;
                        uint _20084 = _20078.x + (_20080 * 1664525u);
                        uint2 _36606 = uint2(_20084, _20080 + (_20084 * 1664525u));
                        uint2 _20097 = _36606 ^ (_36606 >> uint2(16u));
                        uint _20099 = _20097.y;
                        uint _20103 = _20097.x + (_20099 * 1664525u);
                        uint2 _36607 = uint2(_20103, _20099 + (_20103 * 1664525u));
                        uint2 _20116 = _36607 ^ (_36607 >> uint2(16u));
                        uint2 _20130 = (uint2(_20025 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20132 = _20130.y;
                        uint _20136 = _20130.x + (_20132 * 1664525u);
                        uint2 _36608 = uint2(_20136, _20132 + (_20136 * 1664525u));
                        uint2 _20149 = _36608 ^ (_36608 >> uint2(16u));
                        uint _20151 = _20149.y;
                        uint _20155 = _20149.x + (_20151 * 1664525u);
                        uint2 _36609 = uint2(_20155, _20151 + (_20155 * 1664525u));
                        uint2 _20168 = _36609 ^ (_36609 >> uint2(16u));
                        uint2 _20182 = (uint2(_20025 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20184 = _20182.y;
                        uint _20188 = _20182.x + (_20184 * 1664525u);
                        uint2 _36610 = uint2(_20188, _20184 + (_20188 * 1664525u));
                        uint2 _20201 = _36610 ^ (_36610 >> uint2(16u));
                        uint _20203 = _20201.y;
                        uint _20207 = _20201.x + (_20203 * 1664525u);
                        uint2 _36611 = uint2(_20207, _20203 + (_20207 * 1664525u));
                        uint2 _20220 = _36611 ^ (_36611 >> uint2(16u));
                        uint2 _20234 = (uint2(_20025 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20236 = _20234.y;
                        uint _20240 = _20234.x + (_20236 * 1664525u);
                        uint2 _36612 = uint2(_20240, _20236 + (_20240 * 1664525u));
                        uint2 _20253 = _36612 ^ (_36612 >> uint2(16u));
                        uint _20255 = _20253.y;
                        uint _20259 = _20253.x + (_20255 * 1664525u);
                        uint2 _36613 = uint2(_20259, _20255 + (_20259 * 1664525u));
                        uint2 _20272 = _36613 ^ (_36613 >> uint2(16u));
                        float _20060 = _20033.x;
                        float _17676 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_17621))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _17501))) * _17624) * _17506) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_19846.x ^ _19846.y) >> 8u) * 5.9604644775390625e-08, float((_19898.x ^ _19898.y) >> 8u) * 5.9604644775390625e-08, _19790), mix(float((_19950.x ^ _19950.y) >> 8u) * 5.9604644775390625e-08, float((_20002.x ^ _20002.y) >> 8u) * 5.9604644775390625e-08, _19790), _19763.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_20116.x ^ _20116.y) >> 8u) * 5.9604644775390625e-08, float((_20168.x ^ _20168.y) >> 8u) * 5.9604644775390625e-08, _20060), mix(float((_20220.x ^ _20220.y) >> 8u) * 5.9604644775390625e-08, float((_20272.x ^ _20272.y) >> 8u) * 5.9604644775390625e-08, _20060), _20033.y)));
                        float3 _17681 = (_19143 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1172.sample(_1172Smplr, float2(_19182.x, _19182.y * 0.5), gradient2d(_19153 * float2(1.0, 0.5), _19155 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_17621 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_17621 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_19576.x ^ _19576.y) >> 8u) * 5.9604644775390625e-08, float((_19628.x ^ _19628.y) >> 8u) * 5.9604644775390625e-08, _19520), mix(float((_19680.x ^ _19680.y) >> 8u) * 5.9604644775390625e-08, float((_19732.x ^ _19732.y) >> 8u) * 5.9604644775390625e-08, _19520), _19493.y))) * _17624) * _17506)));
                        float3 _17688 = mix(_17681, _17681 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _17676));
                        float _17702 = _17466.x;
                        float _17709 = _17466.y;
                        float _17721 = _17473.w * 63.75;
                        float2 _17725 = (_4639._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _20292 = fract(_17725);
                        int2 _20295 = int2(floor(_17725));
                        float2 _20303 = (_20292 * _20292) * (float2(3.0) - (_20292 * 2.0));
                        uint2 _20348 = (uint2(_20295) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20350 = _20348.y;
                        uint _20354 = _20348.x + (_20350 * 1664525u);
                        uint2 _36615 = uint2(_20354, _20350 + (_20354 * 1664525u));
                        uint2 _20367 = _36615 ^ (_36615 >> uint2(16u));
                        uint _20369 = _20367.y;
                        uint _20373 = _20367.x + (_20369 * 1664525u);
                        uint2 _36616 = uint2(_20373, _20369 + (_20373 * 1664525u));
                        uint2 _20386 = _36616 ^ (_36616 >> uint2(16u));
                        uint2 _20400 = (uint2(_20295 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20402 = _20400.y;
                        uint _20406 = _20400.x + (_20402 * 1664525u);
                        uint2 _36617 = uint2(_20406, _20402 + (_20406 * 1664525u));
                        uint2 _20419 = _36617 ^ (_36617 >> uint2(16u));
                        uint _20421 = _20419.y;
                        uint _20425 = _20419.x + (_20421 * 1664525u);
                        uint2 _36618 = uint2(_20425, _20421 + (_20425 * 1664525u));
                        uint2 _20438 = _36618 ^ (_36618 >> uint2(16u));
                        uint2 _20452 = (uint2(_20295 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20454 = _20452.y;
                        uint _20458 = _20452.x + (_20454 * 1664525u);
                        uint2 _36619 = uint2(_20458, _20454 + (_20458 * 1664525u));
                        uint2 _20471 = _36619 ^ (_36619 >> uint2(16u));
                        uint _20473 = _20471.y;
                        uint _20477 = _20471.x + (_20473 * 1664525u);
                        uint2 _36620 = uint2(_20477, _20473 + (_20477 * 1664525u));
                        uint2 _20490 = _36620 ^ (_36620 >> uint2(16u));
                        uint2 _20504 = (uint2(_20295 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20506 = _20504.y;
                        uint _20510 = _20504.x + (_20506 * 1664525u);
                        uint2 _36621 = uint2(_20510, _20506 + (_20510 * 1664525u));
                        uint2 _20523 = _36621 ^ (_36621 >> uint2(16u));
                        uint _20525 = _20523.y;
                        uint _20529 = _20523.x + (_20525 * 1664525u);
                        uint2 _36622 = uint2(_20529, _20525 + (_20529 * 1664525u));
                        uint2 _20542 = _36622 ^ (_36622 >> uint2(16u));
                        float _20330 = _20303.x;
                        float _17728 = (mix(mix(float((_20386.x ^ _20386.y) >> 8u) * 5.9604644775390625e-08, float((_20438.x ^ _20438.y) >> 8u) * 5.9604644775390625e-08, _20330), mix(float((_20490.x ^ _20490.y) >> 8u) * 5.9604644775390625e-08, float((_20542.x ^ _20542.y) >> 8u) * 5.9604644775390625e-08, _20330), _20303.y) - 0.5) * 1.60000002384185791015625;
                        float _17739 = (1.0 - smoothstep(1.0 + _17728, 3.0 + _17728, _17721)) * (1.0 - step(60.0, _17721));
                        float3 _17751 = fast::normalize(_4639._m1);
                        float2 _17755 = (_4639._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _20562 = fract(_17755);
                        int2 _20565 = int2(floor(_17755));
                        float2 _20573 = (_20562 * _20562) * (float2(3.0) - (_20562 * 2.0));
                        uint2 _20618 = (uint2(_20565) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20620 = _20618.y;
                        uint _20624 = _20618.x + (_20620 * 1664525u);
                        uint2 _36623 = uint2(_20624, _20620 + (_20624 * 1664525u));
                        uint2 _20637 = _36623 ^ (_36623 >> uint2(16u));
                        uint _20639 = _20637.y;
                        uint _20643 = _20637.x + (_20639 * 1664525u);
                        uint2 _36624 = uint2(_20643, _20639 + (_20643 * 1664525u));
                        uint2 _20656 = _36624 ^ (_36624 >> uint2(16u));
                        uint2 _20670 = (uint2(_20565 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20672 = _20670.y;
                        uint _20676 = _20670.x + (_20672 * 1664525u);
                        uint2 _36625 = uint2(_20676, _20672 + (_20676 * 1664525u));
                        uint2 _20689 = _36625 ^ (_36625 >> uint2(16u));
                        uint _20691 = _20689.y;
                        uint _20695 = _20689.x + (_20691 * 1664525u);
                        uint2 _36626 = uint2(_20695, _20691 + (_20695 * 1664525u));
                        uint2 _20708 = _36626 ^ (_36626 >> uint2(16u));
                        uint2 _20722 = (uint2(_20565 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20724 = _20722.y;
                        uint _20728 = _20722.x + (_20724 * 1664525u);
                        uint2 _36627 = uint2(_20728, _20724 + (_20728 * 1664525u));
                        uint2 _20741 = _36627 ^ (_36627 >> uint2(16u));
                        uint _20743 = _20741.y;
                        uint _20747 = _20741.x + (_20743 * 1664525u);
                        uint2 _36628 = uint2(_20747, _20743 + (_20747 * 1664525u));
                        uint2 _20760 = _36628 ^ (_36628 >> uint2(16u));
                        uint2 _20774 = (uint2(_20565 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20776 = _20774.y;
                        uint _20780 = _20774.x + (_20776 * 1664525u);
                        uint2 _36629 = uint2(_20780, _20776 + (_20780 * 1664525u));
                        uint2 _20793 = _36629 ^ (_36629 >> uint2(16u));
                        uint _20795 = _20793.y;
                        uint _20799 = _20793.x + (_20795 * 1664525u);
                        uint2 _36630 = uint2(_20799, _20795 + (_20799 * 1664525u));
                        uint2 _20812 = _36630 ^ (_36630 >> uint2(16u));
                        float _20600 = _20573.x;
                        float2 _17762 = (_4639._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _20832 = fract(_17762);
                        int2 _20835 = int2(floor(_17762));
                        float2 _20843 = (_20832 * _20832) * (float2(3.0) - (_20832 * 2.0));
                        uint2 _20888 = (uint2(_20835) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20890 = _20888.y;
                        uint _20894 = _20888.x + (_20890 * 1664525u);
                        uint2 _36631 = uint2(_20894, _20890 + (_20894 * 1664525u));
                        uint2 _20907 = _36631 ^ (_36631 >> uint2(16u));
                        uint _20909 = _20907.y;
                        uint _20913 = _20907.x + (_20909 * 1664525u);
                        uint2 _36632 = uint2(_20913, _20909 + (_20913 * 1664525u));
                        uint2 _20926 = _36632 ^ (_36632 >> uint2(16u));
                        uint2 _20940 = (uint2(_20835 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20942 = _20940.y;
                        uint _20946 = _20940.x + (_20942 * 1664525u);
                        uint2 _36633 = uint2(_20946, _20942 + (_20946 * 1664525u));
                        uint2 _20959 = _36633 ^ (_36633 >> uint2(16u));
                        uint _20961 = _20959.y;
                        uint _20965 = _20959.x + (_20961 * 1664525u);
                        uint2 _36634 = uint2(_20965, _20961 + (_20965 * 1664525u));
                        uint2 _20978 = _36634 ^ (_36634 >> uint2(16u));
                        uint2 _20992 = (uint2(_20835 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20994 = _20992.y;
                        uint _20998 = _20992.x + (_20994 * 1664525u);
                        uint2 _36635 = uint2(_20998, _20994 + (_20998 * 1664525u));
                        uint2 _21011 = _36635 ^ (_36635 >> uint2(16u));
                        uint _21013 = _21011.y;
                        uint _21017 = _21011.x + (_21013 * 1664525u);
                        uint2 _36636 = uint2(_21017, _21013 + (_21017 * 1664525u));
                        uint2 _21030 = _36636 ^ (_36636 >> uint2(16u));
                        uint2 _21044 = (uint2(_20835 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21046 = _21044.y;
                        uint _21050 = _21044.x + (_21046 * 1664525u);
                        uint2 _36637 = uint2(_21050, _21046 + (_21050 * 1664525u));
                        uint2 _21063 = _36637 ^ (_36637 >> uint2(16u));
                        uint _21065 = _21063.y;
                        uint _21069 = _21063.x + (_21065 * 1664525u);
                        uint2 _36638 = uint2(_21069, _21065 + (_21069 * 1664525u));
                        uint2 _21082 = _36638 ^ (_36638 >> uint2(16u));
                        float _20870 = _20843.x;
                        float2 _17770 = (_4639._m0.xy * 9.0) + float2(71.0);
                        float2 _21102 = fract(_17770);
                        int2 _21105 = int2(floor(_17770));
                        float2 _21113 = (_21102 * _21102) * (float2(3.0) - (_21102 * 2.0));
                        uint2 _21158 = (uint2(_21105) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21160 = _21158.y;
                        uint _21164 = _21158.x + (_21160 * 1664525u);
                        uint2 _36639 = uint2(_21164, _21160 + (_21164 * 1664525u));
                        uint2 _21177 = _36639 ^ (_36639 >> uint2(16u));
                        uint _21179 = _21177.y;
                        uint _21183 = _21177.x + (_21179 * 1664525u);
                        uint2 _36640 = uint2(_21183, _21179 + (_21183 * 1664525u));
                        uint2 _21196 = _36640 ^ (_36640 >> uint2(16u));
                        uint2 _21210 = (uint2(_21105 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21212 = _21210.y;
                        uint _21216 = _21210.x + (_21212 * 1664525u);
                        uint2 _36641 = uint2(_21216, _21212 + (_21216 * 1664525u));
                        uint2 _21229 = _36641 ^ (_36641 >> uint2(16u));
                        uint _21231 = _21229.y;
                        uint _21235 = _21229.x + (_21231 * 1664525u);
                        uint2 _36642 = uint2(_21235, _21231 + (_21235 * 1664525u));
                        uint2 _21248 = _36642 ^ (_36642 >> uint2(16u));
                        uint2 _21262 = (uint2(_21105 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21264 = _21262.y;
                        uint _21268 = _21262.x + (_21264 * 1664525u);
                        uint2 _36643 = uint2(_21268, _21264 + (_21268 * 1664525u));
                        uint2 _21281 = _36643 ^ (_36643 >> uint2(16u));
                        uint _21283 = _21281.y;
                        uint _21287 = _21281.x + (_21283 * 1664525u);
                        uint2 _36644 = uint2(_21287, _21283 + (_21287 * 1664525u));
                        uint2 _21300 = _36644 ^ (_36644 >> uint2(16u));
                        uint2 _21314 = (uint2(_21105 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21316 = _21314.y;
                        uint _21320 = _21314.x + (_21316 * 1664525u);
                        uint2 _36645 = uint2(_21320, _21316 + (_21320 * 1664525u));
                        uint2 _21333 = _36645 ^ (_36645 >> uint2(16u));
                        uint _21335 = _21333.y;
                        uint _21339 = _21333.x + (_21335 * 1664525u);
                        uint2 _36646 = uint2(_21339, _21335 + (_21339 * 1664525u));
                        uint2 _21352 = _36646 ^ (_36646 >> uint2(16u));
                        float _21140 = _21113.x;
                        float _17774 = (((mix(mix(float((_20656.x ^ _20656.y) >> 8u) * 5.9604644775390625e-08, float((_20708.x ^ _20708.y) >> 8u) * 5.9604644775390625e-08, _20600), mix(float((_20760.x ^ _20760.y) >> 8u) * 5.9604644775390625e-08, float((_20812.x ^ _20812.y) >> 8u) * 5.9604644775390625e-08, _20600), _20573.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_20926.x ^ _20926.y) >> 8u) * 5.9604644775390625e-08, float((_20978.x ^ _20978.y) >> 8u) * 5.9604644775390625e-08, _20870), mix(float((_21030.x ^ _21030.y) >> 8u) * 5.9604644775390625e-08, float((_21082.x ^ _21082.y) >> 8u) * 5.9604644775390625e-08, _20870), _20843.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_21196.x ^ _21196.y) >> 8u) * 5.9604644775390625e-08, float((_21248.x ^ _21248.y) >> 8u) * 5.9604644775390625e-08, _21140), mix(float((_21300.x ^ _21300.y) >> 8u) * 5.9604644775390625e-08, float((_21352.x ^ _21352.y) >> 8u) * 5.9604644775390625e-08, _21140), _21113.y) - 0.5) * 0.02999999932944774627685546875);
                        float _17777 = _17751.z;
                        float _17780 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _17777 + fast::clamp(_17774, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _17784 = powr(abs(_17751.xy), float2(4.0));
                        float2 _17793 = _17784 / float2((_17784.x + _17784.y) + 9.9999997473787516355514526367188e-05);
                        float _17799 = _17793.x;
                        float _17800 = mix(_4639._m0.y, _4639._m0.x, _17799);
                        float2 _17811 = float2(_4639._m0.xz);
                        float2 _17812 = _17811 * 0.20000000298023223876953125;
                        float2 _21367 = dfdx(_17812);
                        float2 _21369 = dfdy(_17812);
                        float _21374 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21388 = (0.5 * exp2(log2(fast::max(fast::max(length(_21367), length(_21369)) * _21374, 1.0)))) / _21374;
                        float2 _21396 = fast::clamp(fract(_17812), float2(_21388), float2(1.0 - _21388));
                        float2 _17818 = float2(_4639._m0.yz);
                        float2 _17819 = _17818 * 0.20000000298023223876953125;
                        float2 _21421 = dfdx(_17819);
                        float2 _21423 = dfdy(_17819);
                        float _21428 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21442 = (0.5 * exp2(log2(fast::max(fast::max(length(_21421), length(_21423)) * _21428, 1.0)))) / _21428;
                        float2 _21450 = fast::clamp(fract(_17819), float2(_21442), float2(1.0 - _21442));
                        float3 _17823 = float3(_17799);
                        float2 _17826 = _4639._m0.xy * 0.20000000298023223876953125;
                        float2 _21475 = dfdx(_17826);
                        float2 _21477 = dfdy(_17826);
                        float _21482 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21496 = (0.5 * exp2(log2(fast::max(fast::max(length(_21475), length(_21477)) * _21482, 1.0)))) / _21482;
                        float2 _21504 = fast::clamp(fract(_17826), float2(_21496), float2(1.0 - _21496));
                        float3 _17829 = float3(smoothstep(0.5, 0.800000011920928955078125, _17777));
                        float2 _17838 = (_17811 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _21529 = dfdx(_17838);
                        float2 _21531 = dfdy(_17838);
                        float _21536 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21550 = (0.5 * exp2(log2(fast::max(fast::max(length(_21529), length(_21531)) * _21536, 1.0)))) / _21536;
                        float2 _21558 = fast::clamp(fract(_17838), float2(_21550), float2(1.0 - _21550));
                        float2 _17847 = (_17818 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _21583 = dfdx(_17847);
                        float2 _21585 = dfdy(_17847);
                        float _21590 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21604 = (0.5 * exp2(log2(fast::max(fast::max(length(_21583), length(_21585)) * _21590, 1.0)))) / _21590;
                        float2 _21612 = fast::clamp(fract(_17847), float2(_21604), float2(1.0 - _21604));
                        float2 _17856 = (_4639._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _21637 = dfdx(_17856);
                        float2 _21639 = dfdy(_17856);
                        float _21644 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21658 = (0.5 * exp2(log2(fast::max(fast::max(length(_21637), length(_21639)) * _21644, 1.0)))) / _21644;
                        float2 _21666 = fast::clamp(fract(_17856), float2(_21658), float2(1.0 - _21658));
                        float2 _17864 = (_4639._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _21696 = fract(_17864);
                        int2 _21699 = int2(floor(_17864));
                        float2 _21707 = (_21696 * _21696) * (float2(3.0) - (_21696 * 2.0));
                        uint2 _21752 = (uint2(_21699) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21754 = _21752.y;
                        uint _21758 = _21752.x + (_21754 * 1664525u);
                        uint2 _36647 = uint2(_21758, _21754 + (_21758 * 1664525u));
                        uint2 _21771 = _36647 ^ (_36647 >> uint2(16u));
                        uint _21773 = _21771.y;
                        uint _21777 = _21771.x + (_21773 * 1664525u);
                        uint2 _36648 = uint2(_21777, _21773 + (_21777 * 1664525u));
                        uint2 _21790 = _36648 ^ (_36648 >> uint2(16u));
                        uint2 _21804 = (uint2(_21699 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21806 = _21804.y;
                        uint _21810 = _21804.x + (_21806 * 1664525u);
                        uint2 _36649 = uint2(_21810, _21806 + (_21810 * 1664525u));
                        uint2 _21823 = _36649 ^ (_36649 >> uint2(16u));
                        uint _21825 = _21823.y;
                        uint _21829 = _21823.x + (_21825 * 1664525u);
                        uint2 _36650 = uint2(_21829, _21825 + (_21829 * 1664525u));
                        uint2 _21842 = _36650 ^ (_36650 >> uint2(16u));
                        uint2 _21856 = (uint2(_21699 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21858 = _21856.y;
                        uint _21862 = _21856.x + (_21858 * 1664525u);
                        uint2 _36651 = uint2(_21862, _21858 + (_21862 * 1664525u));
                        uint2 _21875 = _36651 ^ (_36651 >> uint2(16u));
                        uint _21877 = _21875.y;
                        uint _21881 = _21875.x + (_21877 * 1664525u);
                        uint2 _36652 = uint2(_21881, _21877 + (_21881 * 1664525u));
                        uint2 _21894 = _36652 ^ (_36652 >> uint2(16u));
                        uint2 _21908 = (uint2(_21699 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21910 = _21908.y;
                        uint _21914 = _21908.x + (_21910 * 1664525u);
                        uint2 _36653 = uint2(_21914, _21910 + (_21914 * 1664525u));
                        uint2 _21927 = _36653 ^ (_36653 >> uint2(16u));
                        uint _21929 = _21927.y;
                        uint _21933 = _21927.x + (_21929 * 1664525u);
                        uint2 _36654 = uint2(_21933, _21929 + (_21933 * 1664525u));
                        uint2 _21946 = _36654 ^ (_36654 >> uint2(16u));
                        float _21734 = _21707.x;
                        float2 _17877 = (float2(_4639._m0.x + _4639._m0.y, _4639._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _21966 = fract(_17877);
                        int2 _21969 = int2(floor(_17877));
                        float2 _21977 = (_21966 * _21966) * (float2(3.0) - (_21966 * 2.0));
                        uint2 _22022 = (uint2(_21969) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22024 = _22022.y;
                        uint _22028 = _22022.x + (_22024 * 1664525u);
                        uint2 _36655 = uint2(_22028, _22024 + (_22028 * 1664525u));
                        uint2 _22041 = _36655 ^ (_36655 >> uint2(16u));
                        uint _22043 = _22041.y;
                        uint _22047 = _22041.x + (_22043 * 1664525u);
                        uint2 _36656 = uint2(_22047, _22043 + (_22047 * 1664525u));
                        uint2 _22060 = _36656 ^ (_36656 >> uint2(16u));
                        uint2 _22074 = (uint2(_21969 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22076 = _22074.y;
                        uint _22080 = _22074.x + (_22076 * 1664525u);
                        uint2 _36657 = uint2(_22080, _22076 + (_22080 * 1664525u));
                        uint2 _22093 = _36657 ^ (_36657 >> uint2(16u));
                        uint _22095 = _22093.y;
                        uint _22099 = _22093.x + (_22095 * 1664525u);
                        uint2 _36658 = uint2(_22099, _22095 + (_22099 * 1664525u));
                        uint2 _22112 = _36658 ^ (_36658 >> uint2(16u));
                        uint2 _22126 = (uint2(_21969 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22128 = _22126.y;
                        uint _22132 = _22126.x + (_22128 * 1664525u);
                        uint2 _36659 = uint2(_22132, _22128 + (_22132 * 1664525u));
                        uint2 _22145 = _36659 ^ (_36659 >> uint2(16u));
                        uint _22147 = _22145.y;
                        uint _22151 = _22145.x + (_22147 * 1664525u);
                        uint2 _36660 = uint2(_22151, _22147 + (_22151 * 1664525u));
                        uint2 _22164 = _36660 ^ (_36660 >> uint2(16u));
                        uint2 _22178 = (uint2(_21969 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22180 = _22178.y;
                        uint _22184 = _22178.x + (_22180 * 1664525u);
                        uint2 _36661 = uint2(_22184, _22180 + (_22184 * 1664525u));
                        uint2 _22197 = _36661 ^ (_36661 >> uint2(16u));
                        uint _22199 = _22197.y;
                        uint _22203 = _22197.x + (_22199 * 1664525u);
                        uint2 _36662 = uint2(_22203, _22199 + (_22203 * 1664525u));
                        uint2 _22216 = _36662 ^ (_36662 >> uint2(16u));
                        float _22004 = _21977.x;
                        float2 _17900 = float2(_17800 * 0.17000000178813934326171875, _4639._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _22236 = fract(_17900);
                        int2 _22239 = int2(floor(_17900));
                        float2 _22247 = (_22236 * _22236) * (float2(3.0) - (_22236 * 2.0));
                        uint2 _22292 = (uint2(_22239) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22294 = _22292.y;
                        uint _22298 = _22292.x + (_22294 * 1664525u);
                        uint2 _36663 = uint2(_22298, _22294 + (_22298 * 1664525u));
                        uint2 _22311 = _36663 ^ (_36663 >> uint2(16u));
                        uint _22313 = _22311.y;
                        uint _22317 = _22311.x + (_22313 * 1664525u);
                        uint2 _36664 = uint2(_22317, _22313 + (_22317 * 1664525u));
                        uint2 _22330 = _36664 ^ (_36664 >> uint2(16u));
                        uint2 _22344 = (uint2(_22239 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22346 = _22344.y;
                        uint _22350 = _22344.x + (_22346 * 1664525u);
                        uint2 _36665 = uint2(_22350, _22346 + (_22350 * 1664525u));
                        uint2 _22363 = _36665 ^ (_36665 >> uint2(16u));
                        uint _22365 = _22363.y;
                        uint _22369 = _22363.x + (_22365 * 1664525u);
                        uint2 _36666 = uint2(_22369, _22365 + (_22369 * 1664525u));
                        uint2 _22382 = _36666 ^ (_36666 >> uint2(16u));
                        uint2 _22396 = (uint2(_22239 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22398 = _22396.y;
                        uint _22402 = _22396.x + (_22398 * 1664525u);
                        uint2 _36667 = uint2(_22402, _22398 + (_22402 * 1664525u));
                        uint2 _22415 = _36667 ^ (_36667 >> uint2(16u));
                        uint _22417 = _22415.y;
                        uint _22421 = _22415.x + (_22417 * 1664525u);
                        uint2 _36668 = uint2(_22421, _22417 + (_22421 * 1664525u));
                        uint2 _22434 = _36668 ^ (_36668 >> uint2(16u));
                        uint2 _22448 = (uint2(_22239 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22450 = _22448.y;
                        uint _22454 = _22448.x + (_22450 * 1664525u);
                        uint2 _36669 = uint2(_22454, _22450 + (_22454 * 1664525u));
                        uint2 _22467 = _36669 ^ (_36669 >> uint2(16u));
                        uint _22469 = _22467.y;
                        uint _22473 = _22467.x + (_22469 * 1664525u);
                        uint2 _36670 = uint2(_22473, _22469 + (_22473 * 1664525u));
                        uint2 _22486 = _36670 ^ (_36670 >> uint2(16u));
                        float _22274 = _22247.x;
                        float2 _17911 = float2(_17800 * 0.300000011920928955078125, 3.0);
                        float2 _22506 = fract(_17911);
                        int2 _22509 = int2(floor(_17911));
                        float2 _22517 = (_22506 * _22506) * (float2(3.0) - (_22506 * 2.0));
                        uint2 _22562 = (uint2(_22509) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22564 = _22562.y;
                        uint _22568 = _22562.x + (_22564 * 1664525u);
                        uint2 _36671 = uint2(_22568, _22564 + (_22568 * 1664525u));
                        uint2 _22581 = _36671 ^ (_36671 >> uint2(16u));
                        uint _22583 = _22581.y;
                        uint _22587 = _22581.x + (_22583 * 1664525u);
                        uint2 _36672 = uint2(_22587, _22583 + (_22587 * 1664525u));
                        uint2 _22600 = _36672 ^ (_36672 >> uint2(16u));
                        uint2 _22614 = (uint2(_22509 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22616 = _22614.y;
                        uint _22620 = _22614.x + (_22616 * 1664525u);
                        uint2 _36673 = uint2(_22620, _22616 + (_22620 * 1664525u));
                        uint2 _22633 = _36673 ^ (_36673 >> uint2(16u));
                        uint _22635 = _22633.y;
                        uint _22639 = _22633.x + (_22635 * 1664525u);
                        uint2 _36674 = uint2(_22639, _22635 + (_22639 * 1664525u));
                        uint2 _22652 = _36674 ^ (_36674 >> uint2(16u));
                        uint2 _22666 = (uint2(_22509 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22668 = _22666.y;
                        uint _22672 = _22666.x + (_22668 * 1664525u);
                        uint2 _36675 = uint2(_22672, _22668 + (_22672 * 1664525u));
                        uint2 _22685 = _36675 ^ (_36675 >> uint2(16u));
                        uint _22687 = _22685.y;
                        uint _22691 = _22685.x + (_22687 * 1664525u);
                        uint2 _36676 = uint2(_22691, _22687 + (_22691 * 1664525u));
                        uint2 _22704 = _36676 ^ (_36676 >> uint2(16u));
                        uint2 _22718 = (uint2(_22509 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22720 = _22718.y;
                        uint _22724 = _22718.x + (_22720 * 1664525u);
                        uint2 _36677 = uint2(_22724, _22720 + (_22724 * 1664525u));
                        uint2 _22737 = _36677 ^ (_36677 >> uint2(16u));
                        uint _22739 = _22737.y;
                        uint _22743 = _22737.x + (_22739 * 1664525u);
                        uint2 _36678 = uint2(_22743, _22739 + (_22743 * 1664525u));
                        uint2 _22756 = _36678 ^ (_36678 >> uint2(16u));
                        float _22544 = _22517.x;
                        float _17915 = fract(((_4639._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_22330.x ^ _22330.y) >> 8u) * 5.9604644775390625e-08, float((_22382.x ^ _22382.y) >> 8u) * 5.9604644775390625e-08, _22274), mix(float((_22434.x ^ _22434.y) >> 8u) * 5.9604644775390625e-08, float((_22486.x ^ _22486.y) >> 8u) * 5.9604644775390625e-08, _22274), _22247.y))) + (0.5 * mix(mix(float((_22600.x ^ _22600.y) >> 8u) * 5.9604644775390625e-08, float((_22652.x ^ _22652.y) >> 8u) * 5.9604644775390625e-08, _22544), mix(float((_22704.x ^ _22704.y) >> 8u) * 5.9604644775390625e-08, float((_22756.x ^ _22756.y) >> 8u) * 5.9604644775390625e-08, _22544), _22517.y)));
                        float2 _17924 = float2(_17800 * 0.3300000131130218505859375, _4639._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _22776 = fract(_17924);
                        int2 _22779 = int2(floor(_17924));
                        float2 _22787 = (_22776 * _22776) * (float2(3.0) - (_22776 * 2.0));
                        uint2 _22832 = (uint2(_22779) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22834 = _22832.y;
                        uint _22838 = _22832.x + (_22834 * 1664525u);
                        uint2 _36679 = uint2(_22838, _22834 + (_22838 * 1664525u));
                        uint2 _22851 = _36679 ^ (_36679 >> uint2(16u));
                        uint _22853 = _22851.y;
                        uint _22857 = _22851.x + (_22853 * 1664525u);
                        uint2 _36680 = uint2(_22857, _22853 + (_22857 * 1664525u));
                        uint2 _22870 = _36680 ^ (_36680 >> uint2(16u));
                        uint2 _22884 = (uint2(_22779 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22886 = _22884.y;
                        uint _22890 = _22884.x + (_22886 * 1664525u);
                        uint2 _36681 = uint2(_22890, _22886 + (_22890 * 1664525u));
                        uint2 _22903 = _36681 ^ (_36681 >> uint2(16u));
                        uint _22905 = _22903.y;
                        uint _22909 = _22903.x + (_22905 * 1664525u);
                        uint2 _36682 = uint2(_22909, _22905 + (_22909 * 1664525u));
                        uint2 _22922 = _36682 ^ (_36682 >> uint2(16u));
                        uint2 _22936 = (uint2(_22779 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22938 = _22936.y;
                        uint _22942 = _22936.x + (_22938 * 1664525u);
                        uint2 _36683 = uint2(_22942, _22938 + (_22942 * 1664525u));
                        uint2 _22955 = _36683 ^ (_36683 >> uint2(16u));
                        uint _22957 = _22955.y;
                        uint _22961 = _22955.x + (_22957 * 1664525u);
                        uint2 _36684 = uint2(_22961, _22957 + (_22961 * 1664525u));
                        uint2 _22974 = _36684 ^ (_36684 >> uint2(16u));
                        uint2 _22988 = (uint2(_22779 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22990 = _22988.y;
                        uint _22994 = _22988.x + (_22990 * 1664525u);
                        uint2 _36685 = uint2(_22994, _22990 + (_22994 * 1664525u));
                        uint2 _23007 = _36685 ^ (_36685 >> uint2(16u));
                        uint _23009 = _23007.y;
                        uint _23013 = _23007.x + (_23009 * 1664525u);
                        uint2 _36686 = uint2(_23013, _23009 + (_23013 * 1664525u));
                        uint2 _23026 = _36686 ^ (_36686 >> uint2(16u));
                        float _22814 = _22787.x;
                        float2 _17952 = float2((_17800 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4639._m0.z), _4639._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _23046 = fract(_17952);
                        int2 _23049 = int2(floor(_17952));
                        float2 _23057 = (_23046 * _23046) * (float2(3.0) - (_23046 * 2.0));
                        uint2 _23102 = (uint2(_23049) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23104 = _23102.y;
                        uint _23108 = _23102.x + (_23104 * 1664525u);
                        uint2 _36687 = uint2(_23108, _23104 + (_23108 * 1664525u));
                        uint2 _23121 = _36687 ^ (_36687 >> uint2(16u));
                        uint _23123 = _23121.y;
                        uint _23127 = _23121.x + (_23123 * 1664525u);
                        uint2 _36688 = uint2(_23127, _23123 + (_23127 * 1664525u));
                        uint2 _23140 = _36688 ^ (_36688 >> uint2(16u));
                        uint2 _23154 = (uint2(_23049 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23156 = _23154.y;
                        uint _23160 = _23154.x + (_23156 * 1664525u);
                        uint2 _36689 = uint2(_23160, _23156 + (_23160 * 1664525u));
                        uint2 _23173 = _36689 ^ (_36689 >> uint2(16u));
                        uint _23175 = _23173.y;
                        uint _23179 = _23173.x + (_23175 * 1664525u);
                        uint2 _36690 = uint2(_23179, _23175 + (_23179 * 1664525u));
                        uint2 _23192 = _36690 ^ (_36690 >> uint2(16u));
                        uint2 _23206 = (uint2(_23049 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23208 = _23206.y;
                        uint _23212 = _23206.x + (_23208 * 1664525u);
                        uint2 _36691 = uint2(_23212, _23208 + (_23212 * 1664525u));
                        uint2 _23225 = _36691 ^ (_36691 >> uint2(16u));
                        uint _23227 = _23225.y;
                        uint _23231 = _23225.x + (_23227 * 1664525u);
                        uint2 _36692 = uint2(_23231, _23227 + (_23231 * 1664525u));
                        uint2 _23244 = _36692 ^ (_36692 >> uint2(16u));
                        uint2 _23258 = (uint2(_23049 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23260 = _23258.y;
                        uint _23264 = _23258.x + (_23260 * 1664525u);
                        uint2 _36693 = uint2(_23264, _23260 + (_23264 * 1664525u));
                        uint2 _23277 = _36693 ^ (_36693 >> uint2(16u));
                        uint _23279 = _23277.y;
                        uint _23283 = _23277.x + (_23279 * 1664525u);
                        uint2 _36694 = uint2(_23283, _23279 + (_23283 * 1664525u));
                        uint2 _23296 = _36694 ^ (_36694 >> uint2(16u));
                        float _23084 = _23057.x;
                        float2 _17966 = float2(_17800 * 2.099999904632568359375, _4639._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _23316 = fract(_17966);
                        int2 _23319 = int2(floor(_17966));
                        float2 _23327 = (_23316 * _23316) * (float2(3.0) - (_23316 * 2.0));
                        uint2 _23372 = (uint2(_23319) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23374 = _23372.y;
                        uint _23378 = _23372.x + (_23374 * 1664525u);
                        uint2 _36695 = uint2(_23378, _23374 + (_23378 * 1664525u));
                        uint2 _23391 = _36695 ^ (_36695 >> uint2(16u));
                        uint _23393 = _23391.y;
                        uint _23397 = _23391.x + (_23393 * 1664525u);
                        uint2 _36696 = uint2(_23397, _23393 + (_23397 * 1664525u));
                        uint2 _23410 = _36696 ^ (_36696 >> uint2(16u));
                        uint2 _23424 = (uint2(_23319 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23426 = _23424.y;
                        uint _23430 = _23424.x + (_23426 * 1664525u);
                        uint2 _36697 = uint2(_23430, _23426 + (_23430 * 1664525u));
                        uint2 _23443 = _36697 ^ (_36697 >> uint2(16u));
                        uint _23445 = _23443.y;
                        uint _23449 = _23443.x + (_23445 * 1664525u);
                        uint2 _36698 = uint2(_23449, _23445 + (_23449 * 1664525u));
                        uint2 _23462 = _36698 ^ (_36698 >> uint2(16u));
                        uint2 _23476 = (uint2(_23319 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23478 = _23476.y;
                        uint _23482 = _23476.x + (_23478 * 1664525u);
                        uint2 _36699 = uint2(_23482, _23478 + (_23482 * 1664525u));
                        uint2 _23495 = _36699 ^ (_36699 >> uint2(16u));
                        uint _23497 = _23495.y;
                        uint _23501 = _23495.x + (_23497 * 1664525u);
                        uint2 _36700 = uint2(_23501, _23497 + (_23501 * 1664525u));
                        uint2 _23514 = _36700 ^ (_36700 >> uint2(16u));
                        uint2 _23528 = (uint2(_23319 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23530 = _23528.y;
                        uint _23534 = _23528.x + (_23530 * 1664525u);
                        uint2 _36701 = uint2(_23534, _23530 + (_23534 * 1664525u));
                        uint2 _23547 = _36701 ^ (_36701 >> uint2(16u));
                        uint _23549 = _23547.y;
                        uint _23553 = _23547.x + (_23549 * 1664525u);
                        uint2 _36702 = uint2(_23553, _23549 + (_23553 * 1664525u));
                        uint2 _23566 = _36702 ^ (_36702 >> uint2(16u));
                        float _23354 = _23327.x;
                        float3 _17976 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1172.sample(_1172Smplr, float2(_21396.x, (_21396.y + 1.0) * 0.5), gradient2d(_21367 * float2(1.0, 0.5), _21369 * float2(1.0, 0.5))).xyz, _1172.sample(_1172Smplr, float2(_21450.x, (_21450.y + 1.0) * 0.5), gradient2d(_21421 * float2(1.0, 0.5), _21423 * float2(1.0, 0.5))).xyz, _17823), _1172.sample(_1172Smplr, float2(_21504.x, (_21504.y + 1.0) * 0.5), gradient2d(_21475 * float2(1.0, 0.5), _21477 * float2(1.0, 0.5))).xyz, _17829), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1172.sample(_1172Smplr, float2(_21558.x, (_21558.y + 1.0) * 0.5), gradient2d(_21529 * float2(1.0, 0.5), _21531 * float2(1.0, 0.5))).xyz, _1172.sample(_1172Smplr, float2(_21612.x, (_21612.y + 1.0) * 0.5), gradient2d(_21583 * float2(1.0, 0.5), _21585 * float2(1.0, 0.5))).xyz, _17823), _1172.sample(_1172Smplr, float2(_21666.x, (_21666.y + 1.0) * 0.5), gradient2d(_21637 * float2(1.0, 0.5), _21639 * float2(1.0, 0.5))).xyz, _17829), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _17915) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _17915))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _17915) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_22870.x ^ _22870.y) >> 8u) * 5.9604644775390625e-08, float((_22922.x ^ _22922.y) >> 8u) * 5.9604644775390625e-08, _22814), mix(float((_22974.x ^ _22974.y) >> 8u) * 5.9604644775390625e-08, float((_23026.x ^ _23026.y) >> 8u) * 5.9604644775390625e-08, _22814), _22787.y)))));
                        float _17981 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_23140.x ^ _23140.y) >> 8u) * 5.9604644775390625e-08, float((_23192.x ^ _23192.y) >> 8u) * 5.9604644775390625e-08, _23084), mix(float((_23244.x ^ _23244.y) >> 8u) * 5.9604644775390625e-08, float((_23296.x ^ _23296.y) >> 8u) * 5.9604644775390625e-08, _23084), _23057.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_23410.x ^ _23410.y) >> 8u) * 5.9604644775390625e-08, float((_23462.x ^ _23462.y) >> 8u) * 5.9604644775390625e-08, _23354), mix(float((_23514.x ^ _23514.y) >> 8u) * 5.9604644775390625e-08, float((_23566.x ^ _23566.y) >> 8u) * 5.9604644775390625e-08, _23354), _23327.y) - 0.5))));
                        float _17986 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_21790.x ^ _21790.y) >> 8u) * 5.9604644775390625e-08, float((_21842.x ^ _21842.y) >> 8u) * 5.9604644775390625e-08, _21734), mix(float((_21894.x ^ _21894.y) >> 8u) * 5.9604644775390625e-08, float((_21946.x ^ _21946.y) >> 8u) * 5.9604644775390625e-08, _21734), _21707.y)) + (0.4000000059604644775390625 * mix(mix(float((_22060.x ^ _22060.y) >> 8u) * 5.9604644775390625e-08, float((_22112.x ^ _22112.y) >> 8u) * 5.9604644775390625e-08, _22004), mix(float((_22164.x ^ _22164.y) >> 8u) * 5.9604644775390625e-08, float((_22216.x ^ _22216.y) >> 8u) * 5.9604644775390625e-08, _22004), _21977.y)));
                        float3 _17999 = mix(mix(mix(_17688, _17688 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_17530 * 0.89999997615814208984375)), _19143 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_17739)), ((_17976 * (1.0 - _17981)) * (0.800000011920928955078125 + _17986)) / fast::max(_1039._m0.xyz, float3(0.0500000007450580596923828125)), float3(_17780));
                        float _18003 = fast::max(fast::max(fast::max(_17506 * 0.949999988079071044921875, _17530 * 0.550000011920928955078125) * (((step(0.0, _17702) * step(_17702, 1.0)) * step(0.0, _17709)) * step(_17709, 1.0)), _17739 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _17780));
                        if ((_18003 * _4639._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_4671 = float4(0.0);
                            break;
                        }
                        _34229 = float4(_17999, _18003);
                    }
                    else
                    {
                        float4 _34217;
                        do
                        {
                            if ((_1039._m14 & 2048) == 2048)
                            {
                                _34217 = mix(_1172.sample(_1172Smplr, _34216), _1176.sample(_1176Smplr, _34216), float4(_1039._m21));
                                break;
                            }
                            _34217 = _1172.sample(_1172Smplr, _34216);
                            break;
                        } while(false);
                        _34229 = _34217;
                    }
                    _34228 = _34229;
                }
                _34227 = _34228;
            }
            float4 _5216 = _34227 * _4639._m8;
            float4 _34232;
            if (_366._m26 == 2)
            {
                float3 _34230;
                do
                {
                    int3 _23657 = clamp(int3(floor(((_4639._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                    int _23684 = (((((_23657.z * int(_366._m5._m3.y)) + _23657.y) * int(_366._m5._m3.x)) + _23657.x) * 2) + 1;
                    if (_1362._m0[_23684] < 3)
                    {
                        _34230 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1362._m0[_23684] < 6)
                        {
                            _34230 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1362._m0[_23684] < 9)
                            {
                                _34230 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _34230 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _23606 = _34230 * (0.5 + dot(_5216.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _33846 = _5216;
                _33846.x = _23606.x;
                _33846.y = _23606.y;
                _33846.z = _23606.z;
                _34232 = _33846;
            }
            else
            {
                _34232 = _5216;
            }
            out.m_4671 = _34232;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _23703 = _4896 - _366._m17;
                float _23705 = fast::clamp(_23703 * 0.0078125, 0.0, 1.0);
                float3 _34556;
                float3 _34557;
                float3 _34562;
                if (_23705 < 1.0)
                {
                    float4 _34484;
                    float3 _34485;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _34485 = fast::normalize(_4639._m3);
                        _34484 = float4(_34232.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _23837 = float3(_34205, 1.0);
                        float3 _23848 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _23872 = float3(_34205, 2.0);
                        float4 _23873 = _1015.sample(_1015Smplr, _23872.xy, uint(rint(_23872.z)));
                        float2 _23905;
                        _23905.x = _1015.calculate_clamped_lod(_1015Smplr, _34205);
                        _23905.y = _1015.calculate_unclamped_lod(_1015Smplr, _34205);
                        float _23927 = powr(1.0 + (_1039._m11 * _23873.w), 4.0);
                        _34485 = fast::normalize(float3x3(_4639._m4, _4639._m5, _4639._m3) * (((_1015.sample(_1015Smplr, _23837.xy, uint(rint(_23837.z))).xyz * 2.0) - float3(1.0)) * _23848));
                        _34484 = float4(_23873.xyz * _1039._m10, _23927 * fast::min(1.0 / (1.0 + (_23927 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _23837.xy, uint(rint(_23837.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _23848), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_23927 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _23837.xy, uint(rint(_23837.z)), level(fast::max(1.0, _23905.x))).xyz * 2.0) - float3(1.0)) * _23848), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _23979 = powr(fast::max(_34484.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _33861;
                    _33861.x = _23979.x;
                    _33861.y = _23979.y;
                    _33861.z = _23979.z;
                    float _23987 = fract(sin(dot(_4639._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _23717 = sin(_23987);
                    float _23719 = cos(_23987);
                    float3 _24102 = fast::normalize(_4639._m1);
                    float _24123 = 0.5 * _24102.z;
                    float4 _24161 = _1451.sample(_1451Smplr, _4639._m7);
                    float4 _24168 = _1451.sample(_1451Smplr, _4639._m7);
                    float _24133 = fast::max(0.25, _24161.y) * (1.0 - (_24168.x * _366._m16));
                    float3 _34487;
                    _34487 = float3(0.0);
                    for (int _34486 = 0; _34486 < _366._m27; )
                    {
                        float3 _24221 = (_366._m29[_34486]._m1.xyz * _366._m29[_34486]._m1.w) * _366._m13;
                        _34487 += (powr(fast::max(mix(float3(dot(_24221, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _24221, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_366._m29[_34486]._m0.z, 0.0));
                        _34486++;
                        continue;
                    }
                    float3 _24156 = (powr(fast::max((powr(float3(2.0) + _938.sample(_938Smplr, _24102, level(6.0)).xyz, float3(2.0)) * float3(_366._m12)) * _24133, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _24123)) + (((_34487 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_24133), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _24123));
                    float3 _34499;
                    float3 _34502;
                    if (_366._m23 == 0)
                    {
                        int3 _24262 = clamp(int3(floor(((_4639._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                        int _24283 = ((((_24262.z * int(_366._m5._m3.y)) + _24262.y) * int(_366._m5._m3.x)) + _24262.x) * 2;
                        int _24289 = _24283 + 1;
                        float3 _34500;
                        float3 _34503;
                        _34503 = float3(0.0);
                        _34500 = float3(0.0);
                        float3 _35242;
                        float3 _35243;
                        for (int _34488 = 0; _34488 < _1362._m0[_24289]; _34503 = _35243, _34500 = _35242, _34488++)
                        {
                            int _24032 = _1362._m0[_24283] + _34488;
                            do
                            {
                                float3 _24329 = _3898._m1[_1379._m0[_24032]]._m0.xyz - _4639._m0;
                                float _24338 = fast::clamp(1.0 - (length(_24329) / _3898._m1[_1379._m0[_24032]]._m0.w), 0.0, 1.0);
                                if (_24338 <= 0.0)
                                {
                                    _35243 = _34503;
                                    _35242 = _34500;
                                    break;
                                }
                                float3 _24352 = fast::normalize(_366._m2 * float4(_24329, 0.0)).xyz;
                                bool _24363 = _1039._m14 != 0;
                                float _24367 = dot(_24352, _34485);
                                float _35058;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _24363)
                                {
                                    _35058 = abs(_24367);
                                }
                                else
                                {
                                    _35058 = fast::max(0.0, _24367);
                                }
                                if ((_24338 * _35058) <= 0.0)
                                {
                                    _35243 = _34503;
                                    _35242 = _34500;
                                    break;
                                }
                                float3 _24459 = (_3898._m1[_1379._m0[_24032]]._m1.xyz * _3898._m1[_1379._m0[_24032]]._m1.w) * _366._m13;
                                float3 _24472 = powr(fast::max(mix(float3(dot(_24459, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _24459, float3(_366._m14)) * _24338, float3(0.0)), float3(2.2000000476837158203125));
                                float _35116;
                                do
                                {
                                    if (_3898._m1[_1379._m0[_24032]]._m2.x < 0.0)
                                    {
                                        _35116 = 1.0;
                                        break;
                                    }
                                    float2 _24535 = float2(int2(_3082.get_width(), _3082.get_height()));
                                    float2 _24542 = _3898._m1[_1379._m0[_24032]]._m2 / _24535;
                                    float3 _24552 = _4639._m0 - _3898._m1[_1379._m0[_24032]]._m0.xyz;
                                    float _24564 = ((_3898._m1[_1379._m0[_24032]]._m0.w * 3.0) * (length(_24552) / _3898._m1[_1379._m0[_24032]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _24586 = (_4639._m0 + ((_4639._m1 * _24564) * (1.0 - fast::max(dot(_4639._m1, fast::normalize(-_24552)), 0.0)))) - _3898._m1[_1379._m0[_24032]]._m0.xyz;
                                    float _24592 = length(_24586) / _3898._m1[_1379._m0[_24032]]._m0.w;
                                    float3 _24723 = abs(_24586);
                                    float _24725 = _24723.x;
                                    float _24727 = _24723.y;
                                    bool _24728 = _24725 >= _24727;
                                    bool _24736;
                                    if (_24728)
                                    {
                                        _24736 = _24725 >= _24723.z;
                                    }
                                    else
                                    {
                                        _24736 = _24728;
                                    }
                                    int _35061;
                                    if (_24736)
                                    {
                                        _35061 = (_24586.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _24762 = _24727 >= _24725;
                                        bool _24770;
                                        if (_24762)
                                        {
                                            _24770 = _24727 >= _24723.z;
                                        }
                                        else
                                        {
                                            _24770 = _24762;
                                        }
                                        int _35063;
                                        if (_24770)
                                        {
                                            _35063 = (_24586.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35063 = (_24586.z > 0.0) ? 4 : 5;
                                        }
                                        _35061 = _35063;
                                    }
                                    float3 _35066;
                                    float3 _35071;
                                    if (_35061 == 0)
                                    {
                                        _35071 = float3(0.0, -1.0, 0.0);
                                        _35066 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35067;
                                        float3 _35072;
                                        if (_35061 == 1)
                                        {
                                            _35072 = float3(0.0, -1.0, 0.0);
                                            _35067 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35068;
                                            float3 _35073;
                                            if (_35061 == 2)
                                            {
                                                _35073 = float3(0.0, 0.0, 1.0);
                                                _35068 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _24834 = _35061 == 3;
                                                float3 _35069;
                                                if (_24834)
                                                {
                                                    _35069 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35069 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35061 == 4));
                                                }
                                                _35073 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_24834));
                                                _35068 = _35069;
                                            }
                                            _35072 = _35073;
                                            _35067 = _35068;
                                        }
                                        _35071 = _35072;
                                        _35066 = _35067;
                                    }
                                    float2 _24604 = float2(0.5) / _24535;
                                    float2 _24607 = _24542 + _24604;
                                    float2 _24613 = (_24542 + float2(0.03125)) - _24604;
                                    float _24620 = _24338 * fast::clamp(1.0 - (_4896 * 0.00048828125), 0.0, 1.0);
                                    int _35076;
                                    if (_24620 > 0.300000011920928955078125)
                                    {
                                        _35076 = 1;
                                    }
                                    else
                                    {
                                        _35076 = (_24620 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _24633 = max(1, (_366._m18 / _35076));
                                    float _35078;
                                    _35078 = 0.0;
                                    float _24707;
                                    for (int _35077 = 0; _35077 < _24633; _35078 = _24707, _35077++)
                                    {
                                        float3 _24679 = _24586 + (((_35066 * ((_23719 * _3347[_35077].x) - (_23717 * _3347[_35077].y))) - (_35071 * ((_23717 * _3347[_35077].x) + (_23719 * _3347[_35077].y)))) * _24564);
                                        float3 _24851 = abs(_24679);
                                        float _24853 = _24851.x;
                                        float _24855 = _24851.y;
                                        bool _24856 = _24853 >= _24855;
                                        bool _24864;
                                        if (_24856)
                                        {
                                            _24864 = _24853 >= _24851.z;
                                        }
                                        else
                                        {
                                            _24864 = _24856;
                                        }
                                        float _35079;
                                        float _35084;
                                        float _35089;
                                        int _35094;
                                        if (_24864)
                                        {
                                            bool _24870 = _24679.x > 0.0;
                                            float _35080;
                                            if (_24870)
                                            {
                                                _35080 = -_24679.z;
                                            }
                                            else
                                            {
                                                _35080 = _24679.z;
                                            }
                                            _35094 = _24870 ? 0 : 1;
                                            _35089 = _24853;
                                            _35084 = -_24679.y;
                                            _35079 = _35080;
                                        }
                                        else
                                        {
                                            bool _24890 = _24855 >= _24853;
                                            bool _24898;
                                            if (_24890)
                                            {
                                                _24898 = _24855 >= _24851.z;
                                            }
                                            else
                                            {
                                                _24898 = _24890;
                                            }
                                            float _35081;
                                            float _35086;
                                            float _35091;
                                            int _35096;
                                            if (_24898)
                                            {
                                                bool _24904 = _24679.y > 0.0;
                                                float _35087;
                                                if (_24904)
                                                {
                                                    _35087 = _24679.z;
                                                }
                                                else
                                                {
                                                    _35087 = -_24679.z;
                                                }
                                                _35096 = _24904 ? 2 : 3;
                                                _35091 = _24855;
                                                _35086 = _35087;
                                                _35081 = _24679.x;
                                            }
                                            else
                                            {
                                                bool _24922 = _24679.z > 0.0;
                                                float _35083;
                                                if (_24922)
                                                {
                                                    _35083 = _24679.x;
                                                }
                                                else
                                                {
                                                    _35083 = -_24679.x;
                                                }
                                                _35096 = _24922 ? 4 : 5;
                                                _35091 = _24851.z;
                                                _35086 = -_24679.y;
                                                _35081 = _35083;
                                            }
                                            _35094 = _35096;
                                            _35089 = _35091;
                                            _35084 = _35086;
                                            _35079 = _35081;
                                        }
                                        float2 _24947 = (float2(_35079, _35084) / float2(2.0 * _35089)) + float2(0.5);
                                        _24947.y = 1.0 - _24947.y;
                                        float3 _24703 = float3(fast::clamp(_24542 + (_24947 * float2(0.03125)), _24607, _24613), _24592);
                                        float _35099;
                                        do
                                        {
                                            if (_35094 == 0)
                                            {
                                                _35099 = _3082.sample_compare(_3082Smplr, _24703.xy, _24592);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35094 == 1)
                                                {
                                                    _35099 = _3093.sample_compare(_3093Smplr, _24703.xy, _24592);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35094 == 2)
                                                    {
                                                        _35099 = _3104.sample_compare(_3104Smplr, _24703.xy, _24592);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35094 == 3)
                                                        {
                                                            _35099 = _3115.sample_compare(_3115Smplr, _24703.xy, _24592);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35094 == 4)
                                                            {
                                                                _35099 = _3126.sample_compare(_3126Smplr, _24703.xy, _24592);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35099 = _3133.sample_compare(_3133Smplr, _24703.xy, _24592);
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
                                        _24707 = _35078 + _35099;
                                    }
                                    _35116 = _35078 / float(_24633);
                                    break;
                                } while(false);
                                if (_35116 <= 0.0)
                                {
                                    _35243 = _34503;
                                    _35242 = _34500;
                                    break;
                                }
                                bool _24400 = !_24363;
                                bool _24406;
                                if (_24400)
                                {
                                    _24406 = _366._m19 != 0;
                                }
                                else
                                {
                                    _24406 = _24400;
                                }
                                float _35229;
                                if (_24406)
                                {
                                    float _35196;
                                    do
                                    {
                                        float3 _25041 = fast::normalize(float3(dot(_24352, _4639._m4), dot(_24352, _4639._m5), dot(_24352, _4639._m3)));
                                        float2 _25054 = ((_25041.xy / float2(fast::max(_25041.z, 0.100000001490116119384765625))) * _5451) * _5451;
                                        float _25060 = length(_25054) / exp2(_4901.y);
                                        float _25162 = fast::clamp((_25060 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_25162 <= 0.0)
                                        {
                                            _35196 = 1.0;
                                            break;
                                        }
                                        float3 _25169 = float3(_34205, 1.0);
                                        float4 _25171 = _1015.sample(_1015Smplr, _25169.xy, uint(rint(_25169.z)), level(_4901.y));
                                        float _25172 = _25171.w;
                                        float _25073 = 1.0 - _25172;
                                        float _25076 = _25162 * _25073;
                                        float _25093 = fast::clamp(ceil(((_25060 * _25076) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                        float3 _25110 = float3((_25054 * _25076) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _25073) / float3(_25093);
                                        float _35191;
                                        float3 _35194;
                                        _35194 = float3(_34205, _25172);
                                        _35191 = 0.0;
                                        int _35190 = 0;
                                        for (;;)
                                        {
                                            bool _25122 = _35190 < int(_25093);
                                            bool _25128;
                                            if (_25122)
                                            {
                                                _25128 = (_35191 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _25128 = _25122;
                                            }
                                            if (_25128)
                                            {
                                                float3 _25132 = _35194 + _25110;
                                                float3 _25179 = float3(_25132.xy, 1.0);
                                                _35194 = _25132;
                                                _35191 = fast::max(_35191, _1015.sample(_1015Smplr, _25179.xy, uint(rint(_25179.z)), level(_4901.y)).w - _25132.z);
                                                _35190++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35196 = fast::clamp(1.0 - (_35191 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _24413 = _35116 * _35196;
                                    if (_24413 <= 0.0)
                                    {
                                        _35243 = _34503;
                                        _35242 = _34500;
                                        break;
                                    }
                                    _35229 = _24413;
                                }
                                else
                                {
                                    _35229 = _35116;
                                }
                                _35243 = _34503 + ((_24472 * _35058) * _35229);
                                _35242 = _34500 + (((_24472 * _35229) * _33861.xyz) * powr(fast::max(0.0, dot(fast::normalize(_24352 + _4892), _34485)), _34484.w));
                                break;
                            } while(false);
                        }
                        _34502 = _34503;
                        _34499 = _34500;
                    }
                    else
                    {
                        _34502 = float3(0.0);
                        _34499 = float3(0.0);
                    }
                    float3 _34498;
                    float3 _34501;
                    _34501 = _34502;
                    _34498 = _34499;
                    spvUnsafeArray<uint4, 4> _24000;
                    float3 _36142;
                    float3 _36143;
                    for (int _34489 = 0; _34489 < _3928._m0; _34501 = _36143, _34498 = _36142, _34489++)
                    {
                        _24000[0] = _3935._m1[0u];
                        _24000[1] = _3935._m1[1u];
                        _24000[2] = _3935._m1[2u];
                        _24000[3] = _3935._m1[3u];
                        if ((_24000[_34489 >> 7][(_34489 >> 5) & 3] & (1u << uint(_34489 & 31))) != 0u)
                        {
                            float3 _35025;
                            float3 _35026;
                            do
                            {
                                float3 _25255 = _3928._m1[_34489]._m0.xyz - _4639._m0;
                                float _25264 = fast::clamp(1.0 - (length(_25255) / _3928._m1[_34489]._m0.w), 0.0, 1.0);
                                if (_25264 <= 0.0)
                                {
                                    _35026 = _34501;
                                    _35025 = _34498;
                                    break;
                                }
                                float3 _25278 = fast::normalize(_366._m2 * float4(_25255, 0.0)).xyz;
                                bool _25289 = _1039._m14 != 0;
                                float _25293 = dot(_25278, _34485);
                                float _34841;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _25289)
                                {
                                    _34841 = abs(_25293);
                                }
                                else
                                {
                                    _34841 = fast::max(0.0, _25293);
                                }
                                if ((_25264 * _34841) <= 0.0)
                                {
                                    _35026 = _34501;
                                    _35025 = _34498;
                                    break;
                                }
                                float3 _25385 = (_3928._m1[_34489]._m1.xyz * _3928._m1[_34489]._m1.w) * _366._m13;
                                float3 _25398 = powr(fast::max(mix(float3(dot(_25385, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _25385, float3(_366._m14)) * _25264, float3(0.0)), float3(2.2000000476837158203125));
                                float _34899;
                                do
                                {
                                    if (_3928._m1[_34489]._m2.x < 0.0)
                                    {
                                        _34899 = 1.0;
                                        break;
                                    }
                                    float2 _25461 = float2(int2(_3082.get_width(), _3082.get_height()));
                                    float2 _25468 = _3928._m1[_34489]._m2 / _25461;
                                    float3 _25478 = _4639._m0 - _3928._m1[_34489]._m0.xyz;
                                    float _25490 = ((_3928._m1[_34489]._m0.w * 3.0) * (length(_25478) / _3928._m1[_34489]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _25512 = (_4639._m0 + ((_4639._m1 * _25490) * (1.0 - fast::max(dot(_4639._m1, fast::normalize(-_25478)), 0.0)))) - _3928._m1[_34489]._m0.xyz;
                                    float _25518 = length(_25512) / _3928._m1[_34489]._m0.w;
                                    float3 _25649 = abs(_25512);
                                    float _25651 = _25649.x;
                                    float _25653 = _25649.y;
                                    bool _25654 = _25651 >= _25653;
                                    bool _25662;
                                    if (_25654)
                                    {
                                        _25662 = _25651 >= _25649.z;
                                    }
                                    else
                                    {
                                        _25662 = _25654;
                                    }
                                    int _34844;
                                    if (_25662)
                                    {
                                        _34844 = (_25512.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _25688 = _25653 >= _25651;
                                        bool _25696;
                                        if (_25688)
                                        {
                                            _25696 = _25653 >= _25649.z;
                                        }
                                        else
                                        {
                                            _25696 = _25688;
                                        }
                                        int _34846;
                                        if (_25696)
                                        {
                                            _34846 = (_25512.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _34846 = (_25512.z > 0.0) ? 4 : 5;
                                        }
                                        _34844 = _34846;
                                    }
                                    float3 _34849;
                                    float3 _34854;
                                    if (_34844 == 0)
                                    {
                                        _34854 = float3(0.0, -1.0, 0.0);
                                        _34849 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _34850;
                                        float3 _34855;
                                        if (_34844 == 1)
                                        {
                                            _34855 = float3(0.0, -1.0, 0.0);
                                            _34850 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _34851;
                                            float3 _34856;
                                            if (_34844 == 2)
                                            {
                                                _34856 = float3(0.0, 0.0, 1.0);
                                                _34851 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _25760 = _34844 == 3;
                                                float3 _34852;
                                                if (_25760)
                                                {
                                                    _34852 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _34852 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_34844 == 4));
                                                }
                                                _34856 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_25760));
                                                _34851 = _34852;
                                            }
                                            _34855 = _34856;
                                            _34850 = _34851;
                                        }
                                        _34854 = _34855;
                                        _34849 = _34850;
                                    }
                                    float2 _25530 = float2(0.5) / _25461;
                                    float2 _25533 = _25468 + _25530;
                                    float2 _25539 = (_25468 + float2(0.03125)) - _25530;
                                    float _25546 = _25264 * fast::clamp(1.0 - (_4896 * 0.00048828125), 0.0, 1.0);
                                    int _34859;
                                    if (_25546 > 0.300000011920928955078125)
                                    {
                                        _34859 = 1;
                                    }
                                    else
                                    {
                                        _34859 = (_25546 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _25559 = max(1, (_366._m18 / _34859));
                                    float _34861;
                                    _34861 = 0.0;
                                    float _25633;
                                    for (int _34860 = 0; _34860 < _25559; _34861 = _25633, _34860++)
                                    {
                                        float3 _25605 = _25512 + (((_34849 * ((_23719 * _3347[_34860].x) - (_23717 * _3347[_34860].y))) - (_34854 * ((_23717 * _3347[_34860].x) + (_23719 * _3347[_34860].y)))) * _25490);
                                        float3 _25777 = abs(_25605);
                                        float _25779 = _25777.x;
                                        float _25781 = _25777.y;
                                        bool _25782 = _25779 >= _25781;
                                        bool _25790;
                                        if (_25782)
                                        {
                                            _25790 = _25779 >= _25777.z;
                                        }
                                        else
                                        {
                                            _25790 = _25782;
                                        }
                                        float _34862;
                                        float _34867;
                                        float _34872;
                                        int _34877;
                                        if (_25790)
                                        {
                                            bool _25796 = _25605.x > 0.0;
                                            float _34863;
                                            if (_25796)
                                            {
                                                _34863 = -_25605.z;
                                            }
                                            else
                                            {
                                                _34863 = _25605.z;
                                            }
                                            _34877 = _25796 ? 0 : 1;
                                            _34872 = _25779;
                                            _34867 = -_25605.y;
                                            _34862 = _34863;
                                        }
                                        else
                                        {
                                            bool _25816 = _25781 >= _25779;
                                            bool _25824;
                                            if (_25816)
                                            {
                                                _25824 = _25781 >= _25777.z;
                                            }
                                            else
                                            {
                                                _25824 = _25816;
                                            }
                                            float _34864;
                                            float _34869;
                                            float _34874;
                                            int _34879;
                                            if (_25824)
                                            {
                                                bool _25830 = _25605.y > 0.0;
                                                float _34870;
                                                if (_25830)
                                                {
                                                    _34870 = _25605.z;
                                                }
                                                else
                                                {
                                                    _34870 = -_25605.z;
                                                }
                                                _34879 = _25830 ? 2 : 3;
                                                _34874 = _25781;
                                                _34869 = _34870;
                                                _34864 = _25605.x;
                                            }
                                            else
                                            {
                                                bool _25848 = _25605.z > 0.0;
                                                float _34866;
                                                if (_25848)
                                                {
                                                    _34866 = _25605.x;
                                                }
                                                else
                                                {
                                                    _34866 = -_25605.x;
                                                }
                                                _34879 = _25848 ? 4 : 5;
                                                _34874 = _25777.z;
                                                _34869 = -_25605.y;
                                                _34864 = _34866;
                                            }
                                            _34877 = _34879;
                                            _34872 = _34874;
                                            _34867 = _34869;
                                            _34862 = _34864;
                                        }
                                        float2 _25873 = (float2(_34862, _34867) / float2(2.0 * _34872)) + float2(0.5);
                                        _25873.y = 1.0 - _25873.y;
                                        float3 _25629 = float3(fast::clamp(_25468 + (_25873 * float2(0.03125)), _25533, _25539), _25518);
                                        float _34882;
                                        do
                                        {
                                            if (_34877 == 0)
                                            {
                                                _34882 = _3082.sample_compare(_3082Smplr, _25629.xy, _25518);
                                                break;
                                            }
                                            else
                                            {
                                                if (_34877 == 1)
                                                {
                                                    _34882 = _3093.sample_compare(_3093Smplr, _25629.xy, _25518);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_34877 == 2)
                                                    {
                                                        _34882 = _3104.sample_compare(_3104Smplr, _25629.xy, _25518);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_34877 == 3)
                                                        {
                                                            _34882 = _3115.sample_compare(_3115Smplr, _25629.xy, _25518);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_34877 == 4)
                                                            {
                                                                _34882 = _3126.sample_compare(_3126Smplr, _25629.xy, _25518);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _34882 = _3133.sample_compare(_3133Smplr, _25629.xy, _25518);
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
                                        _25633 = _34861 + _34882;
                                    }
                                    _34899 = _34861 / float(_25559);
                                    break;
                                } while(false);
                                if (_34899 <= 0.0)
                                {
                                    _35026 = _34501;
                                    _35025 = _34498;
                                    break;
                                }
                                bool _25326 = !_25289;
                                bool _25332;
                                if (_25326)
                                {
                                    _25332 = _366._m19 != 0;
                                }
                                else
                                {
                                    _25332 = _25326;
                                }
                                float _35012;
                                if (_25332)
                                {
                                    float _34979;
                                    do
                                    {
                                        float3 _25967 = fast::normalize(float3(dot(_25278, _4639._m4), dot(_25278, _4639._m5), dot(_25278, _4639._m3)));
                                        float2 _25980 = ((_25967.xy / float2(fast::max(_25967.z, 0.100000001490116119384765625))) * _5451) * _5451;
                                        float _25986 = length(_25980) / exp2(_4901.y);
                                        float _26088 = fast::clamp((_25986 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_26088 <= 0.0)
                                        {
                                            _34979 = 1.0;
                                            break;
                                        }
                                        float3 _26095 = float3(_34205, 1.0);
                                        float4 _26097 = _1015.sample(_1015Smplr, _26095.xy, uint(rint(_26095.z)), level(_4901.y));
                                        float _26098 = _26097.w;
                                        float _25999 = 1.0 - _26098;
                                        float _26002 = _26088 * _25999;
                                        float _26019 = fast::clamp(ceil(((_25986 * _26002) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                        float3 _26036 = float3((_25980 * _26002) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _25999) / float3(_26019);
                                        float _34974;
                                        float3 _34977;
                                        _34977 = float3(_34205, _26098);
                                        _34974 = 0.0;
                                        int _34973 = 0;
                                        for (;;)
                                        {
                                            bool _26048 = _34973 < int(_26019);
                                            bool _26054;
                                            if (_26048)
                                            {
                                                _26054 = (_34974 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _26054 = _26048;
                                            }
                                            if (_26054)
                                            {
                                                float3 _26058 = _34977 + _26036;
                                                float3 _26105 = float3(_26058.xy, 1.0);
                                                _34977 = _26058;
                                                _34974 = fast::max(_34974, _1015.sample(_1015Smplr, _26105.xy, uint(rint(_26105.z)), level(_4901.y)).w - _26058.z);
                                                _34973++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _34979 = fast::clamp(1.0 - (_34974 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _25339 = _34899 * _34979;
                                    if (_25339 <= 0.0)
                                    {
                                        _35026 = _34501;
                                        _35025 = _34498;
                                        break;
                                    }
                                    _35012 = _25339;
                                }
                                else
                                {
                                    _35012 = _34899;
                                }
                                _35026 = _34501 + ((_25398 * _34841) * _35012);
                                _35025 = _34498 + (((_25398 * _35012) * _33861.xyz) * powr(fast::max(0.0, dot(fast::normalize(_25278 + _4892), _34485)), _34484.w));
                                break;
                            } while(false);
                            _36143 = _35026;
                            _36142 = _35025;
                        }
                        else
                        {
                            _36143 = _34501;
                            _36142 = _34498;
                        }
                    }
                    float3 _34552;
                    do
                    {
                        float4 _26228 = _1436.sample(_1436Smplr, _4639._m7);
                        float3 _26236 = ((_26228.xyz * 2.0) - float3(1.0)) * _366._m15;
                        float _26154 = length(_26236);
                        if (_26154 == 0.0)
                        {
                            _34552 = _34501;
                            break;
                        }
                        float _26180 = _26154 * ((dot(_4639._m3, fast::normalize(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz) * _26236)) < (-0.25)) ? 0.25 : 1.0);
                        if (_26180 == 0.0)
                        {
                            _34552 = _34501;
                            break;
                        }
                        float3 _26196 = (_4639._m0 * 0.0500000007450580596923828125) + float3(float(_366._m11) * 0.0005000000237487256526947021484375);
                        float3 _26251 = floor(_26196);
                        float3 _26254 = _26196 - _26251;
                        float3 _26262 = (_26254 * _26254) * (float3(3.0) - (_26254 * 2.0));
                        float3 _26336 = fract(_26251 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26345 = _26336 + float3(dot(_26336, _26336.yxz + float3(19.1900005340576171875)));
                        float _26347 = _26345.x;
                        float _26349 = _26345.y;
                        float _26352 = _26345.z;
                        float3 _26379 = fract((_26251 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26388 = _26379 + float3(dot(_26379, _26379.yxz + float3(19.1900005340576171875)));
                        float _26390 = _26388.x;
                        float _26392 = _26388.y;
                        float _26395 = _26388.z;
                        float _26276 = _26262.x;
                        float3 _26422 = fract((_26251 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26431 = _26422 + float3(dot(_26422, _26422.yxz + float3(19.1900005340576171875)));
                        float _26433 = _26431.x;
                        float _26435 = _26431.y;
                        float _26438 = _26431.z;
                        float3 _26465 = fract((_26251 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26474 = _26465 + float3(dot(_26465, _26465.yxz + float3(19.1900005340576171875)));
                        float _26476 = _26474.x;
                        float _26478 = _26474.y;
                        float _26481 = _26474.z;
                        float _26294 = _26262.z;
                        float3 _26508 = fract((_26251 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26517 = _26508 + float3(dot(_26508, _26508.yxz + float3(19.1900005340576171875)));
                        float _26519 = _26517.x;
                        float _26521 = _26517.y;
                        float _26524 = _26517.z;
                        float3 _26551 = fract((_26251 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26560 = _26551 + float3(dot(_26551, _26551.yxz + float3(19.1900005340576171875)));
                        float _26562 = _26560.x;
                        float _26564 = _26560.y;
                        float _26567 = _26560.z;
                        float3 _26594 = fract((_26251 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26603 = _26594 + float3(dot(_26594, _26594.yxz + float3(19.1900005340576171875)));
                        float _26605 = _26603.x;
                        float _26607 = _26603.y;
                        float _26610 = _26603.z;
                        float3 _26637 = fract((_26251 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26646 = _26637 + float3(dot(_26637, _26637.yxz + float3(19.1900005340576171875)));
                        float _26648 = _26646.x;
                        float _26650 = _26646.y;
                        float _26653 = _26646.z;
                        float _26331 = mix(mix(mix(dot(_26254, float3(-1.0) + (fract(float3((_26347 + _26349) * _26352, (_26347 + _26352) * _26349, (_26349 + _26352) * _26347)) * 2.0)), dot(_26254 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_26390 + _26392) * _26395, (_26390 + _26395) * _26392, (_26392 + _26395) * _26390)) * 2.0)), _26276), mix(dot(_26254 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_26433 + _26435) * _26438, (_26433 + _26438) * _26435, (_26435 + _26438) * _26433)) * 2.0)), dot(_26254 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_26476 + _26478) * _26481, (_26476 + _26481) * _26478, (_26478 + _26481) * _26476)) * 2.0)), _26276), _26294), mix(mix(dot(_26254 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_26519 + _26521) * _26524, (_26519 + _26524) * _26521, (_26521 + _26524) * _26519)) * 2.0)), dot(_26254 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_26562 + _26564) * _26567, (_26562 + _26567) * _26564, (_26564 + _26567) * _26562)) * 2.0)), _26276), mix(dot(_26254 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_26605 + _26607) * _26610, (_26605 + _26610) * _26607, (_26607 + _26610) * _26605)) * 2.0)), dot(_26254 - float3(1.0), float3(-1.0) + (fract(float3((_26648 + _26650) * _26653, (_26648 + _26653) * _26650, (_26650 + _26653) * _26648)) * 2.0)), _26276), _26294), _26262.y);
                        _34552 = _34501 + fast::max(float3(0.0), ((_24156 + _34501) * _26180) * fast::clamp(powr(1.019999980926513671875 - abs(_26331), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _26703 = (_1039._m7 & 112) != int(0u);
                    bool _26707 = (_1039._m7 & 8) != int(0u);
                    bool _26710 = _1039._m14 != 0;
                    float _26848 = 1.0 - fast::clamp(_23703 * 0.001953125, 0.0, 1.0);
                    float3 _34554;
                    float3 _34555;
                    _34555 = _34552;
                    _34554 = _34498;
                    float3 _36156;
                    float3 _36157;
                    float _36312;
                    float _34702;
                    for (int _34553 = 0; _34553 < _366._m27; _34702 = _36312, _34555 = _36157, _34554 = _36156, _34553++)
                    {
                        float3 _26732 = fast::normalize(_366._m2 * float4(_366._m29[_34553]._m0.xyz, 0.0)).xyz;
                        float _26736 = dot(_26732, _34485);
                        float _34670;
                        if ((_26703 || _26707) || _26710)
                        {
                            _34670 = abs(_26736);
                        }
                        else
                        {
                            _34670 = fast::max(0.0, _26736);
                        }
                        if (_34670 <= 0.0)
                        {
                            _36312 = _34702;
                            _36157 = _34555;
                            _36156 = _34554;
                            continue;
                        }
                        float _34733;
                        if (_366._m29[_34553]._m5 > 0.0)
                        {
                            float _26892 = mix(1.0, _2526.sample(_2526Smplr, (((_4639._m0.xy + (_366._m41.xy * (_366._m41.z - _4639._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_34553]._m5 * fast::clamp(1.0 - ((_4639._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                            if (_26892 <= 0.0)
                            {
                                _36312 = _34702;
                                _36157 = _34555;
                                _36156 = _34554;
                                continue;
                            }
                            _34733 = _26892;
                        }
                        else
                        {
                            _34733 = 1.0;
                        }
                        float _34697;
                        do
                        {
                            if (_366._m29[_34553]._m3 == 0)
                            {
                                _34697 = 1.0;
                                break;
                            }
                            float2 _26944 = float2(1.0) / float2(int3(_2642.get_width(), _2642.get_height(), _2642.get_array_size()).xy);
                            bool _34689;
                            float _34698;
                            int _34673 = 0;
                            for (;;)
                            {
                                if (_34673 < _366._m29[_34553]._m3)
                                {
                                    int _27027 = _34673 / 4;
                                    int _27029 = spvSMod(_34673, 4);
                                    float4 _27045 = _366._m29[_34553]._m7[_34673] * float4(_4639._m0 + (_24102 * _366._m29[_34553]._m2[_27027][_27029]), 1.0);
                                    float _27048 = _27045.x * 0.5;
                                    float _27049 = _27048 + 0.5;
                                    float _27052 = _27045.y * 0.5;
                                    float _27053 = 0.5 - _27052;
                                    float _27055 = _27045.z;
                                    float3 _27056 = float3(_27049, _27053, _27055);
                                    float _27072 = _26944.x * 2.0;
                                    float _27073 = fast::min(fast::min(_27049, _27053), fast::min(0.5 - _27048, _27052 + 0.5)) - _27072;
                                    if ((isunordered(_27073, 0.0) || _27073 < 0.0))
                                    {
                                        _34673++;
                                        continue;
                                    }
                                    float _27121 = float(_366._m29[_34553]._m4 + _34673);
                                    int _34674;
                                    float _34675;
                                    _34675 = 0.0;
                                    _34674 = -1;
                                    float _34696;
                                    for (; _34674 <= 1; _34675 = _34696, _34674++)
                                    {
                                        _34696 = _34675;
                                        for (int _34694 = -1; _34694 <= 1; )
                                        {
                                            float4 _27148 = float4(_27056.xy + (float2(float(_34674), float(_34694)) * _26944), _27121, _27055);
                                            _34696 += _2642.sample_compare(_2642Smplr, _27148.xy, uint(rint(_27148.z)), _27055);
                                            _34694++;
                                            continue;
                                        }
                                    }
                                    float _27162 = _34675 * 0.111111111938953399658203125;
                                    int _27093 = _34673 + 1;
                                    bool _27099 = _366._m29[_34553]._m6 > 0.0;
                                    float _34676;
                                    if ((_27093 == _366._m29[_34553]._m3) && _27099)
                                    {
                                        _34676 = mix(1.0, _27162, fast::clamp(_27073 / _366._m29[_34553]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _34676 = _27162;
                                    }
                                    float _26969 = _27073 * 10.0;
                                    bool _26971 = _26969 < 1.0;
                                    bool _26978;
                                    if (_26971)
                                    {
                                        _26978 = _27093 < _366._m29[_34553]._m3;
                                    }
                                    else
                                    {
                                        _26978 = _26971;
                                    }
                                    float _34686;
                                    if (_26978)
                                    {
                                        float4 _27187 = _366._m29[_34553]._m7[_27093] * float4(_4639._m0 + (_24102 * _366._m29[_34553]._m2[_27093 / 4][spvSMod(_27093, 4)]), 1.0);
                                        float _27190 = _27187.x * 0.5;
                                        float _27191 = _27190 + 0.5;
                                        float _27194 = _27187.y * 0.5;
                                        float _27195 = 0.5 - _27194;
                                        float _27197 = _27187.z;
                                        float3 _27198 = float3(_27191, _27195, _27197);
                                        float _27215 = fast::min(fast::min(_27191, _27195), fast::min(0.5 - _27190, _27194 + 0.5)) - _27072;
                                        float _34687;
                                        if (_27215 >= 0.0)
                                        {
                                            float _27263 = float(_366._m29[_34553]._m4 + _27093);
                                            int _34681;
                                            float _34682;
                                            _34682 = 0.0;
                                            _34681 = -1;
                                            float _34693;
                                            for (; _34681 <= 1; _34682 = _34693, _34681++)
                                            {
                                                _34693 = _34682;
                                                for (int _34691 = -1; _34691 <= 1; )
                                                {
                                                    float4 _27290 = float4(_27198.xy + (float2(float(_34681), float(_34691)) * _26944), _27263, _27197);
                                                    _34693 += _2642.sample_compare(_2642Smplr, _27290.xy, uint(rint(_27290.z)), _27197);
                                                    _34691++;
                                                    continue;
                                                }
                                            }
                                            float _27304 = _34682 * 0.111111111938953399658203125;
                                            float _34683;
                                            if (((_34673 + 2) == _366._m29[_34553]._m3) && _27099)
                                            {
                                                _34683 = mix(1.0, _27304, fast::clamp(_27215 / _366._m29[_34553]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _34683 = _27304;
                                            }
                                            _34687 = mix(_34683, _34676, _26969);
                                        }
                                        else
                                        {
                                            float _34688;
                                            if (_27099)
                                            {
                                                _34688 = mix(1.0, _34676, _26969);
                                            }
                                            else
                                            {
                                                _34688 = _34676;
                                            }
                                            _34687 = _34688;
                                        }
                                        _34686 = _34687;
                                    }
                                    else
                                    {
                                        _34686 = _34676;
                                    }
                                    _34698 = _34686;
                                    _34689 = true;
                                    break;
                                }
                                else
                                {
                                    _34698 = _34702;
                                    _34689 = false;
                                    break;
                                }
                            }
                            if (_34689)
                            {
                                _34697 = _34698;
                                break;
                            }
                            _34697 = 1.0;
                            break;
                        } while(false);
                        float _26778 = _34733 * _34697;
                        if (_26778 <= 0.0)
                        {
                            _36312 = _34697;
                            _36157 = _34555;
                            _36156 = _34554;
                            continue;
                        }
                        bool _26784 = !_26710;
                        bool _26790;
                        if (_26784)
                        {
                            _26790 = _366._m19 != 0;
                        }
                        else
                        {
                            _26790 = _26784;
                        }
                        bool _26796;
                        if (_26790)
                        {
                            _26796 = _5451 != 0.0;
                        }
                        else
                        {
                            _26796 = _26790;
                        }
                        float _34831;
                        if (_26796 && (_26848 > 0.0))
                        {
                            float _34786;
                            do
                            {
                                float3 _27342 = fast::normalize(float3(dot(_26732, _4639._m4), dot(_26732, _4639._m5), dot(_26732, _4639._m3)));
                                float2 _27355 = ((_27342.xy / float2(fast::max(_27342.z, 0.100000001490116119384765625))) * _5451) * _5451;
                                float _27361 = length(_27355) / exp2(_4901.y);
                                float _27463 = fast::clamp((_27361 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_27463 <= 0.0)
                                {
                                    _34786 = 1.0;
                                    break;
                                }
                                float3 _27470 = float3(_34205, 1.0);
                                float4 _27472 = _1015.sample(_1015Smplr, _27470.xy, uint(rint(_27470.z)), level(_4901.y));
                                float _27473 = _27472.w;
                                float _27374 = 1.0 - _27473;
                                float _27377 = _27463 * _27374;
                                float _27394 = fast::clamp(ceil(((_27361 * _27377) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                float3 _27411 = float3((_27355 * _27377) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _27374) / float3(_27394);
                                float _34781;
                                float3 _34784;
                                _34784 = float3(_34205, _27473);
                                _34781 = 0.0;
                                int _34780 = 0;
                                for (;;)
                                {
                                    bool _27423 = _34780 < int(_27394);
                                    bool _27429;
                                    if (_27423)
                                    {
                                        _27429 = (_34781 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _27429 = _27423;
                                    }
                                    if (_27429)
                                    {
                                        float3 _27433 = _34784 + _27411;
                                        float3 _27480 = float3(_27433.xy, 1.0);
                                        _34784 = _27433;
                                        _34781 = fast::max(_34781, _1015.sample(_1015Smplr, _27480.xy, uint(rint(_27480.z)), level(_4901.y)).w - _27433.z);
                                        _34780++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _34786 = fast::clamp(1.0 - (_34781 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _26808 = _26778 * mix(1.0, _34786, _26848);
                            if (_26808 <= 0.0)
                            {
                                _36312 = _34697;
                                _36157 = _34555;
                                _36156 = _34554;
                                continue;
                            }
                            _34831 = _26808;
                        }
                        else
                        {
                            _34831 = _26778;
                        }
                        float3 _27503 = (_366._m29[_34553]._m1.xyz * _366._m29[_34553]._m1.w) * _366._m13;
                        float3 _27516 = powr(fast::max(mix(float3(dot(_27503, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27503, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _36312 = _34697;
                        _36157 = _34555 + ((_27516 * _34670) * _34831);
                        _36156 = _34554 + (((_27516 * _34831) * _33861.xyz) * powr(fast::max(0.0, dot(fast::normalize(_26732 + _4892), _34485)), _34484.w));
                    }
                    _34562 = _34554;
                    _34557 = _34555;
                    _34556 = _24156;
                }
                else
                {
                    _34562 = float3(0.0);
                    _34557 = float3(0.0);
                    _34556 = float3(0.0);
                }
                float3 _34571;
                float3 _34572;
                float3 _34573;
                if (_23705 > 0.0)
                {
                    float3 _23743 = float3(_23705);
                    bool _27568;
                    if (_4831)
                    {
                        _27568 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _27568 = _4831;
                    }
                    float3 _27571 = fast::normalize(_4639._m1);
                    float3 _34559;
                    _34559 = float3(0.0);
                    float3 _36158;
                    for (int _34558 = 0; _34558 < _366._m27; _34559 = _36158, _34558++)
                    {
                        float _27584 = dot(_366._m29[_34558]._m0.xyz, _27571);
                        float _34648;
                        if (_27568)
                        {
                            _34648 = fast::max(0.0, _27584);
                        }
                        else
                        {
                            _34648 = abs(_27584);
                        }
                        if (_34648 <= 0.0)
                        {
                            _36158 = _34559;
                            continue;
                        }
                        float _34650;
                        if (_366._m29[_34558]._m5 > 0.0)
                        {
                            _34650 = mix(1.0, _2526.sample(_2526Smplr, (((_4639._m0.xy + (_366._m41.xy * (_366._m41.z - _4639._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_34558]._m5 * fast::clamp(1.0 - ((_4639._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _34650 = 1.0;
                        }
                        float _34663;
                        if (_34650 > 0.0)
                        {
                            float _34653;
                            do
                            {
                                int _27700 = _366._m29[_34558]._m3 - 1;
                                if (_27700 < 0)
                                {
                                    _34653 = 1.0;
                                    break;
                                }
                                float4 _27781 = _366._m29[_34558]._m7[_27700] * float4(_4639._m0 + (_27571 * _366._m29[_34558]._m2[_27700 / 4][spvSMod(_27700, 4)]), 1.0);
                                float _27784 = _27781.x * 0.5;
                                float _27785 = _27784 + 0.5;
                                float _27788 = _27781.y * 0.5;
                                float _27789 = 0.5 - _27788;
                                float _27791 = _27781.z;
                                float _27809 = fast::min(fast::min(_27785, _27789), fast::min(0.5 - _27784, _27788 + 0.5)) - ((float2(1.0) / float2(int3(_2642.get_width(), _2642.get_height(), _2642.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_27809, 0.0) || _27809 < 0.0))
                                {
                                    _34653 = 1.0;
                                    break;
                                }
                                float4 _27736 = float4(_27785, _27789, float(_366._m29[_34558]._m4 + _27700), _27791);
                                float _27738 = _2642.sample_compare(_2642Smplr, _27736.xy, uint(rint(_27736.z)), _27791);
                                float _34652;
                                if (_366._m29[_34558]._m6 > 0.0)
                                {
                                    _34652 = mix(1.0, _27738, fast::clamp(_27809 / _366._m29[_34558]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _34652 = _27738;
                                }
                                _34653 = _34652;
                                break;
                            } while(false);
                            _34663 = _34650 * _34653;
                        }
                        else
                        {
                            _34663 = _34650;
                        }
                        float3 _27831 = (_366._m29[_34558]._m1.xyz * _366._m29[_34558]._m1.w) * _366._m13;
                        _36158 = _34559 + ((powr(fast::max(mix(float3(dot(_27831, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27831, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _34648) * _34663);
                    }
                    _34573 = mix(_34556, _4639._m9, _23743);
                    _34572 = mix(_34557, _4639._m10 + _34559, _23743);
                    _34571 = _34562 * (1.0 - _23705);
                }
                else
                {
                    _34573 = _34556;
                    _34572 = _34557;
                    _34571 = _34562;
                }
                float4 _5268 = out.m_4671;
                float3 _27865 = powr(fast::max((powr(fast::max(_5268.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _34573 + _34572, float3(_1039._m19))) + (_34571 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_4671.x = _27865.x;
                out.m_4671.y = _27865.y;
                out.m_4671.z = _27865.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _5293 = out.m_4671;
                float3 _5295 = _5293.xyz + (_34232.xyz * _1039._m20);
                out.m_4671.x = _5295.x;
                out.m_4671.y = _5295.y;
                out.m_4671.z = _5295.z;
            }
            float4 _5303 = out.m_4671;
            float4 _34646;
            do
            {
                float _27993 = _366._m6.w * _366._m34;
                float3 _28067 = transpose(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz)) * _366._m2[3].xyz;
                float3 _28068 = -_28067;
                float _28020 = _28068.z;
                float _28024 = fast::min(_28020, _4639._m0.z);
                float _28028 = fast::max(_28020, _4639._m0.z);
                float _28031 = _28028 - _28024;
                float _34623;
                if (_28031 > 1.0)
                {
                    _34623 = ((fast::min(_28028, _366._m35) - fast::min(_28024, _366._m35)) + (_366._m37 * (exp((-fast::max(fast::max(_28024, _366._m35) - _366._m35, 0.0)) / _366._m37) - exp((-fast::max(fast::max(_28028, _366._m35) - _366._m35, 0.0)) / _366._m37)))) / _28031;
                }
                else
                {
                    _34623 = exp((-fast::max((0.5 * (_28024 + _28028)) - _366._m35, 0.0)) / _366._m37);
                }
                float _28007 = _27993 * smoothstep(_366._m7.x, fast::max(_366._m7.y, _366._m7.x + 1.0), _4896 * mix(_34623, 1.0, _366._m36));
                float _34628;
                do
                {
                    if (_366._m6.w <= 0.0)
                    {
                        _34628 = 0.0;
                        break;
                    }
                    float _34624;
                    do
                    {
                        if (_366._m28.y <= 0.0)
                        {
                            _34624 = 0.0;
                            break;
                        }
                        _34624 = smoothstep(_366._m28.x, fast::max(_366._m28.y, _366._m28.x + 1.0), distance(_28068, _4639._m0));
                        break;
                    } while(false);
                    float _34627;
                    do
                    {
                        if (_366._m7.w <= 0.0)
                        {
                            _34627 = 0.0;
                            break;
                        }
                        float _34626;
                        _34626 = 0.0;
                        for (int _34625 = 0; _34625 < 16; )
                        {
                            float2 _28235 = mix(_28068.xy, _4639._m0.xy, float2((float(_34625) + 0.5) * 0.0625));
                            float2 _28246 = fast::min(_28235 - _366._m8.xy, _366._m8.zw - _28235);
                            _34626 += (1.0 - smoothstep(0.0, _366._m7.w, fast::min(_28246.x, _28246.y)));
                            _34625++;
                            continue;
                        }
                        _34627 = 1.0 - exp(-(((_34626 * 0.375) * distance(_28068.xy, _4639._m0.xy)) / _366._m7.w));
                        break;
                    } while(false);
                    _34628 = _366._m6.w * fast::max(_34624, _34627);
                    break;
                } while(false);
                float _34635;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _34635 = 1.0 - smoothstep(_1039._m24, _1039._m25, _4896);
                }
                else
                {
                    _34635 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _27907 = mix(_5303.xyz, _366._m6.xyz, float3(_28007));
                    float4 _34103;
                    _34103.x = _27907.x;
                    _34103.y = _27907.y;
                    _34103.z = _27907.z;
                    float3 _28286 = fast::normalize(_4639._m0 + _28067);
                    float4 _28320 = _938.sample(_938Smplr, float3(-_28286.x, _28286.yz));
                    float _28343 = fast::max(dot(_28286, _366._m31.xyz), 0.0);
                    float _28347 = 1.0 - abs(_28286.z);
                    float _34641;
                    do
                    {
                        if (_366._m7.z <= 0.0)
                        {
                            _34641 = 0.0;
                            break;
                        }
                        float3 _28402 = fast::normalize(_28286);
                        float _28404 = _28402.z;
                        float _34640;
                        if (_28404 > 0.0)
                        {
                            _34640 = fast::clamp((fast::max(_366._m35 - _28020, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_28020, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_28404 * _366._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34640 = 1.0;
                        }
                        _34641 = (_27993 * (1.0 - smoothstep(0.0, _366._m7.z, _28404))) * mix(_34640, 1.0, _366._m36);
                        break;
                    } while(false);
                    _34646 = float4(mix(_34103.xyz, mix((_28320.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_28343 * _28343) * _28343) * _28343) * _28347) * _28347) + (0.5 * powr(_28343, 64.0)))), _366._m6.xyz, float3(fast::max(_34641, _366._m6.w * _366._m30.w))), float3(_34628)), _5303.w * _34635);
                    break;
                }
                float4 _34647;
                if (_1039._m26 < 0.0)
                {
                    float3 _27944 = mix(_5303.xyz, _366._m6.xyz, float3(_28007));
                    float4 _34125 = _5303;
                    _34125.x = _27944.x;
                    _34125.y = _27944.y;
                    _34125.z = _27944.z;
                    float3 _28487 = fast::normalize(_4639._m0 + _28067);
                    float4 _28521 = _938.sample(_938Smplr, float3(-_28487.x, _28487.yz));
                    float _28544 = fast::max(dot(_28487, _366._m31.xyz), 0.0);
                    float _28548 = 1.0 - abs(_28487.z);
                    float _34637;
                    do
                    {
                        if (_366._m7.z <= 0.0)
                        {
                            _34637 = 0.0;
                            break;
                        }
                        float3 _28603 = fast::normalize(_28487);
                        float _28605 = _28603.z;
                        float _34636;
                        if (_28605 > 0.0)
                        {
                            _34636 = fast::clamp((fast::max(_366._m35 - _28020, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_28020, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_28605 * _366._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34636 = 1.0;
                        }
                        _34637 = (_27993 * (1.0 - smoothstep(0.0, _366._m7.z, _28605))) * mix(_34636, 1.0, _366._m36);
                        break;
                    } while(false);
                    float3 _27957 = mix(_34125.xyz, mix((_28521.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_28544 * _28544) * _28544) * _28544) * _28548) * _28548) + (0.5 * powr(_28544, 64.0)))), _366._m6.xyz, float3(fast::max(_34637, _366._m6.w * _366._m30.w))), float3(_34628));
                    float4 _34138 = _34125;
                    _34138.x = _27957.x;
                    _34138.y = _27957.y;
                    _34138.z = _27957.z;
                    _34647 = _34138;
                }
                else
                {
                    _34647 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _5303, float4(((1.0 - _28007) * (1.0 - _34628)) * _34635));
                }
                _34646 = _34647;
                break;
            } while(false);
            out.m_4671 = _34646;
        }
        if (_366._m26 == 1)
        {
            float3 _35517;
            do
            {
                int3 _28732 = clamp(int3(floor(((_4639._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                int _28759 = (((((_28732.z * int(_366._m5._m3.y)) + _28732.y) * int(_366._m5._m3.x)) + _28732.x) * 2) + 1;
                if (_1362._m0[_28759] < 3)
                {
                    _35517 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1362._m0[_28759] < 6)
                    {
                        _35517 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1362._m0[_28759] < 9)
                        {
                            _35517 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _35517 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_4671.x = _35517.x;
            out.m_4671.y = _35517.y;
            out.m_4671.z = _35517.z;
        }
        break;
    } while(false);
    return out;
}

